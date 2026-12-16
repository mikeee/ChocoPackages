$package = 'AdobeAIR'

$params = @{
    packageName  = $package;
    fileType     = 'exe';
    silentArgs   = '-silent -eulaAccepted';
    url          = 'https://airsdk.wxlift.com/assets/downloads/51.5.1.3/AdobeAIR.exe'
    checksum     = '97486d2bfc61d6b366fa89656c79eed8efebe31ade14d77d86c0dab0cc0b85a6'
    checksumType = 'SHA256'
}

Install-ChocolateyPackage @params
