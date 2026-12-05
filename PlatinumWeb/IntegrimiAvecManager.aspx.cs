using System;
using System.Web;
using DbCore.IMBUtils.DataBase;
using DbCore.IMBUtils.Licencimi;

namespace PlatinumWeb
{
    /// <summary>
    /// Gjendja e integrimit me Avec Manager (te dhenat baze ne Firebase) per ndermarrjen ku ka hyre perdoruesi, dhe sync i plote me
    /// kerkese. Lidhja konfigurohet ne Manager (Data Source); kjo faqe vetem e tregon. Shiko IntegrimiManager ne AlphaWebCommon.
    /// </summary>
    public partial class IntegrimiAvecManager : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!DbCore.mySessionObjects.isLogedIn(Session))
            {
                DbCore.clsFunksione.logout(Session, true, "FaqePaautorizuar");
                return;
            }
            if (!DbCore.mySessionObjects.ekzistonIdNdermarrje(Session))
            {
                Response.Redirect("Login_Ndermarrje.aspx?id=" + DbCore.mySessionObjects.ktheIdPerdoruesi(Session));
                return;
            }
            Shfaq();
        }

        protected void btnSyncPlote_Click(object sender, EventArgs e)
        {
            if (global::DbCore.IMBUtils.Licencimi.IntegrimiManager.ArsyejaPaQasje(EmriLidhjes, DbCore.mySessionObjects.merrIdNdermarrjeSesioni(Session)) != null)
            {
                Shfaq();
                return;
            }
            try
            {
                global::DbCore.IMBUtils.Licencimi.IntegrimiManager.KerkoSyncPlote(EmriLidhjes, DbCore.mySessionObjects.merrIdNdermarrjeSesioni(Session));
                lblVeprimi.InnerText = "Sinkronizimi i plotë u kërkua dhe nis brenda pak sekondash.";
            }
            catch (Exception ex)
            {
                lblVeprimi.InnerText = "Sinkronizimi nuk u kërkua: " + ex.Message;
            }
            Shfaq();
        }

        private string EmriLidhjes => MyConnectionsManager.GetSelectedConNameServer(Session.SessionID);

        private void Shfaq()
        {
            // AVEC OPERATIONS hapet vetem per ndermarrjen e lidhur me POS-in; per te tjerat shpjegohet pse
            var paQasje = global::DbCore.IMBUtils.Licencimi.IntegrimiManager.ArsyejaPaQasje(EmriLidhjes, DbCore.mySessionObjects.merrIdNdermarrjeSesioni(Session));
            if (paQasje != null)
            {
                phFaqja.Visible = false;
                phPaQasje.Visible = true;
                lblPaQasjeTitull.InnerText = paQasje.Value.Titulli;
                lblPaQasje.InnerText = paQasje.Value.Arsyeja;
                return;
            }
            GjendjaIntegrimit gj = global::DbCore.IMBUtils.Licencimi.IntegrimiManager.MerrGjendjen(EmriLidhjes, DbCore.mySessionObjects.merrIdNdermarrjeSesioni(Session));
            phAktiv.Visible = gj.Aktiv;
            phJoAktiv.Visible = !gj.Aktiv || gj.MungonInfrastruktura;
            phVeprime.Visible = gj.Aktiv && !gj.MungonInfrastruktura;

            if (!gj.Aktiv)
            {
                Gjendja("Jo aktiv", "g-jo");
                lblJoAktiv.InnerText = gj.IdKompanie == null
                    ? "Kjo kompani nuk sinkronizohet me AVEC POS."
                    : string.IsNullOrEmpty(gj.KodiNeManager)
                        ? $"Për kompaninë \"{gj.EmriKompanise}\" nuk është zgjedhur ende ndërmarrja që sinkronizohet."
                        : $"Për kompaninë \"{gj.EmriKompanise}\" sinkronizohet ndërmarrja me kod \"{gj.KodiNeManager}\", jo kjo.";
                return;
            }

            lblKompania.InnerText = gj.EmriKompanise;
            if (gj.MungonInfrastruktura)
            {
                Gjendja("Aktiv, pa dërgim", "g-gabim");
                lblJoAktiv.InnerText = "Databaza nuk është përgatitur ende për integrimin (skripti 19-integrimi-firebase.sql).";
                return;
            }

            if (gj.PauzuarNgaManager)
                Gjendja("Pauzuar", "g-pauze");
            else if (!string.IsNullOrEmpty(gj.Gabimi))
                Gjendja("Aktiv, me gabim", "g-gabim");
            else
                Gjendja("Aktiv", "g-aktiv");

            lblSyncPlote.InnerText = gj.KerkohetPlote ? "Në pritje" : Data(gj.SyncPlote);
            lblSyncFundit.InnerText = Data(gj.SyncFundit);
            lblNePritje.InnerText = gj.KerkohetPlote || gj.KaNdryshimeNePritje ? "Po" : "Jo";
            lblGabimi.InnerHtml = string.IsNullOrEmpty(gj.Gabimi)
                ? "—"
                : "<span class=\"gabimi\">" + HttpUtility.HtmlEncode(gj.Gabimi) + (gj.DtGabimi.HasValue ? " (" + gj.DtGabimi.Value.ToString("dd/MM/yyyy HH:mm:ss") + ")" : "") + "</span>";
            btnSyncPlote.Enabled = !gj.KerkohetPlote;
            ShfaqEntitetet(gj);

            // rifresko vete kur ka pune ne pritje
            if (gj.KerkohetPlote || gj.KaNdryshimeNePritje)
                trupi.Attributes["data-rifresko"] = "4000";
        }

        /// <summary>Nje rresht per entitet: tik jeshil me daten e sinkronizimit te fundit, ose kryq i kuq me arsyen e gabimit.</summary>
        private void ShfaqEntitetet(GjendjaIntegrimit gj)
        {
            if (gj.Entitetet.Count == 0)
                return;
            phEntitetet.Visible = true;
            var sb = new System.Text.StringBuilder();
            foreach (GjendjaEntitetit e in gj.Entitetet)
            {
                bool gabim = e.Aktiv && !string.IsNullOrEmpty(e.Gabimi);
                string ikona = !e.Aktiv ? "<span class=\"ikona pritje\" title=\"Nuk dërgohet\">&#8211;</span>"
                    : gabim ? "<span class=\"ikona gabim\" title=\"Gabim\">&#10007;</span>"
                    : e.SyncFundit.HasValue ? "<span class=\"ikona ok\" title=\"Sinkronizuar\">&#10003;</span>"
                    : "<span class=\"ikona pritje\" title=\"Në pritje\">&#8226;</span>";
                string koha = e.Aktiv ? "Sync i fundit: " + Data(e.SyncFundit) : "Nuk dërgohet (konfigurimi i licencës)";
                sb.Append("<div class=\"entiteti\">").Append(ikona)
                  .Append("<span class=\"emri\">").Append(HttpUtility.HtmlEncode(e.Emri))
                  .Append("<small>").Append(e.Dokumente.ToString("N0", System.Globalization.CultureInfo.GetCultureInfo("sq-AL"))).Append(" në POS</small></span>")
                  .Append("<span class=\"koha\">").Append(koha).Append("</span>");
                if (gabim)
                    sb.Append("<span class=\"arsyeja\">").Append(HttpUtility.HtmlEncode(e.Gabimi))
                      .Append(e.DtGabimi.HasValue ? " (" + e.DtGabimi.Value.ToString("dd/MM/yyyy HH:mm:ss") + ")" : "").Append("</span>");
                sb.Append("</div>");
            }
            litEntitetet.Text = sb.ToString();
        }

        private void Gjendja(string teksti, string klasa)
        {
            lblGjendja.InnerText = teksti;
            lblGjendja.Attributes["class"] = "gjendja " + klasa;
        }

        private static string Data(DateTime? d) => d.HasValue ? d.Value.ToString("dd/MM/yyyy HH:mm:ss") : "—";
    }
}
