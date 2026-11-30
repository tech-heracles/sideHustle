<#
  Kontrolli mujor qe backup-et offsite rikthehen vertet.

  Per cdo baze ne config:
    1. gjen backup-in me te ri ne gs://<bucket>/daily/<DB>/ (me service account-in reader)
    2. alarm nese eshte me i vjeter se MaxAgeHours
    3. e shkarkon, e shpaketon, e rikthen si [verify_<DB>] me MOVE ne <workDir>\verify
    4. DBCC CHECKDB + numri i tabelave krahasuar me bazen live
    5. fshin bazen e perkohshme dhe skedaret

  Raporti: <workDir>\logs\restore-verify_<data>.txt, plus Event Log (AvecBackup).
  Per prove pa GCS: -LocalFile <rruga e .bak.gz ose .bak> -Databases <DB>
#>
param(
    [string]$ConfigPath = 'C:\ProgramData\AvecBackup\config.json',
    [string[]]$Databases,
    [string]$LocalFile,
    [int]$MaxAgeHours = 36
)

$ErrorActionPreference = 'Stop'
$cfg = Get-Content $ConfigPath -Raw | ConvertFrom-Json

$workDir   = if ($cfg.workDir) { $cfg.workDir } else { Split-Path $ConfigPath }
$verifyDir = Join-Path $workDir 'verify'
$logDir    = Join-Path $workDir 'logs'
New-Item -ItemType Directory -Force $verifyDir, $logDir | Out-Null
$report = Join-Path $logDir "restore-verify_$(Get-Date -Format 'yyyy-MM-dd_HHmm').txt"

