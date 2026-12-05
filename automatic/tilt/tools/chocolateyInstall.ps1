
$ErrorActionPreference = 'Stop'

$toolsDir = "$(Split-Path -parent $MyInvocation.MyCommand.Definition)"

$packageArgs = @{
    packageName      = $env:ChocolateyPackageName
    unzipLocation    = $toolsDir
    url64            = 'https://github.com/tilt-dev/tilt/releases/download/v0.38.0/tilt.0.38.0.windows.x86_64.zip'
    checksum64       = 'b69ff608818510f3a337a91ce96d0d111173e2257d954ca3b66e7ceea4a1e5da'
    checksumType64   = 'SHA256'
}

Install-ChocolateyZipPackage @packageArgs
