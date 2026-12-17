<#
  Perditesuesi automatik i AVEC Accounting ne serverin e klientit.

  Cdo nate (Task Scheduler 'AVEC Perditesimi', si SYSTEM) ose me dore:
    1. lexon gs://<bucket>/kanalet/<kanali>.json (ose releases/<versioniFiks>/release.json)
    2. krahason me versionin e instaluar (<sajti>\bin\avec-release.json); nese eshte i njejte, del
    3. shkarkon zip-in ne <workDir>\shkarkime, kontrollon madhesine dhe SHA256
    4. e hap ne <prind>\<sajti>-new-<versioni> dhe kontrollon qe eshte pakete e plote e kompiluar
    5. kopjon aty konfigurimet e serverit (machineKey/avecLicense.config; Web.config mbetet ai i paketes; pa connectionStrings.config)
    6. app_offline.htm ne sajtin aktual, ndal app pool-in
    7. leviz dosjet e klientit (Arkiva, CUSTOMREPORTS, Import, log, App_Data, ...) ne sajtin e ri: skedaret qe i ka
       paketa mbeten te paketes, cdo gje tjeter e klientit kalon (levizje, jo kopje: e menjehershme)
    8. <sajti> -> <sajti>-old-<versioni i vjeter>-<ore>, <sajti>-new-<v> -> <sajti>   (IIS s'ka nevoje per ndryshim)
    9. fshin Temporary ASP.NET Files\root, ndez app pool-in, hap urlKontrolli (pret deri 3 min)
   10. nese faqja nuk hapet: rikthim automatik ne versionin e vjeter dhe versioni shenohet si i refuzuar
       (nuk provohet me cdo nate; versioni tjeter qe publikohet instalohet normalisht)
   11. mban mbajVersioneTeVjetra dosje te vjetra (pa te dhena: ato jane levizur), fshin me te vjetrat

  Perdorimi (PowerShell si Administrator):
    .\perditeso-avec.ps1                  kontrollon dhe instalon nese ka version te ri
    .\perditeso-avec.ps1 -VetemKontrollo  vetem tregon versionin e instaluar dhe ate ne dispozicion
    .\perditeso-avec.ps1 -Detyro          instalon edhe nese versioni eshte i refuzuar ose automatik=false
                                          (kanali vendos: nese kanali jep nje version me te vjeter, instalohet ai)
    .\perditeso-avec.ps1 -Rikthe          kthehet ne versionin e meparshem (dosja me e re <sajti>-old-*) dhe
                                          shenon versionin aktual si te refuzuar

  Nuk ka nevoje per gcloud: hyrja ne GCS behet me celesin e service account-it (vetem lexim) direkt me REST.
  Baza e te dhenave nuk preket. Konfigurimi: C:\ProgramData\AvecUpdate\config.json (shih config.example.json).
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
$sajti     = (Opt 'sajti' 'C:\Sites\AlphaWeb').TrimEnd('\')
$appPool   = Opt 'appPool' 'AlphaWebPool'
$urlTest   = Opt 'urlKontrolli' 'http://localhost/Prezantohu.aspx'
$mbaj      = [int](Opt 'mbajVersioneTeVjetra' 2)
$konfigs   = @(Opt 'konfigurimet' @('machineKey.config', 'avecLicense.config'))
$dosjet    = @(Opt 'dosjetEKlientit' @('Arkiva', 'CUSTOMREPORTS', 'Import', 'log', 'App_Data', 'UploadFiles', 'AlphaWebExport'))
$pastroTmp = [bool](Opt 'pastroTempAspNet' $true)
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
$offlineHtml = '<!DOCTYPE html><html><head><meta charset="utf-8"><meta http-equiv="refresh" content="30"><title>AVEC Accounting</title></head><body style="font-family:Segoe UI,Arial;text-align:center;padding-top:15%"><h2>AVEC Accounting po perditesohet</h2><p>Faqja rihapet vete pas pak minutash.</p></body></html>'

# Nderron sajtin aktual me $iRi (dosje prane tij). Kthen '' kur sajti i ri hapet; ndryshe kthen sajtin e vjeter dhe kthen gabimin.
function Switch-Sajti([string]$iRi, [string]$vjeterEmri) {
    $vjeter = Join-Path $prindi $vjeterEmri
    $levizjet = New-Object System.Collections.ArrayList
    $hapi = 'app_offline'
    try {
        Set-Content -LiteralPath (Join-Path $sajti 'app_offline.htm') -Value $offlineHtml -Encoding UTF8
        $hapi = 'ndalimi i app pool'; Stop-Pool
        $hapi = 'levizja e dosjeve te klientit'
        foreach ($d in $dosjet) { Move-Bashko (Join-Path $sajti $d) (Join-Path $iRi $d) $levizjet }
        Write-Log "  $($levizjet.Count) dosje/skedare te klientit u levizen"
        $hapi = 'riemerimi i sajtit te vjeter'; Rename-Me-Riprovim $sajti $vjeter
        $hapi = 'riemerimi i sajtit te ri'
        try { Rename-Me-Riprovim $iRi $sajti } catch { Rename-Me-Riprovim $vjeter $sajti; throw }
    } catch {
        $err = "$hapi`: $($_.Exception.Message)"
        Write-Log "  DESHTOI para nderrimit ($err); sajti mbetet si ishte"
        Undo-Levizjet $levizjet
        Remove-Item -LiteralPath (Join-Path $sajti 'app_offline.htm') -Force -ErrorAction SilentlyContinue
        Start-Pool
        return $err
    }
    Remove-TempAspNet
    Start-Pool
    Write-Log "  Sajti u nderrua; kontrolli i $urlTest ..."
    $gabimi = Test-Sajti
    if (-not $gabimi) { return '' }

    Write-Log "  Sajti i ri NUK hapet ($gabimi): rikthim ne versionin e vjeter"
    try {
        Stop-Pool
        Rename-Me-Riprovim $sajti $iRi
        Rename-Me-Riprovim $vjeter $sajti
        Undo-Levizjet $levizjet
        Remove-Item -LiteralPath (Join-Path $sajti 'app_offline.htm') -Force -ErrorAction SilentlyContinue
        Remove-TempAspNet
        Start-Pool
        $g2 = Test-Sajti
        if ($g2) { Write-Log "  KUJDES: edhe versioni i vjeter nuk hapet ($g2)" } else { Write-Log '  Versioni i vjeter u rikthye dhe hapet' }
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
if ((Test-Path $lock) -and ((Get-Item $lock).LastWriteTime -gt (Get-Date).AddHours(-2))) { Write-Log "Nje perditesim tjeter po punon ($lock); dal"; return }
Set-Content $lock $PID

try {
    $inst = Get-Instaluar $sajti
    $vInst = if ($inst) { "$($inst.versioni)" } else { '' }

    if ($Rikthe) {
        $old = Get-ChildItem -LiteralPath $prindi -Directory -Filter "$emri-old-*" | Sort-Object LastWriteTime -Descending | Select-Object -First 1
        if (-not $old) { throw "Nuk ka dosje $emri-old-* ne $prindi" }
        $vOld = Get-Instaluar $old.FullName
        Write-Log "RIKTHIM: $vInst -> $(if ($vOld) { $vOld.versioni } else { '(pa version)' }) nga $($old.FullName)"
        $err = Switch-Sajti $old.FullName "$emri-rikthyer-$($vInst -replace '[^\w\.-]', '_')-$(Get-Date -Format 'yyyyMMdd-HHmm')"
        if ($err) { throw "Rikthimi deshtoi: $err" }
        if ($vInst) { Add-Refuzuar $vInst 'rikthim me dore (-Rikthe)' }
        Write-Log "Rikthimi u krye. Versioni $vInst nuk do te instalohet me automatikisht."
        Write-Event "AVEC u rikthye ne versionin e meparshem; $vInst u shenua si i refuzuar." 2000
        Save-Gjendja @{ ok = $true; veprimi = 'rikthim'; versioni = $(if ($vOld) { $vOld.versioni } else { '' }) }
        return
    }

    $obj = if ($cfg.versioniFiks) { "releases/$($cfg.versioniFiks)/release.json" } else { "kanalet/$kanali.json" }
    $m = Get-GcsJson $obj
    $v = "$($m.versioni)"
    Write-Log "Instaluar: $(if ($vInst) { $vInst } else { '(pa version)' })  |  Ne dispozicion ($obj): $v  ($($m.data), commit $($m.commit))"
    if ($VetemKontrollo) { if ($m.shenime) { Write-Log "  Shenime: $($m.shenime)" }; return }

    if ($v -eq $vInst) { Write-Log 'I perditesuar, asgje per te bere'; Save-Gjendja @{ ok = $true; veprimi = 'asgje'; versioni = $v }; return }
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
    if ($brenda.Count -ne 1) { throw "Zip-i duhet te kete nje dosje te vetme (AlphaWeb)" }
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
    Write-Log "Paketa $v gati ne $iRi; nderrimi i sajtit"

    $err = Switch-Sajti $iRi "$emri-old-$(if ($vInst) { $vInst -replace '[^\w\.-]', '_' } else { 'pa-version' })-$(Get-Date -Format 'yyyyMMdd-HHmm')"
    if ($err) {
        if ($err -like 'sajti i ri nuk hapet*') { Add-Refuzuar $v $err }
        $msg = "Perditesimi ne $v deshtoi, sajti mbeti/u kthye ne $vInst. $err"
        Write-Log $msg; Write-Event $msg 2001
        Save-Gjendja @{ ok = $false; veprimi = 'perditesim'; versioni = $vInst; gabimi = $err; tentuar = $v }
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
} catch {
    $msg = "Perditesimi deshtoi: $($_.Exception.Message)"
    Write-Log $msg; Write-Event $msg 2001
    Save-Gjendja @{ ok = $false; gabimi = $_.Exception.Message }
    exit 1
} finally {
    Remove-Item $lock -Force -ErrorAction SilentlyContinue
}
