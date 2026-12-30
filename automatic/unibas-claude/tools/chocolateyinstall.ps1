$ErrorActionPreference = 'Stop';

$packageName = 'unibas-claude'
$toolsDir = "$(Split-Path -parent $MyInvocation.MyCommand.Definition)"
$installerPath = Join-Path $toolsDir "Claude.msix"

$packageArgs = @{
  packageName    = $packageName
  fileType       = 'MSIX'
  url            = 'https://downloads.claude.ai/releases/win32/x64/20.10192.1/Claude-b81958af7ad0348194b33c2aca8125a96c00cdf9.msix'
  silentArgs     = "-Online -PackagePath '$($installerPath)' -SkipLicense -Regions 'all'"
  validExitCodes = @(0)
  softwareName   = 'Claude*'
  checksum       = '1b29edc9c058b1694e31283b1aef43c3d00dcd07f87cfeb3c3998cc42c4d57db'
  checksumType   = 'sha256'
}

Install-ChocolateyPackage @packageArgs
