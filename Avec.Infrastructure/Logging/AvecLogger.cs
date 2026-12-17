using Avec.Core.Logging;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Avec.Infrastructure.Logging
{
    public class AvecLogger : IAvecLogger
    {
        public void LogInformation(string information)
        {
            System.Diagnostics.Debug.Write(information);
        }
    }
}
