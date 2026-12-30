$root = Join-Path "$(Split-Path -Parent $MyInvocation.MyCommand.Definition)" "install"
$packageArgs = @{
	packageName   = $env:ChocolateyPackageName
	unzipLocation = $root
	fileType      = 'msi'
	url           = 'https://golang.org/dl/go1.26.12.windows-386.msi'
	checksum      = 'd1da1e5e580d672564ef23e167568b15697322ff5485904de0248289157c7ee7'
	checksumType  = 'SHA256'
	url64         = 'https://golang.org/dl/go1.26.12.windows-amd64.msi'
	checksum64    = '032073f27c781473b80f07b37301959e7d92545ae784437f555329383072dcc7'
	checksumType64= 'SHA256'

	silentArgs    = '/qn /norestart'
	validExitCodes= @(0, 3010, 1641)

}

New-Item -ItemType Directory -Force -Path $root | Out-Null
Install-ChocolateyPackage @packageArgs
