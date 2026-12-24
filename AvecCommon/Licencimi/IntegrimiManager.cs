using System;
using System.Collections.Concurrent;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Globalization;
using System.Linq;
using System.Net.Http;
using System.Security.Cryptography;
using System.Text;
using System.Threading;
using System.Web.Configuration;
using Avec.Infrastructure.Data.AdoNet;
using Newtonsoft.Json;
using Newtonsoft.Json.Linq;
using NLog;

namespace DbCore.IMBUtils.Licencimi
{
    /// <summary>Gjendja e integrimit me Avec Manager per nje ndermarrje, per faqen e integrimit dhe treguesin ne krye.</summary>
    public sealed class GjendjaIntegrimit
    {
        /// <summary>Ndermarrja e zgjedhur eshte ajo qe Manager ka vendosur per kete kompani (Data Source).</summary>
        public bool Aktiv { get; set; }
        public string IdKompanie { get; set; }
        public string EmriKompanise { get; set; }
        /// <summary>Kodi i ndermarrjes qe kerkon Manager (bosh kur Manager s'ka vendosur asnje).</summary>
        public string KodiNeManager { get; set; }
        public bool PauzuarNgaManager { get; set; }
        public DateTime? SyncPlote { get; set; }
        public DateTime? SyncFundit { get; set; }
        public bool KerkohetPlote { get; set; }
        public string Gabimi { get; set; }
        public DateTime? DtGabimi { get; set; }
        /// <summary>Databaza nuk ka ende skriptin 19 (Change Tracking + tabelat e integrimit).</summary>
        public bool MungonInfrastruktura { get; set; }
        /// <summary>Ndryshime te databazes qe ende nuk jane derguar (versione Change Tracking).</summary>
        public bool KaNdryshimeNePritje { get; set; }
        /// <summary>Gjendja e cdo entiteti (ITEM, CUSTOMER, ...), ne rradhen e faqes.</summary>
        public List<GjendjaEntitetit> Entitetet { get; } = new List<GjendjaEntitetit>();
    }

    public sealed class GjendjaEntitetit
    {
        public string Entiteti { get; set; }
        public string Emri { get; set; }
        /// <summary>false kur entiteti nuk dergohet per kete kompani (konfigurimi i licences).</summary>
        public bool Aktiv { get; set; } = true;
        /// <summary>Dokumente ne Firebase sipas dergimit te fundit.</summary>
        public int Dokumente { get; set; }
        /// <summary>Sinkronizimi i fundit i suksesshem.</summary>
        public DateTime? SyncFundit { get; set; }
        public string Gabimi { get; set; }
        public DateTime? DtGabimi { get; set; }
    }

    /// <summary>
    /// Nje kompani e AVEC OPERATIONS e lidhur me nje ndermarrje te kesaj databaze: ndermarrja i jep te dhenat baze
    /// (<see cref="TeDhenat"/>) dhe/ose merr shitjet e saj. Disa ndermarrje mund te lidhen me disa kompani.
    /// </summary>
    public sealed class KompaniPos
    {
        public string IdKompanie { get; set; }
        public string Emri { get; set; }
        /// <summary>Lidhja e te dhenave baze; null kur kjo ndermarrje vetem merr shitjet e kompanise.</summary>
        public LidhjaPos TeDhenat { get; set; }
        public bool Shitjet { get; set; }
    }

    /// <summary>
    /// Integrimi i te dhenave baze me Avec Manager (Firebase): artikuj, kliente, magazina, kategori dhe grupe shkojne ne
    /// companies/{id}/ITEM | CUSTOMER | LOCATION | ITEM_CATEGORY | ITEM_GROUP, ne formatin e INTEGRIM-F5, permes funksionit
    /// avecMasterData te manager-backend (i njejti celes instalimi si licencat).
    /// <para>Lidhja: nje kompani ne Firebase (licence) = nje databaze + kodi i ndermarrjes qe Manager vendos te Data Source.</para>
    /// <para>Ndryshimet kapen me SQL Server Change Tracking (skripti docs/sql/draft/19), pa prekur ruajtjen: cdo 3 sekonda
    /// lexohet versioni i databazes dhe, kur ka ndryshuar, llogariten dokumentet e prekura dhe dergohen vetem ato qe ndryshojne
    /// (krahasim me hash-in e dergimit te fundit ne T_INTEGRIM_FIREBASE_DOK). Kur Firebase nuk arrihet versioni nuk perparon,
    /// keshtu qe asgje nuk humbet. Sync i plote: ne lidhjen e pare, me kerkese nga faqja e integrimit, ose kur ndryshimet jane me te
    /// vjetra se ruajtja e Change Tracking; per te njejten kompani edhe ky dergon vetem diferencat (rishkrim i plote vetem ne lidhjen e pare
    /// ose kur ndryshon kompania). Nje kontroll i plote (vetem diferencat) behet nje here ne dite, per cmimet me data.</para>
    /// </summary>
    public static class IntegrimiManager
    {
        private static readonly TimeSpan Intervali = TimeSpan.FromSeconds(3);
        private static readonly TimeSpan KontrollPlotCdo = TimeSpan.FromHours(24);
        private static readonly TimeSpan JoNeKeteServer = TimeSpan.FromMinutes(10);
        private static readonly TimeSpan GjendjaManagerCdo = TimeSpan.FromMinutes(1);
        private const int Copa = 1000;   // avecMasterData pranon deri ne 2000 dokumente per thirrje
        private const int MaxThirrje = 2000;
        private static readonly HttpClient klienti = new HttpClient { Timeout = TimeSpan.FromSeconds(120) };
        private static readonly Logger log = LogManager.GetLogger("IntegrimiManager");
        private static readonly ConcurrentDictionary<string, GjendjaLokale> gjendjet = new ConcurrentDictionary<string, GjendjaLokale>();
        private static Timer kohematesi;
        private static int neEkzekutim;

        private static readonly string[] Entitetet = { "LOCATION", "ITEM_GROUP", "ITEM_CATEGORY", "CUSTOMER", "ITEM" };

        // Tabelat me Change Tracking (skripti 19); nese njera ka ndryshime me te vjetra se ruajtja, behet sync i plote
        private static readonly string[] TabelatEGjurmuara =
        {
            "T_ARTIKULLI", "T_CMIMARTIKULLI", "T_KODBARI", "T_KLIENTFURNITOR", "T_NJESIADMINISTRATIVE",
            "T_KODIFIKIMARTIKULLI", "T_NIVELCMIMI", "T_TAKSAT", "T_NJESIARTIKULLI"
        };

        private sealed class GjendjaLokale
        {
            public DateTime TjetraHere = DateTime.MinValue;
            public int Deshtime;
            public decimal? IdNderm;
            public string KodiNderm;
            public DateTime IdNdermMe = DateTime.MinValue;
            public bool? Aktivizuar;            // false kur Manager e ka pauzuar (avecMasterData kthen 409 sync-disabled)
            public string Gabimi;
            public DateTime? DtGabimi;
            public string EntitetetFundit;      // entitetet e lejuara ne ciklin e kaluar: kur ndryshojne behet kontroll i plote
        }

        private sealed class Dok
        {
            public string Kodi;
            public decimal? IdBurimi;
            public JObject Te_dhenat;
            public byte[] Hash;
        }

        private sealed class Ndryshimet
        {
            public HashSet<string> Artikujt = new HashSet<string>(StringComparer.Ordinal);
            public HashSet<string> Klientet = new HashSet<string>(StringComparer.Ordinal);
            public bool TeGjitheArtikujt, TeGjitheKlientet, Magazinat, GrupetKategorite;
            public long MaxFshirje;
        }

        public static void Fillo()
        {
            if (kohematesi == null)
                kohematesi = new Timer(_ => Cikli(), null, TimeSpan.FromSeconds(30), Intervali);
        }

        public static void Ndalo()
        {
            kohematesi?.Dispose();
            kohematesi = null;
        }

        /// <summary>Nje kalim per te gjitha kompanite (nuk nis nese nje tjeter eshte ende ne pune).</summary>
        public static void Cikli()
        {
            if (Interlocked.Exchange(ref neEkzekutim, 1) == 1)
                return;
            try
            {
                List<LidhjaPos> lidhjet;
                try
                {
                    lidhjet = LicencatAvec.LidhjetTeDhenatBaze();
                }
                catch (Exception)
                {
                    return;   // licencat logohen vete; pa to s'dihet ku te dergohet
                }
                foreach (LidhjaPos licenca in lidhjet)
                {
                    if (licenca.Licenca.Kontrollo(DateTime.Now) != null)
                        continue;
                    GjendjaLokale g = gjendjet.GetOrAdd(licenca.IdKompanie, _ =>
                    {
                        log.Info($"Integrimi me POS: kompania {licenca.Emri} ({licenca.IdKompanie}), databaza {licenca.Licenca.Emri}, ndermarrja me kod \"{licenca.KodiNdermarrjes}\"");
                        return new GjendjaLokale();
                    });
                    if (DateTime.UtcNow < g.TjetraHere)
                        continue;
                    try
                    {
                        Sinkronizo(licenca, g);
                        if (licenca.IntervaliMin > 0)
                        {
                            DateTime tjetra = DateTime.UtcNow.AddMinutes(licenca.IntervaliMin);
                            if (tjetra > g.TjetraHere)
                                g.TjetraHere = tjetra;
                        }
                        if (g.Deshtime > 0)
                            log.Info($"{licenca.Emri}: integrimi u rikthye pas {g.Deshtime} deshtimesh");
                        g.Deshtime = 0;
                    }
                    catch (Exception ex)
                    {
                        g.Deshtime++;
                        // 5 s, 10 s, 20 s ... deri ne 5 minuta
                        double sekonda = Math.Min(300, 5 * Math.Pow(2, Math.Min(g.Deshtime - 1, 6)));
                        g.TjetraHere = DateTime.UtcNow.AddSeconds(sekonda);
                        g.Gabimi = ex.Message;
                        g.DtGabimi = DateTime.Now;
                        if (g.Deshtime == 1 || g.Deshtime % 20 == 0)
                            log.Error(ex, $"Integrimi i {licenca.Emri} deshtoi ({g.Deshtime} here)");
                        RuajGabimin(licenca, g, ex.Message);
                    }
                }
            }
            finally
            {
                Interlocked.Exchange(ref neEkzekutim, 0);
            }
        }

        // ===================== Sinkronizimi i nje kompanie =====================

        // kompania POS e ciklit aktual (tabelat e gjendjes jane per ndermarrje + kompani)
        [ThreadStatic] private static string kompania;

        private static SqlParameter K(LidhjaPos l) => new SqlParameter("@k", l.IdKompanie);
        private static SqlParameter K() => new SqlParameter("@k", kompania ?? "");

