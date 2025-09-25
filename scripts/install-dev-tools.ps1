$ErrorActionPreference = "Stop"

Write-Host "Starting dev tooling installation..."

# Ensure TLS 1.2 is used for Chocolatey bootstrap downloads
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12

function Install-Chocolatey {
    if (Get-Command choco.exe -ErrorAction SilentlyContinue) {
        Write-Host "Chocolatey already available, skipping bootstrap."
        return
    }

    Write-Host "Chocolatey not detected. Installing Chocolatey..."
    Set-ExecutionPolicy Bypass -Scope Process -Force
    $installScript = "https://community.chocolatey.org/install.ps1"

    $webClient = New-Object System.Net.WebClient
    $webClient.Headers.Add("User-Agent", "Terraform-CustomScript")

    $scriptContent = $webClient.DownloadString($installScript)
    Invoke-Expression $scriptContent
}

Install-Chocolatey

$packages = @(
    "python",
    "visualstudiocode",
    "git"
)

foreach ($package in $packages) {
    Write-Host "Ensuring $package is installed..."
    choco upgrade $package -y --no-progress
}

Write-Host "Development tooling installation complete."
