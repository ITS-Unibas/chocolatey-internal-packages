$ErrorActionPreference = 'Stop'

$toolsDir = Split-Path $MyInvocation.MyCommand.Definition
  
$packageArgs = @{
  packageName   = 'unibas-rdm'
  softwareName  = 'remote desktop manager*'
  fileType      = 'EXE'
  silentArgs    = '/S'
  validExitCodes= @(0)
  url           = 'https://cdn.devolutions.net/download/Setup.RemoteDesktopManager.2027.1.8.0.exe'
  checksum      = 'BAB155EE886EFB09EA3C72269B80CCD32F93703CB92105DBA7C178BAD04FD1D1'
  checksumType  = 'sha256'
}
 
Install-ChocolateyPackage @packageArgs
