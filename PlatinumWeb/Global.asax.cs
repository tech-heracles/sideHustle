using System;
using System.Collections.Generic;
using System.Configuration;
using System.Diagnostics;
using System.Linq;
using System.Reflection;
using System.Resources;
using System.Threading;
using System.Threading.Tasks;
using System.Web;
using System.Web.Configuration;
using System.Web.Hosting;
using System.Web.Http;
using System.Web.Routing;
using System.Web.SessionState;
using Avec.Core.Common;
using Avec.Core.Configuration;
using Avec.Core.Infrastructure;
using Avec.Core.Interfaces.Infrastructure;
using Avec.Core.Logging;
using Avec.Infrastructure.Data.AdoNet;
using Avec.Infrastructure.Logging;
using AvecReports;
using Autofac;
using Autofac.Integration.Web;
using AutoMapper;
using CacheLayer;
using DbCore;
using DbCore.classes;
using DbCore.DbAdmin;
using DbCore.DbArkaBanka;
using DbCore.DbListPagesat;
using DbCore.IMBUtils;
using DbCore.IMBUtils;
using DbCore.IMBUtils.DataBase;
using DbCore.IMBUtils.Extensions;
using DbCore.IMBUtils.Fiskalizimi.Controls;
using DbCore.IMBUtils.Logging;
using DbCore.IMBUtils.Messages;
using DbCore.Raporte;
using DevExpress.XtraReports.Native;
using DevExpress.XtraReports.Security;
using DevExpress.XtraReports.Web.ReportDesigner;
using DevExpress.XtraReports.Web.WebDocumentViewer;
using DevExpress.XtraReports.Web.WebDocumentViewer.Native.Services;
using DocumentFormat.OpenXml.Office2013.ExcelAc;
using Microsoft.Owin;
using Owin;
using PlatinumWeb.ApplicationUtils;
using PlatinumWeb.ApplicationUtils.Pages;
using RestApi.WebAPI;
using Web.Framework;
using Web.Framework.Infrastructure;
using static DbCore.mySessionObjects;
using DbCore.IMBUtils.Licencimi;

namespace PlatinumWeb
{
	public class Global : HttpApplication, IRequiresSessionState, IContainerProviderAccessor
	{

		// Provider that holds the application container.
		static IContainerProvider _containerProvider;

		// Instance property that will be used by Autofac HttpModules
		// to resolve and inject dependencies.
		public IContainerProvider ContainerProvider
		{
			get { return _containerProvider; }
		}

