using System;
using System.Collections.Generic;
using System.Data;
using System.Globalization;
using System.Linq;
using System.Web;
using System.Web.UI.WebControls;
using DbCore.DbAdmin;
using DbCore.DbInventari;

namespace PlatinumWeb
{
    /// <summary>
    /// Ndryshimi ne mase i nivelit te TVSH-se te artikujve, me kthim mbrapsht. E perdor kush ka te drejten "modifikim" te artikujt;
    /// kur ndryshojne edhe cmime, duhet edhe ajo e cmimeve te shitjes (si te formulari i artikullit). Logjika: DbCore NdryshimTvsh.
    /// </summary>
    public partial class NdryshimTvshFaqe : System.Web.UI.Page
    {
        public const string KomponentjaArtikujt = "Shto_Artikull.aspx?llojiart=afatshkurter";

        private int IdNdermarrje => DbCore.mySessionObjects.merrIdNdermarrjeSesioni(Session);
        private int IdPerdoruesi => DbCore.mySessionObjects.ktheIdPerdoruesi(Session);

        private int Faqja
        {
            get => (int?)ViewState["faqja"] ?? 1;
            set => ViewState["faqja"] = value;
        }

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
            if (!KaTeDrejte(KomponentjaArtikujt))
            {
                phFaqja.Visible = false;
                Mesazh("Nuk keni të drejtë të modifikoni artikujt.", false);
                return;
            }
            // ndermarrja u ndryshua ne nje skede tjeter: filtrat dhe zgjedhja e vjeter nuk vlejne
            if (IsPostBack && (int?)ViewState["ndermarrja"] != IdNdermarrje)
            {
                Response.Redirect("NdryshimTvsh.aspx");
                return;
            }
            if (IsPostBack)
                return;
            ViewState["ndermarrja"] = IdNdermarrje;
            MbushNivelet(null, null);
            MbushGrupin(cmbGrupi1, 1);
            etGrupi2.Visible = MbushGrupin(cmbGrupi2, 2);
            etGrupi3.Visible = MbushGrupin(cmbGrupi3, 3);
        }

        // lista lexohet pas veprimeve te butonave, me gjendjen e re
        protected void Page_PreRender(object sender, EventArgs e)
        {
            if (Response.IsRequestBeingRedirected || !phFaqja.Visible || !DbCore.mySessionObjects.ekzistonIdNdermarrje(Session))
                return;
            int gjithsej = 0;
            DataTable dt = new DataTable();
            if (cmbNga.Items.Count > 0)
            {
                dt = NdryshimTvsh.Lista(Zgjedhja(false), Faqja, out gjithsej);
                if (dt.Rows.Count == 0 && gjithsej > 0)
                    dt = NdryshimTvsh.Lista(Zgjedhja(false), Faqja = 1, out gjithsej);
            }
            int faqe = Math.Max(1, (gjithsej + NdryshimTvsh.ArtikujPerFaqe - 1) / NdryshimTvsh.ArtikujPerFaqe);
            rptArtikujt.DataSource = dt;
            rptArtikujt.DataBind();
            rptArtikujt.Visible = shiriti.Visible = gjithsej > 0;
            lblBosh.Visible = gjithsej == 0;
            lblTeGjithe.InnerText = gjithsej == 1 ? "Zgjidh të vetmin artikull" : "Zgjidh të gjithë (" + Numer(gjithsej) + ") sipas filtrit";
            lblFaqja.InnerText = "Faqja " + Numer(Faqja) + " nga " + Numer(faqe);
            btnPara.Visible = btnPas.Visible = lblFaqja.Visible = faqe > 1;
            btnPara.Enabled = Faqja > 1;
            btnPas.Enabled = Faqja < faqe;

            int nga = Id(cmbNga) ?? 0;
            lblNdermarrja.Visible = nga != 0 && NdryshimTvsh.NiveliNdermarrjes(IdNdermarrje) == nga;
            int kliente = nga == 0 ? 0 : NdryshimTvsh.KlienteMeNivel(IdNdermarrje, nga);
            lblKlientet.Visible = kliente > 0;
            lblKlientet.InnerText = Numer(kliente) + (kliente == 1 ? " klient ose furnitor e ka" : " klientë ose furnitorë e kanë") + " këtë nivel si nivel të vetin: ndryshohet te karta e tyre, jo këtu.";

            NdryshimiFundit f = NdryshimTvsh.Fundit(IdNdermarrje);
            kartaKthimi.Visible = f != null;
            ViewState["fundit"] = f?.Id;
            if (f != null)
                lblFundit.InnerText = f.Data.ToString("dd.MM.yyyy HH:mm") + ": " + Artikuj(f.NrArtikuj) + " nga " + f.Nga + " në " + f.Ne + ", çmimi " + (f.MbetetMeTvsh ? "me" : "pa")
                    + " TVSH mbeti (" + Cmime(f.NrCmime) + "). Kthimi nuk prek artikujt që kanë marrë nivel ose çmim tjetër pas ndryshimit.";
        }

