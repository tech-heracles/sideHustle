using System;
using System.Collections.Generic;
using System.Web.Configuration;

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

            // vetem ndermarrja e lidhur me POS-in (Data Source); per te tjerat shpjegohet pse faqja nuk hapet
            string lidhja = global::DbCore.IMBUtils.DataBase.MyConnectionsManager.GetSelectedConNameServer(Session.SessionID);
            var paQasje = global::DbCore.IMBUtils.Licencimi.IntegrimiManager.ArsyejaPaQasje(lidhja, DbCore.mySessionObjects.merrIdNdermarrjeSesioni(Session));
            if (paQasje != null)
            {
                frmManager.Visible = false;
                divGabim.Visible = true;
                lblGabimTitull.InnerText = paQasje.Value.Titulli;
                lblGabim.InnerText = paQasje.Value.Arsyeja;
                return;
            }

            string tokeni;
            try
            {
                tokeni = global::DbCore.IMBUtils.Licencimi.IntegrimiManager.MerrTokeninPos(lidhja, DbCore.mySessionObjects.merrIdNdermarrjeSesioni(Session));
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
    }
}
