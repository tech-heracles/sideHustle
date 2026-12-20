# Upgrade i AVEC ne serverin e klientit: databaza (vetem skriptet qe mungojne) + sajti. Nisja: UPGRADE.bat (si administrator).
# Paketa (tools\db-upgrade\upgrade-paketa.ps1): UPGRADE.bat, UPGRADE.ps1, upgrade.json (serveri, databaza), Avec\ (sajti, me
# bin\db-upgrade\ = upgrade-i i databazes) ose db-upgrade\ (paketa vetem per databazen), upgrade-sajti.ps1, konfigurimi\.
#   1. ndalon app pool-et e AVEC (asnje perdorues gjate upgrade-it)
#   2. avec-db-upgrade.ps1: backup i verifikuar + skriptet qe mungojne (i rinisshem: nisja e dyte vazhdon aty ku mbeti)
#   3. upgrade-sajti.ps1: sajti i ri ne C:\Sites\Avec (i vjetri mbetet si <dosja>-old-<data>)
# Nese hapi 2 deshton, sajti i vjeter mbetet i paprekur: rregullo dhe nis perseri UPGRADE.bat (ose nis pool-in e vjeter).
param(
    [string] $Server = '',
    [string] $Databaza = '',
    [string] $SqlUser = '',
    [string] $SqlPass = '',
    [switch] $Kontrollo,
    [switch] $VetemDb,
    [switch] $VetemSajti,
    [string[]] $ShenoSiTeKryer = @()
)
$ErrorActionPreference = 'Stop'
$here = $PSScriptRoot
$admin = ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)
if (-not $admin) { throw 'Hape si administrator (UPGRADE.bat > Run as administrator).' }
$cfgF = Join-Path $here 'upgrade.json'
$cfg = if (Test-Path $cfgF) { Get-Content $cfgF -Raw | ConvertFrom-Json } else { $null }
if (-not $Server) { $Server = $cfg.server }
if (-not $Databaza) { $Databaza = $cfg.databaza }
$runner = @((Join-Path $here 'Avec\bin\db-upgrade\avec-db-upgrade.ps1'), (Join-Path $here 'db-upgrade\avec-db-upgrade.ps1')) | Where-Object { Test-Path $_ } | Select-Object -First 1
$kaSajt = Test-Path (Join-Path $here 'Avec\Web.config')
if ($cfg) { Write-Host "Klienti: $($cfg.klienti)   paketa: $($cfg.versioni)" }

if (-not $VetemSajti) {
    if (-not $Server -or -not $Databaza) { throw 'Jep -Server dhe -Databaza (ose upgrade.json ne paketen)' }
    if (-not $runner) { throw 'Paketa nuk ka upgrade-in e databazes (Avec\bin\db-upgrade ose db-upgrade\)' }
    # Windows authentication; nese nuk eshte sysadmin, login-i i konfigurimi\sql-admin.txt (perdoruesi:fjalekalimi)
    if (-not $SqlUser) {
        $sa = 0
        try {
            $c = New-Object Data.SqlClient.SqlConnection "Data Source=$Server;Initial Catalog=master;Integrated Security=SSPI;Connect Timeout=15"
            $c.Open(); $k = $c.CreateCommand(); $k.CommandText = "SELECT IS_SRVROLEMEMBER('sysadmin')"; $sa = [int]$k.ExecuteScalar(); $c.Close()
        } catch {}
        if ($sa -ne 1) {
            $f = Join-Path $here 'konfigurimi\sql-admin.txt'
            if (-not (Test-Path $f)) { throw "Windows authentication nuk mjafton per ${Server}: jep -SqlUser sa -SqlPass <fjalekalimi>" }
            $SqlUser, $SqlPass = (Get-Content $f -Raw).Trim() -split ':', 2
            Write-Host "Lidhja me SQL: $SqlUser (Windows authentication nuk eshte sysadmin)"
        }
    }
    $dbArgs = @{ Server = $Server; Databaza = $Databaza; Po = $true; Paketa = "$($cfg.versioni)"; ShenoSiTeKryer = $ShenoSiTeKryer }
    if ($SqlUser) { $dbArgs.SqlUser = $SqlUser; $dbArgs.SqlPass = $SqlPass }
    $avecF = Join-Path $here 'konfigurimi\avec-sql.txt'
    if (Test-Path $avecF) { $dbArgs.AvecPass = (Get-Content $avecF -Raw).Trim() }
    if ($Kontrollo) { & $runner @dbArgs -Kontrollo; return }

    Import-Module WebAdministration
    foreach ($s in @(Get-Website | Where-Object { (Split-Path ([Environment]::ExpandEnvironmentVariables($_.physicalPath)).TrimEnd('\') -Leaf) -match '^(AlphaWeb|Avec)' })) {
        if ((Get-WebAppPoolState -Name $s.applicationPool).Value -ne 'Stopped') {
            Write-Host "Ndalohet app pool-i $($s.applicationPool) (sajti $($s.Name))"
            Stop-WebAppPool -Name $s.applicationPool
        }
    }
    Start-Sleep 5
    & $runner @dbArgs
}
if ($Kontrollo) { return }
if ($kaSajt -and -not $VetemDb) {
    & (Join-Path $here 'upgrade-sajti.ps1')
} elseif (-not $VetemSajti) {
    Import-Module WebAdministration
    foreach ($s in @(Get-Website | Where-Object { (Split-Path ([Environment]::ExpandEnvironmentVariables($_.physicalPath)).TrimEnd('\') -Leaf) -match '^(AlphaWeb|Avec)' })) {
        if ((Get-WebAppPoolState -Name $s.applicationPool).Value -ne 'Started') { Write-Host "Niset app pool-i $($s.applicationPool)"; Start-WebAppPool -Name $s.applicationPool }
    }
}
Write-Host ''
Write-Host 'GATI. Kontrollo: hyrja, nje fature shitje, nje dokument magazine, nje arketim.' -ForegroundColor Green
