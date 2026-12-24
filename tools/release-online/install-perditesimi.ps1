<#
  Instalon perditesimin automatik te AVEC Accounting ne serverin e klientit. PowerShell si Administrator:

    .\install-perditesimi.ps1 -KeyFile .\release-reader-<klienti>.json [-Sajti C:\Sites\Avec] [-AppPool AvecPool]
                              [-UrlKontrolli http://localhost/Prezantohu.aspx] [-Ora 02:30] [-Kanali stable]

  Ben:
    - kopjon perditeso-avec.ps1 ne C:\ProgramData\AvecUpdate\scripts dhe celesin si reader-key.json
    - shkruan config.json (nese nuk ekziston, ose me -OverwriteConfig)
    - mbyll dosjen: vetem SYSTEM dhe Administrators
    - regjistron burimin 'AvecUpdate' ne Event Log (2000 ok, 2001 deshtoi dhe sajti u rikthye, 2002 rikthimi deshtoi)
    - detyra 'AVEC Perditesimi' ne Task Scheduler, cdo dite ne -Ora, si SYSTEM (me -PaDetyre: vetem me dore);
      PC i fikur ne ate ore: nis sapo ndizet (StartWhenAvailable); ne gjume: e zgjon (WakeToRun, kerkon
      'Allow wake timers' te Power Options); edhe me bateri
    - provon menjehere leximin e versionit ne dispozicion (-VetemKontrollo)
#>
param(
    [Parameter(Mandatory)] [string]$KeyFile,
    [string]$Bucket = 'avec-release-poss-66570',
    [string]$Kanali = 'stable',
    [string]$Sajti = 'C:\Sites\Avec',
    [string]$AppPool = 'AvecPool',
    [string]$UrlKontrolli = 'http://localhost/Prezantohu.aspx',
    [string]$Ora = '02:30',
    [string]$Root = 'C:\ProgramData\AvecUpdate',
    [switch]$PaDetyre,
    [switch]$PaZbritje,      # server zhvillimi: mos e zevendeso nje build me te ri me versionin me te vjeter te kanalit
    [switch]$OverwriteConfig
)
$ErrorActionPreference = 'Stop'
$isAdmin = ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)
if (-not $isAdmin) { throw 'Ekzekutoje si Administrator (PowerShell -> Run as administrator).' }
if (-not (Test-Path (Join-Path $env:windir 'System32\inetsrv\appcmd.exe'))) { throw 'IIS (appcmd.exe) nuk u gjet ne kete server' }
if (-not (Test-Path $Sajti)) { throw "Sajti $Sajti nuk ekziston: instalo heren e pare paketen sipas docs/go-live.md, seksioni 5" }

$here = Split-Path -Parent $MyInvocation.MyCommand.Path
$scripts = Join-Path $Root 'scripts'
New-Item -ItemType Directory -Force $Root, $scripts, (Join-Path $Root 'logs'), (Join-Path $Root 'shkarkime') | Out-Null
Copy-Item (Join-Path $here 'perditeso-avec.ps1') $scripts -Force
$key = Join-Path $Root 'reader-key.json'
if ((Resolve-Path $KeyFile).Path -ne $key) { Copy-Item $KeyFile $key -Force }

$configPath = Join-Path $Root 'config.json'
if (-not (Test-Path $configPath) -or $OverwriteConfig) {
    $c = Get-Content (Join-Path $here 'config.example.json') -Raw | ConvertFrom-Json
    $c.bucket = $Bucket; $c.kanali = $Kanali; $c.keyFile = $key; $c.sajti = $Sajti; $c.appPool = $AppPool
    $c.urlKontrolli = $UrlKontrolli; $c.workDir = $Root
    if ($PaZbritje) { $c | Add-Member -Force NoteProperty paZbritje $true }
    $c | ConvertTo-Json | Set-Content $configPath -Encoding UTF8
    Write-Host "Config: $configPath"
} else {
    # instalim i ri i sajtit (INSTALO-AVEC.bat nga nje pakete e re): rruga/pool/porta ndryshojne, kanali dhe versioniFiks mbeten
    $c = Get-Content $configPath -Raw | ConvertFrom-Json
    $c.keyFile = $key; $c.sajti = $Sajti; $c.appPool = $AppPool; $c.urlKontrolli = $UrlKontrolli
    if ($PaZbritje) { $c | Add-Member -Force NoteProperty paZbritje $true }
    $c | ConvertTo-Json | Set-Content $configPath -Encoding UTF8
    Write-Host "Config ekzistues u perditesua (sajti, pool, url; kanali '$($c.kanali)' mbetet): $configPath"
}

icacls $Root /inheritance:r /grant:r 'SYSTEM:(OI)(CI)F' 'Administrators:(OI)(CI)F' | Out-Null
if (-not [Diagnostics.EventLog]::SourceExists('AvecUpdate')) { New-EventLog -LogName Application -Source 'AvecUpdate' }

if (-not $PaDetyre) {
    $principal = New-ScheduledTaskPrincipal -UserId 'SYSTEM' -LogonType ServiceAccount -RunLevel Highest
    $settings = New-ScheduledTaskSettingsSet -StartWhenAvailable -WakeToRun -AllowStartIfOnBatteries -DontStopIfGoingOnBatteries -ExecutionTimeLimit (New-TimeSpan -Hours 2) -MultipleInstances IgnoreNew
    $action = New-ScheduledTaskAction -Execute 'powershell.exe' -Argument "-NoProfile -ExecutionPolicy Bypass -File `"$scripts\perditeso-avec.ps1`""
    Register-ScheduledTask -TaskName 'AVEC Perditesimi' -Action $action -Principal $principal -Settings $settings `
        -Trigger (New-ScheduledTaskTrigger -Daily -At $Ora) -Description 'Perditesimi automatik i AVEC Accounting nga GCS (tools/release-online)' -Force | Out-Null
    Write-Host "Detyra 'AVEC Perditesimi' cdo dite ne $Ora."
}

Write-Host ''
Write-Host 'Prova e lidhjes me bucket-in:'
& powershell.exe -NoProfile -ExecutionPolicy Bypass -File "$scripts\perditeso-avec.ps1" -VetemKontrollo
if ($LASTEXITCODE -ne 0) { throw "Prova deshtoi: shih $Root\logs" }
Write-Host ''
Write-Host "Perditeso tani: Start-ScheduledTask 'AVEC Perditesimi'  (ose $scripts\perditeso-avec.ps1). Rikthim: perditeso-avec.ps1 -Rikthe"
