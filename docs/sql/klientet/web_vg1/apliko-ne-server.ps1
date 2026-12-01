# Sjell databazen web_vg1 ne serverin e klientit (Vasil Xega) ne gjendjen qe u pergatit ne DRAFT-PC me 2026-11-30/12-01,
# duke ekzekutuar te njejtat skripte DIREKT ne serverin e tij (backup-i i ketushem eshte SQL Server 2025 dhe nuk restaurohet
# ne SQL Server 2017). Te dhenat e tij te fundit ruhen; skriptet nuk prekin dokumentet e ndermarrjeve qe mbahen.
#
# Rradha (sic u be ne DRAFT-PC):
#   0. backup COPY_ONLY ne dosjen default te backup-eve te SQL Server-it
#   1. optimisation 00-45            (~1 min)
#   2. draft 01, 03-13, 15-20        (~2 ore: 06, 07, 12, 17 zgjasin 18-35 min secili)
#   3. 01-skema-si-draft.sql + 02-hapesirat.sql   (procedurat/kolonat si DRAFT)
#   4. 04-fshirja-e-ndermarrjeve.sql (~30 min: fshin 10 ndermarrjet + ato pa vit 2026; mbeten 15 + 3 modelet)
#   5. indekset (rebuild/reorganize), statistikat, tkurrja e log-ut
# Kerkon: sqlcmd, PowerShell si administrator i SQL Server-it (Windows authentication), ~20 GB te lira per log-un
# gjate hapit 4. Ekzekutoni jashte orarit te punes, me sajtin te ndaluar (app pool stop).
#
# Perdorimi (nga dosja db\ e paketes):
#   .\apliko-ne-server.ps1 -Server 'localhost'            (instanca default)   ose  -Server 'localhost\HERACLES'
#   Nese ndalet: rregulloni dhe riniseni nga hapi qe deshtoi, p.sh. -NgaSkripti '07-heqja-crm-gis-dashboard-harta.sql'
param(
    [Parameter(Mandatory = $true)] [string] $Server,
    [string] $Database = 'web_vg1',
    [string] $NgaSkripti = '',
    [switch] $PaBackup
)
$ErrorActionPreference = 'Stop'
$rrenja = $PSScriptRoot
$log = Join-Path $rrenja ("apliko-{0:yyyyMMdd-HHmmss}.log" -f (Get-Date))

function Sql([string] $file, [switch] $vazhdoPasGabimit, [switch] $paI) {
    $a = @('-S', $Server, '-E', '-C', '-d', $Database, '-t', '0', '-f', '65001', '-i', $file)
    if (-not $paI) { $a += '-I' }
    if (-not $vazhdoPasGabimit) { $a += '-b' }
    $t = Get-Date
    $out = & sqlcmd @a 2>&1
    Add-Content -Path $log -Value (@("===== $file  rc=$LASTEXITCODE") + $out)
    if ($LASTEXITCODE -ne 0 -and -not $vazhdoPasGabimit) {
        $out | Select-Object -Last 10 | ForEach-Object { Write-Host $_ -ForegroundColor Red }
        throw "$(Split-Path $file -Leaf) deshtoi. Log: $log. Riniseni me -NgaSkripti '$(Split-Path $file -Leaf)'"
    }
    $gabime = @($out | Where-Object { $_ -match '^Msg \d+' }).Count
    Write-Host ("{0}  ok ({1:N0} s){2}" -f (Split-Path $file -Leaf), ((Get-Date) - $t).TotalSeconds, $(if ($gabime) { "  - $gabime mesazhe gabimi, shih log-un" } else { '' }))
}

function Pyetje([string] $q) {
    $out = & sqlcmd -S $Server -E -C -d $Database -I -b -h -1 -W -Q ("SET NOCOUNT ON; " + $q)
    if ($LASTEXITCODE -ne 0) { throw "sqlcmd deshtoi: $out" }
    return $out
}

# kontrolle
$v = Pyetje "SELECT CAST(SERVERPROPERTY('ProductMajorVersion') AS int)"
if ([int]$v -lt 14) { throw "Duhet SQL Server 2017 (14) ose me i ri; ky eshte $v" }
$n = Pyetje "SELECT COUNT(*) FROM T_NDERMARJE"
Write-Host "SQL Server $v, databaza $Database, $n ndermarrje. Log: $log"

