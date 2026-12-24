using System;
using System.Collections.Generic;
using System.Globalization;
using System.Linq;
using System.Text.RegularExpressions;
using Newtonsoft.Json.Linq;

namespace DbCore.EasyPos
{
    /// <summary>Fatura nuk mund te dergohet sic eshte: mesazhi i shfaqet perdoruesit, asgje nuk eshte derguar.</summary>
    public sealed class GabimFature : Exception
    {
        public GabimFature(string mesazhi) : base(mesazhi) { }
    }

    public enum PagesaFiskale { Cash, Karte, Banke }

    public sealed class RreshtiFiskal
    {
        public string Kodi, Emri, Njesia;
        public decimal Sasia;
        /// <summary>Vlefta me TVSH pas te gjitha zbritjeve, ne monedhen e fatures (negative te kthimet).</summary>
        public decimal Vlefta;
        public decimal Tvsh;
        /// <summary>TYPE_1, TYPE_2, TAX_FREE, MARGIN_SCHEME ose bosh.</summary>
        public string Perjashtimi;
    }

    public sealed class PalaFiskale
    {
        public string TipiId, NrId, Emri, Adresa, Qyteti, Shteti;
    }

    public sealed class LlogariBankare
    {
        public string Iban, Titullari, Banka, Swift, Shteti, KodiShtetit, Monedha;
    }

    /// <summary>Te dhenat e nje fature per fiskalizim, te shkeputura nga databaza.</summary>
    public sealed class FaturaFiskale
    {
        public bool Blerje, Eksport, NdermarrjaMeTvsh = true, NgarkeseEKundert, Elektronike;
        public DateTime Data;
        public DateTime? Afati, FurnizimiNga, FurnizimiDeri;
        public string Operatori, Shenime, Monedha = "ALL", TipiAutofatures, Procesi, TipiElektronik;
        public decimal Kursi = 1;
        public PagesaFiskale Pagesa;
        public PalaFiskale Pala;
        public List<LlogariBankare> Llogarite = new List<LlogariBankare>();
        public List<RreshtiFiskal> Rreshtat = new List<RreshtiFiskal>();

        /// <summary>IIC i fatures origjinale kur dokumenti eshte kthim.</summary>
        public string IicOrigjinale;
        public bool OrigjinaljaElektronike;
        /// <summary>Kthimi mbulon gjithe faturen origjinale: dergohet si anulim.</summary>
        public bool KthimIPlote;
    }

    /// <summary>Nderton trupin JSON te kerkeses (pa docId) dhe ben kontrollet e dokumentuara te easyPOS para dergimit.</summary>
    public static class KerkesaFiskale
    {
        public const string Regjistrim = "register", Anulim = "cancel";
        private const decimal KufiriCashMeNipt = 100000m, KufiriCash = 500000m;
        private static readonly Regex Nipti = new Regex("^[A-Z][0-9]{8}[A-Z]$");
        private static readonly Regex KodOperatori = new Regex(@"^[a-z]{2}\d{3}[a-z]{2}\d{3}$");
        private static readonly string[] TipatId = { "NUIS", "ID", "PASS", "VAT", "TAX", "SOC" };
        private static readonly string[] TipatAutofatures = { "AGREEMENT", "DOMESTIC", "ABROAD", "SELF", "OTHER" };

