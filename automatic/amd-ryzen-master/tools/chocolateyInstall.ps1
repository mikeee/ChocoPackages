$ErrorActionPreference = 'Stop'

$packageArgs = @{
    packageName    = $env:ChocolateyPackageName
    url            = 'https://drivers.amd.com/drivers/amd_ryzen_master_3.1.2.5621.exe'
    checksum       = 'D77E40677C81E4492A60D05B945B4C87BBCA4D268FC7D89A8C040C2B139FED4A'
    checksumType   = 'SHA256'
    fileType       = 'EXE'
    silentArgs     = '/S /v/qn'
    validExitCodes = @(0)
    options        = @{ Headers = @{ Referer = 'https://www.amd.com/' } }
}

Install-ChocolateyPackage @packageArgs
