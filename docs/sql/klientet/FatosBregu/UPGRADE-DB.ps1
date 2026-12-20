# Upgrade i databazes se Fatos Bregu ne versionin e AVEC te 2026-12-20 (ekzekutohet ne serverin e tij).
#
#   powershell -ExecutionPolicy Bypass -File UPGRADE-DB.ps1 -AvecPass '<fjalekalimi i AVEC>'
#   (pa Windows authentication: shto -SqlUser sa -SqlPass '<fjalekalimi i sa>')
#   Rinisje pas nje gabimi: -NgaSkripti '<emri i skedarit qe deshtoi>' (backup-i nuk merret perseri)
#
# Ben: 1. kontrollet  2. backup te plote COPY_ONLY + VERIFYONLY  3. skriptet\NN-*.sql me rradhe (ndalon te gabimi i pare)
#      4. login-i AVEC (lidhja e licences) me db_owner ne databaze  5. statistikat + kontrolli final.
# Rinisja pa parametra kapercen skriptet e kryera (hequr.T_AVEC_UPGRADE); backup-i merret ne cdo nisje pa -PaBackup.
param(
    [string] $Server = 'localhost\SQLEXPRESS',
    [string] $Database = 'FatosBregu',
    [string] $SqlUser = '',
    [string] $SqlPass = '',
    [string] $AvecPass = '',
    [string] $AvecLogin = 'AVEC',
    [string] $NgaSkripti = '',
    [switch] $PaBackup,
    [string] $BackupDir = ''
)
$ErrorActionPreference = 'Stop'
$here = $PSScriptRoot
$log = Join-Path $here ("upgrade-{0:yyyyMMdd-HHmmss}.log" -f (Get-Date))
if (-not (Get-Command sqlcmd.exe -ErrorAction SilentlyContinue)) { throw 'sqlcmd.exe nuk u gjet (instaloni "sqlcmd" / Command Line Utilities for SQL Server).' }
$auth = @(if ($SqlUser) { '-U', $SqlUser, '-P', $SqlPass } else { '-E' })

function Shkruaj([string] $t) { Write-Host $t; Add-Content -Path $log -Value $t }
function Sql([string] $db, [string] $query) {
    $out = & sqlcmd -S $Server @auth -C -d $db -b -h -1 -W -I -Q ("SET NOCOUNT ON; " + $query) 2>&1
    if ($LASTEXITCODE -ne 0) { Add-Content -Path $log -Value $out; throw "SQL deshtoi:`n$($out -join "`n")" }
    return ,@($out | Where-Object { "$_".Trim() -ne '' })
}
function SqlSkedar([string] $file) {
    $t = Get-Date
    $out = & sqlcmd -S $Server @auth -C -d $Database -I -b -t 0 -f 65001 -i $file 2>&1
    Add-Content -Path $log -Value (@("===== $(Split-Path $file -Leaf)  rc=$LASTEXITCODE") + $out)
    if ($LASTEXITCODE -ne 0) {
        $out | Select-Object -Last 15 | ForEach-Object { Write-Host $_ -ForegroundColor Red }
        throw "$(Split-Path $file -Leaf) deshtoi. Log: $log`nRregulloni dhe riniseni me: -NgaSkripti '$(Split-Path $file -Leaf)'"
    }
    Shkruaj ("{0:HH:mm:ss}  {1}  ok ({2:N0} s)" -f (Get-Date), (Split-Path $file -Leaf), ((Get-Date) - $t).TotalSeconds)
}

Shkruaj "Upgrade $Server / $Database  $(Get-Date -Format 'yyyy-MM-dd HH:mm')"

# 1. kontrollet
$v = Sql 'master' "SELECT CAST(SERVERPROPERTY('ProductMajorVersion') AS varchar) + '|' + CAST(SERVERPROPERTY('Edition') AS varchar(60)) + '|' + ISNULL((SELECT state_desc FROM sys.databases WHERE name = N'$Database'), 'MUNGON')"
$maj, $ed, $gjendja = ("$($v[0])".Trim()) -split '\|'
Shkruaj "SQL Server v$maj, $ed, databaza: $gjendja"
if ($gjendja -ne 'ONLINE') { throw "Databaza $Database nuk eshte ONLINE ($gjendja)" }
if ([int]$maj -lt 13) { throw 'Duhet SQL Server 2016 SP1 ose me i ri' }
if ($Database -like 'DRAFT*') { throw 'Ky upgrade nuk ekzekutohet mbi DRAFT' }
$nd = Sql $Database "SELECT CAST(COUNT(*) AS varchar) FROM dbo.T_NDERMARJE WHERE NDERMARJEKODI = 'AVEC'"
if ("$($nd[0])".Trim() -ne '1') { throw 'Databaza nuk ka ndermarrjen AVEC: nuk eshte databaza e Fatos Bregut?' }
$lidhur = Sql 'master' "SELECT CAST(COUNT(*) AS varchar) FROM sys.dm_exec_sessions WHERE database_id = DB_ID(N'$Database') AND session_id <> @@SPID AND program_name NOT LIKE '%sqlcmd%'"
if ([int]"$($lidhur[0])".Trim() -gt 0) { Write-Warning "$($lidhur[0]) lidhje te hapura me databazen: ndaloni app pool-in e AVEC para upgrade-it." }

