using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Net.Http;
using System.Security.Cryptography;
using System.Text;
using System.Web.Configuration;
using System.Web.Hosting;
using Avec.Infrastructure.Data.AdoNet;
using DbCore.IMBUtils.DataBase;
using Newtonsoft.Json;
using NLog;

namespace DbCore.IMBUtils.Licencimi
{
    /// <summary>
    /// Nje kompani (klient) e AVEC Accounting sipas licences ne Firebase.
    /// </summary>
    public sealed class LicencaAvec
    {
        [JsonProperty("id")] public string Id { get; set; }
        [JsonProperty("name")] public string Emri { get; set; }
        [JsonProperty("startDate")] public DateTime? Fillimi { get; set; }
        [JsonProperty("endDate")] public DateTime? Mbarimi { get; set; }
        /// <summary>onPremise ose cloud</summary>
        [JsonProperty("clientType")] public string Lloji { get; set; }
        [JsonProperty("active")] public bool Aktive { get; set; } = true;
        /// <summary>I dekriptuar nga <see cref="ConnectionStringEnc"/>; ruhet vetem ne kopjen lokale (DPAPI).</summary>
        [JsonProperty("connectionString")] public string ConnectionString { get; set; }
        /// <summary>Si vjen nga serveri i licencave: i enkriptuar me celesin e ketij instalimi.</summary>
        [JsonProperty("connectionStringEnc")] public string ConnectionStringEnc { get; set; }
        /// <summary>Kodi i ndermarrjes (NDERMARJEKODI) qe Manager vendos te Data Source: ajo integrohet me Avec Manager
        /// (te dhenat baze ne Firebase, shiko <see cref="IntegrimiManager"/>). Bosh = pa integrim.</summary>
        [JsonProperty("companyCode")] public string KodiNdermarrjes { get; set; }

        /// <summary>Limitet e licences nga app-i "AVEC Licencat" (null = perdoret T_LICENCA e databazes).</summary>
        [JsonProperty("licenceType")] public int? LlojiLicences { get; set; }
        [JsonProperty("maxUsers")] public int? MaxPerdorues { get; set; }
        [JsonProperty("maxCompanies")] public int? MaxNdermarrje { get; set; }

        /// <summary>Emri me te cilin lidhja regjistrohet ne ConnectionStringsManager.</summary>
        [JsonIgnore] public string EmriLidhjes => PrefiksiLidhjes + Id;

        public const string PrefiksiLidhjes = "avec_";

        /// <summary>
        /// Kthen null kur licenca lejon hyrjen ne daten e dhene, perndryshe mesazhin per perdoruesin.
        /// Datat jane dite te plota: fillimi dhe mbarimi perfshihen.
        /// </summary>
        public string Kontrollo(DateTime sot)
        {
            if (!Aktive)
                return $"Licenca e kompanise {Emri} eshte e çaktivizuar.";
            // datat vijne ne UTC; nje date e vendosur ne mesnate ore lokale (konsola e Firebase) eshte 22:00 UTC e dites
            // se meparshme, prandaj krahasimi behet ne oren lokale te serverit
            DateTime? fillimi = Fillimi?.ToLocalTime().Date, mbarimi = Mbarimi?.ToLocalTime().Date;
            if (fillimi.HasValue && sot.Date < fillimi.Value)
                return $"Licenca e kompanise {Emri} fillon me {fillimi.Value:dd/MM/yyyy}.";
            if (mbarimi.HasValue && sot.Date > mbarimi.Value)
                return $"Licenca e kompanise {Emri} ka skaduar me {mbarimi.Value:dd/MM/yyyy}.";
            if (string.IsNullOrWhiteSpace(ConnectionString))
                return $"Kompania {Emri} nuk ka ende nje databaze te lidhur.";
            return null;
        }
    }

