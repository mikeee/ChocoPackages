function Get-MsiAfterburnerDownloadUrl {
    # Guru3D's download page sits behind an interactive Cloudflare challenge, so resolve the
    # latest stable release from the published winget manifests instead.
    [Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor
        [Net.SecurityProtocolType]::Tls12

    $manifestPath = 'manifests/g/Guru3D/Afterburner'
    $headers = @{ 'User-Agent' = 'chocolatey-au' }
    if ($Env:github_api_key) {
        # Unauthenticated API calls are rate limited per IP, which shared CI runners exhaust quickly.
        $headers['Authorization'] = "Bearer $Env:github_api_key"
    }

    $entries = Invoke-RestMethod -Uri "https://api.github.com/repos/microsoft/winget-pkgs/contents/$manifestPath" `
        -Headers $headers -UseBasicParsing
    $latest = $entries |
        Where-Object { $_.type -eq 'dir' -and $_.name -match '^\d+(\.\d+)+$' } |
        Sort-Object { [version]$_.name } |
        Select-Object -Last 1 -ExpandProperty name
    if (-not $latest) {
        throw 'No stable MSI Afterburner version found in winget-pkgs'
    }

    $manifestUrl = "https://raw.githubusercontent.com/microsoft/winget-pkgs/master/$manifestPath/$latest/Guru3D.Afterburner.installer.yaml"
    $manifest = [string](Invoke-RestMethod -Uri $manifestUrl -UseBasicParsing)
    $urlMatch = [regex]::Match($manifest, '(?m)^[\s-]*InstallerUrl:\s*[''"]?(https://[^\s''"]+\.zip)')
    $hashMatch = [regex]::Match($manifest, '(?m)^[\s-]*InstallerSha256:\s*[''"]?([0-9A-Fa-f]{64})')
    $dateMatch = [regex]::Match($manifest, '(?m)^[\s-]*ReleaseDate:\s*[''"]?\d{2}(\d{2})-(\d{2})-(\d{2})')
    if (-not $urlMatch.Success -or -not $hashMatch.Success -or -not $dateMatch.Success) {
        throw "Installer URL, checksum or release date not found in the winget manifest for $latest"
    }

    return @{
        URL      = $urlMatch.Groups[1].Value.Replace('[', '%5B').Replace(']', '%5D')
        Checksum = $hashMatch.Groups[1].Value.ToUpperInvariant()
        Version  = '{0}.{1}{2}{3}' -f $latest, $dateMatch.Groups[1].Value, $dateMatch.Groups[2].Value, $dateMatch.Groups[3].Value
    }
}
