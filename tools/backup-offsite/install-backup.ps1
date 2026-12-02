<#
  Instalon backup-in offsite ne kete PC/server. Ekzekutohet si Administrator,
  PASI gcp-setup.ps1 ka krijuar bucket-in dhe celesat ne C:\ProgramData\AvecBackup.

    .\install-backup.ps1 -Bucket avec-backup-xxx -SqlPassword '...' -Databases DRAFT,web_vg

  Ben:
    - kopjon skriptet ne C:\ProgramData\AvecBackup\scripts (qe te mos varen nga repo)
    - shkruan config.json (nese nuk ekziston, ose me -OverwriteConfig)
    - mbyll aksesin: config + celesat vetem SYSTEM dhe Administrators;
      sherbimi i SQL Server ka Modify vetem ne local\ dhe verify\
    - regjistron burimin 'AvecBackup' ne Event Log
    - krijon 2 detyra ne Task Scheduler (si SYSTEM, ekzekutohen edhe nese PC u ndez me vone):
        AVEC Backup Offsite   cdo dite ne -DailyAt (default 01:30)
        AVEC Restore Verify   cdo muaj diten -VerifyDay (default 5) ne 03:00
#>
param(
    [Parameter(Mandatory)] [string]$Bucket,
    [string]$SqlPassword,
    [string]$SqlInstance = 'localhost\HERACLES',
    [string]$SqlUser = 'AVEC',
    [string[]]$Databases = @('DRAFT'),
    [string]$SqlServiceAccount = 'NT Service\MSSQL$HERACLES',
    [string]$DailyAt = '01:30',
    [int]$VerifyDay = 5,
    [string]$Root = 'C:\ProgramData\AvecBackup',
    [switch]$OverwriteConfig
)

$ErrorActionPreference = 'Stop'
$isAdmin = ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)
if (-not $isAdmin) { throw 'Ekzekutoje si Administrator (PowerShell -> Run as administrator).' }

$here    = Split-Path -Parent $MyInvocation.MyCommand.Path
$scripts = Join-Path $Root 'scripts'
New-Item -ItemType Directory -Force $Root, $scripts, (Join-Path $Root 'local'), (Join-Path $Root 'verify'), (Join-Path $Root 'logs') | Out-Null

Copy-Item (Join-Path $here 'backup-offsite.ps1'), (Join-Path $here 'restore-verify.ps1'), (Join-Path $here 'gcs-rest.ps1'), (Join-Path $here 'lifecycle.json') $scripts -Force

foreach ($k in 'writer-key.json', 'reader-key.json') {
    if (-not (Test-Path (Join-Path $Root $k))) { throw "Mungon $Root\$k. Ekzekuto me pare gcp-setup.ps1." }
}

$configPath = Join-Path $Root 'config.json'
if (-not (Test-Path $configPath) -or $OverwriteConfig) {
    if (-not $SqlPassword) { throw 'Jep -SqlPassword (ose lere bosh -SqlUser per Windows auth te SYSTEM).' }
    [ordered]@{
        sqlInstance   = $SqlInstance
        sqlUser       = $SqlUser
        sqlPassword   = $SqlPassword
        databases     = $Databases
        exclude       = @()
        bucket        = $Bucket
        prefix        = ''
        keyFile       = Join-Path $Root 'writer-key.json'
        readerKeyFile = Join-Path $Root 'reader-key.json'
        localKeepDays = 2
        workDir       = $Root
    } | ConvertTo-Json | Set-Content $configPath -Encoding UTF8
    Write-Host "Config: $configPath"
} else {
    Write-Host "Config ekziston, nuk preket: $configPath (perdor -OverwriteConfig per ta rishkruar)"
}

# --- ACL ---
icacls $Root /inheritance:r /grant:r 'SYSTEM:(OI)(CI)F' 'Administrators:(OI)(CI)F' | Out-Null
foreach ($d in 'local', 'verify') {
    icacls (Join-Path $Root $d) /grant "${SqlServiceAccount}:(OI)(CI)M" | Out-Null
}

# --- Event Log ---
if (-not [Diagnostics.EventLog]::SourceExists('AvecBackup')) {
    New-EventLog -LogName Application -Source 'AvecBackup'
}

# --- Task Scheduler ---
$principal = New-ScheduledTaskPrincipal -UserId 'SYSTEM' -LogonType ServiceAccount -RunLevel Highest
$settings  = New-ScheduledTaskSettingsSet -StartWhenAvailable -ExecutionTimeLimit (New-TimeSpan -Hours 6) -MultipleInstances IgnoreNew

$daily = New-ScheduledTaskAction -Execute 'powershell.exe' -Argument "-NoProfile -ExecutionPolicy Bypass -File `"$scripts\backup-offsite.ps1`""
Register-ScheduledTask -TaskName 'AVEC Backup Offsite' -Action $daily -Principal $principal -Settings $settings `
    -Trigger (New-ScheduledTaskTrigger -Daily -At $DailyAt) -Description 'Backup i bazave + upload ne GCS (tools/backup-offsite)' -Force | Out-Null

# New-ScheduledTaskTrigger nuk ka trigger mujor: krijohet me schtasks dhe pastaj i vendosen settings.
$verifyCmd = "powershell.exe -NoProfile -ExecutionPolicy Bypass -File `"$scripts\restore-verify.ps1`""
schtasks /Create /F /TN 'AVEC Restore Verify' /SC MONTHLY /D $VerifyDay /ST 03:00 /RU SYSTEM /RL HIGHEST /TR $verifyCmd | Out-Null
if ($LASTEXITCODE -ne 0) { throw 'schtasks deshtoi per AVEC Restore Verify' }
Set-ScheduledTask -TaskName 'AVEC Restore Verify' -Settings $settings | Out-Null

Write-Host ''
Write-Host "Instaluar. Detyrat: 'AVEC Backup Offsite' ($DailyAt cdo dite), 'AVEC Restore Verify' (dita $VerifyDay e muajit, 03:00)."
Write-Host "Prove tani:  Start-ScheduledTask 'AVEC Backup Offsite'  pastaj shih $Root\logs dhe $Root\last-run.json"
