using System;
using System.Drawing;
using System.Collections;
using System.ComponentModel;
using DevExpress.XtraReports.UI;
using System.Globalization;

namespace AvecReports.RaportetDs.RAP_SHITJE.Fatura
{
    public partial class Rap_FatureShitje_Ulyssess : DevExpress.XtraReports.UI.XtraReport
    {
        public Rap_FatureShitje_Ulyssess() { InitializeComponent(); }
        public Rap_FatureShitje_Ulyssess(AvecReports.Common.ParametraRaporti param, XtraReport report):
            this(param.Ci, param.IdNdermarrje, param.IdPerdoruesi)
        {

        }
        public Rap_FatureShitje_Ulyssess(CultureInfo ci, int idNdermarrje, int idPerdoruesi)
        {
            InitializeComponent();
        }

    }
}
