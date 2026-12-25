$ErrorActionPreference = 'Stop';

$packageName = 'unibas-claude'
$toolsDir = "$(Split-Path -parent $MyInvocation.MyCommand.Definition)"
$installerPath = Join-Path $toolsDir "Claude.msix"

$packageArgs = @{
  packageName    = $packageName
  fileType       = 'MSIX'
  url            = 'https://downloads.claude.ai/releases/win32/x64/20.3155.1/Claude-36341367c8cb1f07dc05a61b28902830e86018f4.msix'
  silentArgs     = "-Online -PackagePath '$($installerPath)' -SkipLicense -Regions 'all'"
  validExitCodes = @(0)
  softwareName   = 'Claude*'
  checksum       = 'e15bd89b5847bfb37f310eea81508a768a30c9156756bf9a1e3d44b93942b6d9'
  checksumType   = 'sha256'
}

Install-ChocolateyPackage @packageArgs
