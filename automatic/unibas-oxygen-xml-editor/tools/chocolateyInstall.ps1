$ErrorActionPreference = 'Stop';

$packageName = 'unibas-oxygen-xml-editor'

$packageArgs = @{
  packageName    = $packageName
  fileType       = 'EXE'
  url            = 'https://mirror.oxygenxml.com/InstData/Editor/Windows64/VM/oxygen-64bit-openjdk.exe'
  silentArgs     = "/silent /install"
  validExitCodes = @(0)
  softwareName   = 'unibas-oxygen-xml-editor*'
  checksum       = 'fc3bc7288fbfa6d49534c7ae72f58e6032288423cb90a13498ebdacaa0cd78f9'
  checksumType   = 'sha256'
}

Install-ChocolateyPackage @packageArgs
