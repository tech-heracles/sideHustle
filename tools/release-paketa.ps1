# Nderton paketen e release-it te AVEC Accounting per nje server klienti, te kompiluar paraprakisht: serveri i klientit
# nuk kompilon asgje ne hapjen e pare (faqet, kontrollet dhe Global.asax jane ne bin\App_Web_*.dll).
#
#   1. publish i PlatinumWeb (Release, _WPPCopyWebApplication) ne <Dalja>\stage\publish
#   2. shton skedaret qe jane ne git por qe csproj nuk i ka si "Content" (css, imazhe, tema jQuery, ...) dhe
#      Microsoft.SqlServer.Types.dll (ne PC-ne e zhvillimit vjen nga GAC, ne serverin e klientit jo domosdo)
#   3. aspnet_compiler -v / -p <publish> <Dalja>\Avec   (pa -u: edhe markup-i i .aspx kompilohet; .aspx mbeten
#      vetem si shenja. Pasoje: ne kete sajt nuk mund te ndryshohet/shtohet nje .aspx vec e vec - cdo perditesim behet
#      me paketen e plote. Me -Perditesueshem perdoret -u: .aspx mbeten te plota dhe kompilohen ne serverin e klientit
#      ne hapjen e pare te seciles faqe, pra fitimi eshte me i vogel.)
#   3b. bin\db-upgrade\ = tools\db-upgrade\avec-db-upgrade.ps1 + manifest + skriptet (upgrade-i i databazes, i padukshem ne IIS)
#   4. VERSION.txt, bin\avec-release.json (versioni qe lexon perditesuesi i klientit) dhe zip
#   5. me -Publiko: ngarkon zip-in ne bucket-in e release-ve dhe e ben versionin aktual te kanalit (-Kanali, default
#      stable); serverat e klienteve me tools\release-online e instalojne vete naten (docs/go-live.md, seksioni 10)
#
# Sekretet NUK futen ne pakete: connectionStrings.config, machineKey.config, avecLicense.config (vetem *.example.config).
# Ne serverin e klientit keto mbeten ato qe ka ai (shih docs/go-live.md).
#
# Perdorimi (nga rrenja e repo-s, ne nje PowerShell te zakonshem; MSBuild i VS2022):
#   .\tools\release-paketa.ps1 -Dalja C:\Users\CTS\Documents\PosiLagur\release-2026-11-29
#   .\tools\release-paketa.ps1 -Dalja <dosje e re> -Publiko [-Kanali test] [-Shenime '...']
param(
    [Parameter(Mandatory = $true)] [string] $Dalja,
    [string] $MSBuild = 'C:\Program Files\Microsoft Visual Studio\2022\Community\MSBuild\Current\Bin\MSBuild.exe',
    [switch] $Perditesueshem,
    [switch] $PaZip,
    [switch] $Publiko,
    [string] $Kanali = 'stable',
    [string] $Shenime = ''
)
$ErrorActionPreference = 'Stop'
$repo = Split-Path $PSScriptRoot -Parent
$web = Join-Path $repo 'PlatinumWeb'
$stage = Join-Path $Dalja 'stage\publish'
$sajti = Join-Path $Dalja 'Avec'
$compiler = Join-Path $env:windir 'Microsoft.NET\Framework64\v4.0.30319\aspnet_compiler.exe'
foreach ($d in $stage, $sajti) {
    if (Test-Path $d) { throw "$d ekziston: zgjidh nje dosje -Dalja te re (skripti nuk fshin asgje)" }
}
if ($Publiko -and ($PaZip -or $Perditesueshem)) { throw '-Publiko kerkon paketen e plote me zip (pa -PaZip, pa -Perditesueshem)' }
$t0 = Get-Date
$versioni = Get-Date -Format 'yyyy.MM.dd.HHmm'

