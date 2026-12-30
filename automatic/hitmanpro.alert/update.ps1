#import-module au

. $PSScriptRoot\..\..\scripts\all.ps1

# download.sophos.com refuses .NET clients, including Chocolatey, and serves older builds.
$url = 'https://dl.surfright.nl/hmpalert3.exe'

function global:au_SearchReplace {
    @{
        ".\tools\chocolateyInstall.ps1" = @{
            "(?i)(^\s*url\s*=\s*)('.*')"      = "`$1'$($Latest.URL)'"
            "(?i)(^\s*checksum\s*=\s*)('.*')" = "`$1'$($Latest.Checksum)'"
        }
    }
}

function global:au_AfterUpdate {
    Set-DescriptionFromReadme -SkipFirst 2
}

function global:au_GetLatest {
    $release = Get-RemoteFileRelease $url

    return @{
        URL      = $url
        Checksum = $release.Checksum
        Version  = $release.Version
    }
}

update -ChecksumFor none