        public static JObject Nderto(FaturaFiskale f, DateTime sot, out string veprimi)
        {
            if (f.Data.Date != sot.Date)
                throw new GabimFature($"Fatura ka datën {f.Data:dd/MM/yyyy}. easyPOS fiskalizon vetëm me datën e sotme: vendosni datën {sot:dd/MM/yyyy}.");
            string operatori = Operatori(f.Operatori);

            bool kthim = !string.IsNullOrEmpty(f.IicOrigjinale);
            if (kthim && f.KthimIPlote)
            {
                veprimi = Anulim;
                var anulimi = new JObject { ["correctiveInvoice"] = new JObject { ["iicRef"] = f.IicOrigjinale } };
                Vendos(anulimi, "operatorCode", operatori);
                Vendos(anulimi, "invoiceNotes", Shkurt(f.Shenime, 500));
                if (f.OrigjinaljaElektronike)
                {
                    anulimi["isEinvoice"] = true;
                    anulimi["selectedProcess"] = "P10";
                }
                return anulimi;
            }

            veprimi = Regjistrim;
            var artikujt = new JArray();
            decimal totali = 0;
            foreach (RreshtiFiskal r in f.Rreshtat.Where(x => x.Sasia != 0))
            {
                if (r.Vlefta != 0 && Math.Sign(r.Vlefta) != Math.Sign(r.Sasia))
                    throw new GabimFature($"Artikulli {r.Kodi}: vlefta dhe sasia kanë shenja të kundërta.");
                decimal vlefta = Rrumbullako(r.Vlefta);
                totali += vlefta;
                artikujt.Add(new JObject
                {
                    ["articleId"] = Shkurt(string.IsNullOrWhiteSpace(r.Kodi) ? "ART" : r.Kodi, 100),
                    ["name"] = Shkurt(string.IsNullOrWhiteSpace(r.Emri) ? r.Kodi : r.Emri, 100),
                    ["vatCode"] = KodiTvsh(r, f),
                    ["price"] = Math.Round(Math.Abs(r.Vlefta / r.Sasia), 6, MidpointRounding.AwayFromZero),
                    ["units"] = r.Sasia,
                    ["soldIn"] = Njesia(r.Njesia),
                    ["totalPrice"] = vlefta,
                });
            }
            if (artikujt.Count == 0)
                throw new GabimFature("Fatura nuk ka asnjë artikull me sasi.");
            totali = Rrumbullako(totali);
            if (kthim && totali > 0)
                throw new GabimFature("Kthimi duhet të ketë sasi negative.");
            if (!kthim && totali < 0)
                throw new GabimFature("Një faturë me vlerë negative duhet të lidhet me faturën origjinale (NIVF e kthimit).");

            JObject pala = Pala(f.Pala);
            bool meNipt = (string)pala?["buyerIDType"] == "NUIS";
            // biznes me NIPT dhe pagese jo cash: easyPOS pranon vetem fature elektronike
            bool elektronike = kthim ? f.OrigjinaljaElektronike
                : !f.Blerje && !f.Eksport && (f.Elektronike || (meNipt && f.Pagesa != PagesaFiskale.Cash));

            var k = new JObject();
            if (f.Blerje)
            {
                if (!TipatAutofatures.Contains(f.TipiAutofatures ?? ""))
                    throw new GabimFature("Plotësoni fushën Tipi i vetëfaturimit.");
                if (f.TipiAutofatures == "ABROAD" && f.Rreshtat.Any(r => r.Sasia != 0 && r.Tvsh == 0) && f.Rreshtat.Any(r => r.Sasia != 0 && r.Tvsh != 0))
                    throw new GabimFature("Autofatura nga jashtë nuk mund të ketë njëkohësisht rreshta me TVSH dhe pa TVSH.");
                k["documentType"] = "SELFISSUE";
                k["selfIssueType"] = f.TipiAutofatures;
                if (f.NgarkeseEKundert)
                    k["reverseCharge"] = true;
            }
            else
            {
                if (!string.IsNullOrEmpty(f.TipiAutofatures))
                    throw new GabimFature("Tipi i vetëfaturimit vlen vetëm për faturat e blerjes.");
                k["documentType"] = f.Eksport ? "EXPORT" : "NORMAL";
            }
            Vendos(k, "operatorCode", operatori);
            Vendos(k, "invoiceNotes", Shkurt(f.Shenime, 500));

            if (pala == null && (f.Blerje || f.Eksport || elektronike))
                throw new GabimFature("Plotësoni të dhënat fiskale të klientit/furnitorit (tipi i ID-së, NIPT, adresa, qyteti, shteti).");
            if (pala != null)
                k["buyer"] = pala;
            if (f.Eksport && (string)pala["buyerCountry"] == "ALB")
                throw new GabimFature("Fatura e eksportit kërkon klient të huaj.");
            if (elektronike && !meNipt)
                throw new GabimFature("Fatura elektronike kërkon klient me tip ID NUIS (NIPT).");
            if (elektronike && f.Pagesa == PagesaFiskale.Cash)
                throw new GabimFature("Fatura elektronike nuk mund të paguhet me arkë. Zgjidhni pagesë me bankë.");

            decimal kursi = 1;
            string monedha = string.IsNullOrEmpty(f.Monedha) || f.Monedha == "LEK" ? "ALL" : f.Monedha.Trim().ToUpperInvariant();
            if (monedha != "ALL")
            {
                if (f.Kursi <= 0)
                    throw new GabimFature("Plotësoni kursin e monedhës " + monedha + ".");
                kursi = f.Kursi;
                k["currency"] = new JObject { ["code"] = monedha, ["exRate"] = kursi };
            }
            if (f.Pagesa == PagesaFiskale.Cash)
            {
                decimal kufiri = meNipt ? KufiriCashMeNipt : KufiriCash;
                if (Math.Abs(totali * kursi) > kufiri)
                    throw new GabimFature($"Pagesa me arkë nuk lejohet mbi {kufiri.ToString("#,0", CultureInfo.GetCultureInfo("de-DE"))} lekë"
                        + (meNipt ? " për klient me NIPT." : "."));
            }

            k["articles"] = artikujt;
            k["payment"] = new JArray(Pagesa(f, totali, monedha));
            if (kthim)
                k["correctiveInvoice"] = new JObject { ["iicRef"] = f.IicOrigjinale };
            if (elektronike)
            {
                k["isEinvoice"] = true;
                k["selectedProcess"] = kthim ? "P9" : Regex.IsMatch(f.Procesi ?? "", "^P([1-3]|[5-8]|11)$") ? f.Procesi : "P1";
                if (!kthim && Regex.IsMatch(f.TipiElektronik ?? "", "^(82|84|325|326|380|383|393|394|395|575|623|780)$"))
                    k["selectedInvoiceType"] = f.TipiElektronik;
            }
            // easyPOS pranon vetem afat brenda vitit aktual dhe jo ne te kaluaren
            if (!kthim && f.Pagesa != PagesaFiskale.Cash && f.Afati.HasValue && f.Afati.Value.Date >= sot.Date && f.Afati.Value.Year == sot.Year)
                k["payDeadline"] = f.Afati.Value.ToString("yyyy-MM-dd");
            if (f.FurnizimiNga.HasValue && f.FurnizimiDeri.HasValue && f.FurnizimiNga.Value.Year > 1900
                && (f.FurnizimiNga.Value.Date != f.Data.Date || f.FurnizimiDeri.Value.Date != f.Data.Date))
            {
                DateTime a = f.FurnizimiNga.Value.Date, b = f.FurnizimiDeri.Value.Date;
                if (a > b || a.Year != b.Year || a.Month != b.Month)
                    throw new GabimFature("Periudha e furnizimit duhet të jetë brenda një muaji kalendarik.");
                k["supplyPeriod"] = new JObject { ["start"] = a.ToString("yyyy-MM-dd"), ["end"] = b.ToString("yyyy-MM-dd") };
            }
            return k;
        }

