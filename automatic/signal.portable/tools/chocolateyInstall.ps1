$ErrorActionPreference = 'Stop'

$toolsDir   = Split-Path $MyInvocation.MyCommand.Definition

$packageArgs = @{
    packageName    = $env:ChocolateyPackageName
    url64          = 'https://github.com/portapps/signal-portable/releases/download/8.39.3-12/signal-portable-win64-8.39.3-12.7z'
    checksum64     = 'ba34b4220833953f85b871bd3a5b032193e368fb7c73e5802b4b3c8c195dea5e'
    checksumType64 = 'SHA256'
    unzipLocation  = $toolsDir
}

Install-ChocolateyZipPackage @packageArgs


