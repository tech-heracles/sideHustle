using System;
using System.Collections;
using DevExpress.XtraReports.UI;
using System.Globalization;

namespace AvecReports.RaportetDs.B_Buxheti.Raporte
{
    public partial class RapTeArdhuratSipasBurimit : XtraReport
    {
        public RapTeArdhuratSipasBurimit()
        {
            InitializeComponent();
        }

        public RapTeArdhuratSipasBurimit(AvecReports.Common.ParametraRaporti param, XtraReport report) :
            this(param.Ci, report)
        {

        }

        public RapTeArdhuratSipasBurimit(CultureInfo ci, XtraReport raport)
        {
            InitializeComponent();
        }        
    }
}

   
      
