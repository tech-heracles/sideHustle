using System;
using System.Collections.Generic;
using System.Net;
using System.Net.Http;
using System.Net.Http.Headers;
using System.Text;
using System.Threading.Tasks;
using Newtonsoft.Json.Linq;

namespace DbCore.EasyPos
{
    /// <summary>
    /// Gabim i kthyer nga easyPOS ose nga lidhja. <see cref="Riprovohet"/> = rezultati nuk dihet ose sherbimi nuk pergjigjet:
    /// provohet perseri me te NJEJTIN docId. False = easyPOS e refuzoi: duhen korrigjuar te dhenat dhe nje docId i ri.
    /// </summary>
    public sealed class GabimEasyPos : Exception
    {
        public bool Riprovohet { get; }
        /// <summary>Token-i nuk pranohet (401): nuk eshte faji i fatures, docId ruhet.</summary>
        public bool Token { get; }
        public GabimEasyPos(string mesazhi, bool riprovohet, bool token = false, Exception shkaku = null) : base(mesazhi, shkaku)
        {
            Riprovohet = riprovohet;
            Token = token;
        }
    }

    /// <summary>Token-i i easyPOS dhe mjedisi i tij: token-i dev vlen vetem ne dev, ai prod vetem ne prod.</summary>
    public sealed class KredencialetEasyPos
    {
        public const string Dev = "dev", Prod = "prod";
        public string Token { get; }
        public string Mjedisi { get; }
        public KredencialetEasyPos(string token, string mjedisi)
        {
            if (string.IsNullOrWhiteSpace(token))
                throw new ArgumentException("Mungon token-i i easyPOS.", nameof(token));
            if (mjedisi != Dev && mjedisi != Prod)
                throw new ArgumentException("Mjedisi i easyPOS duhet të jetë dev ose prod.", nameof(mjedisi));
            Token = token.Trim();
            Mjedisi = mjedisi;
        }
    }

    /// <summary>Thirrjet e easyPOS Cloud API (https://easypos.al/api/cloud). Pa gjendje: riprovimet i vendos <see cref="FiskalizimiEasyPos"/>.</summary>
    public static class EasyPosKlienti
    {
        // ndryshohet vetem nga testet (server i rreme)
        internal static Func<string, string> Adresa = mjedisi => mjedisi == KredencialetEasyPos.Prod
            ? "https://api.easypos.al/fiscalisation-service/v1"
            : "https://api.dev.easypos.al/fiscalisation-service/v1";

        private static readonly HttpClient klienti = KrijoKlientin();

        private static HttpClient KrijoKlientin()
        {
            ServicePointManager.SecurityProtocol |= SecurityProtocolType.Tls12;
            return new HttpClient { Timeout = TimeSpan.FromSeconds(40) };
        }

        public static JObject Regjistro(KredencialetEasyPos k, JObject kerkesa) => Objekt(Posto(k, "/invoice/register", kerkesa));
        public static JObject Anulo(KredencialetEasyPos k, JObject kerkesa) => Objekt(Posto(k, "/invoice/cancel", kerkesa));

        /// <summary>Gjendja e nje docId; null kur easyPOS nuk e njeh (fatura nuk eshte krijuar).</summary>
        public static JObject Statusi(KredencialetEasyPos k, string docId)
        {
            try
            {
                return Objekt(Posto(k, "/invoice/status", new JObject { ["docId"] = docId }, false));
            }
            catch (GabimEasyPos ex) when (!ex.Riprovohet && !ex.Token)
            {
                return null;
            }
        }

        /// <summary>veprimi: initiate (balanca e hapjes, nje here ne dite), deposit, withdraw.</summary>
        public static JObject Arka(KredencialetEasyPos k, string veprimi, JObject kerkesa)
        {
            if (veprimi != "initiate" && veprimi != "deposit" && veprimi != "withdraw")
                throw new ArgumentException("Veprim i panjohur i arkës: " + veprimi, nameof(veprimi));
            return Objekt(Posto(k, "/balance/" + veprimi, kerkesa));
        }

        /// <summary>Operatoret e regjistruar te easyPOS (name, opCode). Sherben edhe si prove e token-it.</summary>
        public static List<KeyValuePair<string, string>> Operatoret(KredencialetEasyPos k)
        {
            var rez = new List<KeyValuePair<string, string>>();
            foreach (JToken o in Liste(Posto(k, "/utilities/get-operators", new JObject())))
                rez.Add(new KeyValuePair<string, string>((string)o["opCode"], (string)o["name"]));
            return rez;
        }

        /// <summary>Faturat ne sistemin e tatimeve (CIS) per nje periudhe: te shitjes ose te blerjes.</summary>
        public static JArray FaturatCis(KredencialetEasyPos k, bool shitje, DateTime nga, DateTime deri, int faqja = 1) =>
            Liste(Posto(k, "/utilities/cis-invoices/" + (shitje ? "sales" : "purchases"), new JObject
            {
                ["FromDate"] = nga.ToString("yyyy-MM-dd"),
                ["ToDate"] = deri.ToString("yyyy-MM-dd"),
                ["Page"] = faqja,
            }));