		protected void Application_Start(object sender, EventArgs e)
		{

			var engine = EngineContext.Create();
			var avecConfig = ConfigurationManager.GetSection("AvecConfig") as AvecConfig;
			engine.Initialize(avecConfig, new RequestLifetimeScopeManager());
			_containerProvider = new ContainerProvider(engine.ContainerManager.Container);

			//TODO GETSON zevendesoje me ApplicationCache
			//Versioni i ri i devexpress ka by default Deny perdorimin e scripteve
			ScriptPermissionManager.GlobalInstance = new ScriptPermissionManager(ExecutionMode.Unrestricted);
			Application["validInstall"] = true;
			Application["loginAttempts"] = new Dictionary<string, Dictionary<int, int>>();
			Application["userAktiv"] = new Dictionary<string, string>();
			try
			{
				//lexon file-in e konfigurimit te aplikacionit
				var webConfig = WebConfigurationManager.OpenWebConfiguration(HostingEnvironment.ApplicationVirtualPath);
				//lexon seksionin e sesionit
				var sessionSection = (SessionStateSection)webConfig.GetSection("system.web/sessionState");
				// kompanite dhe lidhjet me databazat e tyre vijne VETEM nga licencat ne Firebase: nuk ka connection string ne config.
				// Lidhja kryesore (pa sesion: nisja, faqja e hyrjes, log-u) = licenca kryesore e ketij serveri (LicencatAvec.Vendos).
				try
				{
					var licencat = LicencatAvec.Merr();
					// databazat e bera nga DRAFT ne nje server tjeter: celesat e punonjesve hapen vete pas kesaj
					PlatinumWeb.Helpers.CelesatEPunonjesve.RregulloNeSfond(licencat.Select(l => l.ConnectionString));
				}
				catch (LicencaAvecException ex)
				{
					ImbLogger.Error(ex, "Licencat nuk u lexuan ne nisje te aplikacionit");
				}
				// integrimi me Avec Manager: te dhenat baze te ndermarrjeve te lidhura shkojne ne Firebase (Change Tracking, ne sfond)
				IntegrimiManager.Fillo();
				// shitjet e AVEC POS -> FSHmag (radha T_POS_SHITJE, ne sfond)
				DbCore.Integrimi.ShitjetPos.Fillo();
				// dokumentet qe presin pergjigjen e easyPOS riprovohen ne sfond
				DbCore.EasyPos.FiskalizimiEasyPos.Fillo();
				InitializeObjects();
				RouteTable.Routes.MapOwinPath("/External", app => new Startup().Configuration(app));

				//inicializon cache
				CacheConfiguration.ConfigureCache(sessionSection.Timeout);
				try
				{
					Configs.SessionCacheExpirationTime = TimeSpan.FromMinutes(clsServerConfiguration.LexoKonfigurimSipasKey<double>(ServerKonfigKey.SESSION_CACHE_TIMEOUT, MyConnectionsManager.ConnStringNameDefault));
				}
				catch (Exception ex)
				{
					// pa licence/databaze ne nisje: koha e sesionit nga Web.config
					Configs.SessionCacheExpirationTime = TimeSpan.FromMinutes(sessionSection.Timeout.TotalMinutes);
					ImbLogger.Error(ex, "SESSION_CACHE_TIMEOUT nuk u lexua ne nisje");
				}

				//regjistron web api
				WebApiConfig.Register(GlobalConfiguration.Configuration);
				// Report Designer: wizard-i i burimeve te te dhenave eshte i fikur (Designer.aspx), pa lidhje nga config
				//regjistron serializuesin qe do perdori raport designeri per datasource-in e raporteve
				SerializationService.RegisterSerializer(CustomUntypedDataSetSerializer.Name, new CustomUntypedDataSetSerializer());
				//vendos pathin ku do ruhen layout-et e raporteve qe do krijohen/modifikohen nga raport designeri
				clsReportDesigner.InitializeCustomReportsPath(Server.MapPath("CUSTOMREPORTS"));
				//vendos pathin ku do ruhen folderi arkiva per fotot.
				AvecReports.raporteUtil.InitializeArkivaPath(Server.MapPath("Arkiva"));
				//Versioni i ri i devexpress ka by default Deny perdorimin e scripteve
				ScriptPermissionManager.GlobalInstance = new ScriptPermissionManager(ExecutionMode.Unrestricted);
				RegisterDevExpressContents();
				//ruajme ne cache te gjitha komponentet e aplikacionit
				try { GlobalCacheManager.MyAppCache.Set("komponentet", colKomponentet.MerriTeGjitha(), TimeSpan.FromDays(30)); }
				catch (Exception ex) { ImbLogger.Error(ex, "Komponentet nuk u lexuan ne nisje (lexohen ne faqen e pare)"); }
				//meqe aplikacioni po startohet logjikish te gjithe perdoruesit duhet te jene offline
				GlobalConfiguration.Configuration.EnsureInitialized();
				Map();
				try { clsFunksione.konfiguroNLog(MyConnectionsManager.ConnStringNameDefault); }
				catch (Exception ex) { ImbLogger.Error(ex, "Nivelet e log-ut nuk u lexuan ne nisje"); }
			}
			catch (ConfigurationErrorsException ex)
			{
				ImbLogger.Error(ex, "Nuk u lexua file i konfigurimit Web.config");
			}
		}

