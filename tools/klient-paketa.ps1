# Pergatit paketen e instalimit per nje klient: Alkid e kopjon te C:\Sites\ te serveri dhe nis INSTALO-AVEC.bat
# (tools\instalim\instalo-avec.ps1 ben IIS, SQL, databazen, backup-in ne bucket dhe perditesimin automatik). Shiko docs\instalimi.md.
#
#   .\tools\klient-paketa.ps1 -Klienti FatosBregu -Dalja C:\Users\CTS\Documents\PosiLagur\klient-FatosBregu-2026-12-20 `
#       -Bak <AVEC.bak (DRAFT i paster ose databaza e klientit e pershtatur)> -AvecPass <fjalekalimi i perbashket AVEC> `
#       -AvecLicenseConfig <avecLicense.config i klientit> -MachineKeyConfig <machineKey.config> `
#       -SqlMedia <SQLEXPR_x64_ENU.exe ose dosje me setup.exe> -Bucket avec-backup-<klienti> -BackupKeyDir <dosja me writer/reader-key.json> `
#       [-Instanca localhost\AVEC] [-SqlAdminUser sa -SqlAdminPass ...] [-Databaza AVEC] [-Porta 8080] `
#       [-ReleaseKey <celesat-release\release-reader-<klienti>.json>] [-Sajti <Avec\ i nje release-paketa ekzistuese>] [-SqlCmd sqlcmd.exe]
#
# Paketa ka sekrete (licenca, machineKey, fjalekalimet SQL, celesat e bucket-it): mbaje vetem ne PosiLagur / USB.
param(
    [Parameter(Mandatory = $true)] [string] $Klienti,
    [Parameter(Mandatory = $true)] [string] $Dalja,
    [Parameter(Mandatory = $true)] [string] $Bak,
    [Parameter(Mandatory = $true)] [string] $AvecPass,
    [Parameter(Mandatory = $true)] [string] $AvecLicenseConfig,
    [Parameter(Mandatory = $true)] [string] $MachineKeyConfig,
    [string] $Instanca = 'localhost\AVEC',
    [switch] $PaInstalimSql,          # instanca duhet te ekzistoje (mos instalo SQL Express)
    [string] $SqlAdminUser = '',
    [string] $SqlAdminPass = '',
    [string] $Databaza = 'AVEC',
    [int] $Porta = 8080,
    [string] $SqlMedia,
    [string] $Bucket = '',
    [string] $BackupKeyDir,
    [string] $Sajti,
    [string] $ReleaseKey,             # tools\release-online\gcp-setup-release.ps1 -Klienti <X>: perditesimi automatik
    [string] $SqlCmd,
    [switch] $PaZip,
    [string] $MSBuild = 'C:\Program Files\Microsoft Visual Studio\2022\Community\MSBuild\Current\Bin\MSBuild.exe'
)
$ErrorActionPreference = 'Stop'
$repo = Split-Path $PSScriptRoot -Parent
$emri = "AVEC-$Klienti-" + (Get-Date -Format 'yyyy-MM-dd')
$paketa = Join-Path $Dalja $emri
if (Test-Path $paketa) { throw "$paketa ekziston: zgjidh nje -Dalja te re" }
foreach ($f in $Bak, $AvecLicenseConfig, $MachineKeyConfig) { if (-not (Test-Path $f)) { throw "Mungon $f" } }
if (-not $PaInstalimSql -and -not $SqlMedia) { throw 'Jep -SqlMedia (SQL Server 2025 Express) ose -PaInstalimSql' }
if ($Bucket -and -not (Test-Path (Join-Path $BackupKeyDir 'writer-key.json'))) { throw "Mungon $BackupKeyDir\writer-key.json (tools\backup-offsite\gcp-setup.ps1 -SaPrefix avec-bk-<klienti>)" }
$t0 = Get-Date
New-Item -ItemType Directory -Force $paketa | Out-Null

"1 sajti"
if (-not $Sajti) {
    & (Join-Path $PSScriptRoot 'release-paketa.ps1') -Dalja (Join-Path $Dalja 'stage-sajti') -MSBuild $MSBuild -PaZip
    $Sajti = Join-Path $Dalja 'stage-sajti\Avec'
}
Copy-Item $Sajti (Join-Path $paketa 'Avec') -Recurse
# upgrade-i i databazes: instaluesi e nis pas restore-it (nje .bak me i vjeter se skema e release-it plotesohet vete)
if (Test-Path (Join-Path $paketa 'Avec\bin\db-upgrade')) { Remove-Item (Join-Path $paketa 'Avec\bin\db-upgrade') -Recurse -Force }
& (Join-Path $PSScriptRoot 'db-upgrade\kopjo-db-upgrade.ps1') -Dalja (Join-Path $paketa 'Avec\bin\db-upgrade')
Copy-Item $AvecLicenseConfig (Join-Path $paketa 'Avec\avecLicense.config')
Copy-Item $MachineKeyConfig (Join-Path $paketa 'Avec\machineKey.config')

