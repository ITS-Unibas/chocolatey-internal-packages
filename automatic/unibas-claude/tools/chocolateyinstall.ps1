$ErrorActionPreference = 'Stop';

$packageName = 'unibas-claude'
$toolsDir = "$(Split-Path -parent $MyInvocation.MyCommand.Definition)"
$installerPath = Join-Path $toolsDir "Claude.msix"

$packageArgs = @{
  packageName    = $packageName
  fileType       = 'MSIX'
  url            = 'https://downloads.claude.ai/releases/win32/x64/19.9903.1/Claude-f254c3e77c997354f53c20415f7be138de1bcb8e.msix'
  silentArgs     = "-Online -PackagePath '$($installerPath)' -SkipLicense -Regions 'all'"
  validExitCodes = @(0)
  softwareName   = 'Claude*'
  checksum       = '1c26aae7be4d923febf435c3cac2a4840eb3f76b621c547444b3496b945de6f1'
  checksumType   = 'sha256'
}

Install-ChocolateyPackage @packageArgs
