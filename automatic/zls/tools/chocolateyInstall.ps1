$ErrorActionPreference = 'Stop'

$toolsDir = "$(Split-Path -parent $MyInvocation.MyCommand.Definition)"

$packageArgs = @{
    packageName    = $env:ChocolateyPackageName
    unzipLocation  = $toolsDir

    url            = 'https://builds.zigtools.org/zls-windows-x86-0.9.0.zip'
    checksum       = '30cdf11c1c4cfe8ec260596dbf80ec498740ecd7fce6a025006176e21a90cd52'
    checksumType   = 'SHA256'
    url64          = 'https://builds.zigtools.org/zls-windows-x86_64-0.9.0.zip'
    checksum64     = '0a99b39124c536fc277208b71c1ddb82a8ba29aa9de1df5a4e824d633420f62e'
    checksumType64 = 'SHA256'
}

Install-ChocolateyZipPackage @packageArgs