		protected void InitializeObjects()
		{
			MessagesResource.Messages.Initialize
					(
						() =>
						{
							if (HttpContext.Current == null || HttpContext.Current.Session == null) return 0;
							return mySessionObjects.ktheGjuhe(HttpContext.Current.Session);
						},
						new ResourceManager("Resources.Strings", Assembly.Load("App_GlobalResources"))
					);

			clsFunksione.Initialise(AspxWebControlUtils.RedirectOnCallback);
			raporteUtil.Initialize(colBankat.merrBankatENdermarrjes);
		}

		protected void Map()
		{
			Mapper.Initialize(cfg =>
			{
				cfg.CreateMap<clsTeDrejtaRoli, clsTeDrejtaRoli>();
				cfg.CreateMap<clsDrejtaTabi, clsDrejtaTabi>();
				cfg.CreateMap<clsTeDrejtaRaporte, clsTeDrejtaRaporte>();
				cfg.CreateMap<clsStrukturaAdministrative, clsStrukturaAdministrative>();
			});
		}
		protected void Application_AcquireRequestState(object sender, EventArgs e)
		{
			int idPerdoruesi = 0;
			int idNdermarrje = 0;
			int idNdermVit = 0;


			//kontrollohet nese gjate kesaj kerkese eshte krijuar nje session i ri,pasi sessioni i vjeter ka skaduar.
			//ne kete rast kerkesa duhet te behet redirect ne login page dhe te rikrijohet sesioni per userin
			//kjo  gje eshte e nevojshme pasi ne baze te sessionit qe ka bere timeout ka patur gjera te rendesishme qe identifikojne perdoruesin
			if (HttpApplicationHelper.KaSkaduarSessioni(Session, Request))
			{
				clsFunksione.logout(Session, true, true, false, "MbarimSessioni");
				clsLogin.ClearSessionCache(Session.SessionID);
				ImbLogger.LogTrace($"Skadim Sesioni -> SessionId:{Session.SessionID} - Url:{Request.Url.PathAndQuery}");
				return;
			}
			if (HttpApplicationHelper.KaNevojeTeJeteILoguar(Request.Url.AbsolutePath) && !Request.Url.ToString().Contains("google=true"))
			{
				idPerdoruesi = mySessionObjects.ktheIdPerdoruesi(Session);
				idNdermarrje = mySessionObjects.merrIdNdermarrjeSesioni(Session);
				idNdermVit = mySessionObjects.ktheIdVitNdermarrje(Session);
			}
			try
			{
				if (HttpApplicationHelper.EshteUrlPaScopeID(Request.Url.AbsolutePath, Request.Url.Query) || HttpApplicationHelper.EshteUrlLogini(Request.Url.AbsolutePath))
				{
					if (HttpApplicationHelper.IsApiUrl(Request) && !GlobalCacheManager.EshteScopeIdAktiv())
						HttpApplicationHelper.WriteUnAuthorizetResponse(Response, true);
					ImbLogger.LogTrace($"PaScope -> SessionId:{Session.SessionID} - IdPerdoruesi:{idPerdoruesi} - IdNdermarrje:{idNdermarrje} - idNdermVit:{idNdermVit} - Url:{Request.Url.PathAndQuery}");
					return;
				}
				if (!GlobalCacheManager.EshteScopeIdAktiv())
					Context.RedirectToLoginNdermarrje();
			}
			catch (Exception ex)
			{
				ImbLogger.LogTrace($"LOG NGA METODA EshteScopeIdAktiv()  Exception -> {ex},  Exception Data - > {ex.Data.Values}");
			}
			var nameValuesCurrent = HttpUtility.ParseQueryString(Request.QueryString.ToString());
			var currentKey = nameValuesCurrent.Get(ScopeManager.ScopeIdKey);
			var generateNewScope = nameValuesCurrent.Get(ScopeManager.NewScopeIdKey);

			var idnderm = nameValuesCurrent.Get(ScopeManager.IdNdermKey);
			var idndermVit = nameValuesCurrent.Get(ScopeManager.IdNdermVitKey);

			ImbLogger.LogTrace($"MeScope -> SessionId:{Session.SessionID} - IdPerdoruesi:{idPerdoruesi} - IdNdermarrje:{idNdermarrje} - idNdermVit:{idNdermVit} - CurrentScopeId:{currentKey} - GenerateNewScopeId:{generateNewScope} - Url:{Request.Url.PathAndQuery}");

			if ((generateNewScope != null && generateNewScope == bool.TrueString) || (string.IsNullOrWhiteSpace(currentKey) && !string.IsNullOrWhiteSpace(idnderm) && !string.IsNullOrWhiteSpace(idndermVit)))
			{
				var scopeId = clsFunksione.KrijoScopeTeRiNgaScopeIVjeter(Context, idnderm, idndermVit);
				nameValuesCurrent.Remove(ScopeManager.NewScopeIdKey);
				nameValuesCurrent.Set(ScopeManager.ScopeIdKey, scopeId);

				ImbLogger.LogTrace($"MeScope -> SessionId:{Session.SessionID} - IdPerdoruesi:{idPerdoruesi} - IdNdermarrje:{idNdermarrje} - idNdermVit:{idNdermVit} - CurrentScopeId:{currentKey} - GenerateNewScopeId:{generateNewScope} - Generated_New_Scope:{scopeId} - Url:{Request.Url.PathAndQuery}");

				Response.Redirect($"{Request.Url.AbsolutePath}?{nameValuesCurrent}");
				return;
			}
		}

