$ErrorActionPreference = 'Stop';

$packageArgs = @{
  packageName    = 'msedge'
  unzipLocation  = "$(Split-Path -parent $MyInvocation.MyCommand.Definition)"
  fileType       = 'msi'
  url            = 'https://msedge.sf.dl.delivery.mp.microsoft.com/filestreamingservice/files/ad1ef938-99b0-463b-be82-2374c2cccc55/MicrosoftEdgeEnterpriseX64.msi'
  silentArgs     = '/quiet /norestart'
  validExitCodes = @(0)
  softwareName   = 'edge*'
  checksum       = '6C6096D6B599BC4D1B7B4B7EADC6FF8B727C7B3F31F2C01FE153E4467B9DF261'
  checksumType   = 'sha256'
}

Install-ChocolateyPackage @packageArgs
