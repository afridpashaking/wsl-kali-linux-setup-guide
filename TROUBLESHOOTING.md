# WSL Kali Linux — Troubleshooting Guide

## 1. Error `0x80370102` / Virtualization Not Enabled
- **Cause:** Hardware virtualization is disabled in BIOS/UEFI or required Windows optional features are off.
- **Fix:**
  1. Restart your PC and enter BIOS/UEFI (`F2`, `F10`, `F12`, `Del`, or `Esc` during startup).
  2. Enable **Intel Virtualization Technology** or **AMD-V / SVM Mode**, then save and exit.
  3. Open **Turn Windows features on or off**, check **Virtual Machine Platform** and **Windows Subsystem for Linux**, and restart.

## 2. `wsl --install` Fails or Hangs
- **Fix (PowerShell as Administrator):**
  ```powershell
  dism.exe /online /enable-feature /featurename:Microsoft-Windows-Subsystem-Linux /all /norestart
  dism.exe /online /enable-feature /featurename:VirtualMachinePlatform /all /norestart
  wsl --update
  ```
  Restart the system afterward.

## 3. `apt update` / Network or DNS Failure Inside Kali
- **Fix:**
  1. Run `wsl --shutdown` in PowerShell.
  2. Open Kali and set DNS:
     ```bash
     sudo rm -f /etc/resolv.conf
     echo "nameserver 8.8.8.8" | sudo tee /etc/resolv.conf
     sudo apt update
     ```

## 4. Forgot Kali Password
- **Fix (PowerShell as Administrator):**
  ```powershell
  kali config --default-user root
  ```
  Open Kali and reset your password:
  ```bash
  passwd <your_username>
  ```
  Switch back to your regular user in PowerShell:
  ```powershell
  kali config --default-user <your_username>
  ```

## 5. Clean Reset
> **Warning:** This permanently deletes all files and changes inside the Kali WSL instance.
```powershell
wsl --unregister kali-linux
wsl --install -d kali-linux
```
