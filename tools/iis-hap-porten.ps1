# Ben AVEC te aksesueshem nga PC-te e tjera te rrjetit (si Administrator; mund te niset sa here te duash).
#   1. binding-u i sajtit ne IIS degjon ne te gjitha IP-te (*:<porta>), jo vetem localhost
#   2. rregull ne Windows Firewall: lejon TCP <porta> hyrese (rrjet Domain dhe Private)
#   3. tregon adresat qe hapin te tjeret: http://<IP-ja e serverit>:<porta>/
# Kthimi mbrapsht: Remove-NetFirewallRule -DisplayName "AVEC Accounting <porta>"
param(
    [int] $Porta = 8081,
    [switch] $EdhePublic    # lejon edhe kur Windows e quan rrjetin "Public" (zakonisht nuk duhet)
)
$ErrorActionPreference = 'Stop'
Import-Module WebAdministration

$site = Get-Website | Where-Object { $_.bindings.Collection | Where-Object { $_.protocol -eq 'http' -and $_.bindingInformation -match ":$($Porta):" } } | Select-Object -First 1
if (-not $site) { throw "Asnje sajt ne IIS nuk ka binding http ne porten $Porta. Kontrollo IIS Manager > Sites > Bindings." }
Write-Host "Sajti: $($site.name)"

foreach ($b in @($site.bindings.Collection | Where-Object { $_.protocol -eq 'http' -and $_.bindingInformation -match ":$($Porta):" })) {
    $p = $b.bindingInformation.Split(':')   # IP:porta:host
    if ($p[0] -ne '*' -or $p[2] -ne '') {
        Write-Host "Binding '$($b.bindingInformation)' -> '*:$($Porta):'"
        Remove-WebBinding -Name $site.name -BindingInformation $b.bindingInformation -Protocol http
    }
}
if (-not (Get-WebBinding -Name $site.name -Protocol http | Where-Object { $_.bindingInformation -eq "*:$($Porta):" })) {
    New-WebBinding -Name $site.name -Protocol http -IPAddress '*' -Port $Porta
}

$emri = "AVEC Accounting $Porta"
Get-NetFirewallRule -DisplayName $emri -ErrorAction SilentlyContinue | Remove-NetFirewallRule
$profile = if ($EdhePublic) { 'Domain,Private,Public' } else { 'Domain,Private' }
New-NetFirewallRule -DisplayName $emri -Direction Inbound -Protocol TCP -LocalPort $Porta -Action Allow -Profile $profile | Out-Null
Write-Host "Firewall: lejohet TCP $Porta ($profile)"

$rrjeti = Get-NetConnectionProfile | Select-Object -First 1
if ($rrjeti -and $rrjeti.NetworkCategory -eq 'Public' -and -not $EdhePublic) {
    Write-Warning "Rrjeti '$($rrjeti.Name)' eshte 'Public' ne Windows: te tjeret nuk lidhen. Ose ktheje ne Private (Settings > Network > Properties), ose rinise me -EdhePublic."
}

$r = Invoke-WebRequest "http://localhost:$Porta/" -UseBasicParsing -TimeoutSec 60 -ErrorAction SilentlyContinue
Write-Host "Prova lokale: HTTP $($r.StatusCode)"
Write-Host "`nTe tjeret e hapin me:" -ForegroundColor Green
Get-NetIPAddress -AddressFamily IPv4 | Where-Object { $_.IPAddress -notmatch '^(127\.|169\.254\.)' } |
    ForEach-Object { Write-Host "  http://$($_.IPAddress):$Porta/" -ForegroundColor Green }
Write-Host "  http://$($env:COMPUTERNAME):$Porta/" -ForegroundColor Green
