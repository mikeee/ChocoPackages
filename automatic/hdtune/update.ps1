#import-module au

. $PSScriptRoot\..\..\scripts\all.ps1

$releases = 'https://www.hdtune.com/download.html'

function global:au_SearchReplace {
    @{
        ".\tools\chocolateyInstall.ps1" = @{
            "(?i)(^\s*url\s*=\s*)('.*')"      = "`$1'$($Latest.URL)'"
            "(?i)(^\s*checksum\s*=\s*)('.*')" = "`$1'$($Latest.Checksum)'"
        }
    }
}

function global:au_BeforeUpdate {
    $Latest.Checksum = Get-RemoteChecksum $Latest.URL
}

function global:au_AfterUpdate {
    Set-DescriptionFromReadme -SkipFirst 2
}

function global:au_GetLatest {
    $page = Invoke-WebRequest -Uri $releases -UseBasicParsing

    # The name excludes HD Tune Pro (hdtunepro_575_trial.exe), which is a separate product.
    if ($page.Content -notmatch 'files/hdtune_(\d)(\d+)\.exe') {
        throw "HD Tune download not found on $releases"
    }

    return @{
        URL     = "https://www.hdtune.com/$($Matches[0])"
        Version = "$($Matches[1]).$($Matches[2])"
    }
}

update -ChecksumFor none
