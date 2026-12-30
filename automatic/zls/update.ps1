#import-module au

. $PSScriptRoot\..\..\scripts\all.ps1

$releases    = 'https://builds.zigtools.org/index.json'

function global:au_SearchReplace {
    @{
        ".\tools\chocolateyInstall.ps1" = @{
            "(?i)(^\s*url\s*=\s*)('.*')"              = "`$1'$($Latest.URL32)'"
            "(?i)(^\s*checksum\s*=\s*)('.*')"         = "`$1'$($Latest.Checksum32)'"
            "(?i)(^\s*checksumType\s*=\s*)('.*')"     = "`$1'SHA256'"
            "(?i)(^\s*url64\s*=\s*)('.*')"            = "`$1'$($Latest.URL64)'"
            "(?i)(^\s*checksum64\s*=\s*)('.*')"       = "`$1'$($Latest.Checksum64)'"
            "(?i)(^\s*checksumType64\s*=\s*)('.*')"   = "`$1'SHA256'"
        }
    }
}

function global:au_AfterUpdate {
    Set-DescriptionFromReadme -SkipFirst 2
}

function global:au_GetLatest {
    $index = Invoke-RestMethod -Uri $releases -UseBasicParsing

    $all = $index.psobject.Properties |
        Where-Object Name -match '^\d+\.\d+\.\d+$' |
        Sort-Object { [version]$_.Name } -Descending |
        ForEach-Object {
            $x86 = $_.Value.'x86-windows'
            $x64 = $_.Value.'x86_64-windows'
            foreach ($build in $x86, $x64) {
                if ($build.shasum -notmatch '^[0-9a-f]{64}$') { throw "Missing Windows build for ZLS $($_.Name)" }
            }

            [pscustomobject]@{
                Version    = $_.Name
                URL32      = $x86.tarball
                Checksum32 = $x86.shasum
                URL64      = $x64.tarball
                Checksum64 = $x64.shasum
            }
        }
    if (!$all) { throw "No ZLS releases found at $releases" }

    try {
        $published = @(Get-GalleryVersion 'zls')
    } catch {
        if ([int]$_.Exception.Response.StatusCode -ne 404) { throw }
        # Not on the gallery yet: submit only the newest version, once, as the nuspec version is then committed
        $first = @{}
        @($all)[0].psobject.Properties | ForEach-Object { $first[$_.Name] = $_.Value }
        return $first
    }

    $missing = @($all | Where-Object { $_.Version -notin $published })
    if (!$missing) { return @{ Version = @($all)[0].Version } }

    ConvertTo-GoStream $missing
}

update -ChecksumFor none
