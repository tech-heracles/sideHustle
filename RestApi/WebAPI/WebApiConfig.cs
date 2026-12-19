using System.Web;
using System.Web.Http;
using System.Web.Routing;
using System.Web.SessionState;
using Microsoft.AspNet.WebApi.Extensions.Compression.Server;
using System.Net.Http.Extensions.Compression.Core.Compressors;
using Microsoft.Owin.Security.OAuth;
using Avec.Core.Infrastructure;
using Autofac.Integration.WebApi;

namespace RestApi.WebAPI
{
    public static class WebApiConfig
    {
        public static void Register(HttpConfiguration config)
        {
            //Ky route eshte per te kapur API nga brenda avec,nese je i loguar me forms auth
            config.Routes.MapHttpRoute(
                name: "DefaultApi",
                routeTemplate: "api/{controller}/{action}/{id}",
                defaults: new { id = RouteParameter.Optional }
            );
            //Ky route eshte per te aksesuar api npr token nga app te tjera
            config.Routes.MapHttpRoute(name: "ExternalApi",
                routeTemplate: "External/api/{controller}/{action}/{id}",
                defaults: new { id = RouteParameter.Optional }
             );
            // AVEC Desktop (pipeline classic, pa OWIN): API-ja e jashtme me token nuk ekziston, mjafton forms auth
            if (HttpRuntime.UsingIntegratedPipeline)
                config.Filters.Add(new HostAuthenticationFilter(OAuthDefaults.AuthenticationType));
            config.Formatters.JsonFormatter.SerializerSettings.Formatting = Newtonsoft.Json.Formatting.None;


            //info mbi kompresimin https://github.com/azzlack/Microsoft.AspNet.WebApi.MessageHandlers.Compression
            config.MessageHandlers.Insert(0, new ServerCompressionHandler(4096, new GZipCompressor()));

            config.DependencyResolver = new AutofacWebApiDependencyResolver(EngineContext.Current.ContainerManager.Container);
            
        }
    }
}