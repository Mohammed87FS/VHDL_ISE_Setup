#!/bin/bash
# Installation script for Xilinx ISE 14.7 in WSL Ubuntu
# Run this from WSL: bash scripts/install_ise.sh

set -e  # Exit on error

echo "========================================"
echo "  Xilinx ISE 14.7 Installation Script"
echo "========================================"
echo ""

# Check if running in WSL
if [ ! -d "/mnt/c" ]; then
    echo "ERROR: This script must be run in WSL!"
    exit 1
fi

# Update system
echo "[1/6] Updating system packages..."
sudo apt update
sudo apt upgrade -y

# Install required dependencies
echo "[2/6] Installing required dependencies..."
sudo apt install -y \
    build-essential \
    lib32ncurses5 \
    lib32z1 \
    libc6-i386 \
    libxext6 \
    libxrender1 \
    libxtst6 \
    libxi6 \
    libxrandr2 \
    libasound2 \
    libpangocairo-1.0-0 \
    libatk1.0-0 \
    libcairo-gobject2 \
    libgtk-3-0 \
    libgdk-pixbuf2.0-0 \
    libxss1 \
    lsb-core \
    wget \
    curl

# Check for ISE installer
echo "[3/6] Checking for ISE installer..."
ISE_INSTALLER=""
if [ -f "Xilinx_ISE_DS_Lin_14.7_1015_1.tar" ]; then
    ISE_INSTALLER="Xilinx_ISE_DS_Lin_14.7_1015_1.tar"
elif [ -f "../Xilinx_ISE_DS_Lin_14.7_1015_1.tar" ]; then
    ISE_INSTALLER="../Xilinx_ISE_DS_Lin_14.7_1015_1.tar"
else
    echo "⚠ ISE installer not found in current directory"
    echo ""
    echo "Please download Xilinx ISE 14.7 from:"
    echo "  https://www.xilinx.com/support/download/index.html/content/xilinx/en/downloadNav/vivado-design-tools/archive.html"
    echo ""
    echo "Look for: 'ISE Design Suite 14.7 - Full Product Installation'"
    echo "Place the .tar file in this directory and run the script again."
    exit 1
fi

# Extract installer
echo "[4/6] Extracting ISE installer..."
if [ ! -d "ise_installer" ]; then
    mkdir -p ise_installer
    tar -xf "$ISE_INSTALLER" -C ise_installer
fi

# Installation location
ISE_DIR="/opt/Xilinx"
echo "[5/6] Installing ISE to $ISE_DIR..."
echo "This will take 15-30 minutes..."

# Run installer (interactive)
if [ -f "ise_installer/xsetup" ]; then
    echo ""
    echo "Starting ISE installer..."
    echo "Follow the on-screen instructions:"
    echo "  - Accept license agreement"
    echo "  - Choose installation directory: $ISE_DIR"
    echo "  - Select 'ISE Design Suite' components"
    echo ""
    sudo ./ise_installer/xsetup
else
    echo "ERROR: Installer not found!"
    exit 1
fi

# Setup environment
echo "[6/6] Setting up environment..."
cat >> ~/.bashrc << 'EOF'

# Xilinx ISE Environment
if [ -f /opt/Xilinx/14.7/ISE_DS/settings64.sh ]; then
    source /opt/Xilinx/14.7/ISE_DS/settings64.sh
fi
EOF

echo ""
echo "========================================"
echo "  Installation Complete!"
echo "========================================"
echo ""
echo "To use ISE:"
echo "  1. Restart WSL: exit, then 'wsl' again"
echo "  2. Or source now: source ~/.bashrc"
echo "  3. Run ISE: ise"
echo ""
echo "Your VHDL projects should be in:"
echo "  /mnt/c/Users/moham/Desktop/quick_coding/VHDL_ISE_Setup/projects"
echo ""
