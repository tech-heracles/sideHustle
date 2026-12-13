using System;
using System.Collections.Concurrent;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Globalization;
using System.IO;
using System.Linq;
using System.Security.Claims;
using System.Threading;
using System.Web;
using AlphaWeb.Infrastructure.Data.AdoNet;
using DbCore.DbAdmin;
using DbCore.DbArkaBanka;
using DbCore.DbAsete;
using DbCore.DbInventari;
using DbCore.DbKontabiliteti;
using DbCore.DbRegjistrim;
using DbCore.DbShare;
using DbCore.IMBUtils;
using DbCore.IMBUtils.DataBase;
using DbCore.IMBUtils.Licencimi;
using Newtonsoft.Json;
using Newtonsoft.Json.Linq;
using NLog;

namespace DbCore.Integrimi
{
    /// <summary>
    /// Shitjet e AVEC POS ne AVEC Accounting (docs/shitjet-pos.md). Per cdo kompani POS me shitje aktive te app-i i licencave
    /// (avecLicenses.integrations), cdo intervalMin minuta terhiqen dokumentet e reja nga avecSales, futen ne radhen
    /// T_POS_SHITJE (nje rresht per ndermarrje target) bashke me kursorin ne te njejtin transaksion, dhe regjistrohen si
    /// FSHmag me status 1 (FDS me daljen e recetes + FKS), pa kontroll gjendjeje dhe pa fiskalizim.
    /// <para>Analitike: nje FSHmag per shitje. Permbledhese ditore: pasi mbyllet dita (ora e Shqiperise), nje FSHmag per
    /// (ndermarrje, dite, klient, operator, lloj pagese), rreshtat bashkohen sipas artikullit, cmimit dhe TVSH-se.</para>
    /// <para>Gabimet kalimtare (deadlock, timeout, rrjeti) riprovohen pas 1, 5, 30 minutash; te perhershmet marrin status 2
    /// dhe riprovohen cdo ore ose me butonin "Riprovo" te faqes ShitjetPos.aspx. Asnje gabim nuk ndal pjesen tjeter.</para>
    /// </summary>
    public static class ShitjetPos
    {
        private static readonly TimeSpan Cikli = TimeSpan.FromMinutes(1);
        private static readonly TimeSpan RiprovoTePerhershmet = TimeSpan.FromHours(1);
        private static readonly int[] RiprovoKalimtaret = { 1, 5, 30 };
        private const int Faqja = 200;
        private const int MaxFaqe = 50;
        private const int MaxPerCikel = 500;
        private static readonly Logger log = LogManager.GetLogger("PosSales");
        private static readonly ConcurrentDictionary<string, GjendjaKompanise> gjendjet = new ConcurrentDictionary<string, GjendjaKompanise>();
        private static Timer kohematesi;
        private static int neEkzekutim;

        public const byte NePritje = 0, Regjistruar = 1, MeGabim = 2, Anashkaluar = 3, PretDiten = 4;
        /// <summary>LLOJI i radhes per blerjet e Manager (FBmag) dhe anulimin e tyre (varchar(10)).</summary>
        public const string Blerje = "purchase", AnulimBlerje = "pcancel";

        private sealed class GjendjaKompanise
        {
            public DateTime TerhequrMe = DateTime.MinValue;   // UTC; tjetra = kjo + intervali aktual i integrimit
            public DateTime? TerheqjaFundit, RegjistrimiFundit;
            public int NePritje, Gabime;
            public string GabimiFundit;
        }

        /// <summary>Gabim qe nuk zgjidhet duke provuar perseri (artikull/klient/magazine/TVSH qe mungon, periudhe e mbyllur).</summary>
        public sealed class GabimPerhershem : Exception
        {
            public GabimPerhershem(string mesazhi) : base(mesazhi) { }
        }

        /// <summary>Kthimi pret qe shitja origjinale te regjistrohet.</summary>
        private sealed class PretOrigjinalen : Exception
        {
            public PretOrigjinalen(string mesazhi) : base(mesazhi) { }
        }

        public static void Fillo()
        {
            LicencatAvec.GjendjaShitjeve = GjendjaPerLicencat;
            if (kohematesi == null)
                kohematesi = new Timer(_ => NjeCikel(), null, TimeSpan.FromSeconds(45), Cikli);
        }

        public static void Ndalo()
        {
            kohematesi?.Dispose();
            kohematesi = null;
        }

        /// <summary>Gjendja mbahet per (kompani POS, licence): kursori dhe radha jane ne databazen e licences.</summary>
        private static string Celesi(string idKompanie, string idLicence) => idKompanie + "|" + idLicence;

        private static string KompaniaNgaCelesi(string celesi)
        {
            int i = celesi.IndexOf('|');
            return i < 0 ? celesi : celesi.Substring(0, i);
        }

        /// <summary>salesStatus per avecLicenses: kompania POS -> gjendja e radhes (e bashkuar per te gjitha licencat e ketij serveri).</summary>
        public static Dictionary<string, object> GjendjaPerLicencat()
        {
            if (gjendjet.IsEmpty)
                return null;
            return gjendjet.GroupBy(kv => KompaniaNgaCelesi(kv.Key)).ToDictionary(gr => gr.Key, gr => (object)new
            {
                pending = gr.Sum(kv => kv.Value.NePritje),
                errors = gr.Sum(kv => kv.Value.Gabime),
                lastError = gr.Select(kv => kv.Value.GabimiFundit).FirstOrDefault(e => e != null),
                lastImportAt = gr.Max(kv => kv.Value.RegjistrimiFundit)?.ToUniversalTime().ToString("o"),
                // me e vjetra: kur nje nga databazat nuk po terheq, app-i e tregon
                lastPullAt = gr.Min(kv => kv.Value.TerheqjaFundit)?.ToUniversalTime().ToString("o"),
            });
        }

        /// <summary>Nje kalim: terheqja per kompanite qe e kane radhen, pastaj regjistrimi i radhes per cdo databaze.</summary>
        public static void NjeCikel()
        {
            if (Interlocked.Exchange(ref neEkzekutim, 1) == 1)
                return;
            try
            {
                IReadOnlyList<LicencaAvec> licencat;
                IReadOnlyList<IntegrimPos> integrimet;
                try
                {
                    licencat = LicencatAvec.Merr();
                    integrimet = LicencatAvec.Integrimet();
                }
                catch (Exception)
                {
                    return;
                }
                var meShitje = integrimet.Where(i => i.KaShitjeOseBlerje).ToList();
                var databazat = new Dictionary<string, LicencaAvec>(StringComparer.Ordinal);
                foreach (IntegrimPos i in meShitje)
                {
                    LicencaAvec l = licencat.FirstOrDefault(x => string.Equals(x.Id, i.IdLicence, StringComparison.Ordinal));
                    if (l == null || l.Kontrollo(DateTime.Now) != null)
                        continue;
                    databazat[l.Id] = l;
                    // nje kompani POS mund te dergoje shitje te disa licenca (databaza) te ketij serveri: secila ka kursorin e vet
                    GjendjaKompanise g = gjendjet.GetOrAdd(Celesi(i.IdKompanie, l.Id), _ => new GjendjaKompanise());
                    // intervali lexohet ne cdo cikel: kur ndryshohet nga app-i i licencave vlen menjehere
                    if (DateTime.UtcNow < g.TerhequrMe.AddMinutes(Math.Max(1, i.Shitjet?.IntervaliMin ?? 10)))
                        continue;
                    g.TerhequrMe = DateTime.UtcNow;
                    try
                    {
                        Terhiq(i, l, g);
                    }
                    catch (Exception ex)
                    {
                        g.GabimiFundit = "Tërheqja nga POS: " + ex.Message;
                        log.Error(ex, $"Shitjet e POS {i.Emri} ({i.IdKompanie}) nuk u terhoqen");
                    }
                }
                foreach (LicencaAvec l in databazat.Values)
                {
                    try
                    {
                        Proceso(l, meShitje.Where(i => i.IdLicence == l.Id).ToList());
                    }
                    catch (Exception ex)
                    {
                        log.Error(ex, $"Radha e shitjeve te POS ne {l.Emri} nuk u perpunua");
                    }
                }
            }
            finally
            {
                Interlocked.Exchange(ref neEkzekutim, 0);
            }
        }

        // ===================== Terheqja =====================

        private static SqlConnection Hap(LicencaAvec l)
        {
            var db = new SqlConnection(new SqlConnectionStringBuilder(l.ConnectionString) { ConnectTimeout = 10 }.ConnectionString);
            db.Open();
            return db;
        }

        private static bool KaTabelat(SqlConnection db) =>
            Convert.ToInt32(Skalar(db, "SELECT CASE WHEN OBJECT_ID('dbo.T_POS_SHITJE', 'U') IS NOT NULL AND OBJECT_ID('dbo.T_POS_SHITJE_KURSORI', 'U') IS NOT NULL THEN 1 ELSE 0 END")) == 1;

        private static void Terhiq(IntegrimPos i, LicencaAvec l, GjendjaKompanise g)
        {
            using (SqlConnection db = Hap(l))
            {
                if (!KaTabelat(db))
                {
                    g.GabimiFundit = "Databaza nuk ka ende skriptin e shitjeve të POS-it (docs/sql/draft/23).";
                    return;
                }
                for (int faqe = 0; faqe < MaxFaqe; faqe++)
                {
                    var kursori = Lexo(db, "SELECT SEQ, DOCID FROM dbo.T_POS_SHITJE_KURSORI WHERE FBCOMPANYID = @k", new SqlParameter("@k", i.IdKompanie));
                    var trupi = new JObject { ["action"] = "pull", ["limit"] = Faqja };
                    if (kursori.Count == 1 && kursori[0]["SEQ"] != null)
                        trupi["after"] = new JObject { ["seq"] = (string)kursori[0]["SEQ"], ["id"] = (string)kursori[0]["DOCID"] ?? "" };
                    int statusi = IntegrimiManager.Posto("AvecSalesUrl", "avecSales", i.IdKompanie, trupi, TimeSpan.FromSeconds(90), out string teksti);
                    if (statusi == 403)
                    {
                        g.GabimiFundit = "Shitjet nuk janë aktive për këtë kompani te serveri i POS-it.";
                        return;
                    }
                    if (statusi < 200 || statusi > 299)
                        throw new InvalidOperationException($"avecSales ktheu {statusi}: {teksti}");
                    JObject pergjigja = JObject.Parse(teksti);
                    var docs = (pergjigja["docs"] as JArray) ?? new JArray();
                    i = MeBllokeTeFreskta(i, docs);
                    FutNeRadhe(db, i, docs);
                    g.TerheqjaFundit = DateTime.Now;
                    if (g.GabimiFundit != null && g.GabimiFundit.StartsWith("Tërheqja", StringComparison.Ordinal))
                        g.GabimiFundit = null;
                    if (docs.Count > 0)
                        log.Info($"{i.Emri}: {docs.Count} shitje te reja nga POS");
                    if (pergjigja.Value<bool?>("more") != true || docs.Count == 0)
                        break;
                }
            }
        }