        private bool KaTeDrejte(string komponentja)
        {
            var teDrejta = new clsTeDrejtaRoli();
            teDrejta.merrTeDrejtaPerKeteKomponente(IdPerdoruesi, IdNdermarrje, DbCore.mySessionObjects.ktheIdVitNdermarrje(Session), komponentja);
            return teDrejta.DMod;
        }

        // parazgjedhja: nga 20%, ne 21%; pas krijimit te nje niveli zgjidhet ai
        private void MbushNivelet(int? nga, int? ne)
        {
            List<NivelTvsh> nivelet = NdryshimTvsh.Nivelet(IdNdermarrje);
            foreach (DropDownList cmb in new[] { cmbNga, cmbNe })
            {
                cmb.Items.Clear();
                foreach (NivelTvsh n in nivelet)
                    cmb.Items.Add(new ListItem(n.Emri, n.Id.ToString(CultureInfo.InvariantCulture)));
            }
            Zgjidh(cmbNga, nga ?? nivelet.FirstOrDefault(n => n.Norma == 20)?.Id);
            Zgjidh(cmbNe, ne ?? nivelet.FirstOrDefault(n => n.Norma == 21)?.Id);
            rptKrijo.DataSource = NdryshimTvsh.NormatELigjit.Where(x => nivelet.All(n => n.Norma != x)).Select(x => x.ToString("0.##", CultureInfo.InvariantCulture)).ToList();
            rptKrijo.DataBind();
            rptKrijo.Visible = nivelet.Count > 0;
        }

        private static void Zgjidh(DropDownList cmb, int? id)
        {
            ListItem i = id == null ? null : cmb.Items.FindByValue(id.Value.ToString(CultureInfo.InvariantCulture));
            if (i != null)
                cmb.SelectedValue = i.Value;
        }

        private bool MbushGrupin(DropDownList cmb, int lloji)
        {
            cmb.DataSource = NdryshimTvsh.Grupet(IdNdermarrje, lloji);
            cmb.DataTextField = "EMRI";
            cmb.DataValueField = "IDKODIFIKIMI";
            cmb.DataBind();
            bool ka = cmb.Items.Count > 0;
            cmb.Items.Insert(0, new ListItem("Të gjitha", ""));
            return ka;
        }

        private static int? Id(DropDownList cmb) => int.TryParse(cmb.SelectedValue, NumberStyles.Integer, CultureInfo.InvariantCulture, out int id) ? id : (int?)null;

        private ZgjedhjaTvsh Zgjedhja(bool vetemTeZgjedhurit) => new ZgjedhjaTvsh
        {
            IdNdermarrje = IdNdermarrje,
            IdPerdoruesi = IdPerdoruesi,
            IdNga = Id(cmbNga) ?? 0,
            IdNe = Id(cmbNe) ?? 0,
            Kerkimi = txtKerko.Text,
            Grupi1 = Id(cmbGrupi1),
            Grupi2 = Id(cmbGrupi2),
            Grupi3 = Id(cmbGrupi3),
            MbetetMeTvsh = rbMeTvsh.Checked,
            Idte = !vetemTeZgjedhurit || cbTeGjithe.Checked ? null
                : hfZgjedhur.Value.Split(',').Select(x => int.TryParse(x, NumberStyles.None, CultureInfo.InvariantCulture, out int id) ? id : 0).Where(x => x > 0).ToList(),
        };

        // ===================== Veprimet =====================

        protected void Filtri_Ndryshoi(object sender, EventArgs e) => PastroZgjedhjen();

        private void PastroZgjedhjen()
        {
            Faqja = 1;
            hfZgjedhur.Value = "";
            cbTeGjithe.Checked = false;
            ViewState["konfirmimi"] = null;
        }

        protected void btnPara_Click(object sender, EventArgs e) => Faqja = Math.Max(1, Faqja - 1);
        protected void btnPas_Click(object sender, EventArgs e) => Faqja++;
        protected void btnJo_Click(object sender, EventArgs e) => ViewState["konfirmimi"] = null;

