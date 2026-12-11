$package = 'AdobeAIR'

$params = @{
    packageName  = $package;
    fileType     = 'exe';
    silentArgs   = '-silent -eulaAccepted';
    url          = 'https://airsdk.wxlift.com/assets/downloads/51.5.1.2/AdobeAIR.exe'
    checksum     = '447b30c6ef3328c32be231832fd3ba170fe44648aa2bab4c671922dd9debf07c'
    checksumType = 'SHA256'
}

Install-ChocolateyPackage @params
