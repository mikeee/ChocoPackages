$ErrorActionPreference = 'Stop'

$toolsDir = "$(Split-Path -parent $MyInvocation.MyCommand.Definition)"

$packageArgs = @{
    packageName    = $env:ChocolateyPackageName
    unzipLocation  = $toolsDir

    url64          = 'https://github.com//civo/cli/releases/download/v1.8.0/civo-1.8.0-windows-amd64.zip'
    checksum64     = '5f617c8feeb4481775881f879439af50f5b727a1947f2bf6fe3ca086bee33439'
    checksumType64 = 'SHA256'
}

Install-ChocolateyZipPackage @packageArgs
