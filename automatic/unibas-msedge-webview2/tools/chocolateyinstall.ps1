$ErrorActionPreference = 'Stop';

$packageName = 'unibas-msedge-webview2'

$packageArgs = @{
  packageName    = $packageName
  fileType       = 'EXE'
  url            = 'https://msedge.sf.dl.delivery.mp.microsoft.com/filestreamingservice/files/dce095bb-66f3-4fd6-b0f0-fe4592ee7bc4/MicrosoftEdgeWebView2RuntimeInstallerX64.exe'
  silentArgs     = "/silent /install"
  validExitCodes = @(0)
  softwareName   = 'unibas-msedge-webview2*'
  checksum       = '3676000d661ef2532b384d985c4e508862f3f7c0426a9e7c66895c28d9f0c8ac'
  checksumType   = 'sha256'
}

Install-ChocolateyPackage @packageArgs
