$ErrorActionPreference = 'Stop'

$packageArgs = @{
    packageName    = $env:ChocolateyPackageName
    url            = 'https://releases.bootstrapstudio.io/9.0.2/Bootstrap%20Studio%20-%20Setup.exe'
    checksum       = '93d1f695be7edea69eecdf414467a173dc0a31ab3a09703a99e9a80bd9d679ad'
    checksumType   = 'SHA256'
    fileType       = 'EXE'
    silentArgs     = '/S'
    validExitCodes = @(0)
}

Install-ChocolateyPackage @packageArgs
