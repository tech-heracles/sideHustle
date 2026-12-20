# AVEC Accounting: instalimi i plote ne serverin e klientit, me nje hap (INSTALO-AVEC.bat e nis si administrator).
#
# Paketa (tools\klient-paketa.ps1) kopjohet e tera te C:\Sites\<dosja> dhe ka:
#   INSTALO-AVEC.bat, instalo\ (ky skript + klienti.json), Avec\ (sajti i kompiluar + avecLicense.config, machineKey.config),
#   db\<db>.bak, sql\ (SQL Server 2025 Express), backup\ (skriptet + celesat e bucket-it),
#   perditesimi\ (tools\release-online + celesi i leximit te release-ve)
#
# Hapat (secili mund te niset perseri pa demtuar asgje):
#   1. kontrollet: administrator, Windows 64-bit, .NET Framework 4.8
#   2. IIS + ASP.NET 4.8: ngrihen nese mungojne
#   3. SQL Server: instanca e klienti.json; nese mungon dhe lejohet, instalohet SQL Server 2025 Express
#   4. login-i AVEC, restore i databazes VETEM nese nuk ekziston (nje databaze ekzistuese nuk mbishkruhet kurre),
#      skriptet e skemes qe .bak-it i mungojne (Avec\bin\db-upgrade; nje databaze ekzistuese vetem kontrollohet),
#      perdoruesi AVEC db_owner, master key-t i shtohet celesi i ketij serveri
#   5. sajti: nese sajti IIS ekziston ne nje dosje tjeter, merren prej saj sekretet dhe dosjet e te dhenave
#      (App_Data, Arkiva, CUSTOMREPORTS, Import, log, UploadFiles, AvecExport); pool 64-bit, keep-warm, te drejtat,
#      porta, firewall; sekretet enkriptohen me DPAPI te ketij serveri
#   6. backup ne bucket (detyrat e nates + kontrolli mujor) dhe nje backup i pare menjehere
#   7. perditesimi automatik i nates (tools\release-online) dhe shkurtorja "AVEC Accounting" (hap sajtin ne shfletues)
#   8. hapja e pare e sajtit (Prezantohu.aspx = 200)
# Log-u: <paketa>\instalo-<data>.log
param(
    [string] $Paketa = (Split-Path $PSScriptRoot -Parent)
)
$ErrorActionPreference = 'Stop'
$ProgressPreference = 'SilentlyContinue'
$Paketa = (Resolve-Path $Paketa).Path.TrimEnd('\')
$log = Join-Path $Paketa ('instalo-' + (Get-Date -Format 'yyyy-MM-dd-HHmmss') + '.log')
Start-Transcript -Path $log | Out-Null
$t0 = Get-Date
$paralajmerime = New-Object System.Collections.Generic.List[string]

function Hapi([string] $t) { Write-Host ''; Write-Host "=== $t" -ForegroundColor Cyan }
function Ok([string] $t) { Write-Host "    ok: $t" -ForegroundColor Green }
function Info([string] $t) { Write-Host "    $t" }
function Kujdes([string] $t) { Write-Host "    KUJDES: $t" -ForegroundColor Yellow; $paralajmerime.Add($t) }

try {
    $cfg = Get-Content (Join-Path $PSScriptRoot 'klienti.json') -Raw | ConvertFrom-Json
    $sajtiDir = Join-Path $Paketa 'Avec'
    $db = $cfg.databaza
    $instanca = $cfg.sql.instanca
    $porta = [int]$cfg.iis.porta
    $emriSajtit = $cfg.iis.sajti
    $pool = $cfg.iis.pool
    Write-Host "AVEC Accounting - instalimi per $($cfg.klienti)" -ForegroundColor White
    Write-Host "Paketa: $Paketa"

    # ------------------------------------------------------------------ 1
    Hapi '1/8 Kontrollet'
    $admin = ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)
    if (-not $admin) { throw 'Nis INSTALO-AVEC.bat (ai kerkon administrator vete).' }
    if (-not [Environment]::Is64BitOperatingSystem) { throw 'Windows duhet te jete 64-bit.' }
    $rel = (Get-ItemProperty 'HKLM:\SOFTWARE\Microsoft\NET Framework Setup\NDP\v4\Full' -ErrorAction SilentlyContinue).Release
    if (-not $rel -or $rel -lt 528040) { throw '.NET Framework 4.8 mungon. Instaloje (https://dotnet.microsoft.com/download/dotnet-framework/net48), rinis serverin dhe nis perseri INSTALO-AVEC.bat.' }
    if (-not (Test-Path (Join-Path $sajtiDir 'Web.config'))) { throw "Mungon sajti: $sajtiDir\Web.config" }
    Ok ".NET 4.8 (release $rel), Windows 64-bit"

    # ------------------------------------------------------------------ 2
    Hapi '2/8 IIS'
    $vecorite = 'IIS-WebServerRole', 'IIS-WebServer', 'IIS-CommonHttpFeatures', 'IIS-StaticContent', 'IIS-DefaultDocument',
        'IIS-HttpErrors', 'IIS-ApplicationDevelopment', 'IIS-NetFxExtensibility45', 'IIS-ASPNET45', 'IIS-ISAPIExtensions',
        'IIS-ISAPIFilter', 'IIS-ApplicationInit', 'IIS-WebSockets', 'IIS-HealthAndDiagnostics', 'IIS-HttpLogging',
        'IIS-Security', 'IIS-RequestFiltering', 'IIS-Performance', 'IIS-HttpCompressionStatic',
        'IIS-WebServerManagementTools', 'IIS-ManagementConsole', 'NetFx4Extended-ASPNET45'
    $mungojne = @()
    $neRinisje = @()
    foreach ($v in $vecorite) {
        $f = Get-WindowsOptionalFeature -Online -FeatureName $v -ErrorAction SilentlyContinue
        if (-not $f) { continue }
        # EnablePending = aktivizuar, pret rinisjen e Windows-it: mos e ngre perseri ne cdo nisje
        if ($f.State -eq 'EnablePending') { $neRinisje += $v }
        elseif ($f.State -ne 'Enabled') { $mungojne += $v }
    }
    if ($neRinisje.Count) { Kujdes ("Windows pret rinisje per IIS (" + ($neRinisje -join ', ') + '). Rinis serverin kur te kesh mundesi.') }
    if ($mungojne.Count) {
        Info ("Po ngrihen: " + ($mungojne -join ', ') + ' (disa minuta)')
        $r = Enable-WindowsOptionalFeature -Online -FeatureName $mungojne -All -NoRestart
        if ($r.RestartNeeded) { Kujdes 'Windows kerkon rinisje pas IIS-it. Nese sajti nuk hapet, rinis serverin dhe nis perseri INSTALO-AVEC.bat.' }
        Ok 'IIS u ngrit'
    } else { Ok 'IIS ishte i ngritur' }
    Set-Service W3SVC -StartupType Automatic
    Start-Service W3SVC
    Import-Module WebAdministration

    # ------------------------------------------------------------------ 3
    Hapi '3/8 SQL Server'
    $pjeset = $instanca.Split('\')
    $emriInst = if ($pjeset.Count -gt 1 -and $pjeset[1]) { $pjeset[1].ToUpper() } else { 'MSSQLSERVER' }
    $sherbimi = if ($emriInst -eq 'MSSQLSERVER') { 'MSSQLSERVER' } else { 'MSSQL$' + $emriInst }
    if (-not (Get-Service $sherbimi -ErrorAction SilentlyContinue)) {
        if (-not $cfg.sql.instaloNeseMungon) { throw "Instanca $instanca nuk u gjet ne kete server (sherbimi $sherbimi)." }
        Info "Instanca $instanca nuk ekziston: po instalohet SQL Server 2025 Express (10-20 min)"
        $sqlDir = Join-Path $Paketa 'sql'
        $setup = Get-ChildItem $sqlDir -Recurse -Filter setup.exe -ErrorAction SilentlyContinue | Select-Object -First 1
        if (-not $setup) {
            $exp = Get-ChildItem $sqlDir -Filter 'SQLEXPR*.exe' -ErrorAction SilentlyContinue | Select-Object -First 1
            if (-not $exp) { throw "Mungon instaluesi i SQL Server ne $sqlDir" }
            $nxjerr = Join-Path $env:TEMP 'AvecSqlSetup'
            Remove-Item $nxjerr -Recurse -Force -ErrorAction SilentlyContinue
            $p = Start-Process $exp.FullName -ArgumentList '/q', "/x:`"$nxjerr`"" -Wait -PassThru
            $setup = Get-ChildItem $nxjerr -Recurse -Filter setup.exe | Select-Object -First 1
            if (-not $setup) { throw "Nxjerrja e $($exp.Name) deshtoi ($($p.ExitCode))" }
        }
        $saPass = 'Sa!' + [guid]::NewGuid().ToString('N').Substring(0, 20) + 'x9'
        $llogaria = if ($emriInst -eq 'MSSQLSERVER') { 'NT Service\MSSQLSERVER' } else { 'NT Service\MSSQL$' + $emriInst }
        $arg = @('/Q', '/ACTION=Install', '/FEATURES=SQLENGINE', "/INSTANCENAME=$emriInst", "/SQLSVCACCOUNT=`"$llogaria`"",
            '/SQLSYSADMINACCOUNTS="BUILTIN\Administrators"', '/SECURITYMODE=SQL', "/SAPWD=`"$saPass`"", '/TCPENABLED=1',
            '/IACCEPTSQLSERVERLICENSETERMS', '/SUPPRESSPRIVACYSTATEMENTNOTICE', '/UPDATEENABLED=0')
        $p = Start-Process $setup.FullName -ArgumentList $arg -Wait -PassThru
        if ($p.ExitCode -ne 0 -and $p.ExitCode -ne 3010) {
            throw "Instalimi i SQL Server deshtoi (kodi $($p.ExitCode)). Shiko C:\Program Files\Microsoft SQL Server\*\Setup Bootstrap\Log\Summary.txt"
        }
        if ($p.ExitCode -eq 3010) { Kujdes 'SQL Server kerkon rinisje te serverit (pas instalimit).' }
        $saDir = Join-Path $env:ProgramData 'AvecInstalim'
        New-Item -ItemType Directory -Force $saDir | Out-Null
        Set-Content (Join-Path $saDir "sa-$emriInst.txt") "Instanca $instanca, perdoruesi sa, fjalekalimi: $saPass"
        icacls $saDir /inheritance:r /grant:r 'SYSTEM:(OI)(CI)F' 'Administrators:(OI)(CI)F' | Out-Null
        Ok "SQL Server 2025 Express u instalua ($instanca). Fjalekalimi i sa: $saDir\sa-$emriInst.txt (vetem administratoret)"
    } else { Ok "Instanca ekziston ($sherbimi)" }
    Set-Service $sherbimi -StartupType Automatic
    if ((Get-Service $sherbimi).Status -ne 'Running') { Start-Service $sherbimi }

    if ($cfg.sql.adminUser) {
        $csAdmin = "Data Source=$instanca;Initial Catalog=master;User ID=$($cfg.sql.adminUser);Password=$($cfg.sql.adminPass);Connect Timeout=30"
    } else {
        $csAdmin = "Data Source=$instanca;Initial Catalog=master;Integrated Security=SSPI;Connect Timeout=30"
    }
    function Sql([string] $q, [string] $baza = 'master', [hashtable] $param = @{}) {
        $c = New-Object Data.SqlClient.SqlConnection $csAdmin
        $c.Open()
        try {
            if ($baza -ne 'master') { $c.ChangeDatabase($baza) }
            $k = $c.CreateCommand()
            $k.CommandText = $q
            $k.CommandTimeout = 0
            foreach ($e in $param.Keys) { [void]$k.Parameters.AddWithValue($e, $param[$e]) }
            $t = New-Object Data.DataTable
            $r = $k.ExecuteReader()
            if ($r.FieldCount -gt 0) { $t.Load($r) } else { $r.Close() }
            return , $t
        } finally { $c.Close() }
    }
    $info = (Sql "SELECT CAST(SERVERPROPERTY('ProductVersion') AS nvarchar(50)) v, CAST(SERVERPROPERTY('Edition') AS nvarchar(100)) e, CAST(SERVERPROPERTY('IsIntegratedSecurityOnly') AS int) w, CAST(SERVERPROPERTY('InstanceDefaultDataPath') AS nvarchar(400)) d, CAST(SERVERPROPERTY('InstanceDefaultLogPath') AS nvarchar(400)) l, CAST(SERVERPROPERTY('InstanceDefaultBackupPath') AS nvarchar(400)) b").Rows[0]
    Ok "$($info.e) $($info.v)"
    if ($info.w -eq 1) {
        Info 'Instanca pranon vetem Windows login: po aktivizohet edhe SQL login (rinis sherbimin SQL)'
        [void](Sql "EXEC xp_instance_regwrite N'HKEY_LOCAL_MACHINE', N'Software\Microsoft\MSSQLServer\MSSQLServer', N'LoginMode', REG_DWORD, 2")
        Restart-Service $sherbimi -Force
        Start-Sleep -Seconds 5
        Ok 'SQL login u aktivizua'
    }

    # ------------------------------------------------------------------ 4
    Hapi '4/8 Login-i AVEC dhe databaza'
    $au = $cfg.sql.avecUser
    [void](Sql @"
DECLARE @s nvarchar(max);
IF SUSER_ID(@u) IS NULL
    SET @s = N'CREATE LOGIN ' + QUOTENAME(@u) + N' WITH PASSWORD = ' + QUOTENAME(@p, '''') + N', CHECK_POLICY = OFF, CHECK_EXPIRATION = OFF';
ELSE
    SET @s = N'ALTER LOGIN ' + QUOTENAME(@u) + N' WITH PASSWORD = ' + QUOTENAME(@p, '''') + N', CHECK_POLICY = OFF, CHECK_EXPIRATION = OFF; ALTER LOGIN ' + QUOTENAME(@u) + N' ENABLE';
EXEC (@s);
SET @s = N'ALTER SERVER ROLE dbcreator ADD MEMBER ' + QUOTENAME(@u);
EXEC (@s);
"@ 'master' @{ '@u' = $au; '@p' = $cfg.sql.avecPass })
    Ok "login $au (dbcreator per kontrollin mujor te backup-it)"

    $ekziston = (Sql 'SELECT DB_ID(@d) id' 'master' @{ '@d' = $db }).Rows[0].id
    if ($ekziston -isnot [DBNull]) {
        Ok "Databaza $db ekziston: NUK preket (pa restore)"
    } else {
        $bak = Join-Path $Paketa $cfg.bak
        if (-not (Test-Path $bak)) { throw "Mungon backup-i i databazes: $bak" }
        $bakDir = $info.b
        if (-not $bakDir) { $bakDir = $info.d }
        $bakSql = Join-Path $bakDir ("$db-instalim-" + (Get-Date -Format 'yyyyMMddHHmmss') + '.bak')
        Copy-Item $bak $bakSql
        $koka = (Sql 'RESTORE HEADERONLY FROM DISK = @f' 'master' @{ '@f' = $bakSql }).Rows[0]
        $vSql = [int]($info.v.Split('.')[0])
        if ([int]$koka.SoftwareVersionMajor -gt $vSql) {
            throw "Backup-i eshte nga SQL Server $($koka.SoftwareVersionMajor), kjo instance eshte ${vSql}: duhet nje backup nga nje version jo me i ri."
        }
        $skedaret = Sql 'RESTORE FILELISTONLY FROM DISK = @f' 'master' @{ '@f' = $bakSql }
        $leviz = @()
        $i = 0
        foreach ($s in $skedaret.Rows) {
            $dir = if ($s.Type -eq 'L') { $info.l } else { $info.d }
            $zgj = if ($s.Type -eq 'L') { '.ldf' } elseif ($i -eq 0) { '.mdf' } else { '.ndf' }
            $emri = if ($i -eq 0) { $db } else { "${db}_$i" }
            if ($s.Type -eq 'L') { $emri = "${db}_log" + $(if ($i -gt 1) { $i } else { '' }) }
            $leviz += "MOVE N'" + $s.LogicalName.Replace("'", "''") + "' TO N'" + (Join-Path $dir ($emri + $zgj)).Replace("'", "''") + "'"
            $i++
        }
        Info "Restore $([IO.Path]::GetFileName($bak)) -> $db ..."
        [void](Sql ("RESTORE DATABASE " + "[" + $db.Replace(']', ']]') + "]" + " FROM DISK = @f WITH " + ($leviz -join ', ') + ', RECOVERY') 'master' @{ '@f' = $bakSql })
        Remove-Item $bakSql -ErrorAction SilentlyContinue
        Ok "Databaza $db u krijua nga backup-i"
    }
    # skema e databazes ne versionin e sajtit: vetem skriptet qe mungojne (dbo.T_AVEC_SKEMA); databaza e sapo-krijuar nuk do backup
    $dbUpg = Join-Path $Paketa 'Avec\bin\db-upgrade\avec-db-upgrade.ps1'
    if (Test-Path $dbUpg) {
        $ua = @{ Server = $instanca; Databaza = $db; Po = $true; Rezultat = (Join-Path $Paketa 'db-upgrade-rezultati.json') }
        if ($cfg.sql.adminUser) { $ua.SqlUser = $cfg.sql.adminUser; $ua.SqlPass = $cfg.sql.adminPass }
        if ($ekziston -isnot [DBNull]) {
            & $dbUpg @ua -Kontrollo | Out-Null
            $mung = @((Get-Content $ua.Rezultat -Raw | ConvertFrom-Json).mungojne)
            if ($mung.Count) { Kujdes "Databaza $db nuk ka $($mung.Count) skripte te skemes ($($mung -join ', ')): nis UPGRADE.bat i paketes se upgrade-it" }
            else { Ok "skema e databazes eshte e plote" }
        } else {
            & $dbUpg @ua -PaBackup
            Ok "skema e databazes: $((Get-Content $ua.Rezultat -Raw | ConvertFrom-Json).versioni)"
        }
    } else { Kujdes 'Paketa nuk ka Avec\bin\db-upgrade: skema e databazes nuk u kontrollua' }
    [void](Sql @"
DECLARE @s nvarchar(max);
IF USER_ID(@u) IS NULL
    SET @s = N'CREATE USER ' + QUOTENAME(@u) + N' FOR LOGIN ' + QUOTENAME(@u);
ELSE
    SET @s = N'ALTER USER ' + QUOTENAME(@u) + N' WITH LOGIN = ' + QUOTENAME(@u);
EXEC (@s);
SET @s = N'ALTER ROLE db_owner ADD MEMBER ' + QUOTENAME(@u);
EXEC (@s);
"@ $db @{ '@u' = $au })
    Ok "perdoruesi $au eshte db_owner ne $db"

    # master key i databazes (te dhenat e enkriptuara te punonjesve): e hap SQL vete me celesin e ketij serveri
    $licCfg = Join-Path $sajtiDir 'avecLicense.config'
    $mkPass = $null
    if (Test-Path $licCfg) {
        $m = [regex]::Match([IO.File]::ReadAllText($licCfg), 'key="AvecDbMasterKeyPassword"\s+value="([^"]*)"')
        $v = if ($m.Success) { [Net.WebUtility]::HtmlDecode($m.Groups[1].Value) } else { '' }
        if ($v.StartsWith('dpapi:')) {
            # instalim i perseritur: vlera eshte enkriptuar tashme me DPAPI te ketij serveri (enkripto-sekretet.ps1)
            Add-Type -AssemblyName System.Security
            $b = [Security.Cryptography.ProtectedData]::Unprotect([Convert]::FromBase64String($v.Substring(6)), [Text.Encoding]::UTF8.GetBytes('AVEC.Sekretet.v1'), 'LocalMachine')
            $v = [Text.Encoding]::UTF8.GetString($b)
        }
        if ($v) { $mkPass = $v }
    }
    $kaMk = (Sql "SELECT COUNT(*) n FROM sys.symmetric_keys WHERE name = '##MS_DatabaseMasterKey##'" $db).Rows[0].n
    if ($kaMk -gt 0) {
        if ($mkPass) {
            [void](Sql @"
DECLARE @s nvarchar(max) = N'OPEN MASTER KEY DECRYPTION BY PASSWORD = ' + QUOTENAME(@p, '''');
EXEC (@s + N'; BEGIN TRY ALTER MASTER KEY ADD ENCRYPTION BY SERVICE MASTER KEY; END TRY BEGIN CATCH ALTER MASTER KEY DROP ENCRYPTION BY SERVICE MASTER KEY; ALTER MASTER KEY ADD ENCRYPTION BY SERVICE MASTER KEY; END CATCH; CLOSE MASTER KEY;');
"@ $db @{ '@p' = $mkPass })
            Ok 'master key i databazes hapet nga ky server'
        } else { Kujdes 'Databaza ka master key, por AvecDbMasterKeyPassword mungon ne avecLicense.config: te dhenat e enkriptuara nuk do hapen.' }
    }

    # ------------------------------------------------------------------ 5
    Hapi '5/8 Sajti ne IIS'
    $sajti = Get-Website -Name $emriSajtit -ErrorAction SilentlyContinue
    $dosjaVjeter = $null
    if ($sajti) {
        $dosjaVjeter = [Environment]::ExpandEnvironmentVariables($sajti.physicalPath).TrimEnd('\')
        if ($dosjaVjeter -ieq $sajtiDir) { $dosjaVjeter = $null }
    }
    if (Test-Path "IIS:\AppPools\$pool") { Stop-WebAppPool -Name $pool -ErrorAction SilentlyContinue }
    if ($sajti) { Stop-Website -Name $emriSajtit -ErrorAction SilentlyContinue }
    Start-Sleep -Seconds 2

    if ($dosjaVjeter -and (Test-Path $dosjaVjeter)) {
        Info "Sajti '$emriSajtit' ishte ne ${dosjaVjeter}: po merren sekretet dhe te dhenat e klientit"
        foreach ($s in 'avecLicense.config', 'machineKey.config') {
            $nga = Join-Path $dosjaVjeter $s
            if ((Test-Path $nga) -and -not (Test-Path (Join-Path $sajtiDir $s))) { Copy-Item $nga $sajtiDir; Info "  + $s" }
        }
        foreach ($d in 'App_Data', 'Arkiva', 'CUSTOMREPORTS', 'Import', 'log', 'UploadFiles', 'AvecExport') {
            $nga = Join-Path $dosjaVjeter $d
            if (Test-Path $nga) {
                robocopy $nga (Join-Path $sajtiDir $d) /E /XC /XN /XO /NFL /NDL /NJH /NJS /NP /R:1 /W:1 | Out-Null
                Info "  + $d\"
            }
        }
    }
    foreach ($s in 'avecLicense.config', 'machineKey.config') {
        if (-not (Test-Path (Join-Path $sajtiDir $s))) { throw "Mungon $sajtiDir\$s (duhet ne paketen e klientit)" }
    }

    if (-not (Test-Path "IIS:\AppPools\$pool")) { New-WebAppPool -Name $pool | Out-Null; Info "u krijua pool-i $pool" }
    $pp = "IIS:\AppPools\$pool"
    Set-ItemProperty $pp -Name managedRuntimeVersion -Value 'v4.0'
    Set-ItemProperty $pp -Name managedPipelineMode -Value 0
    Set-ItemProperty $pp -Name enable32BitAppOnWin64 -Value $false
    Set-ItemProperty $pp -Name processModel.idleTimeout -Value ([TimeSpan]::Zero)
    Set-ItemProperty $pp -Name startMode -Value 'AlwaysRunning'
    Set-ItemProperty $pp -Name recycling.periodicRestart.time -Value ([TimeSpan]::Zero)
    Clear-ItemProperty $pp -Name recycling.periodicRestart.schedule
    New-ItemProperty $pp -Name recycling.periodicRestart.schedule -Value @{ value = '03:00:00' } | Out-Null

    $zene = Get-WebBinding -Port $porta -ErrorAction SilentlyContinue | Where-Object { $_.ItemXPath -notmatch "@name='$emriSajtit'" }
    if ($zene) { throw "Porta $porta perdoret nga nje sajt tjeter ne IIS ($($zene.ItemXPath)). Ndrysho iis.porta ne instalo\klienti.json." }
    if (-not $sajti) {
        New-Website -Name $emriSajtit -Port $porta -PhysicalPath $sajtiDir -ApplicationPool $pool | Out-Null
        Info "u krijua sajti $emriSajtit (porta $porta)"
    } else {
        Set-ItemProperty "IIS:\Sites\$emriSajtit" -Name physicalPath -Value $sajtiDir
        Set-ItemProperty "IIS:\Sites\$emriSajtit" -Name applicationPool -Value $pool
        if (-not (Get-WebBinding -Name $emriSajtit -Protocol http -Port $porta)) { New-WebBinding -Name $emriSajtit -Protocol http -IPAddress '*' -Port $porta }
        Info "sajti $emriSajtit -> $sajtiDir"
    }
    Set-ItemProperty "IIS:\Sites\$emriSajtit" -Name applicationDefaults.preloadEnabled -Value $true
    icacls $sajtiDir /grant "IIS AppPool\${pool}:(OI)(CI)M" /T /Q | Out-Null

    # kopjet e vjetra te kompiluara te sajtit (perndryshe ASP.NET mund te sherbeje temen e vjeter)
    # Vetem dosjet qe s'i perdor asnje sajt tjeter qe punon (p.sh. Alpha e vjeter ne te njejtin server): nje dosje ne perdorim
    # (DLL te ngarkuara nga w3wp) nuk riemertohet, keshtu qe mbetet e paprekur; pjesa tjeter fshihet (vetem kompilohet perseri).
    $tmp = Join-Path $env:windir 'Microsoft.NET\Framework64\v4.0.30319\Temporary ASP.NET Files\root'
    if (Test-Path $tmp) {
        foreach ($d in @(Get-ChildItem $tmp -Directory -Force -ErrorAction SilentlyContinue | ForEach-Object { Get-ChildItem $_.FullName -Directory -Force -ErrorAction SilentlyContinue })) {
            $fshi = "$($d.FullName).fshi-" + (Get-Date -Format 'HHmmss')
            try { Rename-Item $d.FullName $fshi -ErrorAction Stop } catch { continue }
            Remove-Item $fshi -Recurse -Force -ErrorAction SilentlyContinue
        }
    }

    # sekretet e avecLicense.config: DPAPI e ketij serveri (kopja e skedarit nuk hapet gjetiu)
    & (Join-Path $PSScriptRoot 'enkripto-sekretet.ps1') -Rruga (Join-Path $sajtiDir 'avecLicense.config')

    if ($cfg.iis.rrjet) {
        $rregulli = "AVEC Accounting $porta"
        Get-NetFirewallRule -DisplayName $rregulli -ErrorAction SilentlyContinue | Remove-NetFirewallRule
        New-NetFirewallRule -DisplayName $rregulli -Direction Inbound -Protocol TCP -LocalPort $porta -Action Allow -Profile 'Domain,Private' | Out-Null
        Ok "firewall: porta $porta e hapur per rrjetin lokal"
    }
    Start-WebAppPool -Name $pool
    Start-Website -Name $emriSajtit
    Ok "IIS: http://localhost:$porta/ (pool $pool, 64-bit, keep-warm)"

    # ------------------------------------------------------------------ 6
    Hapi '6/8 Backup ne bucket'
    $bkDir = Join-Path $Paketa 'backup'
    if ($cfg.backup.bucket -and (Test-Path (Join-Path $bkDir 'install-backup.ps1'))) {
        $rr = Join-Path $env:ProgramData 'AvecBackup'
        New-Item -ItemType Directory -Force $rr | Out-Null
        foreach ($k in 'writer-key.json', 'reader-key.json') {
            if (-not (Test-Path (Join-Path $bkDir $k))) { throw "Mungon backup\$k ne paketen" }
            Copy-Item (Join-Path $bkDir $k) $rr -Force
        }
        $svc = (Get-CimInstance Win32_Service -Filter "Name='$sherbimi'").StartName
        if (-not $svc) { $svc = if ($emriInst -eq 'MSSQLSERVER') { 'NT Service\MSSQLSERVER' } else { 'NT Service\MSSQL$' + $emriInst } }
        if ($svc -eq 'LocalSystem') { $svc = 'SYSTEM' }
        & (Join-Path $bkDir 'install-backup.ps1') -Bucket $cfg.backup.bucket -SqlInstance $instanca -SqlUser $au -SqlPassword $cfg.sql.avecPass `
            -Databases @($db) -SqlServiceAccount $svc -DailyAt $cfg.backup.ora -OverwriteConfig
        if (-not (Get-Command sqlcmd.exe -ErrorAction SilentlyContinue)) {
            $sc = Join-Path $bkDir 'sqlcmd.exe'
            if (-not (Test-Path $sc)) { throw 'sqlcmd.exe mungon ne server dhe ne backup\ te paketes' }
            Copy-Item $sc (Join-Path $rr 'scripts\sqlcmd.exe') -Force
            $cj = Join-Path $rr 'config.json'
            $c = Get-Content $cj -Raw | ConvertFrom-Json
            $c | Add-Member -NotePropertyName sqlcmdPath -NotePropertyValue (Join-Path $rr 'scripts\sqlcmd.exe') -Force
            $c | ConvertTo-Json | Set-Content $cj -Encoding UTF8
            Info 'sqlcmd.exe i paketes (go-sqlcmd) perdoret per backup-in'
        }
        Start-ScheduledTask -TaskName 'AVEC Backup Offsite'
        Ok "backup i nates ne gs://$($cfg.backup.bucket) ne ora $($cfg.backup.ora); i pari po behet tani (rezultati: $rr\last-run.json)"
    } else { Kujdes 'Backup-i ne bucket NUK u konfigurua (mungon backup.bucket ose dosja backup\ ne paketen).' }

    # ------------------------------------------------------------------ 7
    Hapi '7/8 Perditesimi automatik dhe shkurtorja'
    $pdDir = Join-Path $Paketa 'perditesimi'
    $pdKey = Join-Path $pdDir 'release-reader-key.json'
    if ((Test-Path (Join-Path $pdDir 'install-perditesimi.ps1')) -and (Test-Path $pdKey)) {
        try {
            & (Join-Path $pdDir 'install-perditesimi.ps1') -KeyFile $pdKey -Sajti $sajtiDir -AppPool $cfg.iis.pool `
                -UrlKontrolli "http://localhost:$porta/Prezantohu.aspx"
            Ok "perditesimi automatik cdo nate ne 02:30 (C:\ProgramData\AvecUpdate)"
        } catch { Kujdes "Perditesimi automatik nuk u instalua: $($_.Exception.Message) (a del serveri ne internet drejt storage.googleapis.com?)" }
        Remove-Item $pdKey -Force -ErrorAction SilentlyContinue   # kopja e instaluar mbetet ne C:\ProgramData\AvecUpdate (vetem SYSTEM/Administrators)
    } else { Kujdes 'Perditesimi automatik NUK u instalua (mungon perditesimi\ ose celesi ne paketen): perditesimet behen me dore.' }
    $lnk = Join-Path ([Environment]::GetFolderPath('CommonDesktopDirectory')) 'AVEC Accounting.url'
    Set-Content $lnk "[InternetShortcut]`r`nURL=http://localhost:$porta/`r`n" -Encoding ASCII
    $vjeter = Join-Path ([Environment]::GetFolderPath('CommonDesktopDirectory')) 'AVEC Accounting.lnk'
    if (Test-Path $vjeter) { Remove-Item $vjeter -Force }   # shkurtorja e Avec.exe nga instalimet e meparshme
    Ok 'shkurtorja "AVEC Accounting" ne desktop-in e te gjithe perdoruesve'

    # ------------------------------------------------------------------ 8
    Hapi '8/8 Hapja e pare'
    $url = "http://localhost:$porta/Prezantohu.aspx"
    $statusi = 0
    for ($i = 0; $i -lt 3 -and $statusi -ne 200; $i++) {
        try { $statusi = (Invoke-WebRequest $url -UseBasicParsing -TimeoutSec 300).StatusCode }
        catch { Info "provo perseri: $($_.Exception.Message)"; Start-Sleep -Seconds 5 }
    }
    if ($statusi -ne 200) { throw "Faqja e hyrjes nuk u hap ($url). Shiko $sajtiDir\log dhe Event Viewer > Application." }
    Ok "$url = 200"

    Write-Host ''
    Write-Host ('AVEC u instalua per {0:N1} min.' -f ((Get-Date) - $t0).TotalMinutes) -ForegroundColor Green
    Write-Host "Hap: http://localhost:$porta/  (ose shkurtoren AVEC Accounting) dhe bej login-in e proves."
    foreach ($p in $paralajmerime) { Write-Host "KUJDES: $p" -ForegroundColor Yellow }
    Write-Host "Log: $log"
}
catch {
    Write-Host ''
    Write-Host "GABIM: $($_.Exception.Message)" -ForegroundColor Red
    Write-Host "Ne rreshtin $($_.InvocationInfo.ScriptLineNumber): $($_.InvocationInfo.Line.Trim())"
    Write-Host "Asgje nuk u fshi. Rregullo shkakun dhe nis perseri INSTALO-AVEC.bat. Log: $log"
    Stop-Transcript | Out-Null
    exit 1
}
Stop-Transcript | Out-Null