        /// <summary>
        /// Kursori kalon pertej cdo dokumenti te faqes, edhe te atyre qe anashkalohen sepse blloku i tyre (shitje/blerje) eshte
        /// joaktiv. Lista e integrimeve ne memorie mund te jete deri 30 min e vjeter: kur faqja ka dokumente per nje bllok joaktiv,
        /// lista rifreskohet (me se shumti nje here ne minute) qe nje integrim i sapondezur te mos i humbase.
        /// </summary>
        private static IntegrimPos MeBllokeTeFreskta(IntegrimPos i, JArray docs)
        {
            bool kaBlerje = false, kaShitje = false;
            foreach (JToken d in docs)
            {
                string kind = (string)(d["data"] as JObject)?["kind"];
                if (kind == "purchase" || kind == "purchaseCancel") kaBlerje = true;
                else if (kind != null) kaShitje = true;
            }
            bool blerjetJoaktive = kaBlerje && (i.Blerjet == null || !i.Blerjet.Aktiv);
            bool shitjetJoaktive = kaShitje && (i.Shitjet == null || !i.Shitjet.Aktiv);
            if (!blerjetJoaktive && !shitjetJoaktive)
                return i;
            try
            {
                IntegrimPos fresket = LicencatAvec.IntegrimetTeFreskta(TimeSpan.FromMinutes(1))
                    .FirstOrDefault(x => x.IdKompanie == i.IdKompanie && x.IdLicence == i.IdLicence);
                return fresket ?? i;
            }
            catch (Exception ex)
            {
                // pa liste te fresket dokumentet nuk futen ne radhe: kursori nuk leviz, provohet ne ciklin tjeter
                throw new InvalidOperationException("Lista e integrimeve nuk u rifreskua: " + ex.Message, ex);
            }
        }

