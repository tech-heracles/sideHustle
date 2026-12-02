<#
  Google Cloud Storage pa gcloud CLI: vetem PowerShell 5.1 / .NET 4.6+ dhe celesi JSON i service account-it.
  Perdoret nga backup-offsite.ps1 dhe restore-verify.ps1 me dot-source:  . (Join-Path $PSScriptRoot 'gcs-rest.ps1')

    Get-GcsToken   -KeyFile <json> [-Scope read_only|read_write]   -> access token (OAuth2, JWT RS256)
    Send-GcsObject -Token -Bucket -Name -File [-StorageClass]      -> upload "resumable" ne pjese 8 MB
                   (ifGenerationMatch=0: nuk mbishkruan kurre nje objekt ekzistues)
    Get-GcsObjects -Token -Bucket -Prefix                          -> [Name, Size, Created(UTC)]
    Save-GcsObject -Token -Bucket -Name -Destination               -> shkarkim ne skedar
#>

[Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12

function ConvertTo-Base64Url([byte[]]$bytes) {
    [Convert]::ToBase64String($bytes).TrimEnd('=').Replace('+', '-').Replace('/', '_')
}

function Get-GcsToken([string]$KeyFile, [ValidateSet('read_only', 'read_write')] [string]$Scope = 'read_write') {
    $key = Get-Content $KeyFile -Raw | ConvertFrom-Json
    $pem = $key.private_key -replace '-----(BEGIN|END) PRIVATE KEY-----', '' -replace '\s', ''
    $cng = [Security.Cryptography.CngKey]::Import([Convert]::FromBase64String($pem), [Security.Cryptography.CngKeyBlobFormat]::Pkcs8PrivateBlob)
    $rsa = New-Object Security.Cryptography.RSACng($cng)
    try {
        $now = [int]([DateTimeOffset]::UtcNow.ToUnixTimeSeconds())
        $header = @{ alg = 'RS256'; typ = 'JWT'; kid = $key.private_key_id } | ConvertTo-Json -Compress
        $claims = @{
            iss   = $key.client_email
            scope = "https://www.googleapis.com/auth/devstorage.$Scope"
            aud   = $key.token_uri
            iat   = $now
            exp   = $now + 3600
        } | ConvertTo-Json -Compress
        $unsigned = (ConvertTo-Base64Url ([Text.Encoding]::UTF8.GetBytes($header))) + '.' + (ConvertTo-Base64Url ([Text.Encoding]::UTF8.GetBytes($claims)))
        $sig = $rsa.SignData([Text.Encoding]::ASCII.GetBytes($unsigned), [Security.Cryptography.HashAlgorithmName]::SHA256, [Security.Cryptography.RSASignaturePadding]::Pkcs1)
        $jwt = "$unsigned." + (ConvertTo-Base64Url $sig)
    } finally { $rsa.Dispose(); $cng.Dispose() }
    $r = Invoke-RestMethod -Method Post -Uri $key.token_uri -UseBasicParsing -ContentType 'application/x-www-form-urlencoded' `
        -Body "grant_type=urn%3Aietf%3Aparams%3Aoauth%3Agrant-type%3Ajwt-bearer&assertion=$jwt"
    return $r.access_token
}

function Send-GcsObject([string]$Token, [string]$Bucket, [string]$Name, [string]$File, [string]$StorageClass = 'NEARLINE') {
    $size = (Get-Item $File).Length
    $meta = @{ name = $Name; storageClass = $StorageClass } | ConvertTo-Json -Compress
    $init = "https://storage.googleapis.com/upload/storage/v1/b/$Bucket/o?uploadType=resumable&ifGenerationMatch=0"
    $resp = Invoke-WebRequest -Method Post -Uri $init -UseBasicParsing -Headers @{
        Authorization             = "Bearer $Token"
        'X-Upload-Content-Type'   = 'application/octet-stream'
        'X-Upload-Content-Length' = "$size"
    } -ContentType 'application/json; charset=UTF-8' -Body $meta
    $session = $resp.Headers['Location']
    if (-not $session) { throw "GCS nuk ktheu adrese upload-i per $Name" }

    $chunk = 8MB   # shumefish i 256 KB, sic kerkon API
    $buf = New-Object byte[] $chunk
    $fs = [IO.File]::OpenRead($File)
    try {
        $offset = 0L
        do {
            $n = $fs.Read($buf, 0, $chunk)
            $last = $offset + $n - 1
            $req = [Net.HttpWebRequest]::Create($session)
            $req.Method = 'PUT'
            $req.Timeout = 600000
            $req.ReadWriteTimeout = 600000
            $req.ContentLength = $n
            if ($size -eq 0) { $req.Headers.Add('Content-Range', 'bytes */0') }
            else { $req.Headers.Add('Content-Range', "bytes $offset-$last/$size") }
            $s = $req.GetRequestStream(); $s.Write($buf, 0, $n); $s.Close()
            try {
                $res = $req.GetResponse(); $code = [int]$res.StatusCode; $res.Close()
            } catch [Net.WebException] {
                if (-not $_.Exception.Response) { throw }
                $code = [int]$_.Exception.Response.StatusCode
                if ($code -ne 308) {
                    $txt = (New-Object IO.StreamReader($_.Exception.Response.GetResponseStream())).ReadToEnd()
                    throw "upload deshtoi per ${Name}: HTTP $code $txt"
                }
            }
            $offset += $n
        } while ($offset -lt $size)
        if ($code -ne 200 -and $code -ne 201) { throw "upload i paperfunduar per ${Name}: HTTP $code" }
    } finally { $fs.Dispose() }
}

function Get-GcsObjects([string]$Token, [string]$Bucket, [string]$Prefix) {
    $items = @()
    $page = $null
    do {
        $u = "https://storage.googleapis.com/storage/v1/b/$Bucket/o?prefix=$([Uri]::EscapeDataString($Prefix))&fields=nextPageToken,items(name,size,timeCreated)"
        if ($page) { $u += "&pageToken=$([Uri]::EscapeDataString($page))" }
        $r = Invoke-RestMethod -Uri $u -UseBasicParsing -Headers @{ Authorization = "Bearer $Token" }
        foreach ($i in @($r.items)) {
            if ($i) { $items += [pscustomobject]@{ Name = $i.name; Size = [int64]$i.size; Created = ([DateTimeOffset]::Parse($i.timeCreated)).UtcDateTime } }
        }
        $page = $r.nextPageToken
    } while ($page)
    return ,$items
}

function Save-GcsObject([string]$Token, [string]$Bucket, [string]$Name, [string]$Destination) {
    $u = "https://storage.googleapis.com/storage/v1/b/$Bucket/o/$([Uri]::EscapeDataString($Name))?alt=media"
    $req = [Net.HttpWebRequest]::Create($u)
    $req.Headers.Add('Authorization', "Bearer $Token")
    $req.Timeout = 600000
    $req.ReadWriteTimeout = 600000
    $res = $req.GetResponse()
    try {
        $in = $res.GetResponseStream()
        $out = [IO.File]::Create($Destination)
        try { $in.CopyTo($out, 1MB) } finally { $out.Dispose(); $in.Dispose() }
    } finally { $res.Close() }
}
