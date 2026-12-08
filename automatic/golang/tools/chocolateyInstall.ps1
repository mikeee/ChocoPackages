$root = Join-Path "$(Split-Path -Parent $MyInvocation.MyCommand.Definition)" "install"
$packageArgs = @{
	packageName   = $env:ChocolateyPackageName
	unzipLocation = $root
	fileType      = 'msi'
	url           = 'https://golang.org/dl/go1.27.5.windows-386.msi'
	checksum      = 'dda2cb6cf4ff42c9e6a342731a67871e0056619439c450577cb3f9c14fc5a0ec'
	checksumType  = 'SHA256'
	url64         = 'https://golang.org/dl/go1.27.5.windows-amd64.msi'
	checksum64    = 'aa4ca18ae9a33bf7b2ef598cd761df627b8b20f1eca38b9e45ea57e65fd3d164'
	checksumType64= 'SHA256'

	silentArgs    = '/qn /norestart'
	validExitCodes= @(0, 3010, 1641)

}

New-Item -ItemType Directory -Force -Path $root | Out-Null
Install-ChocolateyPackage @packageArgs
