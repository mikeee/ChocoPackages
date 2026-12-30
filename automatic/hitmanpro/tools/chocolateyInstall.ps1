$ErrorActionPreference = 'Stop'

$toolsDir = Split-Path -Parent $MyInvocation.MyCommand.Definition
$filePath = Join-Path $toolsDir 'hitmanpro.exe'

$packageArgs = @{
    packageName    = $env:ChocolateyPackageName
    fileFullPath   = $filePath
    url            = 'https://dl.surfright.nl/HitmanPro.exe'
    checksum       = '747E5AC38581A5EE8D1DD970A18B3DF0FD87C22924D35A80D85E73B8639EA13A'
    checksumType   = 'SHA256'
    url64bit       = 'https://dl.surfright.nl/HitmanPro_x64.exe'
    checksum64     = '76CF297CFE3F64E872D8994D5BA758A42000F50B70C1F757076D61A67D667BD9'
    checksumType64 = 'SHA256'
}

Get-ChocolateyWebFile @packageArgs
Set-Content -Path "$filePath.gui" -Value $null

$programs = [Environment]::GetFolderPath('Programs')
Install-ChocolateyShortcut -ShortcutFilePath (Join-Path $programs 'hitmanpro.lnk') -TargetPath $filePath