function Write-Log([string]$msg) {
    $line = "$(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')  $msg"
    Add-Content -Path $report -Value $line -Encoding UTF8
    Write-Output $line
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

function Invoke-Sql([string]$query) {
    $sqlArgs = @('-S', $cfg.sqlInstance, '-C', '-b', '-h', '-1', '-W', '-s', '|', '-t', 0, '-Q', "SET NOCOUNT ON; $query")
    if ($cfg.sqlUser) { $env:SQLCMDPASSWORD = $cfg.sqlPassword; $sqlArgs = @('-U', $cfg.sqlUser) + $sqlArgs }
    else { $sqlArgs = @('-E') + $sqlArgs }
    $out = Invoke-Native $sqlcmd $sqlArgs
    if ($LASTEXITCODE -ne 0) { throw "sqlcmd deshtoi ($LASTEXITCODE): $($out -join ' ')" }
    return @($out | Where-Object { $_ -ne $null -and "$_".Trim() -ne '' } | ForEach-Object { "$_" })
}

function Expand-Gzip([string]$src, [string]$dst) {
    $in = [IO.File]::OpenRead($src)
    try {
        $gz = New-Object IO.Compression.GZipStream($in, [IO.Compression.CompressionMode]::Decompress)
        try {
            $out = [IO.File]::Create($dst)
            try { $gz.CopyTo($out, 1MB) } finally { $out.Dispose() }
        } finally { $gz.Dispose() }
    } finally { $in.Dispose() }
}

function Invoke-Gcloud {
    $env:CLOUDSDK_CONFIG = Join-Path $workDir 'gcloud-reader'
    $env:CLOUDSDK_CORE_DISABLE_PROMPTS = '1'
    $out = Invoke-Native $gcloud $args
    if ($LASTEXITCODE -ne 0) { throw "gcloud $($args -join ' '): $($out -join ' ')" }
    return $out
}

if (-not $Databases) {
    $Databases = if ($cfg.databases -contains '*') {
        throw 'Me databases = "*" jep listen me -Databases'
    } else { @($cfg.databases) }
}

if (-not $LocalFile) {
    Invoke-Gcloud auth activate-service-account --key-file $cfg.readerKeyFile | Out-Null
}

$bucket = $cfg.bucket.TrimEnd('/')
$prefix = if ($cfg.prefix) { $cfg.prefix.Trim('/') + '/' } else { '' }
$failed = @()

Write-Log "=== Restore-verify: $($Databases -join ', ') ==="

foreach ($db in $Databases) {
    $tmpDb = "verify_$db"
    $files = @()
    try {
        $t = [Diagnostics.Stopwatch]::StartNew()

        # 1-2. gjej dhe shkarko backup-in me te ri
        if ($LocalFile) {
            $gzPath = $LocalFile
            $objName = $LocalFile
        } else {
            $objs = @(Invoke-Gcloud storage ls --long "gs://$bucket/${prefix}daily/$db/" |
                Where-Object { $_ -match '\s(gs://\S+\.bak\.gz)$' } |
                ForEach-Object {
                    $p = ($_.Trim() -split '\s+')
                    [pscustomobject]@{ Size = [int64]$p[0]; Created = [datetime]$p[1]; Url = $p[2] }
                } | Sort-Object Created)
            if ($objs.Count -eq 0) { throw "Asnje backup ne gs://$bucket/${prefix}daily/$db/" }
            $latest = $objs[-1]
            $ageH = [math]::Round(((Get-Date).ToUniversalTime() - $latest.Created.ToUniversalTime()).TotalHours, 1)
            Write-Log "    $db  me i riu: $($latest.Url)  ($([math]::Round($latest.Size/1MB,1)) MB, $ageH ore)  gjithsej $($objs.Count) ditore"
            if ($ageH -gt $MaxAgeHours) { throw "Backup-i me i ri eshte $ageH ore i vjeter (> $MaxAgeHours)" }
            $gzPath = Join-Path $verifyDir (Split-Path $latest.Url -Leaf)
            $files += $gzPath
            Invoke-Gcloud storage cp $latest.Url $gzPath | Out-Null
            $objName = $latest.Url
        }

        # 3. shpaketo dhe rikthe
        if ($gzPath -like '*.gz') {
            $bak = Join-Path $verifyDir "$tmpDb.bak"
            Expand-Gzip $gzPath $bak
            $files += $bak
        } else { $bak = $gzPath }
        $safeBak = $bak.Replace("'", "''")

        $moves = @()
        $i = 0
        foreach ($row in (Invoke-Sql "RESTORE FILELISTONLY FROM DISK = N'$safeBak'")) {
            $c = $row -split '\|'
            $logical = $c[0]; $type = $c[2]
            $ext = if ($type -eq 'L') { 'ldf' } else { 'mdf' }
            $phys = Join-Path $verifyDir "${tmpDb}_$i.$ext"
            $files += $phys
            $moves += "MOVE N'$($logical.Replace("'", "''"))' TO N'$($phys.Replace("'", "''"))'"
            $i++
        }
        Invoke-Sql "IF DB_ID(N'$tmpDb') IS NOT NULL BEGIN ALTER DATABASE [$tmpDb] SET SINGLE_USER WITH ROLLBACK IMMEDIATE; DROP DATABASE [$tmpDb]; END" | Out-Null
        Invoke-Sql "RESTORE DATABASE [$tmpDb] FROM DISK = N'$safeBak' WITH $($moves -join ', '), CHECKSUM, RECOVERY, REPLACE" | Out-Null

        # 4. integriteti dhe krahasimi
        Invoke-Sql "DBCC CHECKDB([$tmpDb]) WITH NO_INFOMSGS, ALL_ERRORMSGS" | Out-Null
        $tbl = (@(Invoke-Sql "SELECT COUNT(*) FROM [$tmpDb].sys.tables"))[0].Trim()
        $live = (@(Invoke-Sql "IF DB_ID(N'$db') IS NOT NULL SELECT COUNT(*) FROM [$db].sys.tables ELSE SELECT -1"))[0].Trim()
        $rows = (@(Invoke-Sql "SELECT SUM(p.rows) FROM [$tmpDb].sys.partitions p JOIN [$tmpDb].sys.tables t ON t.object_id = p.object_id WHERE p.index_id IN (0,1)"))[0].Trim()
        if ([int]$tbl -eq 0) { throw 'Baza e rikthyer nuk ka asnje tabele' }
        Write-Log "OK  $db  CHECKDB pa gabime, $tbl tabela (live: $live), $rows rreshta, $([math]::Round($t.Elapsed.TotalSeconds))s  [$objName]"
    } catch {
        $failed += $db
        Write-Log "GABIM  $db  $($_.Exception.Message)"
    } finally {
        try { Invoke-Sql "IF DB_ID(N'$tmpDb') IS NOT NULL BEGIN ALTER DATABASE [$tmpDb] SET SINGLE_USER WITH ROLLBACK IMMEDIATE; DROP DATABASE [$tmpDb]; END" | Out-Null } catch { Write-Log "    nuk u fshi $tmpDb : $($_.Exception.Message)" }
        foreach ($f in $files) { if ($f -ne $LocalFile -and (Test-Path $f)) { Remove-Item $f -ErrorAction SilentlyContinue } }
    }
}

if ($failed.Count -gt 0) {
    $msg = "Restore-verify DESHTOI per: $($failed -join ', '). Raporti: $report"
    Write-Log $msg
    try { Write-EventLog -LogName Application -Source 'AvecBackup' -EventId 1101 -EntryType Error -Message $msg } catch { }
    exit 1
}
Write-Log '=== Restore-verify OK ==='
try { Write-EventLog -LogName Application -Source 'AvecBackup' -EventId 1100 -EntryType Information -Message "Restore-verify OK: $($Databases -join ', ')" } catch { }
exit 0
