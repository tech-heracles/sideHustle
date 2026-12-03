<#
  Publikon nje release te AVEC Accounting ne bucket-in e release-ve (ekzekutohet ne PC-ne e zhvillimit, me gcloud te
  loguar si pronar i projektit). Zakonisht e therret vete release-paketa.ps1 -Publiko.

    gs://<bucket>/releases/<versioni>/AlphaWeb-<versioni>.zip   paketa (nuk mbishkruhet kurre)
    gs://<bucket>/releases/<versioni>/release.json              versioni, commit, sha256, madhesia, shenime
    gs://<bucket>/kanalet/<kanali>.json                         kopje e release.json: kete lexojne serverat e klienteve

  Perdorimi:
    .\publiko-release.ps1 -Zip <...\AlphaWeb-<v>.zip>              publikon dhe e ben versionin aktual te kanalit 'stable'
    .\publiko-release.ps1 -Zip <...> -Kanali test                   vetem serverat me "kanali": "test" e marrin
    .\publiko-release.ps1 -Promovo 2026.12.03.1200-92418df          e ben nje version te publikuar aktual ne 'stable'
                                                                    (edhe per t'u kthyer mbrapsht te gjithe klientet)
  Versioni dhe commit-i lexohen nga AlphaWeb\bin\avec-release.json brenda zip-it.
#>
param(
    [string]$Zip,
    [string]$Promovo,
    [string]$Kanali = 'stable',
    [string]$Bucket = 'avec-release-poss-66570',
    [string]$Shenime = '',
    [switch]$Manual,      # automatik=false: serverat nuk e instalojne naten, vetem kur ekzekutohet perditeso-avec.ps1 me dore
    [switch]$PaKanal      # vetem e ngarkon, nuk e ben aktual ne asnje kanal
)
$ErrorActionPreference = 'Stop'
$gcloud = (Get-Command gcloud -ErrorAction SilentlyContinue).Source
if (-not $gcloud) { $gcloud = 'C:\Program Files (x86)\Google\Cloud SDK\google-cloud-sdk\bin\gcloud.cmd' }

function Invoke-Gcloud([string[]]$a) {
    $eap = $ErrorActionPreference; $ErrorActionPreference = 'Continue'
    try { $o = @(& $gcloud @a 2>&1 | ForEach-Object { "$_" }) } finally { $ErrorActionPreference = $eap }
    if ($LASTEXITCODE -ne 0) { throw "gcloud $($a -join ' ') deshtoi: $($o -join ' ')" }
    return ,$o
}
$tmp = Join-Path $env:TEMP "avec-release-$PID.json"

if ($Promovo) {
    Invoke-Gcloud @('storage', 'cp', "gs://$Bucket/releases/$Promovo/release.json", $tmp) | Out-Null
    Invoke-Gcloud @('storage', 'cp', $tmp, "gs://$Bucket/kanalet/$Kanali.json") | Out-Null
    Remove-Item $tmp
    "Kanali '$Kanali' tani jep $Promovo"
    return
}
if (-not $Zip) { throw 'Jep -Zip ose -Promovo' }

Add-Type -AssemblyName System.IO.Compression.FileSystem
$z = [IO.Compression.ZipFile]::OpenRead($Zip)
try {
    $e = $z.Entries | Where-Object { $_.FullName -match '^[^/\\]+[/\\]bin[/\\]avec-release\.json$' } | Select-Object -First 1
    if (-not $e) { throw 'Zip-i nuk ka <dosja>/bin/avec-release.json: nderto paketen me tools\release-paketa.ps1' }
    $r = New-Object IO.StreamReader($e.Open())
    try { $info = $r.ReadToEnd() | ConvertFrom-Json } finally { $r.Dispose() }
} finally { $z.Dispose() }

$v = "$($info.versioni)"
$obj = "releases/$v/AlphaWeb-$v.zip"
$manifest = [ordered]@{
    versioni  = $v
    commit    = "$($info.commit)"
    data      = "$($info.data)"
    zip       = $obj
    sha256    = (Get-FileHash $Zip -Algorithm SHA256).Hash
    madhesia  = (Get-Item $Zip).Length
    automatik = -not $Manual
    shenime   = $Shenime
}
"Ngarkim $obj ({0:N0} MB)" -f ($manifest.madhesia / 1MB)
Invoke-Gcloud @('storage', 'cp', '--no-clobber', $Zip, "gs://$Bucket/$obj") | Out-Null
$manifest | ConvertTo-Json | Set-Content $tmp -Encoding ASCII
Invoke-Gcloud @('storage', 'cp', $tmp, "gs://$Bucket/releases/$v/release.json") | Out-Null
if (-not $PaKanal) {
    Invoke-Gcloud @('storage', 'cp', $tmp, "gs://$Bucket/kanalet/$Kanali.json") | Out-Null
    "Kanali '$Kanali' tani jep ${v}: serverat e klienteve e instalojne ne perditesimin e tyre te ardhshem"
}
Remove-Item $tmp
"gs://$Bucket/releases/$v/"