    /// <summary>
    /// Lidhja e nje kompanie POS (Firebase) me AVEC Accounting, nga app-i i licencave (avecLicenses.integrations):
    /// te dhenat baze merren nga ndermarrja masterData.companyCode e databazes AccountingId dhe shitjet e POS-it
    /// regjistrohen te ndermarrjet e sales.targets te se njejtes databaze.
    /// </summary>
    public sealed class IntegrimPos
    {
        [JsonProperty("companyId")] public string IdKompanie { get; set; }
        [JsonProperty("name")] public string Emri { get; set; }
        [JsonProperty("accountingId")] public string IdLicence { get; set; }
        [JsonProperty("active")] public bool Aktiv { get; set; } = true;
        [JsonProperty("masterData")] public TeDhenatBaze TeDhenat { get; set; } = new TeDhenatBaze();
        [JsonProperty("sales")] public ShitjetPos Shitjet { get; set; } = new ShitjetPos();
        /// <summary>Blerjet e POS-it (Manager > Blerjet) -> FBmag te ndermarrja e kesaj licence.</summary>
        [JsonProperty("purchases")] public BlerjetPos Blerjet { get; set; } = new BlerjetPos();

        /// <summary>A terhiqet outbox-i i kesaj kompanie (shitje me destinacion ose blerje aktive)?</summary>
        [JsonIgnore] public bool KaShitjeOseBlerje =>
            Aktiv && ((Shitjet != null && Shitjet.Aktiv && Shitjet.Targetet != null && Shitjet.Targetet.Count > 0)
                || (Blerjet != null && Blerjet.Aktiv && Blerjet.Destinacionet.Count > 0));

        public sealed class BlerjetPos
        {
            [JsonProperty("enabled")] public bool Aktiv { get; set; }
            /// <summary>Destinacioni i pare (serverat e vjeter dergojne vetem kete).</summary>
            [JsonProperty("companyCode")] public string KodiNdermarrjes { get; set; }
            [JsonProperty("startDate")] public DateTime? Fillimi { get; set; }
            /// <summary>Si te shitjet: ndermarrjet e kesaj licence, secila me filtrin all/fiscal.</summary>
            [JsonProperty("targets")] public List<Target> Targetet { get; set; }

            /// <summary>Destinacionet me kod; pa "targets" (server i vjeter) = companyCode me filtrin all.</summary>
            [JsonIgnore] public List<Target> Destinacionet =>
                (Targetet != null && Targetet.Count > 0 ? Targetet
                    : new List<Target> { new Target { KodiNdermarrjes = KodiNdermarrjes, Filtri = "all" } })
                .Where(t => !string.IsNullOrWhiteSpace(t.KodiNdermarrjes)).ToList();
        }

        public sealed class TeDhenatBaze
        {
            [JsonProperty("enabled")] public bool Aktiv { get; set; }
            [JsonProperty("companyCode")] public string KodiNdermarrjes { get; set; }
            /// <summary>Entitetet qe dergohen (ITEM, CUSTOMER, LOCATION, ITEM_CATEGORY, ITEM_GROUP); null = te gjitha.</summary>
            [JsonProperty("entities")] public List<string> Entitetet { get; set; }
            /// <summary>Dergimi cdo kaq minuta; null/0 = menjehere pas ndryshimit.</summary>
            [JsonProperty("intervalMin")] public int? IntervaliMin { get; set; }
        }

        public sealed class ShitjetPos
        {
            [JsonProperty("enabled")] public bool Aktiv { get; set; }
            /// <summary>analytic (nje fature per shitje) ose daily (permbledhese ditore per klient + operator).</summary>
            [JsonProperty("mode")] public string Menyra { get; set; } = "analytic";
            [JsonProperty("intervalMin")] public int IntervaliMin { get; set; } = 10;
            [JsonProperty("startDate")] public DateTime? Fillimi { get; set; }
            [JsonProperty("targets")] public List<Target> Targetet { get; set; } = new List<Target>();
        }

        public sealed class Target
        {
            [JsonProperty("companyCode")] public string KodiNdermarrjes { get; set; }
            /// <summary>all ose fiscal (vetem dokumentet e fiskalizuara).</summary>
            [JsonProperty("filter")] public string Filtri { get; set; } = "all";
        }
    }

