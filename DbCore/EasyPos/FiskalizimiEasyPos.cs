using System;
using System.Collections.Concurrent;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Globalization;
using System.Linq;
using System.Security.Cryptography;
using System.Text;
using System.Text.RegularExpressions;
using System.Threading;
using System.Xml.Linq;
using Avec.Infrastructure.Data.AdoNet;
using DbCore.DbAdmin;
using DbCore.DbArkaBanka;
using DbCore.DbInventari;
using DbCore.DbKontabiliteti;
using DbCore.DbRegjistrim;
using DbCore.IMBUtils.DataBase;
using DbCore.IMBUtils.Licencimi;
using Newtonsoft.Json.Linq;
using NLog;

namespace DbCore.EasyPos
{
    public enum StatusiFiskal : byte { NePritje = 0, Fiskalizuar = 1, Refuzuar = 2, PretEic = 3 }

    public sealed class RezultatiFiskal
    {
        public StatusiFiskal Statusi;
        public string Mesazhi, Iic, Fic, Eic;
        /// <summary>E fiskalizuar (edhe kur EIC-i i fatures elektronike vjen me vone).</summary>
        public bool Sukses => Statusi == StatusiFiskal.Fiskalizuar || Statusi == StatusiFiskal.PretEic;
    }

    /// <summary>
    /// Fiskalizimi i dokumenteve te Accounting me easyPOS. Dokumenti ruhet i pari ne Accounting; pastaj kerkesa me docId unik ruhet
    /// ne T_FISKAL_DOKUMENTI dhe dergohet. Kur rezultati nuk dihet (internet, tatimet) mbetet "ne pritje" dhe agjenti e provon
    /// perseri me TE NJEJTIN docId, qe fatura te mos fiskalizohet dy here. E refuzuara korrigjohet dhe merr docId te ri.
    /// IIC, NIVF dhe EIC shkruhen edhe te T_KOKASHITJE, prej ku i lexojne listat, printimet dhe raportet.
    /// </summary>
    public static class FiskalizimiEasyPos
    {
        /// <summary>LLOJI i dokumentit: fature, balance hapjeje, depozitim, terheqje.</summary>
        public const string Fature = "F", Balance = "H", Depozitim = "D", Terheqje = "W";

        private const string PrefiksiToken = "dpapi:";
        private static readonly byte[] Entropia = Encoding.UTF8.GetBytes("AVEC.EasyPos.v1");
        private static readonly Logger log = LogManager.GetLogger("EasyPos");
        private static readonly TimeZoneInfo ZonaShqiperise = GjejZonen();
        // easyPOS do nje kerkese ne te njejten kohe per biznes
        private static readonly ConcurrentDictionary<string, object> radhaTokenit = new ConcurrentDictionary<string, object>();
        private static Timer kohematesi;
        private static int neEkzekutim;

        // ===================== Konfigurimi i ndermarrjes =====================

        /// <summary>Mjedisi (dev/prod) i token-it te ruajtur te ndermarrjes; null kur nuk ka token.</summary>
        public static string Mjedisi(int idNdermarrje)
        {
            using (SqlConnection db = Hap())
                return KaTabelat(db) ? Skalar(db, "SELECT MJEDISI FROM dbo.T_FISKAL_KONFIGURIMI WHERE IDNDERMARJE = @nd", P("@nd", idNdermarrje)) as string : null;
        }

        /// <summary>Ruan mjedisin dhe token-in e ndermarrjes (i enkriptuar per kete server). Token bosh = mbetet ai qe ishte, vetem ne te njejtin mjedis.</summary>
        public static void RuajKonfigurimin(int idNdermarrje, string mjedisi, string token, int idPerdoruesi)
        {
            if (string.IsNullOrWhiteSpace(token))
            {
                if (Mjedisi(idNdermarrje) != mjedisi)
                    throw new GabimFature("Vendosni token-in e easyPOS për mjedisin e zgjedhur.");
                return;
            }
            string ruajtur = Enkripto(new KredencialetEasyPos(token, mjedisi).Token);
            using (SqlConnection db = Hap())
                Exec(db, @"UPDATE dbo.T_FISKAL_KONFIGURIMI SET MJEDISI = @m, TOKEN = @t, IDPERDORUESI = @p, DTMODIFIKIMI = GETDATE() WHERE IDNDERMARJE = @nd;
IF @@ROWCOUNT = 0 INSERT dbo.T_FISKAL_KONFIGURIMI (IDNDERMARJE, MJEDISI, TOKEN, IDPERDORUESI) VALUES (@nd, @m, @t, @p);",
                    P("@nd", idNdermarrje), P("@m", mjedisi), P("@t", ruajtur), P("@p", idPerdoruesi));
        }

        public static void FshiKonfigurimin(int idNdermarrje)
        {
            using (SqlConnection db = Hap())
                Exec(db, "DELETE FROM dbo.T_FISKAL_KONFIGURIMI WHERE IDNDERMARJE = @nd", P("@nd", idNdermarrje));
        }

        /// <summary>Provon token-in e ruajtur duke lexuar operatoret e biznesit nga easyPOS.</summary>
        public static List<KeyValuePair<string, string>> Provo(int idNdermarrje)
        {
            using (SqlConnection db = Hap())
                return EasyPosKlienti.Operatoret(Kredencialet(db, idNdermarrje));
        }

        /// <summary>Kodi SWIFT i bankave qe dalin ne fature: pa te easyPOS nuk e pranon llogarine bankare.</summary>
        public static List<Dictionary<string, object>> Bankat(int idNdermarrje)
        {
            using (SqlConnection db = Hap())
                return LexoBankat(db, idNdermarrje);
        }

