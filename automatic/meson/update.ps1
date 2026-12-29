#import-module au

. $PSScriptRoot\..\..\scripts\all.ps1

$repoOwner = 'mesonbuild'
$repoName = 'meson'

function global:au_SearchReplace {
    @{
        ".\tools\chocolateyInstall.ps1" = @{
            '(^\s*url64\s*=\s*)(''.*'')'            = "`$1'$($Latest.URL64)'"
            "(?i)(^\s*checksum64\s*=\s*)('.*')"       = "`$1'$($Latest.Checksum64)'"
            "(?i)(^\s*checksumType64\s*=\s*)('.*')"   = "`$1'$($Latest.ChecksumType64)'"
        }
    }
}

function global:au_BeforeUpdate {
    $Latest.Checksum64 = Get-RemoteChecksum $Latest.Url64
    $Latest.ChecksumType64 = 'SHA256'
}

function global:au_AfterUpdate {
    Set-DescriptionFromReadme -SkipFirst 2
}

function global:au_GetLatest {
    $assetPattern = '^meson-[\d.]+-64\.msi$'
    $request = @{ Uri = "https://api.github.com/repos/$repoOwner/$repoName/releases?per_page=50" }
    if ($env:github_api_key) {
        $request.Headers = @{ Authorization = "Bearer $env:github_api_key" }
    }

    $releases = Invoke-RestMethod @request
    $release = $releases |
        Where-Object { !$_.prerelease -and !$_.draft -and ($_.assets.name -match $assetPattern) } |
        Sort-Object { [version]$_.tag_name.TrimStart('v') } -Descending |
        Select-Object -First 1

    if (!$release) {
        throw "No Meson release with a 64-bit MSI found"
    }

    $version = $release.tag_name
    # Remove the leading 'v' from the tag name if it exists
    if ($version.StartsWith('v')) {
        $version = $version.Substring(1)
    }

    $asset = $release.assets | Where-Object name -Match $assetPattern

    return @{
        URL64             = $asset.browser_download_url
        Version           = $version
    }
}

update -ChecksumFor none