    /// <summary>
    /// Nje lidhje e te dhenave baze per <see cref="IntegrimiManager"/>: kompania POS, licenca (databaza) dhe ndermarrja.
    /// Per integrimin e vjeter (pa integrations) kompania POS eshte vete licenca.
    /// </summary>
    public sealed class LidhjaPos
    {
        public string IdKompanie { get; set; }
        public string Emri { get; set; }
        public LicencaAvec Licenca { get; set; }
        public string KodiNdermarrjes { get; set; }
        /// <summary>Entitetet qe dergohen; null = te gjitha.</summary>
        public HashSet<string> Entitetet { get; set; }
        /// <summary>Dergimi cdo kaq minuta; 0 = menjehere.</summary>
        public int IntervaliMin { get; set; }

        public bool Lejon(string entiteti) => Entitetet == null || Entitetet.Contains(entiteti);
    }

    public sealed class LicencaAvecException : Exception
    {
        public LicencaAvecException(string message, Exception inner = null) : base(message, inner) { }
    }

    /// <summary>
    /// Lista e kompanive te ketij instalimi, nga funksioni avecLicenses ne Firebase (projekti i menaxherit).
    /// Zevendeson T_SERVER_CONNECTIONSTRINGS / T_LICENCA te databazes kryesore si burim i kompanive ne login.
    /// <para>Konfigurimi (appSettings, ne avecLicense.config qe nuk hyn ne git): AvecLicenseUrl, AvecInstallationId, AvecInstallationKey.</para>
    /// <para>Ne hyrje (<see cref="MerrPerHyrje"/>) lista lexohet gjithmone nga Firebase; gjate punes rifreskohet cdo 5 minuta.
    /// Vetem kur Firebase nuk arrihet perdoret pergjigja e fundit (ne memorie ose e ruajtur e enkriptuar ne App_Data), per
    /// 2 dite nga rifreskimi i fundit i suksesshem; pas kesaj hyrja bllokohet.</para>
    /// </summary>
    public static class LicencatAvec
    {
        // licencat ndryshojne rralle: 30 minuta gjate punes (hyrja i lexon gjithsesi te freskta)
        private static readonly TimeSpan RifreskoPas = TimeSpan.FromMinutes(30);
        // perdorimi (perdorues/ndermarrje) llogaritet dhe dergohet me se shumti nje here ne 30 minuta
        private static readonly TimeSpan PerdorimiCdo = TimeSpan.FromMinutes(30);
        private static DateTime perdorimiMe = DateTime.MinValue;
        // hapat e nje hyrjeje (lista e kompanive, zgjedhja e kompanise) ndodhin brenda pak sekondash: nje lexim per hyrje
        private static readonly TimeSpan FreskiPerHyrje = TimeSpan.FromSeconds(30);
        private static readonly TimeSpan PritPasDeshtimit = TimeSpan.FromMinutes(1);
        public static readonly TimeSpan MaxPaLidhje = TimeSpan.FromDays(2);
        private static readonly byte[] Entropia = Encoding.UTF8.GetBytes("AVEC.Licencat.v1");
        private static readonly HttpClient klienti = new HttpClient { Timeout = TimeSpan.FromSeconds(10) };
        private static readonly object bllokimi = new object();
        private static readonly Logger log = LogManager.GetLogger("Licencat");

        private static List<LicencaAvec> licencat;
        private static DateTime? rifreskuarMe;          // UTC, rifreskimi i fundit i suksesshem
        private static DateTime deshtuarMe = DateTime.MinValue;

        private sealed class Ruajtja
        {
            public DateTime RifreskuarMe { get; set; }
            public List<LicencaAvec> Licencat { get; set; }
            public List<IntegrimPos> Integrimet { get; set; }
        }

        private sealed class Pergjigja
        {
            [JsonProperty("companies")] public List<LicencaAvec> Kompanite { get; set; }
            [JsonProperty("integrations")] public List<IntegrimPos> Integrimet { get; set; }
        }

        private static List<IntegrimPos> integrimet = new List<IntegrimPos>();

        /// <summary>Burimi i salesStatus (agjenti ShitjetPos): kompania POS -> gjendja e radhes.</summary>
        public static Func<Dictionary<string, object>> GjendjaShitjeve { get; set; }