        /// <summary>PDF-ja e fatures. tipi: A4 ose eInvoice (PDF zyrtar, kerkon EIC).</summary>
        public static byte[] Pdf(KredencialetEasyPos k, string iic, string tipi)
        {
            string b64 = (string)Objekt(Posto(k, "/invoice/pdf", new JObject { ["iic"] = iic, ["pdfType"] = tipi, ["lang"] = "sq" }))["base64"];
            if (string.IsNullOrEmpty(b64))
                throw new GabimEasyPos("easyPOS nuk ktheu PDF-në e faturës.", true);
            int presja = b64.StartsWith("data:", StringComparison.Ordinal) ? b64.IndexOf(',') : -1;
            return Convert.FromBase64String(b64.Substring(presja + 1));
        }

        private static JObject Objekt(JToken t) => t as JObject ?? throw new GabimEasyPos("Përgjigje e papritur nga easyPOS.", true);

        // nje liste bosh vjen si trup krejt bosh, jo si []
        private static JArray Liste(JToken t) => t as JArray ?? new JArray();

        /// <param name="gabimiFiskal">Kthe si gabim edhe nje pergjigje 200 me "error" ne trup (te /status ky eshte gabimi i proves se vjeter).</param>
        private static JToken Posto(KredencialetEasyPos k, string rruga, JObject trupi, bool gabimiFiskal = true)
        {
            int statusi;
            string teksti;
            try
            {
                // Task.Run: pa kontekstin e ASP.NET, qe pritja sinkrone te mos bllokohet
                (statusi, teksti) = Task.Run(async () =>
                {
                    using (var kerkesa = new HttpRequestMessage(HttpMethod.Post, Adresa(k.Mjedisi) + rruga))
                    {
                        kerkesa.Headers.Authorization = new AuthenticationHeaderValue("Bearer", k.Token);
                        kerkesa.Headers.Add("integration-app", "avec-accounting");
                        kerkesa.Content = new StringContent(trupi.ToString(Newtonsoft.Json.Formatting.None), Encoding.UTF8, "application/json");
                        using (HttpResponseMessage p = await klienti.SendAsync(kerkesa).ConfigureAwait(false))
                            return ((int)p.StatusCode, await p.Content.ReadAsStringAsync().ConfigureAwait(false));
                    }
                }).GetAwaiter().GetResult();
            }
            catch (Exception ex) when (ex is HttpRequestException || ex is TaskCanceledException)
            {
                throw new GabimEasyPos("easyPOS nuk përgjigjet. Kontrolloni internetin e serverit.", true, false, ex);
            }

            JToken trupiKthyer;
            try
            {
                trupiKthyer = string.IsNullOrWhiteSpace(teksti) ? new JObject() : JToken.Parse(teksti);
            }
            catch (Newtonsoft.Json.JsonException)
            {
                trupiKthyer = new JObject { ["message"] = teksti.Length > 300 ? teksti.Substring(0, 300) : teksti };
            }

            if (statusi == 401)
                throw new GabimEasyPos("easyPOS nuk e pranon token-in. Kontrolloni token-in dhe mjedisin (dev/prod) te Administrimi > Fiskalizimi (easyPOS).", false, true);
            if (statusi >= 500 || statusi == 408 || statusi == 429)
                throw new GabimEasyPos($"easyPOS nuk është i disponueshëm ({statusi}).", true);
            if (statusi >= 400)
                throw new GabimEasyPos(Mesazhi(trupiKthyer) ?? $"easyPOS e refuzoi kërkesën ({statusi}).", false);

            // me FIC fatura eshte fiskalizuar: nje gabim i mbetur i takon pjeses elektronike dhe e trajton FiskalizimiEasyPos
            if (gabimiFiskal && trupiKthyer is JObject obj && obj["error"] is JObject gabimi && string.IsNullOrEmpty((string)obj["fic"]))
            {
                var cis = gabimi["cisError"] as JObject;
                string tjeter = (string)gabimi["otherError"];
                if (cis != null || !string.IsNullOrEmpty(tjeter))
                {
                    string mesazhi = (string)cis?["faultString"] ?? tjeter ?? "Gabim fiskal nga easyPOS.";
                    string kodi = (string)cis?["faultCode"];
                    throw new GabimEasyPos(string.IsNullOrEmpty(kodi) ? mesazhi : $"{mesazhi} (kodi {kodi})",
                        (string)cis?["faultEnv"] == "env:SERVER" || !string.IsNullOrEmpty(tjeter));
                }
            }
            return trupiKthyer;
        }

        private static string Mesazhi(JToken t)
        {
            JToken m = (t as JObject)?["message"] ?? (t as JObject)?["error"];
            if (m == null || m.Type == JTokenType.Null)
                return null;
            string s = m is JArray lista ? string.Join("; ", lista) : m.Type == JTokenType.String ? (string)m : m.ToString(Newtonsoft.Json.Formatting.None);
            return string.IsNullOrWhiteSpace(s) ? null : s;
        }
    }
}
