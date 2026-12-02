$ErrorActionPreference = 'Stop'

$toolsDir = "$(Split-Path -parent $MyInvocation.MyCommand.Definition)"

$packageArgs = @{
    packageName    = $env:ChocolateyPackageName
    unzipLocation  = $toolsDir
    url64          = 'https://github.com/vultr/vultr-cli/releases/download/v3.12.0/vultr-cli_v3.12.0_windows_amd64.zip'

    checksum64     = '72147e9bada45526e7ff3a66130fa1bf0c344d8ddbd03a4e3e36591bc933bdcb'
    checksumType64 = 'SHA256'
}

Install-ChocolateyZipPackage @packageArgs