        /// <summary>Lidhjet POS -> Accounting te ketij instalimi (pas <see cref="Merr"/>).</summary>
        public static IReadOnlyList<IntegrimPos> Integrimet()
        {
            Merr();
            return integrimet;
        }

        /// <summary>
        /// Lidhjet e te dhenave baze: vetem integrimet aktive me masterData (struktura e 2026-12-06; companyCode i licences
        /// nuk perdoret me si lidhje).
        /// </summary>
        public static List<LidhjaPos> LidhjetTeDhenatBaze()
        {
            IReadOnlyList<LicencaAvec> lic = Merr();
            var rez = new List<LidhjaPos>();
            foreach (IntegrimPos i in integrimet)
            {
                LicencaAvec l = lic.FirstOrDefault(x => string.Equals(x.Id, i.IdLicence, StringComparison.Ordinal));
                if (l == null || !i.Aktiv || i.TeDhenat == null || !i.TeDhenat.Aktiv || string.IsNullOrWhiteSpace(i.TeDhenat.KodiNdermarrjes))
                    continue;
                rez.Add(new LidhjaPos
                {
                    IdKompanie = i.IdKompanie, Emri = i.Emri, Licenca = l, KodiNdermarrjes = i.TeDhenat.KodiNdermarrjes.Trim(),
                    Entitetet = i.TeDhenat.Entitetet == null ? null : new HashSet<string>(i.TeDhenat.Entitetet.Where(e => !string.IsNullOrWhiteSpace(e)).Select(e => e.Trim().ToUpperInvariant()), StringComparer.Ordinal),
                    IntervaliMin = Math.Max(0, i.TeDhenat.IntervaliMin ?? 0),
                });
            }
            return rez;
        }

        /// <summary>Lidhjet e te dhenave baze te nje databaze (emri i lidhjes "avec_...").</summary>
        public static List<LidhjaPos> LidhjetSipasLidhjes(string emriLidhjes) =>
            LidhjetTeDhenatBaze().Where(x => string.Equals(x.Licenca.EmriLidhjes, emriLidhjes, StringComparison.Ordinal)).ToList();

        /// <summary>Kompanite e ketij instalimi. Hedh <see cref="LicencaAvecException"/> kur lista nuk mund te merret.</summary>
        public static IReadOnlyList<LicencaAvec> Merr(bool rifresko = false) => Merr(RifreskoPas, rifresko);

        /// <summary>
        /// Integrimet me te shumten <paramref name="moshaMax"/> te vjetra (rifreskohen nga Firebase kur jane me te vjetra):
        /// agjenti i shitjeve e perdor kur vjen nje dokument per nje bllok (shitje/blerje) qe ne listen ne memorie eshte joaktiv,
        /// qe dokumenti te mos humbase kur integrimi sapo eshte ndezur.
        /// </summary>
        public static IReadOnlyList<IntegrimPos> IntegrimetTeFreskta(TimeSpan moshaMax)
        {
            Merr(moshaMax, false);
            return integrimet;
        }

        /// <summary>
        /// Per hyrjen: lista lexohet nga Firebase (jo nga lista 5-minuteshe ne memorie). Vetem kur Firebase nuk arrihet
        /// perdoret pergjigja e fundit, deri ne 2 dite (<see cref="MaxPaLidhje"/>).
        /// </summary>
        public static IReadOnlyList<LicencaAvec> MerrPerHyrje() => Merr(FreskiPerHyrje, false);