        private static List<Dictionary<string, object>> LexoBankat(SqlConnection db, int idNdermarrje) =>
            Lexo(db, @"SELECT b.IDBANKA, b.KODIBANKA, b.EMERBANKA, b.IBAN, b.NRLLOGARIBANKA, b.IDMONEDHABANKA, s.SWIFT
FROM dbo.T_BANKA b LEFT JOIN dbo.T_FISKAL_BANKA s ON s.IDBANKA = b.IDBANKA
WHERE b.IDNDERMARJE = @nd AND b.IDSTATUSDOK <> 2 AND b.SHFAQNEEINVOICE = 1 ORDER BY b.KODIBANKA", P("@nd", idNdermarrje));

        public static void RuajSwift(int idNdermarrje, int idBanka, string swift)
        {
            swift = (swift ?? "").Trim().ToUpperInvariant();
            if (swift != "" && !Regex.IsMatch(swift, "^[A-Z]{6}[A-Z0-9]{2}([A-Z0-9]{3})?$"))
                throw new GabimFature("Kodi SWIFT nuk është i rregullt: " + swift);
            using (SqlConnection db = Hap())
                Exec(db, @"DELETE s FROM dbo.T_FISKAL_BANKA s JOIN dbo.T_BANKA b ON b.IDBANKA = s.IDBANKA WHERE s.IDBANKA = @b AND b.IDNDERMARJE = @nd;
IF @s <> '' INSERT dbo.T_FISKAL_BANKA (IDBANKA, SWIFT) SELECT IDBANKA, @s FROM dbo.T_BANKA WHERE IDBANKA = @b AND IDNDERMARJE = @nd;",
                    P("@b", idBanka), P("@nd", idNdermarrje), P("@s", swift));
        }

        private static KredencialetEasyPos Kredencialet(SqlConnection db, int idNdermarrje)
        {
            var r = Lexo(db, "SELECT MJEDISI, TOKEN FROM dbo.T_FISKAL_KONFIGURIMI WHERE IDNDERMARJE = @nd", P("@nd", idNdermarrje)).FirstOrDefault();
            if (r == null)
                throw new GabimFature("Ndërmarrja nuk ka token të easyPOS. Vendoseni te Administrimi > Fiskalizimi (easyPOS).");
            return new KredencialetEasyPos(Dekripto((string)r["TOKEN"]), (string)r["MJEDISI"]);
        }

        // DPAPI e makines: nje kopje e databazes (backup, DRAFT per klient te ri) nuk e mbart token-in te perdorshem
        private static string Enkripto(string token) =>
            PrefiksiToken + Convert.ToBase64String(ProtectedData.Protect(Encoding.UTF8.GetBytes(token), Entropia, DataProtectionScope.LocalMachine));

        private static string Dekripto(string ruajtur)
        {
            try
            {
                return Encoding.UTF8.GetString(ProtectedData.Unprotect(Convert.FromBase64String(ruajtur.Substring(PrefiksiToken.Length)), Entropia, DataProtectionScope.LocalMachine));
            }
            catch (CryptographicException)
            {
                throw new GabimFature("Token-i i easyPOS është ruajtur në një server tjetër. Vendoseni përsëri te Administrimi > Fiskalizimi (easyPOS).");
            }
        }

        // ===================== Faturat =====================

        /// <summary>Fiskalizon nje fature shitjeje ose autofature te ruajtur. Kthen gjithmone rezultat (nuk hedh gabim te pritshem).</summary>
        public static RezultatiFiskal Fiskalizo(int idKoka, int idPerdoruesi, bool elektronike = false)
        {
            try
            {
                using (SqlConnection db = Hap())
                {
                    if (!KaTabelat(db))
                        throw new GabimFature("Databaza nuk është përditësuar për easyPOS (skripti draft-41).");
                    var ekzistues = Lexo(db, "SELECT ID, STATUSI FROM dbo.T_FISKAL_DOKUMENTI WHERE LLOJI = @l AND IDDOKUMENTI = @d", P("@l", Fature), P("@d", idKoka)).FirstOrDefault();
                    if (ekzistues != null && (StatusiFiskal)Convert.ToByte(ekzistues["STATUSI"]) != StatusiFiskal.Refuzuar)
                        return Dergo(db, Convert.ToInt64(ekzistues["ID"]));   // e derguar tashme: vazhdon e njejta kerkese

                    FaturaFiskale f = LexoFaturen(db, idKoka, elektronike, out int idNdermarrje);
                    KredencialetEasyPos k = Kredencialet(db, idNdermarrje);
                    if (!string.IsNullOrEmpty(f.IicOrigjinale))
                        f.KthimIPlote = f.KthimIPlote && Skalar(db, "SELECT 1 FROM dbo.T_FISKAL_DOKUMENTI WHERE LLOJI = 'F' AND IIC = @i AND MJEDISI = @m AND STATUSI IN (1, 3)",
                            P("@i", f.IicOrigjinale), P("@m", k.Mjedisi)) != null;   // anulimi merr te dhenat nga fatura e ruajtur te easyPOS
                    JObject kerkesa = KerkesaFiskale.Nderto(f, Sot(), out string veprimi);
                    return Dergo(db, FutNeRadhe(db, Fature, idKoka, idNdermarrje, k.Mjedisi, veprimi, kerkesa, idPerdoruesi));
                }
            }
            catch (GabimFature ex)
            {
                return new RezultatiFiskal { Statusi = StatusiFiskal.Refuzuar, Mesazhi = ex.Message };
            }
            catch (Exception ex)
            {
                log.Error(ex, $"Fatura {idKoka} nuk u fiskalizua");
                return new RezultatiFiskal { Statusi = StatusiFiskal.Refuzuar, Mesazhi = "Gabim i papritur: " + ex.Message };
            }
        }

        /// <summary>
        /// Arsyeja pse dokumenti nuk ndryshohet/fshihet (null = lejohet): eshte derguar ose po dergohet te easyPOS.
        /// Faturat e fiskalizuara ne mjedisin dev jane prova: ato mund te fshihen.
        /// </summary>
        public static string ArsyejaKycjes(int idDokumenti, string lloji = Fature, bool fshirje = false)
        {
            using (SqlConnection db = Hap())
            {
                if (!KaTabelat(db))
                    return null;
                var r = Lexo(db, "SELECT STATUSI, MJEDISI FROM dbo.T_FISKAL_DOKUMENTI WHERE LLOJI = @l AND IDDOKUMENTI = @d", P("@l", lloji), P("@d", idDokumenti)).FirstOrDefault();
                if (r == null)
                    return null;
                switch ((StatusiFiskal)Convert.ToByte(r["STATUSI"]))
                {
                    case StatusiFiskal.Refuzuar: return null;
                    case StatusiFiskal.NePritje: return "Dokumenti po fiskalizohet (në pritje te easyPOS) dhe nuk mund të ndryshohet ose fshihet.";
                    default:
                        return fshirje && (string)r["MJEDISI"] == KredencialetEasyPos.Dev ? null
                            : "Dokumenti është i fiskalizuar dhe nuk mund të ndryshohet ose fshihet. Përdorni kthimin.";
                }
            }
        }

        /// <summary>E ka kryer fiskalizimin (jo ne pritje te easyPOS, jo e refuzuar)?</summary>
        internal static bool EshteFiskalizuar(int idKoka)
        {
            using (SqlConnection db = Hap())
                return KaTabelat(db) && Skalar(db, "SELECT 1 FROM dbo.T_FISKAL_DOKUMENTI WHERE LLOJI = 'F' AND IDDOKUMENTI = @d AND STATUSI IN (1, 3)", P("@d", idKoka)) != null;
        }

        private static FaturaFiskale LexoFaturen(SqlConnection db, int idKoka, bool elektronike, out int idNdermarrje)
        {
            var koka = new clsKokaShitje(idKoka);
            idNdermarrje = koka.IdNdermarrje;
            var nd = new clsNdermarrje(idNdermarrje);
            if (!nd.Fiskalizimi)
                throw new GabimFature(JoAktiv);
            if (koka.IdStatusDok != 1)
                throw new GabimFature("Fiskalizohen vetëm dokumentet e ruajtura (jo draft).");
            if (!string.IsNullOrWhiteSpace(koka.NIVF))
                throw new GabimFature("Fatura është e fiskalizuar.");
            string niveli = clsNivelRegjistrimi.ktheKodNivelRegjistrimi(koka.IdNivel);
            if (niveli != "FSH" && niveli != "FB")
                throw new GabimFature("Fiskalizohen vetëm faturat e shitjes dhe autofaturat e blerjes.");
            if (Skalar(db, "IF OBJECT_ID('dbo.T_POS_SHITJE', 'U') IS NOT NULL SELECT TOP (1) 1 FROM dbo.T_POS_SHITJE WHERE IDKOKASHITJE = @d", P("@d", idKoka)) != null)
                throw new GabimFature("Dokumenti vjen nga AVEC POS: fiskalizimi i tij bëhet te POS-i.");

            var kf = new clsKlientFurnitor(koka.IdKlientFurnitor);
            var f = new FaturaFiskale
            {
                Blerje = niveli == "FB",
                Eksport = niveli == "FSH" && koka.Dogana,
                NdermarrjaMeTvsh = nd.MeTvsh,
                NgarkeseEKundert = kf.AutoNgarkese,
                Elektronike = elektronike,
                Data = koka.DtDok,
                Afati = koka.DtMaturimi,
                FurnizimiNga = koka.DtFillimi,
                FurnizimiDeri = koka.DtMbarimi,
                Shenime = koka.Pershkrimi,
                Kursi = Dec(koka.Kursi),
                Monedha = new clsMonedha(koka.IdMonedha).KodiMonedha?.Trim().ToUpperInvariant(),
                TipiAutofatures = koka.TipiIVetefaturimit?.Trim(),
                Procesi = Kodi(koka.Procesi > 0 ? koka.ktheKodDhePershkrimProcesi(koka.Procesi) : null, @"\bP\d{1,2}\b"),
                TipiElektronik = Kodi(koka.EInvoiceType > 0 ? koka.ktheKodDhePershkrimTipiEinvoice(koka.EInvoiceType) : null, @"\b\d{2,3}\b"),
                Pagesa = LlojiPageses(koka),
            };
            if (koka.IdOperator > 0)
                f.Operatori = Convert.ToString(clsOperator.MerrKodOperatoriSipasId(koka.IdOperator, idNdermarrje)[0]);

            string nipti = (kf.NiptiKF ?? "").Trim(), tipiId = (kf.TipiId ?? "").Trim();
            if (tipiId == "" && Regex.IsMatch(nipti, "^[A-Za-z][0-9]{8}[A-Za-z]$"))
                tipiId = "NUIS";
            string qyteti = (kf.EmriQytetitKF ?? "").Trim();
            if (qyteti != "")
            {
                string emri = new clsQyteti(qyteti, idNdermarrje).EmriQyteti;
                qyteti = string.IsNullOrWhiteSpace(emri) ? qyteti : emri;
            }
            string adresa = koka.AdresaFaturimit;
            if (string.IsNullOrWhiteSpace(adresa) && kf.OColAdresat != null && kf.OColAdresat.Count > 0)
                adresa = kf.OColAdresat[0].Adresa;
            f.Pala = new PalaFiskale { TipiId = tipiId, NrId = nipti, Emri = kf.EmertimiKF, Adresa = adresa, Qyteti = qyteti, Shteti = kf.ShtetiKF };

            if (f.Pagesa == PagesaFiskale.Banke && !f.Blerje)
                f.Llogarite = Llogarite(db, nd, idNdermarrje);

            var taksat = new Dictionary<int, clsTaksa>();
            var njesite = new Dictionary<int, string>();
            colTrupiShitje trupi = koka.merrTrupShitje();
            if (trupi.Any(t => t.IdLlojVeprimi != 1))
                throw new GabimFature("Nuk mund të fiskalizohen fatura me llogari, vetëm me artikuj.");
            decimal bruto = trupi.Sum(t => Dec(t.VleftaMeTvsh));
            // zbritja e fatures shperndahet mbi rreshtat, si ne printim
            decimal faktori = bruto == 0 ? 1 : 1 - Dec(koka.Zbritje) / bruto;
            foreach (clsTrupiShitje t in trupi)
            {
                if (!taksat.TryGetValue(t.Tvsh, out clsTaksa taksa))
                    taksat[t.Tvsh] = taksa = t.Tvsh > 0 ? new clsTaksa(t.Tvsh) : null;
                if (!njesite.TryGetValue(t.IdNjesia, out string njesia))
                {
                    var n = new clsNjesiArtikulli(t.IdNjesia);
                    njesite[t.IdNjesia] = njesia = string.IsNullOrWhiteSpace(n.KodEinvoice) ? n.KodNjesia : n.KodEinvoice;
                }
                f.Rreshtat.Add(new RreshtiFiskal
                {
                    Kodi = t.Kodi?.Trim(),
                    Emri = t.Pershkrimi?.Trim(),
                    Njesia = njesia,
                    Sasia = Dec(t.Sasia),
                    Vlefta = Dec(t.VleftaMeTvsh) * faktori,
                    Tvsh = taksa?.NormaPerqindje ?? 0,
                    Perjashtimi = taksa?.TipiIPerjashtimit?.Trim(),
                });
            }

            decimal ndryshimi = f.Rreshtat.Sum(r => Math.Round(r.Vlefta, 2, MidpointRounding.AwayFromZero)) - Dec(koka.TotaliMeZbritjeMeTVSH);
            if (Math.Abs(ndryshimi) > 1 + 0.01m * f.Rreshtat.Count)
                throw new GabimFature($"Shuma e rreshtave nuk përputhet me totalin e faturës (ndryshim {ndryshimi:0.00}).");
            // qindarkat e rrumbullakimit te zbritjes i merr rreshti me i madh, qe totali fiskal te jete ai i fatures
            if (ndryshimi != 0 && Math.Abs(ndryshimi) <= 0.01m * f.Rreshtat.Count)
            {
                RreshtiFiskal meIMadhi = f.Rreshtat.Where(r => r.Sasia != 0).OrderByDescending(r => Math.Abs(r.Vlefta)).FirstOrDefault();
                if (meIMadhi != null)
                    meIMadhi.Vlefta = Math.Round(meIMadhi.Vlefta, 2, MidpointRounding.AwayFromZero) - Math.Round(ndryshimi, 2, MidpointRounding.AwayFromZero);
            }

            LexoOrigjinalen(db, koka, idNdermarrje, f);
            return f;
        }

        /// <summary>Kthimi: gjen faturen origjinale nga NIVF-ja dhe sheh nese kthehet e gjitha.</summary>
        private static void LexoOrigjinalen(SqlConnection db, clsKokaShitje koka, int idNdermarrje, FaturaFiskale f)
        {
            string nivf = (koka.NivfKthim ?? "").Trim();
            if (nivf == "")
                return;
            var o = Lexo(db, "SELECT TOP (1) IDSHITJEKOKA, IIC, EIC FROM dbo.T_KOKASHITJE WHERE IDNDERM = @nd AND NIVF = @n AND IDSTATUSDOK = 1 ORDER BY IDSHITJEKOKA DESC", P("@nd", idNdermarrje), P("@n", nivf)).FirstOrDefault();
            f.IicOrigjinale = Convert.ToString(o?["IIC"]);
            if (string.IsNullOrWhiteSpace(f.IicOrigjinale))
                throw new GabimFature("Fatura origjinale me këtë NIVF nuk u gjet, prandaj kthimi nuk mund të fiskalizohet.");
            f.OrigjinaljaElektronike = !string.IsNullOrWhiteSpace(Convert.ToString(o["EIC"]));
            int idOrigjinale = Convert.ToInt32(o["IDSHITJEKOKA"]);
            bool kaKthimTjeter = Skalar(db, "SELECT TOP (1) 1 FROM dbo.T_KOKASHITJE WHERE IDNDERM = @nd AND NIVFKTHIM = @n AND IDSHITJEKOKA <> @d AND IDSTATUSDOK = 1 AND ISNULL(NIVF, '') <> ''",
                P("@nd", idNdermarrje), P("@n", nivf), P("@d", koka.IdShitjeKoka)) != null;
            var origjinalja = new clsKokaShitje(idOrigjinale);
            f.KthimIPlote = !kaKthimTjeter
                && Math.Abs(Dec(origjinalja.TotaliMeZbritjeMeTVSH) + Dec(koka.TotaliMeZbritjeMeTVSH)) < 0.01m
                && Sasite(origjinalja.merrTrupShitje(), 1).SequenceEqual(Sasite(koka.merrTrupShitje(), -1));
        }

        private static IEnumerable<string> Sasite(colTrupiShitje trupi, int shenja) =>
            trupi.GroupBy(t => (t.Kodi ?? "").Trim().ToUpperInvariant() + "|" + t.IdNjesia)
                .Select(g => g.Key + "|" + Math.Round(shenja * g.Sum(t => Dec(t.Sasia)), 4).ToString("0.####"))
                .OrderBy(x => x, StringComparer.Ordinal).ToList();

        /// <summary>Arke = cash, karte = karte; cdo gje tjeter (me mirebesim, banke, pezull) = pagese pa cash.</summary>
        private static PagesaFiskale LlojiPageses(clsKokaShitje koka)
        {
            switch (koka.IdMenyrePagese)
            {
                case (int)MenyrePagese.Arke: return PagesaFiskale.Cash;
                case (int)MenyrePagese.Pagese_Automatike:   // paguhet menjehere ne arken ose banken e zgjedhur
                    return koka.IdArka > 0 && new clsBanka(koka.IdArka).LlojArkaBanka ? PagesaFiskale.Banke : PagesaFiskale.Cash;
                case (int)MenyrePagese.Karte_krediti: return PagesaFiskale.Karte;
                default: return PagesaFiskale.Banke;
            }
        }

        /// <summary>Bankat e shenuara "shfaq ne e-invoice" qe kane kod SWIFT.</summary>
        private static List<LlogariBankare> Llogarite(SqlConnection db, clsNdermarrje nd, int idNdermarrje) =>
            LexoBankat(db, idNdermarrje).Where(b => b["SWIFT"] != null).Select(b => new LlogariBankare
            {
                Iban = string.IsNullOrWhiteSpace((string)b["IBAN"]) ? (string)b["NRLLOGARIBANKA"] : (string)b["IBAN"],
                Titullari = nd.NdermarrjePershkrimi,
                Banka = (string)b["EMERBANKA"],
                Swift = (string)b["SWIFT"],
                Shteti = "ALB",
                KodiShtetit = "AL",
                Monedha = KodiMonedhes(Convert.ToInt32(b["IDMONEDHABANKA"] ?? 0)),
            }).ToList();

        private static string KodiMonedhes(int id)
        {
            string k = id > 0 ? new clsMonedha(id).KodiMonedha?.Trim().ToUpperInvariant() : null;
            return string.IsNullOrEmpty(k) || k == "LEK" ? "ALL" : k;
        }

        private static string Kodi(DataTable dt, string formati)
        {
            if (dt == null || dt.Rows.Count == 0)
                return null;
            Match m = Regex.Match(string.Join(" ", dt.Rows[0].ItemArray), formati);
            return m.Success ? m.Value : null;
        }

        // ===================== Arka =====================

        /// <summary>Balanca e hapjes, depozitimi ose terheqja e arkes (ne leke). Dokumenti i Accounting duhet te jete ruajtur.</summary>
        public static RezultatiFiskal FiskalizoArken(string lloji, int idDokumenti, clsBanka arka, decimal shuma, DateTime data, string shenime, int idNdermarrje, int idPerdoruesi)
        {
            try
            {
                using (SqlConnection db = Hap())
                {
                    if (!KaTabelat(db))
                        throw new GabimFature("Databaza nuk është përditësuar për easyPOS (skripti draft-41).");
                    if (!Aktiv(db, idNdermarrje))
                        throw new GabimFature(JoAktiv);
                    if (data.Date != Sot())
                        throw new GabimFature("easyPOS pranon vetëm veprime arke me datën e sotme.");
                    if (KodiMonedhes(arka.IdMonedhaBanka) != "ALL")
                        throw new GabimFature("Te easyPOS deklarohet vetëm arka në lekë.");
                    var r = Lexo(db, "SELECT ID, STATUSI FROM dbo.T_FISKAL_DOKUMENTI WHERE LLOJI = @l AND IDDOKUMENTI = @d", P("@l", lloji), P("@d", idDokumenti)).FirstOrDefault();
                    if (r != null && (StatusiFiskal)Convert.ToByte(r["STATUSI"]) != StatusiFiskal.Refuzuar)
                        return Dergo(db, Convert.ToInt64(r["ID"]));
                    KredencialetEasyPos k = Kredencialet(db, idNdermarrje);
                    string veprimi = lloji == Balance ? "initiate" : lloji == Depozitim ? "deposit" : "withdraw";
                    return Dergo(db, FutNeRadhe(db, lloji, idDokumenti, idNdermarrje, k.Mjedisi, veprimi, KerkesaFiskale.Arka(shuma, null, shenime), idPerdoruesi));
                }
            }
            catch (GabimFature ex)
            {
                return new RezultatiFiskal { Statusi = StatusiFiskal.Refuzuar, Mesazhi = ex.Message };
            }
            catch (Exception ex)
            {
                log.Error(ex, $"Veprimi i arkes {lloji} {idDokumenti} nuk u dergua");
                return new RezultatiFiskal { Statusi = StatusiFiskal.Refuzuar, Mesazhi = "Gabim i papritur: " + ex.Message };
            }
        }

        // ===================== Dergimi =====================

        /// <summary>Ruan kerkesen me docId te ri PARA dergimit; nje dokument i refuzuar me pare e zevendeson kerkesen e vjeter.</summary>
        private static long FutNeRadhe(SqlConnection db, string lloji, int idDokumenti, int idNdermarrje, string mjedisi, string veprimi, JObject kerkesa, int idPerdoruesi)
        {
            string docId = "acc-" + Guid.NewGuid().ToString("N");
            kerkesa["docId"] = docId;
            object id = Skalar(db, @"SET XACT_ABORT ON; BEGIN TRAN;
UPDATE dbo.T_FISKAL_DOKUMENTI WITH (UPDLOCK, SERIALIZABLE) SET MJEDISI = @m, DOCID = @doc, VEPRIMI = @v, KERKESA = @k, STATUSI = 0, GABIMI = NULL,
    PROVA = 0, DTPROVES = GETDATE(), IDPERDORUESI = @p, DTMODIFIKIMI = GETDATE() WHERE LLOJI = @l AND IDDOKUMENTI = @d AND STATUSI = 2;
IF @@ROWCOUNT = 0 AND NOT EXISTS (SELECT 1 FROM dbo.T_FISKAL_DOKUMENTI WHERE LLOJI = @l AND IDDOKUMENTI = @d)
    INSERT dbo.T_FISKAL_DOKUMENTI (LLOJI, IDDOKUMENTI, IDNDERMARJE, MJEDISI, DOCID, VEPRIMI, KERKESA, IDPERDORUESI)
    VALUES (@l, @d, @nd, @m, @doc, @v, @k, @p);
COMMIT;
SELECT ID FROM dbo.T_FISKAL_DOKUMENTI WHERE LLOJI = @l AND IDDOKUMENTI = @d;",
                P("@l", lloji), P("@d", idDokumenti), P("@nd", idNdermarrje), P("@m", mjedisi), P("@doc", docId), P("@v", veprimi),
                P("@k", kerkesa.ToString(Newtonsoft.Json.Formatting.None)), P("@p", idPerdoruesi));
            return Convert.ToInt64(id);
        }

        /// <summary>Dergon (ose vazhdon) nje kerkese te ruajtur. I sigurt per t'u thirrur disa here: docId nuk ndryshon.</summary>
        private static RezultatiFiskal Dergo(SqlConnection db, long id)
        {
            var r = Rreshti(db, id);
            if ((StatusiFiskal)Convert.ToByte(r["STATUSI"]) == StatusiFiskal.Fiskalizuar)
                return Rezultati(r);
            // me fiskalizimin e fikur nuk dergohet asgje: rreshti mbetet si eshte dhe vazhdon kur te ndizet perseri
            if (!Aktiv(db, Convert.ToInt32(r["IDNDERMARJE"])))
                return new RezultatiFiskal { Statusi = StatusiFiskal.Refuzuar, Mesazhi = JoAktiv };
            KredencialetEasyPos k;
            try
            {
                k = Kredencialet(db, Convert.ToInt32(r["IDNDERMARJE"]));
                if (k.Mjedisi != (string)r["MJEDISI"])
                    throw new GabimFature($"Dokumenti u dërgua në mjedisin {r["MJEDISI"]}, por ndërmarrja tani është në {k.Mjedisi}.");
            }
            catch (GabimFature ex)
            {
                Shty(db, id, ex.Message);
                return Rezultati(Rreshti(db, id));
            }

            lock (radhaTokenit.GetOrAdd(k.Token, _ => new object()))
            {
                r = Rreshti(db, id);   // mund ta kete perfunduar nderkohe nje kerkese tjeter
                var statusi = (StatusiFiskal)Convert.ToByte(r["STATUSI"]);
                if (statusi == StatusiFiskal.Fiskalizuar || statusi == StatusiFiskal.Refuzuar)
                    return Rezultati(r);
                string docId = (string)r["DOCID"], lloji = ((string)r["LLOJI"]).Trim(), veprimi = (string)r["VEPRIMI"];
                bool eProvuar = Convert.ToInt32(r["PROVA"]) > 0;
                Exec(db, "UPDATE dbo.T_FISKAL_DOKUMENTI SET PROVA = PROVA + 1, DTPROVES = DATEADD(MINUTE, 2, GETDATE()) WHERE ID = @id", P("@id", id));
                try
                {
                    JObject kerkesa = JObject.Parse((string)r["KERKESA"]);
                    if (lloji != Fature)
                    {
                        JObject p = EasyPosKlienti.Arka(k, veprimi, kerkesa);
                        Exec(db, "UPDATE dbo.T_FISKAL_DOKUMENTI SET STATUSI = 1, FIC = @f, GABIMI = NULL, DTPROVES = NULL, DTFISKALIZIMI = GETDATE() WHERE ID = @id", P("@id", id), P("@f", (string)p["fcdc"]));
                        return Rezultati(Rreshti(db, id));
                    }
                    bool elektronike = (bool?)kerkesa["isEinvoice"] == true;
                    // kur nje prove e meparshme nuk dha pergjigje, fatura mund te jete krijuar: pyetet gjendja para se te dergohet perseri
                    JObject pergjigjja = eProvuar ? EasyPosKlienti.Statusi(k, docId) : null;
                    if (statusi != StatusiFiskal.PretEic && string.IsNullOrEmpty((string)pergjigjja?["fic"]) && NdreqAfatin(kerkesa))
                        Exec(db, "UPDATE dbo.T_FISKAL_DOKUMENTI SET KERKESA = @k WHERE ID = @id", P("@id", id), P("@k", kerkesa.ToString(Newtonsoft.Json.Formatting.None)));
                    if (statusi != StatusiFiskal.PretEic && string.IsNullOrEmpty((string)pergjigjja?["fic"]))
                        pergjigjja = veprimi == KerkesaFiskale.Anulim ? EasyPosKlienti.Anulo(k, kerkesa) : EasyPosKlienti.Regjistro(k, kerkesa);
                    if (statusi != StatusiFiskal.PretEic && string.IsNullOrEmpty((string)pergjigjja?["fic"]))
                        throw new GabimEasyPos("Tatimet nuk e kanë konfirmuar ende faturën.", true);
                    RuajPergjigjen(db, r, pergjigjja, elektronike);
                }
                catch (GabimEasyPos ex)
                {
                    // nje fature elektronike e biznesit pa EIC i bllokon te tjerat: kjo pret radhen, nuk eshte e gabuar
                    bool pretEic = !ex.Riprovohet && ex.Message.IndexOf("EIC", StringComparison.Ordinal) >= 0;
                    if (ex.Riprovohet || pretEic || statusi == StatusiFiskal.PretEic || (ex.Token && eProvuar))
                        Shty(db, id, ex.Message);
                    else
                        Exec(db, "UPDATE dbo.T_FISKAL_DOKUMENTI SET STATUSI = 2, GABIMI = @g, DTPROVES = NULL, DTMODIFIKIMI = GETDATE() WHERE ID = @id", P("@id", id), P("@g", Shkurt(ex.Message, 2000)));
                    log.Error($"easyPOS {lloji} {r["IDDOKUMENTI"]} docId {docId}: {ex.Message}");
                }
                return Rezultati(Rreshti(db, id));
            }
        }

        /// <summary>Fatura qe ka pritur pertej afatit te pageses do te refuzohej ("afati ne te shkuaren"): afati behet dita e dergimit.</summary>
        private static bool NdreqAfatin(JObject kerkesa)
        {
            string afati = (string)kerkesa["payDeadline"], sot = Sot().ToString("yyyy-MM-dd", CultureInfo.InvariantCulture);
            if (string.IsNullOrEmpty(afati) || string.CompareOrdinal(afati, sot) >= 0)
                return false;
            kerkesa["payDeadline"] = sot;
            return true;
        }

        private static void RuajPergjigjen(SqlConnection db, Dictionary<string, object> r, JObject p, bool elektronike)
        {
            if (p == null)
            {
                Shty(db, Convert.ToInt64(r["ID"]), "Në pritje të EIC-it nga tatimet.");
                return;
            }
            string eic = (string)p["eic"];
            bool mungonEic = elektronike && string.IsNullOrEmpty(eic);
            // te dyja tabelat ne nje transaksion: listat dhe printimet lexojne T_KOKASHITJE
            Exec(db, @"SET XACT_ABORT ON; BEGIN TRAN;
UPDATE dbo.T_FISKAL_DOKUMENTI SET STATUSI = @s, IIC = ISNULL(@iic, IIC), FIC = ISNULL(@fic, FIC), EIC = ISNULL(@eic, EIC), NRFISKAL = ISNULL(@nr, NRFISKAL), LINKU = ISNULL(@l, LINKU),
    GABIMI = @g, DTPROVES = CASE WHEN @s = 3 THEN DATEADD(MINUTE, CASE WHEN PROVA < 10 THEN 1 ELSE 30 END, GETDATE()) END, DTFISKALIZIMI = ISNULL(DTFISKALIZIMI, GETDATE()), DTMODIFIKIMI = GETDATE()
WHERE ID = @id;
UPDATE k SET IIC = d.IIC, NIVF = d.FIC, EIC = ISNULL(d.EIC, '') FROM dbo.T_KOKASHITJE k JOIN dbo.T_FISKAL_DOKUMENTI d ON d.IDDOKUMENTI = k.IDSHITJEKOKA AND d.LLOJI = 'F' WHERE d.ID = @id;
COMMIT;", P("@id", r["ID"]), P("@s", (byte)(mungonEic ? StatusiFiskal.PretEic : StatusiFiskal.Fiskalizuar)), P("@iic", (string)p["iic"]), P("@fic", (string)p["fic"]),
                P("@eic", string.IsNullOrEmpty(eic) ? null : eic), P("@nr", (string)p["invoiceNumber"]), P("@l", (string)p["link"]),
                P("@g", mungonEic ? "Në pritje të EIC-it nga tatimet." : null));
        }

        private static void Shty(SqlConnection db, long id, string gabimi) =>
            Exec(db, @"UPDATE dbo.T_FISKAL_DOKUMENTI SET GABIMI = @g, DTMODIFIKIMI = GETDATE(),
    DTPROVES = DATEADD(MINUTE, CASE WHEN PROVA <= 5 THEN 1 WHEN PROVA <= 15 THEN 5 ELSE 30 END, GETDATE()) WHERE ID = @id", P("@id", id), P("@g", Shkurt(gabimi, 2000)));

        private static Dictionary<string, object> Rreshti(SqlConnection db, long id) =>
            Lexo(db, "SELECT * FROM dbo.T_FISKAL_DOKUMENTI WHERE ID = @id", P("@id", id)).Single();

        private static RezultatiFiskal Rezultati(Dictionary<string, object> r)
        {
            var s = (StatusiFiskal)Convert.ToByte(r["STATUSI"]);
            string gabimi = (string)r["GABIMI"];
            string dev = (string)r["MJEDISI"] == KredencialetEasyPos.Dev ? " (PROVË, mjedisi dev)" : "";
            return new RezultatiFiskal
            {
                Statusi = s,
                Iic = (string)r["IIC"],
                Fic = (string)r["FIC"],
                Eic = (string)r["EIC"],
                Mesazhi = s == StatusiFiskal.Fiskalizuar ? "U fiskalizua me sukses!" + dev
                    : s == StatusiFiskal.PretEic ? "U fiskalizua; EIC-i i faturës elektronike vjen brenda pak minutash." + dev
                    : s == StatusiFiskal.NePritje ? "Dokumenti u ruajt dhe pret fiskalizimin, që provohet vetë përsëri: " + gabimi
                    : gabimi,
            };
        }

        // ===================== Faqja dhe printimi =====================

        /// <summary>Dokumentet e derguara te easyPOS (per faqen Fiskalizimi). statusi null = te gjitha.</summary>
        public static DataTable Lista(int idNdermarrje, byte? statusi, DateTime nga, DateTime deri)
        {
            using (SqlConnection db = Hap())
            using (var cmd = new SqlCommand(@"SELECT TOP (1000) d.ID, d.LLOJI, d.IDDOKUMENTI, d.MJEDISI, d.STATUSI, d.GABIMI, d.PROVA, d.DTKRIJIMI, d.DTFISKALIZIMI, d.IIC, d.FIC, d.EIC, d.NRFISKAL, d.LINKU,
    k.NRDOK, k.TOTALI, n.KODI AS NIVELI
FROM dbo.T_FISKAL_DOKUMENTI d LEFT JOIN dbo.T_KOKASHITJE k ON d.LLOJI = 'F' AND k.IDSHITJEKOKA = d.IDDOKUMENTI LEFT JOIN dbo.T_NIVELREGJISTRIMI n ON n.IDNIVEL = k.IDNIVEL
WHERE d.IDNDERMARJE = @nd AND d.DTKRIJIMI >= @nga AND d.DTKRIJIMI < DATEADD(DAY, 1, @deri) AND (@s IS NULL OR d.STATUSI = @s) ORDER BY d.ID DESC", db))
            using (var da = new SqlDataAdapter(cmd))
            {
                cmd.Parameters.AddRange(new[] { P("@nd", idNdermarrje), P("@nga", nga.Date), P("@deri", deri.Date), new SqlParameter("@s", SqlDbType.TinyInt) { Value = (object)statusi ?? DBNull.Value } });
                var dt = new DataTable();
                da.Fill(dt);
                return dt;
            }
        }

        /// <summary>Provon menjehere nje dokument qe pret (ose e refuzuara me te dhenat e korrigjuara).</summary>
        public static RezultatiFiskal Riprovo(int idNdermarrje, long id, int idPerdoruesi)
        {
            using (SqlConnection db = Hap())
            {
                var r = Lexo(db, "SELECT LLOJI, IDDOKUMENTI, STATUSI FROM dbo.T_FISKAL_DOKUMENTI WHERE ID = @id AND IDNDERMARJE = @nd", P("@id", id), P("@nd", idNdermarrje)).FirstOrDefault();
                if (r == null)
                    return new RezultatiFiskal { Statusi = StatusiFiskal.Refuzuar, Mesazhi = "Dokumenti nuk u gjet." };
                if ((StatusiFiskal)Convert.ToByte(r["STATUSI"]) != StatusiFiskal.Refuzuar)
                    return Dergo(db, id);
                if (((string)r["LLOJI"]).Trim() != Fature)
                    return new RezultatiFiskal { Statusi = StatusiFiskal.Refuzuar, Mesazhi = "Veprimi i arkës u refuzua: regjistrojeni përsëri." };
                bool elektronike = (bool?)JObject.Parse((string)Skalar(db, "SELECT KERKESA FROM dbo.T_FISKAL_DOKUMENTI WHERE ID = @id", P("@id", id)))["isEinvoice"] == true;
                return Fiskalizo(Convert.ToInt32(r["IDDOKUMENTI"]), idPerdoruesi, elektronike);
            }
        }

        /// <summary>Linku i verifikimit (QR) i kthyer nga easyPOS; null kur dokumenti nuk eshte fiskalizuar me easyPOS.</summary>
        public static string Linku(string iic)
        {
            if (string.IsNullOrWhiteSpace(iic))
                return null;
            using (SqlConnection db = Hap())
                return KaTabelat(db) ? Skalar(db, "SELECT TOP (1) LINKU FROM dbo.T_FISKAL_DOKUMENTI WHERE LLOJI = 'F' AND IIC = @i", P("@i", iic)) as string : null;
        }

        /// <summary>
        /// Kolona URL e formateve te printimit (QR): linku i easyPOS per dokumentet e fiskalizuara me te, perndryshe linku i
        /// tatimeve ne prodhim (formatet dhe procedurat e vjetra ndertonin edhe linkun e mjedisit test).
        /// </summary>
        public static void VendosLinkun(DataSet ds)
        {
            foreach (DataTable t in ds.Tables)
            {
                DataColumn url = t.Columns["URL"];
                if (url == null || url.DataType != typeof(string))
                    continue;
                var linqet = new Dictionary<string, string>();
                foreach (DataRow r in t.Rows)
                {
                    string vjeter = r[url] as string;
                    Match m = Regex.Match(vjeter ?? "", "[?&]iic=([0-9A-Fa-f]+)");
                    if (!m.Success)
                    {
                        // dokument i pafiskalizuar: linku pa IIC nuk vlen, formati nuk nxjerr QR
                        if (Regex.IsMatch(vjeter ?? "", "[?&]iic=(&|$)"))
                        {
                            url.ReadOnly = false;
                            r[url] = "";
                        }
                        continue;
                    }
                    if (!linqet.TryGetValue(vjeter, out string iRi))
                        linqet[vjeter] = iRi = Linku(m.Groups[1].Value) ?? vjeter.Replace("efiskalizimi-app-test.", "efiskalizimi-app.");
                    if (iRi == vjeter)
                        continue;
                    url.ReadOnly = false;
                    if (url.MaxLength >= 0 && url.MaxLength < iRi.Length)
                        url.MaxLength = iRi.Length;
                    r[url] = iRi;
                }
            }
        }

        /// <summary>
        /// Mbush faturat elektronike te raporteve (T_FATURAEINVOICE) me ato te ketij viti ne sistemin e tatimeve, te marra nga easyPOS.
        /// Pa asnje token nuk ndryshon asgje. easyPOS nuk e kthen gjendjen aprovuar/refuzuar, prandaj te gjitha dalin DELIVERED.
        /// </summary>
        public static void SinkronizoFaturatElektronike(int idNdermarrje, bool shitje)
        {
            KredencialetEasyPos k;
            using (SqlConnection db = Hap())
            {
                // tabelen e krijon procedura e ruajtjes: pa asnje sinkronizim te meparshem raporti nuk do te hapej
                if (Skalar(db, "SELECT OBJECT_ID('dbo.T_FATURAEINVOICE', 'U')") == null)
                    clsKokaShitje.RuajFaturatElektronike("<Einvoices/>");
                if (!KaTabelat(db))
                    return;
                if (!Aktiv(db, idNdermarrje) || Skalar(db, "SELECT 1 FROM dbo.T_FISKAL_KONFIGURIMI WHERE IDNDERMARJE = @nd", P("@nd", idNdermarrje)) == null)
                    return;
                k = Kredencialet(db, idNdermarrje);
            }

            DateTime sot = Sot();
            var xml = new XElement("Einvoices");
            foreach (JObject f in Enumerable.Range(1, sot.Month).SelectMany(muaji => FaturatEMuajit(k, idNdermarrje, shitje, new DateTime(sot.Year, muaji, 1), sot)))
                xml.Add(new XElement("Einvoice",
                    new XAttribute("Amount", (string)f["TotPrice"] ?? ""),
                    new XAttribute("DocNumber", (string)f["InvNum"] ?? ""),
                    new XAttribute("DocType", (string)f["TypeOfInv"] ?? ""),
                    new XAttribute("EIC", (string)f["EIC"]),
                    new XAttribute("PartyType", shitje ? "SELLER" : "BUYER"),
                    new XAttribute("Status", "DELIVERED"),
                    DataXml("DueDateTime", f["PayDeadline"]),
                    DataXml("RecDateTime", f["IssueDateTime"])));
            clsKokaShitje.RuajFaturatElektronike(xml.ToString(SaveOptions.DisableFormatting));
        }

        // faturat elektronike te muajve te mbyllur nuk ndryshojne me: merren nje here per proces, qe raporti te mos i prese çdo here
        private static readonly ConcurrentDictionary<string, List<JObject>> muajtEMbyllur = new ConcurrentDictionary<string, List<JObject>>();

        private static List<JObject> FaturatEMuajit(KredencialetEasyPos k, int idNdermarrje, bool shitje, DateTime fillimi, DateTime sot)
        {
            DateTime fundi = fillimi.AddMonths(1).AddDays(-1);
            string celesi = MyConnectionsManager.GetSelectedConNameServer() + "|" + idNdermarrje + "|" + k.Mjedisi + "|" + shitje + "|" + fillimi.ToString("yyyyMM");
            if (muajtEMbyllur.TryGetValue(celesi, out List<JObject> faturat))
                return faturat;
            faturat = FaturatCis(k, shitje, fillimi, fundi < sot ? fundi : sot).Where(f => !string.IsNullOrEmpty((string)f["EIC"])).ToList();
            if (fundi < sot.AddDays(-15))
                muajtEMbyllur[celesi] = faturat;
            return faturat;
        }

        /// <summary>Te gjitha faqet e nje periudhe; kur tatimet e refuzojne sepse ka shume fatura (kodi 87), periudha ndahet ne dysh.</summary>
        private static List<JObject> FaturatCis(KredencialetEasyPos k, bool shitje, DateTime nga, DateTime deri)
        {
            const int FaturaPerFaqe = 1000;
            var rez = new List<JObject>();
            try
            {
                for (int faqja = 1; ; faqja++)
                {
                    JArray faturat = EasyPosKlienti.FaturatCis(k, shitje, nga, deri, faqja);
                    rez.AddRange(faturat.OfType<JObject>());
                    if (faturat.Count < FaturaPerFaqe)
                        return rez;
                }
            }
            catch (GabimEasyPos ex) when (nga < deri && ex.Message.IndexOf("Excessive number of invoices", StringComparison.OrdinalIgnoreCase) >= 0)
            {
                DateTime mesi = nga.AddDays((deri - nga).Days / 2);
                rez = FaturatCis(k, shitje, nga, mesi);
                rez.AddRange(FaturatCis(k, shitje, mesi.AddDays(1), deri));
                return rez;
            }
        }

        // ora lokale siç vjen (pa zonen), ne formatin qe SQL e lexon njelloj ne çdo gjuhe
        private static XAttribute DataXml(string emri, JToken vlera)
        {
            if (vlera == null || vlera.Type == JTokenType.Null)
                return null;
            DateTime dt = vlera.Type == JTokenType.Date ? vlera.Value<DateTime>()
                : DateTimeOffset.TryParse((string)vlera, CultureInfo.InvariantCulture, DateTimeStyles.None, out DateTimeOffset o) ? o.DateTime : default(DateTime);
            return dt == default(DateTime) ? null : new XAttribute(emri, dt.ToString("yyyy-MM-ddTHH:mm:ss", CultureInfo.InvariantCulture));
        }

        /// <summary>PDF-ja zyrtare e nje fature elektronike te fiskalizuar.</summary>
        public static byte[] Pdf(int idKoka)
        {
            using (SqlConnection db = Hap())
            {
                var r = Lexo(db, "SELECT IDNDERMARJE, MJEDISI, IIC, EIC FROM dbo.T_FISKAL_DOKUMENTI WHERE LLOJI = 'F' AND IDDOKUMENTI = @d AND IIC IS NOT NULL", P("@d", idKoka)).FirstOrDefault();
                if (r == null)
                    throw new GabimFature("Fatura nuk është fiskalizuar me easyPOS.");
                KredencialetEasyPos k = Kredencialet(db, Convert.ToInt32(r["IDNDERMARJE"]));
                if (k.Mjedisi != (string)r["MJEDISI"])
                    throw new GabimFature($"Fatura është fiskalizuar në mjedisin {r["MJEDISI"]}.");
                return EasyPosKlienti.Pdf(k, (string)r["IIC"], r["EIC"] == null ? "A4" : "eInvoice");
            }
        }

        // ===================== Agjenti =====================

        /// <summary>Riprovon ne sfond dokumentet ne pritje te te gjitha databazave te ketij serveri.</summary>
        public static void Fillo()
        {
            if (kohematesi == null)
                kohematesi = new Timer(_ => NjeCikel(), null, TimeSpan.FromSeconds(60), TimeSpan.FromMinutes(1));
        }

        public static void Ndalo()
        {
            kohematesi?.Dispose();
            kohematesi = null;
        }

        private static void NjeCikel()
        {
            if (Interlocked.Exchange(ref neEkzekutim, 1) == 1)
                return;
            try
            {
                foreach (LicencaAvec l in LicencatAvec.Merr().Where(x => x.Kontrollo(DateTime.Now) == null))
                {
                    try
                    {
                        using (SqlConnection db = Hap(l.ConnectionString))
                        {
                            if (!KaTabelat(db))
                                continue;
                            foreach (var r in Lexo(db, @"SELECT TOP (50) d.ID FROM dbo.T_FISKAL_DOKUMENTI d JOIN dbo.T_NDERMARJE n ON n.IDNDERMARJE = d.IDNDERMARJE AND n.FISKALIZIM = 1
WHERE d.STATUSI IN (0, 3) AND d.DTPROVES <= GETDATE() ORDER BY d.STATUSI DESC, d.DTPROVES"))
                                Dergo(db, Convert.ToInt64(r["ID"]));
                        }
                    }
                    catch (Exception ex)
                    {
                        log.Error(ex, $"Riprovimi i fiskalizimit ne {l.Emri} deshtoi");
                    }
                }
            }
            catch (Exception ex)
            {
                log.Error(ex, "Agjenti i fiskalizimit deshtoi");
            }
            finally
            {
                Interlocked.Exchange(ref neEkzekutim, 0);
            }
        }

        // ===================== Ndihmese =====================

        private static SqlConnection Hap() => Hap(ConnectionStringsManager.Instance.GetConnectionString(MyConnectionsManager.GetSelectedConNameServer()));

        // Enlist=false: gjendja fiskale ruhet edhe kur transaksioni i dokumentit kthehet mbrapsht
        private static SqlConnection Hap(string connectionString)
        {
            var db = new SqlConnection(new SqlConnectionStringBuilder(connectionString) { Enlist = false, ConnectTimeout = 10 }.ConnectionString);
            db.Open();
            return db;
        }

        private static bool KaTabelat(SqlConnection db) => Skalar(db, "SELECT OBJECT_ID('dbo.T_FISKAL_DOKUMENTI', 'U')") != null;

        private const string JoAktiv = "Ndërmarrja nuk e ka të aktivizuar fiskalizimin.";

        private static bool Aktiv(SqlConnection db, int idNdermarrje) =>
            Skalar(db, "SELECT 1 FROM dbo.T_NDERMARJE WHERE IDNDERMARJE = @nd AND FISKALIZIM = 1", P("@nd", idNdermarrje)) != null;

        /// <summary>Data e sotme e Shqiperise: easyPOS e fiskalizon faturen me kete date.</summary>
        public static DateTime Sot() => TimeZoneInfo.ConvertTimeFromUtc(DateTime.UtcNow, ZonaShqiperise).Date;

        private static TimeZoneInfo GjejZonen()
        {
            try { return TimeZoneInfo.FindSystemTimeZoneById("Central Europe Standard Time"); }
            catch (TimeZoneNotFoundException) { return TimeZoneInfo.Local; }
        }

        private static decimal Dec(double v) => Convert.ToDecimal(v);
        private static string Shkurt(string s, int n) => s == null || s.Length <= n ? s : s.Substring(0, n);
        private static SqlParameter P(string emri, object vlera) => new SqlParameter(emri, vlera ?? DBNull.Value);

        private static List<Dictionary<string, object>> Lexo(SqlConnection db, string sql, params SqlParameter[] p)
        {
            var rez = new List<Dictionary<string, object>>();
            using (var cmd = new SqlCommand(sql, db))
            {
                cmd.Parameters.AddRange(p);
                using (SqlDataReader r = cmd.ExecuteReader())
                    while (r.Read())
                    {
                        var d = new Dictionary<string, object>(r.FieldCount, StringComparer.OrdinalIgnoreCase);
                        for (int i = 0; i < r.FieldCount; i++)
                            d[r.GetName(i)] = r.IsDBNull(i) ? null : r.GetValue(i);
                        rez.Add(d);
                    }
            }
            return rez;
        }

        private static object Skalar(SqlConnection db, string sql, params SqlParameter[] p)
        {
            using (var cmd = new SqlCommand(sql, db))
            {
                cmd.Parameters.AddRange(p);
                object o = cmd.ExecuteScalar();
                return o == DBNull.Value ? null : o;
            }
        }

        private static void Exec(SqlConnection db, string sql, params SqlParameter[] p)
        {
            using (var cmd = new SqlCommand(sql, db))
            {
                cmd.Parameters.AddRange(p);
                cmd.ExecuteNonQuery();
            }
        }
    }
}
