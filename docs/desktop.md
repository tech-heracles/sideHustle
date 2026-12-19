# AVEC Desktop (Avec.exe, pa IIS)

I njejti AVEC Accounting (PlatinumWeb, .NET 4.8) punon ne dy menyra:

| | IIS (server) | Desktop (Avec.exe) |
|---|---|---|
| Serveri web | IIS + AppPool | brenda Avec.exe (`AvecDesktop.Host`: ASP.NET + HttpListener vetem ne `localhost`) |
| Pamja | shfletuesi | dritare WebView2 (Edge) |
| Databaza | SQL Server | SQL Server (e njejta, pa ndryshim) |
| Licenca / lidhja | Firebase (avecLicense.config) | njesoj |

## Si punon
- `Avec.exe` ndez ASP.NET me `ApplicationHost.CreateApplicationHost` mbi dosjen e sajtit (default `Avec\` prane exe-se),
  ne porten 8095 (ose nje te lire), vetem `http://localhost`. Pipeline eshte "classic": prandaj `Web.config` ka
  modulet/handler-at edhe ne `system.web` (IIS integrated i injoron).
- Kur ASP.NET riciklon AppDomain-in (ndryshim ne Web.config/bin), Avec.exe e rindez vete ne te njejten porte.
- `window.open` hap dritare te re AVEC; lidhjet jashte AVEC hapen ne shfletuesin e Windows. F5 = rifresko.
- Pa WebView2 Runtime (Windows 10 i vjeter): AVEC hapet ne shfletuesin e Windows dhe dritarja e vogel mban serverin.
- Nje instance e vetme: hapja e dyte sjell perpara dritaren ekzistuese.

## Pipeline "classic": cfare ndryshon nga IIS
- OWIN (`[assembly: OwinStartup]`, API-ja e jashtme `/External/Token`) kerkon IIS integrated: `AvecDesktop.Host` heq
  `OwinHttpModule` vetem ne AppDomain-in e vet, dhe `WebApiConfig` shton `HostAuthenticationFilter` vetem kur
  `HttpRuntime.UsingIntegratedPipeline`. Ne desktop `/api/...` punon me forms auth; API-ja me token nuk ka kuptim (vetem localhost).
- `Request.ServerVariables.Set` nuk lejohet: scopeID i ri ruhet ne `HttpContext.Items` (`SessionCache.ScopeID` e lexon aty).
- MIME qe ne IIS vijne nga `staticContent` (.svg, .woff/.woff2, .ttf ...) i vendos `KerkeseWeb`.
- Ne IIS sjellja mbetet e njejte (te gjitha kontrollet jane me `UsingIntegratedPipeline`).

## Testi
Nis Avec.exe me `$env:WEBVIEW2_ADDITIONAL_BROWSER_ARGUMENTS='--remote-debugging-port=9333'`, pastaj
`node tools\smoke\desktop-test.js <dosje> 9333` (login DRAFT, Artikuj, Shitje, Shto shitje, Klientë, raporti Ditari ne viewer).
Me `node tools\smoke\desktop-test.js <dosje> http://localhost:8080/` ben te njejtin kontroll ne IIS (baseline).

## Kerkesat ne PC
- .NET Framework 4.8 (Windows 10/11 e kane), WebView2 Runtime (Windows 11 e ka).
- SQL Server (Express) lokal ose ne rrjet, me databazen AVEC (si per IIS).
- Dosja e instalimit duhet te jete e shkrueshme nga perdoruesi (p.sh. `C:\Avec` ose `%LOCALAPPDATA%\Avec`, jo Program Files),
  sepse sajti shkruan ne `App_Data`.

## Avec.exe.config
- `Sajti` - dosja e sajtit (relative ndaj exe ose absolute). Default `Avec`.
- `Porta` - default 8095.
- `Serveri` - nese plotesohet (p.sh. `http://server:8080/`), Avec.exe nuk ndez server: vetem hap AVEC-un ne IIS te klientit
  ne dritare desktop.
- `DevTools` - `true` lejon F12.

## Paketa
`tools\desktop-paketa.ps1 -Dalja <dosje e re>` -> `AvecDesktop\` (Avec.exe + `Avec\` = sajti i kompiluar) dhe zip.
Sekretet (`avecLicense.config`, `machineKey.config`) vihen ne `AvecDesktop\Avec\` per cdo klient, si ne IIS.