        private static IReadOnlyList<LicencaAvec> Merr(TimeSpan moshaMax, bool rifresko)
        {
            lock (bllokimi)
            {
                DateTime tani = DateTime.UtcNow;
                if (licencat == null)
                    NgarkoNgaDisku();
                bool eFreskete = licencat != null && rifreskuarMe.HasValue && tani - rifreskuarMe.Value < moshaMax;
                bool sapoDeshtoi = tani - deshtuarMe < PritPasDeshtimit;
                if (eFreskete && !rifresko)
                    return licencat;

                if (!sapoDeshtoi || rifresko)
                {
                    try
                    {
                        Vendos(Shkarko(), tani);
                        RuajNeDisk();
                        return licencat;
                    }
                    catch (LicencaAvecException ex)
                    {
                        // pergjigje e qarte (pa konfigurim, ose celesi u refuzua = instalimi u revokua): lista e vjeter nuk vlen me
                        deshtuarMe = tani;
                        log.Error(ex, "Licencat: " + ex.Message);
                        licencat = null;
                        rifreskuarMe = null;
                        FshiNgaDisku();
                        throw;
                    }
                    catch (Exception ex)
                    {
                        // Firebase nuk arrihet: vazhdohet me listen e fundit brenda kufirit 2-ditor
                        deshtuarMe = tani;
                        log.Error(ex, "Lista e licencave nuk u mor nga Firebase");
                    }
                }

                if (licencat != null && rifreskuarMe.HasValue && tani - rifreskuarMe.Value < MaxPaLidhje)
                    return licencat;
                throw new LicencaAvecException(licencat == null
                    ? "Lista e kompanive nuk mund te merret nga serveri i licencave. Kontrolloni lidhjen me internetin."
                    : $"Licencat nuk jane verifikuar qe prej {rifreskuarMe.Value.ToLocalTime():dd/MM/yyyy HH:mm}. Lidheni serverin me internetin per te vazhduar.");
            }
        }

        /// <summary>Licenca e databazes se zgjedhur ne kete kerkese; null kur s'ka (ose s'ka kontekst/licence).</summary>
        public static LicencaAvec AktualeOseNull()
        {
            try
            {
                return GjejSipasLidhjes(MyConnectionsManager.GetSelectedConNameServer());
            }
            catch (Exception)
            {
                return null;
            }
        }

        /// <summary>
        /// Perdoruesit aktive (pa superuser-at e AVEC, roli -1) dhe ndermarrjet aktive te nje databaze. Keto numra
        /// krahasohen me MaxPerdorues / MaxNdermarrje dhe i dergohen app-it te licencave.
        /// </summary>
        public static (int Perdorues, int Ndermarrje) NumeroPerdorimin(string connectionString)
        {
            const string sql = @"SELECT
  (SELECT COUNT(*) FROM T_PERDORUESI tp WHERE tp.IDSTATUSDOK <> 2 AND tp.PERDORUESAKTIV = 1
     AND NOT EXISTS (SELECT 1 FROM T_ROLPERDORUES rp WHERE rp.IDPERDORUES = tp.IDPERDORUES AND rp.IDROLI = -1)),
  (SELECT COUNT(*) FROM T_NDERMARJE n WHERE n.IDNDERMARJE > 0 AND n.IDSTATUSDOK <> 2 AND n.AKTIV = 1)";
            using (var lidhja = new System.Data.SqlClient.SqlConnection(connectionString))
            using (var komanda = new System.Data.SqlClient.SqlCommand(sql, lidhja) { CommandTimeout = 15 })
            {
                lidhja.Open();
                using (var r = komanda.ExecuteReader())
                {
                    r.Read();
                    return (r.GetInt32(0), r.GetInt32(1));
                }
            }
        }

        /// <summary>Numrat qe dergohen te avecLicenses (null kur s'eshte koha ose s'ka liste akoma).</summary>
        private static Dictionary<string, object> LlogaritPerdorimin()
        {
            DateTime tani = DateTime.UtcNow;
            if (licencat == null || tani - perdorimiMe < PerdorimiCdo)
                return null;
            perdorimiMe = tani;
            var perdorimi = new Dictionary<string, object>();
            foreach (LicencaAvec l in licencat.Where(l => !string.IsNullOrWhiteSpace(l.Id) && !string.IsNullOrWhiteSpace(l.ConnectionString)))
            {
                try
                {
                    var (perdorues, ndermarrje) = NumeroPerdorimin(l.ConnectionString);
                    perdorimi[l.Id] = new { users = perdorues, companies = ndermarrje };
                }
                catch (Exception ex)
                {
                    log.Warn(ex, "Perdorimi i licences " + l.Id + " nuk u llogarit");
                }
            }
            return perdorimi.Count == 0 ? null : perdorimi;
        }

