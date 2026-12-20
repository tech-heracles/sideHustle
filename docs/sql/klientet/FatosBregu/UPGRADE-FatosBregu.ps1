# Upgrade i plote i Fatos Bregut (2026-12-20): databaza + sajti, me nje komande. Nisja: UPGRADE.bat (si administrator).
#   1. ndalon app pool-in e AVEC (asnje perdorues gjate upgrade-it)
#   2. db-upgrade\UPGRADE-DB.ps1: backup i plote + 19 skriptet + login-i AVEC i licences
#   3. upgrade-sajti.ps1: sajti i ri ne C:\Sites\Avec (i vjetri mbetet si <dosja>-old-<data>), konfigurimet, IIS, nisja
# Nese deshton hapi 2, sajti i vjeter mbetet i paprekur: nis perseri pool-in e vjeter ose rregullo dhe rinis.
param(
    [string] $Server = 'localhost\SQLEXPRESS',
    [string] $Database = 'FatosBregu',
    [string] $SqlUser = '',
    [string] $SqlPass = '',
    [string] $NgaSkripti = '',
    [switch] $VetemDb,
    [switch] $VetemSajti
)
$ErrorActionPreference = 'Stop'
$here = $PSScriptRoot
$admin = ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)
if (-not $admin) { throw 'Hape si administrator (UPGRADE.bat > Run as administrator).' }
$avecPass = (Get-Content (Join-Path $here 'konfigurimi\avec-sql.txt') -Raw).Trim()

if (-not $VetemSajti) {
    # Windows authentication; nese nuk lejohet, login-i sa i konfigurimit te vjeter
    if (-not $SqlUser) {
        & sqlcmd -S $Server -E -C -b -Q "SET NOCOUNT ON; IF IS_SRVROLEMEMBER('sysadmin') <> 1 RAISERROR('jo sysadmin', 16, 1)" 2>&1 | Out-Null
        if ($LASTEXITCODE -ne 0) {
            $f = Join-Path $here 'konfigurimi\sql-admin.txt'
            if (-not (Test-Path $f)) { throw "Windows authentication nuk mjafton per ${Server}: jep -SqlUser sa -SqlPass <fjalekalimi>" }
            $SqlUser, $SqlPass = (Get-Content $f -Raw).Trim() -split ':', 2
            Write-Host "Lidhja me SQL: $SqlUser (Windows authentication nuk eshte sysadmin)"
        }
    }
    Import-Module WebAdministration
    foreach ($s in @(Get-Website | Where-Object { (Split-Path ([Environment]::ExpandEnvironmentVariables($_.physicalPath)).TrimEnd('\') -Leaf) -match '^(AlphaWeb|Avec)' })) {
        Write-Host "Ndalohet app pool-i $($s.applicationPool) (sajti $($s.Name))"
        if ((Get-WebAppPoolState -Name $s.applicationPool).Value -ne 'Stopped') { Stop-WebAppPool -Name $s.applicationPool }
    }
    Start-Sleep 5
    $dbArgs = @{ Server = $Server; Database = $Database; AvecPass = $avecPass }
    if ($SqlUser) { $dbArgs.SqlUser = $SqlUser; $dbArgs.SqlPass = $SqlPass }
    if ($NgaSkripti) { $dbArgs.NgaSkripti = $NgaSkripti }
    & (Join-Path $here 'db-upgrade\UPGRADE-DB.ps1') @dbArgs
}
if (-not $VetemDb) {
    & (Join-Path $here 'upgrade-sajti.ps1')
}
Write-Host ''
Write-Host 'GATI. Kontrollo: hyrja me konfig, kompania "Fatos Bregu", nje fature shitje, nje dokument magazine, nje raport.' -ForegroundColor Green
