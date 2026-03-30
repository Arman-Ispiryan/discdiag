#!/bin/bash
# ─────────────────────────────────────────────────────────────────────────────
# install.sh  —  discdiag installer
# Fetches and installs discdiag from the hosted apt repo.
#
# Quick install:
#   curl -fsSL https://armanispiryan.com/apt/install.sh | sudo bash
# ─────────────────────────────────────────────────────────────────────────────
set -e

REPO_URL="https://armanispiryan.com/apt"
LIST_FILE="/etc/apt/sources.list.d/discdiag.list"

if [ "$EUID" -ne 0 ]; then
    echo "Please run as root (sudo bash install.sh)"
    exit 1
fi

echo "[discdiag] Adding apt repository..."
echo "deb [trusted=yes] ${REPO_URL} ./" > "$LIST_FILE"

echo "[discdiag] Updating package lists..."
apt-get update -qq

echo "[discdiag] Installing discdiag..."
apt-get install -y discdiag

echo ""
echo "✔  discdiag installed successfully!"
echo "   Run: sudo discdiag"