		protected void Application_PostAuthorizeRequest(object sender, EventArgs e)
		{
			if (HttpApplicationHelper.EshteFaqeRaporti(Request)) return;
			//per faqet e tjera dhe api sessioni duhet te jete readonly
			//raportit i duhet i modifikueshem sepse e perdor devexpress per te ruajtur imazhet
			//nese e ben readonly nuk shfaqen imazhet ne raporte
			HttpContext.Current.SetSessionStateBehavior(SessionStateBehavior.ReadOnly);
			//perdoret qe te vendoset ne cookie data e serverit me qellim qe te perdoret si date e sugjeruar ne ambiente regjistrimi
			var cookie = new HttpCookie("dateServeri", DateTime.Now.ToString("MM/dd/yyyy"));
			HttpContext.Current.Response.Cookies.Set(cookie);
		}

		// AVEC theme: js/avec-tags.js in the <head> of every page. It sets the marker classes that the theme CSS
		// (App_Themes/Avec) uses instead of :has(); :has() made each DOM change re-style the whole page.
		protected void Application_PreRequestHandlerExecute(object sender, EventArgs e)
		{
			if (!(Context.Handler is System.Web.UI.Page faqe)) return;
			faqe.PreRenderComplete += (s, a) =>
			{
				var p = (System.Web.UI.Page)s;
				if (p.Header == null || p.IsCallback) return;
				var sm = System.Web.UI.ScriptManager.GetCurrent(p);
				if (sm != null && sm.IsInAsyncPostBack) return;
				foreach (var css in p.Header.Controls.OfType<System.Web.UI.HtmlControls.HtmlLink>())
				{
					var href = (css.Href ?? "").Split('?')[0];
					if (href.IndexOf("App_Themes/Avec/", StringComparison.OrdinalIgnoreCase) < 0 && href.IndexOf("css/avec-", StringComparison.OrdinalIgnoreCase) < 0) continue;
					css.EnableViewState = false; // the version must not come back from the view state of an older page
					css.Href = MeVersion(p.ResolveUrl(href));
				}
				try
				{
					// data-inner: the address FaqeKryesore uses to load js/avec-inner.js in the pages of the main frame
					p.Header.Controls.Add(new System.Web.UI.LiteralControl(
						"<script id=\"avec-tags-js\" data-inner=\"" + MeVersion("~/js/avec-inner.js") + "\" src=\"" + MeVersion("~/js/avec-tags.js") + "\" defer></script>"));
				}
				catch (HttpException) { /* a <head> with <%= %> blocks cannot take controls; the page keeps the plain theme */ }
			};
		}

