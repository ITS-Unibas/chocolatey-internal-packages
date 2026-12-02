$ErrorActionPreference = 'Stop';

$packageName = 'unibas-claude'
$toolsDir = "$(Split-Path -parent $MyInvocation.MyCommand.Definition)"
$installerPath = Join-Path $toolsDir "Claude.msix"

$packageArgs = @{
  packageName    = $packageName
  fileType       = 'MSIX'
  url            = 'https://downloads.claude.ai/releases/win32/x64/6.28899.6/Claude-2f5fc59b2d1c672dd9dced86720c50f48cca0cf9.msix'
  silentArgs     = "-Online -PackagePath '$($installerPath)' -SkipLicense -Regions 'all'"
  validExitCodes = @(0)
  softwareName   = 'Claude*'
  checksum       = 'd95045a5354f2058fc380b5f1400ad3b66c841692644cb4c0c70ca3d4b6ccd5a'
  checksumType   = 'sha256'
}

Install-ChocolateyPackage @packageArgs
