$ErrorActionPreference = 'Stop';

$packageName = 'unibas-claude'
$toolsDir = "$(Split-Path -parent $MyInvocation.MyCommand.Definition)"
$installerPath = Join-Path $toolsDir "Claude.msix"

$packageArgs = @{
  packageName    = $packageName
  fileType       = 'MSIX'
  url            = 'https://downloads.claude.ai/releases/win32/x64/20.3155.2/Claude-1847149e60d3b83cb48e04053a2fc80581d4eea5.msix'
  silentArgs     = "-Online -PackagePath '$($installerPath)' -SkipLicense -Regions 'all'"
  validExitCodes = @(0)
  softwareName   = 'Claude*'
  checksum       = 'd41b74cd0b93b9f8919d581399c0afe092cf1f8c4299ca28ad8671b994b487d9'
  checksumType   = 'sha256'
}

Install-ChocolateyPackage @packageArgs
