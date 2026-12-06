using System;
using System.Collections.Generic;
using System.Text;
using System.Web;
using System.Web.Configuration;
using DbCore.IMBUtils.Licencimi;

namespace PlatinumWeb
{
    /// <summary>
    /// Faqet e POS-it (aplikacioni web Avec Manager ne Firebase) brenda AVEC Accounting, te AVEC OPERATIONS. Hyrja behet
    /// automatikisht: avecManagerSession jep nje custom token qe faqja e Manager e perdor me ?avecToken= (pa ekran hyrjeje).
    /// Adresa: appSettings AvecManagerUrl.
    /// </summary>
    public partial class AvecManager : System.Web.UI.Page
    {
        private const string AdresaParazgjedhur = "https://poss-66570.web.app";

        // ?faqe= -> rruga ne Manager dhe titulli
        private static readonly Dictionary<string, string> Faqet = new Dictionary<string, string>(StringComparer.OrdinalIgnoreCase)
        {
            ["company-config"] = "Konfigurimi i kompanisë",
            ["users"] = "Përdoruesit",
            ["business-units"] = "Njësitë e biznesit",
            ["master-data"] = "Të dhënat bazë",
            ["documents"] = "Dokumentet",
            ["reports"] = "Raportet",
            ["audit"] = "Auditimi",
        };

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!DbCore.mySessionObjects.isLogedIn(Session))
            {
                DbCore.clsFunksione.logout(Session, true, "FaqePaautorizuar");
                return;
            }
            string faqe = Request.QueryString["faqe"] ?? "";
            if (!DbCore.mySessionObjects.ekzistonIdNdermarrje(Session))
            {
                Response.Redirect("Login_Ndermarrje.aspx?id=" + DbCore.mySessionObjects.ktheIdPerdoruesi(Session));
                return;
            }
            if (!Faqet.ContainsKey(faqe))
                faqe = "business-units";
            lblFaqja.InnerText = Faqet[faqe];

            string adresa = (WebConfigurationManager.AppSettings["AvecManagerUrl"] ?? "").Trim().TrimEnd('/');
            if (adresa.Length == 0)
                adresa = AdresaParazgjedhur;

            // vetem ndermarrjet e lidhura me POS-in (te dhena baze ose shitje); per te tjerat shpjegohet pse faqja nuk hapet
            string lidhja = global::DbCore.IMBUtils.DataBase.MyConnectionsManager.GetSelectedConNameServer(Session.SessionID);
            decimal idNderm = DbCore.mySessionObjects.merrIdNdermarrjeSesioni(Session);
            var paQasje = IntegrimiManager.ArsyejaPaQasje(lidhja, idNderm);
            if (paQasje != null)
            {
                frmManager.Visible = false;
                divGabim.Visible = true;
                lblGabimTitull.InnerText = paQasje.Value.Titulli;
                lblGabim.InnerText = paQasje.Value.Arsyeja;
                return;
            }

            // ndermarrja mund te jete e lidhur me disa kompani POS: zgjedhja ne krye te faqes
            string idKompanie = null;
            try
            {
                List<KompaniPos> kompanite = IntegrimiManager.KompaniteENdermarrjes(lidhja, idNderm);
                KompaniPos zgjedhur = KompaniaEZgjedhur(this, kompanite);
                idKompanie = zgjedhur?.IdKompanie;
                litKompanite.Text = Nderruesi(kompanite, zgjedhur, "AvecManager.aspx?faqe=" + Uri.EscapeDataString(faqe) + "&pos=");
            }
            catch (Exception ex)
            {
                NLog.LogManager.GetCurrentClassLogger().Warn(ex, "AVEC OPERATIONS: kompanite POS te ndermarrjes nuk u lexuan");
            }

            string tokeni;
            try
            {
                tokeni = IntegrimiManager.MerrTokeninPos(lidhja, idNderm, idKompanie);
            }
            catch (Exception ex)
            {
                // mesazhi nuk permban token (vetem statusin); tokeni nuk logohet kurre
                NLog.LogManager.GetCurrentClassLogger().Warn("AVEC OPERATIONS: hyrja automatike ne POS deshtoi: " + ex.Message);
                frmManager.Visible = false;
                divGabim.Visible = true;
                if (ex is global::DbCore.IMBUtils.Licencimi.LicencaOperationsException)
                    lblGabim.InnerText = ex.Message;
                return;
            }
            frmManager.Attributes["src"] = adresa + "/#/" + faqe.ToLowerInvariant() + "?avecToken=" + Uri.EscapeDataString(tokeni);
        }

        private const string CelesiKompanise = "AvecPosKompania";

        /// <summary>Kompania POS e zgjedhur: ?pos=, pastaj ajo e fundit e sesionit, perndryshe e para e listes.</summary>
        internal static KompaniPos KompaniaEZgjedhur(System.Web.UI.Page faqja, List<KompaniPos> lista)
        {
            string kerkuar = faqja.Request.QueryString["pos"];
            if (string.IsNullOrEmpty(kerkuar))
                kerkuar = faqja.Session[CelesiKompanise] as string;
            KompaniPos k = IntegrimiManager.ZgjidhKompanine(lista, kerkuar);
            if (k != null)
                faqja.Session[CelesiKompanise] = k.IdKompanie;
            return k;
        }

        /// <summary>Zgjedhja e kompanise POS kur ndermarrja eshte e lidhur me me shume se nje (bosh per nje kompani).</summary>
        internal static string Nderruesi(List<KompaniPos> lista, KompaniPos zgjedhur, string urlPerKompani)
        {
            if (lista.Count < 2)
                return "";
            var sb = new StringBuilder("<label class=\"pos-zgjedhja\">Kompania POS <select onchange=\"location.href=")
                .Append(HttpUtility.HtmlAttributeEncode(HttpUtility.JavaScriptStringEncode(urlPerKompani, true)))
                .Append("+encodeURIComponent(this.value)\">");
            foreach (KompaniPos k in lista)
            {
                string shenim = k.TeDhenat == null ? " (merr vetëm shitjet)" : !k.Shitjet ? "" : " (të dhëna bazë + shitje)";
                sb.Append("<option value=\"").Append(HttpUtility.HtmlAttributeEncode(k.IdKompanie)).Append('"')
                  .Append(k == zgjedhur ? " selected" : "").Append('>')
                  .Append(HttpUtility.HtmlEncode((k.Emri ?? k.IdKompanie) + shenim)).Append("</option>");
            }
            return sb.Append("</select></label>").ToString();
        }
    }
}
