# Windows WSL Kali Linux Setup & Troubleshooting Guide

A practical guide for installing **Kali Linux** via **WSL (Windows Subsystem for Linux)** on Windows 10/11 and resolving common setup issues.

## Repository Files
- `README.md` — Main overview and quick-start guide
- `README.txt` — Plain-text installation and troubleshooting reference
- `TROUBLESHOOTING.md` — Detailed fixes for common WSL Kali errors
- `install-wsl-kali.ps1` — PowerShell automation script (run as Administrator)
- `post-install-kali.sh` — Post-installation update and utility script for Kali

## Prerequisites
- Windows 10 (Build 19041+) or Windows 11
- Administrator PowerShell access
- Virtualization (`Intel VT-x` / `AMD-V` / `SVM`) enabled in BIOS / UEFI
- Active internet connection

## Installation
1. Open **PowerShell** as **Administrator**.
2. Run:
   ```powershell
   wsl --install -d kali-linux
   ```
3. **Restart** your computer.
4. Launch **Kali Linux** from the Start menu, set up your **username** and **password**, and update packages:
   ```bash
   sudo apt update && sudo apt upgrade -y
   ```

## Common Problems & Fixes
| Issue / Error | Fix |
| :--- | :--- |
| Virtualization disabled / `0x80370102` | Enable `VT-x` / `AMD-V` / `SVM` in BIOS/UEFI and enable *Virtual Machine Platform* & *Windows Subsystem for Linux* in Windows Features. |
| `wsl --install` fails or Store error | Run `DISM` commands for WSL and Virtual Machine Platform as Administrator, reboot, and run `wsl --update`. |
| `apt update` DNS / network error | Run `wsl --shutdown`, then in Kali set `nameserver 8.8.8.8` in `/etc/resolv.conf`. |
| Missing tools | Run `sudo apt update && sudo apt install -y kali-linux-default`. |
| Forgot password | Run `kali config --default-user root` in PowerShell, reset with `passwd <username>` in Kali, then restore your user with `kali config --default-user <username>`. |

See `TROUBLESHOOTING.md` for step-by-step recovery commands.