        public static LicencaAvec Gjej(string id) =>
            string.IsNullOrEmpty(id) ? null : Merr().FirstOrDefault(l => string.Equals(l.Id, id, StringComparison.Ordinal));

        /// <summary>Sipas id-se ose emrit (p.sh. "organization" qe dergojne sherbimet e automatizimit).</summary>
        public static LicencaAvec GjejSipasIdOseEmrit(string vlera) =>
            string.IsNullOrEmpty(vlera) ? null : Merr().FirstOrDefault(l =>
                string.Equals(l.Id, vlera, StringComparison.Ordinal) || string.Equals(l.Emri, vlera, StringComparison.OrdinalIgnoreCase));

        /// <summary>Licenca qe i perket nje lidhjeje te zgjedhur (null per lidhjen default ose te panjohur).</summary>
        public static LicencaAvec GjejSipasLidhjes(string emriLidhjes)
        {
            if (string.IsNullOrEmpty(emriLidhjes) || !emriLidhjes.StartsWith(LicencaAvec.PrefiksiLidhjes, StringComparison.Ordinal))
                return null;
            return Gjej(emriLidhjes.Substring(LicencaAvec.PrefiksiLidhjes.Length));
        }

        private static List<IntegrimPos> integrimeTeReja;

        /// <summary>Versioni i release-it (bin\avec-release.json nga tools\release-paketa.ps1); null ne sajtin e zhvillimit.
        /// Dergohet me cdo thirrje: serveri i licencave e ruan vetem kur ndryshon (kolona "Versioni" ne app-in e licencave).</summary>
        private static readonly Lazy<string> VersioniSajtit = new Lazy<string>(() =>
        {
            try
            {
                string f = HostingEnvironment.MapPath("~/bin/avec-release.json");
                if (f == null || !File.Exists(f)) return null;
                return Newtonsoft.Json.Linq.JObject.Parse(File.ReadAllText(f))["versioni"]?.ToString();
            }
            catch (Exception ex) { log.Warn(ex, "bin/avec-release.json nuk u lexua"); return null; }
        });

        private static List<LicencaAvec> Shkarko()
        {
            string url = WebConfigurationManager.AppSettings["AvecLicenseUrl"];
            string instalimi = WebConfigurationManager.AppSettings["AvecInstallationId"];
            string celesi = SekretetAvec.Lexo("AvecInstallationKey");
            if (string.IsNullOrWhiteSpace(url) || string.IsNullOrWhiteSpace(instalimi) || string.IsNullOrWhiteSpace(celesi))
                throw new LicencaAvecException("Licencimi nuk eshte konfiguruar ne kete server (avecLicense.config).");

            using (var kerkesa = new HttpRequestMessage(HttpMethod.Post, url))
            {
                kerkesa.Headers.Add("X-Avec-Key", celesi);
                Dictionary<string, object> perdorimi = LlogaritPerdorimin();
                Dictionary<string, object> shitjet = null;
                if (perdorimi != null)   // bashke me usage, jo me shpesh se cdo 30 minuta
                {
                    try { shitjet = GjendjaShitjeve?.Invoke(); }
                    catch (Exception ex) { log.Warn(ex, "Gjendja e shitjeve te POS nuk u llogarit"); }
                }
                kerkesa.Content = new StringContent(JsonConvert.SerializeObject(new { installationId = instalimi, usage = perdorimi, salesStatus = shitjet, appVersion = VersioniSajtit.Value }),
                    Encoding.UTF8, "application/json");
                using (HttpResponseMessage pergjigja = klienti.SendAsync(kerkesa).GetAwaiter().GetResult())
                {
                    string trupi = pergjigja.Content.ReadAsStringAsync().GetAwaiter().GetResult();
                    if (pergjigja.StatusCode == System.Net.HttpStatusCode.Unauthorized)
                        throw new LicencaAvecException("Ky server nuk njihet nga serveri i licencave (celes ose instalim i gabuar).");
                    if (!pergjigja.IsSuccessStatusCode)
                        throw new InvalidOperationException($"avecLicenses ktheu {(int)pergjigja.StatusCode}");
                    Pergjigja p = JsonConvert.DeserializeObject<Pergjigja>(trupi);
                    List<LicencaAvec> kompanite = p?.Kompanite ?? new List<LicencaAvec>();
                    integrimeTeReja = (p?.Integrimet ?? new List<IntegrimPos>()).Where(i => !string.IsNullOrWhiteSpace(i?.IdKompanie)).ToList();
                    foreach (LicencaAvec l in kompanite)
                    {
                        // vetem lidhja e enkriptuar pranohet nga rrjeti; nje e pa enkriptuar injorohet
                        l.ConnectionString = Dekripto(l.ConnectionStringEnc, celesi);
                        l.ConnectionStringEnc = null;
                    }
                    return kompanite;
                }
            }
        }

