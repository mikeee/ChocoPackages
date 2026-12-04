$ErrorActionPreference = 'Stop'

$toolsDir = "$(Split-Path -parent $MyInvocation.MyCommand.Definition)"

$packageArgs = @{
    packageName    = $env:ChocolateyPackageName
    unzipLocation  = $toolsDir

    url64          = 'https://github.com//civo/cli/releases/download/v1.7.0/civo-1.7.0-windows-amd64.zip'
    checksum64     = '3ffcd2605059758a1e2aeda1cdf32b2601431392246fd4cd28621789d0306686'
    checksumType64 = 'SHA256'
}

Install-ChocolateyZipPackage @packageArgs
