<#
  Krijon nje here ne GCP: bucket-in, lifecycle rules, dy service accounts dhe celesat e tyre.

    avec-backup-writer  -> objectCreator + objectViewer ne bucket (shton dhe lexon; s'fshin, s'mbishkruan).
                           objectViewer duhet sepse `gcloud storage cp` kontrollon destinacionin me objects.get.
    avec-backup-reader  -> roles/storage.objectViewer  ne bucket (per restore-verify mujor)

  Ekzekutohet nga pronari i projektit, pasi ka bere `gcloud auth login`:
    .\gcp-setup.ps1 -Project poss-66570 -Bucket avec-backup-<emer-unik>

  Celesat shkruhen ne C:\ProgramData\AvecBackup\ (jo ne repo).
#>
param(
    [Parameter(Mandatory)] [string]$Project,
    [Parameter(Mandatory)] [string]$Bucket,
    [string]$Location = 'europe-west1',
    [string]$KeyDir = 'C:\ProgramData\AvecBackup',
    # Per klient: service accounts te vecanta (p.sh. avec-bk-fatosbregu), qe celesi i nje serveri te mos kete akses
    # ne bucket-et e klienteve te tjere. Emrat: <SaPrefix>-writer / <SaPrefix>-reader (6-30 karaktere).
    [string]$SaPrefix = 'avec-backup'
)

$ErrorActionPreference = 'Stop'
$here = Split-Path -Parent $MyInvocation.MyCommand.Path

function Run([string]$desc, [scriptblock]$cmd) {
    Write-Host "-> $desc"
    & $cmd
    if ($LASTEXITCODE -ne 0) { throw "Deshtoi: $desc" }
}

New-Item -ItemType Directory -Force $KeyDir | Out-Null

Run 'Aktivizo API-te' { gcloud services enable storage.googleapis.com iam.googleapis.com --project $Project }

Run 'Krijo bucket-in' {
    gcloud storage buckets create "gs://$Bucket" --project $Project --location $Location `
        --default-storage-class NEARLINE --uniform-bucket-level-access --public-access-prevention
}
Run 'Lifecycle rules (daily 35 dite, monthly 400 dite)' {
    gcloud storage buckets update "gs://$Bucket" --lifecycle-file (Join-Path $here 'lifecycle.json')
}

foreach ($sa in @(
        @{ Name = "$SaPrefix-writer"; Roles = @('roles/storage.objectCreator', 'roles/storage.objectViewer'); Key = 'writer-key.json'; Title = 'AVEC backup (vetem shkrim)' },
        @{ Name = "$SaPrefix-reader"; Roles = @('roles/storage.objectViewer'); Key = 'reader-key.json'; Title = 'AVEC backup (vetem lexim, restore-verify)' })) {
    $email = "$($sa.Name)@$Project.iam.gserviceaccount.com"
    $exists = gcloud iam service-accounts list --project $Project --filter "email=$email" --format 'value(email)'
    if (-not $exists) {
        Run "Krijo $($sa.Name)" { gcloud iam service-accounts create $sa.Name --project $Project --display-name $sa.Title }
    }
    foreach ($role in $sa.Roles) {
        Run "$role per $($sa.Name) ne bucket" {
            gcloud storage buckets add-iam-policy-binding "gs://$Bucket" --member "serviceAccount:$email" --role $role --format none
        }
    }
    $keyPath = Join-Path $KeyDir $sa.Key
    if (-not (Test-Path $keyPath)) {
        Run "Celesi $($sa.Key)" { gcloud iam service-accounts keys create $keyPath --iam-account $email --project $Project }
    } else {
        Write-Host "   $keyPath ekziston, nuk krijohet celes i ri"
    }
}

Write-Host ''
Write-Host "Gati. Bucket: gs://$Bucket ($Location). Celesat ne $KeyDir."
Write-Host 'Hapi tjeter (si Administrator): .\install-backup.ps1'