        protected void rptKrijo_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (!phFaqja.Visible)
                return;
            try
            {
                NivelTvsh n = NdryshimTvsh.KrijoNivel(IdNdermarrje, Id(cmbNga) ?? 0, decimal.Parse((string)e.CommandArgument, CultureInfo.InvariantCulture), IdPerdoruesi);
                MbushNivelet(Id(cmbNga), n.Id);
                Mesazh("U krijua niveli " + n.Emri + ".", true);
            }
            catch (GabimNdryshimTvsh ex)
            {
                Mesazh(ex.Message, false);
            }
        }

        protected void btnVazhdo_Click(object sender, EventArgs e)
        {
            ViewState["konfirmimi"] = null;
            if (!phFaqja.Visible)
                return;
            try
            {
                ZgjedhjaTvsh z = Zgjedhja(true);
                NdryshimTvsh.Numero(z, out int artikuj, out int cmime);
                if (artikuj == 0)
                    throw new GabimNdryshimTvsh("Zgjidhni të paktën një artikull.");
                KontrolloTeDrejtenECmimeve(cmime);
                ViewState["konfirmimi"] = z;
                ViewState["artikuj"] = artikuj;
                ViewState["cmime"] = cmime;
                kartaKonfirmimi.Visible = true;
                lblKonfirmimi.InnerText = Artikuj(artikuj) + (artikuj == 1 ? " kalon" : " kalojnë") + " nga " + cmbNga.SelectedItem.Text + " në " + cmbNe.SelectedItem.Text + ". Çmimi "
                    + (z.MbetetMeTvsh ? "me TVSH mbetet dhe ai pa TVSH ndryshon" : "pa TVSH mbetet dhe ai me TVSH ndryshon")
                    + (cmime == 0 ? "." : "; rillogariten " + Cmime(cmime) + " të ruajtura.");
                lblKujdes21.Visible = DateTime.Today < NdryshimTvsh.FillimiI21 && NdryshimTvsh.Nivelet(IdNdermarrje).Any(n => n.Id == z.IdNe && n.Norma == 21);
            }
            catch (GabimNdryshimTvsh ex)
            {
                Mesazh(ex.Message, false);
            }
        }

        protected void btnPo_Click(object sender, EventArgs e)
        {
            // ndryshohet saktesisht ajo qe u konfirmua, jo ajo qe mund te jete zgjedhur nderkohe ne faqe
            var z = ViewState["konfirmimi"] as ZgjedhjaTvsh;
            ViewState["konfirmimi"] = null;
            if (!phFaqja.Visible || z == null)
                return;
            try
            {
                KontrolloTeDrejtenECmimeve((int)ViewState["cmime"]);
                int n = NdryshimTvsh.Ndrysho(z, (int)ViewState["artikuj"], (int)ViewState["cmime"]);
                PastroZgjedhjen();
                Mesazh("U ndryshua TVSH-ja e " + Numer(n) + (n == 1 ? " artikulli." : " artikujve."), true);
            }
            catch (GabimNdryshimTvsh ex)
            {
                Mesazh(ex.Message, false);
            }
        }

        protected void btnKthe_Click(object sender, EventArgs e)
        {
            if (!phFaqja.Visible || !(ViewState["fundit"] is int id))
                return;
            try
            {
                KontrolloTeDrejtenECmimeve(NdryshimTvsh.Fundit(IdNdermarrje)?.NrCmime ?? 0);
                int n = NdryshimTvsh.Kthe(IdNdermarrje, id, IdPerdoruesi, out int mbeten);
                PastroZgjedhjen();
                Mesazh("U kthye mbrapsht " + Artikuj(n) + "." + (mbeten == 0 ? "" : " " + Artikuj(mbeten) + (mbeten == 1 ? " nuk u prek, sepse ka ndryshuar ndërkohë." : " nuk u prekën, sepse kanë ndryshuar ndërkohë.")), true);
            }
            catch (GabimNdryshimTvsh ex)
            {
                Mesazh(ex.Message, false);
            }
        }

        private void KontrolloTeDrejtenECmimeve(int cmime)
        {
            if (cmime > 0 && !KaTeDrejte("CmimeArtikulli.aspx?lloji=shitje"))
                throw new GabimNdryshimTvsh("Ky veprim ndryshon edhe çmime dhe ju nuk keni të drejtë t'i modifikoni ato.");
        }

        private void Mesazh(string teksti, bool sukses)
        {
            lblMesazhi.InnerText = teksti;
            lblMesazhi.Attributes["class"] = sukses ? "mesazh mire" : "mesazh keq";
            lblMesazhi.Visible = true;
        }

        // ===================== Shfaqja e rreshtave =====================

        protected string Niveli(object rreshti) => H(cmbNga.SelectedItem.Text) + (Convert.ToInt32(((DataRowView)rreshti)["INDERMARRJES"]) == 1 ? " <span class=\"zbehur\">i ndërmarrjes</span>" : "");

        protected static string Joaktiv(object rreshti) => ((DataRowView)rreshti)["AKTIV"] is bool a && !a ? " <span class=\"zbehur\">joaktiv</span>" : "";

        protected static string Cmimi(object rreshti)
        {
            var r = (DataRowView)rreshti;
            if (r["CMIMI"] == DBNull.Value)
                return "";
            bool me = r["METVSH"] != DBNull.Value && Convert.ToInt32(r["METVSH"]) == 1;
            return Convert.ToDecimal(r["CMIMI"]).ToString("#,##0.00", CultureInfo.InvariantCulture) + " <span class=\"zbehur\">" + (me ? "me" : "pa") + " TVSH</span>";
        }

        protected static string H(object v) => HttpUtility.HtmlEncode(Convert.ToString(v));

        private static string Numer(int n) => n.ToString("#,##0", CultureInfo.InvariantCulture);
        private static string Artikuj(int n) => Numer(n) + (n == 1 ? " artikull" : " artikuj");
        private static string Cmime(int n) => Numer(n) + (n == 1 ? " çmim" : " çmime");
    }
}