        private static void Sinkronizo(LidhjaPos licenca, GjendjaLokale g)
        {
            kompania = licenca.IdKompanie;
            using (SqlConnection db = Hap(licenca.Licenca))
            {
                if (db == null)
                {
                    g.TjetraHere = DateTime.UtcNow + JoNeKeteServer;   // databaza nuk eshte ne kete server
                    return;
                }
                if (!KaInfrastrukture(db))
                {
                    g.TjetraHere = DateTime.UtcNow + JoNeKeteServer;
                    g.Gabimi = "Databaza nuk ka ende skriptin e integrimit (docs/sql/draft/19).";
                    g.DtGabimi = DateTime.Now;
                    return;
                }
                decimal? idNderm = Ndermarrja(db, licenca, g);
                if (idNderm == null)
                {
                    g.TjetraHere = DateTime.UtcNow.AddMinutes(1);
                    return;
                }
                decimal nd = idNderm.Value;

                // versioni para leximit: ndryshimet pas tij do merren perseri ne ciklin tjeter (dergimi eshte idempotent)
                var rreshti = Lexo(db, @"SELECT Versioni = CHANGE_TRACKING_CURRENT_VERSION(), s.IDKOMPANIE, s.VERSIONI, s.KERKOHETPLOT, s.DTKONTROLLPLOT
FROM (SELECT 1 AS x) d LEFT JOIN dbo.T_INTEGRIM_FIREBASE s ON s.IDNDERMARJE = @nd AND s.IDKOMPANIE = @k", null, P(nd), K(licenca))[0];
                long versioni = Convert.ToInt64(rreshti["Versioni"] ?? 0L);
                long? iFundit = rreshti["VERSIONI"] == null ? (long?)null : Convert.ToInt64(rreshti["VERSIONI"]);
                bool plote = rreshti["IDKOMPANIE"] == null
                    || true.Equals(rreshti["KERKOHETPLOT"]) || iFundit == null;
                DateTime? kontrolli = rreshti["DTKONTROLLPLOT"] as DateTime?;
                bool kontrollPlot = kontrolli == null || DateTime.Now - kontrolli.Value > KontrollPlotCdo || kontrolli.Value.Date != DateTime.Today;
                // nje entitet i sapo-aktivizuar: ndryshimet e tij gjate kohes qe ishte joaktiv nuk jane te Change Tracking-u i lexuar
                string entitetet = licenca.Entitetet == null ? "*" : string.Join(",", licenca.Entitetet.OrderBy(x => x, StringComparer.Ordinal));
                if (g.EntitetetFundit != null && g.EntitetetFundit != entitetet)
                    kontrollPlot = true;
                g.EntitetetFundit = entitetet;
                if (!plote && !kontrollPlot && versioni == iFundit.Value)
                    return;   // asgje e re

                if (!plote && MinVlefshem(db) > iFundit.Value)
                    plote = true;   // ndryshimet jane me te vjetra se ruajtja e Change Tracking

                // Sync i plote per te njejten kompani Firebase, kur dihet cfare eshte derguar (T_INTEGRIM_FIREBASE_DOK):
                // llogariten te gjitha dokumentet por dergohen vetem diferencat dhe fshirjet, pa rishkruar ne Firebase ato qe
                // jane njesoj. Rishkrim i plote (me pastrim) vetem ne lidhjen e pare ose kur ndryshon kompania.
                bool rishkrim = plote && (rreshti["IDKOMPANIE"] == null
                    || Lexo(db, "SELECT TOP (1) 1 AS x FROM dbo.T_INTEGRIM_FIREBASE_DOK WHERE IDNDERMARJE = @nd AND IDKOMPANIE = @k", null, P(nd), K(licenca)).Count == 0);

                // Pa thirrje "state": nese Manager e ka pauzuar, push-i i pare kthen 409 pa shkruar asgje
                try
                {
                    if (rishkrim)
                        SyncPlote(db, licenca, nd, versioni);
                    else if (plote)
                        SyncNdryshimet(db, licenca, nd, 0, versioni, true, true);
                    else
                        SyncNdryshimet(db, licenca, nd, iFundit.Value, versioni, kontrollPlot, false);
                }
                catch (PauzaNgaManager)
                {
                    g.Aktivizuar = false;
                    g.TjetraHere = DateTime.UtcNow + GjendjaManagerCdo;
                    return;   // versioni nuk perparon, ndryshimet presin
                }
                g.Aktivizuar = true;
                g.Gabimi = null;
                g.DtGabimi = null;
            }
        }

private static void SyncPlote(SqlConnection db, LidhjaPos licenca, decimal nd, long versioni)
        {
            var koha = DateTime.Now;
            long maxFshirje = MaxFshirje(db, nd);
            string run = Guid.NewGuid().ToString("N");
            string kufiri = Iso(koha);
            var gjithe = new Dictionary<string, List<Dok>>();
            foreach (string entiteti in Entitetet.Where(licenca.Lejon))
            Entitet(db, nd, entiteti, () =>
            {
                // dokumentet lexohen e dergohen me copa (279k artikuj nuk mbahen ne memorie); per T_INTEGRIM_FIREBASE_DOK
                // mbahet vetem kodi, rreshti burim dhe hash-i
                var derguar = new List<Dok>();
                var copa = new List<Dok>(Copa);
                foreach (Dok d in Llogarit(db, entiteti, nd, true))
                {
                    copa.Add(d);
                    if (copa.Count == Copa)
                        DergoCopen(licenca, entiteti, run, copa, derguar);
                }
                // total: Manager numeron koleksionin dhe i lexon dokumentet per pastrim vetem kur ka me shume se kaq
                int total = derguar.Count + copa.Count;
                DergoMbylljen(licenca, entiteti, run, copa, new List<string>(), derguar,
                    new JObject { ["full"] = true, ["watermark"] = kufiri, ["total"] = total });
                gjithe[entiteti] = derguar;
            });
            ZevendesoDok(db, nd, gjithe);
            EntitetetOk(db, licenca, nd, koha);
            Exec(db, @"
MERGE dbo.T_INTEGRIM_FIREBASE AS t
USING (SELECT @nd AS IDNDERMARJE, @k AS IDKOMPANIE) s ON t.IDNDERMARJE = s.IDNDERMARJE AND t.IDKOMPANIE = s.IDKOMPANIE
WHEN MATCHED THEN UPDATE SET VERSIONI = @v, KERKOHETPLOT = 0, DTSYNCPLOT = @t, DTSYNCFUNDIT = @t, DTKONTROLLPLOT = @t, GABIMI = NULL, DTGABIMI = NULL, FSHIRJAFUNDIT = @f
WHEN NOT MATCHED THEN INSERT (IDNDERMARJE, IDKOMPANIE, VERSIONI, KERKOHETPLOT, DTSYNCPLOT, DTSYNCFUNDIT, DTKONTROLLPLOT, FSHIRJAFUNDIT)
     VALUES (@nd, @k, @v, 0, @t, @t, @t, @f);
" + SqlPastroFshirjet,
                P(nd), K(licenca), new SqlParameter("@v", versioni), new SqlParameter("@t", koha),
                new SqlParameter("@f", maxFshirje));
            log.Info($"{licenca.Emri}: sync i plote ne {(DateTime.Now - koha).TotalSeconds:0} s, " + string.Join(", ", gjithe.Select(kv => kv.Key + " " + kv.Value.Count)));
        }

        /// <summary>
        /// Dergon pjesen e mbetur (dokumente + fshirje) dhe mbyll entitetin (SYNC_META) ne te njejten thirrje; nese Manager
        /// nuk e njeh "finish" brenda upsert-it (version i vjeter), dergohet me vete.
        /// </summary>
        private static void DergoMbylljen(LidhjaPos licenca, string entiteti, string run, List<Dok> copa, List<string> fshire,
            List<Dok> derguar, JObject mbyllja)
        {
            int iFshirjes = 0;
            JObject pergjigja;
            do
            {
                List<string> fsh = fshire.Skip(iFshirjes).Take(Math.Max(0, MaxThirrje - copa.Count)).ToList();
                iFshirjes += fsh.Count;
                JObject trupi = Upsert(entiteti, run, copa, fsh);
                if (iFshirjes >= fshire.Count)
                    trupi["finish"] = mbyllja;
                pergjigja = Dergo(licenca, trupi);
                foreach (Dok d in copa)
                    d.Te_dhenat = null;
                derguar.AddRange(copa);
                copa.Clear();
            }
            while (iFshirjes < fshire.Count);
            if (pergjigja["finished"]?.Type != JTokenType.Boolean || !pergjigja.Value<bool>("finished"))
            {
                var finish = (JObject)mbyllja.DeepClone();
                finish["action"] = "finish";
                finish["entity"] = entiteti;
                if (run != null)
                    finish["runId"] = run;
                Dergo(licenca, finish);
            }
        }

        /// <summary>Dergon copen (nese ka) dhe e kalon te lista e te derguarave pa te dhenat (vetem kodi/burimi/hash).</summary>
        private static void DergoCopen(LidhjaPos licenca, string entiteti, string run, List<Dok> copa, List<Dok> derguar)
        {
            if (copa.Count == 0)
                return;
            Dergo(licenca, Upsert(entiteti, run, copa, new List<string>()));
            foreach (Dok d in copa)
                d.Te_dhenat = null;
            derguar.AddRange(copa);
            copa.Clear();
        }

        private static void SyncNdryshimet(SqlConnection db, LidhjaPos licenca, decimal nd, long iFundit, long versioni, bool kontrollPlot,
            bool syncPlote)
        {
            var koha = DateTime.Now;
            Ndryshimet n = kontrollPlot
                ? new Ndryshimet { TeGjitheArtikujt = true, TeGjitheKlientet = true, Magazinat = true, GrupetKategorite = true, MaxFshirje = MaxFshirje(db, nd) }
                : LexoNdryshimet(db, nd, iFundit);
            var permbledhje = new List<string>();

            if (n.Magazinat && licenca.Lejon("LOCATION"))
                Entitet(db, nd, "LOCATION", () => DergoDiferencat(db, licenca, nd, "LOCATION", null, permbledhje));
            // grupet dhe kategorite dalin nga artikujt: rillogariten kur ndryshon nje artikull i ndermarrjes ose nje kodifikim
            if (n.GrupetKategorite || n.Artikujt.Count > 0 || n.TeGjitheArtikujt)
            {
                if (licenca.Lejon("ITEM_GROUP"))
                    Entitet(db, nd, "ITEM_GROUP", () => DergoDiferencat(db, licenca, nd, "ITEM_GROUP", null, permbledhje));
                if (licenca.Lejon("ITEM_CATEGORY"))
                    Entitet(db, nd, "ITEM_CATEGORY", () => DergoDiferencat(db, licenca, nd, "ITEM_CATEGORY", null, permbledhje));
            }
            if ((n.TeGjitheKlientet || n.Klientet.Count > 0) && licenca.Lejon("CUSTOMER"))
                Entitet(db, nd, "CUSTOMER", () => DergoDiferencat(db, licenca, nd, "CUSTOMER", n.TeGjitheKlientet ? null : n.Klientet, permbledhje));
            if ((n.TeGjitheArtikujt || n.Artikujt.Count > 0) && licenca.Lejon("ITEM"))
                Entitet(db, nd, "ITEM", () => DergoDiferencat(db, licenca, nd, "ITEM", n.TeGjitheArtikujt ? null : n.Artikujt, permbledhje));

            Exec(db, @"UPDATE dbo.T_INTEGRIM_FIREBASE SET VERSIONI = @v, DTSYNCFUNDIT = @t, GABIMI = NULL, DTGABIMI = NULL, FSHIRJAFUNDIT = @f"
                     + (kontrollPlot ? ", DTKONTROLLPLOT = @t" : "") + (syncPlote ? ", KERKOHETPLOT = 0, DTSYNCPLOT = @t" : "") + @" WHERE IDNDERMARJE = @nd AND IDKOMPANIE = @k;
" + SqlPastroFshirjet,
                P(nd), K(licenca), new SqlParameter("@v", versioni), new SqlParameter("@t", koha), new SqlParameter("@f", n.MaxFshirje));
            EntitetetOk(db, licenca, nd, koha);
            if (permbledhje.Count > 0)
                log.Info($"{licenca.Emri}: {(syncPlote ? "sync i plote (diferencat)" : kontrollPlot ? "kontroll ditor" : "ndryshime")}: {string.Join(", ", permbledhje)}");
        }

        /// <summary>
        /// Llogarit dokumentet e entitetit (te gjitha, ose vetem per kodet e dhena), i krahason me ato te derguara here e fundit
        /// dhe dergon vetem te rejat/ndryshuarat dhe fshirjet.
        /// </summary>
        private static void DergoDiferencat(SqlConnection db, LidhjaPos licenca, decimal nd, string entiteti, HashSet<string> kodet, List<string> permbledhje)
        {
            if (kodet != null)
                MbushKodet(db, kodet);
            Dictionary<string, byte[]> derguar = LexoDok(db, nd, entiteti, kodet != null);

            var tegjalle = new HashSet<string>(StringComparer.Ordinal);
            var ndryshuar = new List<Dok>();
            var copa = new List<Dok>(Copa);
            foreach (Dok d in Llogarit(db, entiteti, nd, kodet == null))
            {
                tegjalle.Add(d.Kodi);
                if (derguar.TryGetValue(d.Kodi, out byte[] h) && h.SequenceEqual(d.Hash))
                    continue;
                copa.Add(d);
                if (copa.Count == Copa)
                    DergoCopen(licenca, entiteti, null, copa, ndryshuar);
            }
            var fshire = derguar.Keys.Where(k => !tegjalle.Contains(k)).ToList();
            if (ndryshuar.Count == 0 && copa.Count == 0 && fshire.Count == 0)
                return;   // asgje per Firebase
            // pjesa e fundit, fshirjet dhe mbyllja ne sa me pak thirrje (zakonisht nje)
            DergoMbylljen(licenca, entiteti, null, copa, fshire, ndryshuar, new JObject { ["full"] = false, ["watermark"] = Iso(DateTime.Now) });

            NdryshoDok(db, nd, entiteti, ndryshuar, fshire);
            permbledhje.Add($"{entiteti} {ndryshuar.Count}" + (fshire.Count > 0 ? $"/-{fshire.Count}" : ""));
        }

        // ===================== Gjendja per entitet (T_INTEGRIM_FIREBASE_ENTITET, skripti 20) =====================

        private static readonly Dictionary<string, string> EmratEEntiteteve = new Dictionary<string, string>
        {
            ["ITEM"] = "Artikujt", ["CUSTOMER"] = "Klientët", ["LOCATION"] = "Magazinat",
            ["ITEM_CATEGORY"] = "Kategoritë", ["ITEM_GROUP"] = "Grupet",
        };

        /// <summary>Ekzekuton dergimin e nje entiteti; kur deshton, gabimi ruhet per ate entitet dhe hidhet perseri.</summary>
        private static void Entitet(SqlConnection db, decimal nd, string entiteti, Action veprimi)
        {
            try
            {
                veprimi();
            }
            catch (Exception ex) when (!(ex is PauzaNgaManager))
            {
                try
                {
                    Exec(db, @"IF OBJECT_ID('dbo.T_INTEGRIM_FIREBASE_ENTITET', 'U') IS NOT NULL
BEGIN
    UPDATE dbo.T_INTEGRIM_FIREBASE_ENTITET SET GABIMI = LEFT(@m, 2000), DTGABIMI = GETDATE() WHERE IDNDERMARJE = @nd AND IDKOMPANIE = @k AND ENTITETI = @e;
    IF @@ROWCOUNT = 0
        INSERT dbo.T_INTEGRIM_FIREBASE_ENTITET (IDNDERMARJE, IDKOMPANIE, ENTITETI, GABIMI, DTGABIMI) VALUES (@nd, @k, @e, LEFT(@m, 2000), GETDATE());
END", P(nd), K(), new SqlParameter("@e", entiteti), new SqlParameter("@m", ex.Message ?? ""));
                }
                catch (Exception ex2)
                {
                    log.Warn(ex2, "Gabimi i entitetit nuk u ruajt");
                }
                throw;
            }
        }

        /// <summary>Pas nje cikli te suksesshem te gjitha entitetet jane te sinkronizuara deri ne kete version.</summary>
        private static void EntitetetOk(SqlConnection db, LidhjaPos licenca, decimal nd, DateTime koha)
        {
            var lejuar = Entitetet.Where(licenca.Lejon).ToList();
            if (lejuar.Count == 0)
                return;
            Exec(db, @"IF OBJECT_ID('dbo.T_INTEGRIM_FIREBASE_ENTITET', 'U') IS NOT NULL
MERGE dbo.T_INTEGRIM_FIREBASE_ENTITET AS t
USING (VALUES " + string.Join(", ", lejuar.Select(e => "('" + e + "')")) + @") s(E) ON t.IDNDERMARJE = @nd AND t.IDKOMPANIE = @k AND t.ENTITETI = s.E
WHEN MATCHED THEN UPDATE SET DTSYNC = @t, GABIMI = NULL, DTGABIMI = NULL
WHEN NOT MATCHED THEN INSERT (IDNDERMARJE, IDKOMPANIE, ENTITETI, DTSYNC) VALUES (@nd, @k, s.E, @t);", P(nd), K(), new SqlParameter("@t", koha));
        }

        // ===================== Leximet nga databaza =====================

        private static SqlConnection Hap(LicencaAvec licenca)
        {
            var lidhja = new SqlConnectionStringBuilder(licenca.ConnectionString) { ConnectTimeout = 10 };
            var db = new SqlConnection(lidhja.ConnectionString);
            try
            {
                db.Open();
                return db;
            }
            catch (SqlException)
            {
                db.Dispose();
                return null;   // lista e licencave eshte e perbashket per te gjithe serverat
            }
        }

        private static bool KaInfrastrukture(SqlConnection db) =>
            Convert.ToInt32(Lexo(db, @"SELECT ok = CASE WHEN OBJECT_ID('dbo.T_INTEGRIM_FIREBASE', 'U') IS NOT NULL
    AND EXISTS (SELECT 1 FROM sys.change_tracking_databases WHERE database_id = DB_ID()) THEN 1 ELSE 0 END", null)[0]["ok"]) == 1;

        private static decimal? Ndermarrja(SqlConnection db, LidhjaPos licenca, GjendjaLokale g)
        {
            string kodi = licenca.KodiNdermarrjes.Trim();
            if (g.IdNderm != null && g.KodiNderm == kodi && DateTime.UtcNow - g.IdNdermMe < TimeSpan.FromMinutes(5))
                return g.IdNderm;
            var nderm = Lexo(db, "SELECT IDNDERMARJE FROM dbo.T_NDERMARJE WHERE IDSTATUSDOK <> 2 AND LTRIM(RTRIM(NDERMARJEKODI)) = @kodi",
                null, new SqlParameter("@kodi", kodi));
            g.KodiNderm = kodi;
            g.IdNdermMe = DateTime.UtcNow;
            if (nderm.Count != 1)
            {
                g.IdNderm = null;
                g.Gabimi = nderm.Count == 0
                    ? $"Ne databaze nuk ka ndermarrje me kodin \"{kodi}\" qe eshte zgjedhur per sinkronizim."
                    : $"Ne databaze ka {nderm.Count} ndermarrje me kodin \"{kodi}\" qe eshte zgjedhur per sinkronizim.";
                g.DtGabimi = DateTime.Now;
                return null;
            }
            g.IdNderm = Convert.ToDecimal(nderm[0]["IDNDERMARJE"]);
            return g.IdNderm;
        }

        private static long MaxFshirje(SqlConnection db, decimal nd) =>
            Convert.ToInt64(Lexo(db, "SELECT m = ISNULL(MAX(ID), 0) FROM dbo.T_INTEGRIM_FIREBASE_FSHIRJE WHERE IDNDERMARJE = @nd", null, P(nd))[0]["m"]);

        private static long MinVlefshem(SqlConnection db)
        {
            string sql = "SELECT v = MAX(CHANGE_TRACKING_MIN_VALID_VERSION(OBJECT_ID(t.n))) FROM (VALUES "
                         + string.Join(", ", TabelatEGjurmuara.Select(t => "('dbo." + t + "')")) + ") t(n)";
            object v = Lexo(db, sql, null)[0]["v"];
            return v == null ? long.MaxValue : Convert.ToInt64(v);   // NULL = tabele pa Change Tracking -> sync i plote
        }

        private static Ndryshimet LexoNdryshimet(SqlConnection db, decimal nd, long iFundit)
        {
            var n = new Ndryshimet();
            using (var cmd = new SqlCommand(SqlNdryshimet, db) { CommandTimeout = 120 })
            {
                cmd.Parameters.Add(P(nd));
                cmd.Parameters.Add(new SqlParameter("@last", SqlDbType.BigInt) { Value = iFundit });
                cmd.Parameters.Add(K());
                using (SqlDataReader r = cmd.ExecuteReader())
                {
                    while (r.Read())
                        n.Artikujt.Add(r.GetString(0));
                    r.NextResult();
                    while (r.Read())
                        n.Klientet.Add(r.GetString(0));
                    r.NextResult();
                    if (r.Read())
                    {
                        n.Magazinat = r.GetInt32(0) == 1;
                        n.GrupetKategorite = r.GetInt32(1) == 1;
                        n.MaxFshirje = Convert.ToInt64(r.GetValue(2));
                    }
                }
            }
            return n;
        }

        /// <summary>
        /// Dokumentet e nje entitetit, te lexuara nje nga nje (tegjitha = false: vetem kodet e tabeles #kode, te mbushur me
        /// <see cref="MbushKodet"/>). Leximi behet me SNAPSHOT: nuk bllokon ruajtjet edhe kur dergimi zgjat.
        /// </summary>
        private static IEnumerable<Dok> Llogarit(SqlConnection db, string entiteti, decimal nd, bool tegjitha)
        {
            string sql;
            string fushaKodi = "code";
            switch (entiteti)
            {
                case "ITEM": sql = SqlArtikujt; fushaKodi = "Code"; break;
                case "CUSTOMER": sql = SqlKlientet; break;
                case "LOCATION": sql = SqlMagazinat; break;
                case "ITEM_GROUP": sql = SqlGrupet; break;
                case "ITEM_CATEGORY": sql = SqlKategorite; break;
                default: throw new ArgumentException(entiteti);
            }
            if (tegjitha)
                Exec(db, "IF OBJECT_ID('tempdb..#kode') IS NULL CREATE TABLE #kode (KODI nvarchar(200) COLLATE DATABASE_DEFAULT PRIMARY KEY);");
            // pyetjet kalojne vete ne SNAPSHOT para SELECT-it qe lexohet (shiko SqlArtikujt); ne fund kthehet niveli i zakonshem
            sql = sql + "\nSET TRANSACTION ISOLATION LEVEL READ COMMITTED;";
            using (var cmd = new SqlCommand(sql, db) { CommandTimeout = 600 })
            {
                cmd.Parameters.Add(P(nd));
                cmd.Parameters.Add(new SqlParameter("@tegjitha", SqlDbType.Bit) { Value = tegjitha });
                using (SqlDataReader r = cmd.ExecuteReader())
                {
                    do
                    {
                        if (r.FieldCount == 0)
                            continue;
                        while (r.Read())
                        {
                            Dok d = NgaRreshti(r, entiteti, fushaKodi);
                            if (d != null)
                                yield return d;
                        }
                    } while (r.NextResult());
                }
            }
        }

        private static Dok NgaRreshti(SqlDataReader r, string entiteti, string fushaKodi)
        {
            var te_dhenat = new JObject();
            bool fshire = false;
            decimal? idBurimi = null;
            string kodi = null;
            for (int i = 0; i < r.FieldCount; i++)
            {
                string emri = r.GetName(i);
                object v = r.IsDBNull(i) ? null : r.GetValue(i);
                if (emri == "Deleted") { fshire = true.Equals(v); continue; }
                if (emri == "IdBurimi") { idBurimi = v == null ? (decimal?)null : Convert.ToDecimal(v); continue; }
                if (emri == fushaKodi) kodi = Convert.ToString(v);
                te_dhenat[emri] = v == null ? JValue.CreateNull()
                    : v is DateTime dt ? new JValue(Iso(dt))
                    : JToken.FromObject(v);
            }
            if (fshire || string.IsNullOrWhiteSpace(kodi))
                return null;   // i fshire / joaktiv: nuk prodhohet, keshtu del si fshirje
            if (entiteti == "ITEM_CATEGORY")
                te_dhenat["groupCodes"] = te_dhenat["groupCodes"]?.Type == JTokenType.String ? JArray.Parse((string)te_dhenat["groupCodes"]) : new JArray();
            if (entiteti == "ITEM")
                te_dhenat["originalCode"] = te_dhenat["Code"];
            return new Dok { Kodi = kodi, IdBurimi = idBurimi, Te_dhenat = te_dhenat, Hash = Hash(te_dhenat) };
        }

        private static void MbushKodet(SqlConnection db, IEnumerable<string> kodet)
        {
            Exec(db, "IF OBJECT_ID('tempdb..#kode') IS NULL CREATE TABLE #kode (KODI nvarchar(200) COLLATE DATABASE_DEFAULT PRIMARY KEY); ELSE TRUNCATE TABLE #kode;");
            var tabela = new DataTable();
            tabela.Columns.Add("KODI", typeof(string));
            foreach (string k in kodet.Distinct(StringComparer.OrdinalIgnoreCase))
                tabela.Rows.Add(k);
            using (var bulk = new SqlBulkCopy(db) { DestinationTableName = "#kode", BulkCopyTimeout = 120 })
                bulk.WriteToServer(tabela);
        }

        private static Dictionary<string, byte[]> LexoDok(SqlConnection db, decimal nd, string entiteti, bool vetemKodet)
        {
            var rez = new Dictionary<string, byte[]>(StringComparer.Ordinal);
            string sql = "SELECT d.KODI, d.HASH FROM dbo.T_INTEGRIM_FIREBASE_DOK d WHERE d.IDNDERMARJE = @nd AND d.IDKOMPANIE = @k AND d.ENTITETI = @e"
                         + (vetemKodet ? " AND d.KODI IN (SELECT KODI FROM #kode)" : "");
            using (var cmd = new SqlCommand(sql, db) { CommandTimeout = 120 })
            {
                cmd.Parameters.Add(P(nd));
                cmd.Parameters.Add(new SqlParameter("@e", entiteti));
                cmd.Parameters.Add(K());
                using (SqlDataReader r = cmd.ExecuteReader())
                    while (r.Read())
                        rez[r.GetString(0)] = (byte[])r[1];
            }
            return rez;
        }

        private static void ZevendesoDok(SqlConnection db, decimal nd, Dictionary<string, List<Dok>> gjithe)
        {
            using (var tx = db.BeginTransaction())
            {
                using (var cmd = new SqlCommand("DELETE FROM dbo.T_INTEGRIM_FIREBASE_DOK WHERE IDNDERMARJE = @nd AND IDKOMPANIE = @k", db, tx) { CommandTimeout = 300 })
                {
                    cmd.Parameters.Add(P(nd));
                    cmd.Parameters.Add(K());
                    cmd.ExecuteNonQuery();
                }
                var tabela = TabelaDok();
                foreach (var kv in gjithe)
                    foreach (Dok d in kv.Value)
                        tabela.Rows.Add(nd, kompania, kv.Key, d.Kodi, (object)d.IdBurimi ?? DBNull.Value, d.Hash, DateTime.Now);
                using (var bulk = new SqlBulkCopy(db, SqlBulkCopyOptions.Default, tx) { DestinationTableName = "dbo.T_INTEGRIM_FIREBASE_DOK", BulkCopyTimeout = 300 })
                {
                    foreach (DataColumn c in tabela.Columns)
                        bulk.ColumnMappings.Add(c.ColumnName, c.ColumnName);
                    bulk.WriteToServer(tabela);
                }
                tx.Commit();
            }
        }

        private static void NdryshoDok(SqlConnection db, decimal nd, string entiteti, List<Dok> ndryshuar, List<string> fshire)
        {
            Exec(db, @"IF OBJECT_ID('tempdb..#dok') IS NULL
    CREATE TABLE #dok (IDNDERMARJE numeric(18,0), IDKOMPANIE nvarchar(200) COLLATE DATABASE_DEFAULT, ENTITETI varchar(20) COLLATE DATABASE_DEFAULT, KODI nvarchar(200) COLLATE DATABASE_DEFAULT,
                       IDBURIMI numeric(18,0) NULL, HASH binary(32) NULL, DTDERGIMI datetime);
ELSE TRUNCATE TABLE #dok;");
            var tabela = TabelaDok();
            foreach (Dok d in ndryshuar)
                tabela.Rows.Add(nd, kompania, entiteti, d.Kodi, (object)d.IdBurimi ?? DBNull.Value, d.Hash, DateTime.Now);
            foreach (string k in fshire)
                tabela.Rows.Add(nd, kompania, entiteti, k, DBNull.Value, DBNull.Value, DateTime.Now);   // HASH NULL = fshihet
            using (var bulk = new SqlBulkCopy(db) { DestinationTableName = "#dok", BulkCopyTimeout = 300 })
            {
                foreach (DataColumn c in tabela.Columns)
                    bulk.ColumnMappings.Add(c.ColumnName, c.ColumnName);
                bulk.WriteToServer(tabela);
            }
            Exec(db, @"
DELETE d FROM dbo.T_INTEGRIM_FIREBASE_DOK d JOIN #dok x ON x.IDNDERMARJE = d.IDNDERMARJE AND x.IDKOMPANIE = d.IDKOMPANIE AND x.ENTITETI = d.ENTITETI AND x.KODI = d.KODI WHERE x.HASH IS NULL;
UPDATE d SET IDBURIMI = x.IDBURIMI, HASH = x.HASH, DTDERGIMI = x.DTDERGIMI
FROM dbo.T_INTEGRIM_FIREBASE_DOK d JOIN #dok x ON x.IDNDERMARJE = d.IDNDERMARJE AND x.IDKOMPANIE = d.IDKOMPANIE AND x.ENTITETI = d.ENTITETI AND x.KODI = d.KODI WHERE x.HASH IS NOT NULL;
INSERT dbo.T_INTEGRIM_FIREBASE_DOK (IDNDERMARJE, IDKOMPANIE, ENTITETI, KODI, IDBURIMI, HASH, DTDERGIMI)
SELECT x.IDNDERMARJE, x.IDKOMPANIE, x.ENTITETI, x.KODI, x.IDBURIMI, x.HASH, x.DTDERGIMI FROM #dok x
WHERE x.HASH IS NOT NULL AND NOT EXISTS (SELECT 1 FROM dbo.T_INTEGRIM_FIREBASE_DOK d WHERE d.IDNDERMARJE = x.IDNDERMARJE AND d.IDKOMPANIE = x.IDKOMPANIE AND d.ENTITETI = x.ENTITETI AND d.KODI = x.KODI);");
        }

        private static DataTable TabelaDok()
        {
            var t = new DataTable();
            t.Columns.Add("IDNDERMARJE", typeof(decimal));
            t.Columns.Add("IDKOMPANIE", typeof(string));
            t.Columns.Add("ENTITETI", typeof(string));
            t.Columns.Add("KODI", typeof(string));
            t.Columns.Add("IDBURIMI", typeof(decimal));
            t.Columns.Add("HASH", typeof(byte[]));
            t.Columns.Add("DTDERGIMI", typeof(DateTime));
            return t;
        }

        private static void RuajGabimin(LidhjaPos licenca, GjendjaLokale g, string mesazhi)
        {
            if (g.IdNderm == null)
                return;
            try
            {
                using (SqlConnection db = Hap(licenca.Licenca))
                {
                    if (db == null || !KaInfrastrukture(db))
                        return;
                    Exec(db, "UPDATE dbo.T_INTEGRIM_FIREBASE SET GABIMI = LEFT(@m, 2000), DTGABIMI = GETDATE() WHERE IDNDERMARJE = @nd AND IDKOMPANIE = @k",
                        P(g.IdNderm.Value), K(licenca), new SqlParameter("@m", mesazhi ?? ""));
                }
            }
            catch (Exception ex)
            {
                log.Warn(ex, "Gabimi i integrimit nuk u ruajt");
            }
        }

        // ===================== Per faqen e integrimit =====================

        /// <summary>
        /// Lidhja e te dhenave baze per ndermarrjen e dhene te kesaj databaze (kodi i saj = masterData.companyCode e nje
        /// kompanie POS). Kur s'ka, kthen null dhe ne <paramref name="teLidhjes"/> lidhjet e databazes (per mesazhin).
        /// </summary>
        public static LidhjaPos LidhjaPerNdermarrjen(string emriLidhjes, decimal idNdermarrje, out List<LidhjaPos> teLidhjes, string idKompanie = null)
        {
            teLidhjes = LicencatAvec.LidhjetSipasLidhjes(emriLidhjes);
            if (teLidhjes.Count == 0)
                return null;
            string kodi = KodiNdermarrjes(emriLidhjes, idNdermarrje);
            if (kodi == null)
                return null;
            // nje ndermarrje mund t'u jape te dhenat baze disa kompanive POS: idKompanie zgjedh njeren
            var teKesaj = teLidhjes.Where(l => string.Equals(l.KodiNdermarrjes, kodi, StringComparison.OrdinalIgnoreCase)).ToList();
            return idKompanie == null ? teKesaj.FirstOrDefault() : teKesaj.FirstOrDefault(l => string.Equals(l.IdKompanie, idKompanie, StringComparison.Ordinal));
        }

        private static string KodiNdermarrjes(string emriLidhjes, decimal idNdermarrje)
        {
            using (var db = new SqlConnection(ConnectionStringsManager.Instance.GetConnectionString(emriLidhjes)))
            {
                db.Open();
                var nderm = Lexo(db, "SELECT KODI = LTRIM(RTRIM(NDERMARJEKODI)) FROM dbo.T_NDERMARJE WHERE IDNDERMARJE = @nd", null, P(idNdermarrje));
                return nderm.Count == 1 ? Convert.ToString(nderm[0]["KODI"]) : null;
            }
        }

        /// <summary>Integrimet aktive me shitje ose blerje qe i dergojne te kjo databaze (licenca e emrit te lidhjes).</summary>
        private static IEnumerable<IntegrimPos> IntegrimetEShitjeve(string emriLidhjes) =>
            LicencatAvec.Integrimet().Where(i => i.KaShitjeOseBlerje
                && string.Equals(LicencaAvec.PrefiksiLidhjes + i.IdLicence, emriLidhjes, StringComparison.Ordinal));

        /// <summary>Ndermarrjet qe marrin shitjet dhe/ose blerjet e kompanise POS.</summary>
        private static IEnumerable<string> KodetEShitjeve(IntegrimPos i) =>
            (i.Shitjet != null && i.Shitjet.Aktiv ? i.Shitjet.Targetet ?? new List<IntegrimPos.Target>() : new List<IntegrimPos.Target>())
                .Select(t => (t.KodiNdermarrjes ?? "").Trim())
                .Concat(i.Blerjet != null && i.Blerjet.Aktiv ? i.Blerjet.Destinacionet.Select(t => t.KodiNdermarrjes.Trim()) : new string[0])
                .Where(k => k.Length > 0);

        /// <summary>
        /// Kompanite e AVEC OPERATIONS te lidhura me ndermarrjen (te dhena baze dhe/ose shitje), te dhenat baze te parat.
        /// Bosh kur ndermarrja s'ka asnje lidhje.
        /// </summary>
        public static List<KompaniPos> KompaniteENdermarrjes(string emriLidhjes, decimal idNdermarrje)
        {
            var rez = new List<KompaniPos>();
            if (LicencatAvec.GjejSipasLidhjes(emriLidhjes) == null)
                return rez;
            string kodi = KodiNdermarrjes(emriLidhjes, idNdermarrje);
            if (string.IsNullOrEmpty(kodi))
                return rez;
            foreach (LidhjaPos l in LicencatAvec.LidhjetSipasLidhjes(emriLidhjes))
                if (string.Equals(l.KodiNdermarrjes, kodi, StringComparison.OrdinalIgnoreCase) && !rez.Any(x => x.IdKompanie == l.IdKompanie))
                    rez.Add(new KompaniPos { IdKompanie = l.IdKompanie, Emri = l.Emri, TeDhenat = l });
            foreach (IntegrimPos i in IntegrimetEShitjeve(emriLidhjes))
            {
                if (!KodetEShitjeve(i).Any(kd => string.Equals(kd, kodi, StringComparison.OrdinalIgnoreCase)))
                    continue;
                KompaniPos k = rez.FirstOrDefault(x => x.IdKompanie == i.IdKompanie);
                if (k == null)
                    rez.Add(k = new KompaniPos { IdKompanie = i.IdKompanie, Emri = i.Emri });
                k.Shitjet = true;
            }
            return rez.OrderBy(x => x.TeDhenat == null ? 1 : 0).ThenBy(x => x.Emri ?? x.IdKompanie, StringComparer.CurrentCultureIgnoreCase).ToList();
        }

        /// <summary>Kompania e kerkuar nese eshte ne liste, perndryshe e para (ajo me te dhena baze kur ka).</summary>
        public static KompaniPos ZgjidhKompanine(List<KompaniPos> lista, string idKerkuar) =>
            lista.FirstOrDefault(k => string.Equals(k.IdKompanie, idKerkuar, StringComparison.Ordinal)) ?? lista.FirstOrDefault();

        /// <summary>
        /// Gjendja e integrimit per ndermarrjen ku ka hyre perdoruesi. Aktiv = kjo ndermarrje u jep te dhenat baze nje
        /// kompanie POS. Nuk hedh gabime (perdoret edhe ne krye te faqes).
        /// </summary>
        public static GjendjaIntegrimit MerrGjendjen(string emriLidhjes, decimal idNdermarrje, string idKompanie = null)
        {
            var gj = new GjendjaIntegrimit();
            try
            {
                LidhjaPos lidhja = LidhjaPerNdermarrjen(emriLidhjes, idNdermarrje, out List<LidhjaPos> teLidhjes, idKompanie);
                if (teLidhjes.Count == 0)
                    return gj;
                if (lidhja == null)
                {
                    gj.IdKompanie = teLidhjes[0].IdKompanie;
                    gj.EmriKompanise = teLidhjes[0].Emri;
                    gj.KodiNeManager = teLidhjes[0].KodiNdermarrjes;
                    return gj;
                }
                gj.IdKompanie = lidhja.IdKompanie;
                gj.EmriKompanise = lidhja.Emri;
                gj.KodiNeManager = lidhja.KodiNdermarrjes;
                gj.Aktiv = true;
                using (var db = new SqlConnection(ConnectionStringsManager.Instance.GetConnectionString(emriLidhjes)))
                {
                    db.Open();
                    if (!KaInfrastrukture(db))
                    {
                        gj.MungonInfrastruktura = true;
                        return gj;
                    }
                    var k = new SqlParameter("@k", lidhja.IdKompanie);
                    var s = Lexo(db, @"SELECT s.*, Versioni = CHANGE_TRACKING_CURRENT_VERSION() FROM dbo.T_INTEGRIM_FIREBASE s WHERE s.IDNDERMARJE = @nd AND s.IDKOMPANIE = @k", null, P(idNdermarrje), k);
                    if (s.Count == 1)
                    {
                        var r = s[0];
                        gj.SyncPlote = r["DTSYNCPLOT"] as DateTime?;
                        gj.SyncFundit = r["DTSYNCFUNDIT"] as DateTime?;
                        gj.KerkohetPlote = true.Equals(r["KERKOHETPLOT"]);
                        gj.Gabimi = r["GABIMI"] as string;
                        gj.DtGabimi = r["DTGABIMI"] as DateTime?;
                        gj.KaNdryshimeNePritje = r["VERSIONI"] == null || Convert.ToInt64(r["Versioni"] ?? 0L) != Convert.ToInt64(r["VERSIONI"]);
                    }
                    else
                        gj.KerkohetPlote = true;

                    var entitetet = Lexo(db, @"SELECT e.E, Dok = (SELECT COUNT(*) FROM dbo.T_INTEGRIM_FIREBASE_DOK d WHERE d.IDNDERMARJE = @nd AND d.IDKOMPANIE = @k AND d.ENTITETI = e.E),
    x.DTSYNC, x.GABIMI, x.DTGABIMI
FROM (VALUES (1, 'ITEM'), (2, 'CUSTOMER'), (3, 'LOCATION'), (4, 'ITEM_CATEGORY'), (5, 'ITEM_GROUP')) e(R, E)
OUTER APPLY (SELECT TOP 1 t.DTSYNC, t.GABIMI, t.DTGABIMI FROM dbo.T_INTEGRIM_FIREBASE_ENTITET t
             WHERE t.IDNDERMARJE = @nd AND t.IDKOMPANIE = @k AND t.ENTITETI = e.E) x
ORDER BY e.R", null, P(idNdermarrje), new SqlParameter("@k", lidhja.IdKompanie));
                    foreach (var e in entitetet)
                        gj.Entitetet.Add(new GjendjaEntitetit
                        {
                            Entiteti = (string)e["E"],
                            Emri = EmratEEntiteteve[(string)e["E"]],
                            Aktiv = lidhja.Lejon((string)e["E"]),
                            Dokumente = Convert.ToInt32(e["Dok"]),
                            SyncFundit = e["DTSYNC"] as DateTime?,
                            Gabimi = e["GABIMI"] as string,
                            DtGabimi = e["DTGABIMI"] as DateTime?,
                        });
                }
                if (gjendjet.TryGetValue(lidhja.IdKompanie, out GjendjaLokale g))
                {
                    gj.PauzuarNgaManager = g.Aktivizuar == false;
                    if (g.Gabimi != null)
                    {
                        gj.Gabimi = g.Gabimi;
                        gj.DtGabimi = g.DtGabimi;
                    }
                }
            }
            catch (Exception ex)
            {
                log.Warn(ex, "Gjendja e integrimit nuk u lexua");
            }
            return gj;
        }

        /// <summary>
        /// Faqet e AVEC OPERATIONS hapen vetem per nje ndermarrje qe u jep te dhenat baze nje kompanie POS te kesaj
        /// databaze. Kthen null kur faqja hapet, perndryshe titullin dhe arsyen per perdoruesin.
        /// </summary>
        public static (string Titulli, string Arsyeja)? ArsyejaPaQasje(string emriLidhjes, decimal idNdermarrje)
        {
            const string kontakt = " Për ta ndryshuar, kontaktoni AVEC.";
            LicencaAvec licenca;
            List<LidhjaPos> teLidhjes;
            try
            {
                licenca = LicencatAvec.GjejSipasLidhjes(emriLidhjes);
                teLidhjes = licenca == null ? new List<LidhjaPos>() : LicencatAvec.LidhjetSipasLidhjes(emriLidhjes);
            }
            catch (Exception ex)
            {
                log.Warn(ex, "Licenca per AVEC OPERATIONS nuk u lexua");
                licenca = null;
                teLidhjes = new List<LidhjaPos>();
            }
            if (licenca == null)
                return ("AVEC OPERATIONS nuk është aktiv për këtë kompani",
                    "Faqet e AVEC OPERATIONS (POS-i) hapen vetëm kur databaza e kompanisë është e lidhur me AVEC POS. Kjo kompani nuk ka ende këtë lidhje." + kontakt);
            // ndermarrjet e lidhura: burimet e te dhenave baze dhe destinacionet e shitjeve te kesaj databaze
            var kodet = new List<string>();
            try
            {
                kodet.AddRange(teLidhjes.Select(l => l.KodiNdermarrjes));
                foreach (IntegrimPos i in IntegrimetEShitjeve(emriLidhjes))
                    kodet.AddRange(KodetEShitjeve(i));
            }
            catch (Exception ex)
            {
                log.Warn(ex, "Integrimet e shitjeve per AVEC OPERATIONS nuk u lexuan");
            }
            kodet = kodet.Where(k => !string.IsNullOrWhiteSpace(k)).Select(k => k.Trim()).Distinct(StringComparer.OrdinalIgnoreCase).ToList();
            if (kodet.Count == 0)
                return ("Nuk është zgjedhur ndërmarrja për POS-in",
                    $"Kompania \"{licenca.Emri}\" është e lidhur me AVEC POS, por ende nuk është zgjedhur se cila ndërmarrje i dërgon artikujt, klientët dhe çmimet në arka. Faqet e AVEC OPERATIONS hapen vetëm për ndërmarrjet e lidhura me POS-in." + kontakt);
            try
            {
                using (var db = new SqlConnection(ConnectionStringsManager.Instance.GetConnectionString(emriLidhjes)))
                {
                    db.Open();
                    var r = Lexo(db, @"SELECT KODI = LTRIM(RTRIM(n.NDERMARJEKODI)), EMRI = n.NDERMARJEPERSHK
FROM dbo.T_NDERMARJE n WHERE n.IDNDERMARJE = @nd", null, P(idNdermarrje));
                    string kjo = r.Count == 1 ? Convert.ToString(r[0]["KODI"]) : null;
                    if (kodet.Any(k => string.Equals(kjo, k, StringComparison.OrdinalIgnoreCase)))
                        return null;
                    var emrat = new List<string>();
                    foreach (string kodi in kodet)
                    {
                        var p = Lexo(db, "SELECT TOP (1) EMRI = NDERMARJEPERSHK FROM dbo.T_NDERMARJE WHERE IDSTATUSDOK <> 2 AND LTRIM(RTRIM(NDERMARJEKODI)) = @k",
                            null, new SqlParameter("@k", kodi));
                        string emri = p.Count == 1 ? Convert.ToString(p[0]["EMRI"])?.Trim() : null;
                        emrat.Add(string.IsNullOrWhiteSpace(emri) ? $"me kod \"{kodi}\"" : $"\"{emri}\" (kodi {kodi})");
                    }
                    string ePos = string.Join(", ", emrat);
                    string kjoEmri = r.Count == 1 ? $"\"{Convert.ToString(r[0]["EMRI"])?.Trim()}\" (kodi {kjo})" : "aktuale";
                    return ("Kjo ndërmarrje nuk është e lidhur me POS-in",
                        $"AVEC OPERATIONS punon vetëm me {(emrat.Count == 1 ? "ndërmarrjen" : "ndërmarrjet")} {ePos}, sepse vetëm ato janë të lidhura me AVEC POS (të dhënat bazë ose shitjet). "
                        + $"Ju jeni në ndërmarrjen {kjoEmri}. Për t'i hapur këto faqe, ndërroni ndërmarrjen.");
                }
            }
            catch (Exception ex)
            {
                log.Warn(ex, "Ndermarrja per AVEC OPERATIONS nuk u kontrollua");
                return ("Faqja nuk u hap", "Nuk u kontrollua dot nëse kjo ndërmarrje është e lidhur me AVEC POS. Provoni përsëri pas pak.");
            }
        }

        /// <summary>Kerkon nje sync te plote per ndermarrjen (behet ne sfond brenda pak sekondash).</summary>
        public static void KerkoSyncPlote(string emriLidhjes, decimal idNdermarrje, string idKompanie = null)
        {
            LidhjaPos lidhja = LidhjaPerNdermarrjen(emriLidhjes, idNdermarrje, out _, idKompanie);
            if (lidhja == null)
                throw new InvalidOperationException("Kjo ndërmarrje nuk sinkronizohet me AVEC POS.");
            using (var db = new SqlConnection(ConnectionStringsManager.Instance.GetConnectionString(emriLidhjes)))
            {
                db.Open();
                Exec(db, @"
IF EXISTS (SELECT 1 FROM dbo.T_INTEGRIM_FIREBASE WHERE IDNDERMARJE = @nd AND IDKOMPANIE = @k)
    UPDATE dbo.T_INTEGRIM_FIREBASE SET KERKOHETPLOT = 1 WHERE IDNDERMARJE = @nd AND IDKOMPANIE = @k;
ELSE
    INSERT dbo.T_INTEGRIM_FIREBASE (IDNDERMARJE, IDKOMPANIE, KERKOHETPLOT) VALUES (@nd, @k, 1);",
                    P(idNdermarrje), new SqlParameter("@k", lidhja.IdKompanie));
            }
            if (gjendjet.TryGetValue(lidhja.IdKompanie, out GjendjaLokale g))
            {
                g.TjetraHere = DateTime.MinValue;
                g.Deshtime = 0;
                g.Aktivizuar = null;
            }
        }

        // ===================== Firebase =====================

        /// <summary>Manager > Data Source e ka pauzuar sinkronizimin.</summary>
        private sealed class PauzaNgaManager : Exception
        {
            public PauzaNgaManager() : base("Sinkronizimi është pauzuar.") { }
        }

        private static JObject Upsert(string entiteti, string run, List<Dok> docs, List<string> fshirjet)
        {
            var arr = new JArray();
            foreach (Dok d in docs)
                arr.Add(new JObject { ["id"] = d.Kodi, ["data"] = d.Te_dhenat });
            return new JObject
            {
                ["action"] = "upsert",
                ["entity"] = entiteti,
                ["runId"] = run,
                ["docs"] = arr,
                ["deletes"] = new JArray(fshirjet),
            };
        }

        private static JObject Dergo(LidhjaPos licenca, JObject trupi)
        {
            int statusi = Posto("AvecMasterDataUrl", "avecMasterData", licenca.IdKompanie, trupi, null, out string teksti);
            if (statusi == 409 && teksti.Contains("sync-disabled"))
                throw new PauzaNgaManager();
            if (statusi < 200 || statusi > 299)
                throw new InvalidOperationException($"Serveri i POS ({trupi["action"]} {trupi["entity"]}) ktheu {statusi}: {teksti}");
            return string.IsNullOrEmpty(teksti) ? new JObject() : JObject.Parse(teksti);
        }

        /// <summary>
        /// Hyrja automatike ne faqet e POS-it (AvecManager.aspx): avecManagerSession kthen nje custom token Firebase per
        /// perdoruesin teknik te kompanise. Tokeni nuk ruhet dhe nuk logohet.
        /// </summary>
        public static string MerrTokeninPos(string emriLidhjes, decimal idNdermarrje, string idKompanie = null)
        {
            // kompania POS e zgjedhur nga kompanite e lidhura me ndermarrjen aktuale (te dhena baze ose shitje)
            KompaniPos lidhja = ZgjidhKompanine(KompaniteENdermarrjes(emriLidhjes, idNdermarrje), idKompanie);
            if (lidhja == null)
                throw new InvalidOperationException("Kjo ndërmarrje nuk është e lidhur me AVEC POS.");
            int statusi = Posto("AvecManagerSessionUrl", "avecManagerSession", lidhja.IdKompanie, new JObject(), TimeSpan.FromSeconds(20), out string teksti);
            if (statusi == 403)
            {
                // licenca e AVEC OPERATIONS ka skaduar / eshte caktivizuar: mesazhi i serverit i shfaqet perdoruesit
                string mesazhi = null;
                try { mesazhi = (string)JObject.Parse(teksti)["message"]; } catch (Exception) { }
                throw new LicencaOperationsException(string.IsNullOrWhiteSpace(mesazhi)
                    ? "Licenca e AVEC OPERATIONS nuk eshte aktive. Kontaktoni AVEC." : mesazhi);
            }
            if (statusi < 200 || statusi > 299)
                throw new InvalidOperationException($"Serveri i POS (session) ktheu {statusi}.");
            string tokeni = (string)JObject.Parse(teksti)["token"];
            if (string.IsNullOrEmpty(tokeni))
                throw new InvalidOperationException("Serveri i POS (session) nuk ktheu token.");
            return tokeni;
        }

        /// <summary>
        /// POST te nje funksion i manager-backend me instalimin, kompanine dhe X-Avec-Key. Adresa: appSettings[celesiUrl],
        /// ose AvecLicenseUrl me "avecLicenses" -> funksioni.
        /// </summary>
        public static int Posto(string celesiUrl, string funksioni, string idKompanie, JObject trupi, TimeSpan? afati, out string teksti)
        {
            string url = WebConfigurationManager.AppSettings[celesiUrl];
            if (string.IsNullOrWhiteSpace(url))
                url = (WebConfigurationManager.AppSettings["AvecLicenseUrl"] ?? "").Replace("avecLicenses", funksioni);
            if (string.IsNullOrWhiteSpace(url))
                throw new InvalidOperationException("Mungon AvecLicenseUrl ne avecLicense.config.");
            trupi["installationId"] = WebConfigurationManager.AppSettings["AvecInstallationId"];
            trupi["companyId"] = idKompanie;
            using (var anulimi = new CancellationTokenSource(afati ?? klienti.Timeout))
            using (var kerkesa = new HttpRequestMessage(HttpMethod.Post, url))
            {
                kerkesa.Headers.Add("X-Avec-Key", SekretetAvec.Lexo("AvecInstallationKey"));
                kerkesa.Content = new StringContent(trupi.ToString(Formatting.None), Encoding.UTF8, "application/json");
                using (HttpResponseMessage pergjigja = klienti.SendAsync(kerkesa, anulimi.Token).GetAwaiter().GetResult())
                {
                    teksti = pergjigja.Content.ReadAsStringAsync().GetAwaiter().GetResult();
                    return (int)pergjigja.StatusCode;
                }
            }
        }

        // ===================== Ndihmese =====================

        private static List<Dictionary<string, object>> Lexo(SqlConnection db, string sql, int? afati, params SqlParameter[] parametrat)
        {
            var rreshtat = new List<Dictionary<string, object>>();
            using (var cmd = new SqlCommand(sql, db) { CommandTimeout = afati ?? 30 })
            {
                cmd.Parameters.AddRange(parametrat);
                using (SqlDataReader r = cmd.ExecuteReader())
                {
                    do
                    {
                        if (r.FieldCount == 0)
                            continue;
                        while (r.Read())
                        {
                            var rresht = new Dictionary<string, object>(r.FieldCount);
                            for (int i = 0; i < r.FieldCount; i++)
                                rresht[r.GetName(i)] = r.IsDBNull(i) ? null : r.GetValue(i);
                            rreshtat.Add(rresht);
                        }
                    } while (r.NextResult());
                }
            }
            return rreshtat;
        }

        private static void Exec(SqlConnection db, string sql, params SqlParameter[] parametrat)
        {
            using (var cmd = new SqlCommand(sql, db) { CommandTimeout = 300 })
            {
                cmd.Parameters.AddRange(parametrat);
                cmd.ExecuteNonQuery();
            }
        }

        private static SqlParameter P(decimal idNderm) => new SqlParameter("@nd", SqlDbType.Decimal) { Precision = 18, Scale = 0, Value = idNderm };

        private static byte[] Hash(JObject o)
        {
            using (var sha = SHA256.Create())
                return sha.ComputeHash(Encoding.UTF8.GetBytes(o.ToString(Formatting.None)));
        }

        // datat e databazes jane ne oren lokale te serverit (IIS dhe SQL ne te njejten makine): dergohen me zonen
        private static string Iso(DateTime d) =>
            new DateTimeOffset(DateTime.SpecifyKind(d, DateTimeKind.Local)).ToString("yyyy-MM-ddTHH:mm:ss.fffzzz", CultureInfo.InvariantCulture);

        // ===================== Pyetjet (@nd = IDNDERMARJE; @tegjitha = 0 -> vetem kodet ne #kode) =====================

        // Kodet e prekura qe nga versioni @last (Change Tracking):
        //  - artikujt/klientet e shtuar ose ndryshuar; kodi i vjeter i nje te ndryshuari ose te fshiri vjen nga
        //    T_INTEGRIM_FIREBASE_DOK (IDBURIMI), qe dokumenti i vjeter te fshihet;
        //  - cmimet dhe barkodet e shtuara/ndryshuara -> artikulli i tyre; ato te fshira -> T_INTEGRIM_FIREBASE_FSHIRJE (trigger);
        //  - njesite, taksat, kodifikimet dhe nivelet e cmimeve te ndryshuara -> artikujt/klientet qe i perdorin.
        // fshirjet e cmimeve/barkodeve lexohen nga cdo kompani POS e ndermarrjes: fshihen vetem ato qe i kane marre te gjitha
        private const string SqlPastroFshirjet = @"DELETE FROM dbo.T_INTEGRIM_FIREBASE_FSHIRJE WHERE IDNDERMARJE = @nd
    AND ID <= (SELECT MIN(ISNULL(FSHIRJAFUNDIT, 0)) FROM dbo.T_INTEGRIM_FIREBASE WHERE IDNDERMARJE = @nd);";

        private const string SqlNdryshimet = @"
SET NOCOUNT ON;
DECLARE @maxFshirje bigint = (SELECT MAX(ID) FROM dbo.T_INTEGRIM_FIREBASE_FSHIRJE WHERE IDNDERMARJE = @nd);
DECLARE @fshPare bigint = ISNULL((SELECT FSHIRJAFUNDIT FROM dbo.T_INTEGRIM_FIREBASE WHERE IDNDERMARJE = @nd AND IDKOMPANIE = @k), 0);

-- tabelat e referimit (te vogla): artikujt/klientet qe i perdorin skanohen vetem kur njera prej tyre ka ndryshuar
DECLARE @kod TABLE (ID numeric(18,0) PRIMARY KEY);
DECLARE @nj TABLE (ID numeric(18,0) PRIMARY KEY);
DECLARE @tx TABLE (ID numeric(18,0) PRIMARY KEY);
DECLARE @nc TABLE (ID numeric(18,0) PRIMARY KEY);
INSERT @kod SELECT DISTINCT c.IDKODIFIKIMI FROM CHANGETABLE(CHANGES dbo.T_KODIFIKIMARTIKULLI, @last) c;
INSERT @nj SELECT DISTINCT c.IDNJESIA FROM CHANGETABLE(CHANGES dbo.T_NJESIARTIKULLI, @last) c;
INSERT @tx SELECT DISTINCT c.IDTAKSA FROM CHANGETABLE(CHANGES dbo.T_TAKSAT, @last) c;
INSERT @nc SELECT DISTINCT c.IDNIVELCMIMI FROM CHANGETABLE(CHANGES dbo.T_NIVELCMIMI, @last) c;
DECLARE @ref bit = CASE WHEN EXISTS (SELECT 1 FROM @kod) OR EXISTS (SELECT 1 FROM @nj) OR EXISTS (SELECT 1 FROM @tx)
                             OR EXISTS (SELECT 1 FROM @nc) THEN 1 ELSE 0 END;

SELECT DISTINCT KODI FROM (
    SELECT KODI = UPPER(LTRIM(RTRIM(a.KODARTIKULLI)))
    FROM CHANGETABLE(CHANGES dbo.T_ARTIKULLI, @last) c JOIN dbo.T_ARTIKULLI a ON a.IDARTIKULLI = c.IDARTIKULLI
    WHERE a.IDNDERMARJE = @nd
    UNION ALL
    SELECT d.KODI
    FROM CHANGETABLE(CHANGES dbo.T_ARTIKULLI, @last) c
    JOIN dbo.T_INTEGRIM_FIREBASE_DOK d ON d.IDNDERMARJE = @nd AND d.IDKOMPANIE = @k AND d.ENTITETI = 'ITEM' AND d.IDBURIMI = c.IDARTIKULLI
    UNION ALL
    SELECT UPPER(LTRIM(RTRIM(a.KODARTIKULLI)))
    FROM CHANGETABLE(CHANGES dbo.T_CMIMARTIKULLI, @last) c
    JOIN dbo.T_CMIMARTIKULLI p ON p.IDCMIMARTIKULLI = c.IDCMIMARTIKULLI
    JOIN dbo.T_ARTIKULLI a ON a.IDARTIKULLI = p.IDARTIKULLI
    WHERE a.IDNDERMARJE = @nd
    UNION ALL
    SELECT UPPER(LTRIM(RTRIM(a.KODARTIKULLI)))
    FROM CHANGETABLE(CHANGES dbo.T_KODBARI, @last) c
    JOIN dbo.T_KODBARI b ON b.IDKODBARI = c.IDKODBARI
    JOIN dbo.T_ARTIKULLI a ON a.IDARTIKULLI = b.IDARTIKULLI
    WHERE a.IDNDERMARJE = @nd
    UNION ALL
    SELECT UPPER(LTRIM(RTRIM(a.KODARTIKULLI)))
    FROM dbo.T_INTEGRIM_FIREBASE_FSHIRJE f JOIN dbo.T_ARTIKULLI a ON a.IDARTIKULLI = f.IDARTIKULLI
    WHERE f.IDNDERMARJE = @nd AND f.ID > @fshPare AND f.ID <= @maxFshirje AND a.IDNDERMARJE = @nd
    UNION ALL
    SELECT UPPER(LTRIM(RTRIM(a.KODARTIKULLI)))
    FROM dbo.T_ARTIKULLI a
    WHERE @ref = 1 AND a.IDNDERMARJE = @nd AND (
           a.KODIFIKIMI1ARTIKULLI IN (SELECT ID FROM @kod)
        OR a.KODIFIKIMI2ARTIKULLI IN (SELECT ID FROM @kod)
        OR a.NJESI1ARTIKULLI IN (SELECT ID FROM @nj)
        OR ISNULL(NULLIF(a.IDTVSH, 0), (SELECT NIVELTVSH FROM dbo.T_NDERMARJE WHERE IDNDERMARJE = @nd)) IN (SELECT ID FROM @tx)
        OR a.IDARTIKULLI IN (SELECT p.IDARTIKULLI FROM dbo.T_CMIMARTIKULLI p WHERE p.IDNIVELCMIMI IN (SELECT ID FROM @nc)))
) x WHERE ISNULL(KODI, '') <> ''
OPTION (RECOMPILE);

SELECT DISTINCT KODI FROM (
    SELECT KODI = UPPER(LTRIM(RTRIM(k.KODKLIENTFURNITOR)))
    FROM CHANGETABLE(CHANGES dbo.T_KLIENTFURNITOR, @last) c JOIN dbo.T_KLIENTFURNITOR k ON k.IDKLIENTFURNITOR = c.IDKLIENTFURNITOR
    WHERE k.IDNDERMARJE = @nd
    UNION ALL
    SELECT d.KODI
    FROM CHANGETABLE(CHANGES dbo.T_KLIENTFURNITOR, @last) c
    JOIN dbo.T_INTEGRIM_FIREBASE_DOK d ON d.IDNDERMARJE = @nd AND d.IDKOMPANIE = @k AND d.ENTITETI = 'CUSTOMER' AND d.IDBURIMI = c.IDKLIENTFURNITOR
    UNION ALL
    SELECT UPPER(LTRIM(RTRIM(k.KODKLIENTFURNITOR)))
    FROM dbo.T_KLIENTFURNITOR k
    WHERE EXISTS (SELECT 1 FROM @nc) AND k.IDNDERMARJE = @nd AND k.IDNIVELCMIMI IN (SELECT ID FROM @nc)
) x WHERE ISNULL(KODI, '') <> ''
OPTION (RECOMPILE);

SELECT
    Magazinat        = CASE WHEN EXISTS (SELECT 1 FROM CHANGETABLE(CHANGES dbo.T_NJESIADMINISTRATIVE, @last) c) THEN 1 ELSE 0 END,
    GrupetKategorite = CASE WHEN EXISTS (SELECT 1 FROM @kod) THEN 1 ELSE 0 END,
    MaxFshirje       = ISNULL(@maxFshirje, 0);";

        // Artikujt: per cdo kod merret rreshti me i mire i ndermarrjes (aktiv para te fshirit), qe nje artikull i fshire me kod
        // te riperdorur te mos fshije kodin e gjalle. Cmimet ne AVEC jane pa TVSH: u shtohet TVSH-ja e artikullit. Cmimi baze =
        // niveli me kod '1' (sasia me e vogel). SalesPrices: nje cmim per nivel + sasi minimale (quantity), vetem ato aktive qe vlejne sot. Fushat dhe emrat jane ata te INTEGRIM-F5 (Barcodes/SalesPrices si tekst JSON).
        private const string SqlArtikujt = @"
SET NOCOUNT ON;
DECLARE @sot date = CAST(GETDATE() AS date);
-- artikulli pa nivel TVSH-je te vetin merr nivelin e ndermarrjes, si te faturat
DECLARE @tvshNd numeric(18,0) = (SELECT NIVELTVSH FROM dbo.T_NDERMARJE WHERE IDNDERMARJE = @nd);
IF OBJECT_ID('tempdb..#zgj') IS NOT NULL DROP TABLE #zgj;
IF OBJECT_ID('tempdb..#cm') IS NOT NULL DROP TABLE #cm;
IF OBJECT_ID('tempdb..#kand') IS NOT NULL DROP TABLE #kand;

CREATE TABLE #kand (IDARTIKULLI numeric(18,0) PRIMARY KEY, KODI nvarchar(200), Deleted bit);
IF @tegjitha = 1
    INSERT #kand
    SELECT a.IDARTIKULLI, UPPER(LTRIM(RTRIM(a.KODARTIKULLI))), CASE WHEN a.IDSTATUSDOK = 2 THEN 1 ELSE 0 END
    FROM dbo.T_ARTIKULLI a
    WHERE a.IDNDERMARJE = @nd AND LTRIM(RTRIM(ISNULL(a.KODARTIKULLI, ''))) <> '';
ELSE
    -- vetem kodet e prekura (k.KODI eshte UPPER/i pastruar; krahasimi = injoron hapesirat ne fund)
    INSERT #kand
    SELECT DISTINCT a.IDARTIKULLI, UPPER(LTRIM(RTRIM(a.KODARTIKULLI))), CASE WHEN a.IDSTATUSDOK = 2 THEN 1 ELSE 0 END
    FROM #kode k JOIN dbo.T_ARTIKULLI a ON a.KODARTIKULLI = k.KODI
    WHERE a.IDNDERMARJE = @nd;

SELECT t.IDARTIKULLI, t.Deleted
INTO #zgj
FROM (
    SELECT IDARTIKULLI, Deleted, rn = ROW_NUMBER() OVER (PARTITION BY KODI ORDER BY Deleted, IDARTIKULLI DESC)
    FROM #kand
) t
WHERE t.rn = 1
OPTION (RECOMPILE);
CREATE CLUSTERED INDEX IX_zgj ON #zgj (IDARTIKULLI);

-- Cmimi eshte unik per artikull + nivel + sasi minimale + periudhe (DTFILLIMIT/DTMBARIMIT). Dergohen vetem cmimet aktive qe vlejne sot
-- (datat jane dite: DTMBARIMIT vlen gjithe diten); kur per te njejtin artikull/nivel/sasi vlejne disa, merret ai me DTFILLIMIT me te madh.
-- Kodi i nivelit (i pastruar) eshte ai qe POS krahason me priceLevel e klientit, edhe kur dy nivele kane te njejtin kod.
-- Nivelet me TVSH (BRUTONETONIVELCMIMI = 1) e kane cmimin bruto, te tjeret marrin TVSH-ne e artikullit.
SELECT c.IDARTIKULLI, KODNIVELCMIMI = LTRIM(RTRIM(n.KODNIVELCMIMI)), Sasia = ISNULL(c.SASIMIN, 0),
       Bruto = CAST(ROUND(CASE WHEN n.BRUTONETONIVELCMIMI = 1 THEN c.CMIMI ELSE c.CMIMI * (1 + ISNULL(tx.NORMAPERQINDJE, 0) / 100) END, 2) AS decimal(18,2)),
       rn = ROW_NUMBER() OVER (PARTITION BY c.IDARTIKULLI, LTRIM(RTRIM(n.KODNIVELCMIMI)), ISNULL(c.SASIMIN, 0) ORDER BY c.DTFILLIMIT DESC, c.IDCMIMARTIKULLI DESC)
INTO #cm
FROM #zgj z
JOIN dbo.T_CMIMARTIKULLI c ON c.IDARTIKULLI = z.IDARTIKULLI
JOIN dbo.T_NIVELCMIMI n ON n.IDNIVELCMIMI = c.IDNIVELCMIMI AND n.IDSTATUSDOK <> 2
JOIN dbo.T_ARTIKULLI a ON a.IDARTIKULLI = c.IDARTIKULLI
LEFT JOIN dbo.T_TAKSAT tx ON tx.IDTAKSA = ISNULL(NULLIF(a.IDTVSH, 0), @tvshNd)
WHERE z.Deleted = 0 AND c.IDSTATUSDOK <> 2 AND c.CMIMI IS NOT NULL AND LTRIM(RTRIM(ISNULL(n.KODNIVELCMIMI, ''))) <> ''
  AND (c.DTFILLIMIT IS NULL OR CAST(c.DTFILLIMIT AS date) <= @sot) AND (c.DTMBARIMIT IS NULL OR CAST(c.DTMBARIMIT AS date) >= @sot)
  AND (c.IDNJESIA IS NULL OR c.IDNJESIA = a.NJESI1ARTIKULLI) AND ISNULL(c.SASIMIN, 0) >= 0 AND c.IdDetajim IS NULL;
DELETE FROM #cm WHERE rn > 1;
CREATE CLUSTERED INDEX IX_cm ON #cm (IDARTIKULLI, KODNIVELCMIMI, Sasia);

-- rezultati lexohet gradualisht nderkohe qe dergohet: SNAPSHOT qe te mos mbaje kycje
SET TRANSACTION ISOLATION LEVEL SNAPSHOT;
SELECT
    IdBurimi        = z.IDARTIKULLI,
    Deleted         = z.Deleted,
    Code            = UPPER(LTRIM(RTRIM(a.KODARTIKULLI))),
    Description     = ISNULL(a.PERSHKRIMARTIKULLI, ''),
    LongDescription = ISNULL(a.PERSHKRIMARTIKULLI, ''),
    BaseUOM         = ISNULL(nj.KODNJESIA, ''),
    VAT             = CAST(ISNULL(tx.NORMAPERQINDJE, 0) AS decimal(9,4)),
    CategoryCode    = REPLACE(ISNULL(NULLIF(LTRIM(RTRIM(k1.KODKODIFIKIMI)), ''), 'PA KATEGORI'), '/', '_'),   -- si id-ja e dokumentit ne Firebase
    GroupCode       = REPLACE(ISNULL(NULLIF(LTRIM(RTRIM(k2.KODKODIFIKIMI)), ''), 'PA GRUPIM'), '/', '_'),
    BasePrice       = (SELECT TOP (1) p.Bruto FROM #cm p WHERE p.IDARTIKULLI = a.IDARTIKULLI AND p.KODNIVELCMIMI = '1' ORDER BY p.Sasia),
    ItemType        = CASE a.KLASA WHEN 3 THEN N'Sherbim' ELSE N'Inventar' END,
    ExemptFromVAT   = CASE WHEN tx.EPERJASHTUAR = 1 THEN ISNULL(tx.TIPIIPERJASHTIMIT, N'E') ELSE N'' END,
    Active          = CAST(ISNULL(a.AKTIV, 1) AS bit),
    ModifiedDate    = ISNULL(a.DTMODIFIKIMI, a.DTKRIJIMI),
    BaseBarcode     = (SELECT TOP 1 b.PERSHKRIMI FROM dbo.T_KODBARI b WHERE b.IDARTIKULLI = a.IDARTIKULLI ORDER BY b.IDKODBARI),
    Barcodes        = (SELECT '[' + STRING_AGG(CAST('""' + STRING_ESCAPE(UPPER(LTRIM(RTRIM(b.PERSHKRIMI))), 'json') + '""' AS nvarchar(max)), ',')
                                    WITHIN GROUP (ORDER BY b.IDKODBARI) + ']'
                       FROM dbo.T_KODBARI b WHERE b.IDARTIKULLI = a.IDARTIKULLI AND LTRIM(RTRIM(ISNULL(b.PERSHKRIMI, ''))) <> ''),
    -- per nivel, sasia ne rritje: POS-i i vjeter (pa quantity) merr te parin = cmimi per sasine me te vogel
    SalesPrices     = (SELECT '[' + STRING_AGG(CAST('{""priceLevel"":""' + STRING_ESCAPE(p.KODNIVELCMIMI, 'json') + '"",""quantity"":'
                                + FORMAT(p.Sasia, '0.###', 'en-US') + ',""value"":' + CAST(p.Bruto AS nvarchar(40)) + '}' AS nvarchar(max)), ',')
                                WITHIN GROUP (ORDER BY p.KODNIVELCMIMI, p.Sasia) + ']'
                       FROM #cm p WHERE p.IDARTIKULLI = a.IDARTIKULLI AND p.Bruto > 0)
FROM #zgj z
JOIN dbo.T_ARTIKULLI a ON a.IDARTIKULLI = z.IDARTIKULLI
LEFT JOIN dbo.T_NJESIARTIKULLI nj ON nj.IDNJESIA = a.NJESI1ARTIKULLI
LEFT JOIN dbo.T_TAKSAT tx ON tx.IDTAKSA = ISNULL(NULLIF(a.IDTVSH, 0), @tvshNd)
LEFT JOIN dbo.T_KODIFIKIMARTIKULLI k1 ON k1.IDKODIFIKIMI = a.KODIFIKIMI1ARTIKULLI
LEFT JOIN dbo.T_KODIFIKIMARTIKULLI k2 ON k2.IDKODIFIKIMI = a.KODIFIKIMI2ARTIKULLI;";

        // Klientet (LLOJIKF = 1); joaktiv, i fshire ose i kthyer ne furnitor = i fshire ne Firebase
        private const string SqlKlientet = @"
SET NOCOUNT ON;
SET TRANSACTION ISOLATION LEVEL SNAPSHOT;
SELECT IdBurimi, Deleted, code, description, nipt, priceLevel, modifiedDate FROM (
    SELECT IdBurimi = k.IDKLIENTFURNITOR,
           Deleted = CAST(CASE WHEN k.IDSTATUSDOK = 2 OR ISNULL(k.AKTIVKF, 1) = 0 OR k.LLOJIKF <> 1 THEN 1 ELSE 0 END AS bit),
           code = UPPER(LTRIM(RTRIM(k.KODKLIENTFURNITOR))),
           description = REPLACE(REPLACE(ISNULL(k.EMERTIMIKF, ''), ';', ''), '|', ''),
           nipt = UPPER(LTRIM(RTRIM(ISNULL(k.NIPTKF, '')))),
           priceLevel = LTRIM(RTRIM(ISNULL(n.KODNIVELCMIMI, ''))),
           modifiedDate = ISNULL(k.DTMODIFIKIMI, k.DTKRIJIMI),
           rn = ROW_NUMBER() OVER (PARTITION BY UPPER(LTRIM(RTRIM(k.KODKLIENTFURNITOR))) ORDER BY
                    CASE WHEN k.IDSTATUSDOK = 2 OR ISNULL(k.AKTIVKF, 1) = 0 OR k.LLOJIKF <> 1 THEN 1 ELSE 0 END, k.IDKLIENTFURNITOR DESC)
    FROM dbo.T_KLIENTFURNITOR k
    LEFT JOIN dbo.T_NIVELCMIMI n ON n.IDNIVELCMIMI = k.IDNIVELCMIMI
    WHERE k.IDNDERMARJE = @nd AND LTRIM(RTRIM(ISNULL(k.KODKLIENTFURNITOR, ''))) <> ''
      AND (@tegjitha = 1 OR k.KODKLIENTFURNITOR IN (SELECT KODI FROM #kode))
) t WHERE rn = 1
OPTION (RECOMPILE);";

        private const string SqlMagazinat = @"
SET TRANSACTION ISOLATION LEVEL SNAPSHOT;
SELECT IdBurimi = m.IDNJESIADM, code = LTRIM(RTRIM(m.KODI)), description = ISNULL(m.PERSHKRIMI, ''), modifiedDate = ISNULL(m.DTMODIFIKIMI, m.DTKRIJIMI)
FROM dbo.T_NJESIADMINISTRATIVE m
WHERE m.IDNDERMARJE = @nd AND m.IDSTATUSDOK <> 2 AND ISNULL(m.AKTIV, 1) = 1 AND LTRIM(RTRIM(ISNULL(m.KODI, ''))) <> ''
  AND @tegjitha = @tegjitha;";

        private const string SqlGrupet = @"
SET TRANSACTION ISOLATION LEVEL SNAPSHOT;
SELECT code = ISNULL(NULLIF(LTRIM(RTRIM(k2.KODKODIFIKIMI)), ''), 'PA GRUPIM'), description = MAX(ISNULL(k2.PERSHKRIMKODIFIKIMI, ''))
FROM dbo.T_ARTIKULLI a LEFT JOIN dbo.T_KODIFIKIMARTIKULLI k2 ON k2.IDKODIFIKIMI = a.KODIFIKIMI2ARTIKULLI
WHERE a.IDNDERMARJE = @nd AND a.IDSTATUSDOK <> 2 AND @tegjitha = @tegjitha
GROUP BY ISNULL(NULLIF(LTRIM(RTRIM(k2.KODKODIFIKIMI)), ''), 'PA GRUPIM');";

        private const string SqlKategorite = @"
SET TRANSACTION ISOLATION LEVEL SNAPSHOT;
SELECT code = c.code, description = MAX(c.description),
       groupCodes = '[' + STRING_AGG(CAST('""' + STRING_ESCAPE(c.groupCode, 'json') + '""' AS nvarchar(max)), ',') WITHIN GROUP (ORDER BY c.groupCode) + ']'
FROM (
    SELECT DISTINCT code = ISNULL(NULLIF(LTRIM(RTRIM(k1.KODKODIFIKIMI)), ''), 'PA KATEGORI'),
                    description = ISNULL(k1.PERSHKRIMKODIFIKIMI, ''),
                    groupCode = REPLACE(ISNULL(NULLIF(LTRIM(RTRIM(k2.KODKODIFIKIMI)), ''), 'PA GRUPIM'), '/', '_')
    FROM dbo.T_ARTIKULLI a
    LEFT JOIN dbo.T_KODIFIKIMARTIKULLI k1 ON k1.IDKODIFIKIMI = a.KODIFIKIMI1ARTIKULLI
    LEFT JOIN dbo.T_KODIFIKIMARTIKULLI k2 ON k2.IDKODIFIKIMI = a.KODIFIKIMI2ARTIKULLI
    WHERE a.IDNDERMARJE = @nd AND a.IDSTATUSDOK <> 2 AND @tegjitha = @tegjitha
) c
GROUP BY c.code;";
    }

    /// <summary>Licenca e AVEC OPERATIONS nuk lejon faqet e POS-it (skaduar ose e caktivizuar nga AVEC).</summary>
    public sealed class LicencaOperationsException : InvalidOperationException
    {
        public LicencaOperationsException(string message) : base(message) { }
    }
}
