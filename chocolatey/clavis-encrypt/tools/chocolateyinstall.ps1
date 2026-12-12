$ErrorActionPreference = 'Stop'

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'exe'
  url64bit       = 'https://github.com/clavisenc/FileEncryptionApp-updates/releases/download/v3.18.3/Clavis-Setup.exe'
  checksum64     = '58dd966921118b860fdc37cdd49df5fa98fdac16903ff5e6a1f9ac5c090d283f'
  checksumType64 = 'sha256'
  softwareName   = 'Clavis Encrypt*'
  silentArgs     = '/quiet /norestart'
  validExitCodes = @(0, 3010, 1641)
}

Install-ChocolateyPackage @packageArgs