		// Address of a theme file with the date of the file as version: the browser keeps its copy until an update changes the file.
		public static string MeVersion(string rruga)
		{
			var url = VirtualPathUtility.ToAbsolute(rruga);
			try
			{
				var skedari = new System.IO.FileInfo(HostingEnvironment.MapPath(url));
				return skedari.Exists ? url + "?v=" + skedari.LastWriteTimeUtc.ToString("yyyyMMddHHmmss", System.Globalization.CultureInfo.InvariantCulture) : url;
			}
			catch (Exception) { return url; }
		}

		protected void Application_BeginRequest(object sender, EventArgs e)
		{

			//nese kerkesa eshte per te hapur login page ose login_ndermarrje nuk ka nevoj per kontroll scope
			if (HttpApplicationHelper.EshteUrlPaScopeID(Request.Url.AbsolutePath, Request.Url.Query) || HttpApplicationHelper.EshteUrlLogini(Request.Url.AbsolutePath) || Request.Url.AbsolutePath.ContainsAnyIgnoreCase(ScopeManager.LoginNdermarrjePath))
				return;
			//marrim vlerat e vendosur ne querystring per kete kerkese
			var nameValuesCurrent = HttpUtility.ParseQueryString(Request.QueryString.ToString());
			var currentKey = nameValuesCurrent.Get(ScopeManager.ScopeIdKey);

			if (string.IsNullOrWhiteSpace(currentKey))
			{
				//nese referuesi mungon ath duhet shkuar per te marr scopeID
				if (Request.UrlReferrer == null)
				{
					var idnderm = nameValuesCurrent.Get(ScopeManager.IdNdermKey);
					var idndermVit = nameValuesCurrent.Get(ScopeManager.IdNdermVitKey);
					if (!string.IsNullOrWhiteSpace(idnderm) && !string.IsNullOrWhiteSpace(idndermVit))
						return;
					Context.RedirectToLoginNdermarrje();
				}

				//kerko scopeID nga referuesi
				var nameValuesUrlReferuesi = HttpUtility.ParseQueryString(Request.UrlReferrer.Query);
				currentKey = nameValuesUrlReferuesi.Get(ScopeManager.ScopeIdKey);

				if (!ScopeManager.IsScopeIdVlefshem(currentKey)) Context.RedirectToLoginNdermarrje();

				nameValuesCurrent.Set(ScopeManager.ScopeIdKey, currentKey);
				Response.Redirect($"{Request.Url.AbsolutePath}?{nameValuesCurrent}");
				return;
			}
			else
			{
				if (!ScopeManager.IsScopeIdVlefshem(currentKey)) Context.RedirectToLoginNdermarrje();
			}

		}
		protected void Application_EndRequest(object sender, EventArgs e)
		{
			//nese perdoruesi ka bere kerkese per nje api method dhe nuk eshte me i autentikuar ath shkruajme ne response
			//nje unauthorized content
			if (HttpApplicationHelper.IsApiUrl(Request) && !Request.IsAuthenticated)
				HttpApplicationHelper.WriteUnAuthorizetResponse(Response, false);

		}


		protected void Session_Start(object sender, EventArgs e)
		{
			GlobalCacheManager.CreateNewSessionCache(Session.SessionID);
			// Lejohet deri ne nje nr te caktuar tentativash per t'u loguar ne sistem 
			ruajLoginCount(Session, 0);
			// percakton nqs perdorusi eshte loguar apo jo 
			ruajIsLoggedIn(Session, "No");
			ruajEmerPerdoruesiNeSesion(Session, null);
			Session["dateCreated"] = DateTime.Now;
			Debug.Write(Session["dateCreated"]);
		}

