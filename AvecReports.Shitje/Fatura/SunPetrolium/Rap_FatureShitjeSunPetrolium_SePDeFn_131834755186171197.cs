using System;
using System.Drawing;
using System.Collections;
using System.ComponentModel;
using DevExpress.XtraReports.UI;
using System.Globalization;

namespace AvecReports.Shitje.Fatura.SunPetrolium
{
    public partial class Rap_FatureShitjeSunPetrolium_SePDeFn_131834755186171197 : DevExpress.XtraReports.UI.XtraReport
    {
        public Rap_FatureShitjeSunPetrolium_SePDeFn_131834755186171197()
        {
            InitializeComponent();
        }

     
        public Rap_FatureShitjeSunPetrolium_SePDeFn_131834755186171197(AvecReports.Common.ParametraRaporti param, XtraReport report) :
            this(param.Ci, param.IdNdermarrje, param.IdPerdoruesi)
        {

        }
        public Rap_FatureShitjeSunPetrolium_SePDeFn_131834755186171197(CultureInfo ci, int idNdermarrje, int idPerdoruesi)
        {
            InitializeComponent();

        }
    }
}
