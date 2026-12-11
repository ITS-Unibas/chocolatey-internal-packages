$ErrorActionPreference = 'Stop'

$toolsDir = Split-Path $MyInvocation.MyCommand.Definition
  
$packageArgs = @{
  packageName   = 'unibas-rdm'
  softwareName  = 'remote desktop manager*'
  fileType      = 'EXE'
  silentArgs    = '/S'
  validExitCodes= @(0)
  url           = 'https://cdn.devolutions.net/download/Setup.RemoteDesktopManager.2027.1.6.0.exe'
  checksum      = '8AB05594CF0E17501F739F4DAAF245761D8ADD2D51C41AA13A2619C03C7B4B35'
  checksumType  = 'sha256'
}
 
Install-ChocolateyPackage @packageArgs
