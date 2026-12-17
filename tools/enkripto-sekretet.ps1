# Enkripton me DPAPI te makines sekretet e avecLicense.config (AvecInstallationKey, AvecDbMasterKeyPassword), qe nje
# kopje e skedarit (backup, zip, email) te mos i nxjerre. Vlera behet "dpapi:<base64>" dhe hapet vetem ne kete server
# (AlphaWebCommon/Licencimi/SekretetAvec.cs). Ekzekutohet NE SERVERIN E KLIENTIT (jo ne PC-ne e zhvillimit per paketen
# e tij), pas instalimit dhe pas cdo ndryshimi te celesit (rotate-avec-key.ps1). Mund te ekzekutohet disa here.
#   .\tools\enkripto-sekretet.ps1 -Rruga C:\Sites\AVEC\avecLicense.config
param(
    [Parameter(Mandatory = $true)] [string] $Rruga,
    [string[]] $Celesat = @('AvecInstallationKey', 'AvecDbMasterKeyPassword')
)
$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.Security
$entropia = [Text.Encoding]::UTF8.GetBytes('AVEC.Sekretet.v1')
$text = [IO.File]::ReadAllText($Rruga)
$ndryshuar = 0
foreach ($k in $Celesat) {
    $text = [regex]::Replace($text, '(key="' + [regex]::Escape($k) + '"\s+value=")([^"]*)"', {
        param($m)
        $v = [Net.WebUtility]::HtmlDecode($m.Groups[2].Value)
        if ([string]::IsNullOrEmpty($v) -or $v.StartsWith('dpapi:')) { return $m.Value }
        $b = [Security.Cryptography.ProtectedData]::Protect([Text.Encoding]::UTF8.GetBytes($v), $entropia, 'LocalMachine')
        $script:ndryshuar++
        $m.Groups[1].Value + 'dpapi:' + [Convert]::ToBase64String($b) + '"'
    })
}
if ($ndryshuar) {
    [IO.File]::WriteAllText($Rruga, $text, (New-Object Text.UTF8Encoding $true))
    "$ndryshuar vlera u enkriptuan ne $Rruga (rinis app pool-in qe te lexohen)"
} else { 'Asgje per te enkriptuar (bosh ose tashme dpapi:)' }
