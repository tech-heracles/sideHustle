# Upgrade i nje databaze AVEC (cdo klient, edhe DRAFT) ne versionin e fundit te skemes: ekzekuton VETEM skriptet e
# docs/sql/upgrade/manifest.json qe databaza nuk i ka, dhe i shenon ne dbo.T_AVEC_SKEMA.
#
#   .\avec-db-upgrade.ps1 -Server localhost\SQLEXPRESS -Databaza FatosBregu            (pyet para se te ndryshoje)
#   .\avec-db-upgrade.ps1 -Server ... -Databaza ... -Kontrollo                         (vetem plani, nuk ndryshon asgje)
#   .\avec-db-upgrade.ps1 -Server ... -Databaza ... -Po [-SqlUser sa -SqlPass ...]     (pa pyetje)
#   perditesuesi automatik: ... -Po -Rezultat <skedar.json> [-BackupDir <dosja>]  -> kodi i daljes 0 = ok, 1 = gabim;
#   JSON-i ka statusi (ok/deshtoi), backup (rruga), versioni, mungojne/ekzekutuar, gabimi, log
#
# Hapat:
#   1. kontrollet (ONLINE, SQL 2016+, lidhje te hapura)
#   2. cfare ka databaza: dbo.T_AVEC_SKEMA; nese mungon: importon hequr.T_AVEC_UPGRADE (upgrade-i i Fatos Bregut) ose
#      gjen bazen me "prova" e manifest-it (skripti i fundit qe provat e gjejne te aplikuar = baza; -Baza <id> e jep me dore)
#   3. plani: skriptet qe mungojne, ne rradhen e manifest-it
#   4. backup i plote COPY_ONLY + CHECKSUM + RESTORE VERIFYONLY (nje backup "AVEC para upgrade" i 12 oreve te fundit
#      riperdoret: rinisja pas nje gabimi nuk e perserit, dhe rikthimi mbetet te gjendja para upgrade-it)
#   5. skriptet nje nga nje (ndalon te gabimi i pare; ai skript nuk shenohet, rinisja e provon perseri)
#   6. opsionale: login-i AVEC i licences (-AvecPass) me db_owner; sp_updatestats
#
# I rinisshem: nisja e dyte kapercen cdo skript te shenuar. Pas nje rregullimi me dore: -ShenoSiTeKryer <id>.
# Nuk perdor sqlcmd (System.Data.SqlClient, batch-et ndahen te GO): punon edhe ne nje server pa SQL tools.
param(
    [string] $Server = 'localhost\HERACLES',
    [Parameter(Mandatory = $true)] [string] $Databaza,
    [string] $SqlUser = '',
    [string] $SqlPass = '',
    [string] $Sql = '',                     # dosja me upgrade\manifest.json, draft\, optimisation\ (default: sql\ prane skriptit ose docs\sql e repo-s)
    [switch] $Kontrollo,
    [switch] $Po,
    [switch] $PaBackup,
    [switch] $BackupIRi,      # mos riperdor backup-in e 12 oreve te fundit (perditesimi automatik: rikthimi duhet te jete i gjendjes se tanishme)
    [string] $BackupDir = '',
    [string] $Baza = '',
    [ValidateSet('auto', 'po', 'jo')] [string] $KopjeDraft = 'auto',
    [string[]] $ShenoSiTeKryer = @(),
    [string] $AvecPass = '',
    [string] $AvecLogin = 'AVEC',
    [string] $Paketa = '',
    [string] $Log = '',
    [string] $Rezultat = ''                 # skedar JSON per perditesuesin automatik: statusi, backup, versioni, skriptet e ekzekutuara, gabimi
)
$ErrorActionPreference = 'Stop'
if (-not $Sql) {
    $Sql = Join-Path $PSScriptRoot 'sql'
    if (-not (Test-Path (Join-Path $Sql 'upgrade\manifest.json'))) { $Sql = Join-Path $PSScriptRoot '..\..\docs\sql' }
}
$Sql = (Resolve-Path $Sql).Path
$manifest = Get-Content (Join-Path $Sql 'upgrade\manifest.json') -Raw -Encoding UTF8 | ConvertFrom-Json
$skriptet = @($manifest.skriptet)
# log-u jashte sajtit (skripti udheton te Avec\bin\db-upgrade: nje shkrim ne bin rinis aplikacionin)
if (-not $Log) {
    $dirLog = Join-Path $env:ProgramData 'Avec\db-upgrade'
    New-Item -ItemType Directory -Force $dirLog | Out-Null
    $Log = Join-Path $dirLog ("upgrade-{0}-{1:yyyyMMdd-HHmmss}.log" -f $Databaza, (Get-Date))
}
$rez = [ordered]@{ statusi = 'deshtoi'; server = $Server; databaza = $Databaza; kontroll = [bool]$Kontrollo; mungojne = @(); ekzekutuar = @(); backup = $null; versioni = $null; gabimi = $null; log = $Log }
function RuajRezultatin { if ($Rezultat) { $rez | ConvertTo-Json -Depth 4 | Set-Content -Path $Rezultat -Encoding UTF8 } }
# cdo gabim: rezultati shkruhet, skripti del me kod != 0 (powershell -File)
trap { $rez.gabimi = "$_"; RuajRezultatin; break }

