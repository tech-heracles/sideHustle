# Paketa e upgrade-it per nje klient ekzistues (zevendeson paketat me dore si docs/sql/klientet/FatosBregu): databaza
# merr vetem skriptet qe i mungojne (dbo.T_AVEC_SKEMA), sajti zevendesohet me release-in e ri. Alkid e kopjon ne server
# (p.sh. C:\AvecUpgrade\, jo Desktop/Documents) dhe nis UPGRADE.bat si administrator. Shiko docs/upgrade-klienti.md.
#
#   .\tools\db-upgrade\upgrade-paketa.ps1 -Klienti FatosBregu -Dalja C:\Users\CTS\Documents\PosiLagur\upgrade-2027-01-10-FatosBregu `
#       -Server localhost\SQLEXPRESS -Databaza FatosBregu [-Sajti <Avec\ i nje release-paketa>] [-PaSajt] `
#       [-AvecPass <fjalekalimi AVEC i licences>] [-SqlAdmin 'sa:<fjalekalimi>'] [-AvecLicenseConfig ...] [-MachineKeyConfig ...]
#
# Para paketes: provoje mbi nje kopje te backup-it te klientit ne HERACLES:
#   .\tools\db-upgrade\avec-db-upgrade.ps1 -Databaza <kopja> -Kontrollo    (plani)   pastaj pa -Kontrollo -Po (prova)
param(
    [Parameter(Mandatory = $true)] [string] $Klienti,
    [Parameter(Mandatory = $true)] [string] $Dalja,
    [Parameter(Mandatory = $true)] [string] $Server,
    [Parameter(Mandatory = $true)] [string] $Databaza,
    [string] $Sajti = '',
    [switch] $PaSajt,
    [string] $AvecPass = '',
    [string] $SqlAdmin = '',
    [string] $AvecLicenseConfig = '',
    [string] $MachineKeyConfig = '',
    [switch] $PaZip,
    [string] $MSBuild = 'C:\Program Files\Microsoft Visual Studio\2022\Community\MSBuild\Current\Bin\MSBuild.exe'
)
$ErrorActionPreference = 'Stop'
$repo = (Resolve-Path (Join-Path $PSScriptRoot '..\..')).Path
$emri = "AVEC-upgrade-$Klienti-" + (Get-Date -Format 'yyyy-MM-dd')
$paketa = Join-Path $Dalja $emri
if (Test-Path $paketa) { throw "$paketa ekziston: zgjidh nje -Dalja te re" }
$t0 = Get-Date
New-Item -ItemType Directory -Force $paketa | Out-Null

$versioni = (Get-Date -Format 'yyyy.MM.dd.HHmm') + '-' + (git -C $repo rev-parse --short HEAD)
if (-not $PaSajt) {
    "1 sajti"
    if (-not $Sajti) {
        & (Join-Path $repo 'tools\release-paketa.ps1') -Dalja (Join-Path $Dalja 'stage-sajti') -MSBuild $MSBuild -PaZip
        $Sajti = Join-Path $Dalja 'stage-sajti\Avec'
    }
    Copy-Item $Sajti (Join-Path $paketa 'Avec') -Recurse
    $rel = Join-Path $paketa 'Avec\bin\avec-release.json'
    if (Test-Path $rel) { $versioni = (Get-Content $rel -Raw | ConvertFrom-Json).versioni }
    # upgrade-i i databazes udheton me sajtin; nje -Sajti me i vjeter se ky mekanizem nuk e ka: shtohet tani
    if (-not (Test-Path (Join-Path $paketa 'Avec\bin\db-upgrade'))) { & (Join-Path $PSScriptRoot 'kopjo-db-upgrade.ps1') -Dalja (Join-Path $paketa 'Avec\bin\db-upgrade') }
    Copy-Item (Join-Path $repo 'tools\perditesim\upgrade-sajti.ps1') $paketa
    New-Item -ItemType Directory -Force (Join-Path $paketa 'tools') | Out-Null
    Copy-Item (Join-Path $repo 'tools\iis-keep-warm.ps1'), (Join-Path $repo 'tools\iis-riemerto-sajtin.ps1'), (Join-Path $repo 'tools\enkripto-sekretet.ps1') (Join-Path $paketa 'tools')
} else {
    "1 vetem databaza (pa sajt)"
    & (Join-Path $PSScriptRoot 'kopjo-db-upgrade.ps1') -Dalja (Join-Path $paketa 'db-upgrade')
}

"2 UPGRADE.bat, upgrade.json, konfigurimi"
Copy-Item (Join-Path $PSScriptRoot 'UPGRADE.bat'), (Join-Path $PSScriptRoot 'UPGRADE.ps1') $paketa
[ordered]@{ klienti = $Klienti; server = $Server; databaza = $Databaza; versioni = $versioni; krijuar = (Get-Date).ToString('s') } |
    ConvertTo-Json | Set-Content (Join-Path $paketa 'upgrade.json') -Encoding ASCII
$konf = Join-Path $paketa 'konfigurimi'
if ($AvecPass -or $SqlAdmin -or $AvecLicenseConfig -or $MachineKeyConfig) { New-Item -ItemType Directory -Force $konf | Out-Null }
if ($AvecPass) { Set-Content (Join-Path $konf 'avec-sql.txt') $AvecPass -Encoding ASCII -NoNewline }
if ($SqlAdmin) { Set-Content (Join-Path $konf 'sql-admin.txt') $SqlAdmin -Encoding ASCII -NoNewline }
if ($AvecLicenseConfig) { Copy-Item $AvecLicenseConfig (Join-Path $konf 'avecLicense.config') }
if ($MachineKeyConfig) { Copy-Item $MachineKeyConfig (Join-Path $konf 'machineKey.config') }
@(
    "AVEC upgrade - $Klienti",
    "Versioni: $versioni",
    "Databaza: $Server / $Databaza (vetem skriptet qe mungojne, me backup te verifikuar para)",
    "Nisja: UPGRADE.bat > Run as administrator   (vetem plani: UPGRADE.bat -Kontrollo)"
) | Set-Content (Join-Path $paketa 'VERSION.txt') -Encoding utf8

if (-not $PaZip) {
    Add-Type -AssemblyName System.IO.Compression.FileSystem
    $zip = "$paketa.zip"
    [IO.Compression.ZipFile]::CreateFromDirectory($paketa, $zip, [IO.Compression.CompressionLevel]::Optimal, $true)
    "   $zip ({0:N0} MB)" -f ((Get-Item $zip).Length / 1MB)
}
"Gati per {0:N1} min: {1}" -f ((Get-Date) - $t0).TotalMinutes, $paketa
if ($AvecPass -or $SqlAdmin -or $AvecLicenseConfig) { 'Paketa ka sekrete (konfigurimi\): mbaje vetem ne PosiLagur / USB.' }
