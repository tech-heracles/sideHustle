using System;
using System.Drawing;
using System.Collections;
using System.ComponentModel;
using DevExpress.XtraReports.UI;
using System.Globalization;

namespace AvecReports.RaportetDs.RAP_SHITJE.Fatura
{
    public partial class Rap_FatureShitjeMeArtikuj_SePDeFn_131527256577519104 : DevExpress.XtraReports.UI.XtraReport
    {
        public Rap_FatureShitjeMeArtikuj_SePDeFn_131527256577519104()
        {
            InitializeComponent();
        }
        public Rap_FatureShitjeMeArtikuj_SePDeFn_131527256577519104(AvecReports.Common.ParametraRaporti param, XtraReport report):
            this(param.Ci, param.IdNdermarrje, param.IdPerdoruesi)
        {

        }
        public Rap_FatureShitjeMeArtikuj_SePDeFn_131527256577519104(CultureInfo ci, int idNdermarrje, int idPerdoruesi)
        {
            InitializeComponent();
            parameterIdNderm.Value = idNdermarrje;
        }

    }
}