        /// <summary>
        /// Pale e encrypt() te avecLicenses: "v1:" + base64(iv[16] | AES-256-CBC | HMAC-SHA256(iv | shifra)).
        /// Celesat nxirren nga SHA256 i celesit te instalimit (keyHash qe serveri i licencave ruan).
        /// Kthen null kur mungon ose kur nuk verifikohet (kompania del pa databaze, si para konfigurimit).
        /// </summary>
        internal static string Dekripto(string teDhenat, string celesiInstalimit)
        {
            if (string.IsNullOrEmpty(teDhenat) || !teDhenat.StartsWith("v1:", StringComparison.Ordinal))
                return null;
            try
            {
                byte[] paketa = Convert.FromBase64String(teDhenat.Substring(3));
                if (paketa.Length < 16 + 16 + 32)
                    return null;
                string keyHash;
                using (var sha = SHA256.Create())
                    keyHash = Hex(sha.ComputeHash(Encoding.UTF8.GetBytes(celesiInstalimit)));
                byte[] encKey, macKey;
                using (var sha = SHA256.Create())
                {
                    encKey = sha.ComputeHash(Encoding.UTF8.GetBytes("AVEC.conn.enc|" + keyHash));
                    macKey = sha.ComputeHash(Encoding.UTF8.GetBytes("AVEC.conn.mac|" + keyHash));
                }
                int gjatesia = paketa.Length - 32;
                byte[] mac;
                using (var hmac = new HMACSHA256(macKey))
                    mac = hmac.ComputeHash(paketa, 0, gjatesia);
                int ndryshim = 0;   // krahasim ne kohe konstante
                for (int i = 0; i < 32; i++)
                    ndryshim |= mac[i] ^ paketa[gjatesia + i];
                if (ndryshim != 0)
                {
                    log.Error("Lidhja e enkriptuar e nje kompanie nuk u verifikua (celes instalimi i ndryshem?)");
                    return null;
                }
                using (var aes = Aes.Create())
                {
                    aes.Mode = CipherMode.CBC;
                    aes.Padding = PaddingMode.PKCS7;
                    aes.Key = encKey;
                    aes.IV = paketa.Take(16).ToArray();
                    using (ICryptoTransform dekriptuesi = aes.CreateDecryptor())
                        return Encoding.UTF8.GetString(dekriptuesi.TransformFinalBlock(paketa, 16, gjatesia - 16));
                }
            }
            catch (Exception ex)
            {
                log.Error(ex, "Lidhja e enkriptuar e nje kompanie nuk u lexua");
                return null;
            }
        }

        private static string Hex(byte[] b)
        {
            var sb = new StringBuilder(b.Length * 2);
            foreach (byte x in b)
                sb.Append(x.ToString("x2"));
            return sb.ToString();
        }

