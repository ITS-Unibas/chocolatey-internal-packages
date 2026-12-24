$ErrorActionPreference = 'Stop'

$toolsDir = Split-Path $MyInvocation.MyCommand.Definition
  
$packageArgs = @{
  packageName   = 'unibas-rdm'
  softwareName  = 'remote desktop manager*'
  fileType      = 'EXE'
  silentArgs    = '/S'
  validExitCodes= @(0)
  url           = 'https://cdn.devolutions.net/download/Setup.RemoteDesktopManager.2027.1.9.0.exe'
  checksum      = '4C6199076BCA37B53F33E43FD4FFA4525EFF62A0AF15BF490F6BBFD920F0231E'
  checksumType  = 'sha256'
}
 
Install-ChocolateyPackage @packageArgs
