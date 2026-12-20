# Upgrade i sajtit AVEC ne nje server klienti te instaluar me pare (edhe me emrat e vjeter AlphaWeb / AlphaWebPool)
# me nje pakete te kompiluar paraprakisht (tools\release-paketa.ps1). Ekzekutohet si administrator ne serverin e klientit:
#
#   powershell -ExecutionPolicy Bypass -File upgrade-sajti.ps1 [-SajtiIIS <emri ne IIS>] [-PaRiemertim]
#
# Pakete = dosja ku ndodhet ky skript, me Avec\ (sajti) dhe opsionalisht konfigurimi\ (avecLicense.config,
# machineKey.config qe perdoren vetem kur sajti i vjeter nuk i ka).
# Hapat (docs/go-live.md seksioni 5):
#   1. gjen sajtin IIS (ai qe ka dosje AlphaWeb* ose Avec*), ndalon sajtin dhe app pool-in
#   2. dosja e vjeter riemertohet <dosja>-old-<data> (= backup-i dhe rruga e kthimit); Avec\ i paketes kopjohet ne C:\Sites\Avec
#   3. avecLicense.config + machineKey.config merren nga sajti i vjeter; adresat/kodet e fiskalizimit qe sajti i vjeter
#      kishte ne Web.config (prodhim) kalojne ne avecLicense.config; connectionStrings.config NUK kopjohet (lidhja vjen nga licenca)
#   4. dosjet e klientit (Arkiva, CUSTOMREPORTS, Import, log, App_Data, UploadFiles, eksportet) kopjohen ne sajtin e ri
#   5. IIS: sajti/pool-i riemertohen Avec / AvecPool (pervec -PaRiemertim), rruga e re, 64-bit, .NET 4, te drejtat e dosjes,
#      keep-warm (idle 0, AlwaysRunning, recycle 03:00); fshihen kopjet e kompiluara te vjetra (Temporary ASP.NET Files)
#   6. sekretet e avecLicense.config enkriptohen me DPAPI te ketij serveri; nisja dhe kontrolli i faqes se hyrjes
# Kthimi: .\upgrade-sajti.ps1 nuk fshin asgje. Ndalo pool-in, fshi/riemerto C:\Sites\Avec, riemerto <dosja>-old-<data>
# ne emrin e vjeter dhe vendose si rruge te sajtit ne IIS (ose rikthe emrat me tools\iis-riemerto-sajtin.ps1).
param(
    [string] $SajtiIIS = '',
    [switch] $PaRiemertim,
    [string] $DosjaRe = 'C:\Sites\Avec',
    [string] $SajtiRi = 'Avec',
    [string] $PoolRi = 'AvecPool'
)
$ErrorActionPreference = 'Stop'
$paketa = $PSScriptRoot
$log = Join-Path $paketa ("upgrade-sajti-{0:yyyyMMdd-HHmmss}.log" -f (Get-Date))
function Hap([string] $t) { $m = "{0:HH:mm:ss}  {1}" -f (Get-Date), $t; Write-Host $m -ForegroundColor Cyan; Add-Content $log $m }
function Info([string] $t) { Write-Host "          $t"; Add-Content $log "          $t" }

