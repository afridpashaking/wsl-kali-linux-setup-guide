# Run PowerShell as Administrator
$ErrorActionPreference = "Stop"

Write-Host "Enabling Windows Subsystem for Linux and Virtual Machine Platform..." -ForegroundColor Cyan
dism.exe /online /enable-feature /featurename:Microsoft-Windows-Subsystem-Linux /all /norestart
dism.exe /online /enable-feature /featurename:VirtualMachinePlatform /all /norestart

Write-Host "Updating WSL..." -ForegroundColor Cyan
wsl --update

Write-Host "Setting WSL 2 as default..." -ForegroundColor Cyan
wsl --set-default-version 2

Write-Host "Installing Kali Linux..." -ForegroundColor Cyan
wsl --install -d kali-linux --no-launch

Write-Host "Installation complete. Please restart your PC and launch Kali Linux from the Start menu." -ForegroundColor Green
