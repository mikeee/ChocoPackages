$ErrorActionPreference = 'Stop'

$packageArgs = @{
    packageName    = $env:ChocolateyPackageName
    url            = 'https://releases.bootstrapstudio.io/9.0.3/Bootstrap%20Studio%20-%20Setup.exe'
    checksum       = 'dbb56912850953404b492b969da8579a97f03f27058d12db5cb67c83bb3d20d0'
    checksumType   = 'SHA256'
    fileType       = 'EXE'
    silentArgs     = '/S'
    validExitCodes = @(0)
}

Install-ChocolateyPackage @packageArgs
