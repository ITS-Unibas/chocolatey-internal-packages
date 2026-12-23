$ErrorActionPreference = 'Stop';

$packageName = 'unibas-claude'
$toolsDir = "$(Split-Path -parent $MyInvocation.MyCommand.Definition)"
$installerPath = Join-Path $toolsDir "Claude.msix"

$packageArgs = @{
  packageName    = $packageName
  fileType       = 'MSIX'
  url            = 'https://downloads.claude.ai/releases/win32/x64/19.56994.1/Claude-2725f49e33ce3f892f8eaae5d66e86c1209260b5.msix'
  silentArgs     = "-Online -PackagePath '$($installerPath)' -SkipLicense -Regions 'all'"
  validExitCodes = @(0)
  softwareName   = 'Claude*'
  checksum       = '4a0068ff83d22f45d163aa0de7bc9213534926faab608f6babd741fc58641781'
  checksumType   = 'sha256'
}

Install-ChocolateyPackage @packageArgs
