# Shkarkon (nje here) referencat e .NET Framework 4.8 nga NuGet ne packages\, qe build-i te punoje
# edhe ne PC pa "4.8 targeting pack". Directory.Build.props i perdor vetem kur pack-u mungon.
#   .\tools\merr-referenca-net48.ps1
$ErrorActionPreference = 'Stop'
$repo = Split-Path $PSScriptRoot -Parent
$std = Join-Path ${env:ProgramFiles(x86)} 'Reference Assemblies\Microsoft\Framework\.NETFramework\v4.8\mscorlib.dll'
$dir = Join-Path $repo 'packages\microsoft.netframework.referenceassemblies.net48.1.0.3'
if (Test-Path $std) { 'Targeting pack 4.8 eshte i instaluar, s''ka nevoje.'; return }
if (Test-Path (Join-Path $dir 'build\.NETFramework\v4.8\mscorlib.dll')) { 'Referencat 4.8 jane gati.'; return }
New-Item -ItemType Directory -Force $dir | Out-Null
$zip = Join-Path $env:TEMP 'net48-ref.zip'
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
Invoke-WebRequest 'https://api.nuget.org/v3-flatcontainer/microsoft.netframework.referenceassemblies.net48/1.0.3/microsoft.netframework.referenceassemblies.net48.1.0.3.nupkg' -OutFile $zip -UseBasicParsing
Add-Type -AssemblyName System.IO.Compression.FileSystem
[IO.Compression.ZipFile]::ExtractToDirectory($zip, $dir)
Remove-Item $zip
"Referencat 4.8 u shkarkuan ne $dir"
