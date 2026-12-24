using System;
using System.Drawing;
using System.Collections;
using System.ComponentModel;
using DevExpress.XtraReports.UI;
using System.Globalization;
using System.Resources;
using System.Reflection;
using DbCore;
using DbCore.DbAdmin;
using DbCore.DbRegjistrim;
using System.IO;
using DbCore.EasyPos;

namespace AvecReports.RaportetDs.RAP_SHITJE
{
    public partial class Rap_ShitjePermbledheseEinvoice : DevExpress.XtraReports.UI.XtraReport
    {
        public Rap_ShitjePermbledheseEinvoice() { InitializeComponent(); }


        public Rap_ShitjePermbledheseEinvoice(AvecReports.Common.ParametraRaporti param, XtraReport report) :
            this(param.Ci, param.IdNdermarrje, param.IdViti, param.IdPerdoruesi, report)
        {

        }
        public Rap_ShitjePermbledheseEinvoice(CultureInfo ci, int idNdermarrje, int idViti, int idPerdoruesi, DevExpress.XtraReports.UI.XtraReport raport)
        {
            // Pa pergjigje nga easyPOS raporti hapet me faturat e ruajtura me pare.
            try
            {
                FiskalizimiEasyPos.SinkronizoFaturatElektronike(idNdermarrje, shitje: true);
            }
            catch (Exception ex)
            {
                DbCore.IMBUtils.Logging.ImbLogger.Error("Faturat elektronike nuk u moren nga easyPOS, raporti shfaq te ruajturat. " + ex);
            }

            InitializeComponent();
            EmrateLabelave(ci);

            parameter1.Value = raport.Parameters[0].Value;
            parameter2.Value = raport.Parameters[1].Value;
            parameter3.Value = raport.Parameters[2].Value;


        }

        /// <summary>
        /// Vendos emrat e labelave ne baze te gjuhes se perdoruesit
        /// </summary>
        /// <param name="ci"> kthen CultureInfo nga sesioni ne baze te gjuhes se perdoruesit</param>
        private void EmrateLabelave(CultureInfo ci)
        {
            ResourceManager rm = new ResourceManager("Resources.Strings",
                      System.Reflection.Assembly.Load("App_GlobalResources"));


        }

    }
}
