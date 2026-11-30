$ErrorActionPreference = 'Stop'

if ((Get-OSArchitectureWidth) -ne 64) {
  throw 'Geneious Prime requires 64-bit Windows.'
}

$logFile = Join-Path $env:TEMP 'geneious-prime.install.log'

$packageArgs = @{
  packageName    = 'geneious-prime'
  fileType       = 'MSI'
  url64          = 'https://assets.geneious.com/installers/geneious/release/Geneious_Prime_win64_2027_0_2_with_jre.msi'
  silentArgs     = " /qn /norestart /l*v `"$($env:temp)\$($packageName).$($env:chocolateyPackageVersion).MsiInstall.log`""
  validExitCodes = @(0)
  softwareName   = 'Geneious Prime*'
  checksum64     = 'e7aad5ea36f5962e188e0e6476b383886ac7c65a1bc3c8a5841116f4149662bb'
  checksumType64 = 'sha256'
}

Install-ChocolateyPackage @packageArgs
