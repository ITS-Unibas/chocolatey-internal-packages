$ErrorActionPreference = 'Stop';

$packageName = 'unibas-claude'
$toolsDir = "$(Split-Path -parent $MyInvocation.MyCommand.Definition)"
$installerPath = Join-Path $toolsDir "Claude.msix"

$packageArgs = @{
  packageName    = $packageName
  fileType       = 'MSIX'
  url            = 'https://downloads.claude.ai/releases/win32/x64/19.28495.1/Claude-be6e82c95ab7bafdada597dc61e8c231289b62a4.msix'
  silentArgs     = "-Online -PackagePath '$($installerPath)' -SkipLicense -Regions 'all'"
  validExitCodes = @(0)
  softwareName   = 'Claude*'
  checksum       = '3c8053d0e383c0fe8453bab974ccada51574d22151bd7ef4ae696c8c12835e50'
  checksumType   = 'sha256'
}

Install-ChocolateyPackage @packageArgs
