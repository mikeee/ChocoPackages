$ErrorActionPreference = 'Stop'

$toolsDir = "$(Split-Path -parent $MyInvocation.MyCommand.Definition)"

$packageArgs = @{
    packageName    = $env:ChocolateyPackageName
    unzipLocation  = $toolsDir

    url            = 'https://builds.zigtools.org/zls-x86-windows-0.17.1.zip'
    checksum       = '929f49481569ad027f1e169d789340fdbed339fadd6ef9401729d43aad6b6f02'
    checksumType   = 'SHA256'
    url64          = 'https://builds.zigtools.org/zls-x86_64-windows-0.17.1.zip'
    checksum64     = '4944ca5a49d77f9728ed3e30eb052e91e102daab4f70c8a2399e12fabe86533f'
    checksumType64 = 'SHA256'
}

Install-ChocolateyZipPackage @packageArgs
