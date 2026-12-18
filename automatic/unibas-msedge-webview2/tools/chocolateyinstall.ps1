$ErrorActionPreference = 'Stop';

$packageName = 'unibas-msedge-webview2'

$packageArgs = @{
  packageName    = $packageName
  fileType       = 'EXE'
  url            = 'https://msedge.sf.dl.delivery.mp.microsoft.com/filestreamingservice/files/371669d6-917e-424e-9c94-899982e7db7a/MicrosoftEdgeWebView2RuntimeInstallerX64.exe'
  silentArgs     = "/silent /install"
  validExitCodes = @(0)
  softwareName   = 'unibas-msedge-webview2*'
  checksum       = '4fe15948ee6fc75d71cc12c45cb2ec22bc3e61c48ed524c0d2657aa36823e094'
  checksumType   = 'sha256'
}

Install-ChocolateyPackage @packageArgs
