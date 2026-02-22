# PowerShell script to install ISE on Windows
# Run as Administrator: Right-click PowerShell -> "Run as Administrator"

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  Xilinx ISE 14.7 Windows Installation" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Check if running as Administrator
$isAdmin = ([Security.Principal.WindowsPrincipal] [Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)
if (-not $isAdmin) {
    Write-Host "ERROR: This script must be run as Administrator!" -ForegroundColor Red
    Write-Host "Right-click PowerShell and select 'Run as Administrator'" -ForegroundColor Yellow
    exit 1
}

# Check if installer exists
$installerPath = Join-Path $PSScriptRoot "ise_extracted\xsetup.exe"
if (-not (Test-Path $installerPath)) {
    Write-Host "ERROR: ISE installer not found!" -ForegroundColor Red
    Write-Host "Expected location: $installerPath" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "Please extract the ISE installer first:" -ForegroundColor Yellow
    Write-Host "  1. Extract Xilinx_ISE_14.7_Win10_14.7_VM_0213_1.zip" -ForegroundColor White
    Write-Host "  2. Place contents in: VHDL_ISE_Setup\ise_extracted\" -ForegroundColor White
    exit 1
}

Write-Host "[1/2] ISE installer found!" -ForegroundColor Green
Write-Host "Location: $installerPath" -ForegroundColor Gray
Write-Host ""

Write-Host "[2/2] Launching ISE installer..." -ForegroundColor Yellow
Write-Host ""
Write-Host "The installer window will open." -ForegroundColor Cyan
Write-Host "Follow the on-screen instructions:" -ForegroundColor White
Write-Host "  - Accept license agreement" -ForegroundColor White
Write-Host "  - Choose installation directory (default: C:\Xilinx\14.7)" -ForegroundColor White
Write-Host "  - Select components to install" -ForegroundColor White
Write-Host "  - Wait for installation (15-30 minutes)" -ForegroundColor White
Write-Host ""

# Launch installer
Start-Process -FilePath $installerPath -Wait

Write-Host ""
Write-Host "Installation process completed!" -ForegroundColor Green
Write-Host ""
Write-Host "Next steps:" -ForegroundColor Yellow
Write-Host "  1. Verify installation at: C:\Xilinx\14.7\ISE_DS" -ForegroundColor White
Write-Host "  2. Launch ISE from Start Menu: 'ISE Design Suite 14.7'" -ForegroundColor White
Write-Host "  3. Start creating VHDL projects in: projects\" -ForegroundColor White
Write-Host ""
