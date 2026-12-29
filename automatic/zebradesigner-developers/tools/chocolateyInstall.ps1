$ErrorActionPreference = 'Stop';

$toolsDir = Split-Path -Parent $MyInvocation.MyCommand.Definition

$zipArgs = @{
    packageName   = $env:ChocolateyPackageName
    url           = 'https://www.zebra.com/content/dam/support-dam/en/application/unrestricted/0001/zebradesigner3-developers-33097.zip'
    checksum 	  = '17a5da83d136c05e5a113bfe7a086806fb8307f48460d1984857e5430804cd5d'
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
