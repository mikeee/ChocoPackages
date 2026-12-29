#import-module au

. $PSScriptRoot\..\..\scripts\all.ps1

$release64    = 'https://desktop-downloads.asana.com/win32_x64/prod/latest/AsanaSetup.exe'

function global:au_SearchReplace {
    @{
        ".\tools\chocolateyInstall.ps1" = @{
            '(^\s*url64\s*=\s*)(''.*'')'              = "`$1'$($Latest.URL64)'"
            "(?i)(^\s*checksum64\s*=\s*)('.*')"       = "`$1'$($Latest.Checksum64)'"
            "(?i)(^\s*checksumType64\s*=\s*)('.*')"   = "`$1'$($Latest.ChecksumType64)'"
        }
    }
}

function global:au_AfterUpdate {
    Set-DescriptionFromReadme -SkipFirst 2
}

function global:au_GetLatest {
    $tempFile = New-TemporaryFile

    try {
        Invoke-WebRequest -Uri $release64 -OutFile $tempFile -UseBasicParsing

        return @{
            URL64          = $release64
            Checksum64     = (Get-FileHash -Algorithm SHA256 -Path $tempFile).Hash
            ChecksumType64 = 'SHA256'
            Version        = (Get-Item $tempFile).VersionInfo.FileVersion
        }
    } finally {
        Remove-Item $tempFile -Force
    }
}

update -ChecksumFor none

