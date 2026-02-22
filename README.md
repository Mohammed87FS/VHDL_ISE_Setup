# Xilinx ISE Setup Guide for Windows

This guide will help you set up Xilinx ISE for VHDL programming on Windows using WSL2 (Windows Subsystem for Linux).

## 📋 Prerequisites

- Windows 10/11 (you have this ✓)
- WSL2 installed (you have this ✓)
- Administrator privileges
- ~10GB free disk space for Ubuntu + ISE

## 🚀 Quick Setup Steps

### Step 1: Install Ubuntu in WSL2

Run this command in PowerShell (as Administrator):

```powershell
wsl --install -d Ubuntu-22.04
```

Or use the automated script:
```powershell
.\setup_wsl_ubuntu.ps1
```

### Step 2: Access Your Windows Files from WSL

Your Windows files are accessible in WSL at:
```
/mnt/c/Users/moham/Desktop/quick_coding/VHDL_ISE_Setup
```

### Step 3: Install ISE in WSL

**Important Notes:**
- Xilinx ISE 14.7 is the last version (released 2013)
- It's legacy software but still used for older FPGAs
- Modern alternative: **Vivado** (works natively on Windows)

**ISE Installation Steps:**

1. Download ISE 14.7 from Xilinx website (requires free account)
2. Transfer installer to WSL
3. Install in WSL Ubuntu

See `install_ise.sh` for detailed installation script.

## 📁 Workspace Structure

```
VHDL_ISE_Setup/
├── projects/          # Your VHDL projects
│   └── example/       # Example project template
├── scripts/           # Helper scripts
│   ├── setup_wsl_ubuntu.ps1
│   └── install_ise.sh
└── README.md          # This file
```

## 🔄 Alternative: Use Vivado (Recommended for New Projects)

**Vivado** is Xilinx's modern tool and works natively on Windows:
- No VM/WSL needed
- Better performance
- Active support
- Works with modern FPGAs

**Download:** https://www.xilinx.com/support/download.html

## 💡 Working with WSL

### Access WSL from Windows
```powershell
wsl
```

### Access Windows Files from WSL
```bash
cd /mnt/c/Users/moham/Desktop/quick_coding
```

### Run ISE from WSL
```bash
source /opt/Xilinx/14.7/ISE_DS/settings64.sh
ise
```

## 📝 Next Steps

1. Run `setup_wsl_ubuntu.ps1` to install Ubuntu
2. Download ISE installer
3. Run `install_ise.sh` in WSL to install ISE
4. Start creating VHDL projects in `projects/` folder

## ❓ FAQ

**Q: Do I need a virtual machine?**  
A: No! WSL2 is better - it's integrated into Windows, faster, and easier to use.

**Q: Where should I work?**  
A: You can work in this folder (`VHDL_ISE_Setup`) or anywhere on your system. Files are accessible from both Windows and WSL.

**Q: Can I use Cursor/VS Code with WSL?**  
A: Yes! VS Code has excellent WSL support. You can edit files in Windows and compile/run in WSL.

**Q: Should I use ISE or Vivado?**  
A: Use Vivado if you're starting new projects. Only use ISE if you need to support legacy hardware.
