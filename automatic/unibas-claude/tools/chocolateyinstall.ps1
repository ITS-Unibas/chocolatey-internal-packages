$ErrorActionPreference = 'Stop';

$packageName = 'unibas-claude'
$toolsDir = "$(Split-Path -parent $MyInvocation.MyCommand.Definition)"
$installerPath = Join-Path $toolsDir "Claude.msix"

$packageArgs = @{
  packageName    = $packageName
  fileType       = 'MSIX'
  url            = 'https://downloads.claude.ai/releases/win32/x64/19.39161.1/Claude-9ab2d3fb0dee39a67278fb51fcc4e138527c5d7f.msix'
  silentArgs     = "-Online -PackagePath '$($installerPath)' -SkipLicense -Regions 'all'"
  validExitCodes = @(0)
  softwareName   = 'Claude*'
  checksum       = '57c4a0e1ea66a8799ee028935b9b68cbb615165c48985a56844726634dfa4054'
  checksumType   = 'sha256'
}

Install-ChocolateyPackage @packageArgs
