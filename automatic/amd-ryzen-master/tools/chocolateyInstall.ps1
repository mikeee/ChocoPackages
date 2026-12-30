$ErrorActionPreference = 'Stop'

$packageArgs = @{
    packageName    = $env:ChocolateyPackageName
    url            = 'https://download.amd.com/Desktop/amd-ryzen-master-2-14-1-3286.exe'
    checksum       = ''
    checksumType   = 'SHA256'
    fileType       = 'EXE'
    silentArgs     = '/S /v/qn'
    validExitCodes = @(0)
    options        = @{ Headers = @{ Referer = 'https://www.amd.com/' } }
}

Install-ChocolateyPackage @packageArgs
