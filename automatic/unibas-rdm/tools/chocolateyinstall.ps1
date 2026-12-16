$ErrorActionPreference = 'Stop'

$toolsDir = Split-Path $MyInvocation.MyCommand.Definition
  
$packageArgs = @{
  packageName   = 'unibas-rdm'
  softwareName  = 'remote desktop manager*'
  fileType      = 'EXE'
  silentArgs    = '/S'
  validExitCodes= @(0)
  url           = 'https://cdn.devolutions.net/download/Setup.RemoteDesktopManager.2027.1.7.0.exe'
  checksum      = '97E628CF99AEB068566FC7BF35F582560632E0AD81AF05FEC80738CC645617A8'
  checksumType  = 'sha256'
}
 
Install-ChocolateyPackage @packageArgs
