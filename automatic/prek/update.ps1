#import-module au

. $PSScriptRoot\..\..\scripts\all.ps1

$releases    = 'https://github.com/j178/prek/releases'

function global:au_SearchReplace {
    @{
        ".\tools\chocolateyInstall.ps1" = @{
            "(?i)(^\s*url64\s*=\s*)('.*')"            = "`$1'$($Latest.URL64)'"
            "(?i)(^\s*checksum64\s*=\s*)('.*')"       = "`$1'$($Latest.Checksum64)'"
            "(?i)(^\s*checksumType64\s*=\s*)('.*')"   = "`$1'$($Latest.ChecksumType64)'"
        }
    }
}

function global:au_BeforeUpdate {
    $Latest.Checksum64 = Get-RemoteChecksum $Latest.URL64
    $Latest.ChecksumType64 = 'SHA256'
}

function global:au_AfterUpdate {
    Set-DescriptionFromReadme -SkipFirst 2
}

function global:au_GetLatest {
    $page = Invoke-WebRequest -Uri $releases -UseBasicParsing
    # Anchored so that prerelease tags are skipped
    $regexUrl = 'j178/prek/releases/tag/v(?<version>[\d\.]+)$'

    $matched = $page.links | Where-Object href -match $regexUrl | Select-Object -First 1 -expand href

    if (-not $matched) {
        throw "No prek release found at $releases"
    }

    $version = $matches.version

    return @{
        URL64        = "https://github.com/j178/prek/releases/download/v$version/prek-x86_64-pc-windows-msvc.zip"
        Version      = $version
    }
}

update -ChecksumFor none
