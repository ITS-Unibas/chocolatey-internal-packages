Import-Module chocolatey-au

[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
$releases = 'https://api.anthropic.com/api/desktop/win32/x64/exe/latest/redirect'


function global:au_SearchReplace {
  @{
    ".\tools\chocolateyInstall.ps1" = @{
      "(?i)(^\s*url\s*=\s*)('.*')"      = "`$1`'$($Latest.URL)`'"
      "(?i)(^\s*checksum\s*=\s*)('.*')" = "`$1`'$($Latest.Checksum64)`'"
    }
  }
}

function global:au_GetLatest {

  $userAgent = "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36"	
  $headers = Invoke-WebRequest -Uri $releases -UserAgent $userAgent -MaximumRedirection 0 -UseBasicParsing

  $urlRaw = $headers.Headers.Location
  
  if ($urlRaw.Count -eq 1){
	$url = $urlRaw -replace ".exe", ".msix"
    $version = ($urlRaw -split "/")[-2]
  }
  
  return @{
    Version = $version
    URL = $url
  }
}

update -ChecksumFor 64 -NoCheckChocoVersion -NoCheckURL