		protected void Application_Error(object sender, EventArgs e)
		{
			if (Server.GetLastError() != null)
			{
				var ex = Server.GetLastError();
				if (ex.GetType() == typeof(System.Web.HttpException))
				{
					// The Complete Error Handling Example generates
					// ignore these here to simulate what would happen
					// if a global.asax handler were not implemented.
					if (ex.Message.Contains("NoCatch") || ex.Message.Contains("maxUrlLength"))
						return;
				}
				if (ex is ThreadAbortException)
					return;
				HttpApplicationHelper.WriteErrorOnResponse(Response, ex);
				if (ex.Message != "Mungon konteksti i kerkeses!")
					ImbLogger.Error(ex, "Application_Error");
				Server.ClearError();

			}

		}

		protected void Session_End(object sender, EventArgs e)
		{
			try
			{
				ImbLogger.Info($"Logout! Perdoruesit me username: {merrEmerPerdoruesiNgaSesioni(Session)} dhe sessionid {Session.SessionID}, i perfundoi sesioni!");
				clsLogin.signOutUser(Session.SessionID);
				clsLogin.ClearSessionCache(Session.SessionID);
			}
			catch (Exception ex)
			{
				ImbLogger.Error(ex);
				clsLogin.ClearSessionCache(Session.SessionID);
			}
		}

		protected void Application_End(object sender, EventArgs e)
		{
			IntegrimiManager.Ndalo();
			DbCore.EasyPos.FiskalizimiEasyPos.Ndalo();
			ShkruajArsyenEMbylljes();
		}

		/// <summary>
		/// Shkruan ne log/app-lifetime.txt arsyen e rinisjes se aplikacionit (sesionet InProc humbasin ne rinisje).
		/// </summary>
		private static void ShkruajArsyenEMbylljes()
		{
			try
			{
				var runtime = typeof(HttpRuntime).InvokeMember("_theRuntime", BindingFlags.NonPublic | BindingFlags.Static | BindingFlags.GetField, null, null, null);
				var mesazhi = runtime == null ? "" : (string)runtime.GetType().InvokeMember("_shutDownMessage", BindingFlags.NonPublic | BindingFlags.Instance | BindingFlags.GetField, null, runtime, null);
				var rreshti = $"{DateTime.Now:yyyy-MM-dd HH:mm:ss} {HostingEnvironment.ShutdownReason}{Environment.NewLine}{mesazhi}{Environment.NewLine}";
				System.IO.File.AppendAllText(System.IO.Path.Combine(HttpRuntime.AppDomainAppPath, "log", "app-lifetime.txt"), rreshti);
			}
			catch
			{
				// logimi i mbylljes nuk duhet te pengoje mbylljen
			}
		}

		private void RegisterDevExpressContents()
		{
			//SessionState nevojitet per ngarkimin e report Designer
			DevExpress.XtraReports.Web.ReportDesigner.Native.ReportDesignerBootstrapper.SessionState = SessionStateBehavior.Required;
			DevExpress.XtraReports.Web.WebDocumentViewer.Native.WebDocumentViewerBootstrapper.SessionState = SessionStateBehavior.Required;
			DevExpress.XtraReports.Web.WebDocumentViewer.DefaultWebDocumentViewerContainer.Register<CacheCleanerSettings, CustomCacheCleanerSettings>();
			DevExpress.XtraReports.Web.WebDocumentViewer.DefaultWebDocumentViewerContainer.Register<StoragesCleanerSettings, CustomStoragesCleanerSettings>();
			DevExpress.XtraReports.Web.WebDocumentViewer.DefaultWebDocumentViewerContainer.UseFileDocumentStorage(Server.MapPath("~/App_Data/PreviewCache"));
			DevExpress.XtraReports.Web.ASPxWebDocumentViewer.StaticInitialize();
		}
	}

}
