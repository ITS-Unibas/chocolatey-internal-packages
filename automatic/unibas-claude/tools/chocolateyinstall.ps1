$ErrorActionPreference = 'Stop';

$packageName = 'unibas-claude'
$toolsDir = "$(Split-Path -parent $MyInvocation.MyCommand.Definition)"
$installerPath = Join-Path $toolsDir "Claude.msix"

$packageArgs = @{
  packageName    = $packageName
  fileType       = 'MSIX'
  url            = 'https://downloads.claude.ai/releases/win32/x64/19.39161.7/Claude-8886f361d995f1da5d3c7526d77094a0002371a4.msix'
  silentArgs     = "-Online -PackagePath '$($installerPath)' -SkipLicense -Regions 'all'"
  validExitCodes = @(0)
  softwareName   = 'Claude*'
  checksum       = 'e326ee83884570e70643da1a87e19f128f3530ca4117310faaca918605d2bf10'
  checksumType   = 'sha256'
}

Install-ChocolateyPackage @packageArgs
