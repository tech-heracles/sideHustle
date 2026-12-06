using System;
using System.Data;
using System.Data.SqlClient;
using System.Globalization;
using System.Linq;
using System.Text;
using System.Web;
using AlphaWeb.Infrastructure.Data.AdoNet;
using DbCore.IMBUtils.DataBase;
using DbCore.IMBUtils.Licencimi;

namespace PlatinumWeb
{
    /// <summary>
    /// Shitjet e AVEC POS qe regjistrohen si FSHmag ne ndermarrjen ku ka hyre perdoruesi: lista sipas statusit/dates, gabimet dhe Riprovo.
    /// Regjistrimi behet nga agjenti DbCore.Integrimi.ShitjetPos; kjo faqe vetem e tregon radhen T_POS_SHITJE.
    /// </summary>
    public partial class ShitjetPos : System.Web.UI.Page
    {
        private static readonly TimeZoneInfo ZonaShqiperi = MerrZonen();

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
            if (!IsPostBack)
            {
                DateTime sot = Sot();
                txtNga.Value = sot.AddDays(-7).ToString("yyyy-MM-dd");
                txtDeri.Value = sot.ToString("yyyy-MM-dd");
                string r = Request.QueryString["riprovo"];
                if (!string.IsNullOrEmpty(r) && long.TryParse(r, NumberStyles.Integer, CultureInfo.InvariantCulture, out long id))
                    RiprovoTe(new[] { id });
                string st = Request.QueryString["statusi"];
                if (!string.IsNullOrEmpty(st)) cmbStatusi.Value = st;
            }
            Shfaq();
        }

        protected void btnKerko_Click(object sender, EventArgs e) { }

        protected void btnRiprovoTeGjitha_Click(object sender, EventArgs e) => RiprovoTe(null);

        private void RiprovoTe(long[] idet)
        {
            string kodi = KodiNdermarrjes();
            if (kodi == null) return;
            try
            {
                int n = DbCore.Integrimi.ShitjetPos.Riprovo(EmriLidhjes, kodi, idet);
                Mesazh(n == 0 ? "Nuk ka shitje me gabim për t'u riprovuar." : $"{n} shitje u kthyen në pritje dhe riprovohen brenda pak sekondash.");
            }
            catch (Exception ex)
            {
                Mesazh("Riprovimi nuk u krye: " + ex.Message);
            }
        }

        private string EmriLidhjes => MyConnectionsManager.GetSelectedConNameServer(Session.SessionID);

        private string kodiNd;
        private string KodiNdermarrjes()
        {
            if (kodiNd != null) return kodiNd;
            using (var db = new SqlConnection(ConnectionStringsManager.Instance.GetConnectionString(EmriLidhjes)))
            using (var cmd = new SqlCommand("SELECT LTRIM(RTRIM(NDERMARJEKODI)) FROM dbo.T_NDERMARJE WHERE IDNDERMARJE = @id", db))
            {
                cmd.Parameters.AddWithValue("@id", DbCore.mySessionObjects.merrIdNdermarrjeSesioni(Session));
                db.Open();
                kodiNd = cmd.ExecuteScalar() as string;
                return kodiNd;
            }
        }

        /// <summary>A ka nje integrim aktiv me shitje qe i dergon kesaj ndermarrjeje (ne licencen e kesaj databaze)?</summary>
        private bool KaIntegrimShitjesh(string kodi)
        {
            string emri = EmriLidhjes ?? "";
            return LicencatAvec.Integrimet().Any(i => i.KaShitjeOseBlerje
                && string.Equals(LicencaAvec.PrefiksiLidhjes + i.IdLicence, emri, StringComparison.Ordinal)
                && ((i.Shitjet != null && i.Shitjet.Aktiv && (i.Shitjet.Targetet ?? new System.Collections.Generic.List<IntegrimPos.Target>())
                        .Any(t => string.Equals((t.KodiNdermarrjes ?? "").Trim(), kodi, StringComparison.OrdinalIgnoreCase)))
                    || (i.Blerjet != null && i.Blerjet.Aktiv && i.Blerjet.Destinacionet.Any(t => string.Equals(t.KodiNdermarrjes.Trim(), kodi, StringComparison.OrdinalIgnoreCase)))));
        }

