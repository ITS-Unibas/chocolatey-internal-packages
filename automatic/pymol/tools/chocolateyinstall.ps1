$ErrorActionPreference = 'Stop';

$packageName = 'pymol'
$url = 'https://storage.googleapis.com/pymol-storage/installers/PyMOL-3.2.0-Windows-x86_64.exe'

$packageArgs = @{
  packageName    = $packageName
  url            = $url
  softwareName   = 'PyMOL*'
  fileType       = 'exe'
  checksum       = 'c8895c07e996a42a66cd2e2f0b33d91f0c70abf5d4fa556bb100cfb7ea80156e'
  checksumType   = 'sha256' 
  silentArgs     = "/S /InstallationType=AllUsers"
}

Install-ChocolateyPackage @packageArgs
