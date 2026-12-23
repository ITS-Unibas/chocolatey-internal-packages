$ErrorActionPreference = 'Stop';

$packageName = 'switchdrive'
$toolsDir = "$(Split-Path -parent $MyInvocation.MyCommand.Definition)"

$packageArgs = @{
  packageName    = $packageName
  fileType       = 'msi'
  url            = 'https://drive.switch.ch/public.php/dav/files/93TkeX9MdwcYERa/?accept=zip'
  silentArgs     = 'MSIRESTARTMANAGERCONTROL=Disable ALLUSERS=1 REBOOT=ReallySuppress /qn'
  validExitCodes = @(0)
  softwareName   = 'SWITCHdrive*'
  checksum       = '79fea08e75a59caf094d2c2f02fa91800d5c260952a01e24164f0da44a11d7c7'
  checksumType   = 'sha256'
}

Install-ChocolateyPackage @packageArgs
