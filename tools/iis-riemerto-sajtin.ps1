# Riemerton nje instalim ekzistues ne emrat e rinj te AVEC: dosja e sajtit, sajti IIS dhe app pool-i.
# Ekzekutohet NJEHERE, ne PowerShell si administrator, ne cdo server qe eshte instaluar me emrat e vjeter
# (edhe ne PC-ne e zhvillimit). Para kesaj sajti duhet te kete versionin e ri (DLL Avec*), pasi rinomimi i
# DLL-ve nuk lidhet me emrin e dosjes.
#   .\tools\iis-riemerto-sajtin.ps1 -DosjaVjeter C:\Sites\<emri-vjeter> -PoolVjeter <pool-i-vjeter> [-SajtiVjeter <emri-ne-IIS>]
# Rruga e kthimit: e njejta skripte me parametrat e kembyer (-DosjaVjeter C:\Sites\Avec -PoolVjeter AvecPool ...).
param(
    [Parameter(Mandatory = $true)] [string] $DosjaVjeter,
    [Parameter(Mandatory = $true)] [string] $PoolVjeter,
    [string] $SajtiVjeter,                  # emri i sajtit ne IIS; bosh = sajti qe ka rrugen $DosjaVjeter
    [string] $DosjaRe = 'C:\Sites\Avec',
    [string] $PoolRi = 'AvecPool',
    [string] $SajtiRi = 'Avec'
)
$ErrorActionPreference = 'Stop'
Import-Module WebAdministration
$DosjaVjeter = $DosjaVjeter.TrimEnd('\')
if (-not $SajtiVjeter) {
    $SajtiVjeter = (Get-Website | Where-Object { $_.physicalPath.TrimEnd('\') -eq $DosjaVjeter } | Select-Object -First 1).Name
    if (-not $SajtiVjeter) { throw "Asnje sajt IIS me rruge $DosjaVjeter" }
}
if (Test-Path $DosjaRe) { throw "$DosjaRe ekziston tashme" }
"Sajti '$SajtiVjeter' ($DosjaVjeter, pool $PoolVjeter) -> '$SajtiRi' ($DosjaRe, pool $PoolRi)"

Stop-Website -Name $SajtiVjeter
Stop-WebAppPool -Name $PoolVjeter -ErrorAction SilentlyContinue
Start-Sleep -Seconds 3

Rename-Item $DosjaVjeter (Split-Path $DosjaRe -Leaf)
Rename-Item "IIS:\AppPools\$PoolVjeter" $PoolRi
Rename-Item "IIS:\Sites\$SajtiVjeter" $SajtiRi
Set-ItemProperty "IIS:\Sites\$SajtiRi" -Name physicalPath -Value $DosjaRe
Set-ItemProperty "IIS:\Sites\$SajtiRi" -Name applicationPool -Value $PoolRi

# identiteti i pool-it ndryshon emer (IIS AppPool\<pool>): i jepen te drejtat qe kishte i vjetri
icacls $DosjaRe /grant "IIS AppPool\${PoolRi}:(OI)(CI)M" /T /Q | Out-Null

Start-WebAppPool -Name $PoolRi
Start-Website -Name $SajtiRi
Get-Website -Name $SajtiRi | Select-Object name, state, physicalPath, applicationPool
"Gati. Pas kesaj: tools\precompile-sajtin.ps1 -Rruga $DosjaRe ; nese perdoret perditesimi online, ndrysho 'sajti' dhe 'appPool' ne config.json."
