$ErrorActionPreference = 'Stop'

$toolsDir = "$(Split-Path -parent $MyInvocation.MyCommand.Definition)"

$packageArgs = @{
    packageName    = $env:ChocolateyPackageName
    unzipLocation  = $toolsDir
    url            = 'https://cache.agilebits.com/dist/1P/op2/pkg/v2.44.0/op_windows_386_v2.44.0.zip'
    url64          = 'https://cache.agilebits.com/dist/1P/op2/pkg/v2.44.0/op_windows_amd64_v2.44.0.zip'

    checksum       = '7842b4c03275efece033e8c770c883be8a414fe8fefbc913187e349eb04987cc'
    checksumType   = 'SHA256'
    checksum64     = 'cde9dc31e5f0807b1190b852f6c3a82856d2fdbc439637440dc4883c8a598aa3'
    checksumType64 = 'SHA256'
}

Install-ChocolateyZipPackage @packageArgs

