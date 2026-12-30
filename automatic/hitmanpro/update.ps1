#import-module au

. $PSScriptRoot\..\..\scripts\all.ps1

# download.sophos.com refuses .NET clients, including Chocolatey, and serves older builds.
$url32 = 'https://dl.surfright.nl/HitmanPro.exe'
$url64 = 'https://dl.surfright.nl/HitmanPro_x64.exe'

function global:au_SearchReplace {
    @{
        ".\tools\chocolateyInstall.ps1" = @{
            "(?i)(^\s*url\s*=\s*)('.*')"        = "`$1'$($Latest.URL32)'"
            "(?i)(^\s*checksum\s*=\s*)('.*')"   = "`$1'$($Latest.Checksum32)'"
            "(?i)(^\s*url64bit\s*=\s*)('.*')"   = "`$1'$($Latest.URL64)'"
            "(?i)(^\s*checksum64\s*=\s*)('.*')" = "`$1'$($Latest.Checksum64)'"
        }
    }
}

function global:au_BeforeUpdate {
    $release = Get-RemoteFileRelease $Latest.URL32
    if ($release.Version -ne $Latest.Version) {
        throw "32-bit is $($release.Version) but 64-bit is $($Latest.Version)"
    }
    $Latest.Checksum32 = $release.Checksum
}

function global:au_AfterUpdate {
    Set-DescriptionFromReadme -SkipFirst 2
}

function global:au_GetLatest {
    $release = Get-RemoteFileRelease $url64

    return @{
        URL32      = $url32
        URL64      = $url64
        Checksum64 = $release.Checksum
        Version    = $release.Version
    }
}

update -ChecksumFor none
