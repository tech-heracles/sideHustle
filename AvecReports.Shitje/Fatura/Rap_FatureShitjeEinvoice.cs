using System;
using System.Drawing;
using System.Collections;
using System.Collections.Generic;
using System.ComponentModel;
using DevExpress.XtraReports.UI;
using System.Globalization;
using System.Resources;
using System.Reflection;
using System.Text.RegularExpressions;
using System.Web.Configuration;

namespace AvecReports.RaportetDs.RAP_SHITJE.Fatura
{
    public partial class Rap_FatureShitjeEinvoice : DevExpress.XtraReports.UI.XtraReport
    {
		public Rap_FatureShitjeEinvoice(){InitializeComponent();} 
            
        public Rap_FatureShitjeEinvoice(AvecReports.Common.ParametraRaporti param, XtraReport report):
            this(param.Ci, param.IdNdermarrje, param.IdPerdoruesi)
        {

        }
        public Rap_FatureShitjeEinvoice(CultureInfo ci, int idNdermarrje, int idPerdoruesi)
        {
            InitializeComponent();
            EmrateLabelave(ci);
            KodetFiskale(idNdermarrje);
        }


        /// <summary>
        /// Kodi i vendit te biznesit dhe i softuerit: nga linku i verifikimit te fatures (bu, sw). Pa link: kodi i deges ose i
        /// ndermarrjes; kur s'ka vlere fusha del bosh.
        /// </summary>
        private void KodetFiskale(int idNdermarrje)
        {
            string kodiNdermarrjes = idNdermarrje > 0 ? new DbCore.DbAdmin.clsNdermarrje(idNdermarrje).Kodbiznesi : "";
            xrLabel66.Text = xrLabel32.Text = "";
            xrLabel66.BeforePrint += (s, e) =>
            {
                string kodi = NgaLinku("bu");
                if (kodi == "")
                    kodi = Convert.ToString(GetCurrentColumnValue("kodBiznesi"));
                ((XRLabel)s).Text = string.IsNullOrWhiteSpace(kodi) ? kodiNdermarrjes ?? "" : kodi;
            };
            xrLabel32.BeforePrint += (s, e) => ((XRLabel)s).Text = NgaLinku("sw");
        }

        private string NgaLinku(string parametri)
        {
            string linku = Convert.ToString(GetCurrentColumnValue("URL"));
            return Regex.Match(linku ?? "", "[?&]" + parametri + "=([^&]*)").Groups[1].Value;
        }

        /// <summary>
        /// Vendos emrat e labelave ne baze te gjuhes se perdoruesit
        /// </summary>
        /// <param name="ci"> kthen CultureInfo nga sesioni ne baze te gjuhes se perdoruesit</param>
        private void EmrateLabelave(CultureInfo ci)
        {
            ResourceManager rm = new ResourceManager("Resources.Strings",
                       System.Reflection.Assembly.Load("App_GlobalResources"));
            xrLabel1.Text = rm.GetString("RaportFatureShitjeTitulli", ci);
            xrTableCell7.Text = rm.GetString("labelNjesia", ci);
            xrTableCell9.Text = rm.GetString("labelSasia", ci);
            xrTableCell8.Text = rm.GetString("labelVleftapaTVSH", ci);
            xrTableCell6.Text = rm.GetString("labelVleftameTVSH", ci);

            kontrollLinku.DisplayName = "true"; // skripti nuk e prek linkun: vjen gati nga FiskalizimiEasyPos.VendosLinkun
        }
    }
}
