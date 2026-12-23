# Build first:  MSBuild.exe PlatinumWeb.sln -p:Configuration=Release -m
# (PC pa targeting pack 4.8: ekzekuto njehere tools\merr-referenca-net48.ps1)
# Deploys the local build to C:\Sites\Avec:
#  - DLL/PDB files in bin that differ from the live site
#  - pages and scripts (.aspx/.ascx/.master/.asmx/.ashx/.js/.css) that differ and already exist on the site
#  - machineKey.config first, then the Web.config that points to it
#  - pages removed from the project
# Restarts the app (everyone is logged out). At the end it precompiles the site (tools\precompile-sajtin.ps1,
# ~2-3 min) so the first user does not wait minutes for compilation; skip with -PaPrecompile.
param([switch] $PaPrecompile)
$repo = "C:\Users\CTS\Documents\PosiLagur\alpha\PlatinumWeb"
$site = "C:\Sites\Avec"

function Same($a, $b) { (Test-Path $b) -and ((Get-FileHash $a).Hash -eq (Get-FileHash $b).Hash) }

$n = 0
Get-ChildItem "$repo\bin" -File | Where-Object { $_.Extension -in '.dll', '.pdb' } | ForEach-Object {
    $target = Join-Path "$site\bin" $_.Name
    if ((Test-Path $target) -and -not (Same $_.FullName $target)) {
        Copy-Item $_.FullName $target -Force
        $n++
    }
}
"Copied $n files to $site\bin"

$n = 0
$ext = '.aspx', '.ascx', '.master', '.asmx', '.ashx', '.js', '.css'
Get-ChildItem $repo -Recurse -File | Where-Object {
    $_.Extension -in $ext -and $_.FullName -notmatch '\\(bin|obj)\\'
} | ForEach-Object {
    $target = $site + $_.FullName.Substring($repo.Length)
    if ((Test-Path $target) -and -not (Same $_.FullName $target)) {
        Copy-Item $_.FullName $target -Force
        "  updated " + $_.FullName.Substring($repo.Length + 1)
        $n++
    }
}
"Updated $n pages/scripts"

if (-not (Same "$repo\machineKey.config" "$site\machineKey.config")) {
    Copy-Item "$repo\machineKey.config" "$site\machineKey.config" -Force
    "Copied machineKey.config"
}
# licence settings of this server (AvecLicenseUrl/AvecInstallationId/AvecInstallationKey): never overwritten,
# only copied when the site has none yet
if (-not (Test-Path "$site\avecLicense.config") -and (Test-Path "$repo\avecLicense.config")) {
    Copy-Item "$repo\avecLicense.config" "$site\avecLicense.config"
    "Copied avecLicense.config"
}
if (-not (Test-Path "$site\avecLicense.config")) {
    Write-Warning "$site\avecLicense.config is missing: the login page will have no companies. See PlatinumWeb\avecLicense.example.config."
}

if (-not (Same "$repo\Web.config" "$site\Web.config")) {
    Copy-Item "$site\Web.config" "C:\Sites\Avec.Web.config.bak" -Force   # outside the web root
    Copy-Item "$repo\Web.config" "$site\Web.config" -Force
    "Copied Web.config (previous one saved as C:\Sites\Avec.Web.config.bak)"
}

# pages removed from the project
foreach ($f in 'WebService_mobile.asmx') {
    if (Test-Path "$site\$f") { Remove-Item "$site\$f"; "Removed $f" }
}

# versioni i sajtit te zhvillimit: bin\avec-release.json (sajti ia dergon serverit te licencave me cdo thirrje,
# kolona "Versioni" ne app-in e licencave) + raport "deploy-local" te avecInstallations/{id}.lastUpdate, qe statusi
# te tregoje gjendjen reale te ketij serveri (jo nje raport te vjeter te perditesuesit te nates).
try {
    $commit = (git -C $repo rev-parse --short=8 HEAD).Trim()
    $ndryshime = @(git -C $repo status --porcelain --untracked-files=no -- . ..\DbCore ..\AvecCommon ..\Web.Framework).Count -gt 0
    $relFile = "$site\bin\avec-release.json"
    $vjeter = if (Test-Path $relFile) { "$((Get-Content $relFile -Raw | ConvertFrom-Json).versioni)" } else { '' }
    $versioni = "dev-$((Get-Date).ToString('yyyy.MM.dd.HHmm'))-$commit$(if ($ndryshime) { '+' })"
    [ordered]@{ versioni = $versioni; commit = $commit; data = (Get-Date).ToString('s'); kompilimi = 'deploy-local'; ndryshimePaCommit = $ndryshime } |
        ConvertTo-Json | Set-Content $relFile -Encoding UTF8
    "Versioni i sajtit: $versioni"

    [xml]$lx = Get-Content -LiteralPath "$site\avecLicense.config" -Raw
    $lv = @{}; foreach ($a in @($lx.SelectNodes('//appSettings/add'))) { $lv[$a.key] = $a.value }
    $celesi = "$($lv['AvecInstallationKey'])"
    if ($celesi.StartsWith('dpapi:')) {
        Add-Type -AssemblyName System.Security
        $celesi = [Text.Encoding]::UTF8.GetString([Security.Cryptography.ProtectedData]::Unprotect(
            [Convert]::FromBase64String($celesi.Substring(6)), [Text.Encoding]::UTF8.GetBytes('AVEC.Sekretet.v1'), 'LocalMachine'))
    }
    if ($lv['AvecLicenseUrl'] -and $lv['AvecInstallationId'] -and $celesi) {
        $trupi = @{ installationId = $lv['AvecInstallationId']; appVersion = $versioni
                    update = @{ ok = $true; action = 'deploy-local'; version = $versioni; fromVersion = $vjeter; error = '' } } | ConvertTo-Json -Depth 4 -Compress
        [void](Invoke-RestMethod -Method Post -Uri $lv['AvecLicenseUrl'] -Headers @{ 'X-Avec-Key' = $celesi } -ContentType 'application/json; charset=utf-8' `
            -Body ([Text.Encoding]::UTF8.GetBytes($trupi)) -TimeoutSec 30)
        "Raportuar te serveri i licencave ($($lv['AvecInstallationId']))"
    }
} catch { Write-Warning "Versioni/raporti per serverin e licencave: $($_.Exception.Message)" }

# kompilimi i faqeve menjehere, qe perdoruesi i pare te mos prese minuta
if (-not $PaPrecompile) {
    & (Join-Path $PSScriptRoot 'precompile-sajtin.ps1') -Rruga $site
}
