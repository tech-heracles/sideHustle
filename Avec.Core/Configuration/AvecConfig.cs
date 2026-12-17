using System.Configuration;
using System.Xml;

namespace Avec.Core.Configuration
{
    /// <summary>
    /// Represents startup Avec configuration parameters
    /// </summary>
    public class AvecConfig : IConfigurationSectionHandler
    {
        public object Create(object parent, object configContext, XmlNode section)
        {
            return new AvecConfig();
        }
    }
}
