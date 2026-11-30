<#
  Backup offsite i bazave te klienteve ne Google Cloud Storage.

  Cdo nate (Task Scheduler, si SYSTEM):
    1. BACKUP DATABASE ... WITH COPY_ONLY, CHECKSUM ne <workDir>\local
    2. RESTORE VERIFYONLY WITH CHECKSUM (kontroll lokal)
    3. gzip (.bak.gz, ~85% me i vogel; SQL Express nuk ka backup compression)
    4. upload ne gs://<bucket>/daily/<DB>/  (Nearline)
       dhe ne dite te 1-re te muajit edhe ne gs://<bucket>/monthly/<DB>/ (Coldline)
    5. fshin kopjet lokale me te vjetra se localKeepDays

  Service account-i ka vetem roles/storage.objectCreator: mund te shtoje skedare,
  nuk mund te lexoje, mbishkruaje apo fshije. Fshirjen e bejne lifecycle rules.

  Konfigurimi: C:\ProgramData\AvecBackup\config.json (shih config.example.json).
#>
param(
    [string]$ConfigPath = 'C:\ProgramData\AvecBackup\config.json',
    [switch]$ForceMonthly,
    [switch]$SkipUpload
)

$ErrorActionPreference = 'Stop'
$cfg = Get-Content $ConfigPath -Raw | ConvertFrom-Json

$workDir  = if ($cfg.workDir) { $cfg.workDir } else { Split-Path $ConfigPath }
$localDir = Join-Path $workDir 'local'
$logDir   = Join-Path $workDir 'logs'
New-Item -ItemType Directory -Force $localDir, $logDir | Out-Null

$stamp   = Get-Date -Format 'yyyy-MM-dd_HHmm'
$logFile = Join-Path $logDir "backup_$((Get-Date).ToString('yyyy-MM'))-log.txt"

function Write-Log([string]$msg) {
    $line = "$(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')  $msg"
    Add-Content -Path $logFile -Value $line -Encoding UTF8
    Write-Output $line
}

function Write-Event([string]$msg, [string]$type) {
    try { Write-EventLog -LogName Application -Source 'AvecBackup' -EventId $(if ($type -eq 'Error') { 1001 } else { 1000 }) -EntryType $type -Message $msg } catch { }
}

# Thirrje e programeve te jashtme. Ne PowerShell 5.1, stderr i ridrejtuar me 2>&1 kthehet ne
# ErrorRecord dhe me ErrorActionPreference=Stop nderpret skriptin edhe kur programi ka sukses
# (gcloud shkruan mesazhet normale ne stderr). Ketu stderr lexohet si tekst; vendos exit code-i.
function Invoke-Native([string]$exe, [object[]]$argList) {
    $eap = $ErrorActionPreference
    $ErrorActionPreference = 'Continue'
    try { $o = @(& $exe @argList 2>&1 | ForEach-Object { "$_" }) } finally { $ErrorActionPreference = $eap }
    return ,$o
}
$sqlcmd = if ($cfg.sqlcmdPath) { $cfg.sqlcmdPath } else { (Get-Command sqlcmd.exe).Source }
$gcloud = if ($cfg.gcloudPath) { $cfg.gcloudPath } else { 'C:\Program Files (x86)\Google\Cloud SDK\google-cloud-sdk\bin\gcloud.cmd' }

function Invoke-Sql([string]$query, [int]$timeoutSec = 0) {
    $sqlArgs = @('-S', $cfg.sqlInstance, '-C', '-b', '-h', '-1', '-W', '-t', $timeoutSec, '-Q', "SET NOCOUNT ON; $query")
    if ($cfg.sqlUser) {
        $env:SQLCMDPASSWORD = $cfg.sqlPassword
        $sqlArgs = @('-U', $cfg.sqlUser) + $sqlArgs
    } else {
        $sqlArgs = @('-E') + $sqlArgs
    }
    $out = Invoke-Native $sqlcmd $sqlArgs
    if ($LASTEXITCODE -ne 0) { throw "sqlcmd deshtoi ($LASTEXITCODE): $($out -join ' ')" }
    return $out
}

function Compress-Gzip([string]$src, [string]$dst) {
    $in = [IO.File]::OpenRead($src)
    try {
        $out = [IO.File]::Create($dst)
        try {
            $gz = New-Object IO.Compression.GZipStream($out, [IO.Compression.CompressionLevel]::Optimal)
            try { $in.CopyTo($gz, 1MB) } finally { $gz.Dispose() }
        } finally { $out.Dispose() }
    } finally { $in.Dispose() }
}

