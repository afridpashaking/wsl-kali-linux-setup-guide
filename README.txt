================================================================================
WINDOWS WSL KALI LINUX INSTALLATION & TROUBLESHOOTING GUIDE
================================================================================

1. REQUIREMENTS
----------------
- Windows 10 (Version 2004 / Build 19041+) or Windows 11
- Administrator access (PowerShell)
- Active internet connection
- Virtualization (Intel VT-x / AMD-V / SVM) enabled in BIOS / UEFI

2. STEP-BY-STEP INSTALLATION (POWERSHELL AS ADMINISTRATOR)
--------------------------------------------------------
Step 1: Open the Start menu, search for "PowerShell", right-click it, and
        select "Run as administrator".

Step 2: Install WSL and Kali Linux:
        wsl --install -d kali-linux

Step 3: Restart your PC after installation finishes.

Step 4: Open "Kali Linux" from the Start menu. On first launch, create a
        UNIX username and password (characters will not appear on screen while
        typing the password; press Enter when done).

Step 5: Update packages inside Kali:
        sudo apt update && sudo apt upgrade -y

3. USEFUL WSL COMMANDS
--------------------
- wsl -l -v                   -> List installed distros and WSL versions (1 or 2)
- wsl --set-default-version 2 -> Set WSL 2 as the default version for new distros
- wsl --shutdown              -> Shut down all running WSL instances
- wsl --unregister kali-linux -> Completely remove/reset Kali (DELETES ALL DATA)

4. COMMON PROBLEMS & FIXES
--------------------------

Problem 1: Virtualization disabled / Error 0x80370102
Fix: Restart and enter BIOS/UEFI (commonly F2, F10, F12, Del, or Esc at boot),
     enable Intel Virtualization Technology / AMD-V / SVM Mode, save, and exit.
     Also ensure "Virtual Machine Platform" and "Windows Subsystem for Linux"
     are enabled in Windows Features.

Problem 2: "wsl --install" fails or Microsoft Store error occurs
Fix: Enable required features manually in PowerShell (as Administrator):
     dism.exe /online /enable-feature /featurename:Microsoft-Windows-Subsystem-Linux /all /norestart
     dism.exe /online /enable-feature /featurename:VirtualMachinePlatform /all /norestart
     Restart your PC, then run:
     wsl --update

Problem 3: "sudo apt update" fails inside Kali (DNS / Network issue)
Fix: Shut down WSL from Windows:
     wsl --shutdown
     Open Kali and configure DNS:
     sudo rm -f /etc/resolv.conf
     echo "nameserver 8.8.8.8" | sudo tee /etc/resolv.conf
     sudo apt update

Problem 4: Missing default tools (minimal installation)
Fix: Install the default metapackage inside Kali:
     sudo apt update && sudo apt install -y kali-linux-default

Problem 5: Forgot Kali password
Fix: Open PowerShell (as Administrator) and set default user to root:
     kali config --default-user root
     Launch Kali and reset the password:
     passwd <your_username>
     Switch back to your normal user in PowerShell:
     kali config --default-user <your_username>

================================================================================
