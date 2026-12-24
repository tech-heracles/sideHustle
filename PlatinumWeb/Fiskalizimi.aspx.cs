using System;
using System.Collections.Generic;
using System.Data;
using System.Globalization;
using System.Linq;
using System.Web;
using System.Web.UI.WebControls;
using DbCore.DbAdmin;
using DbCore.EasyPos;

namespace PlatinumWeb
{
    /// <summary>
    /// Fiskalizimi me easyPOS i ndermarrjes: token-i dhe mjedisi (dev/prod) (nje per ndermarrjen), SWIFT-i i bankave dhe
    /// dokumentet e derguara me gjendjen e tyre. Konfigurimin e ndryshon kush ka te drejten "modifikim" te ndermarrjet.
    /// </summary>
    public partial class Fiskalizimi : System.Web.UI.Page
    {
        private int IdNdermarrje => DbCore.mySessionObjects.merrIdNdermarrjeSesioni(Session);
        private int IdPerdoruesi => DbCore.mySessionObjects.ktheIdPerdoruesi(Session);

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!DbCore.mySessionObjects.isLogedIn(Session))
            {
                DbCore.clsFunksione.logout(Session, true, "FaqePaautorizuar");
                return;
            }
            if (!DbCore.mySessionObjects.ekzistonIdNdermarrje(Session))
            {
                Response.Redirect("Login_Ndermarrje.aspx?id=" + IdPerdoruesi);
                return;
            }
            phKonfigurimi.Visible = KaTeDrejte();
            if (IsPostBack)
                return;
            txtNga.Value = FiskalizimiEasyPos.Sot().AddDays(-7).ToString("yyyy-MM-dd");
            txtDeri.Value = FiskalizimiEasyPos.Sot().ToString("yyyy-MM-dd");
            lblPaAktiv.Visible = !new clsNdermarrje(IdNdermarrje).Fiskalizimi;
            if (phKonfigurimi.Visible)
                ShfaqKonfigurimin();
        }

        // lista lexohet pas veprimeve te butonave, me gjendjen e re
        protected void Page_PreRender(object sender, EventArgs e)
        {
            if (Response.IsRequestBeingRedirected || !DbCore.mySessionObjects.ekzistonIdNdermarrje(Session))
                return;
            DateTime nga = Data(txtNga.Value, FiskalizimiEasyPos.Sot().AddDays(-7)), deri = Data(txtDeri.Value, FiskalizimiEasyPos.Sot());
            byte? statusi = byte.TryParse(cmbStatusi.Value, out byte s) ? s : (byte?)null;
            DataTable dt = FiskalizimiEasyPos.Lista(IdNdermarrje, statusi, nga <= deri ? nga : deri, nga <= deri ? deri : nga);
            rptDokumentet.DataSource = dt;
            rptDokumentet.DataBind();
            rptDokumentet.Visible = dt.Rows.Count > 0;
            lblBosh.Visible = dt.Rows.Count == 0;
        }

        private bool KaTeDrejte()
        {
            var teDrejta = new clsTeDrejtaRoli();
            teDrejta.merrTeDrejtaPerKeteKomponente(IdPerdoruesi, IdNdermarrje, DbCore.mySessionObjects.ktheIdVitNdermarrje(Session), "Shto_Ndermarrje.aspx");
            return teDrejta.DMod;
        }

        private void ShfaqKonfigurimin()
        {
            string mjedisi = FiskalizimiEasyPos.Mjedisi(IdNdermarrje);
            cmbMjedisi.SelectedValue = mjedisi ?? KredencialetEasyPos.Dev;
            txtToken.Attributes["placeholder"] = mjedisi != null ? "I ruajtur (shkruani për ta ndryshuar)" : "Ngjisni token-in";
            btnProvo.Visible = btnHiq.Visible = mjedisi != null;
            lblGjendja.InnerText = mjedisi == null ? "Pa token" : mjedisi == KredencialetEasyPos.Prod ? "Reale (prod)" : "Prova (dev)";
            lblGjendja.Attributes["class"] = "st " + (mjedisi == null ? "st3" : mjedisi == KredencialetEasyPos.Prod ? "st1" : "st0");
            var bankat = FiskalizimiEasyPos.Bankat(IdNdermarrje).Select(b => new
            {
                IDBANKA = b["IDBANKA"],
                EMERBANKA = b["EMERBANKA"],
                LLOGARIA = string.IsNullOrWhiteSpace(Convert.ToString(b["IBAN"])) ? b["NRLLOGARIBANKA"] : b["IBAN"],
                SWIFT = b["SWIFT"],
            }).ToList();
            phBankat.Visible = bankat.Count > 0;
            rptBankat.DataSource = bankat;
            rptBankat.DataBind();
        }

        protected void btnRuaj_Click(object sender, EventArgs e)
        {
            if (!KaTeDrejte())
                return;
            try
            {
                FiskalizimiEasyPos.RuajKonfigurimin(IdNdermarrje, cmbMjedisi.SelectedValue, txtToken.Text, IdPerdoruesi);
                ShfaqKonfigurimin();
                Provo("Token-i u ruajt. ");
            }
            catch (GabimFature ex)
            {
                Mesazh(ex.Message, false);
            }
        }

        protected void btnProvo_Click(object sender, EventArgs e)
        {
            if (KaTeDrejte())
                Provo("");
        }

        protected void btnHiq_Click(object sender, EventArgs e)
        {
            if (!KaTeDrejte())
                return;
            FiskalizimiEasyPos.FshiKonfigurimin(IdNdermarrje);
            ShfaqKonfigurimin();
            Mesazh("Token-i u hoq.", true);
        }

        private void Provo(string para)
        {
            try
            {
                List<KeyValuePair<string, string>> operatoret = FiskalizimiEasyPos.Provo(IdNdermarrje);
                Mesazh(para + "Lidhja me easyPOS funksionon. " + (operatoret.Count == 0 ? "Biznesi nuk ka ende operatorë te easyPOS."
                    : "Operatorët: " + string.Join(", ", operatoret.Select(o => o.Value + " (" + o.Key + ")"))), true);
            }
            catch (Exception ex) when (ex is GabimEasyPos || ex is GabimFature)
            {
                Mesazh(para + ex.Message, false);
            }
        }

        protected void rptBankat_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (!KaTeDrejte())
                return;
            try
            {
                FiskalizimiEasyPos.RuajSwift(IdNdermarrje, int.Parse((string)e.CommandArgument, CultureInfo.InvariantCulture), ((TextBox)e.Item.FindControl("txtSwift")).Text);
                Mesazh("Kodi SWIFT u ruajt.", true);
            }
            catch (GabimFature ex)
            {
                Mesazh(ex.Message, false);
            }
        }

        protected void rptDokumentet_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            RezultatiFiskal r = FiskalizimiEasyPos.Riprovo(IdNdermarrje, long.Parse((string)e.CommandArgument, CultureInfo.InvariantCulture), IdPerdoruesi);
            Mesazh(r.Mesazhi, r.Sukses);
        }

        private void Mesazh(string teksti, bool sukses)
        {
            lblMesazhi.InnerText = teksti;
            lblMesazhi.Attributes["class"] = sukses ? "mesazh mire" : "mesazh keq";
            lblMesazhi.Visible = true;
        }

        // ===================== Shfaqja e rreshtave =====================

        protected static string Lloji(object rreshti)
        {
            var r = (DataRowView)rreshti;
            string lloji;
            switch (Convert.ToString(r["LLOJI"]).Trim())
            {
                case FiskalizimiEasyPos.Balance: lloji = "Balanca e arkës"; break;
                case FiskalizimiEasyPos.Depozitim: lloji = "Depozitim në arkë"; break;
                case FiskalizimiEasyPos.Terheqje: lloji = "Tërheqje nga arka"; break;
                default: lloji = Convert.ToString(r["NIVELI"]).Trim() == "FB" ? "Autofaturë" : "Faturë shitjeje"; break;
            }
            return lloji + (Convert.ToString(r["MJEDISI"]) == KredencialetEasyPos.Dev ? " <span class=\"zbehur\">provë</span>" : "");
        }

        protected static string Dokumenti(object rreshti)
        {
            var r = (DataRowView)rreshti;
            if (r["NRDOK"] == DBNull.Value)
                return "";
            string lloji = Convert.ToString(r["NIVELI"]).Trim() == "FB" ? "blerje" : "shitje";
            return "<a href=\"Shto_RegjistrimDokumentash.aspx?shitje_blerje=" + lloji + "&amp;id=" + Convert.ToInt32(r["IDDOKUMENTI"]).ToString(CultureInfo.InvariantCulture)
                + "&amp;shtim_modifikim=modifikim\">" + H(r["NRDOK"]) + "</a>";
        }

        protected static string NrFiskal(object rreshti)
        {
            var r = (DataRowView)rreshti;
            string nr = H(r["NRFISKAL"]), linku = Convert.ToString(r["LINKU"]);
            if (!linku.StartsWith("https://", StringComparison.OrdinalIgnoreCase))
                return nr;
            return "<a target=\"_blank\" rel=\"noopener\" href=\"" + HttpUtility.HtmlAttributeEncode(linku) + "\">" + (nr == "" ? "Verifiko" : nr) + "</a>";
        }

        protected static string Statusi(object rreshti)
        {
            var r = (DataRowView)rreshti;
            string[] emrat = { "Në pritje", "Fiskalizuar", "Refuzuar", "Pret EIC-in" };
            int[] ngjyrat = { 0, 1, 2, 4 };
            int s = Convert.ToInt32(r["STATUSI"]);
            string gabimi = H(r["GABIMI"]);
            return "<span class=\"st st" + ngjyrat[s] + "\">" + emrat[s] + "</span>"
                + (gabimi == "" ? "" : "<div class=\"" + (s == 2 ? "gabimi" : "zbehur") + "\">" + gabimi + "</div>");
        }

        protected static bool Riprovohet(object rreshti)
        {
            var r = (DataRowView)rreshti;
            int s = Convert.ToInt32(r["STATUSI"]);
            return s == (int)StatusiFiskal.NePritje || s == (int)StatusiFiskal.PretEic
                || (s == (int)StatusiFiskal.Refuzuar && Convert.ToString(r["LLOJI"]).Trim() == FiskalizimiEasyPos.Fature);
        }

        private static string H(object v) => HttpUtility.HtmlEncode(Convert.ToString(v));

        private static DateTime Data(string s, DateTime parazgjedhje) =>
            DateTime.TryParseExact(s, "yyyy-MM-dd", CultureInfo.InvariantCulture, DateTimeStyles.None, out DateTime d) ? d : parazgjedhje;
    }
}