"1/4 publish (Release)"
& (Join-Path $PSScriptRoot 'merr-referenca-net48.ps1')
# paketat NuGet (edhe projektet SDK si Avec.Core): nje klon i paster i repo-s nuk i ka obj\project.assets.json
& $MSBuild (Join-Path $repo 'PlatinumWeb.sln') -t:Restore -p:RestorePackagesConfig=true -v:m -nologo
if ($LASTEXITCODE -ne 0) { throw "NuGet restore deshtoi ($LASTEXITCODE)" }
& $MSBuild (Join-Path $web 'PlatinumWeb.csproj') '-t:Build;_WPPCopyWebApplication' '-p:Configuration=Release' "-p:WebProjectOutputDir=$stage" -m -v:m -nologo
if ($LASTEXITCODE -ne 0) { throw "MSBuild deshtoi ($LASTEXITCODE)" }

"2/4 skedaret e git-it qe publish-i nuk i kopjon"
$perjashto = '\.(cs|csproj|user|vspscc|pubxml|sln|resx\.cs)$|^(obj|bin|Properties)/|^Web\.(Debug|Release)\.config$|^(connectionStrings|machineKey|avecLicense)\.config$'
$shtuar = 0
Push-Location $repo
try {
    foreach ($f in (git ls-files -- PlatinumWeb)) {
        $rel = $f.Substring('PlatinumWeb/'.Length)
        if ($rel -match $perjashto) { continue }
        $dst = Join-Path $stage ($rel -replace '/', '\')
        if (Test-Path -LiteralPath $dst) { continue }
        New-Item -ItemType Directory -Force (Split-Path $dst -Parent) | Out-Null
        Copy-Item -LiteralPath (Join-Path $repo ($f -replace '/', '\')) $dst
        $shtuar++
    }
    $commit = git rev-parse --short HEAD
    $paster = -not (git status --porcelain -- PlatinumWeb DbCore Web.Framework)
} finally { Pop-Location }
$versioni = "$versioni-$commit"
if ($Publiko -and -not $paster) { throw 'Ka ndryshime te pa-commit-uara: nje release online behet vetem nga nje commit i paster' }
"   $shtuar skedare"
$types = Join-Path $stage 'bin\Microsoft.SqlServer.Types.dll'
if (-not (Test-Path $types)) { Copy-Item (Join-Path $web 'dlls\Microsoft.SqlServer.Types.dll') $types; "   + bin\Microsoft.SqlServer.Types.dll" }
# Fasadat .NET (System.Net.Http 4.2.0.0, System.IO.Compression 4.2.0.0) qe Web.config i ridrejton: build-i me paketen
# ReferenceAssemblies nuk i kopjon (Visual Studio po), dhe pa to Application_Start rrezohet ne nje server me .NET 4.8 te paster.
$fasadat = Join-Path (Split-Path $MSBuild -Parent) '..\..\Microsoft\Microsoft.NET.Build.Extensions\net471\lib'
if (-not (Test-Path $fasadat)) { throw "Mungojne fasadat .NET: $fasadat" }
[xml]$wc = Get-Content (Join-Path $stage 'Web.config')
$ridrejtime = @($wc.configuration.runtime.assemblyBinding.dependentAssembly.assemblyIdentity.name)
foreach ($f in Get-ChildItem $fasadat -Filter *.dll | Where-Object { $ridrejtime -contains $_.BaseName }) {
    $dst = Join-Path $stage "bin\$($f.Name)"
    if (-not (Test-Path $dst)) { Copy-Item $f.FullName $dst; "   + bin\$($f.Name) (fasade)" }
}
foreach ($s in 'connectionStrings.config', 'machineKey.config', 'avecLicense.config') {
    if (Test-Path (Join-Path $stage $s)) { throw "$s eshte ne paketen: nuk duhet te dale nga repo" }
}

"3/4 aspnet_compiler" + $(if ($Perditesueshem) { ' -u (i perditesueshem)' } else { ' (i plote)' })
$argumentet = @('-v', '/', '-p', $stage)
if ($Perditesueshem) { $argumentet += '-u' }
$argumentet += $sajti
& $compiler @argumentet 2>&1 | Where-Object { $_ -notmatch 'warning CS0618' }
if ($LASTEXITCODE -ne 0) { throw "aspnet_compiler deshtoi ($LASTEXITCODE)" }

"   db-upgrade (Avec\bin\db-upgrade: upgrade-i i databazes udheton me cdo sajt, edhe ne release-in online)"
& (Join-Path $PSScriptRoot 'db-upgrade\kopjo-db-upgrade.ps1') -Dalja (Join-Path $sajti 'bin\db-upgrade')
$skemaFundit = ((Get-Content (Join-Path $repo 'docs\sql\upgrade\manifest.json') -Raw -Encoding UTF8 | ConvertFrom-Json).skriptet | Select-Object -Last 1).id
# DRAFT (burimi i .bak-eve te klienteve te rinj) duhet te kete cdo skript te manifest-it
try {
    $c = New-Object Data.SqlClient.SqlConnection 'Data Source=localhost\HERACLES;Initial Catalog=DRAFT;Integrated Security=SSPI;Connect Timeout=5'
    $c.Open(); $k = $c.CreateCommand(); $k.CommandText = "SELECT CASE WHEN OBJECT_ID('dbo.T_AVEC_SKEMA') IS NULL THEN 0 ELSE (SELECT COUNT(*) FROM dbo.T_AVEC_SKEMA WHERE ID = '$skemaFundit') END"
    if ([int]$k.ExecuteScalar() -ne 1) { Write-Warning "DRAFT nuk ka ende skriptin e fundit te manifest-it ($skemaFundit): tools\db-upgrade\avec-db-upgrade.ps1 -Databaza DRAFT" }
    $c.Close()
} catch { "   (DRAFT ne localhost\HERACLES nuk u kontrollua)" }

"4/4 VERSION.txt, avec-release.json dhe zip"
[ordered]@{
    versioni  = $versioni
    commit    = $commit
    data      = (Get-Date).ToString('s')
    kompilimi = $(if ($Perditesueshem) { 'u' } else { 'i plote' })
    paster    = [bool]$paster
    skema     = $skemaFundit
} | ConvertTo-Json | Set-Content (Join-Path $sajti 'bin\avec-release.json') -Encoding ASCII
@(
    "AVEC Accounting - paketa e kompiluar paraprakisht",
    "Versioni: $versioni",
    "Data: $(Get-Date -Format 'yyyy-MM-dd HH:mm')",
    "Commit: $commit" + $(if ($paster) { '' } else { ' (me ndryshime te pa-commit-uara)' }),
    "Skema e databazes: $skemaFundit (upgrade: Avec\bin\db-upgrade\avec-db-upgrade.ps1)",
    "Kompilimi: " + $(if ($Perditesueshem) { 'aspnet_compiler -u (.aspx te plota)' } else { 'aspnet_compiler i plote (.aspx vetem shenja; perditesimet vetem me pakete te plote)' })
) | Set-Content (Join-Path $Dalja 'VERSION.txt') -Encoding utf8
if (-not $PaZip) {
    Add-Type -AssemblyName System.IO.Compression.FileSystem
    $zip = Join-Path $Dalja "Avec-$versioni.zip"
    [IO.Compression.ZipFile]::CreateFromDirectory($sajti, $zip, [IO.Compression.CompressionLevel]::Optimal, $true)
    "   $zip ({0:N0} MB)" -f ((Get-Item $zip).Length / 1MB)
}
if ($Publiko) {
    "5/5 publikimi online"
    & (Join-Path $PSScriptRoot 'release-online\publiko-release.ps1') -Zip $zip -Kanali $Kanali -Shenime $Shenime
}
"Gati per {0:N1} min: {1} (versioni {2})" -f ((Get-Date) - $t0).TotalMinutes, $sajti, $versioni
