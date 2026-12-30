function Get-RemoteFileRelease([string] $Url) {
    $file = Join-Path $env:TEMP "$([guid]::NewGuid()).exe"
    try {
        Invoke-WebRequest -Uri $Url -OutFile $file -UseBasicParsing

        $signature = Get-AuthenticodeSignature $file
        if ($signature.Status -ne 'Valid') { throw "Signature of $Url is $($signature.Status)" }

        $info = (Get-Item $file).VersionInfo
        @{
            Version  = '{0}.{1}.{2}.{3}' -f $info.FileMajorPart, $info.FileMinorPart, $info.FileBuildPart, $info.FilePrivatePart
            Checksum = (Get-FileHash $file -Algorithm SHA256).Hash
        }
    } finally {
        Remove-Item $file -ErrorAction SilentlyContinue
    }
}