        /// <summary>Dokumentet e nje faqeje + kursori, ne nje transaksion (asnje dublikate: celesi unik i radhes).</summary>
        private static void FutNeRadhe(SqlConnection db, IntegrimPos i, JArray docs)
        {
            using (SqlTransaction tx = db.BeginTransaction())
            {
                string seq = null, docId = null;
                foreach (JToken d in docs)
                {
                    string id = (string)d["id"];
                    seq = (string)d["seq"];
                    docId = id;
                    var data = d["data"] as JObject;
                    if (string.IsNullOrEmpty(id) || data == null)
                        continue;
                    string kind = (string)data["kind"];
                    if (kind == "purchase" || kind == "purchaseCancel")
                    {
                        FutBlerjen(db, tx, i, id, seq, kind == "purchase" ? Blerje : AnulimBlerje, data);
                        continue;
                    }
                    if (i.Shitjet == null || !i.Shitjet.Aktiv)
                        continue;
                    string lloji = kind == "return" ? "return" : "sale";
                    DateTime dt = OraShqiperise(data["date"]);
                    bool fiskale = data.Value<bool?>("nonFiscal") != true && !string.IsNullOrWhiteSpace((string)(data["fiscal"] as JObject)?["iic"]);
                    string klienti = CelesiKlientit(data);
                    string operatori = ((string)data["operatorName"] ?? (string)data["operatorUid"] ?? "").Trim();
                    decimal totali = Convert.ToDecimal((double?)data["total"] ?? 0, CultureInfo.InvariantCulture);
                    string nrFiskal = (string)(data["fiscal"] as JObject)?["invoiceNumber"];
                    foreach (IntegrimPos.Target t in i.Shitjet.Targetet)
                    {
                        if (string.IsNullOrWhiteSpace(t.KodiNdermarrjes))
                            continue;
                        bool anashkalo = t.Filtri == "fiscal" && !fiskale;
                        bool ditore = i.Shitjet.Menyra == "daily";
                        Exec(db, tx, @"IF NOT EXISTS (SELECT 1 FROM dbo.T_POS_SHITJE WHERE FBCOMPANYID = @k AND DOCID = @d AND NDERMARRJEKODI = @n)
INSERT dbo.T_POS_SHITJE (FBCOMPANYID, DOCID, NDERMARRJEKODI, SEQ, LLOJI, MENYRA, DTSHITJES, DITA, KLIENTI, OPERATORI, TOTALI, FISKALE, NRFISKAL, TEDHENAT, STATUSI, GABIMI)
VALUES (@k, @d, @n, @s, @l, @m, @dt, CAST(@dt AS date), @kl, @op, @t, @f, @nf, @j, @st, @g);",
                            new SqlParameter("@k", i.IdKompanie), new SqlParameter("@d", id), new SqlParameter("@n", t.KodiNdermarrjes.Trim()),
                            new SqlParameter("@s", (object)seq ?? DBNull.Value), new SqlParameter("@l", lloji), new SqlParameter("@m", ditore ? "daily" : "analytic"),
                            new SqlParameter("@dt", dt), new SqlParameter("@kl", klienti), new SqlParameter("@op", Shkurt(operatori, 200)),
                            new SqlParameter("@t", Math.Abs(totali)), new SqlParameter("@f", fiskale), new SqlParameter("@nf", (object)nrFiskal ?? DBNull.Value),
                            new SqlParameter("@j", data.ToString(Formatting.None)),
                            new SqlParameter("@st", anashkalo ? Anashkaluar : ditore ? PretDiten : NePritje),
                            new SqlParameter("@g", anashkalo ? (object)"Shitje jo fiskale: kjo ndërmarrje merr vetëm faturat e fiskalizuara." : DBNull.Value));
                    }
                }
                if (seq != null)
                    Exec(db, tx, @"MERGE dbo.T_POS_SHITJE_KURSORI AS t USING (SELECT @k AS FBCOMPANYID) s ON t.FBCOMPANYID = s.FBCOMPANYID
WHEN MATCHED THEN UPDATE SET SEQ = @s, DOCID = @d, DTPULL = GETDATE()
WHEN NOT MATCHED THEN INSERT (FBCOMPANYID, SEQ, DOCID, DTPULL) VALUES (@k, @s, @d, GETDATE());",
                        new SqlParameter("@k", i.IdKompanie), new SqlParameter("@s", seq), new SqlParameter("@d", docId));
                else
                    Exec(db, tx, @"UPDATE dbo.T_POS_SHITJE_KURSORI SET DTPULL = GETDATE() WHERE FBCOMPANYID = @k;
IF @@ROWCOUNT = 0 INSERT dbo.T_POS_SHITJE_KURSORI (FBCOMPANYID, DTPULL) VALUES (@k, GETDATE());", new SqlParameter("@k", i.IdKompanie));
                tx.Commit();
            }
        }

        /// <summary>
        /// Blerja (ose anulimi i saj) shkon te cdo ndermarrje e blerjeve te integrimit, si nje rresht analitik. Si te shitjet:
        /// ndermarrja me filtrin "fiscal" e merr blerjen jo fiskale si te anashkaluar.
        /// </summary>
        private static void FutBlerjen(SqlConnection db, SqlTransaction tx, IntegrimPos i, string id, string seq, string lloji, JObject data)
        {
            if (i.Blerjet == null || !i.Blerjet.Aktiv)
                return;
            bool fiskale = data.Value<bool?>("fiscal") != false;
            string nipt = ((string)data["supplierNipt"] ?? "").Trim().ToUpperInvariant();
            string kodF = ((string)data["supplierCode"] ?? "").Trim().ToUpperInvariant();
            string furnitori = nipt != "" ? "NIPT:" + nipt : kodF != "" ? "KOD:" + kodF : "EMER:" + ((string)data["supplierName"] ?? "").Trim();
            decimal totali = Convert.ToDecimal((double?)data["total"] ?? 0, CultureInfo.InvariantCulture);
            foreach (IntegrimPos.Target t in i.Blerjet.Destinacionet)
            {
                // anulimi nuk filtrohet: blerja e anashkaluar mbetet e anashkaluar
                bool anashkalo = lloji == Blerje && t.Filtri == "fiscal" && !fiskale;
                Exec(db, tx, @"IF NOT EXISTS (SELECT 1 FROM dbo.T_POS_SHITJE WHERE FBCOMPANYID = @k AND DOCID = @d AND NDERMARRJEKODI = @n)
    INSERT dbo.T_POS_SHITJE (FBCOMPANYID, DOCID, NDERMARRJEKODI, SEQ, LLOJI, MENYRA, DTSHITJES, DITA, KLIENTI, OPERATORI, TOTALI, FISKALE, NRFISKAL, TEDHENAT, STATUSI, GABIMI)
    VALUES (@k, @d, @n, @s, @l, 'analytic', @dt, CAST(@dt AS date), @kl, @op, @t, @f, @nf, @j, @st, @g);",
                    new SqlParameter("@k", i.IdKompanie), new SqlParameter("@d", id), new SqlParameter("@n", t.KodiNdermarrjes.Trim()),
                    new SqlParameter("@s", (object)seq ?? DBNull.Value), new SqlParameter("@l", lloji),
                    new SqlParameter("@dt", OraShqiperise(data["date"])), new SqlParameter("@kl", Shkurt(furnitori, 200)),
                    new SqlParameter("@op", Shkurt(((string)data["operatorName"] ?? "").Trim(), 200)),
                    new SqlParameter("@t", Math.Abs(totali)), new SqlParameter("@f", fiskale),
                    new SqlParameter("@nf", (object)(string)data["number"] ?? DBNull.Value),
                    new SqlParameter("@j", data.ToString(Formatting.None)), new SqlParameter("@st", anashkalo ? Anashkaluar : NePritje),
                    new SqlParameter("@g", anashkalo ? (object)"Blerje jo fiskale: kjo ndërmarrje merr vetëm blerjet fiskale." : DBNull.Value));
            }
        }

        /// <summary>Per testim: fut ne radhe dokumente ne formatin e avecSales ({ id, seq, data }) pa thirrur serverin e POS-it.</summary>
        public static void FutNeRadheTest(string connectionString, IntegrimPos i, string docsJson)
        {
            using (var db = new SqlConnection(connectionString))
            {
                db.Open();
                FutNeRadhe(db, i, JArray.Parse(docsJson));
            }
        }

        private static string CelesiKlientit(JObject data)
        {
            string nipt = ((string)(data["buyer"] as JObject)?["nipt"] ?? "").Trim().ToUpperInvariant();
            if (nipt != "")
                return "NIPT:" + nipt;
            string kodi = ((string)data["customerCode"] ?? "").Trim().ToUpperInvariant();
            return kodi != "" ? "KOD:" + kodi : "";
        }

        private static readonly TimeZoneInfo ZonaShqiperise = GjejZonen();

        private static TimeZoneInfo GjejZonen()
        {
            try { return TimeZoneInfo.FindSystemTimeZoneById("Central Europe Standard Time"); }
            catch (Exception) { return TimeZoneInfo.Local; }
        }

        private static DateTime OraShqiperise(JToken iso)
        {
            DateTime utc;
            if (iso == null || iso.Type == JTokenType.Null)
                utc = DateTime.UtcNow;
            else if (iso.Type == JTokenType.Date)
                utc = ((DateTime)iso).ToUniversalTime();
            else if (!DateTime.TryParse((string)iso, CultureInfo.InvariantCulture, DateTimeStyles.AdjustToUniversal | DateTimeStyles.AssumeUniversal, out utc))
                utc = DateTime.UtcNow;
            return TimeZoneInfo.ConvertTimeFromUtc(DateTime.SpecifyKind(utc, DateTimeKind.Utc), ZonaShqiperise);
        }

        private static DateTime SotShqiperi => TimeZoneInfo.ConvertTimeFromUtc(DateTime.UtcNow, ZonaShqiperise).Date;

        // ===================== Perpunimi i radhes =====================

        private sealed class Rreshti
        {
            public long Id;
            public string Kompania, DocId, Ndermarrja, Lloji, Menyra, Klienti, Operatori;
            public DateTime Data, Dita;
            public int Prova;
            public JObject Te;
            public string Pagesa => LlojiPageses((string)Te["paymentMethod"]);
        }

        private static string LlojiPageses(string p) => p == "cash" ? "cash" : p == "card" ? "card" : "other";

        /// <summary>Regjistron rreshtat e radhes qe jane gati, per nje databaze.</summary>
        public static void Proceso(LicencaAvec licenca, List<IntegrimPos> integrimet)
        {
            List<Rreshti> rreshtat;
            using (SqlConnection db = Hap(licenca))
            {
                if (!KaTabelat(db))
                    return;
                // dita e mbyllur: permbledheset ditore behen gati
                Exec(db, null, "UPDATE dbo.T_POS_SHITJE SET STATUSI = 0, DTPROVES = NULL WHERE STATUSI = 4 AND DITA < @sot", new SqlParameter("@sot", SotShqiperi));
                rreshtat = Lexo(db, $@"SELECT TOP ({MaxPerCikel}) ID, FBCOMPANYID, DOCID, NDERMARRJEKODI, LLOJI, MENYRA, KLIENTI, OPERATORI, DTSHITJES, DITA, PROVA, TEDHENAT
FROM dbo.T_POS_SHITJE
WHERE (STATUSI = 0 AND (DTPROVES IS NULL OR DTPROVES <= GETDATE())) OR (STATUSI = 2 AND DTPROVES <= GETDATE())
ORDER BY CASE LLOJI WHEN 'purchase' THEN 0 WHEN 'sale' THEN 1 WHEN 'pcancel' THEN 3 ELSE 2 END, DTSHITJES, ID").Select(r => new Rreshti
                {
                    Id = Convert.ToInt64(r["ID"]),
                    Kompania = (string)r["FBCOMPANYID"],
                    DocId = (string)r["DOCID"],
                    Ndermarrja = (string)r["NDERMARRJEKODI"],
                    Lloji = (string)r["LLOJI"],
                    Menyra = (string)r["MENYRA"],
                    Klienti = (string)r["KLIENTI"],
                    Operatori = (string)r["OPERATORI"],
                    Data = (DateTime)r["DTSHITJES"],
                    Dita = (DateTime)r["DITA"],
                    Prova = Convert.ToInt32(r["PROVA"]),
                    Te = JObject.Parse((string)r["TEDHENAT"]),
                }).ToList();
            }

            if (rreshtat.Count > 0)
            {
                // analitike: nje grup per rresht; ditore: (ndermarrje, dite, klient, operator, lloj, pagese)
                var grupet = rreshtat.GroupBy(r => r.Menyra == "daily"
                        ? string.Join("|", r.Kompania, r.Ndermarrja, r.Dita.ToString("yyyy-MM-dd"), r.Klienti, r.Operatori, r.Lloji, r.Pagesa)
                        : "#" + r.Id)
                    .ToList();
                using (Konteksti(licenca.EmriLidhjes))
                {
                    foreach (var grupi in grupet)
                        RegjistroGrupin(licenca, grupi.ToList());
                }
            }

            using (SqlConnection db = Hap(licenca))
            {
                foreach (var r in Lexo(db, @"SELECT FBCOMPANYID, NePritje = SUM(CASE WHEN STATUSI IN (0, 4) THEN 1 ELSE 0 END), Gabime = SUM(CASE WHEN STATUSI = 2 THEN 1 ELSE 0 END),
    GabimiFundit = (SELECT TOP (1) x.GABIMI FROM dbo.T_POS_SHITJE x WHERE x.FBCOMPANYID = s.FBCOMPANYID AND x.STATUSI = 2 ORDER BY x.DTPROVES DESC),
    Regjistrimi = MAX(DTREGJISTRIMI)
FROM dbo.T_POS_SHITJE s GROUP BY FBCOMPANYID"))
                {
                    string k = (string)r["FBCOMPANYID"];
                    if (!integrimet.Any(i => i.IdKompanie == k))
                        continue;
                    GjendjaKompanise g = gjendjet.GetOrAdd(Celesi(k, licenca.Id), _ => new GjendjaKompanise());
                    g.NePritje = Convert.ToInt32(r["NePritje"]);
                    g.Gabime = Convert.ToInt32(r["Gabime"]);
                    g.RegjistrimiFundit = r["Regjistrimi"] as DateTime?;
                    if (g.GabimiFundit == null || !g.GabimiFundit.StartsWith("Tërheqja", StringComparison.Ordinal))
                        g.GabimiFundit = r["GabimiFundit"] as string;
                }
            }
        }

        private static void RegjistroGrupin(LicencaAvec licenca, List<Rreshti> grupi)
        {
            var ids = string.Join(",", grupi.Select(r => r.Id));
            try
            {
                var (idKoka, nrDok) = Regjistro(licenca, grupi);
                using (SqlConnection db = Hap(licenca))
                {
                    Exec(db, null, $@"UPDATE dbo.T_POS_SHITJE SET STATUSI = 1, IDKOKASHITJE = @id, NRDOK = @nr, DTREGJISTRIMI = GETDATE(), GABIMI = NULL, DTPROVES = NULL
WHERE ID IN ({ids});
UPDATE dbo.T_POS_SHITJE_KURSORI SET DTIMPORT = GETDATE() WHERE FBCOMPANYID = @k;",
                        new SqlParameter("@id", idKoka), new SqlParameter("@nr", (object)nrDok ?? DBNull.Value), new SqlParameter("@k", grupi[0].Kompania));
                }
            }
            catch (Exception ex)
            {
                Exception e = ex is AggregateException ae && ae.InnerException != null ? ae.InnerException : ex;
                bool kalimtar = EshteKalimtar(e);
                bool pret = e is PretOrigjinalen;
                int prova = grupi.Max(r => r.Prova) + 1;
                DateTime tjetra = pret ? DateTime.Now.AddMinutes(5)
                    : kalimtar ? DateTime.Now.AddMinutes(RiprovoKalimtaret[Math.Min(prova, RiprovoKalimtaret.Length) - 1])
                    : DateTime.Now + RiprovoTePerhershmet;
                string mesazhi = kalimtar ? "Gabim i përkohshëm, do të riprovohet: " + e.Message : e.Message;
                if (!(e is GabimPerhershem) && !pret && !kalimtar)
                    log.Error(e, $"Shitja e POS {grupi[0].DocId} nuk u regjistrua");
                try
                {
                    using (SqlConnection db = Hap(licenca))
                        Exec(db, null, $"UPDATE dbo.T_POS_SHITJE SET STATUSI = @st, GABIMI = LEFT(@g, 2000), PROVA = @p, DTPROVES = @dt WHERE ID IN ({ids})",
                            new SqlParameter("@st", kalimtar || pret ? NePritje : MeGabim), new SqlParameter("@g", mesazhi ?? "Gabim i panjohur"),
                            new SqlParameter("@p", prova), new SqlParameter("@dt", tjetra));
                }
                catch (Exception ex2)
                {
                    log.Warn(ex2, "Gabimi i shitjes se POS nuk u ruajt");
                }
            }
        }

        private static bool EshteKalimtar(Exception e)
        {
            for (Exception x = e; x != null; x = x.InnerException)
            {
                if (x is SqlException sql)
                    foreach (SqlError er in sql.Errors)
                        if (er.Number == 1205 || er.Number == -2 || er.Number == 53 || er.Number == 121 || er.Number == 233
                            || er.Number == 10053 || er.Number == 10054 || er.Number == 10060 || er.Number == 40613 || er.Number == 1222)
                            return true;
                if (x is TimeoutException || x is IOException || x is System.Net.WebException || x is System.Net.Http.HttpRequestException)
                    return true;
                if (x.Message != null && (x.Message.Contains("deadlock") || x.Message.Contains("Timeout expired")))
                    return true;
            }
            return false;
        }

        // ===================== Krijimi i FSHmag =====================

        private sealed class Linja
        {
            public string Kodi, Pershkrimi, Magazina;
            public double Sasia, VleraMeTvsh, Tvsh;
            public int IdTrupiKthimi;
        }

        /// <summary>Perqindja e TVSH-se se rreshtit: vatPercent kur eshte numer, perndryshe shkronja e easyPos.</summary>
        public static double? PerqindjaTvsh(JToken rreshti)
        {
            JToken p = rreshti?["vatPercent"];
            if (p != null && (p.Type == JTokenType.Float || p.Type == JTokenType.Integer))
                return (double)p;
            string kodi = ((string)rreshti?["vatCode"] ?? "").Trim().ToUpperInvariant();
            if (kodi == "")
                return null;
            switch (kodi)
            {
                case "A": case "C": return 0;
                case "D": return 10;
                case "E": return 6;
                default: return 20;
            }
        }

        private static (int IdKoka, string NrDok) Regjistro(LicencaAvec licenca, List<Rreshti> grupi)
        {
            Rreshti i0 = grupi[0];
            if (i0.Lloji == AnulimBlerje)
                return AnuloBlerjen(licenca, i0);
            bool blerje = i0.Lloji == Blerje;
            bool kthim = i0.Lloji == "return";
            bool ditore = i0.Menyra == "daily" && !blerje;
            string shenjuesi = ditore
                ? "AVEC POS|" + string.Join("|", i0.Kompania, i0.Ndermarrja, i0.Dita.ToString("yyyy-MM-dd"), i0.Klienti, i0.Operatori, i0.Lloji, i0.Pagesa, grupi.Min(r => r.Id))
                : "AVEC POS|" + i0.Kompania + "|" + i0.DocId;

            var dbData = new DbData(licenca.EmriLidhjes);
            var dbS = new clsDatabaseShare(dbData);
            var dbA = new clsDatabaseAdmin(dbData);
            var dbK = new clsDatabaseKontabilitet(dbData);

            int nd;
            int idPerdoruesi;
            using (SqlConnection db = Hap(licenca))
            {
                object o = Skalar(db, "SELECT TOP (1) IDNDERMARJE FROM dbo.T_NDERMARJE WHERE IDSTATUSDOK <> 2 AND LTRIM(RTRIM(NDERMARJEKODI)) = @k",
                    new SqlParameter("@k", i0.Ndermarrja));
                if (o == null)
                    throw new GabimPerhershem($"Ndërmarrja me kod \"{i0.Ndermarrja}\" nuk ekziston në databazë.");
                nd = Convert.ToInt32(o);

                // idempotence: nese dokumenti u ruajt por radha s'u perditesua
                object ekz = Skalar(db, "SELECT TOP (1) IDSHITJEKOKA FROM dbo.T_KOKASHITJE WHERE IDNDERM = @nd AND IDSTATUSDOK <> 2 AND SHENIME2 = @s",
                    new SqlParameter("@nd", nd), new SqlParameter("@s", shenjuesi));
                if (ekz != null)
                {
                    int id = Convert.ToInt32(ekz);
                    return (id, Convert.ToString(Skalar(db, "SELECT NRDOK FROM dbo.T_KOKASHITJE WHERE IDSHITJEKOKA = @id", new SqlParameter("@id", id))));
                }
                idPerdoruesi = PerdoruesiTeknik(db, nd);
            }

            DateTime dtDok = ditore ? i0.Dita.Date : i0.Data.Date;
            var konf = new clsKonfigurimAmbjenti();
            string kodKonf = blerje ? KonfigurimiBlerjes(licenca, nd) : "FSHmag";
            konf.mbushKonfigAmbjSipasKod(kodKonf, nd, dbS);
            if (konf.IdKonfigAmbjente == 0)
                throw new GabimPerhershem($"Ndërmarrja nuk ka konfigurimin {kodKonf}.");

            if (MbylljePeriudhe.PeriodClosing.IsPeriodClosed(dtDok, licenca.EmriLidhjes, nd, blerje ? KategoriDokumenti.Blerje : KategoriDokumenti.Shitje, konf.IdKonfigAmbjente))
                throw new GabimPerhershem($"Periudha e {dtDok:dd/MM/yyyy} është e mbyllur.");
            var per = new clsPeriudhaKontabel(dtDok, nd, dbA);
            if (per.IdPeriudha == 0)
                throw new GabimPerhershem($"Nuk ka periudhë kontabël për {dtDok:dd/MM/yyyy}.");
            if (per.Ekycur)
                throw new GabimPerhershem($"Periudha e {dtDok:dd/MM/yyyy} është e kyçur.");
            var viti = new clsViti(nd, dtDok.Year.ToString(), dbA);
            var ndViti = new clsNdermarrjeViti(per.IdViti, nd, dbA);
            if (ndViti.IdNderViti == 0)
                throw new GabimPerhershem($"Viti {dtDok.Year} nuk është hapur për ndërmarrjen.");

            // klienti
            clsKlientFurnitor klienti = blerje ? GjejFurnitorin(licenca, nd, idPerdoruesi, i0.Te, dbK) : GjejKlientin(licenca, nd, idPerdoruesi, i0.Te, dbK);

            // rreshtat: totali me TVSH i cdo shitjeje = total i POS-it (zbritja e fatures shperndahet, diferenca ne rreshtin e fundit)
            var linjat = new List<Linja>();
            int idOrigjinale = 0;
            string nivfKthim = "";
            using (SqlConnection db = Hap(licenca))
            {
                foreach (Rreshti r in grupi)
                {
                    JObject origjinalja = null;
                    int idKokaOrig = 0;
                    if (kthim)
                    {
                        (idKokaOrig, origjinalja) = Origjinalja(db, r);
                        if (idKokaOrig != 0 && idOrigjinale == 0)
                        {
                            idOrigjinale = idKokaOrig;
                            nivfKthim = (string)(origjinalja?["fiscal"] as JObject)?["fic"] ?? "";
                        }
                    }
                    linjat.AddRange(blerje ? LinjatEBlerjes(r) : LinjatEShitjes(db, r, kthim, origjinalja, idKokaOrig));
                }
            }
            if (linjat.Count == 0)
                throw new GabimPerhershem("Shitja nuk ka rreshta.");

            if (ditore)
                linjat = linjat.GroupBy(l => (l.Kodi, l.Magazina, l.Tvsh, Cmimi: Math.Round(l.VleraMeTvsh / l.Sasia, 4), l.IdTrupiKthimi))
                    .Select(g => new Linja
                    {
                        Kodi = g.Key.Kodi, Magazina = g.Key.Magazina, Tvsh = g.Key.Tvsh, IdTrupiKthimi = g.Key.IdTrupiKthimi,
                        Pershkrimi = g.First().Pershkrimi, Sasia = g.Sum(x => x.Sasia), VleraMeTvsh = Math.Round(g.Sum(x => x.VleraMeTvsh), 2),
                    })
                    .Where(l => l.Sasia != 0)
                    .ToList();

            // trupi
            var trupi = new colTrupiShitje();
            var colSerialet = new colSerialetMagazine();
            var colKomision = new colTrupiShitje();
            var konfMag = new clsKonfigurimAmbjenti(konf.IdKonfigurimi, dbS);
            var tvshKodet = new Dictionary<double, string>();
            int j = 0;
            using (SqlConnection db = Hap(licenca))
            {
                foreach (Linja l in linjat)
                {
                    var art = Lexo(db, @"SELECT TOP (1) a.KODARTIKULLI, a.PERSHKRIMARTIKULLI, NJ = nj.KODNJESIA
FROM dbo.T_ARTIKULLI a LEFT JOIN dbo.T_NJESIARTIKULLI nj ON nj.IDNJESIA = a.NJESI1ARTIKULLI
WHERE a.IDNDERMARJE = @nd AND a.IDSTATUSDOK <> 2 AND UPPER(LTRIM(RTRIM(a.KODARTIKULLI))) = @k ORDER BY ISNULL(a.AKTIV, 1) DESC, a.IDARTIKULLI DESC",
                        new SqlParameter("@nd", nd), new SqlParameter("@k", l.Kodi));
                    if (art.Count == 0)
                    {
                        // artikulli i POS-it mungon ne Accounting (kompania POS ka artikujt e vet): krijohet nga artikulli model
                        KrijoArtikull(db, nd, idPerdoruesi, l, i0.Ndermarrja);
                        art = Lexo(db, @"SELECT TOP (1) a.KODARTIKULLI, a.PERSHKRIMARTIKULLI, NJ = nj.KODNJESIA
FROM dbo.T_ARTIKULLI a LEFT JOIN dbo.T_NJESIARTIKULLI nj ON nj.IDNJESIA = a.NJESI1ARTIKULLI
WHERE a.IDNDERMARJE = @nd AND a.IDSTATUSDOK <> 2 AND UPPER(LTRIM(RTRIM(a.KODARTIKULLI))) = @k ORDER BY ISNULL(a.AKTIV, 1) DESC, a.IDARTIKULLI DESC",
                            new SqlParameter("@nd", nd), new SqlParameter("@k", l.Kodi));
                        if (art.Count == 0)
                            throw new GabimPerhershem($"Artikulli \"{l.Kodi}\" nuk ekziston në ndërmarrjen {i0.Ndermarrja} dhe nuk u krijua.");
                    }
                    if (string.IsNullOrEmpty(art[0]["NJ"] as string))
                        throw new GabimPerhershem($"Artikulli \"{l.Kodi}\" nuk ka njësi matëse.");
                    if (string.IsNullOrWhiteSpace(l.Magazina))
                        throw new GabimPerhershem("Shitja nuk ka magazinë (locationCode).");
                    object mag = Skalar(db, "SELECT TOP (1) KODI FROM dbo.T_NJESIADMINISTRATIVE WHERE IDNDERMARJE = @nd AND IDSTATUSDOK <> 2 AND LTRIM(RTRIM(KODI)) = @k",
                        new SqlParameter("@nd", nd), new SqlParameter("@k", l.Magazina));
                    if (mag == null)
                    {
                        // magazina e POS-it mungon ne Accounting: krijohet nga magazina model (emri nga location i POS-it)
                        string emriMag = Pastro((string)(i0.Te["location"] as JObject)?["name"]);
                        KrijoMagazine(db, nd, idPerdoruesi, l.Magazina.Trim(), emriMag, ndViti.IdNderViti, per.IdPeriudha, i0.Ndermarrja);
                        mag = l.Magazina.Trim();
                    }
                    if (!tvshKodet.TryGetValue(l.Tvsh, out string kodTvsh))
                    {
                        object k = Skalar(db, @"SELECT TOP (1) KODI FROM dbo.T_TAKSAT WHERE IDNDERM = @nd AND IDLLOJTAKSE = 1 AND IDSTATUSDOK <> 2 AND ISNULL(AKTIV, 1) = 1
  AND ABS(NORMAPERQINDJE - @p) < 0.0001 ORDER BY IDTAKSA", new SqlParameter("@nd", nd), new SqlParameter("@p", l.Tvsh));
                        kodTvsh = k != null ? (string)k : l.Tvsh == 0 ? clsTaksa.kodTaksaPaTVSH : null;
                        if (kodTvsh == null)
                            throw new GabimPerhershem($"Ndërmarrja {i0.Ndermarrja} nuk ka TVSH {l.Tvsh.ToString(CultureInfo.InvariantCulture)}%.");
                        tvshKodet[l.Tvsh] = kodTvsh;
                    }
                    double vlPa = l.VleraMeTvsh / (1 + l.Tvsh / 100);
                    double cm = vlPa / l.Sasia;
                    string pershkrimi = string.IsNullOrWhiteSpace(art[0]["PERSHKRIMARTIKULLI"] as string) ? l.Pershkrimi : (string)art[0]["PERSHKRIMARTIKULLI"];
                    var t = new clsTrupiShitje();
                    clsMesazh m = t.krijoTrupShitjeImport(0, 0, "Artikull", ((string)art[0]["KODARTIKULLI"]).Trim(), pershkrimi ?? l.Kodi, "", "", (string)art[0]["NJ"],
                        l.Sasia, cm, 0, l.VleraMeTvsh, kodTvsh, vlPa, ((string)mag).Trim(), 0, 0, 0, "", dtDok, dtDok, 0, 0, 0, nd, idPerdoruesi, "", true, false, "", j,
                        konfMag, 1, 1, ref colSerialet, !blerje, "", 1, 0, "", dbData, 0, "", 0, dtDok, "", 0, false, l.IdTrupiKthimi, ref colKomision, null, false, true, 0, 0, 0);
                    if (!m.Status)
                        throw new GabimPerhershem($"Rreshti {l.Kodi}: {m.PershkrimMesazhi}");
                    if (l.IdTrupiKthimi > 0)
                    {
                        // sasia qe mund te kthehet ende nga rreshti origjinal (negative, si te faqja e kthimit)
                        object mb = Skalar(db, @"SELECT -t.SASIA - ISNULL((SELECT SUM(r.SASIA) FROM dbo.T_TRUPISHITJE r JOIN dbo.T_KOKASHITJE k ON k.IDSHITJEKOKA = r.IDSHITJEKOKA
  WHERE r.IDTRUPIKTHIMI = t.IDSHITJETRUPI AND k.IDSTATUSDOK <> 2), 0) FROM dbo.T_TRUPISHITJE t WHERE t.IDSHITJETRUPI = @id", new SqlParameter("@id", l.IdTrupiKthimi));
                        t.Sasimbetur = mb == null ? 0 : Convert.ToDouble(mb, CultureInfo.InvariantCulture);
                    }
                    trupi.Add(t);
                    j++;
                }
            }
            trupi.AddRange(colKomision);

            // pagesa: cash -> arka (e paguar me arketim automatik), card -> banka, tjeter -> detyrim
            // blerjet: detyrim ndaj furnitorit (pagesa behet ne Accounting)
            string pagesa = blerje ? "other" : i0.Pagesa, kodMenPag = "", arka = "";
            using (SqlConnection db = Hap(licenca))
            {
                if (pagesa == "cash" || pagesa == "card")
                {
                    object a = Skalar(db, @"SELECT TOP (1) KODIBANKA FROM dbo.T_BANKA WHERE IDNDERMARJE = @nd AND ISNULL(AKTIVBANKA, 1) = 1 AND LLOJARKABANKA = @l ORDER BY IDBANKA",
                        new SqlParameter("@nd", nd), new SqlParameter("@l", pagesa == "cash" ? 0 : 1));
                    arka = a == null ? "" : ((string)a).Trim();
                    if (arka == "")
                        arka = KrijoArkeBanke(db, nd, idPerdoruesi, pagesa == "card", i0.Ndermarrja);
                }
            }
            if (pagesa == "cash")
                kodMenPag = arka != "" ? "Pagese Automatike" : "Arke";
            else if (pagesa == "card")
                kodMenPag = "Karte krediti";

            // fusha te kokes
            JObject te = i0.Te;
            JObject bleresi = te["buyer"] as JObject;
            string operatori = i0.Operatori;
            var shenime = new List<string> { blerje ? "Blerje nga AVEC POS " + ((string)i0.Te["number"] ?? "").Trim() : kthim ? "Kthim nga AVEC POS" : "Shitje nga AVEC POS" };
            if (!string.IsNullOrEmpty(operatori))
                shenime.Add("Operatori: " + operatori);
            if (ditore)
                shenime.Add($"Përmbledhëse ditore {i0.Dita:dd/MM/yyyy}, {grupi.Count} dokumente");
            else
            {
                if (!string.IsNullOrWhiteSpace((string)te["note"]))
                    shenime.Add(((string)te["note"]).Trim());
                if (kthim && !string.IsNullOrWhiteSpace((string)te["reasonCode"]))
                    shenime.Add("Arsyeja: " + (string)te["reasonCode"]);
            }
            JObject fiskali = ditore || blerje ? null : te["fiscal"] as JObject;
            string nrSerial = blerje ? Shkurt(((string)te["number"] ?? "").Trim(), 100) : Shkurt((string)fiskali?["invoiceNumber"] ?? "", 100);
            string iic = (string)fiskali?["iic"] ?? "", nivf = (string)fiskali?["fic"] ?? "", eic = (string)fiskali?["eic"] ?? "";

            // numri automatik i FSH-se
            var hf = new Dictionary<string, object>();
            string nrDok = "";
            int idNrAuto = clsAtributeTrupi.merrNrAutomatikSipasKontrollitDheKonfigurimit(konf.IdKonfigAmbjente, "txtNumer", 506);
            if (idNrAuto != 0)
            {
                nrDok = clsNrAutom.merrVlerenNrAutomatik(idNrAuto, dtDok);
                if (!string.IsNullOrEmpty(nrDok))
                    hf.Add("NrDok", JsonConvert.SerializeObject(new NrAuto { kodKontrolli = "NrDok", idNrAuto = idNrAuto, vlereNrAuto = nrDok }));
            }
            if (blerje)
            {
                // fatura e blerjes mban numrin e fatures se furnitorit; pa te, numrin automatik ose ate te POS-it (BL-...)
                string nrFurnitori = Shkurt(((string)te["supplierDocNumber"] ?? "").Trim(), 50);
                if (nrFurnitori != "")
                {
                    nrDok = nrFurnitori;
                    hf.Clear();
                }
                else if (string.IsNullOrEmpty(nrDok))
                    nrDok = nrSerial != "" ? nrSerial : i0.DocId;
            }
            if (string.IsNullOrEmpty(nrDok))
                throw new GabimPerhershem("FSHmag nuk ka numër automatik (txtNumer).");

            var llog = new clsLlogari(klienti.IdLlogari, dbK);
            var mon = new clsMonedha(llog.IdMonedha, dbA);
            int idMag = -1;
            string kodMag = "";
            if (trupi.Count > 0 && trupi.All(t => t.IdMagazina == trupi[0].IdMagazina) && trupi[0].IdMagazina > 0)
            {
                idMag = trupi[0].IdMagazina;
                kodMag = trupi.Count > 0 ? linjat[0].Magazina : "";
            }
            bool meKontabilizim = clsAlternativaKushti.getAlternativa(konf.IdKonfigAmbjente, "GJK", dbS) != "Jo";
            var rm = new System.Resources.ResourceManager("Resources.Strings", System.Reflection.Assembly.Load("App_GlobalResources"));
            var ci = CultureInfo.GetCultureInfo("sq-AL");

            bool paLimitMeParë = clsKokaShitje.PaKontrollLimiti, arkNrAutoMeParë = clsKokaShitje.ArketimMeNrAutomatik;
            clsKokaShitje.PaKontrollLimiti = true;
            // arketimi automatik (cash) merr numrin nga numeruesi i arkes dhe e rrit, qe te mos dyfishohet me arketimet e app-it
            clsKokaShitje.ArketimMeNrAutomatik = true;
            try
            {
            var koka = new clsKokaShitje();
            bool gjeneroDokMag;
            clsMesazh mesazh = koka.krijoShitjePerImport(clsNivelRegjistrimi.ktheKodNivelRegjistrimi(konf.IdNivel), konf.KodKonfigAmbjente, klienti, "", dtDok, nrDok, nrSerial, dtDok,
                mon.KodiMonedha, llog.IdMonedha, 1, "", kodMenPag, 0, DateTime.Today, 1, nd,
                Shkurt((string)bleresi?["address"] ?? "", 200), "", string.Join(" · ", shenime), false, "", "", idPerdoruesi, trupi, !blerje, "", "", "", dtDok, idPerdoruesi,
                0, "", 0, "", 0, Shkurt((string)bleresi?["name"] ?? "", 100), "", false, false, dtDok, dtDok, "", 0, false, "", ndViti.IdNderViti, 0, per, out gjeneroDokMag,
                konf, idMag, kodMag, false, rm, ci, dtDok, 0, 0, 0, konfMag, "", "", "", "", "", DateTime.Now, arka, dbData, "",
                ((string)bleresi?["nipt"] ?? "").Trim(), ((string)bleresi?["town"] ?? "").Trim(), 0, false, viti.IdViti, StatusTrasferimi.PaTransferuar, false, false,
                new clsKokaShitje(), "", shenjuesi, "", "", "", DateTime.Now, new colSerialeUnikeMagazina(), dtDok, iic, nivf, 0, eic, 0, 0, "", nivfKthim);
            if (!mesazh.Status)
                throw new GabimPerhershem(mesazh.PershkrimMesazhi);

            clsMesazh ruajtja;
            bool paKontrollMeParë = clsKokaMagazina.PaKontrollGjendjeje;
            clsKokaMagazina.PaKontrollGjendjeje = true;
            try
            {
                ruajtja = koka.ruaj(0, "", !blerje, hf, per.IdPeriudha, new colKonvertimi(), gjeneroDokMag, out clsVeprimBankaKoka _, 0, StatusAprovimi.Undefined, 0,
                    out string _, out string _, out string _, new clsKokaShitje(), 0, 0, false, false, colSerialet, new clsKonfigurimAmbjenti(), new clsKokaShitje(),
                    out bool _, out bool _, out bool _, meKontabilizim, out string _, konf.KodKonfigAmbjente, false, "", idOrigjinale, false, false, "", "", "", false, false,
                    new colKokaShitje(), false, false, ref dbData, false, out string _, true, true, iic, nivf);
            }
            finally
            {
                clsKokaMagazina.PaKontrollGjendjeje = paKontrollMeParë;
            }
            if (!ruajtja.Status)
                throw new GabimPerhershem(ruajtja.PershkrimMesazhi);
            if (koka.IdShitjeKoka == 0)
                throw new GabimPerhershem("Dokumenti nuk u ruajt.");
            log.Info($"POS {i0.Kompania} -> {i0.Ndermarrja}: {(blerje ? "blerje" : kthim ? "kthim" : "shitje")} {koka.NrDok} ({grupi.Count} dok.)");
            return (koka.IdShitjeKoka, koka.NrDok);
            }
            finally
            {
                clsKokaShitje.PaKontrollLimiti = paLimitMeParë;
                clsKokaShitje.ArketimMeNrAutomatik = arkNrAutoMeParë;
            }
        }

        /// <summary>Konfigurimi i fatures se blerjes me fature hyrje magazine (FBmag, ne DRAFT "FBmagazine").</summary>
        private static string KonfigurimiBlerjes(LicencaAvec licenca, int nd)
        {
            using (SqlConnection db = Hap(licenca))
            {
                object k = Skalar(db, @"SELECT TOP (1) KODKONFIGAMBJENTE FROM dbo.T_KONFIGAMBJENTE WHERE IDNDERMARJE = @nd AND IDSTATUSDOK <> 2
  AND KODKONFIGAMBJENTE IN ('FBmag', 'FBmagazine') ORDER BY CASE KODKONFIGAMBJENTE WHEN 'FBmag' THEN 0 ELSE 1 END", new SqlParameter("@nd", nd));
                if (k == null)
                    throw new GabimPerhershem("Ndërmarrja nuk ka konfigurimin e blerjes me magazinë (FBmag / FBmagazine).");
                return ((string)k).Trim();
            }
        }

        /// <summary>Rreshtat e blerjes: kosto pa TVSH x sasi, TVSH-ja e rreshtit; totali me TVSH = totali i Manager.</summary>
        private static List<Linja> LinjatEBlerjes(Rreshti r)
        {
            var rez = new List<Linja>();
            string magazina = ((string)r.Te["locationCode"] ?? "").Trim();
            foreach (JToken l in (r.Te["lines"] as JArray) ?? new JArray())
            {
                string kodi = ((string)l["itemCode"] ?? "").Trim().ToUpperInvariant();
                double sasia = Math.Abs((double?)l["qty"] ?? 0);
                if (kodi == "" || sasia == 0)
                    continue;
                double tvsh = (double?)l["vatPercent"] ?? 0;
                double pa = (double?)l["totalNoVat"] ?? ((double?)l["unitCost"] ?? 0) * sasia;
                double me = (double?)l["total"] ?? pa * (1 + tvsh / 100);
                rez.Add(new Linja
                {
                    Kodi = kodi,
                    Pershkrimi = Pastro((string)l["description"]),
                    Magazina = magazina,
                    Sasia = sasia,
                    VleraMeTvsh = Math.Round(me, 2, MidpointRounding.AwayFromZero),
                    Tvsh = tvsh,
                });
            }
            return rez;
        }

        /// <summary>
        /// Blerja u anulua ne Manager: kur s'eshte regjistruar ende, anashkalohet; kur ka FBmag, ai anulohet me dore ne
        /// Accounting (stoku dhe kontabiliteti nuk preken automatikisht).
        /// </summary>
        private static (int, string) AnuloBlerjen(LicencaAvec licenca, Rreshti r)
        {
            string buId = (string)r.Te["buId"], sourceId = (string)r.Te["sourceId"];
            string docId = $"{buId}_purchases_{sourceId}";
            using (SqlConnection db = Hap(licenca))
            {
                var o = Lexo(db, "SELECT TOP (1) ID, STATUSI, NRDOK FROM dbo.T_POS_SHITJE WHERE FBCOMPANYID = @k AND NDERMARRJEKODI = @n AND DOCID = @d",
                    new SqlParameter("@k", r.Kompania), new SqlParameter("@n", r.Ndermarrja), new SqlParameter("@d", docId));
                if (o.Count == 0)
                    return (0, "Anuluar");
                byte st = Convert.ToByte(o[0]["STATUSI"]);
                if (st == Regjistruar)
                    throw new GabimPerhershem($"Blerja {(string)r.Te["number"]} u anulua në Manager, por është regjistruar si FBmag nr {(string)o[0]["NRDOK"]}. Anulojeni dokumentin në Accounting dhe shënojeni këtë rresht si të anashkaluar.");
                Exec(db, null, "UPDATE dbo.T_POS_SHITJE SET STATUSI = @st, GABIMI = @g, DTPROVES = NULL WHERE ID = @id",
                    new SqlParameter("@st", Anashkaluar), new SqlParameter("@g", "Blerja u anulua në Manager."), new SqlParameter("@id", Convert.ToInt64(o[0]["ID"])));
                return (0, "Anuluar");
            }
        }

        /// <summary>Rreshtat e nje shitjeje me shenjen e duhur (kthimi negativ), me totalin e POS-it te shperndare.</summary>
        private static List<Linja> LinjatEShitjes(SqlConnection db, Rreshti r, bool kthim, JObject origjinalja, int idKokaOrig)
        {
            var rez = new List<Linja>();
            JObject te = r.Te;
            double shenja = kthim ? -1 : 1;
            string magazina = ((string)te["locationCode"] ?? "").Trim();
            var lines = (te["lines"] as JArray) ?? new JArray();
            foreach (JToken l in lines)
            {
                string kodi = ((string)l["itemCode"] ?? "").Trim().ToUpperInvariant();
                double sasia = Math.Abs((double?)l["qty"] ?? 0);
                if (kodi == "" || sasia == 0)
                    continue;
                double? p = PerqindjaTvsh(l);
                if (p == null && origjinalja != null)
                    p = PerqindjaTvsh(((origjinalja["lines"] as JArray) ?? new JArray())
                        .FirstOrDefault(o => string.Equals(((string)o["itemCode"] ?? "").Trim(), kodi, StringComparison.OrdinalIgnoreCase)));
                rez.Add(new Linja
                {
                    Kodi = kodi,
                    Pershkrimi = Pastro((string)l["description"]),
                    Magazina = magazina,
                    Sasia = shenja * sasia,
                    VleraMeTvsh = shenja * Math.Abs((double?)l["total"] ?? (double?)l["unitPrice"] * sasia ?? 0),
                    Tvsh = p ?? 20,
                    IdTrupiKthimi = idKokaOrig == 0 ? 0 : RreshtiOrigjinal(db, idKokaOrig, kodi),
                });
            }
            if (rez.Count == 0)
                return rez;
            double totali = shenja * Math.Abs((double?)te["total"] ?? rez.Sum(x => Math.Abs(x.VleraMeTvsh)));
            double shuma = rez.Sum(x => x.VleraMeTvsh);
            double faktori = shuma == 0 ? 1 : totali / shuma;
            for (int k = 0; k < rez.Count; k++)
                rez[k].VleraMeTvsh = Math.Round(rez[k].VleraMeTvsh * faktori, 2, MidpointRounding.AwayFromZero);
            rez[rez.Count - 1].VleraMeTvsh = Math.Round(rez[rez.Count - 1].VleraMeTvsh + Math.Round(totali, 2, MidpointRounding.AwayFromZero) - rez.Sum(x => x.VleraMeTvsh), 2);
            return rez;
        }

        /// <summary>
        /// FSHmag i shitjes origjinale te nje kthimi (0 kur s'eshte ne radhe: shitje para dates se fillimit). Kur origjinalja
        /// eshte ende ne radhe pa u regjistruar, kthimi pret.
        /// </summary>
        private static (int, JObject) Origjinalja(SqlConnection db, Rreshti r)
        {
            JObject ret = r.Te["returnOf"] as JObject;
            string source = (string)ret?["source"], sourceId = (string)ret?["sourceId"], buId = (string)r.Te["buId"];
            if (string.IsNullOrEmpty(source) || string.IsNullOrEmpty(sourceId))
                return (0, null);
            var o = Lexo(db, "SELECT TOP (1) STATUSI, IDKOKASHITJE, TEDHENAT FROM dbo.T_POS_SHITJE WHERE FBCOMPANYID = @k AND NDERMARRJEKODI = @n AND DOCID = @d",
                new SqlParameter("@k", r.Kompania), new SqlParameter("@n", r.Ndermarrja), new SqlParameter("@d", $"{buId}_{source}_{sourceId}"));
            if (o.Count == 0)
                return (0, null);
            JObject te = JObject.Parse((string)o[0]["TEDHENAT"]);
            byte st = Convert.ToByte(o[0]["STATUSI"]);
            if (st == Regjistruar && o[0]["IDKOKASHITJE"] != null)
                return (Convert.ToInt32(o[0]["IDKOKASHITJE"]), te);
            if (st == Anashkaluar)
                return (0, te);
            throw new PretOrigjinalen("Kthimi pret regjistrimin e shitjes origjinale.");
        }

        private static int RreshtiOrigjinal(SqlConnection db, int idKoka, string kodi)
        {
            object o = Skalar(db, "SELECT TOP (1) IDSHITJETRUPI FROM dbo.T_TRUPISHITJE WHERE IDSHITJEKOKA = @k AND UPPER(LTRIM(RTRIM(KODI))) = @kod ORDER BY IDSHITJETRUPI",
                new SqlParameter("@k", idKoka), new SqlParameter("@kod", kodi));
            return o == null ? 0 : Convert.ToInt32(o);
        }

        /// <summary>buyer.nipt -> klienti me ate NIPT (krijohet si PAKICE kur mungon); customerCode -> ai klient (krijohet kur mungon); bosh -> PAKICE.</summary>
        private static clsKlientFurnitor GjejKlientin(LicencaAvec licenca, int nd, int idPerdoruesi, JObject te, clsDatabaseKontabilitet dbK)
        {
            JObject b = te["buyer"] as JObject;
            string nipt = ((string)b?["nipt"] ?? "").Trim().ToUpperInvariant();
            string kodi = ((string)te["customerCode"] ?? "").Trim();
            if (nipt != "")
            {
                using (SqlConnection db = Hap(licenca))
                {
                    object k = Skalar(db, @"SELECT TOP (1) KODKLIENTFURNITOR FROM dbo.T_KLIENTFURNITOR WHERE IDNDERMARJE = @nd AND LLOJIKF = 1 AND IDSTATUSDOK <> 2
  AND UPPER(LTRIM(RTRIM(NIPTKF))) = @n ORDER BY ISNULL(AKTIVKF, 1) DESC, IDKLIENTFURNITOR", new SqlParameter("@nd", nd), new SqlParameter("@n", nipt));
                    if (k != null)
                        return new clsKlientFurnitor(((string)k).Trim(), nd, dbK);
                }
                return KrijoKlient(licenca, nd, idPerdoruesi, null, nipt, b, dbK);
            }
            if (kodi != "")
            {
                // kontrolli para konstruktorit: clsKlientFurnitor hedh gabimin e vet kur kodi mungon
                using (SqlConnection db = Hap(licenca))
                    if (Skalar(db, "SELECT TOP (1) 1 FROM dbo.T_KLIENTFURNITOR WHERE IDNDERMARJE = @nd AND IDSTATUSDOK <> 2 AND KODKLIENTFURNITOR = @k",
                            new SqlParameter("@nd", nd), new SqlParameter("@k", kodi)) == null)
                    {
                        // klienti i POS-it mungon ne Accounting (te dhenat baze vijne nga gjetke): krijohet me kodin dhe
                        // te dhenat e POS-it (customer nga avecSalesOutbox; pa to emri = kodi)
                        JObject c = te["customer"] as JObject;
                        string niptC = ((string)c?["nipt"] ?? "").Trim().ToUpperInvariant();
                        return KrijoKlient(licenca, nd, idPerdoruesi, kodi, niptC, c, dbK);
                    }
                return new clsKlientFurnitor(kodi, nd, dbK);
            }
            var pakice = new clsKlientFurnitor("PAKICE", nd, dbK);
            if (pakice.IdKlientFurnitor == 0)
                throw new GabimPerhershem("Mungon klienti PAKICE në këtë ndërmarrje.");
            return pakice;
        }

        /// <summary>
        /// Furnitori i blerjes: sipas NIPT-it, kodit te Manager ose emrit (vetem furnitore); kur mungon krijohet me llogarine
        /// 401 (modeli i kartes nga PAKICE).
        /// </summary>
        private static clsKlientFurnitor GjejFurnitorin(LicencaAvec licenca, int nd, int idPerdoruesi, JObject te, clsDatabaseKontabilitet dbK)
        {
            JObject s = te["supplier"] as JObject;
            string nipt = ((string)te["supplierNipt"] ?? (string)s?["nipt"] ?? "").Trim().ToUpperInvariant();
            string kodi = ((string)te["supplierCode"] ?? "").Trim();
            string emri = Pastro((string)te["supplierName"] ?? (string)s?["name"]);
            using (SqlConnection db = Hap(licenca))
            {
                object k = null;
                if (nipt != "")
                    k = Skalar(db, @"SELECT TOP (1) KODKLIENTFURNITOR FROM dbo.T_KLIENTFURNITOR WHERE IDNDERMARJE = @nd AND ISNULL(LLOJIKF, 0) <> 1 AND IDSTATUSDOK <> 2
  AND UPPER(LTRIM(RTRIM(NIPTKF))) = @v ORDER BY ISNULL(AKTIVKF, 1) DESC, IDKLIENTFURNITOR", new SqlParameter("@nd", nd), new SqlParameter("@v", nipt));
                if (k == null && kodi != "")
                    k = Skalar(db, @"SELECT TOP (1) KODKLIENTFURNITOR FROM dbo.T_KLIENTFURNITOR WHERE IDNDERMARJE = @nd AND ISNULL(LLOJIKF, 0) <> 1 AND IDSTATUSDOK <> 2
  AND KODKLIENTFURNITOR = @v", new SqlParameter("@nd", nd), new SqlParameter("@v", kodi));
                if (k == null && emri != "")
                    k = Skalar(db, @"SELECT TOP (1) KODKLIENTFURNITOR FROM dbo.T_KLIENTFURNITOR WHERE IDNDERMARJE = @nd AND ISNULL(LLOJIKF, 0) <> 1 AND IDSTATUSDOK <> 2
  AND LTRIM(RTRIM(EMERTIMIKF)) = @v ORDER BY ISNULL(AKTIVKF, 1) DESC, IDKLIENTFURNITOR", new SqlParameter("@nd", nd), new SqlParameter("@v", emri));
                if (k != null)
                    return new clsKlientFurnitor(((string)k).Trim(), nd, dbK);
                // kodi i ri: kodi i Manager, NIPT-i ose nga emri; kur e ka nje klient, me prapashtese -F
                string baza = kodi != "" ? kodi : nipt != "" ? nipt : "F-" + new string(emri.ToUpperInvariant().Where(char.IsLetterOrDigit).Take(16).ToArray());
                if (baza == "F-")
                    throw new GabimPerhershem("Blerja nuk ka furnitor (kod, NIPT ose emër).");
                string kodiRi = baza;
                for (int n = 1; Skalar(db, "SELECT TOP (1) 1 FROM dbo.T_KLIENTFURNITOR WHERE IDNDERMARJE = @nd AND KODKLIENTFURNITOR = @k",
                    new SqlParameter("@nd", nd), new SqlParameter("@k", kodiRi)) != null; n++)
                    kodiRi = baza + (n == 1 ? "-F" : "-F" + n);
                var b = new JObject { ["name"] = emri, ["address"] = (string)s?["address"] ?? "", ["town"] = (string)s?["town"] ?? "" };
                return KrijoKlient(licenca, nd, idPerdoruesi, kodiRi, nipt, b, dbK, true);
            }
        }

        /// <summary>
        /// Krijon klientin nga te dhenat e POS-it, me modelin e llogarise te PAKICE. <paramref name="kodiPos"/> null = bleres me
        /// NIPT (kodi = NIPT-i); perndryshe kodi i klientit te POS-it.
        /// </summary>
        private static clsKlientFurnitor KrijoKlient(LicencaAvec licenca, int nd, int idPerdoruesi, string kodiPos, string nipt, JObject b, clsDatabaseKontabilitet dbK, bool furnitor = false)
        {
            string pershkrimi = (furnitor ? "Furnitori " : "") + (kodiPos == null ? $"me NIPT {nipt}" : $"me kod \"{kodiPos}\"");
            var kf = new clsKlientFurnitor("PAKICE", nd, dbK);
            if (kf.IdKlientFurnitor == 0)
                throw new GabimPerhershem($"Klienti {pershkrimi} nuk ekziston dhe nuk krijohet dot: mungon klienti PAKICE (modeli i llogarisë).");
            string kodi = kodiPos ?? nipt;
            if (kodiPos == null)
                using (SqlConnection db = Hap(licenca))
                    if (Skalar(db, "SELECT TOP (1) 1 FROM dbo.T_KLIENTFURNITOR WHERE IDNDERMARJE = @nd AND KODKLIENTFURNITOR = @k", new SqlParameter("@nd", nd), new SqlParameter("@k", kodi)) != null)
                        kodi = nipt + "-K";
            string emri = Shkurt(Pastro((string)b?["name"]), 200);
            if (emri == "")
                emri = kodiPos ?? nipt;
            int idQyteti = 0;
            string qyteti = ((string)b?["town"] ?? "").Trim();
            if (qyteti != "")
                using (SqlConnection db = Hap(licenca))
                {
                    object q = Skalar(db, "SELECT TOP (1) IDQYTETI FROM dbo.T_QYTETI WHERE IDNDERMARJE = @nd AND IDSTATUSDOK <> 2 AND (QYTETIEMRI = @q OR QYTETIKODI = @q)",
                        new SqlParameter("@nd", nd), new SqlParameter("@q", qyteti));
                    idQyteti = q == null ? 0 : Convert.ToInt32(q);
                }
            kf.IdKlientFurnitor = 0;
            kf.KodKlientFurnitor = kodi;
            if (furnitor)
            {
                // furnitor: llogaria 401, pa grupet / nivelet e klienteve te PAKICE
                int id401 = clsLlogari.mbushIDLlogariSipasKodit("401", nd);
                if (id401 <= 0)
                    throw new GabimPerhershem($"{pershkrimi} nuk krijohet dot: mungon llogaria 401 (Furnitorë).");
                kf.LlojiKF = false;
                kf.IdLlogari = id401;
                kf.NrLlogKlientFurnitor = "401";
                kf.Idgrupim1kf = 0;
                kf.Idgrupim2kf = 0;
                kf.Idgrupim3kf = 0;
                kf.IdNivelCmimi = 0;
                kf.IdKategoriKlienti = 0;
            }
            kf.EmertimiKF = emri;
            kf.EmerKerkimiKF = emri;
            kf.EmertimFature = emri;
            kf.NiptiKF = nipt;
            kf.QytetiKF = idQyteti;
            kf.ShtetiKF = ((string)b?["country"] ?? "").Trim();
            kf.KodIntegrimi = "";
            kf.IdPerdoruesi = idPerdoruesi;
            kf.IdKrijuesi = idPerdoruesi;
            kf.IdStatusDok = 1;
            kf.AktivKF = true;
            kf.LimitBllokues = 0;
            kf.LimitParalajmerues = 0;
            kf.HfArkiva = null;
            kf.OColKontaktet = new colKontaktiKlientFurnitor();
            kf.OColBuxhetet = new colBuxhetet();
            kf.OColVleratFushatShtese = new colVleraFushaShtese();
            kf.OColLidhjetAutorizim = new colLidhjetAutorizim();
            kf.OColAdresat = new colAdresatKlientFurnitor();
            string adresa = ((string)b?["address"] ?? "").Trim();
            if (adresa != "")
                kf.OColAdresat.Add(new clsAdresaKlientFurnitor { IdTipAdrese = 1, Adresa = Shkurt(adresa, 200), KodiPostar = "" });
            typeof(clsKlientFurnitor).GetField("_colMarreveshjet", System.Reflection.BindingFlags.NonPublic | System.Reflection.BindingFlags.Instance)
                ?.SetValue(kf, new colMarreveshjetPerKlient());
            typeof(clsKlientFurnitor).GetField("_oArkiva", System.Reflection.BindingFlags.NonPublic | System.Reflection.BindingFlags.Instance)
                ?.SetValue(kf, new colArkiva());
            clsMesazh m = kf.Ruaj(null, false, "", "", "", "");
            if (!m.Status || kf.IdKlientFurnitor == 0)
                throw new GabimPerhershem($"{(furnitor ? "" : "Klienti ")}{pershkrimi} nuk u krijua: {m.PershkrimMesazhi}");
            log.Info($"U krijua klienti {kodi} ({emri}) nga shitjet e POS");
            return new clsKlientFurnitor(kodi, nd, dbK);
        }

        /// <summary>
        /// Krijon magazinen e POS-it qe mungon: kodi dhe emri nga POS-i (pa emer = kodi), te tjerat (dega, lloji, ndjekja e
        /// gjendjes, konfigurimi) nga magazina aktive me e fundit e ndermarrjes.
        /// </summary>
        /// <summary>
        /// Krijon arken (cash) ose banken (karte) qe mungon ne ndermarrje, si ne faqen Arka/Banka: llogaria 5311/531 (arka)
        /// ose 5121/512 (banka), monedha e llogarise, konfigurimi ARC/B. Kthen kodin e krijuar.
        /// </summary>
        private static string KrijoArkeBanke(SqlConnection db, int nd, int idPerdoruesi, bool banke, string ndermarrja)
        {
            string emri = banke ? "Banka" : "Arka";
            string[] llogarite = banke ? new[] { "5121", "512" } : new[] { "5311", "531" };
            string llog = llogarite.FirstOrDefault(k => clsLlogari.ekzistonLlogari(k, nd) && clsLlogari.eshteLlogariAktive(k, nd));
            if (llog == null)
                throw new GabimPerhershem($"{emri} mungon në ndërmarrjen {ndermarrja} dhe nuk krijohet dot: s'ka llogari aktive {string.Join("/", llogarite)}.");
            var konf = new clsKonfigurimAmbjenti();
            konf.mbushKonfigAmbjSipasKod(banke ? "B" : "ARC", nd);
            if (konf.IdKonfigAmbjente <= 0)
                throw new GabimPerhershem($"{emri} mungon në ndërmarrjen {ndermarrja} dhe nuk krijohet dot: s'ka konfigurim {(banke ? "B" : "ARC")}.");
            string kodi = banke ? "BANKA" : "ARKA";
            for (int n = 2; Skalar(db, "SELECT 1 FROM dbo.T_BANKA WHERE IDNDERMARJE = @nd AND LTRIM(RTRIM(KODIBANKA)) = @k",
                     new SqlParameter("@nd", nd), new SqlParameter("@k", kodi)) != null; n++)
                kodi = (banke ? "BANKA" : "ARKA") + n;
            int idLlog = clsLlogari.mbushIDLlogariSipasKodit(llog, nd);
            int idMon = new clsLlogari(llog, nd).IdMonedha;
            var b = new clsBanka(0, kodi, emri, 1, "", "", 0, "Krijuar nga shitjet e AVEC POS", true, idLlog, idMon, "", "", "", "", "", "", "", "", "", "", "",
                idPerdoruesi, 0, nd, banke, "", konf.IdKonfigAmbjente, 0, 1, "", "", "", "", "", new colLidhjetAutorizim(), "", "", null, null, false);
            clsMesazh m = b.ruaj();
            if (!m.Status || b.IdBanka <= 0)
                throw new GabimPerhershem($"{emri} \"{kodi}\" nuk u krijua: {m.PershkrimMesazhi}");
            log.Info($"U krijua {emri.ToLower()} {kodi} (llogaria {llog}) ne ndermarrjen {ndermarrja} nga shitjet e POS");
            return kodi;
        }

        private static void KrijoMagazine(SqlConnection db, int nd, int idPerdoruesi, string kodi, string emri, int idNderViti, int idPeriudha, string ndermarrja)
        {
            object model = Skalar(db, @"SELECT TOP (1) LTRIM(RTRIM(KODI)) FROM dbo.T_NJESIADMINISTRATIVE
WHERE IDNDERMARJE = @nd AND IDSTATUSDOK <> 2 AND ISNULL(AKTIV, 1) = 1 AND LTRIM(RTRIM(ISNULL(KODI, ''))) <> '' ORDER BY IDNJESIADM DESC", new SqlParameter("@nd", nd));
            if (model == null)
                throw new GabimPerhershem($"Magazina \"{kodi}\" nuk ekziston në ndërmarrjen {ndermarrja} dhe nuk krijohet dot: ndërmarrja s'ka asnjë magazinë model.");
            var mag = new clsNjesiAdministrative((string)model, nd);
            if (mag.IdNjesiAdministrative <= 0)
                throw new GabimPerhershem($"Magazina model \"{model}\" nuk u lexua.");
            var konfMag = new clsKonfigurimAmbjenti();
            konfMag.mbushKonfigAmbjSipasKod("MAG", nd);
            mag.IdNjesiAdministrative = 0;
            mag.Kodi = kodi;
            mag.Pershkrimi = Shkurt(emri == "" ? kodi : emri, 200);
            mag.Aktiv = true;
            mag.IdPerdorues = idPerdoruesi;
            mag.IdMagPrind = 0;
            mag.Adresa = "";
            mag.Telefon = "";
            mag.Email = "";
            mag.Koordinata = "";
            mag.Shenime = "Krijuar nga shitjet e AVEC POS";
            mag.IdElementiPerIntegrim = 0;
            mag.ColHistorik = new colHistorikStatusMagazine();
            mag.OColLidhjetAutorizim = new colLidhjetAutorizim();
            mag.OColVleratFushatShtese = new colVleraFushaShtese();
            mag.OArkiva = new colArkiva();
            mag.HfArkiva = null;
            if (konfMag.IdKonfigAmbjente > 0)
                mag.IdKonfig = konfMag.IdKonfigAmbjente;
            clsMesazh m = mag.ruajMagazine(new Dictionary<string, object>(), idNderViti, idPeriudha, konfMag.IdKonfigAmbjente > 0 ? konfMag.IdNivel : 0);
            if (!m.Status || mag.IdNjesiAdministrative <= 0)
                throw new GabimPerhershem($"Magazina \"{kodi}\" nuk u krijua: {m.PershkrimMesazhi}");
            log.Info($"U krijua magazina {kodi} ({mag.Pershkrimi}) ne ndermarrjen {ndermarrja} nga shitjet e POS (model {model})");
        }

        /// <summary>
        /// Krijon artikullin e POS-it qe mungon: kodi, pershkrimi dhe TVSH-ja nga rreshti i shitjes; klasa, njesia, skema
        /// kontabel, llogarite dhe metoda e kostos nga artikulli model (i fundit aktiv i klases me te perdorur, jo recete).
        /// </summary>
        private static void KrijoArtikull(SqlConnection db, int nd, int idPerdoruesi, Linja l, string ndermarrja)
        {
            object model = Skalar(db, @"SELECT TOP (1) a.KODARTIKULLI FROM dbo.T_ARTIKULLI a
JOIN (SELECT TOP (1) KLASA FROM dbo.T_ARTIKULLI WHERE IDNDERMARJE = @nd AND IDSTATUSDOK <> 2 AND ISNULL(AKTIV, 1) = 1 AND ISNULL(KLASA, 0) <> 4
      GROUP BY KLASA ORDER BY COUNT(*) DESC) k ON k.KLASA = a.KLASA
WHERE a.IDNDERMARJE = @nd AND a.IDSTATUSDOK <> 2 AND ISNULL(a.AKTIV, 1) = 1 AND a.NJESI1ARTIKULLI IS NOT NULL
ORDER BY a.IDARTIKULLI DESC", new SqlParameter("@nd", nd));
            if (model == null)
                throw new GabimPerhershem($"Artikulli \"{l.Kodi}\" nuk ekziston në ndërmarrjen {ndermarrja} dhe nuk krijohet dot: ndërmarrja s'ka asnjë artikull model.");
            object t = Skalar(db, @"SELECT TOP (1) KODI FROM dbo.T_TAKSAT WHERE IDNDERM = @nd AND IDLLOJTAKSE = 1 AND IDSTATUSDOK <> 2 AND ISNULL(AKTIV, 1) = 1
  AND ABS(NORMAPERQINDJE - @p) < 0.0001 ORDER BY IDTAKSA", new SqlParameter("@nd", nd), new SqlParameter("@p", Math.Abs(l.Tvsh)));
            string kodTvsh = t != null ? (string)t : l.Tvsh == 0 ? clsTaksa.kodTaksaPaTVSH : null;
            if (kodTvsh == null)
                throw new GabimPerhershem($"Ndërmarrja {ndermarrja} nuk ka TVSH {l.Tvsh.ToString(CultureInfo.InvariantCulture)}%.");

            var modeli = new clsArtikulli(((string)model).Trim(), nd, new clsDatabaseInventari());
            modeli.IdArtikulli = 0;   // vetem si model: asnje lidhje (detajime, gjendje, autorizime) me artikullin ekzistues
            string kodi = l.Kodi;
            string emri = Shkurt(string.IsNullOrWhiteSpace(l.Pershkrimi) ? l.Kodi : l.Pershkrimi.Trim(), 200);
            var rm = new System.Resources.ResourceManager("Resources.Strings", System.Reflection.Assembly.Load("App_GlobalResources"));
            var ci = CultureInfo.GetCultureInfo("sq-AL");
            clsArtikulli art = new clsArtikulli().krijoArtikullPerImport(
                artEkzistues: modeli,
                kodArtikulli: kodi,
                pershkrimArtikulli: emri,
                pershkrimiAngArtikulli: emri,
                kodiDoganorArtikulli: null,
                vendodhjeArtikulli: null,
                kodkodifikimi1: null,
                kodkodifikimi2: null,
                origjineArtikulli: null,
                kodnjesi1: null,
                kodnjesi2: null,
                koeficientArtikulli: null,
                kodfurntori: null,
                peshaBrutoArtikulli: null,
                peshaNetoArtikulli: null,
                detajimArtikulli: false,
                pershkrimklasa: null,
                kodiskema: null,
                nrLlogInv: null,
                nrLlogBlerje: null,
                nrLlogShitje: null,
                nrLlogTeTrete: null,
                nrLlogShpe: null,
                nrLlogAmort: null,
                nrLlogPak: null,
                nrLlogRez: null,
                nrLlogPakRez: null,
                minimumArtikulli: null,
                maximumArtikulli: null,
                pershkrimmetodekostoje: null,
                llogaritjaKMSHArtikulli: null,
                zevendesimAutomatikArtikulli: null,
                idPerdoruesi: idPerdoruesi,
                aktiv: true,
                kontrollGjendje: null,
                kontrollCmimi: null,
                kontrollGjendjeArtikulli: null,
                colArtikujPerberes: new colArtikulliPerberes(),
                oColFurnitoreArtikujsh: new colFurnitoreArtikujsh(),
                oColArtikujtZevendesues: new colArtikujtZevendesues(),
                oColVleratFushaShtese: new colVleraFushaShtese(),
                oColBuxhetet: new colBuxhetet(),
                detajim1: null,
                llojiArt: null,
                idNdermarje: nd,
                Tvsh: kodTvsh,
                idKonfgAmbienti: null,
                autorizimet: "",
                shtim: true,
                sasinjesi: null,
                scrap: null,
                prodhimmeporosi: false,
                kategoridetajimi: null,
                kontrolloekzistence: true,
                kategoridetajimi2: null,
                kontrollGjendjeDetajim2: null,
                objektiva: null,
                detajim2: null,
                magazina: null,
                rezervueshem: null,
                llojgarancie: null,
                garancia: null,
                iShitshem: null,
                meserial: false,
                mbetjeshitshme: null,
                rm: rm,
                ci: ci,
                oColKodbare: new colKodbare(),
                perPeshore: null,
                pershkrimFurnitori: null,
                siperfaqjam2: null,
                nrKontrate: null,
                nrPasurie: null,
                zonaKadastrale: null,
                shasi: null,
                marka: null,
                modeli: null,
                vitProdhimi: null,
                tedhenateknike: null,
                meBarkodLogjik: null,
                skemaBarkodit: null,
                kodkodifikimi3: null,
                artikullIVjeter: null,
                colArtikujVfone: new colArtikullVfone(),
                formatSeriali: null,
                merezerveriv: null,
                KaraktereTAC: null,
                llogaritKomision: null,
                nrLlogariKomisioni: null,
                stokuMaxVfOne: null,
                kodiibarit: null,
                irimbursueshem: null);
            clsMesazh m = art.ruaj(new Dictionary<string, object>(), new colCmimeArtikujsh(), new clsArtikullPerberesTemplateKoka(), false, "0", "", "IDARTIKULLI", "");
            if (!m.Status)
                throw new GabimPerhershem($"Artikulli \"{kodi}\" nuk u krijua: {m.PershkrimMesazhi}");
            log.Info($"U krijua artikulli {kodi} ({emri}) ne ndermarrjen {ndermarrja} nga shitjet e POS (model {model})");
        }

        /// <summary>Perdoruesi qe shfaqet si krijues: i pari aktiv me licence per ndermarrjen (konfig/admin me perparesi).</summary>
        private static int PerdoruesiTeknik(SqlConnection db, int nd)
        {
            foreach (var r in Lexo(db, @"SELECT IDPERDORUES FROM dbo.T_PERDORUESI WHERE PERDORUESAKTIV = 1 AND IDSTATUSDOK <> 2
ORDER BY CASE WHEN PERDORUESUSERNAME = 'konfig' THEN 0 ELSE 1 END, IDPERDORUES"))
            {
                int id = Convert.ToInt32(r["IDPERDORUES"]);
                if (clsPerdorues.kaLicencePerIdNdermarje(nd, id))
                    return id;
            }
            throw new GabimPerhershem("Nuk ka përdorues aktiv me të drejta në këtë ndërmarrje.");
        }

        // ===================== Faqja "Shitjet nga POS" =====================

        /// <summary>Radha per ndermarrjen (kodi) e databazes se lidhjes, sipas statusit (null = te gjitha) dhe dates.</summary>
        public static DataTable Lista(string emriLidhjes, string kodiNdermarrjes, int? statusi, DateTime nga, DateTime deri)
        {
            using (var db = new SqlConnection(ConnectionStringsManager.Instance.GetConnectionString(emriLidhjes)))
            using (var cmd = new SqlCommand(@"IF OBJECT_ID('dbo.T_POS_SHITJE', 'U') IS NULL
    SELECT TOP (0) CAST(NULL AS bigint) AS ID;
ELSE
SELECT s.ID, s.DTSHITJES, s.LLOJI, s.MENYRA, s.DOCID, s.NRFISKAL, s.TOTALI, s.FISKALE, s.OPERATORI, s.KLIENTI, s.STATUSI, s.GABIMI, s.PROVA,
       s.DTPROVES, s.IDKOKASHITJE, s.NRDOK, s.DTREGJISTRIMI, s.FBCOMPANYID
FROM dbo.T_POS_SHITJE s
WHERE s.NDERMARRJEKODI = @n AND s.DITA BETWEEN @nga AND @deri AND (@st IS NULL OR s.STATUSI = @st)
ORDER BY s.DTSHITJES DESC, s.ID DESC", db) { CommandTimeout = 60 })
            {
                cmd.Parameters.AddWithValue("@n", kodiNdermarrjes ?? "");
                cmd.Parameters.AddWithValue("@nga", nga.Date);
                cmd.Parameters.AddWithValue("@deri", deri.Date);
                cmd.Parameters.Add(new SqlParameter("@st", SqlDbType.TinyInt) { Value = (object)statusi ?? DBNull.Value });
                var t = new DataTable();
                new SqlDataAdapter(cmd).Fill(t);
                return t;
            }
        }

        /// <summary>Kthen ne pritje rreshtat me gabim (te gjithe te ndermarrjes ose vetem ata te dhene) dhe nis nje cikel.</summary>
        public static int Riprovo(string emriLidhjes, string kodiNdermarrjes, IEnumerable<long> idet = null)
        {
            var lista = idet?.ToList();
            using (var db = new SqlConnection(ConnectionStringsManager.Instance.GetConnectionString(emriLidhjes)))
            {
                db.Open();
                string kushti = lista != null && lista.Count > 0 ? " AND ID IN (" + string.Join(",", lista.Select(x => x.ToString(CultureInfo.InvariantCulture))) + ")" : "";
                int n = Exec(db, null, "UPDATE dbo.T_POS_SHITJE SET STATUSI = 0, DTPROVES = NULL, PROVA = 0 WHERE NDERMARRJEKODI = @n AND STATUSI = 2" + kushti,
                    new SqlParameter("@n", kodiNdermarrjes ?? ""));
                if (n > 0)
                    ThreadPool.QueueUserWorkItem(_ => NjeCikel());
                return n;
            }
        }

        // ===================== Ndihmese =====================

        /// <summary>Kontekst kerkese per kodin e regjistrimeve (lidhja merret nga claim-i conStringName, si te RestApi).</summary>
        private static IDisposable Konteksti(string emriLidhjes)
        {
            HttpContext vjeter = HttpContext.Current;
            var ctx = new HttpContext(new HttpRequest("", "http://localhost/", ""), new HttpResponse(TextWriter.Null));
            ctx.User = new ClaimsPrincipal(new ClaimsIdentity(new[] { new Claim(MyConnectionsManager.ConStringNameCacheKey, emriLidhjes) }, "Bearer"));
            HttpContext.Current = ctx;
            return new Rikthim(() => HttpContext.Current = vjeter);
        }

        private sealed class Rikthim : IDisposable
        {
            private readonly Action veprimi;
            public Rikthim(Action veprimi) { this.veprimi = veprimi; }
            public void Dispose() => veprimi();
        }

        private static string Shkurt(string s, int n) => s == null ? null : s.Length <= n ? s : s.Substring(0, n);

        /// <summary>Emrat/pershkrimet nga POS-i: pa hapesira ne fillim/fund dhe pa hapesira te njepasnjeshme (Accounting i refuzon).</summary>
        private static string Pastro(string s) => System.Text.RegularExpressions.Regex.Replace(s ?? "", @"\s+", " ").Trim();

        private static List<Dictionary<string, object>> Lexo(SqlConnection db, string sql, params SqlParameter[] p)
        {
            var rez = new List<Dictionary<string, object>>();
            using (var cmd = new SqlCommand(sql, db) { CommandTimeout = 60 })
            {
                cmd.Parameters.AddRange(p);
                using (SqlDataReader r = cmd.ExecuteReader())
                    while (r.Read())
                    {
                        var d = new Dictionary<string, object>(r.FieldCount);
                        for (int i = 0; i < r.FieldCount; i++)
                            d[r.GetName(i)] = r.IsDBNull(i) ? null : r.GetValue(i);
                        rez.Add(d);
                    }
            }
            return rez;
        }

        private static object Skalar(SqlConnection db, string sql, params SqlParameter[] p)
        {
            using (var cmd = new SqlCommand(sql, db) { CommandTimeout = 60 })
            {
                cmd.Parameters.AddRange(p);
                object o = cmd.ExecuteScalar();
                return o == DBNull.Value ? null : o;
            }
        }

        private static int Exec(SqlConnection db, SqlTransaction tx, string sql, params SqlParameter[] p)
        {
            using (var cmd = new SqlCommand(sql, db, tx) { CommandTimeout = 120 })
            {
                cmd.Parameters.AddRange(p);
                return cmd.ExecuteNonQuery();
            }
        }
    }
}
