# Nderton AVEC Desktop (Avec.exe): AVEC Accounting pa IIS. Avec.exe mban vete sajtin ASP.NET ne localhost dhe e hap
# ne dritare WebView2. Sajti eshte i njejti qe ne IIS (paketa e tools\release-paketa.ps1). Shiko docs/desktop.md.
#
#   .\tools\desktop-paketa.ps1 -Dalja C:\Users\CTS\Documents\PosiLagur\desktop-2026-12-19
#       -> nderton release-in e sajtit (release-paketa.ps1 -PaZip) + Avec.exe, i bashkon ne <Dalja>\AvecDesktop
#   .\tools\desktop-paketa.ps1 -Dalja <dosje e re> -Sajti <Dalja e nje release-paketa ekzistuese>\Avec
#       -> perdor sajtin e gatshem (pa e rindertuar)
#   .\tools\desktop-paketa.ps1 -VetemExe -Dalja <dosje>   -> vetem Avec.exe (per prove me -> Sajti ne Avec.exe.config)
#
# Paketa NUK ka sekretet (avecLicense.config, machineKey.config): ato i pergatit Claude per cdo klient si per IIS
# dhe vihen ne AvecDesktop\Avec\.
param(
    [Parameter(Mandatory = $true)] [string] $Dalja,
    [string] $Sajti,
    [switch] $VetemExe,
    [string] $MSBuild = 'C:\Program Files\Microsoft Visual Studio\2022\Community\MSBuild\Current\Bin\MSBuild.exe'
)
$ErrorActionPreference = 'Stop'
$repo = Split-Path $PSScriptRoot -Parent
$paketa = Join-Path $Dalja 'AvecDesktop'
if (Test-Path $paketa) { throw "$paketa ekziston: zgjidh nje dosje -Dalja te re" }
$t0 = Get-Date

"1 Avec.exe (Release)"
$exeDalja = Join-Path $repo 'AvecDesktop\bin\Release\net48'
& $MSBuild (Join-Path $repo 'AvecDesktop\AvecDesktop.csproj') -restore '-p:Configuration=Release' -m -v:m -nologo
if ($LASTEXITCODE -ne 0) { throw "MSBuild deshtoi ($LASTEXITCODE)" }
New-Item -ItemType Directory -Force $paketa | Out-Null
Get-ChildItem $exeDalja | Where-Object { $_.Name -notmatch '\.(pdb|xml)$' } | Copy-Item -Destination $paketa -Recurse

if ($VetemExe) { "Gati: $paketa (vetem Avec.exe)"; return }

if (-not $Sajti) {
    "2 sajti (release-paketa.ps1 -PaZip)"
    & (Join-Path $PSScriptRoot 'release-paketa.ps1') -Dalja (Join-Path $Dalja 'sajti') -MSBuild $MSBuild -PaZip
    $Sajti = Join-Path $Dalja 'sajti\Avec'
}
"3 sajti -> AvecDesktop\Avec"
Copy-Item $Sajti (Join-Path $paketa 'Avec') -Recurse
Copy-Item (Join-Path $paketa 'AvecDesktop.Host.dll') (Join-Path $paketa 'Avec\bin\AvecDesktop.Host.dll') -Force

Add-Type -AssemblyName System.IO.Compression.FileSystem
$zip = Join-Path $Dalja ("AvecDesktop-{0}.zip" -f (Get-Date -Format 'yyyy.MM.dd.HHmm'))
[IO.Compression.ZipFile]::CreateFromDirectory($paketa, $zip, [IO.Compression.CompressionLevel]::Optimal, $true)
"Gati per {0:N1} min: {1} ({2:N0} MB)" -f ((Get-Date) - $t0).TotalMinutes, $zip, ((Get-Item $zip).Length / 1MB)
