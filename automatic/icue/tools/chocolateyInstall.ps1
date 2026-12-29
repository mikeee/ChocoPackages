$ErrorActionPreference = 'Stop'

# The iCUE installer uses XAML Islands, which need Windows 10 1903; it crashes on older builds.
$minimumBuild = 18362
$osVersion = [Environment]::OSVersion.Version
if ($osVersion -lt [version]"10.0.$minimumBuild") {
  throw "iCUE requires Windows 10 version 1903 (build $minimumBuild) or later. This system is running $osVersion."
}

$packageArgs = @{
  packageName   = $env:ChocolateyPackageName
  fileType      = 'EXE'
  url           = 'https://www3.corsair.com/software/CUE_V5/public/modules/windows/installer/Install%20iCUE.exe'
  checksum      = '7ECEFE7BADD2B80D33DCE7A82D8ABC4CAF2404793F17C472B6D06A7CEF8145B4'
  checksumType  = 'SHA256'

  softwareName  = 'icue*'

  silentArgs    = "--quiet"
  validExitCodes= @(0)
}

Install-ChocolateyPackage @packageArgs
