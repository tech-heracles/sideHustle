<#
  Bucket-i i release-ve dhe celesat e klienteve (ekzekutohet nga pronari i projektit GCP, pas `gcloud auth login`).

    .\gcp-setup-release.ps1                          krijon (nje here) bucket-in dhe service account-in avec-release-reader
    .\gcp-setup-release.ps1 -Klienti FatosBregu      + nje celes i ri vetem-lexim per ate klient:
                                                       <KeyDir>\release-reader-FatosBregu.json

  Bucket-i eshte i ndare nga ai i backup-it (backup-i offsite eshte vetem per DRAFT). avec-release-reader ka vetem
  roles/storage.objectViewer ne kete bucket: lexon release-t, s'mund te shkruaje apo fshije, s'sheh asgje tjeter.
  Nje celes per klient: kur nje klient largohet, fshihet vetem celesi i tij (gcloud iam service-accounts keys delete).
  Skriptet e perditesimit e lexojne celesin direkt (pa gcloud ne serverin e klientit).
#>
param(
    [string]$Project = 'poss-66570',
    [string]$Bucket = 'avec-release-poss-66570',
    [string]$Location = 'europe-west1',
    [string]$Klienti,
    [string]$KeyDir = (Join-Path $env:USERPROFILE 'Documents\PosiLagur\celesat-release')
)
$ErrorActionPreference = 'Stop'
function Run([string]$desc, [scriptblock]$cmd) {
    Write-Host "-> $desc"
    & $cmd
    if ($LASTEXITCODE -ne 0) { throw "Deshtoi: $desc" }
}
$email = "avec-release-reader@$Project.iam.gserviceaccount.com"

$eap = $ErrorActionPreference; $ErrorActionPreference = 'Continue'
gcloud storage buckets describe "gs://$Bucket" --format 'value(name)' 2>&1 | Out-Null
$kaBucket = ($LASTEXITCODE -eq 0)
$ErrorActionPreference = $eap
if (-not $kaBucket) {
    Run 'Aktivizo API-te' { gcloud services enable storage.googleapis.com iam.googleapis.com --project $Project }
    Run "Krijo gs://$Bucket" {
        gcloud storage buckets create "gs://$Bucket" --project $Project --location $Location `
            --default-storage-class STANDARD --uniform-bucket-level-access --public-access-prevention
    }
}
$ka = gcloud iam service-accounts list --project $Project --filter "email=$email" --format 'value(email)'
if (-not $ka) {
    Run 'Krijo avec-release-reader' { gcloud iam service-accounts create avec-release-reader --project $Project --display-name 'AVEC release (vetem lexim, perditesimi i klienteve)' }
}
Run 'objectViewer ne bucket' { gcloud storage buckets add-iam-policy-binding "gs://$Bucket" --member "serviceAccount:$email" --role roles/storage.objectViewer --format none }

if ($Klienti) {
    New-Item -ItemType Directory -Force $KeyDir | Out-Null
    $k = Join-Path $KeyDir "release-reader-$Klienti.json"
    if (Test-Path $k) { Write-Host "$k ekziston, nuk krijohet celes i ri" }
    else { Run "Celesi per $Klienti" { gcloud iam service-accounts keys create $k --iam-account $email --project $Project } }
    Write-Host "Celesi: $k  (kopjohet ne serverin e klientit; install-perditesimi.ps1 -KeyFile <ky skedar>)"
}
Write-Host "Gati: gs://$Bucket"
