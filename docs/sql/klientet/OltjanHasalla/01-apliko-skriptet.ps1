# Oltjan Hasalla (2026-12-16): databaza e tij (server DESKTOP-0GD5CFC, SQL Server 2017 RTM, databaza "web") e restauruar
# si AVEC ne localhost\SQL2017 te PC-se se zhvillimit. Serveri i tij mbetet 2017, prandaj gjithcka behet ne nje instance
# 2017 dhe backup-i final restaurohet atje.
#
# Rradha (si web_vg1, me skriptet e reja):
#   0. backup COPY_ONLY para ndryshimeve
#   1. draft 01, 03-13, 15-20, 22-29, 31-35 (11 me variantin e klientit 11-objekte-te-pavlefshme-klient.sql)
#      pa: 02 (celesat e punonjesve), 14 dhe 30 (vetem ndermarrja AVEC e DRAFT), 21 (fshin te dhenat), *-pastrimi-perfundimtar
#      (24 dhe 26 vete kalojne kur databaza nuk eshte DRAFT*)
#   2. optimisation 00-48 (te gjitha, pa rollback-et; me 2026-12-16 u ekzekutuan pas 02-fshirja-e-ndermarrjeve.sql)
#   pastaj 02-fshirja-e-ndermarrjeve.sql, 03-skema-si-draft.sql (krahaso.py), 04-te-dhena-jetime.sql, 05-tabela-jashte-draft.sql; shih README.md
#
#   .\01-apliko-skriptet.ps1 [-NgaSkripti '07-heqja-crm-gis-dashboard-harta.sql'] [-PaBackup]
param(
    [string] $Server = 'localhost\SQL2017',
    [string] $Database = 'AVEC',
    [string] $NgaSkripti = '',
    [switch] $PaBackup,
    [string] $BackupDir = 'C:\Users\Public\oltjan'
)
$ErrorActionPreference = 'Stop'
$sql = Resolve-Path (Join-Path $PSScriptRoot '..\..')
$log = Join-Path $BackupDir ("apliko-{0:yyyyMMdd-HHmmss}.log" -f (Get-Date))

function Sql([string] $file) {
    $t = Get-Date
    $out = & sqlcmd -S $Server -E -C -d $Database -I -b -t 0 -f 65001 -i $file 2>&1
    Add-Content -Path $log -Value (@("===== $file  rc=$LASTEXITCODE") + $out)
    if ($LASTEXITCODE -ne 0) {
        $out | Select-Object -Last 10 | ForEach-Object { Write-Host $_ }
        throw "$(Split-Path $file -Leaf) deshtoi. Log: $log. Riniseni me -NgaSkripti '$(Split-Path $file -Leaf)'"
    }
    Write-Host ("{0:HH:mm:ss}  {1}  ok ({2:N0} s)" -f (Get-Date), (Split-Path $file -Leaf), ((Get-Date) - $t).TotalSeconds)
}

$skriptet = @()
$draft = '01', '03', '04', '05', '06', '07', '08', '09', '10', '11', '12', '13', '15', '16', '17', '18', '19', '20',
         '22', '23', '24', '25', '26', '27', '28', '29', '31', '32', '33', '34', '35'
foreach ($n in $draft) {
    $f = Get-ChildItem (Join-Path $sql 'draft') -Filter "$n-*.sql" | Where-Object { $_.Name -notmatch 'rollback|pastrimi-perfundimtar' }
    if (@($f).Count -ne 1) { throw "draft ${n}: $(@($f).Count) skedare" }
    if ($n -eq '11') { $f = Get-Item (Join-Path $PSScriptRoot '11-objekte-te-pavlefshme-klient.sql') }   # draft 11 ndalon kur procedurat e klientit ndryshojne
    $skriptet += $f.FullName
}
$skriptet += Get-ChildItem (Join-Path $sql 'optimisation') -Filter '*.sql' | Where-Object { $_.Name -match '^\d\d-' -and $_.Name -notmatch 'rollback' } | Sort-Object Name | ForEach-Object FullName

if (-not $PaBackup -and -not $NgaSkripti) {
    $b = Join-Path $BackupDir ("{0}_para_skripteve_{1:yyyy-MM-dd_HHmm}.bak" -f $Database, (Get-Date))
    & sqlcmd -S $Server -E -C -b -Q "BACKUP DATABASE [$Database] TO DISK = N'$b' WITH COPY_ONLY, INIT, CHECKSUM" | Out-Null
    if ($LASTEXITCODE -ne 0) { throw 'Backup-i deshtoi' }
    Write-Host "Backup: $b"
}

$nisur = -not $NgaSkripti
foreach ($f in $skriptet) {
    if (-not $nisur) { if ((Split-Path $f -Leaf) -eq $NgaSkripti) { $nisur = $true } else { continue } }
    Sql $f
}
if (-not $nisur) { throw "Skripti '$NgaSkripti' nuk u gjet" }
Write-Host "Perfundoi. Log: $log"