        public static JObject Arka(decimal shuma, string operatori, string shenime)
        {
            if (shuma < 0)
                throw new GabimFature("Shuma e arkës nuk mund të jetë negative.");
            var k = new JObject { ["amount"] = Rrumbullako(shuma) };
            Vendos(k, "operatorCode", Operatori(operatori));
            Vendos(k, "notes", Shkurt(shenime, 200));
            return k;
        }

        /// <summary>A pa TVSH (biznesi), B norma standarde, C i perjashtuar, D 10%, E 6%, J eksport. Te tjerat kerkojne konfirmim nga easyPOS.</summary>
        internal static string KodiTvsh(RreshtiFiskal r, FaturaFiskale f)
        {
            if (f.Eksport)
                return "J";
            if (r.Perjashtimi == "MARGIN_SCHEME")
                throw new GabimFature($"Artikulli {r.Kodi}: skema e marzhit nuk mbështetet nga easyPOS.");
            if (!f.NdermarrjaMeTvsh && r.Tvsh == 0)
                return "A";
            if (r.Tvsh == 0 || !string.IsNullOrEmpty(r.Perjashtimi))
                return "C";
            // "B" eshte norma standarde e dites se leshimit (easyPOS nuk pranon date tjeter): 20%, dhe 21% nga 1 janari 2027 (ligji 126/2026)
            decimal standarde = f.Data < new DateTime(2027, 1, 1) ? 20 : 21;
            if (r.Tvsh == standarde) return "B";
            if (r.Tvsh == 20)
                throw new GabimFature($"Artikulli {r.Kodi}: nga 1 janari 2027 norma standarde e TVSH-së është 21%, jo 20%." + (string.IsNullOrEmpty(f.IicOrigjinale) ? ""
                    : " Kthimi i pjesshëm i një fature me 20% nuk mbështetet nga easyPOS: kthejeni të gjithë faturën."));
            if (r.Tvsh == 21)
                throw new GabimFature($"Artikulli {r.Kodi}: norma 21% e TVSH-së vlen nga 1 janari 2027.");
            if (r.Tvsh == 10) return "D";
            if (r.Tvsh == 6) return "E";
            throw new GabimFature($"Artikulli {r.Kodi}: norma {r.Tvsh:0.##}% e TVSH-së nuk mbështetet nga easyPOS.");
        }

        internal static string Njesia(string kodi)
        {
            string k = (kodi ?? "").Trim().ToUpperInvariant();
            switch (k)
            {
                case "": case "COPE": case "COPË": case "CP": case "COP": return "XPP";
                case "KG": return "KGM";
                case "L": case "LT": case "LITER": case "LITËR": return "LTR";
                case "ORE": case "ORË": return "HUR";
                case "M": case "ML": return "MTR";
                case "M2": return "MTK";
                case "M3": return "MTQ";
                case "TON": case "TONE": return "TNE";
                default: return Regex.IsMatch(k, "^[A-Z0-9]{2,3}$") ? k : "XPP";
            }
        }

