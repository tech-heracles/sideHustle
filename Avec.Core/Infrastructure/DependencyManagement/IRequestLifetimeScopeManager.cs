using Autofac;
using System;
using System.Collections.Generic;
using System.Text;

namespace Avec.Core.Infrastructure.DependencyManagement
{
    public interface IRequestLifetimeScopeManager
    {
        ILifetimeScope GetCurrentRequestLifetimeScope();
    }
}
