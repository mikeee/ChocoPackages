#import-module au

. $PSScriptRoot\..\..\scripts\all.ps1

function global:au_SearchReplace {
    @{
        "go.nuspec" = @{
            "(\<dependency .+?`"golang`" version=)`"([^`"]+)`"" = "`$1`"[$($Latest.Version)]`""
        }
    }
}

function global:au_GetLatest {
    $releases = @(Get-GoRelease | Select-Object Version)
    $published = @(Get-GalleryVersion 'go')

    $missing = @($releases | Where-Object { $_.Version -notin $published } |
        Where-Object { Test-GalleryApproved 'golang' $_.Version })
    if (!$missing) {
        $newest = $releases.Version | Where-Object { $_ -in $published } | Select-Object -First 1
        return @{ Version = $newest; NuspecVersion = $newest }
    }

    ConvertTo-GoStream $missing
}

# Rejected versions keep their gallery page, which would stop AU from resubmitting them.
update -ChecksumFor none -NoCheckChocoVersion
