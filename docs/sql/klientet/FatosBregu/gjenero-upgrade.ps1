# Fatos Bregu (2026-12-20): pergatit skriptet e upgrade-it te databazes FatosBregu ne versionin e fundit.
#
# Databaza e tij u be nga DRAFT i 2026-12-02 (release-2026-12-02-FatosBregu, main 325e6e14) dhe punon me ndermarrjen
# AVEC (11120) te DRAFT-it + EDMOND LUKU (11122). I mungojne vetem skriptet qe DRAFT mori pas 2026-12-02:
#   optimisation 46 (para draft 25: indeksi pa filter te T_ROLDREJTATRUPI), draft 22-37, optimisation 47, 48.
# Meqe databaza eshte kopje e DRAFT-it, pjeset "vetem per DRAFT*" te 23 (normat e TVSH-se te POS per AVEC),
# 24 (limitet e klienteve te seed-it), 25 (konfigurimi i vjeter imb.alphaweb) dhe 26 (licencat/rolet e mbetura)
# vlejne edhe per te: ketu kushti DB_NAME() LIKE 'DRAFT%' zevendesohet me 1 = 1 (dhe NOT LIKE me 1 = 0).
# Pa: 21 (fshin te dhenat e provave te DRAFT-it), *-pastrimi-perfundimtar, rollback-et.
#
#   .\gjenero-upgrade.ps1 -Dalja <dosja>\skriptet     (krijon 01-...sql deri NN-...sql, ne rradhen e ekzekutimit)
param([Parameter(Mandatory = $true)] [string] $Dalja)
$ErrorActionPreference = 'Stop'
$sql = Resolve-Path (Join-Path $PSScriptRoot '..\..')
$rradha = @('optimisation\46') + (22..37 | ForEach-Object { "draft\$_" }) + @('optimisation\47', 'optimisation\48')
$draftKopje = '23', '24', '25', '26'
New-Item -ItemType Directory -Force $Dalja | Out-Null
if (Get-ChildItem $Dalja -Filter *.sql) { throw "$Dalja ka skedare .sql: zgjidh nje dosje bosh" }
$utf8 = New-Object System.Text.UTF8Encoding($true)
$i = 0
foreach ($r in $rradha) {
    $dir, $n = $r -split '\\'
    $f = @(Get-ChildItem (Join-Path $sql $dir) -Filter "$n-*.sql" | Where-Object { $_.Name -notmatch 'rollback|pastrimi-perfundimtar' })
    if ($f.Count -ne 1) { throw "${r}: $($f.Count) skedare" }
    $tekst = [IO.File]::ReadAllText($f[0].FullName)
    if ($dir -eq 'draft' -and $draftKopje -contains $n) {
        $para = $tekst
        $tekst = $tekst -replace "DB_NAME\(\)\s+NOT\s+LIKE\s+'DRAFT%'", "1 = 0 /* FatosBregu: kopje e DRAFT */" `
                        -replace "DB_NAME\(\)\s+LIKE\s+'DRAFT%'", "1 = 1 /* FatosBregu: kopje e DRAFT */"
        if ($tekst -eq $para) { throw "${r}: kushti DRAFT nuk u gjet" }
    }
    $i++
    $emri = '{0:00}-{1}-{2}' -f $i, ($(if ($dir -eq 'draft') { 'draft' } else { 'opt' })), $f[0].Name
    [IO.File]::WriteAllText((Join-Path $Dalja $emri), $tekst, $utf8)
    $emri
}
