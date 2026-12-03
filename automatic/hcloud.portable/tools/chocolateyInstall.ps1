$ErrorActionPreference = 'Stop'

$toolsDir = "$(Split-Path -parent $MyInvocation.MyCommand.Definition)"

$packageArgs = @{
    packageName    = $env:ChocolateyPackageName
    unzipLocation  = $toolsDir
    url            = 'https://github.com/hetznercloud/cli/releases/download/v1.72.1/hcloud-windows-386.zip'
    url64          = 'https://github.com/hetznercloud/cli/releases/download/v1.72.1/hcloud-windows-amd64.zip'

    checksum       = 'a649c0ca229814bbeed7c66e39b9ffa5dbaecc4e2b5b0df6b30279bf811991f8'
    checksumType   = 'SHA256'
    checksum64     = '6d8ab5474134b73fff705bdca1dff0da1a3c900f0dd6d5184a90ac64cc5549a6'
    checksumType64 = 'SHA256'
}

Install-ChocolateyZipPackage @packageArgs
