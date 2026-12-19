using System;
using System.Diagnostics;
using System.Drawing;
using System.Threading.Tasks;
using System.Windows.Forms;
using Microsoft.Web.WebView2.Core;
using Microsoft.Web.WebView2.WinForms;

namespace AvecDesktop
{
    /// <summary>Dritarja e AVEC: nje WebView2 qe hap faqet e serverit (lokal ose IIS). window.open hap dritare te re.</summary>
    internal sealed class FormaWeb : Form
    {
        private static CoreWebView2Environment mjedisi;
        private static bool devTools;

        private readonly WebView2 pamja = new WebView2 { Dock = DockStyle.Fill };
        private readonly Label mesazhi = new Label
        {
            Dock = DockStyle.Fill,
            TextAlign = ContentAlignment.MiddleCenter,
            Font = new Font("Segoe UI", 12f),
            ForeColor = Color.FromArgb(80, 80, 80),
            BackColor = Color.White,
            Text = "Duke hapur AVEC Accounting..."
        };
        private readonly Uri baza;
        private readonly TaskCompletionSource<bool> gati = new TaskCompletionSource<bool>();

        public FormaWeb(Uri baza, bool dritareKryesore)
        {
            this.baza = baza;
            Text = "AVEC Accounting";
            Icon = Program.Ikona;
            BackColor = Color.White;
            StartPosition = FormStartPosition.CenterScreen;
            Size = dritareKryesore ? new Size(1400, 900) : new Size(1100, 750);
            if (dritareKryesore)
                WindowState = FormWindowState.Maximized;
            Controls.Add(pamja);
            Controls.Add(mesazhi);
            mesazhi.BringToFront();
        }

        public static async Task<CoreWebView2Environment> Mjedisi(string dosjaTeDhenave, bool meDevTools)
        {
            devTools = meDevTools;
            if (mjedisi == null)
                mjedisi = await CoreWebView2Environment.CreateAsync(null, dosjaTeDhenave);
            return mjedisi;
        }

        public void TregoMesazh(string teksti)
        {
            mesazhi.Text = teksti;
            mesazhi.Visible = true;
            mesazhi.BringToFront();
        }

        /// <summary>Krijon WebView2-in; duhet thirrur pasi forma eshte shfaqur.</summary>
        public async Task Pergatit()
        {
            await pamja.EnsureCoreWebView2Async(mjedisi);
            var w = pamja.CoreWebView2;
            w.Settings.IsStatusBarEnabled = false;
            w.Settings.AreDevToolsEnabled = devTools;
            w.Settings.IsZoomControlEnabled = true;
            w.Settings.IsPasswordAutosaveEnabled = false;
            w.Settings.IsGeneralAutofillEnabled = false;
            w.DocumentTitleChanged += (s, e) => Text = string.IsNullOrWhiteSpace(w.DocumentTitle) ? "AVEC Accounting" : w.DocumentTitle + " - AVEC";
            w.WindowCloseRequested += (s, e) => Close();
            w.NewWindowRequested += DritareERe;
            w.NavigationStarting += Navigimi;
            w.NavigationCompleted += (s, e) =>
            {
                if (mesazhi.Visible && e.IsSuccess)
                    mesazhi.Visible = false;
            };
            gati.TrySetResult(true);
        }

        public async Task Hap(Uri adresa)
        {
            await gati.Task;
            pamja.CoreWebView2.Navigate(adresa.ToString());
        }

        private bool EshteIAvec(string uri)
        {
            if (!Uri.TryCreate(uri, UriKind.Absolute, out Uri u))
                return true; // about:blank, data:, etj.
            if (u.Scheme != Uri.UriSchemeHttp && u.Scheme != Uri.UriSchemeHttps)
                return true;
            return string.Equals(u.Host, baza.Host, StringComparison.OrdinalIgnoreCase) && u.Port == baza.Port;
        }

        // lidhjet jashte AVEC (p.sh. verifikimi i fatures ne tatime.gov.al) hapen ne shfletuesin e Windows
        private void Navigimi(object sender, CoreWebView2NavigationStartingEventArgs e)
        {
            if (EshteIAvec(e.Uri))
                return;
            e.Cancel = true;
            HapJashte(e.Uri);
        }

        private async void DritareERe(object sender, CoreWebView2NewWindowRequestedEventArgs e)
        {
            if (!EshteIAvec(e.Uri))
            {
                e.Handled = true;
                HapJashte(e.Uri);
                return;
            }
            var shtyrja = e.GetDeferral();
            try
            {
                var forma = new FormaWeb(baza, false);
                if (e.WindowFeatures.HasSize && e.WindowFeatures.Width > 200 && e.WindowFeatures.Height > 150)
                    forma.ClientSize = new Size((int)e.WindowFeatures.Width, (int)e.WindowFeatures.Height);
                forma.Show();
                await forma.Pergatit();
                e.NewWindow = forma.pamja.CoreWebView2;
                e.Handled = true;
            }
            finally
            {
                shtyrja.Complete();
            }
        }

        private static void HapJashte(string uri)
        {
            try { Process.Start(new ProcessStartInfo(uri) { UseShellExecute = true }); } catch { }
        }

        protected override bool ProcessCmdKey(ref Message msg, Keys keyData)
        {
            if (keyData == Keys.F5 && pamja.CoreWebView2 != null)
            {
                pamja.CoreWebView2.Reload();
                return true;
            }
            return base.ProcessCmdKey(ref msg, keyData);
        }
    }
}
