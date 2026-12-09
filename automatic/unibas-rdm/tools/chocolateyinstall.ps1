$ErrorActionPreference = 'Stop'

$toolsDir = Split-Path $MyInvocation.MyCommand.Definition
  
$packageArgs = @{
  packageName   = 'unibas-rdm'
  softwareName  = 'remote desktop manager*'
  fileType      = 'EXE'
  silentArgs    = '/S'
  validExitCodes= @(0)
  url           = 'https://cdn.devolutions.net/download/Setup.RemoteDesktopManager.2027.1.5.0.exe'
  checksum      = '5A7B753914A356E7A36BAF4A84DF61562F36E7D080B1EA27F560C5A5118B5BB6'
  checksumType  = 'sha256'
}
 
Install-ChocolateyPackage @packageArgs
