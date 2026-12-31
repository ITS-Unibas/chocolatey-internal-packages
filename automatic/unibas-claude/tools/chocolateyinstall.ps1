$ErrorActionPreference = 'Stop';

$packageName = 'unibas-claude'
$toolsDir = "$(Split-Path -parent $MyInvocation.MyCommand.Definition)"
$installerPath = Join-Path $toolsDir "Claude.msix"

$packageArgs = @{
  packageName    = $packageName
  fileType       = 'MSIX'
  url            = 'https://downloads.claude.ai/releases/win32/x64/20.12914.0/Claude-c0a659259ee1fa5e00247be63d1a97ab0588ab31.msix'
  silentArgs     = "-Online -PackagePath '$($installerPath)' -SkipLicense -Regions 'all'"
  validExitCodes = @(0)
  softwareName   = 'Claude*'
  checksum       = 'f92221bcb4a8caa5486ef46f45bcb6f1f2ddbe69d194074d80f08f4d16f8bac7'
  checksumType   = 'sha256'
}

Install-ChocolateyPackage @packageArgs