        private static JObject Pagesa(FaturaFiskale f, decimal totali, string monedha)
        {
            if (f.Pagesa == PagesaFiskale.Cash)
                return new JObject { ["type"] = "CASH", ["amount"] = totali };
            if (f.Pagesa == PagesaFiskale.Karte)
                return new JObject { ["type"] = "CARD", ["amount"] = totali };
            var llogarite = f.Llogarite.Where(l => new[] { l.Iban, l.Titullari, l.Banka, l.Swift, l.Shteti, l.KodiShtetit }.All(x => !string.IsNullOrWhiteSpace(x))).ToList();
            var teMonedhes = llogarite.Where(l => l.Monedha == monedha).ToList();
            if (teMonedhes.Count > 0)
                llogarite = teMonedhes;
            if (llogarite.Count == 0)
                return new JObject { ["type"] = "TRANSFER", ["amount"] = totali };
            return new JObject
            {
                ["type"] = "ACCOUNT",
                ["amount"] = totali,
                ["details"] = new JArray(llogarite.Select(l => new JObject
                {
                    ["idNumber"] = l.Iban.Replace(" ", ""),
                    ["name"] = l.Titullari,
                    ["bankName"] = l.Banka,
                    ["swift_code"] = l.Swift.Trim(),
                    ["country"] = l.Shteti,
                    ["countryCode"] = l.KodiShtetit,
                    ["currency"] = l.Monedha,
                })),
            };
        }

        private static JObject Pala(PalaFiskale p)
        {
            string tipi = (p?.TipiId ?? "").Trim().ToUpperInvariant();
            if (tipi == "")
                return null;
            if (!TipatId.Contains(tipi))
                throw new GabimFature("Tipi i ID-së së klientit nuk njihet: " + tipi);
            string nr = (p.NrId ?? "").Trim();
            if (tipi == "NUIS")
            {
                nr = nr.ToUpperInvariant();
                if (!Nipti.IsMatch(nr))
                    throw new GabimFature("Formati i NIPT-it të klientit nuk është i rregullt.");
            }
            string shteti = string.IsNullOrWhiteSpace(p.Shteti) ? "ALB" : p.Shteti.Trim().ToUpperInvariant();
            if (shteti == "AL")
                shteti = "ALB";
            string kodi2 = KodiShtetit2(shteti) ?? throw new GabimFature("Kodi i shtetit të klientit nuk njihet: " + shteti + " (p.sh. ALB, ITA, DEU).");
            var mungojne = new List<string>();
            if (nr == "") mungojne.Add("numri i ID-së/NIPT");
            if (string.IsNullOrWhiteSpace(p.Emri)) mungojne.Add("emri");
            if (string.IsNullOrWhiteSpace(p.Adresa)) mungojne.Add("adresa");
            if (string.IsNullOrWhiteSpace(p.Qyteti)) mungojne.Add("qyteti");
            if (mungojne.Count > 0)
                throw new GabimFature("Plotësoni te klienti: " + string.Join(", ", mungojne) + ".");
            return new JObject
            {
                ["buyerIDType"] = tipi,
                ["buyerIDNum"] = nr,
                ["buyerName"] = p.Emri.Trim(),
                ["buyerAddress"] = p.Adresa.Trim(),
                ["buyerTown"] = p.Qyteti.Trim(),
                ["buyerCountry"] = shteti,
                ["buyerCountryCode"] = kodi2,
            };
        }

        internal static string KodiShtetit2(string kodi3)
        {
            if (kodi3 == "ALB") return "AL";
            if (kodi3 == "XKX" || kodi3 == "XKK" || kodi3 == "KOS") return "XK";
            foreach (CultureInfo c in CultureInfo.GetCultures(CultureTypes.SpecificCultures))
            {
                RegionInfo r;
                try { r = new RegionInfo(c.Name); }
                catch (ArgumentException) { continue; }
                if (r.ThreeLetterISORegionName == kodi3)
                    return r.TwoLetterISORegionName;
            }
            return null;
        }

        private static string Operatori(string kodi)
        {
            string k = (kodi ?? "").Trim().ToLowerInvariant();
            if (k == "")
                return null;   // easyPOS perdor operatorin e pare te biznesit
            if (!KodOperatori.IsMatch(k))
                throw new GabimFature("Kodi i operatorit nuk është i rregullt: " + kodi + " (p.sh. ab123cd456).");
            return k;
        }

        private static decimal Rrumbullako(decimal v) => Math.Round(v, 2, MidpointRounding.AwayFromZero);
        private static void Vendos(JObject o, string emri, string vlera) { if (!string.IsNullOrWhiteSpace(vlera)) o[emri] = vlera; }
        private static string Shkurt(string s, int n) => s == null ? null : (s = s.Trim()).Length <= n ? s : s.Substring(0, n);
    }
}
