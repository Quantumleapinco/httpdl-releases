# Installs the latest httpdl for the current user. No administrator rights needed.
#   irm https://raw.githubusercontent.com/Quantumleapinco/httpdl-releases/main/install.ps1 | iex
& {
    $ErrorActionPreference = 'Stop'
    [Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12
    $base = 'https://github.com/Quantumleapinco/httpdl-releases/releases/latest/download'
    $dir = Join-Path ([IO.Path]::GetTempPath()) ('httpdl-' + [guid]::NewGuid().ToString('N'))
    New-Item -ItemType Directory $dir | Out-Null
    try {
        $setup = Join-Path $dir 'httpdl-setup.exe'
        $web = New-Object Net.WebClient
        $latest = $web.DownloadString("$base/latest.json") | ConvertFrom-Json
        Write-Host "Downloading httpdl $($latest.version)..."
        $web.DownloadFile("$base/httpdl-setup.exe", $setup)
        if ((Get-FileHash $setup -Algorithm SHA256).Hash -ne $latest.sha256) {
            throw 'The download is damaged (checksum mismatch). Nothing was installed.'
        }
        Write-Host 'Answer Yes in the httpdl setup window.'
        Start-Process $setup -Wait
        # the setup also ends normally when the answer is No, so look at the result
        $exe = Join-Path $env:LOCALAPPDATA 'Programs\httpdl\httpdl.exe'
        if ((Test-Path $exe) -and (Get-FileHash $exe -Algorithm SHA256).Hash -eq $latest.sha256) {
            Write-Host "httpdl $($latest.version) is installed. Start it from the Start menu."
        } else {
            Write-Host 'httpdl was not installed.'
        }
    } finally {
        Remove-Item $dir -Recurse -Force -ErrorAction SilentlyContinue
    }
}
