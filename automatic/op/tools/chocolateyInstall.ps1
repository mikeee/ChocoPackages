$ErrorActionPreference = 'Stop'

$toolsDir = "$(Split-Path -parent $MyInvocation.MyCommand.Definition)"

$packageArgs = @{
    packageName    = $env:ChocolateyPackageName
    unzipLocation  = $toolsDir
    url            = 'https://cache.agilebits.com/dist/1P/op2/pkg/v2.43.0/op_windows_386_v2.43.0.zip'
    url64          = 'https://cache.agilebits.com/dist/1P/op2/pkg/v2.43.0/op_windows_amd64_v2.43.0.zip'

    checksum       = 'e72aaab16266772454669dc8762e9d17841aa30d10470803bcbb95631c0156b2'
    checksumType   = 'SHA256'
    checksum64     = 'f78e23d281b818f10420cc8380a0e8991f51e746f8e06e1f992ef9b296abc12b'
    checksumType64 = 'SHA256'
}

Install-ChocolateyZipPackage @packageArgs

