$ErrorActionPreference = 'Stop';

$packageArgs = @{
  packageName   = 'nettime'
  unzipLocation = "$(Split-Path -parent $MyInvocation.MyCommand.Definition)"
  fileType      = 'exe'
  url           = 'https://www.timesynctool.com/NetTimeSetup-314.exe'
  softwareName  = 'NetTime'
  checksum      = '5E3A5CD4E7CE99C8A5701CBE50344CD0516BC9984681DE56F15ABDE414D9DBDE'
  checksumType  = 'sha256'
  silentArgs   = '/silent'
  validExitCodes= @(0)
}

$netTimeSvc = Get-Service NetTimeSvc -ErrorAction SilentlyContinue
if ($netTimeSvc -and $netTimeSvc.CanStop) { $netTimeSvc.Stop() }
$netTime = Get-Process NetTime -ErrorAction SilentlyContinue
if ($netTime) { Stop-Process $netTime.Id }
Install-ChocolateyPackage @packageArgs
