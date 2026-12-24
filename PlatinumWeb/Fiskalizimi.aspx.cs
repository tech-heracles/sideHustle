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
    /// Fiskalizimi me easyPOS i ndermarrjes: token-i dhe mjedisi (dev/prod) per cdo dege administrative, SWIFT-i i bankave dhe
    /// dokumentet e derguara me gjendjen e tyre. Konfigurimin e ndryshon kush ka te drejten "modifikim" te deget administrative.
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
            teDrejta.merrTeDrejtaPerKeteKomponente(IdPerdoruesi, IdNdermarrje, DbCore.mySessionObjects.ktheIdVitNdermarrje(Session), "Shto_DegeAdministrative.aspx");
            return teDrejta.DMod;
        }

        private void ShfaqKonfigurimin()
        {
            rptDeget.DataSource = FiskalizimiEasyPos.Deget(IdNdermarrje);
            rptDeget.DataBind();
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

        protected void rptDeget_ItemDataBound(object sender, RepeaterItemEventArgs e)
        {
            if (e.Item.DataItem is KonfigurimiDeges k)
            {
                ((DropDownList)e.Item.FindControl("cmbMjedisi")).SelectedValue = k.Mjedisi ?? KredencialetEasyPos.Dev;
                ((TextBox)e.Item.FindControl("txtToken")).Attributes["placeholder"] = k.KaToken ? "I ruajtur (shkruani për ta ndryshuar)" : "Ngjisni token-in";
            }
        }

        protected void rptDeget_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (!KaTeDrejte())
                return;
            int idDege = int.Parse((string)e.CommandArgument, CultureInfo.InvariantCulture);
            try
            {
                switch (e.CommandName)
                {
                    case "ruaj":
                        FiskalizimiEasyPos.RuajKonfigurimin(IdNdermarrje, idDege, ((DropDownList)e.Item.FindControl("cmbMjedisi")).SelectedValue,
                            ((TextBox)e.Item.FindControl("txtToken")).Text, IdPerdoruesi);
                        ShfaqKonfigurimin();
                        Provo(idDege, "Token-i u ruajt. ");
                        break;
                    case "provo":
                        Provo(idDege, "");
                        break;
                    case "hiq":
                        FiskalizimiEasyPos.FshiKonfigurimin(IdNdermarrje, idDege);
                        ShfaqKonfigurimin();
                        Mesazh("Token-i u hoq.", true);
                        break;
                }
            }
            catch (GabimFature ex)
            {
                Mesazh(ex.Message, false);
            }
        }

        private void Provo(int idDege, string para)
        {
            try
            {
                List<KeyValuePair<string, string>> operatoret = FiskalizimiEasyPos.Provo(IdNdermarrje, idDege);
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

        protected static string GjendjaTokenit(object rreshti)
        {
            var k = (KonfigurimiDeges)rreshti;
            return !k.KaToken ? "<span class=\"st st3\">Pa token</span>"
                : k.Mjedisi == KredencialetEasyPos.Prod ? "<span class=\"st st1\">Reale (prod)</span>" : "<span class=\"st st0\">Prova (dev)</span>";
        }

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
