$ErrorActionPreference = 'Stop'

$programs = [Environment]::GetFolderPath('Programs')
Remove-Item (Join-Path $programs 'hitmanpro.lnk') -ErrorAction SilentlyContinue
