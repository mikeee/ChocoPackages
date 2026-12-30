$ErrorActionPreference = 'Stop'

$packageArgs = @{
    packageName    = $env:ChocolateyPackageName
    fileType       = 'EXE'
    url            = 'https://www.hdtune.com/files/hdtune_255.exe'
    checksum       = '4256abb5b5583aeb5c61937415555657a5ae3b76fcc59657edfcb3bce792f958'
    checksumType   = 'SHA256'
    silentArgs     = '/VERYSILENT /SUPPRESSMSGBOXES /NORESTART /SP-'
    validExitCodes = @(0)
}

Install-ChocolateyPackage @packageArgs
