$ErrorActionPreference = 'Stop'

[array]$key = Get-UninstallRegistryKey -SoftwareName 'HitmanPro.Alert*'

if ($key.Count -eq 0) {
    Write-Warning "$env:ChocolateyPackageName has already been uninstalled by other means."
} elseif ($key.Count -gt 1) {
    throw "Found $($key.Count) HitmanPro.Alert installations: $($key.DisplayName -join ', ')"
} else {
    $packageArgs = @{
        packageName    = $env:ChocolateyPackageName
        fileType       = 'EXE'
        file           = $key[0].UninstallString -replace '^"?(.+?\.exe).*$', '$1'
        silentArgs     = '/uninstall /quiet'
        validExitCodes = @(0)
    }

    Uninstall-ChocolateyPackage @packageArgs
}
