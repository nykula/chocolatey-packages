$ErrorActionPreference = 'Stop'

$packageName = 'poedit'
$url         = 'https://download.poedit.com/Poedit-3.10-setup.exe'
$checksum    = 'bc14cbb57eecaedd358fb61efc6464ab9f54b9e63a745c4b6cddce605e2b4e5a'

$packageArgs = @{
  packageName    = $packageName
  url            = $url
  url64bit       = $url
  checksum       = $checksum
  checksum64     = $checksum
  checksumType   = 'sha256'
  checksumType64 = 'sha256'
  fileType       = 'exe'
  silentArgs     = '/verysilent /norestart'
  validExitCodes = @(0)
}
Confirm-Win10
Install-ChocolateyPackage @packageArgs