        private void Mesazh(string teksti)
        {
            lblMesazhi.InnerText = teksti;
            lblMesazhi.Visible = true;
        }

        private void Shfaq()
        {
            string kodi = KodiNdermarrjes();
            DateTime nga = Data(txtNga.Value, Sot().AddDays(-7));
            DateTime deri = Data(txtDeri.Value, Sot());
            if (deri < nga) { var x = nga; nga = deri; deri = x; }

            DataTable teGjitha = kodi == null ? new DataTable() : DbCore.Integrimi.ShitjetPos.Lista(EmriLidhjes, kodi, null, nga, deri);
            if (kodi == null || (teGjitha.Rows.Count == 0 && !KaIntegrimShitjesh(kodi)))
            {
                phFaqja.Visible = false;
                phPaQasje.Visible = true;
                lblPaQasjeTitull.InnerText = "Shitjet nga POS nuk janë aktive për këtë ndërmarrje";
                lblPaQasje.InnerText = "Asnjë kompani e AVEC POS nuk i dërgon shitjet kësaj ndërmarrjeje. Dërgimi i shitjeve aktivizohet te konfigurimi i licencës (integrimet).";
                return;
            }

            int Numri(params int[] st) => teGjitha.Rows.Count == 0 ? 0 : teGjitha.AsEnumerable().Count(r => st.Contains(Convert.ToInt32(r["STATUSI"])));
            lblNePritje.InnerText = Numri(0, 4).ToString(CultureInfo.InvariantCulture);
            lblRegjistruar.InnerText = Numri(1).ToString(CultureInfo.InvariantCulture);
            lblGabime.InnerText = Numri(2).ToString(CultureInfo.InvariantCulture);
            lblAnashkaluar.InnerText = Numri(3).ToString(CultureInfo.InvariantCulture);
            btnRiprovoTeGjitha.Visible = Numri(2) > 0;

            int? statusi = int.TryParse(cmbStatusi.Value, out int s) ? s : (int?)null;
            var rreshtat = teGjitha.Rows.Count == 0 ? Enumerable.Empty<DataRow>() : teGjitha.AsEnumerable().Where(r => statusi == null || Convert.ToInt32(r["STATUSI"]) == statusi);
            litTabela.Text = Tabela(rreshtat.Take(1000).ToList(), statusi);
        }

