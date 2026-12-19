using System;
using System.Configuration;
using System.Diagnostics;
using System.Drawing;
using System.IO;
using System.Linq;
using System.Runtime.InteropServices;
using System.Threading;
using System.Threading.Tasks;
using System.Windows.Forms;
using Microsoft.Web.WebView2.Core;

namespace AvecDesktop
{
    internal static class Program
    {
        public static Icon Ikona { get; private set; }
        private static ServeriLokal serveri;

        [STAThread]
        private static void Main()
        {
            Application.EnableVisualStyles();
            Application.SetCompatibleTextRenderingDefault(false);
            using (var s = typeof(Program).Assembly.GetManifestResourceStream("AvecDesktop.avec.ico"))
                Ikona = s != null ? new Icon(s) : SystemIcons.Application;

            using (var mutex = new Mutex(true, @"Local\AvecDesktop", out bool iPari))
            {
                if (!iPari)
                {
                    SillPerpara();
                    return;
                }
                try
                {
                    Nis();
                }
                finally
                {
                    serveri?.Dispose();
                }
            }
        }

        private static void Nis()
        {
            string dosjaExe = AppDomain.CurrentDomain.BaseDirectory;
            string cfgServeri = (ConfigurationManager.AppSettings["Serveri"] ?? "").Trim();
            string cfgSajti = (ConfigurationManager.AppSettings["Sajti"] ?? "Avec").Trim();
            int.TryParse(ConfigurationManager.AppSettings["Porta"], out int porta);
            bool devTools = string.Equals(ConfigurationManager.AppSettings["DevTools"], "true", StringComparison.OrdinalIgnoreCase);
            string teDhenat = Path.Combine(Environment.GetFolderPath(Environment.SpecialFolder.LocalApplicationData), "Avec", "WebView2");

            Uri baza;
            if (cfgServeri.Length > 0)
            {
                baza = new Uri(cfgServeri.EndsWith("/") ? cfgServeri : cfgServeri + "/");
            }
            else
            {
                string sajti = Path.IsPathRooted(cfgSajti) ? cfgSajti : Path.Combine(dosjaExe, cfgSajti);
                serveri = new ServeriLokal(sajti, porta <= 0 ? 8095 : porta);
                baza = new Uri(serveri.Adresa);
            }

            // serveri ndizet ne sfond nderkohe qe hapet dritarja
            Task nisja = serveri == null ? Task.CompletedTask : Task.Run(() => serveri.Nis());

            string versioniWebView;
            try { versioniWebView = CoreWebView2Environment.GetAvailableBrowserVersionString(); }
            catch { versioniWebView = null; }
            if (string.IsNullOrEmpty(versioniWebView))
            {
                PaWebView2(nisja, baza);
                return;
            }

            var forma = new FormaWeb(baza, true);
            forma.Shown += async (s, e) =>
            {
                try
                {
                    await FormaWeb.Mjedisi(teDhenat, devTools);
                    await forma.Pergatit();
                    await nisja;
                    await forma.Hap(baza);
                }
                catch (Exception ex)
                {
                    forma.TregoMesazh("AVEC nuk u hap:\r\n\r\n" + Mesazhi(ex));
                }
            };
            Application.Run(forma);
        }

        /// <summary>Pa WebView2 Runtime: serveri punon njesoj dhe AVEC hapet ne shfletuesin e Windows.</summary>
        private static void PaWebView2(Task nisja, Uri baza)
        {
            var forma = new Form
            {
                Text = "AVEC Accounting",
                Icon = Ikona,
                Size = new Size(520, 200),
                StartPosition = FormStartPosition.CenterScreen,
                FormBorderStyle = FormBorderStyle.FixedDialog,
                MaximizeBox = false
            };
            var l = new Label { Dock = DockStyle.Fill, TextAlign = ContentAlignment.MiddleCenter, Font = new Font("Segoe UI", 10f) };
            l.Text = "Microsoft Edge WebView2 Runtime nuk eshte i instaluar.\r\nDuke hapur AVEC ne shfletues...";
            forma.Controls.Add(l);
            forma.Shown += async (s, e) =>
            {
                try
                {
                    await nisja;
                    Process.Start(new ProcessStartInfo(baza.ToString()) { UseShellExecute = true });
                    l.Text = $"AVEC eshte hapur ne shfletues: {baza}\r\nMos e mbyll kete dritare derisa te mbarosh pune.\r\n(Instalo WebView2 Runtime per dritaren e AVEC.)";
                }
                catch (Exception ex)
                {
                    l.Text = "AVEC nuk u hap:\r\n" + Mesazhi(ex);
                }
            };
            Application.Run(forma);
        }

        private static string Mesazhi(Exception ex)
        {
            while (ex is AggregateException && ex.InnerException != null)
                ex = ex.InnerException;
            if (ex is System.Net.HttpListenerException hl && hl.ErrorCode == 5)
                return "Windows nuk lejoi porten lokale (Access denied). Ndrysho 'Porta' ne Avec.exe.config ose nis njehere si administrator.";
            return ex.Message;
        }

        [DllImport("user32.dll")] private static extern bool SetForegroundWindow(IntPtr hWnd);
        [DllImport("user32.dll")] private static extern bool ShowWindow(IntPtr hWnd, int nCmdShow);

        private static void SillPerpara()
        {
            var une = Process.GetCurrentProcess();
            var tjetri = Process.GetProcessesByName(une.ProcessName).FirstOrDefault(p => p.Id != une.Id && p.MainWindowHandle != IntPtr.Zero);
            if (tjetri == null)
                return;
            ShowWindow(tjetri.MainWindowHandle, 9); // SW_RESTORE
            SetForegroundWindow(tjetri.MainWindowHandle);
        }
    }
}
