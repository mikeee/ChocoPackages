$ErrorActionPreference = 'Stop'

$packageArgs = @{
    packageName    = $env:ChocolateyPackageName
    fileType       = 'EXE'
    url            = 'https://dl.surfright.nl/hmpalert3.exe'
    checksum       = 'E5216CD354A97F4B9FA76A6FB1BD1F994BADAAC5AC3CCBE1E67FE0B886A099EF'
    checksumType   = 'SHA256'
    silentArgs     = '/install /quiet'
    validExitCodes = @(0)
}

Install-ChocolateyPackage @packageArgs
