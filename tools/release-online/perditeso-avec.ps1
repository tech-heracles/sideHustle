<#
  Perditesuesi automatik i AVEC Accounting ne serverin e klientit.

  Cdo nate (Task Scheduler 'AVEC Perditesimi', si SYSTEM) ose me dore:
    1. lexon gs://<bucket>/kanalet/<kanali>.json (ose releases/<versioniFiks>/release.json)
    2. krahason me versionin e instaluar (<sajti>\bin\avec-release.json); nese eshte i njejte, del
    3. shkarkon zip-in ne <workDir>\shkarkime, kontrollon madhesine dhe SHA256
    4. e hap ne <prind>\<sajti>-new-<versioni> dhe kontrollon qe eshte pakete e plote e kompiluar
    5. kopjon aty konfigurimet e serverit (machineKey/avecLicense.config; Web.config mbetet ai i paketes; pa connectionStrings.config)
    6. app_offline.htm ne sajtin aktual, ndal app pool-in; nese paketa ka upgrade-in e databazes
       (bin\db-upgrade\avec-db-upgrade.ps1, docs/upgrade-klienti.md): per cdo databaze te ketij serveri (lidhjet nga
       serveri i licencave, si ne sajt) backup COPY_ONLY i verifikuar, pastaj vetem skriptet qe mungojne
    7. leviz dosjet e klientit (Arkiva, CUSTOMREPORTS, Import, log, App_Data, ...) ne sajtin e ri: skedaret qe i ka
       paketa mbeten te paketes, cdo gje tjeter e klientit kalon (levizje, jo kopje: e menjehershme)
    8. <sajti> -> <sajti>-old-<versioni i vjeter>-<ore>, <sajti>-new-<v> -> <sajti>   (IIS s'ka nevoje per ndryshim)
    9. fshin Temporary ASP.NET Files\root, ndez app pool-in, hap urlKontrolli (pret deri 3 min)
   10. nese upgrade-i i databazes deshton ose faqja nuk hapet: rikthim automatik ne versionin e vjeter (edhe databazat
       nga backup-i i asaj nate) dhe versioni shenohet si i refuzuar (nuk provohet me cdo nate; versioni tjeter qe
       publikohet instalohet normalisht)
   11. mban mbajVersioneTeVjetra dosje te vjetra (pa te dhena: ato jane levizur), fshin me te vjetrat
   12. i raporton rezultatin serverit te licencave (app-i i licencave: kolona "Versioni" e serverave)
   13. PC i fikur/rrezuar ne mes te nderrimit (hapat 6-9): <workDir>\nderrimi.json e shenon cdo hap; ekzekutimi i radhes
       (pas ndezjes, StartWhenAvailable) e kthen sajtin, dosjet e klientit dhe databazat (nga backup-i i atij nderrimi)
       ne gjendjen e meparshme, ose e perfundon nese nderrimi kishte mbaruar dhe sajti i ri hapet; pastaj vazhdon normalisht

  Perdorimi (PowerShell si Administrator):
    .\perditeso-avec.ps1                  kontrollon dhe instalon nese ka version te ri
    .\perditeso-avec.ps1 -VetemKontrollo  vetem tregon versionin e instaluar dhe ate ne dispozicion
    .\perditeso-avec.ps1 -Detyro          instalon edhe nese versioni eshte i refuzuar ose automatik=false
                                          (kanali vendos: nese kanali jep nje version me te vjeter, instalohet ai)
    .\perditeso-avec.ps1 -Rikthe          kthehet ne versionin e meparshem (dosja me e re <sajti>-old-*) dhe
                                          shenon versionin aktual si te refuzuar (databaza NUK rikthehet: backup-i i
                                          perditesimit te fundit eshte ne logs\ si 'backup')

  Nuk ka nevoje per gcloud: hyrja ne GCS behet me celesin e service account-it (vetem lexim) direkt me REST.
  Konfigurimi: C:\ProgramData\AvecUpdate\config.json (shih config.example.json).
#>
param(
    [string]$ConfigPath = 'C:\ProgramData\AvecUpdate\config.json',
    [switch]$VetemKontrollo,
    [switch]$Detyro,
    [switch]$Rikthe
)

$ErrorActionPreference = 'Stop'
$ProgressPreference = 'SilentlyContinue'
[Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12
Add-Type -AssemblyName System.IO.Compression.FileSystem

$cfg = Get-Content $ConfigPath -Raw | ConvertFrom-Json
function Opt($name, $default) { if ($null -ne $cfg.$name -and "$($cfg.$name)" -ne '') { return $cfg.$name } return $default }

$workDir   = Opt 'workDir' (Split-Path $ConfigPath)
$kanali    = Opt 'kanali' 'stable'
$sajti     = (Opt 'sajti' 'C:\Sites\Avec').TrimEnd('\')
$appPool   = Opt 'appPool' 'AvecPool'
$urlTest   = Opt 'urlKontrolli' 'http://localhost/Prezantohu.aspx'
$mbaj      = [int](Opt 'mbajVersioneTeVjetra' 2)
$konfigs   = @(Opt 'konfigurimet' @('machineKey.config', 'avecLicense.config'))
$dosjet    = @(Opt 'dosjetEKlientit' @('Arkiva', 'CUSTOMREPORTS', 'Import', 'log', 'App_Data', 'UploadFiles', 'AvecExport'))
$pastroTmp = [bool](Opt 'pastroTempAspNet' $true)
# relative ndaj sajtit te ri; "" ne config = pa upgrade DB (Opt e kthen bosh-in ne default, prandaj lexohet direkt)
$dbUpgrade = if ($cfg.PSObject.Properties.Name -contains 'dbUpgrade') { "$($cfg.dbUpgrade)" } else { 'bin\db-upgrade\avec-db-upgrade.ps1' }
$prindi    = Split-Path $sajti -Parent
$emri      = Split-Path $sajti -Leaf
$appcmd    = Join-Path $env:windir 'System32\inetsrv\appcmd.exe'

$logDir = Join-Path $workDir 'logs'
$shkDir = Join-Path $workDir 'shkarkime'
New-Item -ItemType Directory -Force $logDir, $shkDir | Out-Null
$logFile = Join-Path $logDir "perditesimi_$((Get-Date).ToString('yyyy-MM'))-log.txt"
$refuzuarPath = Join-Path $workDir 'versione-te-refuzuara.json'

function Write-Log([string]$msg) {
    $line = "$(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')  $msg"
    Add-Content -Path $logFile -Value $line -Encoding UTF8
    Write-Host $line   # jo Write-Output: Write-Log thirret brenda funksioneve qe kthejne vlere
}
# 2000 = u instalua, 2001 = deshtoi (sajti u rikthye), 2002 = deshtoi dhe rikthimi deshtoi (sajti mund te jete jashte pune)
function Write-Event([string]$msg, [int]$id) {
    $type = if ($id -eq 2000) { 'Information' } else { 'Error' }
    try { Write-EventLog -LogName Application -Source 'AvecUpdate' -EventId $id -EntryType $type -Message $msg } catch { }
}
function Save-Gjendja([hashtable]$g) {
    $g['koha'] = (Get-Date).ToString('s')
    $g | ConvertTo-Json | Set-Content (Join-Path $workDir 'last-run.json') -Encoding UTF8
}

# ---------- GCS (OAuth2 me JWT te service account-it, pa gcloud) ----------
function ConvertTo-B64Url([byte[]]$b) { [Convert]::ToBase64String($b).TrimEnd('=').Replace('+', '-').Replace('/', '_') }

$script:token = $null
function Get-Token {
    if ($script:token) { return $script:token }
    $key = Get-Content (Opt 'keyFile' (Join-Path $workDir 'reader-key.json')) -Raw | ConvertFrom-Json
    $now = [DateTimeOffset]::UtcNow.ToUnixTimeSeconds()
    $tokenUri = if ($key.token_uri) { $key.token_uri } else { 'https://oauth2.googleapis.com/token' }
    $head = ConvertTo-B64Url ([Text.Encoding]::UTF8.GetBytes('{"alg":"RS256","typ":"JWT"}'))
    $claims = [ordered]@{ iss = $key.client_email; scope = 'https://www.googleapis.com/auth/devstorage.read_only'; aud = $tokenUri; iat = $now; exp = $now + 3000 }
    $body = ConvertTo-B64Url ([Text.Encoding]::UTF8.GetBytes(($claims | ConvertTo-Json -Compress)))
    $der = [Convert]::FromBase64String(($key.private_key -replace '-----[A-Z ]+-----', '' -replace '\s', ''))
    $cng = [Security.Cryptography.CngKey]::Import($der, [Security.Cryptography.CngKeyBlobFormat]::Pkcs8PrivateBlob)
    $rsa = New-Object Security.Cryptography.RSACng($cng)
    try {
        $sig = $rsa.SignData([Text.Encoding]::ASCII.GetBytes("$head.$body"), [Security.Cryptography.HashAlgorithmName]::SHA256, [Security.Cryptography.RSASignaturePadding]::Pkcs1)
    } finally { $rsa.Dispose(); $cng.Dispose() }
    $jwt = "$head.$body.$(ConvertTo-B64Url $sig)"
    $r = Invoke-RestMethod -Method Post -Uri $tokenUri -ContentType 'application/x-www-form-urlencoded' `
        -Body "grant_type=urn%3Aietf%3Aparams%3Aoauth%3Agrant-type%3Ajwt-bearer&assertion=$jwt"
    $script:token = $r.access_token
    return $script:token
}
function Get-GcsUrl([string]$obj) { "https://storage.googleapis.com/storage/v1/b/$($cfg.bucket)/o/$([Uri]::EscapeDataString($obj))?alt=media" }
function Get-GcsJson([string]$obj) {
    Invoke-RestMethod -Uri (Get-GcsUrl $obj) -Headers @{ Authorization = "Bearer $(Get-Token)" }
}
function Get-GcsFile([string]$obj, [string]$dst) {
    $wc = New-Object Net.WebClient
    try {
        $wc.Headers.Add('Authorization', "Bearer $(Get-Token)")
        $wc.DownloadFile((Get-GcsUrl $obj), $dst)
    } finally { $wc.Dispose() }
}

# ---------- serveri i licencave (si sajti: avecLicense.config i sajtit) ----------
function Read-Licenca([string]$dir) {
    $f = Join-Path $dir 'avecLicense.config'
    [xml]$x = Get-Content -LiteralPath $f -Raw
    $v = @{}
    foreach ($a in @($x.SelectNodes('//appSettings/add'))) { $v[$a.key] = $a.value }
    $celesi = "$($v['AvecInstallationKey'])"
    if ($celesi.StartsWith('dpapi:')) {
        Add-Type -AssemblyName System.Security
        $b = [Security.Cryptography.ProtectedData]::Unprotect([Convert]::FromBase64String($celesi.Substring(6)),
            [Text.Encoding]::UTF8.GetBytes('AVEC.Sekretet.v1'), 'LocalMachine')
        $celesi = [Text.Encoding]::UTF8.GetString($b)
    }
    if (-not $v['AvecLicenseUrl'] -or -not $v['AvecInstallationId'] -or -not $celesi) { throw "avecLicense.config pa AvecLicenseUrl/AvecInstallationId/AvecInstallationKey" }
    return @{ url = $v['AvecLicenseUrl']; id = $v['AvecInstallationId']; celesi = $celesi }
}
function Invoke-Licencat([hashtable]$trupi) {
    $l = Read-Licenca $sajti
    $trupi['installationId'] = $l.id
    $json = $trupi | ConvertTo-Json -Depth 5 -Compress
    $r = Invoke-RestMethod -Method Post -Uri $l.url -Headers @{ 'X-Avec-Key' = $l.celesi } -ContentType 'application/json; charset=utf-8' `
        -Body ([Text.Encoding]::UTF8.GetBytes($json)) -TimeoutSec 30
    return @{ pergjigja = $r; celesi = $l.celesi }
}
# Pale e LicencatAvec.Dekripto (AvecCommon): "v1:" + base64(iv[16] | AES-256-CBC | HMAC-SHA256(iv | shifra))
function Unprotect-Lidhja([string]$enc, [string]$celesi) {
    if (-not $enc -or -not $enc.StartsWith('v1:')) { return $null }
    $sha = [Security.Cryptography.SHA256]::Create()
    $hex = -join ($sha.ComputeHash([Text.Encoding]::UTF8.GetBytes($celesi)) | ForEach-Object { $_.ToString('x2') })
    $encKey = $sha.ComputeHash([Text.Encoding]::UTF8.GetBytes("AVEC.conn.enc|$hex"))
    $macKey = $sha.ComputeHash([Text.Encoding]::UTF8.GetBytes("AVEC.conn.mac|$hex"))
    $p = [Convert]::FromBase64String($enc.Substring(3))
    $n = $p.Length - 32
    $mac = (New-Object Security.Cryptography.HMACSHA256 (, $macKey)).ComputeHash($p, 0, $n)
    for ($i = 0; $i -lt 32; $i++) { if ($mac[$i] -ne $p[$n + $i]) { throw 'Lidhja e enkriptuar nuk u verifikua (celes instalimi i ndryshem?)' } }
    $aes = [Security.Cryptography.Aes]::Create()
    $aes.Mode = 'CBC'; $aes.Padding = 'PKCS7'; $aes.Key = $encKey; $aes.IV = $p[0..15]
    $d = $aes.CreateDecryptor()
    return [Text.Encoding]::UTF8.GetString($d.TransformFinalBlock($p, 16, $n - 16))
}
# Databazat e ketij serveri (nje here secila, edhe kur disa licenca perdorin te njejten databaze)
function Get-Databazat {
    $r = Invoke-Licencat @{}
    $lista = @{}
    foreach ($c in @($r.pergjigja.companies)) {
        $cs = Unprotect-Lidhja "$($c.connectionStringEnc)" $r.celesi
        if (-not $cs) { continue }
        $b = New-Object Data.SqlClient.SqlConnectionStringBuilder $cs
        $k = "$($b.DataSource)|$($b.InitialCatalog)".ToLowerInvariant()
        if (-not $lista.ContainsKey($k)) { $lista[$k] = @{ cs = $cs; emri = "$($b.DataSource)\$($b.InitialCatalog)"; db = $b.InitialCatalog } }
    }
    return @($lista.Values)
}
# Rezultati per app-in e licencave (avecInstallations/{id}.lastUpdate); nje gabim ketu nuk ndal asgje
function Send-Raport([bool]$ok, [string]$veprimi, [string]$versioni, [string]$ngaVersioni, [string]$gabimi) {
    # "raportoLicencat": false ne config (p.sh. sajt testi qe huazon avecLicense.config te nje serveri tjeter)
    if ($cfg.PSObject.Properties.Name -contains 'raportoLicencat' -and -not $cfg.raportoLicencat) { return }
    try {
        [void](Invoke-Licencat @{ update = @{ ok = $ok; action = $veprimi; version = $versioni; fromVersion = $ngaVersioni; error = "$gabimi" } })
    } catch { Write-Log "  (raporti per serverin e licencave nuk u dergua: $($_.Exception.Message))" }
}

# ---------- databazat ----------
function Invoke-Sql([string]$cs, [string]$sql, [hashtable]$param = @{}) {
    $c = New-Object Data.SqlClient.SqlConnection $cs
    try {
        $c.Open()
        $cmd = $c.CreateCommand(); $cmd.CommandText = $sql; $cmd.CommandTimeout = 0
        foreach ($k in $param.Keys) { [void]$cmd.Parameters.AddWithValue($k, $param[$k]) }
        return $cmd.ExecuteScalar()
    } finally { $c.Dispose() }
}
function Get-MasterCs([string]$cs) {
    $b = New-Object Data.SqlClient.SqlConnectionStringBuilder $cs
    # indeksi, jo vetia: PowerShell e con "$b.InitialCatalog = ..." te indeksi i IDictionary si celes "InitialCatalog" (gabim)
    $b['Initial Catalog'] = 'master'; $b['Pooling'] = $false
    return $b.ConnectionString
}
function Restore-Databaza([hashtable]$d) {
    $q = "DECLARE @db sysname = @emri, @s nvarchar(max);
SET @s = N'ALTER DATABASE ' + QUOTENAME(@db) + N' SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
RESTORE DATABASE ' + QUOTENAME(@db) + N' FROM DISK = @f WITH REPLACE;
ALTER DATABASE ' + QUOTENAME(@db) + N' SET MULTI_USER;';
EXEC sp_executesql @s, N'@f nvarchar(4000)', @f = @f"
    try { Invoke-Sql (Get-MasterCs $d.cs) $q @{ '@emri' = $d.db; '@f' = $d.backup } | Out-Null }
    catch {
        try { Invoke-Sql (Get-MasterCs $d.cs) ("ALTER DATABASE [" + $d.db.Replace(']', ']]') + "] SET MULTI_USER") | Out-Null } catch { }
        throw
    }
}
# Skriptet SQL qe mungojne: bin\db-upgrade\avec-db-upgrade.ps1 i paketes se re (backup-in COPY_ONLY e ben vete, vetem
# kur ka skripte per te ekzekutuar; rruga e tij ruhet ne $d.backup per rikthimin)
function Invoke-DbUpgrade([string]$skripti, [hashtable]$d) {
    $b = New-Object Data.SqlClient.SqlConnectionStringBuilder $d.cs
    $rezF = Join-Path $workDir ("db-upgrade-{0}.json" -f ($d.db -replace '[^\w\.-]', '_'))
    Remove-Item $rezF -Force -ErrorAction SilentlyContinue
    $arg = @('-NoProfile', '-ExecutionPolicy', 'Bypass', '-File', $skripti, '-Server', $b.DataSource, '-Databaza', $b.InitialCatalog, '-Po', '-BackupIRi', '-Rezultat', $rezF)
    if (-not $b.IntegratedSecurity) { $arg += @('-SqlUser', $b.UserID, '-SqlPass', $b.Password) }
    $out = & powershell.exe @arg 2>&1
    $kodi = $LASTEXITCODE
    foreach ($l in @($out | Select-Object -Last 40)) { Write-Log "    $l" }
    $r = if (Test-Path $rezF) { Get-Content $rezF -Raw | ConvertFrom-Json } else { $null }
    if ($r -and $r.backup) { $d.backup = "$($r.backup)" }
    if ($kodi -ne 0 -or -not $r -or $r.statusi -ne 'ok') {
        throw "upgrade-i i databazes $($d.emri) deshtoi: $(if ($r -and $r.gabimi) { $r.gabimi } else { "kodi $kodi" })$(if ($r -and $r.log) { " (log: $($r.log))" })"
    }
    Write-Log ("    {0}: {1} skripte, skema {2}{3}" -f $d.emri, @($r.ekzekutuar).Count, $r.versioni, $(if ($d.backup) { ", backup $($d.backup)" } else { '' }))
}

# ---------- IIS ----------
function Get-PoolState {
    $eap = $ErrorActionPreference; $ErrorActionPreference = 'Continue'
    try { "$(& $appcmd list apppool "$appPool" /text:state 2>&1 | Select-Object -First 1)".Trim() } finally { $ErrorActionPreference = $eap }
}
function Stop-Pool {
    if ((Get-PoolState) -ne 'Stopped') { & $appcmd stop apppool /apppool.name:"$appPool" | Out-Null }
    for ($i = 0; $i -lt 60 -and (Get-PoolState) -ne 'Stopped'; $i++) { Start-Sleep 1 }
    if ((Get-PoolState) -ne 'Stopped') { throw "App pool $appPool nuk u ndal" }
    Start-Sleep 3   # w3wp mbaron se lishuari skedaret
}
function Start-Pool {
    if ((Get-PoolState) -ne 'Started') { & $appcmd start apppool /apppool.name:"$appPool" | Out-Null }
}
function Test-Sajti {
    $deri = (Get-Date).AddMinutes(3)
    $gabimi = ''
    while ((Get-Date) -lt $deri) {
        try {
            $r = Invoke-WebRequest -Uri $urlTest -UseBasicParsing -TimeoutSec 120 -MaximumRedirection 5
            if ($r.StatusCode -eq 200) { return '' }
            $gabimi = "status $($r.StatusCode)"
        } catch { $gabimi = $_.Exception.Message }
        Start-Sleep 5
    }
    return $gabimi
}

# ---------- skedaret ----------
function Rename-Me-Riprovim([string]$nga, [string]$ne) {
    for ($i = 1; ; $i++) {
        try { Rename-Item -LiteralPath $nga -NewName (Split-Path $ne -Leaf); return }
        catch { if ($i -ge 20) { throw "Nuk u riemerua $nga -> ${ne}: $($_.Exception.Message)" }; Start-Sleep 3 }
    }
}
# Leviz nga $src ne $dst cdo gje qe $dst nuk e ka. Kur te dyja kane te njejtin skedar, mbetet ai i $dst (paketa).
# Kthen listen e levizjeve qe te kthehen mbrapsht ne rast deshtimi.
function Move-Bashko([string]$src, [string]$dst, [System.Collections.ArrayList]$levizjet) {
    if (-not (Test-Path -LiteralPath $src)) { return }
    if (-not (Test-Path -LiteralPath $dst)) {
        # shenohet ne ditar PARA levizjes: nese PC fiket ketu, rikthimi e di ku ta kerkoje
        if ($script:ditar) { [void]$script:ditar.levizjet.Add(@{ nga = $src; ne = $dst }); Save-Ditar '' }
        Move-Item -LiteralPath $src -Destination $dst
        [void]$levizjet.Add(@($src, $dst))
        return
    }
    if (-not (Test-Path -LiteralPath $src -PathType Container) -or -not (Test-Path -LiteralPath $dst -PathType Container)) { return }
    foreach ($c in Get-ChildItem -LiteralPath $src -Force) {
        Move-Bashko $c.FullName (Join-Path $dst $c.Name) $levizjet
    }
}
function Undo-Levizjet([System.Collections.ArrayList]$levizjet) {
    for ($i = $levizjet.Count - 1; $i -ge 0; $i--) {
        $p = $levizjet[$i]
        try { Move-Item -LiteralPath $p[1] -Destination $p[0] } catch { Write-Log "  KUJDES: nuk u kthye $($p[1]) -> $($p[0]): $($_.Exception.Message)" }
    }
}
function Get-Instaluar([string]$dir) {
    $f = Join-Path $dir 'bin\avec-release.json'
    if (Test-Path -LiteralPath $f) { return (Get-Content -LiteralPath $f -Raw | ConvertFrom-Json) }
    return $null
}
# (ConvertFrom-Json) | ForEach-Object: ne PS 5.1 ConvertFrom-Json e nxjerr listen si nje objekt te vetem
function Get-Refuzuar { if (Test-Path $refuzuarPath) { @((Get-Content $refuzuarPath -Raw | ConvertFrom-Json) | ForEach-Object { $_ }) } else { @() } }
function Add-Refuzuar([string]$v, [string]$arsye) {
    $l = [System.Collections.ArrayList]@(Get-Refuzuar)
    [void]$l.Add([ordered]@{ versioni = $v; koha = (Get-Date).ToString('s'); arsye = $arsye })
    ConvertTo-Json -InputObject @($l) -Depth 3 | Set-Content $refuzuarPath -Encoding UTF8
}
function Remove-TempAspNet {
    if (-not $pastroTmp) { return }
    foreach ($fw in 'Framework64', 'Framework') {
        $root = Join-Path $env:windir "Microsoft.NET\$fw\v4.0.30319\Temporary ASP.NET Files\root"
        if (Test-Path $root) { Get-ChildItem $root -Force | ForEach-Object { Remove-Item -LiteralPath $_.FullName -Recurse -Force -ErrorAction SilentlyContinue } }
    }
}
# ---------- ditari i nderrimit (PC i fikur / i rrezuar ne mes te perditesimit) ----------
# nderrimi.json shkruhet para cdo hapi qe prek sajtin ose databazat; fshihet kur nderrimi mbaron (mire ose me rikthim).
# Nese ekziston ne nisjen e radhes, Restore-Nderprerje e kthen sajtin ne gjendjen para nderrimit (ose e perfundon,
# kur nderrimi kishte mbaruar dhe sajti i ri hapet).
Add-Type -AssemblyName System.Security
$ditarPath = Join-Path $workDir 'nderrimi.json'
$script:ditar = $null
$fazat = @('ndalim', 'db', 'levizje', 'riemerim', 'kontroll', 'rikthim')
function Protect-Tekst([string]$t) {
    [Convert]::ToBase64String([Security.Cryptography.ProtectedData]::Protect([Text.Encoding]::UTF8.GetBytes($t), $null, 'LocalMachine'))
}
function Unprotect-Tekst([string]$t) {
    [Text.Encoding]::UTF8.GetString([Security.Cryptography.ProtectedData]::Unprotect([Convert]::FromBase64String($t), $null, 'LocalMachine'))
}
function New-Ditar([string]$iRi, [string]$vjeter, [string]$versioni, [string]$ngaVersioni, [array]$dbs) {
    $script:ditar = [ordered]@{
        koha = (Get-Date).ToString('s'); faza = ''; sajti = $sajti; iRi = $iRi; vjeter = $vjeter
        versioni = $versioni; ngaVersioni = $ngaVersioni
        levizjet = New-Object System.Collections.ArrayList
        dbs = @($dbs | ForEach-Object { @{ emri = $_.emri; db = $_.db; cs = (Protect-Tekst $_.cs) } })
    }
    Save-Ditar ''
}
function Save-Ditar([string]$faza) {
    if (-not $script:ditar) { return }
    if ($faza) { $script:ditar.faza = $faza }
    $script:ditar | ConvertTo-Json -Depth 5 | Set-Content $ditarPath -Encoding UTF8
}
function Remove-Ditar { $script:ditar = $null; Remove-Item $ditarPath -Force -ErrorAction SilentlyContinue }

# Backup-i qe bera avec-db-upgrade.ps1 (-BackupIRi) per kete nderrim: me i riu 'AVEC para upgrade' pas nisjes se ditarit.
# Pa backup = skriptet nuk kishin nisur (backup-i behet para tyre) = databaza e paprekur.
function Find-BackupINderrimit([hashtable]$d, [datetime]$nga) {
    $q = "SELECT TOP (1) m.physical_device_name FROM msdb.dbo.backupset s JOIN msdb.dbo.backupmediafamily m ON m.media_set_id = s.media_set_id
WHERE s.database_name = @d AND s.name = N'AVEC para upgrade' AND s.type = 'D' AND s.backup_finish_date >= @nga ORDER BY s.backup_finish_date DESC"
    $r = Invoke-Sql (Get-MasterCs $d.cs) $q @{ '@d' = $d.db; '@nga' = $nga.AddMinutes(-2) }
    if ($r -is [DBNull]) { return $null }
    return $r
}

function Restore-Nderprerje {
    $j = Get-Content $ditarPath -Raw | ConvertFrom-Json
    $faza = "$($j.faza)"
    Write-Log "NDERPRERJE: perditesimi $($j.ngaVersioni) -> $($j.versioni) i $($j.koha) u nderpre ne fazen '$faza'"
    if ("$($j.sajti)" -ne $sajti) { throw "Ditari $ditarPath eshte per sajtin $($j.sajti), jo per ${sajti}: rregulloje me dore" }
    $iRi = "$($j.iRi)"; $vjeter = "$($j.vjeter)"
    $nr = [array]::IndexOf($fazat, $faza)

    if ($nr -lt 0) {
        # para app_offline: sajti nuk ishte prekur fare
        Write-Log '  Sajti nuk ishte prekur; vetem pastrim'
        Remove-Ditar
        return
    }

    # nderrimi kishte mbaruar: nese sajti i ri hapet, mbetet
    if ($faza -eq 'kontroll' -and -not (Test-Path -LiteralPath (Join-Path $sajti 'app_offline.htm')) -and (Get-Instaluar $sajti).versioni -eq $j.versioni) {
        Remove-TempAspNet
        Start-Pool
        $g = Test-Sajti
        if (-not $g) {
            Remove-Item -LiteralPath (Join-Path $vjeter 'app_offline.htm') -Force -ErrorAction SilentlyContinue
            $msg = "AVEC Accounting u perditesua: $($j.ngaVersioni) -> $($j.versioni) (kontrolli i fundit u perfundua pas nderprerjes)"
            Write-Log "  $msg"; Write-Event $msg 2000
            Save-Gjendja @{ ok = $true; veprimi = 'perditesim'; versioni = "$($j.versioni)"; ngaVersioni = "$($j.ngaVersioni)" }
            Send-Raport $true 'perditesim' "$($j.versioni)" "$($j.ngaVersioni)" ''
            Remove-Ditar
            return
        }
        Write-Log "  Sajti i ri nuk hapet ($g): rikthim"
    }

    Stop-Pool
    # 1. sajti i vjeter ne vendin e tij
    if (Test-Path -LiteralPath $vjeter) {
        if (Test-Path -LiteralPath $sajti) {
            if (Test-Path -LiteralPath $iRi) { throw "Ekzistojne $sajti, $vjeter dhe $iRi njekohesisht: rregulloje me dore (shih $ditarPath)" }
            Rename-Me-Riprovim $sajti $iRi
        }
        Rename-Me-Riprovim $vjeter $sajti
        Write-Log "  $vjeter -> $sajti"
    }
    if (-not (Test-Path -LiteralPath $sajti)) { throw "Mungon $sajti dhe nuk u gjet ${vjeter}: rregulloje me dore (shih $ditarPath)" }
    # 2. dosjet e klientit kthehen (vetem ato qe jane ende te sajti i ri)
    $kthyer = 0
    $lev = @($j.levizjet)
    for ($i = $lev.Count - 1; $i -ge 0; $i--) {
        $nga = "$($lev[$i].nga)"; $ne = "$($lev[$i].ne)"
        if ((Test-Path -LiteralPath $ne) -and -not (Test-Path -LiteralPath $nga)) {
            try { Move-Item -LiteralPath $ne -Destination $nga; $kthyer++ } catch { Write-Log "  KUJDES: nuk u kthye ${ne} -> ${nga}: $($_.Exception.Message)" }
        }
    }
    Write-Log "  $kthyer dosje/skedare te klientit u kthyen"
    # 3. databazat, nese upgrade-i kishte nisur
    if ($nr -ge [array]::IndexOf($fazat, 'db')) {
        foreach ($x in @($j.dbs)) {
            $d = @{ emri = "$($x.emri)"; db = "$($x.db)"; cs = (Unprotect-Tekst "$($x.cs)"); backup = $null }
            try {
                $d.backup = Find-BackupINderrimit $d ([datetime]$j.koha)
                if (-not $d.backup) { Write-Log "  $($d.emri): pa backup te ketij nderrimi, databaza nuk ishte prekur"; continue }
                Write-Log "  Rikthim i databazes $($d.emri) nga $($d.backup)"
                Restore-Databaza $d
                Write-Log '    u rikthye'
            } catch {
                $m2 = "Databaza $($d.emri) NUK u rikthye pas nderprerjes$(if ($d.backup) { " nga $($d.backup)" }): $($_.Exception.Message)"
                Write-Log "  $m2"; Write-Event $m2 2002
            }
        }
    }
    # 4. sajti i vjeter ndizet
    Remove-Item -LiteralPath (Join-Path $sajti 'app_offline.htm') -Force -ErrorAction SilentlyContinue
    Remove-TempAspNet
    Start-Pool
    $g2 = Test-Sajti
    if ($faza -eq 'kontroll' -and $j.versioni -and "$($j.lloji)" -ne 'rikthim') { Add-Refuzuar "$($j.versioni)" 'sajti i ri nuk hapet (kontrolli pas nderprerjes)' }
    $vTani = "$((Get-Instaluar $sajti).versioni)"
    $msg = "Perditesimi $($j.ngaVersioni) -> $($j.versioni) u nderpre (faza '$faza'); sajti u kthye ne $vTani$(if ($g2) { ", POR nuk hapet: $g2" })"
    Write-Log "  $msg"
    Write-Event $msg $(if ($g2) { 2002 } else { 2001 })
    Save-Gjendja @{ ok = $false; veprimi = 'rikthim pas nderprerjes'; versioni = $vTani; gabimi = $msg }
    Send-Raport $false 'perditesim' "$($j.versioni)" $vTani $msg
    Remove-Ditar
}

$offlineHtml = '<!DOCTYPE html><html><head><meta charset="utf-8"><meta http-equiv="refresh" content="30"><title>AVEC Accounting</title></head><body style="font-family:Segoe UI,Arial;text-align:center;padding-top:15%"><h2>AVEC Accounting po perditesohet</h2><p>Faqja rihapet vete pas pak minutash.</p></body></html>'

# Nderron sajtin aktual me $iRi (dosje prane tij). Kthen '' kur sajti i ri hapet; ndryshe kthen sajtin e vjeter dhe kthen gabimin.
# $PasNdalimit: thirret me sajtin jashte pune (pool i ndalur), para nderrimit (upgrade-i i databazes); nese hedh gabim,
# sajti i vjeter rindizet. $NeRikthim: thirret ne cdo rikthim pas $PasNdalimit, para se te ndizet sajti i vjeter.
function Switch-Sajti([string]$iRi, [string]$vjeterEmri, [scriptblock]$PasNdalimit = $null, [scriptblock]$NeRikthim = $null) {
    $vjeter = Join-Path $prindi $vjeterEmri
    $levizjet = New-Object System.Collections.ArrayList
    $hapi = 'app_offline'
    try {
        Save-Ditar 'ndalim'
        Set-Content -LiteralPath (Join-Path $sajti 'app_offline.htm') -Value $offlineHtml -Encoding UTF8
        $hapi = 'ndalimi i app pool'; Stop-Pool
        if ($PasNdalimit) { $hapi = 'upgrade-i i databazes'; Save-Ditar 'db'; & $PasNdalimit }
        $hapi = 'levizja e dosjeve te klientit'; Save-Ditar 'levizje'
        foreach ($d in $dosjet) { Move-Bashko (Join-Path $sajti $d) (Join-Path $iRi $d) $levizjet }
        Write-Log "  $($levizjet.Count) dosje/skedare te klientit u levizen"
        $hapi = 'riemerimi i sajtit te vjeter'; Save-Ditar 'riemerim'; Rename-Me-Riprovim $sajti $vjeter
        $hapi = 'riemerimi i sajtit te ri'
        try { Rename-Me-Riprovim $iRi $sajti } catch { Rename-Me-Riprovim $vjeter $sajti; throw }
    } catch {
        $err = "$hapi`: $($_.Exception.Message)"
        Write-Log "  DESHTOI para nderrimit ($err); sajti mbetet si ishte"
        Undo-Levizjet $levizjet
        if ($NeRikthim) { & $NeRikthim }
        Remove-Item -LiteralPath (Join-Path $sajti 'app_offline.htm') -Force -ErrorAction SilentlyContinue
        Start-Pool
        Remove-Ditar
        return $err
    }
    Save-Ditar 'kontroll'
    Remove-TempAspNet
    Start-Pool
    Write-Log "  Sajti u nderrua; kontrolli i $urlTest ..."
    $gabimi = Test-Sajti
    if (-not $gabimi) {
        # dosja e vjeter mbetet gati per -Rikthe: pa app_offline.htm (perndryshe IIS jep 503)
        Remove-Item -LiteralPath (Join-Path $vjeter 'app_offline.htm') -Force -ErrorAction SilentlyContinue
        Remove-Ditar
        return ''
    }

    Write-Log "  Sajti i ri NUK hapet ($gabimi): rikthim ne versionin e vjeter"
    Save-Ditar 'rikthim'
    try {
        Stop-Pool
        Rename-Me-Riprovim $sajti $iRi
        Rename-Me-Riprovim $vjeter $sajti
        Undo-Levizjet $levizjet
        if ($NeRikthim) { & $NeRikthim }
        Remove-Item -LiteralPath (Join-Path $sajti 'app_offline.htm') -Force -ErrorAction SilentlyContinue
        Remove-TempAspNet
        Start-Pool
        $g2 = Test-Sajti
        if ($g2) { Write-Log "  KUJDES: edhe versioni i vjeter nuk hapet ($g2)" } else { Write-Log '  Versioni i vjeter u rikthye dhe hapet' }
        Remove-Ditar
    } catch {
        $msg = "Perditesimi deshtoi ($gabimi) DHE rikthimi deshtoi: $($_.Exception.Message). Shih $vjeter dhe $iRi."
        Write-Log "  $msg"
        Write-Event $msg 2002
        throw $msg
    }
    return "sajti i ri nuk hapet: $gabimi"
}

# ---------- kryesorja ----------
$lock = Join-Path $workDir 'perditesimi.lock'
# lock-u i nje ekzekutimi qe nuk punon me (PC i fikur/rindezur, procesi i vrare) nuk e bllokon kete:
# vlen vetem nese procesi i tij eshte gjalle dhe eshte nisur para lock-ut
if (Test-Path $lock) {
    $lk = Get-Item $lock
    $pidL = 0; [void][int]::TryParse("$(Get-Content $lock -TotalCount 1)".Trim(), [ref]$pidL)
    $p = if ($pidL) { Get-Process -Id $pidL -ErrorAction SilentlyContinue } else { $null }
    if ($p -and $p.StartTime -le $lk.LastWriteTime.AddSeconds(5) -and $lk.LastWriteTime -gt (Get-Date).AddHours(-3)) { Write-Log "Nje perditesim tjeter po punon (PID $pidL, $lock); dal"; return }
    Write-Log "Lock i mbetur nga nje ekzekutim qe nuk punon me (PID $pidL, $($lk.LastWriteTime)); vazhdoj"
}
Set-Content $lock $PID

try {
    if (Test-Path $ditarPath) {
        if ($VetemKontrollo) { Write-Log "KUJDES: $ditarPath tregon nje perditesim te nderprere; rikthehet ne ekzekutimin e radhes (jo me -VetemKontrollo)" }
        else { Restore-Nderprerje }
    }
    $inst = Get-Instaluar $sajti
    $vInst = if ($inst) { "$($inst.versioni)" } else { '' }

    if ($Rikthe) {
        $old = Get-ChildItem -LiteralPath $prindi -Directory -Filter "$emri-old-*" | Sort-Object LastWriteTime -Descending | Select-Object -First 1
        if (-not $old) { throw "Nuk ka dosje $emri-old-* ne $prindi" }
        $vOld = Get-Instaluar $old.FullName
        # versionet e instaluara para ketij rregullimi e mbanin app_offline.htm ne dosjen -old-
        Remove-Item -LiteralPath (Join-Path $old.FullName 'app_offline.htm') -Force -ErrorAction SilentlyContinue
        Write-Log "RIKTHIM: $vInst -> $(if ($vOld) { $vOld.versioni } else { '(pa version)' }) nga $($old.FullName)"
        $vjEmri = "$emri-rikthyer-$($vInst -replace '[^\w\.-]', '_')-$(Get-Date -Format 'yyyyMMdd-HHmm')"
        New-Ditar $old.FullName (Join-Path $prindi $vjEmri) $(if ($vOld) { "$($vOld.versioni)" } else { '' }) $vInst @()
        $script:ditar['lloji'] = 'rikthim'
        $err = Switch-Sajti $old.FullName $vjEmri
        if ($err) { throw "Rikthimi deshtoi: $err" }
        if ($vInst) { Add-Refuzuar $vInst 'rikthim me dore (-Rikthe)' }
        Write-Log "Rikthimi u krye. Versioni $vInst nuk do te instalohet me automatikisht."
        Write-Event "AVEC u rikthye ne versionin e meparshem; $vInst u shenua si i refuzuar." 2000
        Save-Gjendja @{ ok = $true; veprimi = 'rikthim'; versioni = $(if ($vOld) { $vOld.versioni } else { '' }) }
        Send-Raport $true 'rikthim' $(if ($vOld) { "$($vOld.versioni)" } else { '' }) $vInst ''

        return
    }

    $obj = if ($cfg.versioniFiks) { "releases/$($cfg.versioniFiks)/release.json" } else { "kanalet/$kanali.json" }
    $m = Get-GcsJson $obj
    $v = "$($m.versioni)"
    Write-Log "Instaluar: $(if ($vInst) { $vInst } else { '(pa version)' })  |  Ne dispozicion ($obj): $v  ($($m.data), commit $($m.commit))"
    if ($VetemKontrollo) { if ($m.shenime) { Write-Log "  Shenime: $($m.shenime)" }; return }

    if ($v -eq $vInst) { Write-Log 'I perditesuar, asgje per te bere'; Save-Gjendja @{ ok = $true; veprimi = 'asgje'; versioni = $v }; return }
    # "paZbritje": true (serveri i zhvillimit): nje build me i ri se kanali (p.sh. nje prove qe s'eshte ne main) nuk
    # zevendesohet me versionin me te vjeter te kanalit. Pa kete, kanali vendos (edhe per rikthim te te gjithe klienteve).
    $dtV = [regex]::Match($v, '\d{4}\.\d\d\.\d\d\.\d{4}').Value; $dtI = [regex]::Match($vInst, '\d{4}\.\d\d\.\d\d\.\d{4}').Value
    if ($cfg.paZbritje -and -not $Detyro -and $dtV -and $dtI -and [string]::CompareOrdinal($dtV, $dtI) -lt 0) {
        Write-Log "Versioni i instaluar $vInst eshte me i ri se $v dhe config ka paZbritje: nuk instalohet (perdor -Detyro)"
        Save-Gjendja @{ ok = $true; veprimi = 'asgje (paZbritje)'; versioni = $vInst }
        return
    }
    if (-not $Detyro) {
        if (@(Get-Refuzuar | Where-Object { $_.versioni -eq $v }).Count) { Write-Log "Versioni $v eshte refuzuar me pare ($refuzuarPath); nuk instalohet (perdor -Detyro)"; return }
        if ($m.automatik -eq $false -and -not [Environment]::UserInteractive) { Write-Log "Versioni $v kerkon instalim me dore (automatik=false): $($m.shenime)"; return }
    }
    if (-not (Test-Path -LiteralPath (Join-Path $sajti 'avecLicense.config'))) { throw "Mungon $sajti\avecLicense.config: sajti aktual nuk duket instalim i plote" }

    # shkarkimi dhe kontrolli
    $zip = Join-Path $shkDir (Split-Path $m.zip -Leaf)
    if (-not (Test-Path $zip) -or (Get-FileHash $zip -Algorithm SHA256).Hash -ne $m.sha256) {
        Write-Log "Shkarkim $($m.zip) ($([math]::Round($m.madhesia / 1MB)) MB)"
        Get-GcsFile $m.zip "$zip.part"
        Move-Item "$zip.part" $zip -Force
    }
    $h = (Get-FileHash $zip -Algorithm SHA256).Hash
    if ($h -ne $m.sha256 -or (Get-Item $zip).Length -ne [long]$m.madhesia) { Remove-Item $zip -Force; throw "Zip-i nuk perputhet me release.json (sha256 $h)" }

    # hapja prane sajtit (i njejti disk: riemerimet jane te menjehershme)
    $tag = $v -replace '[^\w\.-]', '_'
    $iRi = Join-Path $prindi "$emri-new-$tag"
    $ext = Join-Path $prindi ".$emri-hapje-$tag"
    foreach ($d in $iRi, $ext) { if (Test-Path -LiteralPath $d) { Remove-Item -LiteralPath $d -Recurse -Force } }
    [IO.Compression.ZipFile]::ExtractToDirectory($zip, $ext)
    $brenda = @(Get-ChildItem -LiteralPath $ext -Directory)
    if ($brenda.Count -ne 1) { throw "Zip-i duhet te kete nje dosje te vetme (Avec)" }
    Move-Item -LiteralPath $brenda[0].FullName -Destination $iRi
    Remove-Item -LiteralPath $ext -Recurse -Force
    $vRi = Get-Instaluar $iRi
    foreach ($f in 'Web.config', 'PrecompiledApp.config', 'bin') { if (-not (Test-Path -LiteralPath (Join-Path $iRi $f))) { throw "Paketa s'ka $f" } }
    if (-not $vRi -or "$($vRi.versioni)" -ne $v) { throw "bin\avec-release.json i paketes nuk eshte $v" }
    foreach ($k in $konfigs) {
        $s = Join-Path $sajti $k
        if (Test-Path -LiteralPath $s) { Copy-Item -LiteralPath $s -Destination (Join-Path $iRi $k) -Force }
    }
    # lidhjet me databazat vijne vetem nga Firebase: connectionStrings.config i vjeter nuk kopjohet ne sajtin e ri
    # kur Web.config i paketes nuk e lexon me
    $csRi = Join-Path $iRi 'connectionStrings.config'
    if ((Test-Path -LiteralPath $csRi) -and -not (Select-String -LiteralPath (Join-Path $iRi 'Web.config') -SimpleMatch 'configSource="connectionStrings.config"' -Quiet)) {
        Remove-Item -LiteralPath $csRi -Force
        Write-Log '  connectionStrings.config nuk kopjohet (lidhjet vijne nga Firebase)'
    }
    # databazat: lista merret para se sajti te dale jashte pune (pa serverin e licencave nuk ndryshohet asgje)
    $dbSkripti = if ($dbUpgrade) { Join-Path $iRi $dbUpgrade } else { '' }
    $script:dbs = @()
    if ($dbSkripti -and (Test-Path -LiteralPath $dbSkripti)) {
        $script:dbs = @(Get-Databazat)
        Write-Log "  Upgrade i databazave: $(if ($dbs.Count) { ($dbs | ForEach-Object { $_.emri }) -join ', ' } else { '(asnje lidhje nga serveri i licencave)' })"
    } elseif ($dbUpgrade) { Write-Log "  Paketa s'ka ${dbUpgrade}: databazat nuk preken" }
    $upgradeDb = { foreach ($d in $script:dbs) { Invoke-DbUpgrade $dbSkripti $d } }
    $riktheDb = {
        foreach ($d in $script:dbs) {
            if (-not $d.backup) { continue }
            Write-Log "  Rikthim i databazes $($d.emri) nga $($d.backup)"
            try { Restore-Databaza $d; Write-Log '    u rikthye' }
            catch {
                $m2 = "Databaza $($d.emri) NUK u rikthye nga $($d.backup): $($_.Exception.Message). Sajti i vjeter po punon me databazen e perditesuar."
                Write-Log "  $m2"; Write-Event $m2 2002
            }
        }
    }
    Write-Log "Paketa $v gati ne $iRi; nderrimi i sajtit"

    $vjEmri = "$emri-old-$(if ($vInst) { $vInst -replace '[^\w\.-]', '_' } else { 'pa-version' })-$(Get-Date -Format 'yyyyMMdd-HHmm')"
    New-Ditar $iRi (Join-Path $prindi $vjEmri) $v $vInst $script:dbs
    $err = Switch-Sajti $iRi $vjEmri $upgradeDb $riktheDb
    if ($err) {
        if ($err -like 'sajti i ri nuk hapet*' -or $err -like 'upgrade-i i databazes*') { Add-Refuzuar $v $err }
        $msg = "Perditesimi ne $v deshtoi, sajti mbeti/u kthye ne $vInst. $err"
        Write-Log $msg; Write-Event $msg 2001
        Save-Gjendja @{ ok = $false; veprimi = 'perditesim'; versioni = $vInst; gabimi = $err; tentuar = $v }
        Send-Raport $false 'perditesim' $v $vInst $err
        exit 1
    }

    # pastrimi: mban $mbaj dosjet e vjetra me te reja; paketa e shkarkuar fshihet
    Get-ChildItem -LiteralPath $prindi -Directory | Where-Object { $_.Name -like "$emri-old-*" -or $_.Name -like "$emri-rikthyer-*" -or $_.Name -like "$emri-new-*" } |
        Sort-Object LastWriteTime -Descending | Select-Object -Skip $mbaj |
        ForEach-Object { Write-Log "  fshihet $($_.FullName)"; Remove-Item -LiteralPath $_.FullName -Recurse -Force -ErrorAction SilentlyContinue }
    Get-ChildItem $shkDir -File | Where-Object { $_.FullName -ne $zip } | Remove-Item -Force -ErrorAction SilentlyContinue
    Remove-Item $zip -Force -ErrorAction SilentlyContinue

    $msg = "AVEC Accounting u perditesua: $vInst -> $v"
    Write-Log $msg; Write-Event $msg 2000
    Save-Gjendja @{ ok = $true; veprimi = 'perditesim'; versioni = $v; ngaVersioni = $vInst }
    Send-Raport $true 'perditesim' $v $vInst ''

} catch {
    $msg = "Perditesimi deshtoi: $($_.Exception.Message)"
    Write-Log $msg; Write-Event $msg 2001
    Save-Gjendja @{ ok = $false; gabimi = $_.Exception.Message }
    if (-not $VetemKontrollo) { Send-Raport $false 'perditesim' "$v" "$vInst" $_.Exception.Message }
    exit 1
} finally {
    Remove-Item $lock -Force -ErrorAction SilentlyContinue
}
