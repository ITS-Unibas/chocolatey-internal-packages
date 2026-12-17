$ErrorActionPreference = 'Stop';

$packageName = 'unibas-cryptomator'
$toolsDir = Split-Path $MyInvocation.MyCommand.Definition

$packageArgs = @{
  packageName    = $packageName
  fileType       = 'MSI'
  url            = 'https://github.com/cryptomator/cryptomator/releases/download/1.20.0/Cryptomator-1.20.0-x64.msi'
  silentArgs     = '/qn /norestart'
  validExitCodes = @(0) 
  softwareName   = 'Cryptomator'
  checksum       = 'ba16356a130b16308febcb1cc359a9715bd75259dd9d6d1555f30ab1b0c6686b'
  checksumType   = 'sha256'
}

Install-ChocolateyPackage @packageArgs
