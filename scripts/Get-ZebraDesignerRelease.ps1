function Get-ZebraDesignerRelease {
    <#
    .SYNOPSIS
        Returns the latest ZebraDesigner 3 download URL and package version.
    .PARAMETER Page
        Name of the product's page under zebra.com's printer software downloads.
    .PARAMETER FilePrefix
        Installer file name up to the build number, e.g. 'zebradesigner3-'.
    #>
    param(
        [Parameter(Mandatory = $true)][string] $Page,
        [Parameter(Mandatory = $true)][string] $FilePrefix
    )

    # The download page fills its file list from this endpoint.
    $pagePath = "/content/zebra1/us/en/support-downloads/software/printer-software/$Page"
    $request = @{
        Uri             = "https://www.zebra.com/content/servlet/supportdownload/downloadsearch?pagePath=$pagePath"
        Headers         = @{ Accept = 'application/json' }
        UseBasicParsing = $true
    }

    # Zebra's site intermittently refuses requests from CI runners with a 406.
    $attempts = 3
    for ($attempt = 1; $attempt -le $attempts; $attempt++) {
        try {
            $response = Invoke-WebRequest @request
            break
        } catch {
            if ([int]$_.Exception.Response.StatusCode -ne 406) { throw }
            if ($attempt -eq $attempts) {
                # update_all.ps1 lists this message in IgnoreOn.
                throw "Zebra refused the request (406) $attempts times"
            }
            Start-Sleep -Seconds 20
        }
    }

    # File names hold the version without dots: 330104 is 3.3.0.104 and 33097 is 3.3.0.97.
    $pattern = '"(?<path>/content/dam/[^"?]*/' + [regex]::Escape($FilePrefix) +
        '(?<major>\d)(?<minor>\d)(?<patch>\d)(?<build>\d{1,3})\.zip)"'
    $latest = [regex]::Matches($response.Content, $pattern) | ForEach-Object {
        $groups = $_.Groups
        # Pad the build so versions keep sorting after the already published 3.322649.x.
        $number = '{0}{1}{2}{3:000}' -f $groups['major'].Value, $groups['minor'].Value,
            $groups['patch'].Value, [int]$groups['build'].Value
        [pscustomobject]@{
            URL     = 'https://www.zebra.com' + $groups['path'].Value
            Version = [version]('{0}.{1}' -f $groups['major'].Value, $number)
        }
    } | Sort-Object Version | Select-Object -Last 1

    if (-not $latest) {
        throw "No '$FilePrefix' download found for $Page"
    }

    return @{
        URL     = $latest.URL
        Version = $latest.Version.ToString()
    }
}
