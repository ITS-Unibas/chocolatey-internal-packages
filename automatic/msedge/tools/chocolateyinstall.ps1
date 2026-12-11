$ErrorActionPreference = 'Stop';

$packageArgs = @{
  packageName    = 'msedge'
  unzipLocation  = "$(Split-Path -parent $MyInvocation.MyCommand.Definition)"
  fileType       = 'msi'
  url            = 'https://msedge.sf.dl.delivery.mp.microsoft.com/filestreamingservice/files/9f23c1fb-a743-4cb6-b882-100a949c53ab/MicrosoftEdgeEnterpriseX64.msi'
  silentArgs     = '/quiet /norestart'
  validExitCodes = @(0)
  softwareName   = 'edge*'
  checksum       = '9C8BFC0A2B32EB8843732D334FAE4DE72FB6801B5E0F8D45461D4A6244A2AB9C'
  checksumType   = 'sha256'
}

Install-ChocolateyPackage @packageArgs
