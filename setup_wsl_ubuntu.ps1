# PowerShell script to install Ubuntu in WSL2
# Run as Administrator: Right-click PowerShell -> "Run as Administrator"

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  Ubuntu WSL2 Setup for Xilinx ISE" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Check if running as Administrator
$isAdmin = ([Security.Principal.WindowsPrincipal] [Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)
if (-not $isAdmin) {
    Write-Host "ERROR: This script must be run as Administrator!" -ForegroundColor Red
    Write-Host "Right-click PowerShell and select 'Run as Administrator'" -ForegroundColor Yellow
    exit 1
}

# Check WSL version
Write-Host "[1/4] Checking WSL status..." -ForegroundColor Yellow
$wslStatus = wsl --status 2>&1
if ($LASTEXITCODE -ne 0) {
    Write-Host "ERROR: WSL is not properly installed!" -ForegroundColor Red
    exit 1
}
Write-Host "✓ WSL2 is installed" -ForegroundColor Green

# Check if Ubuntu is already installed
Write-Host "[2/4] Checking for existing Ubuntu installation..." -ForegroundColor Yellow
$ubuntuInstalled = wsl --list --quiet | Select-String -Pattern "Ubuntu"
if ($ubuntuInstalled) {
    Write-Host "⚠ Ubuntu is already installed!" -ForegroundColor Yellow
    $response = Read-Host "Do you want to reinstall? (y/N)"
    if ($response -ne "y" -and $response -ne "Y") {
        Write-Host "Skipping installation. Use 'wsl -d Ubuntu' to access it." -ForegroundColor Green
        exit 0
    }
}

# Install Ubuntu
Write-Host "[3/4] Installing Ubuntu 22.04 LTS..." -ForegroundColor Yellow
Write-Host "This may take a few minutes..." -ForegroundColor Gray
wsl --install -d Ubuntu-22.04

if ($LASTEXITCODE -eq 0) {
    Write-Host "✓ Ubuntu installation initiated!" -ForegroundColor Green
    Write-Host ""
    Write-Host "IMPORTANT: You'll be prompted to:" -ForegroundColor Yellow
    Write-Host "  1. Create a username (use lowercase, no spaces)" -ForegroundColor White
    Write-Host "  2. Set a password (you won't see it as you type)" -ForegroundColor White
    Write-Host ""
    Write-Host "After installation, run:" -ForegroundColor Cyan
    Write-Host "  wsl -d Ubuntu" -ForegroundColor White
    Write-Host ""
    Write-Host "[4/4] Next steps:" -ForegroundColor Yellow
    Write-Host "  1. Complete Ubuntu setup (username/password)" -ForegroundColor White
    Write-Host "  2. Update Ubuntu: sudo apt update && sudo apt upgrade -y" -ForegroundColor White
    Write-Host "  3. Install ISE using: ./scripts/install_ise.sh" -ForegroundColor White
} else {
    Write-Host "ERROR: Ubuntu installation failed!" -ForegroundColor Red
    Write-Host "Try manually: wsl --install -d Ubuntu-22.04" -ForegroundColor Yellow
    exit 1
}

Write-Host ""
Write-Host "Setup script completed!" -ForegroundColor Green
