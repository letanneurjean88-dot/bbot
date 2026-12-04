#!/bin/bash
# Helper temporaire (session Arena) : installe BBOT dans une VM Ubuntu fraîche.
# Usage dans la VM :  bash install-vm.sh
set -e
sudo apt update
sudo apt install -y pipx
pipx ensurepath
export PATH="$HOME/.local/bin:$PATH"
pipx install bbot
echo "=================================="
bbot --version
echo "BBOT installé ✅ — premier scan : bbot -t example.com -p subdomain-enum -rf passive -y"
