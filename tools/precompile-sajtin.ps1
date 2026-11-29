# Kompilon faqet e sajtit (aspx, ascx, master, App_Code, Global.asax) menjehere pas deploy-it, ne vend
# ("in-place precompilation"): aspnet_compiler shkruan te njejtat skedare ne "Temporary ASP.NET Files" qe do te
# shkruante IIS-i me kerkesen e pare. Keshtu perdoruesi i pare nuk pret kompilimin.
#
# Matur ne PC-ne e zhvillimit (faza 6, 2026-11-29): pa kete, pas cdo deploy-i te DLL-ve ose ndryshimi te Web.config,
# faqja e login-it kerkonte 40 s deri ne 2+ min dhe faqet e para disa minuta; me kete (152 s, ne sfond, para se
# te hyje dikush) login-i 7 s dhe faqet e para 2,6-4,4 s.
#
# Nuk ndryshon asgje ne skedaret e sajtit (pa -u / pa dosje destinacioni) dhe nuk kerkon te drejta administratori.
# Perdorimi, pasi DLL-te jane kopjuar dhe app_offline.htm eshte hequr:
#   .\tools\precompile-sajtin.ps1 -Rruga 'C:\Sites\AlphaWeb'
param(
    [string] $Rruga = 'C:\Sites\AlphaWeb',
    [string] $VirtualPath = '/'
)
$ErrorActionPreference = 'Stop'
$compiler = Join-Path $env:windir 'Microsoft.NET\Framework64\v4.0.30319\aspnet_compiler.exe'
if (-not (Test-Path $compiler)) { throw "Nuk gjendet $compiler" }
$t0 = Get-Date
& $compiler -v $VirtualPath -p $Rruga 2>&1 | Where-Object { $_ -notmatch 'warning CS0618' }
$kodi = $LASTEXITCODE
"aspnet_compiler mbaroi per {0:N0} s, kodi {1}" -f ((Get-Date) - $t0).TotalSeconds, $kodi
exit $kodi
