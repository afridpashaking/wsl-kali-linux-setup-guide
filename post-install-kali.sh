#!/usr/bin/env bash
set -euo pipefail

echo "[*] Updating package lists and upgrading installed packages..."
sudo apt update && sudo apt upgrade -y

echo "[*] Installing common utilities..."
sudo apt install -y curl wget git net-tools

echo "[*] Post-installation setup complete."
