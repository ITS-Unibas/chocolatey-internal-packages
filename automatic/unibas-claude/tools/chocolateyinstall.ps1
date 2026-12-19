$ErrorActionPreference = 'Stop';

$packageName = 'unibas-claude'
$toolsDir = "$(Split-Path -parent $MyInvocation.MyCommand.Definition)"
$installerPath = Join-Path $toolsDir "Claude.msix"

$packageArgs = @{
  packageName    = $packageName
  fileType       = 'MSIX'
  url            = 'https://downloads.claude.ai/releases/win32/x64/19.39161.4/Claude-bdcc341237f0c18e7a65968e2f60a781969860d6.msix'
  silentArgs     = "-Online -PackagePath '$($installerPath)' -SkipLicense -Regions 'all'"
  validExitCodes = @(0)
  softwareName   = 'Claude*'
  checksum       = '194a1ee75f8b8db88c1eb71388bf1d9b214a237cb70d865dff650c440452dedc'
  checksumType   = 'sha256'
}

Install-ChocolateyPackage @packageArgs
