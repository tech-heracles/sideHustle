using System;
using System.Net;
using System.Threading;
using System.Web;
using System.Web.Hosting;

namespace AvecDesktop.Host
{
    /// <summary>
    /// Jeton brenda AppDomain-it te sajtit (krijuar me ApplicationHost.CreateApplicationHost). Degjon me HttpListener
    /// vetem ne localhost dhe ia jep cdo kerkese HttpRuntime-it, njesoj si IIS (pipeline "classic").
    /// Kur ASP.NET e mbyll AppDomain-in (ndryshim ne Web.config/bin, riciklim), degjuesi mbyllet; Avec.exe e rikrijon.
    /// </summary>
    public sealed class HostiWeb : MarshalByRefObject, IRegisteredObject
    {
        private HttpListener degjuesi;
        private int porta;
        private string rrugaFizike;
        private volatile bool ndalur;

        public override object InitializeLifetimeService() => null;

        public string Nis(int porta, string rrugaFizike)
        {
            this.porta = porta;
            this.rrugaFizike = rrugaFizike.EndsWith("\\") ? rrugaFizike : rrugaFizike + "\\";
            HostingEnvironment.RegisterObject(this);
            HiqModulinOwin();
            degjuesi = new HttpListener();
            degjuesi.Prefixes.Add($"http://localhost:{porta}/");
            degjuesi.IgnoreWriteExceptions = true;
            degjuesi.Start();
            for (int i = 0; i < Math.Max(4, Environment.ProcessorCount); i++)
                degjuesi.BeginGetContext(MorriKerkesen, null);
            return HttpRuntime.AppDomainAppId;
        }

        /// <summary>
        /// Microsoft.Owin.Host.SystemWeb ([assembly: OwinStartup]) regjistron OwinHttpModule (PreApplicationStart, para se
        /// te arrijme ketu) dhe ai lexon HttpResponse.Headers, qe ne pipeline "classic" hedh PlatformNotSupportedException
        /// ("requires IIS integrated pipeline mode") - p.sh. ne Login_Ndermarrje.aspx. OWIN sherben vetem per API-ne e
        /// jashtme /External/Token, qe ne desktop (vetem localhost) nuk perdoret: e heqim modulin vetem ne kete AppDomain,
        /// para kerkeses se pare (kur ASP.NET ndert modulet). Web.config dhe IIS mbeten te pandryshuar.
        /// </summary>
        private static void HiqModulinOwin()
        {
            try
            {
                const System.Reflection.BindingFlags bf = System.Reflection.BindingFlags.NonPublic | System.Reflection.BindingFlags.Static | System.Reflection.BindingFlags.Instance;
                object regjistri = typeof(HttpApplication).GetField("_dynamicModuleRegistry", bf).GetValue(null);
                if (regjistri == null)
                    return;
                var hyrjet = (System.Collections.IList)regjistri.GetType().GetField("_entries", bf).GetValue(regjistri);
                if (hyrjet == null)
                    return;
                for (int i = hyrjet.Count - 1; i >= 0; i--)
                {
                    var tipi = hyrjet[i].GetType().GetField("Type", bf | System.Reflection.BindingFlags.Public).GetValue(hyrjet[i])?.ToString();
                    if (tipi != null && tipi.IndexOf("Microsoft.Owin.Host.SystemWeb.OwinHttpModule", StringComparison.Ordinal) >= 0)
                        hyrjet.RemoveAt(i);
                }
            }
            catch (Exception ex)
            {
                System.Diagnostics.Trace.WriteLine("AVEC Desktop: OwinHttpModule nuk u hoq: " + ex.Message);
            }
        }

        /// <summary>Avec.exe e therret per te pare nese AppDomain-i eshte ende gjalle.</summary>
        public bool Gjalle() => !ndalur && degjuesi != null && degjuesi.IsListening;

        /// <summary>Hap sajtin qe ne fillim (Application_Start + faqja e hyrjes) qe dritarja e pare te hapet shpejt.</summary>
        public void Ngroh()
        {
            try
            {
                using (var wc = new WebClient())
                    wc.DownloadString($"http://localhost:{porta}/Prezantohu.aspx");
            }
            catch { }
        }

        private void MorriKerkesen(IAsyncResult ar)
        {
            HttpListenerContext konteksti = null;
            try
            {
                konteksti = degjuesi.EndGetContext(ar);
            }
            catch
            {
                // degjuesi u mbyll
            }
            if (!ndalur && degjuesi.IsListening)
            {
                try { degjuesi.BeginGetContext(MorriKerkesen, null); } catch { }
            }
            if (konteksti == null)
                return;
            try
            {
                var wr = new KerkeseWeb(konteksti, rrugaFizike, porta);
                if (!wr.ZgjidhDokumentinDefault())
                    return;
                HttpRuntime.ProcessRequest(wr);
            }
            catch (Exception ex)
            {
                try
                {
                    konteksti.Response.StatusCode = 500;
                    var b = System.Text.Encoding.UTF8.GetBytes("AVEC: gabim i serverit te integruar: " + ex.Message);
                    konteksti.Response.OutputStream.Write(b, 0, b.Length);
                    konteksti.Response.Close();
                }
                catch { }
            }
        }

        public void Stop(bool immediate)
        {
            ndalur = true;
            try { degjuesi?.Close(); } catch { }
            HostingEnvironment.UnregisterObject(this);
        }

        public void Ndal()
        {
            Stop(true);
            try { HostingEnvironment.InitiateShutdown(); } catch { }
        }
    }
}