$admin = ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)
if (-not $admin) { throw 'Hape PowerShell-in si administrator (Run as administrator).' }
$sajtiPaketes = Join-Path $paketa 'Avec'
if (-not (Test-Path (Join-Path $sajtiPaketes 'bin\AvecCommon.dll'))) { throw "Mungon $sajtiPaketes\bin\AvecCommon.dll: skripti duhet te jete ne dosjen e paketes, prane Avec\" }
Import-Module WebAdministration

# 1. sajti ekzistues
if (-not $SajtiIIS) {
    $kandidate = @(Get-Website | Where-Object { (Split-Path ([Environment]::ExpandEnvironmentVariables($_.physicalPath)).TrimEnd('\') -Leaf) -match '^(AlphaWeb|Avec)' })
    if ($kandidate.Count -ne 1) { throw "Gjeta $($kandidate.Count) sajte AVEC ne IIS ($($kandidate.Name -join ', ')): jepe me -SajtiIIS <emri>" }
    $SajtiIIS = $kandidate[0].Name
}
$sajti = Get-Website -Name $SajtiIIS
if (-not $sajti) { throw "Sajti '$SajtiIIS' nuk ekziston ne IIS" }
$vjeter = ([Environment]::ExpandEnvironmentVariables($sajti.physicalPath)).TrimEnd('\')
$poolVjeter = $sajti.applicationPool
if ($PaRiemertim) { $DosjaRe = $vjeter; $SajtiRi = $SajtiIIS; $PoolRi = $poolVjeter }
$backup = "$vjeter-old-" + (Get-Date -Format 'yyyyMMdd-HHmm')
Hap "Sajti '$SajtiIIS' ($vjeter, pool $poolVjeter) -> '$SajtiRi' ($DosjaRe, pool $PoolRi)"
if ($DosjaRe -ne $vjeter -and (Test-Path $DosjaRe)) { throw "$DosjaRe ekziston tashme: riemertoje ose jep -DosjaRe" }
if ($SajtiRi -ne $SajtiIIS -and (Get-Website -Name $SajtiRi)) { throw "Ne IIS ka tashme nje sajt '$SajtiRi'" }
if ($PoolRi -ne $poolVjeter -and (Test-Path "IIS:\AppPools\$PoolRi")) { throw "Ne IIS ka tashme nje app pool '$PoolRi'" }
$porta = (Get-WebBinding -Name $SajtiIIS -Protocol http | Select-Object -First 1).bindingInformation.Split(':')[1]

# 2. ndalimi dhe dosjet
Hap 'Ndalimi i sajtit dhe i app pool-it'
Stop-Website -Name $SajtiIIS -ErrorAction SilentlyContinue
if ((Get-WebAppPoolState -Name $poolVjeter).Value -ne 'Stopped') { Stop-WebAppPool -Name $poolVjeter }
for ($i = 0; $i -lt 30 -and (Get-WebAppPoolState -Name $poolVjeter).Value -ne 'Stopped'; $i++) { Start-Sleep 1 }
Start-Sleep 3
Rename-Item $vjeter (Split-Path $backup -Leaf)
Info "dosja e vjeter -> $backup"
Hap "Kopjimi i sajtit te ri ne $DosjaRe"
New-Item -ItemType Directory -Force (Split-Path $DosjaRe -Parent) | Out-Null
Copy-Item $sajtiPaketes $DosjaRe -Recurse

# 3. konfigurimet
Hap 'Konfigurimet'
foreach ($k in 'avecLicense.config', 'machineKey.config') {
    $burim = Join-Path $backup $k
    if (-not (Test-Path $burim)) { $burim = Join-Path $paketa "konfigurimi\$k" }
    if (-not (Test-Path $burim)) { throw "Mungon $k (as ne sajtin e vjeter, as ne konfigurimi\ te paketes)" }
    Copy-Item $burim (Join-Path $DosjaRe $k) -Force
    Info "$k <- $burim"
}
$licPath = Join-Path $DosjaRe 'avecLicense.config'
[xml] $lic = Get-Content $licPath -Raw
$celesatLic = @($lic.appSettings.add | ForEach-Object { $_.key })
$webVjeter = Join-Path $backup 'Web.config'
if (Test-Path $webVjeter) {
    [xml] $wv = Get-Content $webVjeter -Raw
    [xml] $wr = Get-Content (Join-Path $DosjaRe 'Web.config') -Raw
    $vVjeter = @{}; $wv.configuration.appSettings.add | Where-Object { $_.key } | ForEach-Object { $vVjeter[$_.key] = $_.value }
    $vRi = @{}; $wr.configuration.appSettings.add | Where-Object { $_.key } | ForEach-Object { $vRi[$_.key] = $_.value }
    $fiskal = 'urlEinvoice', 'urlFiskalizimi', 'urlFiskalizimiApp', 'kodSoftueri', 'kodMirembajtesi', 'webhookAuthToken'
    $shtuar = 0
    foreach ($k in $fiskal) {
        if ($celesatLic -contains $k -or -not $vVjeter.ContainsKey($k) -or [string]::IsNullOrEmpty($vVjeter[$k]) -or $vVjeter[$k] -eq $vRi[$k]) { continue }
        $e = $lic.CreateElement('add'); $e.SetAttribute('key', $k); $e.SetAttribute('value', $vVjeter[$k])
        [void] $lic.appSettings.AppendChild($e); $shtuar++
        Info "fiskalizimi: $k nga Web.config i vjeter -> avecLicense.config"
    }
    if ($shtuar) { $lic.Save($licPath) }
    foreach ($k in $vVjeter.Keys) {
        if ($fiskal -contains $k -or $celesatLic -contains $k) { continue }
        if ($vRi.ContainsKey($k) -and $vRi[$k] -ne $vVjeter[$k]) { Info "KUJDES appSettings '$k' ndryshon nga Web.config i vjeter (kontrolloje me dore)" }
    }
    $urlF = ([xml](Get-Content $licPath -Raw)).appSettings.add | Where-Object { $_.key -eq 'urlFiskalizimi' }
    if (-not $urlF -and $vRi['urlFiskalizimi'] -match 'test') { Info 'KUJDES: fiskalizimi mbetet ne mjedisin TEST (asnje adrese prodhimi ne sajtin e vjeter / avecLicense.config)' }
}
if (Test-Path (Join-Path $backup 'connectionStrings.config')) { Info 'connectionStrings.config i vjeter mbetet ne dosjen e vjeter (versioni i ri merr lidhjen nga licenca)' }

# 4. dosjet e klientit: vetem skedaret qe s'jane ne pakete (skedaret e paketes fitojne)
Hap 'Dosjet e klientit'
$dosjet = @{ 'Arkiva' = 'Arkiva'; 'CUSTOMREPORTS' = 'CUSTOMREPORTS'; 'Import' = 'Import'; 'log' = 'log'; 'App_Data' = 'App_Data';
             'UploadFiles' = 'UploadFiles'; 'AvecExport' = 'AvecExport'; 'AlphaWebExport' = 'AvecExport' }
foreach ($d in $dosjet.Keys) {
    $b = Join-Path $backup $d
    if (-not (Test-Path $b)) { continue }
    & robocopy $b (Join-Path $DosjaRe $dosjet[$d]) /E /XC /XN /XO /R:1 /W:1 /NFL /NDL /NJH /NJS /NP | Out-Null
    if ($LASTEXITCODE -ge 8) { throw "robocopy $d deshtoi ($LASTEXITCODE)" }
    Info "$d -> $($dosjet[$d])"
}

# 5. IIS
Hap 'IIS'
if ($PoolRi -ne $poolVjeter) { Rename-Item "IIS:\AppPools\$poolVjeter" $PoolRi; Info "app pool $poolVjeter -> $PoolRi" }
if ($SajtiRi -ne $SajtiIIS) { Rename-Item "IIS:\Sites\$SajtiIIS" $SajtiRi; Info "sajti $SajtiIIS -> $SajtiRi" }
Set-ItemProperty "IIS:\Sites\$SajtiRi" -Name physicalPath -Value $DosjaRe
Set-ItemProperty "IIS:\Sites\$SajtiRi" -Name applicationPool -Value $PoolRi
Set-ItemProperty "IIS:\Sites\$SajtiRi" -Name applicationDefaults.preloadEnabled -Value $true
Set-ItemProperty "IIS:\AppPools\$PoolRi" -Name enable32BitAppOnWin64 -Value $false
Set-ItemProperty "IIS:\AppPools\$PoolRi" -Name managedRuntimeVersion -Value 'v4.0'
Set-ItemProperty "IIS:\AppPools\$PoolRi" -Name processModel.idleTimeout -Value ([TimeSpan]::Zero)
Set-ItemProperty "IIS:\AppPools\$PoolRi" -Name startMode -Value 'AlwaysRunning'
Set-ItemProperty "IIS:\AppPools\$PoolRi" -Name recycling.periodicRestart.time -Value ([TimeSpan]::Zero)
Clear-ItemProperty "IIS:\AppPools\$PoolRi" -Name recycling.periodicRestart.schedule
New-ItemProperty "IIS:\AppPools\$PoolRi" -Name recycling.periodicRestart.schedule -Value @{ value = '03:00:00' } | Out-Null
icacls $DosjaRe /grant "IIS AppPool\${PoolRi}:(OI)(CI)M" /T /Q | Out-Null
# pa Application Initialization, AlwaysRunning/preload nuk e nisin aplikacionin para kerkeses se pare
try {
    if ((Get-WindowsOptionalFeature -Online -FeatureName IIS-ApplicationInit).State -ne 'Enabled') {
        Enable-WindowsOptionalFeature -Online -FeatureName IIS-ApplicationInit -All -NoRestart | Out-Null
        Info 'IIS Application Initialization u aktivizua'
    }
} catch { Info "KUJDES: IIS Application Initialization nuk u aktivizua ($($_.Exception.Message))" }
Info "rruga $DosjaRe, 64-bit, .NET 4, keep-warm, te drejtat per IIS AppPool\$PoolRi"
$tmp = Join-Path $env:windir 'Microsoft.NET\Framework64\v4.0.30319\Temporary ASP.NET Files\root'
if (Test-Path $tmp) {
    foreach ($d in @(Get-ChildItem $tmp -Directory -Force -ErrorAction SilentlyContinue | ForEach-Object { Get-ChildItem $_.FullName -Directory -Force -ErrorAction SilentlyContinue })) {
        $fshi = "$($d.FullName).fshi-" + (Get-Date -Format 'HHmmss')
        try { Rename-Item $d.FullName $fshi -ErrorAction Stop } catch { continue }   # ne perdorim nga nje sajt tjeter: mbetet
        Remove-Item $fshi -Recurse -Force -ErrorAction SilentlyContinue
    }
    Info 'Temporary ASP.NET Files: kopjet e vjetra u fshine'
}

# 6. sekretet, nisja, kontrolli
Hap 'Sekretet (DPAPI) dhe nisja'
& (Join-Path $paketa 'tools\enkripto-sekretet.ps1') -Rruga $licPath
Start-WebAppPool -Name $PoolRi
Start-Website -Name $SajtiRi
$url = "http://localhost:$porta/"
$t = Get-Date
$ok = $false
for ($i = 0; $i -lt 3 -and -not $ok; $i++) {
    try {
        $r = Invoke-WebRequest $url -UseBasicParsing -TimeoutSec 180 -MaximumRedirection 5
        $ok = $r.StatusCode -eq 200
        Info ("{0} -> {1} ({2:N0} s)" -f $url, $r.StatusCode, ((Get-Date) - $t).TotalSeconds)
    } catch { Info "$url -> $($_.Exception.Message)"; Start-Sleep 5 }
}
if (-not $ok) { Write-Warning "Faqja e hyrjes nuk u hap: shiko $DosjaRe\log\ dhe Event Viewer. Kthimi: shih koken e ketij skripti." }

# 7. perditesimi automatik i nates (nese paketa ka perditesimi\ + celesin: tools\klient-paketa.ps1 -ReleaseKey ose me dore)
$pdDir = Join-Path $paketa 'perditesimi'
$pdKey = Join-Path $pdDir 'release-reader-key.json'
if ((Test-Path (Join-Path $pdDir 'install-perditesimi.ps1')) -and (Test-Path $pdKey)) {
    Hap 'Perditesimi automatik i nates'
    try {
        & (Join-Path $pdDir 'install-perditesimi.ps1') -KeyFile $pdKey -Sajti $DosjaRe -AppPool $PoolRi -UrlKontrolli "http://localhost:$porta/Prezantohu.aspx"
        Info 'detyra "AVEC Perditesimi" cdo nate ne 02:30 (C:\ProgramData\AvecUpdate)'
    } catch { Info "KUJDES: perditesimi automatik nuk u instalua: $($_.Exception.Message)" }
    Remove-Item $pdKey -Force -ErrorAction SilentlyContinue
}
Hap "Perfundoi. Sajti: $url   Backup i sajtit: $backup   Log: $log"
