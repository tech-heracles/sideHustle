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
using DbCore.IMBUtils.Fiskalizimi.API;
using DbCore.IMBUtils.Fiskalizimi.Controls;

namespace AlphaWebReports.RaportetDs.RAP_SHITJE
{
    public partial class Rap_ShitjePermbledheseEinvoice : DevExpress.XtraReports.UI.XtraReport
    {
        public Rap_ShitjePermbledheseEinvoice() { InitializeComponent(); }


        public Rap_ShitjePermbledheseEinvoice(AlphaWebReports.Common.ParametraRaporti param, XtraReport report) :
            this(param.Ci, param.IdNdermarrje, param.IdViti, param.IdPerdoruesi, report)
        {

        }
        public Rap_ShitjePermbledheseEinvoice(CultureInfo ci, int idNdermarrje, int idViti, int idPerdoruesi, DevExpress.XtraReports.UI.XtraReport raport)
        {
            // sinkronizimi me sherbimin e fiskalizimit: nese deshton (lidhja, certifikata, pergjigja), raporti hapet me
            // faturat e ruajtura me pare ne vend qe te deshtoje i gjithi ("Exception has been thrown by the target of an invocation")
            try
            {
            if (clsKontrollePerFiskalizimin.ktheNeseKlientiEshteAzhornuarPerFiskalizim())
            {
                if (clsFunksioneFiskalizimi.kontrolloCertifikat(new clsNdermarrje(idNdermarrje)))
                {
                    var xml = clsFunksioneFiskalizimi.merrFaturatEinvoice(new clsNdermarrje(idNdermarrje), "shitje", DateTime.UtcNow);
                    var faturat = clsFunksioneFiskalizimi.merrVleratEFaturaveEinvoice(xml, "ns2:Einvoices", true);
                    var kokashitje = new clsKokaShitje();
                    faturat = faturat.Replace("+01:00", ".000");
                    kokashitje.shtoFaturatUbl(faturat, true);
                }
                else
                {
                    var kokashitje = new clsKokaShitje();
                    kokashitje.shtoFaturatUbl("<Einvoices></Einvoices>", true);
                }
            }
            }
            catch (Exception ex)
            {
                DbCore.IMBUtils.Logging.ImbLogger.Error("E-invoice shitje: faturat nuk u moren nga sherbimi i fiskalizimit, raporti shfaq te ruajturat. " + ex);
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
