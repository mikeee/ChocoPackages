#import-module au

. $PSScriptRoot\..\..\scripts\all.ps1

$releases = 'https://www.amd.com/en/products/software/ryzen-master.html'

function global:au_SearchReplace {
    @{
        ".\tools\chocolateyInstall.ps1" = @{
            "(?i)(^\s*url\s*=\s*)('.*')"      = "`$1'$($Latest.URL)'"
            "(?i)(^\s*checksum\s*=\s*)('.*')" = "`$1'$($Latest.Checksum)'"
        }
    }
}

function global:au_BeforeUpdate {
    $ProgressPreference = 'SilentlyContinue'
    $file = Join-Path $env:TEMP "$([guid]::NewGuid()).exe"
    try {
        # AMD redirects downloads without this referer to a web page.
        Invoke-WebRequest -Uri $Latest.URL -OutFile $file -UseBasicParsing -Headers @{ Referer = 'https://www.amd.com/' }
        $signature = Get-AuthenticodeSignature $file
        if ($signature.Status -ne 'Valid') { throw "Signature of $($Latest.URL) is $($signature.Status)" }
        $Latest.Checksum = (Get-FileHash $file -Algorithm SHA256).Hash
    } finally {
        Remove-Item $file -ErrorAction SilentlyContinue
    }

    $readme = Join-Path $PWD 'README.md'
    $text = [IO.File]::ReadAllText($readme)
    $tablePattern = '(?m)^\| CPU \|.*(\r?\n\|.*)*'
    if ($text -notmatch $tablePattern) { throw 'CPU table not found in README.md' }
    [IO.File]::WriteAllText($readme, ($text -replace $tablePattern, $Latest.CpuTable))
}

function global:au_AfterUpdate {
    Set-DescriptionFromReadme -SkipFirst 2
}

function global:au_GetLatest {
    $page = Invoke-WebRequest -Uri $releases -UseBasicParsing -UserAgent ([Microsoft.PowerShell.Commands.PSUserAgent]::FireFox)

    $links = [regex]::Matches($page.Content, 'https://[^"]+/amd[-_]ryzen[-_]master[-_](?<version>\d+([-.]\d+){3})\.exe')
    $available = @($links | ForEach-Object {
        $cpu = [regex]::Matches($page.Content.Substring(0, $_.Index), 'For (Ryzen[^<]*processors[^<]*)') |
            Select-Object -Last 1
        if (!$cpu) { throw "No supported CPUs listed for $($_.Value)" }

        [pscustomobject]@{
            Version = $_.Groups['version'].Value -replace '-', '.'
            URL     = $_.Value
            CPU     = $cpu.Groups[1].Value.Trim()
        }
    } | Sort-Object { [version]$_.Version } -Descending -Unique)

    if (!$available) { throw "No Ryzen Master downloads found on $releases" }
    if (@($available.CPU | Select-Object -Unique).Count -ne $available.Count) {
        throw "Could not match each version to its CPUs on $releases"
    }

    $table = @('| CPU | Version |', '|---|---|') +
        @($available | ForEach-Object { "| $($_.CPU) | $($_.Version) |" }) -join "`r`n"

    $published = @(Get-GalleryVersion 'amd-ryzen-master')
    $missing = @($available | Where-Object { $_.Version -notin $published })
    if (!$missing) {
        return @{ Version = $available[0].Version; URL = $available[0].URL; CpuTable = $table }
    }

    $streams = [ordered]@{}
    foreach ($item in $missing) {
        $streams[$item.Version] = @{
            Version       = $item.Version
            NuspecVersion = '0.0'
            URL           = $item.URL
            CpuTable      = $table
        }
    }
    return @{ Streams = $streams }
}

update -ChecksumFor none -NoCheckUrl