# 2. backup
if (-not $PaBackup -and -not $NgaSkripti) {
    if (-not $BackupDir) { $BackupDir = "$((Sql 'master' "SELECT CAST(SERVERPROPERTY('InstanceDefaultBackupPath') AS nvarchar(400))")[0])".Trim() }
    $bak = Join-Path $BackupDir ("{0}_para_upgrade_{1:yyyy-MM-dd_HHmm}.bak" -f $Database, (Get-Date))
    Shkruaj "Backup: $bak"
    Sql 'master' "BACKUP DATABASE [$Database] TO DISK = N'$bak' WITH COPY_ONLY, INIT, CHECKSUM; RESTORE VERIFYONLY FROM DISK = N'$bak' WITH CHECKSUM;" | Out-Null
    Shkruaj 'Backup-i u verifikua. (Rikthimi, nese duhet: RESTORE DATABASE ... FROM DISK = <ky skedar> WITH REPLACE)'
}

# 3. skriptet
$skriptet = Get-ChildItem (Join-Path $here 'skriptet') -Filter '*.sql' | Where-Object { $_.Name -match '^\d\d-' } | Sort-Object Name
if ($skriptet.Count -eq 0) { throw 'Dosja skriptet\ eshte bosh' }
# cdo skript i kryer shenohet ne hequr.T_AVEC_UPGRADE: nje rinisje kapercen ato qe kane kaluar
Sql $Database @"
IF SCHEMA_ID(N'hequr') IS NULL EXEC (N'CREATE SCHEMA hequr');
IF OBJECT_ID(N'hequr.T_AVEC_UPGRADE') IS NULL
    CREATE TABLE hequr.T_AVEC_UPGRADE (SKRIPTI nvarchar(200) NOT NULL PRIMARY KEY, DTEKZEKUTIMI datetime NOT NULL DEFAULT GETDATE());
"@ | Out-Null
$rr = Sql $Database "SELECT SKRIPTI FROM hequr.T_AVEC_UPGRADE"
$kryer = @($rr | ForEach-Object { "$_".Trim() })
$nisur = -not $NgaSkripti
foreach ($f in $skriptet) {
    if (-not $nisur) { if ($f.Name -eq $NgaSkripti) { $nisur = $true } else { continue } }
    if ($kryer -contains $f.Name -and $f.Name -ne $NgaSkripti) { Shkruaj "          $($f.Name)  ishte kryer me pare, kapercehet"; continue }
    SqlSkedar $f.FullName
    Sql $Database "IF NOT EXISTS (SELECT 1 FROM hequr.T_AVEC_UPGRADE WHERE SKRIPTI = N'$($f.Name)') INSERT hequr.T_AVEC_UPGRADE (SKRIPTI) VALUES (N'$($f.Name)')" | Out-Null
}
if (-not $nisur) { throw "Skripti '$NgaSkripti' nuk u gjet ne skriptet\" }

# 4. login-i AVEC: programi lidhet me databazen me lidhjen e licences (Firebase), perdoruesi AVEC
if ($AvecPass) {
    $pw = $AvecPass.Replace("'", "''")
    Sql 'master' @"
IF SUSER_ID(N'$AvecLogin') IS NULL
    CREATE LOGIN [$AvecLogin] WITH PASSWORD = N'$pw', CHECK_POLICY = OFF, CHECK_EXPIRATION = OFF, DEFAULT_DATABASE = [master];
ELSE
    ALTER LOGIN [$AvecLogin] WITH PASSWORD = N'$pw', CHECK_POLICY = OFF, CHECK_EXPIRATION = OFF;
ALTER LOGIN [$AvecLogin] ENABLE;
"@ | Out-Null
    $r = Sql $Database @"
DECLARE @u sysname = (SELECT name FROM sys.database_principals WHERE sid = SUSER_SID(N'$AvecLogin'));
IF @u IS NULL AND DATABASE_PRINCIPAL_ID(N'$AvecLogin') IS NOT NULL
BEGIN ALTER USER [$AvecLogin] WITH LOGIN = [$AvecLogin]; SET @u = N'$AvecLogin'; END
IF @u IS NULL
BEGIN CREATE USER [$AvecLogin] FOR LOGIN [$AvecLogin]; SET @u = N'$AvecLogin'; END
IF @u <> N'dbo' AND IS_ROLEMEMBER(N'db_owner', @u) = 0
    BEGIN DECLARE @s nvarchar(400) = N'ALTER ROLE [db_owner] ADD MEMBER ' + QUOTENAME(@u); EXEC (@s); END
SELECT N'perdoruesi ne databaze: ' + @u;
"@
    Shkruaj "Login $AvecLogin gati ($($r[-1]))"
    $vetemWindows = Sql 'master' "SELECT CAST(SERVERPROPERTY('IsIntegratedSecurityOnly') AS varchar)"
    if ("$($vetemWindows[0])".Trim() -eq '1') { Write-Warning "Serveri pranon vetem Windows authentication: aktivizoni Mixed Mode, perndryshe AVEC nuk lidhet." }
} else {
    Write-Warning 'Pa -AvecPass: login-i AVEC nuk u kontrollua (programi lidhet me AVEC sipas licences).'
}

# 5. statistikat dhe kontrolli final
Sql $Database 'EXEC sp_updatestats;' | Out-Null
$k = Sql $Database @"
SELECT CASE WHEN COL_LENGTH('dbo.T_SERVERSETTINGS', 'VersioniAvec') IS NOT NULL
             AND OBJECT_ID('dbo.T_POS_SHITJE') IS NOT NULL
             AND COL_LENGTH('dbo.T_INTEGRIM_FIREBASE_DOK', 'IDKOMPANIE') IS NOT NULL
             AND OBJECT_ID('dbo.T_TEST') IS NULL
            THEN 'OK' ELSE 'MUNGON DICKA' END
"@
Shkruaj "Kontrolli final i skemes: $($k[0])"
if ("$($k[0])".Trim() -ne 'OK') { throw "Kontrolli final deshtoi. Log: $log" }
Shkruaj "Upgrade-i i databazes perfundoi. Log: $log"
