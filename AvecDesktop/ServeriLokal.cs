using System;
using System.IO;
using System.Net;
using System.Net.Sockets;
using System.Threading;
using System.Web.Hosting;
using AvecDesktop.Host;

namespace AvecDesktop
{
    /// <summary>
    /// Ndez sajtin ASP.NET ne nje AppDomain te vecante (si IIS/Cassini) dhe e mban gjalle:
    /// kur ASP.NET e riciklon AppDomain-in (ndryshim i Web.config/bin), e rikrijon ne te njejten porte.
    /// </summary>
    internal sealed class ServeriLokal : IDisposable
    {
        private readonly string sajti;
        private readonly object kycja = new object();
        private HostiWeb hosti;
        private Timer roja;
        private bool mbyllur;
        private int duke_kontrolluar;

        public int Porta { get; }
        public string Adresa => $"http://localhost:{Porta}/";

        public ServeriLokal(string sajti, int portaEPreferuar)
        {
            this.sajti = Path.GetFullPath(sajti).TrimEnd('\\') + "\\";
            Porta = ZgjidhPorten(portaEPreferuar);
        }

        public void Nis()
        {
            if (!File.Exists(Path.Combine(sajti, "Web.config")))
                throw new FileNotFoundException($"Nuk gjendet sajti i AVEC (Web.config) ne {sajti}");
            SigurohuPerHostin();
            Krijo();
            hosti.Ngroh();
            roja = new Timer(_ => Kontrollo(), null, 3000, 3000);
        }

        /// <summary>AvecDesktop.Host.dll duhet te ngarkohet nga bin\ i sajtit (AppDomain-i i ASP.NET kerkon aty).</summary>
        private void SigurohuPerHostin()
        {
            string burimi = typeof(HostiWeb).Assembly.Location;
            string synimi = Path.Combine(sajti, "bin", Path.GetFileName(burimi));
            var b = new FileInfo(burimi);
            var s = new FileInfo(synimi);
            if (s.Exists && s.Length == b.Length && File.ReadAllBytes(synimi).AsSpanEquals(File.ReadAllBytes(burimi)))
                return;
            File.Copy(burimi, synimi, true);
        }

        private void Krijo()
        {
            lock (kycja)
            {
                if (mbyllur)
                    return;
                hosti = (HostiWeb)ApplicationHost.CreateApplicationHost(typeof(HostiWeb), "/", sajti);
                hosti.Nis(Porta, sajti);
            }
        }

        private void Kontrollo()
        {
            if (Interlocked.Exchange(ref duke_kontrolluar, 1) == 1)
                return;
            try { KontrolloNjeHere(); }
            finally { Interlocked.Exchange(ref duke_kontrolluar, 0); }
        }

        private void KontrolloNjeHere()
        {
            bool gjalle;
            try { gjalle = hosti != null && hosti.Gjalle(); }
            catch { gjalle = false; }
            if (gjalle || mbyllur)
                return;
            // AppDomain-i u riciklua: prit pak te mbaroje mbyllja dhe ndize perseri
            for (int i = 0; i < 20 && !mbyllur; i++)
            {
                try
                {
                    Krijo();
                    return;
                }
                catch
                {
                    Thread.Sleep(500);
                }
            }
        }

        private static int ZgjidhPorten(int ePreferuar)
        {
            if (ePreferuar > 0 && EshteELire(ePreferuar))
                return ePreferuar;
            var l = new TcpListener(IPAddress.Loopback, 0);
            l.Start();
            int p = ((IPEndPoint)l.LocalEndpoint).Port;
            l.Stop();
            return p;
        }

        private static bool EshteELire(int porta)
        {
            try
            {
                var l = new TcpListener(IPAddress.Loopback, porta);
                l.Start();
                l.Stop();
                return true;
            }
            catch (SocketException)
            {
                return false;
            }
        }

        public void Dispose()
        {
            mbyllur = true;
            roja?.Dispose();
            try { hosti?.Ndal(); } catch { }
        }
    }

    internal static class BajtetExt
    {
        public static bool AsSpanEquals(this byte[] a, byte[] b)
        {
            if (a.Length != b.Length)
                return false;
            for (int i = 0; i < a.Length; i++)
                if (a[i] != b[i])
                    return false;
            return true;
        }
    }
}