        private static void Vendos(List<LicencaAvec> reja, DateTime koha)
        {
            foreach (LicencaAvec l in reja.Where(l => !string.IsNullOrWhiteSpace(l.Id) && !string.IsNullOrWhiteSpace(l.ConnectionString)))
                ConnectionStringsManager.Instance.SetConnectionstring(l.EmriLidhjes, l.ConnectionString);
            LicencaAvec kryesore = Kryesorja(reja);
            if (kryesore != null)
                ConnectionStringsManager.Instance.SetConnectionstring(MyConnectionsManager.ConnStringNameDefault, kryesore.ConnectionString);
            licencat = reja;
            rifreskuarMe = koha;
            if (integrimeTeReja != null)
            {
                integrimet = integrimeTeReja;
                integrimeTeReja = null;
            }
        }

        /// <summary>
        /// Databaza qe perdoret pa sesion (nisja e aplikacionit, faqja e hyrjes, log-u): nuk ka me connection string ne config.
        /// appSettings AvecLicencaKryesore (id e licences) nese eshte vendosur, perndryshe licenca e vlefshme e pare sipas emrit
        /// (nje server = nje klient, zakonisht nje licence).
        /// </summary>
        private static LicencaAvec Kryesorja(List<LicencaAvec> lista)
        {
            List<LicencaAvec> meLidhje = lista.Where(l => !string.IsNullOrWhiteSpace(l.Id) && !string.IsNullOrWhiteSpace(l.ConnectionString)).ToList();
            string zgjedhur = WebConfigurationManager.AppSettings["AvecLicencaKryesore"];
            if (!string.IsNullOrWhiteSpace(zgjedhur))
            {
                LicencaAvec l = meLidhje.FirstOrDefault(x => string.Equals(x.Id, zgjedhur.Trim(), StringComparison.Ordinal));
                if (l != null)
                    return l;
            }
            return meLidhje.Where(l => l.Kontrollo(DateTime.Now) == null).OrderBy(l => l.Emri, StringComparer.OrdinalIgnoreCase).FirstOrDefault()
                ?? meLidhje.OrderBy(l => l.Emri, StringComparer.OrdinalIgnoreCase).FirstOrDefault();
        }

        private static string Skedari =>
            HostingEnvironment.MapPath("~/App_Data/licencat-avec.dat")
            ?? Path.Combine(AppDomain.CurrentDomain.BaseDirectory, "App_Data", "licencat-avec.dat");

        // ruhet e enkriptuar me DPAPI te makines: permban connection string-et
        private static void RuajNeDisk()
        {
            try
            {
                string skedari = Skedari;
                if (skedari == null)
                    return;
                Directory.CreateDirectory(Path.GetDirectoryName(skedari));
                byte[] te_dhenat = Encoding.UTF8.GetBytes(JsonConvert.SerializeObject(new Ruajtja { RifreskuarMe = rifreskuarMe.Value, Licencat = licencat, Integrimet = integrimet }));
                File.WriteAllBytes(skedari, ProtectedData.Protect(te_dhenat, Entropia, DataProtectionScope.LocalMachine));
            }
            catch (Exception ex)
            {
                log.Warn(ex, "Lista e licencave nuk u ruajt ne disk");
            }
        }

        private static void FshiNgaDisku()
        {
            try
            {
                string skedari = Skedari;
                if (skedari != null && File.Exists(skedari))
                    File.Delete(skedari);
            }
            catch (Exception ex)
            {
                log.Warn(ex, "Lista e ruajtur e licencave nuk u fshi");
            }
        }

        private static void NgarkoNgaDisku()
        {
            try
            {
                string skedari = Skedari;
                if (skedari == null || !File.Exists(skedari))
                    return;
                byte[] te_dhenat = ProtectedData.Unprotect(File.ReadAllBytes(skedari), Entropia, DataProtectionScope.LocalMachine);
                var ruajtja = JsonConvert.DeserializeObject<Ruajtja>(Encoding.UTF8.GetString(te_dhenat));
                if (ruajtja?.Licencat != null)
                    integrimeTeReja = ruajtja.Integrimet ?? new List<IntegrimPos>();
                if (ruajtja?.Licencat != null)
                    Vendos(ruajtja.Licencat, DateTime.SpecifyKind(ruajtja.RifreskuarMe, DateTimeKind.Utc));
            }
            catch (Exception ex)
            {
                log.Warn(ex, "Lista e ruajtur e licencave nuk u lexua");
            }
        }
    }
}