$csb = New-Object Data.SqlClient.SqlConnectionStringBuilder
$csb['Data Source'] = $Server
$csb['Initial Catalog'] = 'master'
$csb['Connect Timeout'] = 30
$csb['Application Name'] = 'avec-db-upgrade'
if ($SqlUser) { $csb['User ID'] = $SqlUser; $csb['Password'] = $SqlPass } else { $csb['Integrated Security'] = $true }

function Shkruaj([string] $t, [string] $ngjyra = '') {
    if ($ngjyra) { Write-Host $t -ForegroundColor $ngjyra } else { Write-Host $t }
    Add-Content -Path $Log -Value $t -Encoding UTF8
}
function Lidhja([string] $db) {
    $c = New-Object Data.SqlClient.SqlConnection $csb.ConnectionString
    $c.Open()
    if ($db -ne 'master') { $c.ChangeDatabase($db) }
    return $c
}
# nje pyetje -> DataTable (parametrat si @emer)
function Q([string] $db, [string] $q, [hashtable] $p = @{}) {
    $c = Lidhja $db
    try {
        $k = $c.CreateCommand(); $k.CommandText = $q; $k.CommandTimeout = 0
        foreach ($e in $p.Keys) { [void]$k.Parameters.AddWithValue($e, $p[$e]) }
        $t = New-Object Data.DataTable
        $r = $k.ExecuteReader()
        if ($r.FieldCount -gt 0) { $t.Load($r) } else { $r.Close() }
        return , $t
    } finally { $c.Close() }
}
function V([string] $db, [string] $q, [hashtable] $p = @{}) { $t = Q $db $q $p; if ($t.Rows.Count) { return $t.Rows[0][0] } return $null }
function Batchet([string] $tekst) { return @([regex]::Split($tekst, '(?im)^[ \t]*GO[ \t]*(?:--[^\r\n]*)?\r?$') | Where-Object { $_.Trim() -ne '' }) }
# ekzekuton nje skript (tekst) batch pas batch-i ne nje lidhje; PRINT-et shkojne ne log
function EkzekutoSkript([string] $tekst, [string] $emri) {
    $c = Lidhja $Databaza
    $mesazhe = New-Object System.Collections.Generic.List[string]
    $c.add_InfoMessage({ param($s, $e) foreach ($m in $e.Errors) { $mesazhe.Add("   | $($m.Message)") } }.GetNewClosure())
    try {
        $nr = 0
        foreach ($b in (Batchet $tekst)) {
            $nr++
            $k = $c.CreateCommand(); $k.CommandText = $b; $k.CommandTimeout = 0
            try { [void]$k.ExecuteNonQuery() }
            catch {
                try { $r = $c.CreateCommand(); $r.CommandText = 'IF @@TRANCOUNT > 0 ROLLBACK'; [void]$r.ExecuteNonQuery() } catch {}
                $em = if ($_.Exception.InnerException) { $_.Exception.InnerException.Message } else { $_.Exception.Message }; throw "batch $nr i $emri`: $em"
            }
        }
    } finally {
        if ($mesazhe.Count) { Add-Content -Path $Log -Value $mesazhe -Encoding UTF8 }
        $c.Close()
    }
}
function Hash([string] $f) { return (Get-FileHash -Algorithm SHA256 -LiteralPath $f).Hash.ToLower() }
function Sheno([string] $id, [string] $skedari, [string] $hash, [string] $menyra, $koha) {
    [void](Q $Databaza @"
IF NOT EXISTS (SELECT 1 FROM dbo.T_AVEC_SKEMA WHERE ID = @id)
    INSERT dbo.T_AVEC_SKEMA (ID, SKEDARI, HASH, MENYRA, KOHA_S, PAKETA) VALUES (@id, @sk, NULLIF(@h, ''), @m, @k, NULLIF(@p, ''));
"@ @{ '@id' = $id; '@sk' = $skedari; '@h' = $hash; '@m' = $menyra; '@k' = $(if ($null -eq $koha) { [DBNull]::Value } else { [int]$koha }); '@p' = $Paketa })
}

Shkruaj "AVEC db-upgrade  $Server / $Databaza  $(Get-Date -Format 'yyyy-MM-dd HH:mm')  ($($skriptet.Count) skripte ne manifest)"

# ---------------------------------------------------------------- 1. kontrollet
$i = (Q 'master' "SELECT CAST(SERVERPROPERTY('ProductMajorVersion') AS int) v, CAST(SERVERPROPERTY('Edition') AS nvarchar(100)) e, (SELECT state_desc FROM sys.databases WHERE name = @d) s, IS_SRVROLEMEMBER('sysadmin') sa, CAST(SERVERPROPERTY('InstanceDefaultBackupPath') AS nvarchar(400)) b" @{ '@d' = $Databaza }).Rows[0]
Shkruaj "SQL Server v$($i.v), $($i.e); databaza: $(if ($i.s -is [DBNull]) { 'MUNGON' } else { $i.s })"
if ($i.s -is [DBNull] -or $i.s -ne 'ONLINE') { throw "Databaza $Databaza nuk eshte ONLINE" }
if ([int]$i.v -lt 13) { throw 'Duhet SQL Server 2016 SP1 ose me i ri' }
if ($i.sa -ne 1) { Write-Warning 'Lidhja nuk eshte sysadmin: backup-i dhe disa skripte mund te deshtojne' }
if (-not (V $Databaza "SELECT CASE WHEN OBJECT_ID('dbo.T_NDERMARJE') IS NOT NULL AND OBJECT_ID('dbo.T_KOMPONENTE') IS NOT NULL THEN 1 ELSE 0 END")) { throw "$Databaza nuk eshte databaze AVEC (mungon T_NDERMARJE/T_KOMPONENTE)" }
$eshteDraft = $Databaza -like 'DRAFT*'
$kaAvec = [bool](V $Databaza "SELECT COUNT(*) FROM dbo.T_NDERMARJE WHERE LTRIM(RTRIM(NDERMARJEKODI)) = 'AVEC'")
$kopje = switch ($KopjeDraft) { 'po' { $true } 'jo' { $false } default { $kaAvec } }
Shkruaj ("Kopje e DRAFT: {0}{1}" -f $(if ($eshteDraft) { 'eshte DRAFT' } elseif ($kopje) { 'po' } else { 'jo' }), $(if ($KopjeDraft -eq 'auto' -and -not $eshteDraft) { ' (auto: ndermarrja AVEC ' + $(if ($kaAvec) { 'ekziston)' } else { 'mungon)' }) } else { '' }))

# ---------------------------------------------------------------- 2. cfare ka databaza
$kaTabele = [bool](V $Databaza "SELECT CASE WHEN OBJECT_ID('dbo.T_AVEC_SKEMA', 'U') IS NULL THEN 0 ELSE 1 END")
$baze = @{}          # id -> menyra (per rreshtat qe do te shenohen pa u ekzekutuar, kur tabela mungon)
$kryer = @{}         # id -> hash
if ($kaTabele) {
    foreach ($r in (Q $Databaza 'SELECT ID, CASE WHEN MENYRA IN (''ekzekutuar'', ''manual'') THEN ISNULL(HASH, '''') ELSE '''' END HASH FROM dbo.T_AVEC_SKEMA').Rows) { $kryer[$r.ID] = $r.HASH }
    Shkruaj "dbo.T_AVEC_SKEMA: $($kryer.Count) skripte te shenuara"
} else {
    Shkruaj 'dbo.T_AVEC_SKEMA mungon: po gjendet baza'
    $importi = @()
    if (V $Databaza "SELECT CASE WHEN OBJECT_ID('hequr.T_AVEC_UPGRADE') IS NULL THEN 0 ELSE 1 END") {
        $importi = @((Q $Databaza 'SELECT SKRIPTI FROM hequr.T_AVEC_UPGRADE').Rows | ForEach-Object { $_.SKRIPTI })
        Shkruaj "   hequr.T_AVEC_UPGRADE (upgrade-i i 2026-12-20): $($importi.Count) skripte"
    }
    $idxBaze = -1
    $paProve = @()       # prova thote "mungon": edhe para bazes ekzekutohen (te disa kliente skriptet u aplikuan jashte rradhes)
    if ($Baza) {
        $idxBaze = [array]::IndexOf(@($skriptet | ForEach-Object { $_.id }), $Baza)
        if ($idxBaze -lt 0) { throw "-Baza '$Baza' nuk eshte ne manifest" }
        Shkruaj "   baza e dhene me dore: $Baza"
    } else {
        for ($n = 0; $n -lt $skriptet.Count; $n++) {
            $s = $skriptet[$n]
            if (-not $s.prova) { continue }
            $ok = [int](V $Databaza "SELECT CASE WHEN $($s.prova) THEN 1 ELSE 0 END")
            Shkruaj ("   prova {0,-9} {1}" -f $s.id, $(if ($ok) { 'aplikuar' } else { 'mungon' }))
            if ($ok) { $idxBaze = $n } elseif ($s.lloji -eq 'auto') { $paProve += $s.id }
        }
    }
    $min = -1
    for ($n = 0; $n -lt $skriptet.Count; $n++) { if ($skriptet[$n].lloji -eq 'historik') { $min = $n } }
    if ($idxBaze -lt $min) {
        throw "Databaza eshte me e vjeter se baza minimale ($($skriptet[$min].id), DRAFT i 2026-11-30): sille ne skemen e DRAFT-it me tools\schema-sync / docs\sql\klientet, pastaj jep -Baza <id>."
    }
    for ($n = 0; $n -le $idxBaze; $n++) {
        if ($paProve -contains $skriptet[$n].id) { continue }
        $baze[$skriptet[$n].id] = $(if ($skriptet[$n].lloji -eq 'vetem-draft' -and -not $eshteDraft) { 'kapercyer' } else { 'baze' })
    }
    foreach ($emri in $importi) {
        foreach ($s in $skriptet) { if ($emri -like "*-$(Split-Path $s.skedari -Leaf)") { $baze[$s.id] = 'importuar' } }
    }
    Shkruaj "   baza: $($skriptet[$idxBaze].id)$(if ($importi.Count) { " + $(@($baze.Values | Where-Object { $_ -eq 'importuar' }).Count) te importuara" })"
}

# ---------------------------------------------------------------- 3. plani
$plani = New-Object System.Collections.Generic.List[object]
$kapercehen = New-Object System.Collections.Generic.List[object]
foreach ($s in $skriptet) {
    $f = Join-Path $Sql ($s.skedari -replace '/', '\')
    if ($kryer.ContainsKey($s.id)) {
        if ($kryer[$s.id] -and (Test-Path $f) -and $kryer[$s.id] -ne (Hash $f)) { Shkruaj "   kujdes: $($s.id) ka ndryshuar pas aplikimit (nuk ekzekutohet perseri)" 'Yellow' }
        continue
    }
    if ($baze.ContainsKey($s.id) -or $ShenoSiTeKryer -contains $s.id) { continue }
    if ($s.lloji -eq 'historik') { $kapercehen.Add($s); continue }
    if (($s.lloji -eq 'vetem-draft' -and -not $eshteDraft) -or ($s.vetemKopjeDraft -and -not $kopje -and -not $eshteDraft)) { $kapercehen.Add($s); continue }
    if (-not (Test-Path $f)) { throw "Mungon skedari $f" }
    $plani.Add($s)
}
foreach ($id in $ShenoSiTeKryer) { if (-not ($skriptet | Where-Object { $_.id -eq $id })) { throw "-ShenoSiTeKryer '$id' nuk eshte ne manifest" } }
$hist = @($kapercehen | Where-Object { $_.lloji -eq 'historik' })
if ($hist.Count) { throw "Databaza nuk ka skriptet historike: $(($hist | ForEach-Object { $_.id }) -join ', '). Upgrade-i automatik fillon nga DRAFT i 2026-11-30: jep -Baza ose sille me schema-sync." }
Shkruaj ''
if ($plani.Count -eq 0) { Shkruaj 'Asnje skript per te ekzekutuar.' 'Green' }
else { Shkruaj "Plani ($($plani.Count) skripte):"; $plani | ForEach-Object { Shkruaj "   $($_.id)  $($_.skedari)" } }
if ($kapercehen.Count) { Shkruaj "Kapercehen (nuk vlejne per kete databaze): $(($kapercehen | ForEach-Object { $_.id }) -join ', ')" }
if ($ShenoSiTeKryer.Count) { Shkruaj "Shenohen si te kryera me dore: $($ShenoSiTeKryer -join ', ')" }
$rez.mungojne = @($plani | ForEach-Object { $_.id })
if ($Kontrollo) {
    $rez.versioni = ($skriptet | Where-Object { $kryer.ContainsKey($_.id) -or $baze.ContainsKey($_.id) } | Select-Object -Last 1).id
    $rez.statusi = 'ok'; RuajRezultatin
    Shkruaj 'Kontroll (-Kontrollo): asgje nuk u ndryshua.'; return
}

$ndryshon = $plani.Count -or -not $kaTabele -or $kapercehen.Count -or $ShenoSiTeKryer.Count
if ($ndryshon -and -not $Po) {
    $p = Read-Host "Vazhdo me upgrade-in e $Databaza? (P/J)"
    if ($p -notmatch '^(p|po|y|yes)$') { $rez.gabimi = 'u anullua'; RuajRezultatin; Shkruaj 'U anullua.'; return }
}
$lidhur = [int](V 'master' "SELECT COUNT(*) FROM sys.dm_exec_sessions WHERE database_id = DB_ID(@d) AND session_id <> @@SPID AND program_name <> 'avec-db-upgrade'" @{ '@d' = $Databaza })
if ($lidhur -gt 0 -and $plani.Count) { Write-Warning "$lidhur lidhje te tjera me $Databaza (sajti/desktop?): mire eshte te ndalet app pool-i gjate upgrade-it." }

# ---------------------------------------------------------------- 4. backup
if ($plani.Count -and -not $PaBackup) {
    $ri = if ($BackupIRi) { New-Object Data.DataTable } else { Q 'msdb' @"
SELECT TOP (1) m.physical_device_name f, s.backup_finish_date d
FROM dbo.backupset s JOIN dbo.backupmediafamily m ON m.media_set_id = s.media_set_id
WHERE s.database_name = @d AND s.name = N'AVEC para upgrade' AND s.type = 'D' AND s.backup_finish_date > DATEADD(HOUR, -12, GETDATE())
ORDER BY s.backup_finish_date DESC
"@ @{ '@d' = $Databaza } }
    $bak = $null
    if ($ri.Rows.Count) {
        try {
            [void](Q 'master' 'RESTORE VERIFYONLY FROM DISK = @f WITH CHECKSUM' @{ '@f' = $ri.Rows[0].f })
            $bak = $ri.Rows[0].f
            $rez.backup = $bak
            Shkruaj "Backup: riperdoret $bak ($($ri.Rows[0].d), i verifikuar)"
        } catch { Shkruaj "Backup-i i meparshem $($ri.Rows[0].f) nuk verifikohet: merret nje i ri" 'Yellow' }
    }
    if (-not $bak) {
        if (-not $BackupDir) { $BackupDir = "$($i.b)" }
        if (-not $BackupDir) { throw 'Instanca nuk ka dosje default per backup: jep -BackupDir' }
        $bak = Join-Path $BackupDir ("{0}_para_upgrade_{1:yyyy-MM-dd_HHmm}.bak" -f $Databaza, (Get-Date))
        Shkruaj "Backup: $bak"
        $t = Get-Date
        [void](Q 'master' "BACKUP DATABASE [$($Databaza.Replace(']', ']]'))] TO DISK = @f WITH COPY_ONLY, INIT, CHECKSUM, NAME = N'AVEC para upgrade'" @{ '@f' = $bak })
        [void](Q 'master' 'RESTORE VERIFYONLY FROM DISK = @f WITH CHECKSUM' @{ '@f' = $bak })
        $rez.backup = $bak
        Shkruaj ("Backup-i u verifikua ({0:N0} s). Rikthimi: RESTORE DATABASE [{1}] FROM DISK = N'{2}' WITH REPLACE" -f ((Get-Date) - $t).TotalSeconds, $Databaza, $bak)
    }
}

# ---------------------------------------------------------------- 5. tabela dhe skriptet
EkzekutoSkript ([IO.File]::ReadAllText((Join-Path $Sql 'upgrade\00-tabela-avec-skema.sql'))) '00-tabela-avec-skema.sql'
foreach ($id in $baze.Keys) {
    $s = $skriptet | Where-Object { $_.id -eq $id }
    $f = Join-Path $Sql ($s.skedari -replace '/', '\')
    Sheno $id $s.skedari $(if (Test-Path $f) { Hash $f } else { '' }) $baze[$id] $null
}
foreach ($s in $kapercehen) { Sheno $s.id $s.skedari '' 'kapercyer' $null }
foreach ($id in $ShenoSiTeKryer) {
    $s = $skriptet | Where-Object { $_.id -eq $id }
    Sheno $id $s.skedari (Hash (Join-Path $Sql ($s.skedari -replace '/', '\'))) 'manual' $null
}
foreach ($s in $plani) {
    $f = Join-Path $Sql ($s.skedari -replace '/', '\')
    $tekst = [IO.File]::ReadAllText($f)
    if ($s.kopjeDraft -and $kopje -and -not $eshteDraft) {
        $para = $tekst
        $tekst = $tekst -replace "DB_NAME\(\)\s+NOT\s+LIKE\s+'DRAFT%'", "1 = 0 /* kopje e DRAFT */" -replace "DB_NAME\(\)\s+LIKE\s+'DRAFT%'", "1 = 1 /* kopje e DRAFT */"
        if ($tekst -eq $para) { throw "$($s.id): kushti DRAFT% nuk u gjet (kopjeDraft ne manifest?)" }
    }
    $t = Get-Date
    Add-Content -Path $Log -Value "===== $($s.id)  $($s.skedari)" -Encoding UTF8
    try { EkzekutoSkript $tekst $s.id }
    catch {
        Shkruaj ("{0:HH:mm:ss}  {1}  DESHTOI" -f (Get-Date), $s.id) 'Red'
        Shkruaj "   $($_.Exception.Message)" 'Red'
        Shkruaj "Asgje nga $($s.id) nuk u shenua. Rregulloni shkakun dhe nisni perseri te njejten komande (skriptet e kryera kapercehen)." 'Red'
        Shkruaj "Nese $($s.id) u perfundua me dore: -ShenoSiTeKryer $($s.id). Log: $Log" 'Red'
        throw "$($s.id) deshtoi"
    }
    $sek = ((Get-Date) - $t).TotalSeconds
    Sheno $s.id $s.skedari (Hash $f) 'ekzekutuar' ([Math]::Round($sek))
    $rez.ekzekutuar += $s.id
    Shkruaj ("{0:HH:mm:ss}  {1,-9} ok ({2:N0} s)" -f (Get-Date), $s.id, $sek)
}

# ---------------------------------------------------------------- 6. login-i AVEC, statistikat, kontrolli
if ($AvecPass) {
    [void](Q 'master' @"
DECLARE @s nvarchar(max);
IF SUSER_ID(@u) IS NULL
    SET @s = N'CREATE LOGIN ' + QUOTENAME(@u) + N' WITH PASSWORD = ' + QUOTENAME(@p, '''') + N', CHECK_POLICY = OFF, CHECK_EXPIRATION = OFF, DEFAULT_DATABASE = [master]';
ELSE
    SET @s = N'ALTER LOGIN ' + QUOTENAME(@u) + N' WITH PASSWORD = ' + QUOTENAME(@p, '''') + N', CHECK_POLICY = OFF, CHECK_EXPIRATION = OFF; ALTER LOGIN ' + QUOTENAME(@u) + N' ENABLE';
EXEC (@s);
"@ @{ '@u' = $AvecLogin; '@p' = $AvecPass })
    $u = V $Databaza @"
DECLARE @n sysname = (SELECT name FROM sys.database_principals WHERE sid = SUSER_SID(@u)), @s nvarchar(max);
IF @n IS NULL AND DATABASE_PRINCIPAL_ID(@u) IS NOT NULL BEGIN SET @s = N'ALTER USER ' + QUOTENAME(@u) + N' WITH LOGIN = ' + QUOTENAME(@u); EXEC (@s); SET @n = @u; END
IF @n IS NULL BEGIN SET @s = N'CREATE USER ' + QUOTENAME(@u) + N' FOR LOGIN ' + QUOTENAME(@u); EXEC (@s); SET @n = @u; END
IF @n <> N'dbo' AND IS_ROLEMEMBER(N'db_owner', @n) = 0 BEGIN SET @s = N'ALTER ROLE db_owner ADD MEMBER ' + QUOTENAME(@n); EXEC (@s); END
SELECT @n;
"@ @{ '@u' = $AvecLogin }
    Shkruaj "Login $AvecLogin gati (perdoruesi $u, db_owner)"
    if ([int](V 'master' "SELECT CAST(SERVERPROPERTY('IsIntegratedSecurityOnly') AS int)") -eq 1) { Write-Warning 'Serveri pranon vetem Windows authentication: aktivizoni Mixed Mode, perndryshe AVEC nuk lidhet.' }
}
if ($plani.Count) { [void](Q $Databaza 'EXEC sp_updatestats') }
$ids = @((Q $Databaza 'SELECT ID FROM dbo.T_AVEC_SKEMA').Rows | ForEach-Object { $_.ID })
$mungojne = @($skriptet | Where-Object { $_.lloji -eq 'auto' -and $ids -notcontains $_.id -and -not ($_.vetemKopjeDraft -and -not $kopje) })
$fundit = ($skriptet | Where-Object { $ids -contains $_.id } | Select-Object -Last 1).id
if ($mungojne.Count) { throw "Mbeten pa u shenuar: $(($mungojne | ForEach-Object { $_.id }) -join ', ')" }
$rez.versioni = $fundit; $rez.statusi = 'ok'; RuajRezultatin
Shkruaj "GATI. Versioni i skemes: $fundit ($($ids.Count) skripte te shenuara). Log: $Log" 'Green'
