$ErrorActionPreference = 'Stop';

$toolsDir = Split-Path -Parent $MyInvocation.MyCommand.Definition

$zipArgs = @{
    packageName   = $env:ChocolateyPackageName
    url           = 'https://www.zebra.com/content/dam/support-dam/en/application/unrestricted/0001/zebradesigner3-330104.zip'
    checksum 	  = '670d6160babccda409001cb2f963ce8d9c7f5a7d4903a462278bd7576fad8f69'
    checksumType  = 'SHA256'
    unzipLocation = $toolsDir
}

Install-ChocolateyZipPackage @zipArgs

$installers = @(Get-ChildItem -Path $toolsDir -Filter 'zebradesigner*.exe' -Recurse)
if ($installers.Count -ne 1) {
    throw "Archive contained $($installers.Count) matching installers; expected exactly one"
}

$installArgs = @{
    packageName    = $env:ChocolateyPackageName
    file           = $installers[0].FullName
    fileType       = 'EXE'
    silentArgs     = 'ICONDESKTOP=FALSE /s'
    validExitCodes = @(0)
}

Install-ChocolateyInstallPackage @installArgs

# Remove the extracted installer to save space and keep Chocolatey from creating a shim for it.
Remove-Item $installers[0].FullName -Force -ErrorAction SilentlyContinue
