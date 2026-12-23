
Import-Module chocolatey-au

[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12

$releases = 'https://help.switch.ch/drive/downloads/'

function global:au_BeforeUpdate {
    $Latest.Checksum = Get-RemoteChecksum $Latest.URL -Algorithm 'sha256'
}

function global:au_SearchReplace {
    @{
        ".\tools\chocolateyInstall.ps1" = @{
            "(?im)^(\s*url\s*=\s*)('.*')"      = "`$1'$($Latest.URL)'"
            "(?im)^(\s*checksum\s*=\s*)('.*')" = "`$1'$($Latest.Checksum)'"
        }
    }
}

# Download MSI and extract ProductVersion.
function Download-Extract {
    param(
        [Parameter(Mandatory = $true)]
        [string]$Url
    )

    $tempFile = Join-Path $env:TEMP (
        [guid]::NewGuid().ToString() + '.msi'
    )

    $installer = $null
    $database = $null
    $view = $null
    $record = $null

    try {
        Write-Host "Downloading SWITCHdrive MSI: $Url"

        Invoke-WebRequest -Uri $Url `
            -OutFile $tempFile `
            -UseBasicParsing

        if (!(Test-Path $tempFile) -or
            (Get-Item $tempFile).Length -eq 0) {
            throw 'Downloaded installer is empty.'
        }

        # Verify MSI signature.
        $stream = [System.IO.File]::OpenRead($tempFile)

        try {
            $signature = New-Object byte[] 8
            [void]$stream.Read($signature, 0, 8)

            $expected = [byte[]](
                0xD0, 0xCF, 0x11, 0xE0,
                0xA1, 0xB1, 0x1A, 0xE1
            )

            if ([BitConverter]::ToString($signature) -ne
                [BitConverter]::ToString($expected)) {
                throw 'Downloaded file is not a valid MSI.'
            }
        }
        finally {
            $stream.Dispose()
        }

        Write-Host 'Opening MSI database...'

        $installer = New-Object -ComObject WindowsInstaller.Installer
        $database = $installer.OpenDatabase($tempFile, 0)

        $query = "SELECT ``Value`` FROM ``Property`` WHERE ``Property`` = 'ProductVersion'"

        $view = $database.OpenView($query)

        [void]$view.Execute()

        $record = $view.Fetch()

        if ($null -eq $record) {
            throw 'ProductVersion property not found in MSI.'
        }

        $version = [string]$record.StringData(1)

        if ([string]::IsNullOrWhiteSpace($version)) {
            throw 'MSI ProductVersion is empty.'
        }

        Write-Host "Raw MSI version: [$version]"

        return $version
    }
    catch {
        throw "SWITCHdrive MSI processing failed: $($_.Exception.Message)"
    }
    finally {
        foreach ($obj in @($record, $view, $database, $installer)) {
            if ($null -ne $obj -and
                [Runtime.InteropServices.Marshal]::IsComObject($obj)) {
                [void][Runtime.InteropServices.Marshal]::FinalReleaseComObject($obj)
            }
        }

        if (Test-Path $tempFile) {
            Remove-Item $tempFile -Force
        }
    }
}

# Find latest Windows download.
function global:au_GetLatest {

    Write-Host 'Checking SWITCHdrive download page...'

    $download_page = Invoke-WebRequest `
        -Uri $releases `
        -UseBasicParsing

    # Find Nextcloud public DAV download links.
    $links = @(
        $download_page.Links |
        Where-Object {
            $_.href -match 'drive\.switch\.ch/public\.php/dav/files/'
        }
    )

    if ($links.Count -eq 0) {
        throw 'Could not find SWITCHdrive Windows download URL.'
    }

    # Windows installer is expected to be the first download.
    $url = $links[0].href

    # Resolve relative URLs.
    $url = ([System.Uri]::new(
        [System.Uri]$releases,
        [string]$url
    )).AbsoluteUri

    Write-Host "Found download URL: $url"

    # Extract original MSI version.
    $rawVersion = [string](Download-Extract -Url $url)

    Write-Host "Received version string: [$rawVersion]"

    # Extract the complete four-part version.
    # This removes invisible characters but does not
    # change or truncate any version component.
    $versionMatch = [regex]::Match(
        $rawVersion,
        '(?<!\d)\d+\.\d+\.\d+\.\d+(?!\d)'
    )

    if (!$versionMatch.Success) {
        throw "Could not extract four-part version from MSI: [$rawVersion]"
    }

    $version = [string]$versionMatch.Value

    # Validate using Chocolatey AU's own version parser.
    $parsedVersion = $null

    if (![AUVersion]::TryParse(
        $version,
        [ref]$parsedVersion
    )) {
        throw "Chocolatey AU rejected version: [$version]"
    }

    Write-Host "Validated SWITCHdrive version: [$version]"

    return @{
        Version = $version
        URL     = $url
    }
}

# Run Chocolatey AU.
update -ChecksumFor none -NoCheckChocoVersion
