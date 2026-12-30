function Get-GoRelease {
    $downloads = 'https://go.dev/dl/?mode=json'

    $supported = Invoke-RestMethod -Uri $downloads -UseBasicParsing
    $lines = @($supported | ForEach-Object { $_.version -replace '^go(\d+\.\d+).*$', '$1' })
    if (!$lines) { throw 'go.dev returned no supported releases' }

    $all = Invoke-RestMethod -Uri "$downloads&include=all" -UseBasicParsing
    $all | Where-Object { $_.stable -and $_.version -match '^go(\d+\.\d+)\.\d+$' -and $Matches[1] -in $lines } |
        ForEach-Object {
            $release = $_
            $msi = @{}
            $release.files | Where-Object { $_.os -eq 'windows' -and $_.kind -eq 'installer' } |
                ForEach-Object { $msi[$_.arch] = $_ }
            foreach ($arch in '386', 'amd64') {
                if ($msi[$arch].sha256 -notmatch '^[0-9a-f]{64}$') { throw "No $arch installer for $($release.version)" }
            }

            [pscustomobject]@{
                Version    = $release.version.Substring(2)
                URL32      = "https://golang.org/dl/$($msi['386'].filename)"
                Checksum32 = $msi['386'].sha256
                URL64      = "https://golang.org/dl/$($msi['amd64'].filename)"
                Checksum64 = $msi['amd64'].sha256
            }
        } | Sort-Object { [version]$_.Version } -Descending
}

function Get-GalleryVersion([string] $PackageName) {
    # Unlike the API, the package page also lists versions still in moderation.
    $page = Invoke-WebRequest -Uri "https://community.chocolatey.org/packages/$PackageName" -UseBasicParsing
    $versions = [regex]::Matches($page.Content, "/packages/$PackageName/([\d.]+)") |
        ForEach-Object { $_.Groups[1].Value } | Select-Object -Unique
    if (!$versions) { throw "No published versions found for $PackageName" }
    $versions
}

function Test-GalleryApproved([string] $PackageName, [string] $Version) {
    $uri = "https://community.chocolatey.org/api/v2/Packages(Id='$PackageName',Version='$Version')"
    try {
        $response = Invoke-WebRequest -Uri $uri -UseBasicParsing
    } catch {
        if ([int]$_.Exception.Response.StatusCode -eq 404) { return $false }
        throw
    }
    $response.Content -match '<d:IsApproved[^>]*>true<'
}

function ConvertTo-GoStream([object[]] $Release) {
    $streams = [ordered]@{}
    foreach ($item in $Release) {
        $stream = @{ NuspecVersion = '0.0' }
        $item.psobject.Properties | ForEach-Object { $stream[$_.Name] = $_.Value }
        $streams[$item.Version] = $stream
    }
    @{ Streams = $streams }
}
