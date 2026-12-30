$ErrorActionPreference = 'Stop';

$packageName = 'unibas-claude'
$toolsDir = "$(Split-Path -parent $MyInvocation.MyCommand.Definition)"
$installerPath = Join-Path $toolsDir "Claude.msix"

$packageArgs = @{
  packageName    = $packageName
  fileType       = 'MSIX'
  url            = 'https://downloads.claude.ai/releases/win32/x64/20.10192.0/Claude-35bae62d8dfb7e99f3f7794e6d95be862c94a78d.msix'
  silentArgs     = "-Online -PackagePath '$($installerPath)' -SkipLicense -Regions 'all'"
  validExitCodes = @(0)
  softwareName   = 'Claude*'
  checksum       = '5c738516098106b7ba8baac4f56582f35343ca06ea8044dbf6dff659d232b4c1'
  checksumType   = 'sha256'
}

Install-ChocolateyPackage @packageArgs