"2 databaza, SQL, instaluesi"
New-Item -ItemType Directory -Force (Join-Path $paketa 'db'), (Join-Path $paketa 'instalo') | Out-Null
Copy-Item $Bak (Join-Path $paketa "db\$Databaza.bak")
if ($SqlMedia) {
    New-Item -ItemType Directory -Force (Join-Path $paketa 'sql') | Out-Null
    if ((Get-Item $SqlMedia).PSIsContainer) { Copy-Item (Join-Path $SqlMedia '*') (Join-Path $paketa 'sql') -Recurse }
    else { Copy-Item $SqlMedia (Join-Path $paketa 'sql') }
}
Copy-Item (Join-Path $PSScriptRoot 'instalim\INSTALO-AVEC.bat') $paketa
Copy-Item (Join-Path $PSScriptRoot 'instalim\instalo-avec.ps1'), (Join-Path $PSScriptRoot 'enkripto-sekretet.ps1') (Join-Path $paketa 'instalo')
[ordered]@{
    klienti  = $Klienti
    sql      = [ordered]@{ instanca = $Instanca; instaloNeseMungon = (-not $PaInstalimSql); adminUser = $SqlAdminUser; adminPass = $SqlAdminPass; avecUser = 'AVEC'; avecPass = $AvecPass }
    databaza = $Databaza
    bak      = "db\$Databaza.bak"
    iis      = [ordered]@{ sajti = 'Avec'; pool = 'AvecPool'; porta = $Porta; rrjet = $true }
    backup   = [ordered]@{ bucket = $Bucket; ora = '01:30' }
} | ConvertTo-Json -Depth 4 | Set-Content (Join-Path $paketa 'instalo\klienti.json') -Encoding ASCII

if ($Bucket) {
    "3 backup ne bucket ($Bucket)"
    $bk = Join-Path $paketa 'backup'
    New-Item -ItemType Directory -Force $bk | Out-Null
    Copy-Item (Join-Path $PSScriptRoot 'backup-offsite\*') $bk -Exclude 'config.example.json', 'gcp-setup.ps1'
    Copy-Item (Join-Path $BackupKeyDir 'writer-key.json'), (Join-Path $BackupKeyDir 'reader-key.json') $bk
    if ($SqlCmd) { Copy-Item $SqlCmd (Join-Path $bk 'sqlcmd.exe') }
}

if ($ReleaseKey) {
    "4 perditesimi automatik (release online)"
    if (-not (Test-Path $ReleaseKey)) { throw "Mungon $ReleaseKey" }
    $pd = Join-Path $paketa 'perditesimi'
    New-Item -ItemType Directory -Force $pd | Out-Null
    Copy-Item (Join-Path $PSScriptRoot 'release-online\*') $pd -Exclude 'gcp-setup-release.ps1', 'publiko-release.ps1'
    Copy-Item $ReleaseKey (Join-Path $pd 'release-reader-key.json')
} else { "4 KUJDES: pa -ReleaseKey klienti nuk merr perditesime automatike" }

"5 kontrolli i licences"
$lic = [IO.File]::ReadAllText((Join-Path $paketa 'Avec\avecLicense.config'))
if ($lic -match 'dpapi:') { throw 'avecLicense.config ka vlera dpapi: (te enkriptuara per nje server tjeter): jep versionin e pa-enkriptuar; instaluesi e enkripton te klienti' }
foreach ($k in 'AvecInstallationId', 'AvecInstallationKey') {
    if ($lic -notmatch ('key="' + $k + '"\s+value="[^"]+"')) { throw "avecLicense.config: $k eshte bosh" }
}
"   Licenca ne Firebase duhet te kete instance = '" + $(if ($Instanca -match '\\(.+)$') { $Matches[1] } else { '' }) + "' dhe database = '$Databaza'"

if (-not $PaZip) {
    Add-Type -AssemblyName System.IO.Compression.FileSystem
    $zip = "$paketa.zip"
    [IO.Compression.ZipFile]::CreateFromDirectory($paketa, $zip, [IO.Compression.CompressionLevel]::Optimal, $true)
    "   $zip ({0:N0} MB)" -f ((Get-Item $zip).Length / 1MB)
}
"Gati per {0:N1} min: {1}. Te klienti: kopjoje te C:\Sites\ dhe nis INSTALO-AVEC.bat" -f ((Get-Date) - $t0).TotalMinutes, $paketa
