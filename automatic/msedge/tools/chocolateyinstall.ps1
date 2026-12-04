$ErrorActionPreference = 'Stop';

$packageArgs = @{
  packageName    = 'msedge'
  unzipLocation  = "$(Split-Path -parent $MyInvocation.MyCommand.Definition)"
  fileType       = 'msi'
  url            = 'https://msedge.sf.dl.delivery.mp.microsoft.com/filestreamingservice/files/c59768fe-8477-4787-8fcb-db3a04d957d3/MicrosoftEdgeEnterpriseX64.msi'
  silentArgs     = '/quiet /norestart'
  validExitCodes = @(0)
  softwareName   = 'edge*'
  checksum       = 'E6F4CBA7A03701B795195FC4B8B95FC9658F71CF421E1B01580DD6ABE609C09E'
  checksumType   = 'sha256'
}

Install-ChocolateyPackage @packageArgs
