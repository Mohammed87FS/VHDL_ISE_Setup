# Start ISE VM and Configure Shared Folder

## ✅ VM Status
- VM Name: `ISE_14.7_VM_base`
- Status: Powered Off
- OS: Oracle Linux (64-bit)
- RAM: 6144 MB

## Step 1: Configure Shared Folder

1. **Right-click** on `ISE_14.7_VM_base` → **Settings**

2. **Go to Shared Folders** (in the left sidebar)

3. **Click the green plus icon** (Add Shared Folder)

4. **Configure:**
   - **Folder Path:** `C:\Users\moham\Desktop\quick_coding\VHDL_ISE_Setup\projects`
   - **Folder Name:** `projects` (or any name you prefer)
   - ✅ Check **"Auto-mount"**
   - ✅ Check **"Make Permanent"**

5. **Click OK** to save

## Step 2: Start the VM

1. **Select** `ISE_14.7_VM_base` in VirtualBox

2. **Click the green "Start" arrow** (or double-click the VM)

3. **Wait for boot** (first boot may take 2-3 minutes)

4. **Login credentials** (if prompted):
   - Username: Usually `xilinx` or `user`
   - Password: Check the VM documentation or try empty password

## Step 3: Access Shared Folder in VM

Once the VM is running:

1. **In the VM**, the shared folder will be mounted at:
   - `/media/sf_projects/` (if folder name is "projects")
   - Or check: `ls /media/sf_*`

2. **To access from terminal:**
   ```bash
   cd /media/sf_projects
   ls
   ```

3. **Your VHDL projects** from `C:\Users\moham\Desktop\quick_coding\VHDL_ISE_Setup\projects\` will be accessible here!

## Step 4: Launch ISE

1. **On the VM desktop**, look for:
   - **ISE Design Suite** icon, or
   - **Xilinx ISE** icon

2. **Double-click** to launch ISE

3. **Full Screen Mode:**
   - Press `Right Ctrl + F` (or View → Full Screen Mode)

## Step 5: Open Your Projects

1. **In ISE**, go to: File → Open Project
2. **Navigate to:** `/media/sf_projects/example/`
3. **Open:** `example.xise` (or your project file)

## Tips

- **Exit Full Screen:** Press `Right Ctrl + F` again
- **Release Mouse:** Press `Right Ctrl` (to get mouse back to Windows)
- **Shutdown VM:** In VM menu: Machine → ACPI Shutdown (or close window and choose "Save the machine state")

## Troubleshooting

### Shared folder not visible?
- Make sure "Auto-mount" is checked in VM settings
- You may need to add your user to `vboxsf` group:
  ```bash
  sudo usermod -aG vboxsf $USER
  ```
  Then logout and login again

### VM won't start?
- Check that virtualization is enabled (you already verified this)
- Try increasing video memory: Settings → Display → Video Memory (set to 128 MB)

### ISE icon not on desktop?
- Look in Applications menu
- Or search for "ise" in the application launcher