        private static string Tabela(System.Collections.Generic.List<DataRow> rreshtat, int? statusi)
        {
            if (rreshtat.Count == 0)
                return "<div class=\"bosh\">Nuk ka shitje për filtrat e zgjedhur.</div>";
            var sb = new StringBuilder();
            sb.Append("<table><thead><tr><th>Data</th><th>Lloji</th><th>Nr. fiskal / blerjes</th><th>Klienti / furnitori</th><th>Operatori</th><th style=\"text-align:right\">Totali</th><th>Statusi</th><th>Dokumenti</th><th></th></tr></thead><tbody>");
            foreach (DataRow r in rreshtat)
            {
                int st = Convert.ToInt32(r["STATUSI"]);
                string kodLloji = Convert.ToString(r["LLOJI"]);
                bool blerje = kodLloji == "purchase" || kodLloji == "pcancel";
                string lloji = kodLloji == "return" ? "Kthim" : kodLloji == "purchase" ? "Blerje" : kodLloji == "pcancel" ? "Anulim blerjeje" : "Shitje";
                if (Convert.ToString(r["MENYRA"]) == "daily") lloji += " (ditore)";
                bool fiskale = r["FISKALE"] != DBNull.Value && Convert.ToBoolean(r["FISKALE"]);
                sb.Append("<tr>");
                sb.Append("<td>").Append(H(r["DTSHITJES"] == DBNull.Value ? "" : Convert.ToDateTime(r["DTSHITJES"]).ToString("dd.MM.yyyy HH:mm"))).Append("</td>");
                sb.Append("<td>").Append(H(lloji)).Append("</td>");
                // blerjet: numri i blerjes (BL-...) dhe nese eshte fiskale
                sb.Append("<td>").Append(blerje
                    ? H(Convert.ToString(r["NRFISKAL"])) + (fiskale ? "" : " <span class=\"zbehur\">jo fiskale</span>")
                    : fiskale ? H(Convert.ToString(r["NRFISKAL"])) : "<span class=\"zbehur\">jo fiskale</span>").Append("</td>");
                sb.Append("<td>").Append(H(Convert.ToString(r["KLIENTI"]))).Append("</td>");
                sb.Append("<td>").Append(H(Convert.ToString(r["OPERATORI"]))).Append("</td>");
                sb.Append("<td class=\"nr\">").Append(r["TOTALI"] == DBNull.Value ? "" : Convert.ToDecimal(r["TOTALI"]).ToString("#,##0.00", CultureInfo.InvariantCulture)).Append("</td>");
                sb.Append("<td><span class=\"st st").Append(st).Append("\">").Append(H(EmriStatusit(st))).Append("</span>");
                if (st == 2)
                {
                    sb.Append("<div class=\"gabimi\">").Append(H(Convert.ToString(r["GABIMI"]))).Append("</div>");
                    int prova = r["PROVA"] == DBNull.Value ? 0 : Convert.ToInt32(r["PROVA"]);
                    if (prova > 0) sb.Append("<div class=\"zbehur\">Prova: ").Append(prova).Append("</div>");
                }
                else if (st == 0 && r["GABIMI"] != DBNull.Value && Convert.ToString(r["GABIMI"]) != "")
                    sb.Append("<div class=\"zbehur\">").Append(H(Convert.ToString(r["GABIMI"]))).Append("</div>");
                else if (st == 3)
                    sb.Append("<div class=\"zbehur\">").Append(H(Convert.ToString(r["GABIMI"]))).Append("</div>");
                sb.Append("</td><td>");
                if (st == 1 && r["IDKOKASHITJE"] != DBNull.Value)
                    sb.Append("<a href=\"Shto_RegjistrimDokumentash.aspx?shitje_blerje=shitje&amp;id=")
                      .Append(Convert.ToDecimal(r["IDKOKASHITJE"]).ToString("0", CultureInfo.InvariantCulture))
                      .Append("&amp;shtim_modifikim=modifikim\"><i class=\"fa fa-file-text-o\"></i> ")
                      .Append(H(Convert.ToString(r["NRDOK"]))).Append("</a>");
                sb.Append("</td><td>");
                if (st == 2)
                    sb.Append("<a class=\"btn-dyte btn-vogel\" href=\"ShitjetPos.aspx?riprovo=").Append(Convert.ToInt64(r["ID"]).ToString(CultureInfo.InvariantCulture))
                      .Append(statusi == null ? "" : "&amp;statusi=" + statusi.Value.ToString(CultureInfo.InvariantCulture)).Append("\">Riprovo</a>");
                sb.Append("</td></tr>");
            }
            sb.Append("</tbody></table>");
            return sb.ToString();
        }

        private static string EmriStatusit(int st)
        {
            switch (st)
            {
                case 0: return "Në pritje";
                case 1: return "Regjistruar";
                case 2: return "Gabim";
                case 3: return "Anashkaluar";
                case 4: return "Pret mbylljen e ditës";
                default: return st.ToString(CultureInfo.InvariantCulture);
            }
        }

        private static string H(string s) => HttpUtility.HtmlEncode(s ?? "");

        private static DateTime Data(string s, DateTime parazgjedhje) =>
            DateTime.TryParseExact(s, "yyyy-MM-dd", CultureInfo.InvariantCulture, DateTimeStyles.None, out DateTime d) ? d : parazgjedhje;

        private static DateTime Sot() => TimeZoneInfo.ConvertTimeFromUtc(DateTime.UtcNow, ZonaShqiperi).Date;

        private static TimeZoneInfo MerrZonen()
        {
            try { return TimeZoneInfo.FindSystemTimeZoneById("Central Europe Standard Time"); }
            catch { return TimeZoneInfo.Local; }
        }
    }
}