$skriptet = @()
$skriptet += Get-ChildItem (Join-Path $rrenja 'optimisation') -Filter '[0-9][0-9]-*.sql' | Where-Object { $_.Name -notmatch 'rollback' } | Sort-Object Name | ForEach-Object { @{ f = $_.FullName } }
foreach ($d in '01-lista-me-pak-kolona', '03-titujt-e-faqeve', '04-dashboard-shqip', '05-heqja-bi-dhe-mbetjeve',
               '06-heqja-konfigurimeve-dhe-temave', '07-heqja-crm-gis-dashboard-harta', '08-heqja-mobile', '09-heqja-oshee',
               '10-heqja-dast-epayslip-polica', '11-objekte-te-pavlefshme', '12-mbetjet-crm-mobile-licenca', '13-kontrolli-2026-11-25',
               '15-procedura-email-ndermarrja', '16-emertime-ui', '17-heqja-aprovime-raporte', '18-favoritet-e-kryefaqes',
               '19-integrimi-firebase', '20-integrimi-firebase-entitetet') {
    $skriptet += @{ f = (Join-Path $rrenja "draft\$d.sql") }
}
# skriptet e krahasimit: pa -b dhe pa -I (ashtu u ekzekutuan), modulet vendosin vete SET-et
$skriptet += @{ f = (Join-Path $rrenja 'web_vg1\01-skema-si-draft.sql'); krahasim = $true }
$skriptet += @{ f = (Join-Path $rrenja 'web_vg1\02-hapesirat.sql'); krahasim = $true }
$skriptet += @{ f = (Join-Path $rrenja 'web_vg1\04-fshirja-e-ndermarrjeve.sql') }
foreach ($s in $skriptet) { if (-not (Test-Path $s.f)) { throw "Mungon $($s.f)" } }

if (-not $PaBackup -and -not $NgaSkripti) {
    $emri = "${Database}_para_AVEC_{0:yyyy-MM-dd_HHmm}.bak" -f (Get-Date)
    Pyetje "DECLARE @d nvarchar(400) = CAST(SERVERPROPERTY('InstanceDefaultBackupPath') AS nvarchar(400)) + N'\$emri'; BACKUP DATABASE [$Database] TO DISK = @d WITH COPY_ONLY, INIT, CHECKSUM; SELECT @d" | Out-Null
    Write-Host "Backup: $emri (dosja default e backup-eve te SQL Server-it)"
}

$nisur = -not $NgaSkripti
foreach ($s in $skriptet) {
    if (-not $nisur) { if ((Split-Path $s.f -Leaf) -eq $NgaSkripti) { $nisur = $true } else { continue } }
    if ($s.krahasim) { Sql $s.f -vazhdoPasGabimit -paI } else { Sql $s.f }
}
if (-not $nisur) { throw "Skripti '$NgaSkripti' nuk u gjet ne liste" }

Write-Host "Indekset dhe statistikat..."
Pyetje @"
DECLARE @s nvarchar(max), @sch sysname, @tb sysname, @ix sysname, @fr float;
DECLARE c CURSOR LOCAL FAST_FORWARD FOR
  SELECT OBJECT_SCHEMA_NAME(s.object_id), OBJECT_NAME(s.object_id), i.name, s.avg_fragmentation_in_percent
  FROM sys.dm_db_index_physical_stats(DB_ID(), NULL, NULL, NULL, 'LIMITED') s JOIN sys.indexes i ON i.object_id = s.object_id AND i.index_id = s.index_id
  WHERE s.index_id > 0 AND s.page_count > 500 AND s.avg_fragmentation_in_percent > 10 AND s.alloc_unit_type_desc = 'IN_ROW_DATA';
OPEN c; FETCH NEXT FROM c INTO @sch, @tb, @ix, @fr;
WHILE @@FETCH_STATUS = 0 BEGIN
  SET @s = N'ALTER INDEX ' + QUOTENAME(@ix) + N' ON ' + QUOTENAME(@sch) + N'.' + QUOTENAME(@tb) + CASE WHEN @fr > 30 THEN N' REBUILD' ELSE N' REORGANIZE' END;
  EXEC (@s); FETCH NEXT FROM c INTO @sch, @tb, @ix, @fr; END
CLOSE c; DEALLOCATE c;
EXEC sp_updatestats;
DECLARE @f sysname; DECLARE l CURSOR LOCAL FOR SELECT name FROM sys.database_files WHERE type = 1;
OPEN l; FETCH NEXT FROM l INTO @f; WHILE @@FETCH_STATUS = 0 BEGIN DBCC SHRINKFILE(@f, 128) WITH NO_INFOMSGS; FETCH NEXT FROM l INTO @f; END
CLOSE l; DEALLOCATE l;
"@ | Out-Null
$n = Pyetje "SELECT COUNT(*) FROM T_NDERMARJE"
Write-Host "Perfundoi: $n ndermarrje (duhet 18). Log: $log" -ForegroundColor Green
