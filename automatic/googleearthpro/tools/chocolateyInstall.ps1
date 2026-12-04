$ErrorActionPreference = 'Stop'

$packageArgs = @{
    packageName   = $env:ChocolateyPackageName
    url           = 'https://dl.google.com/dl/earth/client/advanced/current/googleearthprowin-7.3.7.exe'
    checksum      = '6f616738d0847697231abcb984c886a0a1e64482460a573a76d62f5a674d5110'
    checksumType  = 'sha256'
    url64         = 'https://dl.google.com/dl/earth/client/advanced/current/googleearthprowin-7.3.7-x64.exe'
    checksum64    = '0897d627818311981934d72aeef6e1a21b7d267a40e1f3919f27c6de817fd5fd'
    checksumType64= 'sha256'
    fileType      = 'EXE'
    silentArgs    = 'OMAHA=1'
    validExitCodes = @(0)
}

Install-ChocolateyPackage @packageArgs
