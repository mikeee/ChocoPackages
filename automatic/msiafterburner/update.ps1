#import-module au

. $PSScriptRoot\..\..\scripts\all.ps1
. (Join-Path $PSScriptRoot 'Get-MsiAfterburnerDownloadUrl.ps1')

function global:au_SearchReplace {
    @{
        ".\tools\chocolateyInstall.ps1" = @{
            '(?i)(^\s*\$url\s*=\s*)(''.*'')'            = "`$1'$($Latest.URL)'"
            '(?i)(^\s*\$checksum\s*=\s*)(''.*'')'       = "`$1'$($Latest.Checksum)'"
            '(?i)(^\s*\$checksumType\s*=\s*)(''.*'')'   = "`$1'$($Latest.ChecksumType)'"
        }
    }
}

function global:au_BeforeUpdate {
    # Only runs when there is a new version, so routine checks do not depend on the download mirror.
    $tempFile = New-TemporaryFile
    $archive = $null

    try {
        for ($attempt = 1; ; $attempt++) {
            try {
                Invoke-WebRequest -Uri $Latest.URL -OutFile $tempFile -UseBasicParsing
                break
            } catch {
                if ($attempt -ge 3) { throw }
                Start-Sleep -Seconds 10
            }
        }

        $checksum = Get-FileHash -Algorithm SHA256 -Path $tempFile | Select-Object -ExpandProperty Hash
        if ($checksum -ne $Latest.Checksum) {
            throw "Downloaded archive checksum $checksum does not match winget's $($Latest.Checksum)"
        }

        Add-Type -AssemblyName System.IO.Compression.FileSystem
        $archive = [System.IO.Compression.ZipFile]::OpenRead($tempFile)
        $installers = @($archive.Entries | Where-Object { $_.Name -match '^MSIAfterburner(?:Setup|Installer).+\.exe$' })
        if ($installers.Count -ne 1) {
            throw "MSI archive contained $($installers.Count) matching installers; expected exactly one"
        }
    } finally {
        if ($null -ne $archive) {
            $archive.Dispose()
        }
        Remove-Item $tempFile -Force -ErrorAction SilentlyContinue
    }
}

function global:au_AfterUpdate {
    Set-DescriptionFromReadme -SkipFirst 2
}

function global:au_GetLatest {
    $release = Get-MsiAfterburnerDownloadUrl

    return @{
        URL          = $release.URL
        Checksum     = $release.Checksum
        ChecksumType = 'SHA256'
        Version      = $release.Version
    }
}

# The URL is checked by downloading it in au_BeforeUpdate.
update -ChecksumFor none -NoCheckUrl
