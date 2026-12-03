$ErrorActionPreference = 'Stop'

$toolsDir = "$(Split-Path -parent $MyInvocation.MyCommand.Definition)"

$packageArgs = @{
    packageName    = $env:ChocolateyPackageName
    unzipLocation  = $toolsDir

    url64          = 'https://github.com//civo/cli/releases/download/v1.6.2/civo-1.6.2-windows-amd64.zip'
    checksum64     = '49521be971cb147cdffd1afa9006b86265c1b67ebf86d5d2bf6a63e7cfd336c2'
    checksumType64 = 'SHA256'
}

Install-ChocolateyZipPackage @packageArgs
