$ErrorActionPreference = 'Stop';

$toolsDir = "$(Split-Path -parent $MyInvocation.MyCommand.Definition)"

$packageArgs = @{
  packageName    = 'unibas-mobaxterm'
  url            = 'https://download.mobatek.net/2672026112783353/MobaXterm_Installer_v26.7.zip'
  unzipLocation  = $toolsDir
  softwareName   = 'unibas-mobaxterm*'
  checksum       = '4e61a2b7950364fd7bc081d9838b57e820fdd5b21ad5a69ef5a1d8bb59dbabfc'
  checksumType   = 'sha256' 
}

Install-ChocolateyZipPackage @packageArgs
