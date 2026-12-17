using System;
using System.Drawing;
using System.Collections;
using System.ComponentModel;
using DevExpress.XtraReports.UI;
using System.Globalization;

namespace AvecReports.RaportetDs.RAP_SHITJE.Fatura
{
    public partial class Rap_FormatShitje_PorosiRedis : DevExpress.XtraReports.UI.XtraReport
    {
        public Rap_FormatShitje_PorosiRedis()
        {
            InitializeComponent();
        }
        public Rap_FormatShitje_PorosiRedis(AvecReports.Common.ParametraRaporti param, XtraReport report):
            this(param.Ci, param.IdNdermarrje, param.IdPerdoruesi)
        {

        }
        public Rap_FormatShitje_PorosiRedis(CultureInfo ci, int idNdermarrje, int idPerdoruesi)
        {
            InitializeComponent();
        }
    }
}
