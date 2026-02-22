# PowerShell script to download and install VirtualBox
# Run as Administrator: Right-click PowerShell -> "Run as Administrator"

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  VirtualBox Installation for ISE VM" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Check if running as Administrator
$isAdmin = ([Security.Principal.WindowsPrincipal] [Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)
if (-not $isAdmin) {
    Write-Host "ERROR: This script must be run as Administrator!" -ForegroundColor Red
    Write-Host "Right-click PowerShell and select 'Run as Administrator'" -ForegroundColor Yellow
    exit 1
}

# Check if VirtualBox is already installed
$vboxPath = "C:\Program Files\Oracle\VirtualBox\VirtualBox.exe"
if (Test-Path $vboxPath) {
    Write-Host "VirtualBox is already installed!" -ForegroundColor Green
    Write-Host "Location: $vboxPath" -ForegroundColor Gray
    Write-Host ""
    $response = Read-Host "Do you want to reinstall? (y/N)"
    if ($response -ne "y" -and $response -ne "Y") {
        Write-Host "Skipping installation." -ForegroundColor Yellow
        exit 0
    }
}

Write-Host "[1/3] Opening VirtualBox download page..." -ForegroundColor Yellow
Write-Host ""
Write-Host "Please:" -ForegroundColor Cyan
Write-Host "  1. Download VirtualBox for Windows" -ForegroundColor White
Write-Host "  2. Install it" -ForegroundColor White
Write-Host "  3. Keep VirtualBox open after installation" -ForegroundColor White
Write-Host ""
Write-Host "Download page: https://www.virtualbox.org/wiki/Downloads" -ForegroundColor Cyan
Write-Host ""

# Open download page
Start-Process "https://www.virtualbox.org/wiki/Downloads"

Write-Host "[2/3] Waiting for you to download and install VirtualBox..." -ForegroundColor Yellow
Write-Host ""
$response = Read-Host "Press Enter after you've installed VirtualBox, or 'q' to quit"

if ($response -eq "q" -or $response -eq "Q") {
    Write-Host "Installation cancelled." -ForegroundColor Yellow
    exit 0
}

# Verify installation
Write-Host "[3/3] Verifying VirtualBox installation..." -ForegroundColor Yellow
if (Test-Path $vboxPath) {
    Write-Host "✓ VirtualBox installed successfully!" -ForegroundColor Green
    Write-Host ""
    Write-Host "Next steps:" -ForegroundColor Yellow
    Write-Host "  1. Run the ISE VM installer: VHDL_ISE_Setup\ise_extracted\xsetup.exe" -ForegroundColor White
    Write-Host "  2. Follow the installation wizard" -ForegroundColor White
    Write-Host "  3. Launch ISE from VirtualBox after installation" -ForegroundColor White
} else {
    Write-Host "⚠ VirtualBox not found. Please install it manually." -ForegroundColor Yellow
    Write-Host "Download: https://www.virtualbox.org/wiki/Downloads" -ForegroundColor Cyan
}

Write-Host ""
