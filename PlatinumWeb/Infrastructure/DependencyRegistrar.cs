using Avec.Core.Configuration;
using Avec.Core.Infrastructure.DependencyManagement;
using Avec.Core.Interfaces.Infrastructure;
using Avec.Core.Logging;
using Avec.Infrastructure.Logging;
using Autofac;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace PlatinumWeb.Infrastructure
{
    public class DependencyRegistrar : IDependencyRegistrar
    {
        public int Order => 0;

        public void Register(ContainerBuilder builder, ITypeFinder typeFinder, AvecConfig config)
        {
            builder.RegisterType<AvecLogger>().As<IAvecLogger>().SingleInstance();
        }
    }
}