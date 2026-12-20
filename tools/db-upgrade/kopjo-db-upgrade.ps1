# Kopjon upgrade-in e databazes (avec-db-upgrade.ps1 + manifest + skriptet qe manifest-i liston) ne nje dosje paketash.
# E perdorin release-paketa.ps1 (-> Avec\bin\db-upgrade, udheton me cdo sajt), klient-paketa.ps1 dhe upgrade-paketa.ps1.
#   .\kopjo-db-upgrade.ps1 -Dalja <dosja>\db-upgrade
param([Parameter(Mandatory = $true)] [string] $Dalja)
$ErrorActionPreference = 'Stop'
$sql = (Resolve-Path (Join-Path $PSScriptRoot '..\..\docs\sql')).Path
$manifest = Get-Content (Join-Path $sql 'upgrade\manifest.json') -Raw -Encoding UTF8 | ConvertFrom-Json
if (Test-Path $Dalja) { throw "$Dalja ekziston" }
New-Item -ItemType Directory -Force (Join-Path $Dalja 'sql\upgrade') | Out-Null
Copy-Item (Join-Path $PSScriptRoot 'avec-db-upgrade.ps1') $Dalja
Copy-Item (Join-Path $sql 'upgrade\manifest.json'), (Join-Path $sql 'upgrade\00-tabela-avec-skema.sql') (Join-Path $Dalja 'sql\upgrade')
$n = 0
foreach ($s in $manifest.skriptet) {
    if ($s.lloji -eq 'historik') { continue }      # nuk ekzekutohen kurre nga upgrade-i
    $rel = $s.skedari -replace '/', '\'
    $src = Join-Path $sql $rel
    if (-not (Test-Path $src)) { throw "Manifest-i liston $($s.skedari), por skedari mungon" }
    $dst = Join-Path $Dalja "sql\$rel"
    New-Item -ItemType Directory -Force (Split-Path $dst -Parent) | Out-Null
    Copy-Item $src $dst
    $n++
}
$fundit = ($manifest.skriptet | Select-Object -Last 1).id
"   db-upgrade: $n skripte, versioni i skemes $fundit -> $Dalja"
