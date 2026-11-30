using System;
using System.Collections.Generic;
using System.Web.Configuration;

namespace PlatinumWeb
{
    /// <summary>
    /// Faqet e Avec Manager (aplikacioni web ne Firebase) brenda AVEC Accounting, te karta AVEC OPERATIONS. Hyrja ne Manager behet
    /// brenda kornizes me llogarine e Manager (nje here; Firebase e mban te kycur). Adresa: appSettings AvecManagerUrl.
    /// </summary>
    public partial class AvecManager : System.Web.UI.Page
    {
        private const string AdresaParazgjedhur = "https://poss-66570.web.app";

        // ?faqe= -> rruga ne Manager dhe titulli
        private static readonly Dictionary<string, string> Faqet = new Dictionary<string, string>(StringComparer.OrdinalIgnoreCase)
        {
            ["company-config"] = "Konfigurimi i kompanisë",
            ["users"] = "Përdoruesit",
            ["erp-config"] = "Burimi i të dhënave",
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
            string rruga = Faqet.ContainsKey(faqe) ? "/#/" + faqe.ToLowerInvariant() : "/";
            lblFaqja.InnerText = Faqet.TryGetValue(faqe, out string titulli) ? titulli : "";

            string adresa = (WebConfigurationManager.AppSettings["AvecManagerUrl"] ?? "").Trim().TrimEnd('/');
            if (adresa.Length == 0)
                adresa = AdresaParazgjedhur;
            frmManager.Attributes["src"] = adresa + rruga;
            lnkDritare.HRef = adresa + rruga;
        }
    }
}