function Send-ToGcs([string]$file, [string]$dest, [string]$storageClass) {
    # Pa parallel composite upload: ai krijon dhe FSHIN objekte te perkohshme,
    # gje qe objectCreator nuk e lejon.
    $env:CLOUDSDK_CONFIG = Join-Path $workDir 'gcloud-writer'
    $env:CLOUDSDK_STORAGE_PARALLEL_COMPOSITE_UPLOAD_ENABLED = 'False'
    $env:CLOUDSDK_CORE_DISABLE_PROMPTS = '1'
    $out = Invoke-Native $gcloud @('storage', 'cp', $file, $dest, "--storage-class=$storageClass")
    if ($LASTEXITCODE -ne 0) { throw "upload deshtoi per ${dest}: $($out -join ' ')" }
}

# --- aktivizo service account-in (idempotent) ---
if (-not $SkipUpload) {
    $env:CLOUDSDK_CONFIG = Join-Path $workDir 'gcloud-writer'
    $env:CLOUDSDK_CORE_DISABLE_PROMPTS = '1'
    $out = Invoke-Native $gcloud @('auth', 'activate-service-account', '--key-file', $cfg.keyFile)
    if ($LASTEXITCODE -ne 0) {
        $msg = "Backup offsite deshtoi: nuk u aktivizua service account-i nga $($cfg.keyFile): $($out -join ' ')"
        Write-Log $msg
        Write-Event $msg 'Error'
        exit 1
    }
}

# --- lista e bazave ---
$dbs = @()
if ($cfg.databases -contains '*') {
    $exclude = @('master', 'model', 'msdb', 'tempdb') + @($cfg.exclude)
    $all = Invoke-Sql "SELECT name FROM sys.databases WHERE database_id > 4 AND state_desc = 'ONLINE' AND source_database_id IS NULL ORDER BY name"
    $dbs = @($all | Where-Object { $_ -and ($exclude -notcontains $_.Trim()) } | ForEach-Object { $_.Trim() })
} else {
    $dbs = @($cfg.databases)
}

$monthly = $ForceMonthly -or ((Get-Date).Day -eq 1)
$bucket  = $cfg.bucket.TrimEnd('/')
$prefix  = if ($cfg.prefix) { $cfg.prefix.Trim('/') + '/' } else { '' }
$failed  = @()

Write-Log "=== Fillim: $($dbs.Count) baza ($($dbs -join ', ')), mujore=$monthly ==="

foreach ($db in $dbs) {
    $bak = Join-Path $localDir "${db}_$stamp.bak"
    $gz  = "$bak.gz"
    try {
        $t = [Diagnostics.Stopwatch]::StartNew()
        $safeDb  = $db.Replace(']', ']]')
        $safeBak = $bak.Replace("'", "''")
        Invoke-Sql "BACKUP DATABASE [$safeDb] TO DISK = N'$safeBak' WITH COPY_ONLY, CHECKSUM, INIT, FORMAT" | Out-Null
        Invoke-Sql "RESTORE VERIFYONLY FROM DISK = N'$safeBak' WITH CHECKSUM" | Out-Null
        Compress-Gzip $bak $gz
        Remove-Item $bak
        $sizeMb = [math]::Round((Get-Item $gz).Length / 1MB, 1)

        if (-not $SkipUpload) {
            $name = Split-Path $gz -Leaf
            Send-ToGcs $gz "gs://$bucket/${prefix}daily/$db/$name" 'NEARLINE'
            if ($monthly) {
                Send-ToGcs $gz "gs://$bucket/${prefix}monthly/$db/$name" 'COLDLINE'
            }
        }
        Write-Log "OK  $db  $sizeMb MB  $([math]::Round($t.Elapsed.TotalSeconds))s"
    } catch {
        $failed += "$db ($($_.Exception.Message))"
        Write-Log "GABIM  $db  $($_.Exception.Message)"
        if (Test-Path $bak) { Remove-Item $bak -ErrorAction SilentlyContinue }
    }
}

# --- pastrimi lokal ---
$keep = if ($cfg.localKeepDays) { [int]$cfg.localKeepDays } else { 2 }
Get-ChildItem $localDir -File | Where-Object { $_.LastWriteTime -lt (Get-Date).AddDays(-$keep) } | Remove-Item -ErrorAction SilentlyContinue

# --- statusi per monitorim ---
$status = [ordered]@{
    lastRun  = (Get-Date).ToString('s')
    ok       = ($failed.Count -eq 0)
    failed   = $failed
    dbs      = $dbs
    monthly  = $monthly
}
$status | ConvertTo-Json | Set-Content (Join-Path $workDir 'last-run.json') -Encoding UTF8

if ($failed.Count -gt 0) {
    $msg = "Backup offsite deshtoi per: $($failed -join '; '). Shih $logFile"
    Write-Log $msg
    Write-Event $msg 'Error'
    exit 1
}
Write-Log '=== Mbaroi pa gabime ==='
Write-Event "Backup offsite OK: $($dbs -join ', ')" 'Information'
exit 0
