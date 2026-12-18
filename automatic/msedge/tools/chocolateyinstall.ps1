$ErrorActionPreference = 'Stop';

$packageArgs = @{
  packageName    = 'msedge'
  unzipLocation  = "$(Split-Path -parent $MyInvocation.MyCommand.Definition)"
  fileType       = 'msi'
  url            = 'https://msedge.sf.dl.delivery.mp.microsoft.com/filestreamingservice/files/9a92654b-261b-46cc-a0a1-3f7168bdf49e/MicrosoftEdgeEnterpriseX64.msi'
  silentArgs     = '/quiet /norestart'
  validExitCodes = @(0)
  softwareName   = 'edge*'
  checksum       = '72E4456828BF437F9976329FE8FD05D3C9B34F0F528F471DC12C4118827902D5'
  checksumType   = 'sha256'
}

Install-ChocolateyPackage @packageArgs
