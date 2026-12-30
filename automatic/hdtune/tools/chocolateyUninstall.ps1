$ErrorActionPreference = 'Stop'

$programFiles = if (${env:ProgramFiles(x86)}) { ${env:ProgramFiles(x86)} } else { $env:ProgramFiles }
$uninstaller = Join-Path $programFiles 'HD Tune\unins000.exe'

if (Test-Path $uninstaller) {
    $packageArgs = @{
        packageName    = $env:ChocolateyPackageName
        fileType       = 'EXE'
        file           = $uninstaller
        silentArgs     = '/VERYSILENT /SUPPRESSMSGBOXES /NORESTART /SP-'
        validExitCodes = @(0)
    }

    Uninstall-ChocolateyPackage @packageArgs
} else {
    Write-Warning "$env:ChocolateyPackageName has already been uninstalled by other means."
}
