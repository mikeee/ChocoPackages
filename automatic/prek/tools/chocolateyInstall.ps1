$ErrorActionPreference = 'Stop'

$toolsDir = "$(Split-Path -parent $MyInvocation.MyCommand.Definition)"

$packageArgs = @{
    packageName    = $env:ChocolateyPackageName
    unzipLocation  = $toolsDir

    url64          = 'https://github.com/j178/prek/releases/download/v0.6.2/prek-x86_64-pc-windows-msvc.zip'
    checksum64     = '6e3af1e13c9388a3de8fa1caf5bc2a23dbe4a3f8aa8089c2a492ab21d1a47a1f'
    checksumType64 = 'SHA256'
}

Install-ChocolateyZipPackage @packageArgs
