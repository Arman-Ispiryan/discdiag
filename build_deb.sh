#!/bin/bash
# ─────────────────────────────────────────────────────────────────────────────
# build_deb.sh  —  Build discdiag .deb package
#
# Usage:
#   ./build_deb.sh              # Build the .deb
#   ./build_deb.sh --install    # Build and install locally
#   ./build_deb.sh --repo       # Build + set up a local apt repo (needs dpkg-scanpackages)
# ─────────────────────────────────────────────────────────────────────────────
set -e

PACKAGE="discdiag"
VERSION="1.0.0"
PKG_DIR="$(cd "$(dirname "$0")" && pwd)/discdiag"
OUTPUT="$(pwd)/${PACKAGE}_${VERSION}_all.deb"

echo "──────────────────────────────────────────"
echo "  Building  ${PACKAGE}_${VERSION}_all.deb"
echo "──────────────────────────────────────────"

# Check build deps
for cmd in dpkg-deb gzip; do
    if ! command -v "$cmd" &>/dev/null; then
        echo "Missing: $cmd  (install dpkg-dev)"
        exit 1
    fi
done

# Permissions
chmod 755 "$PKG_DIR/DEBIAN/postinst"
chmod 755 "$PKG_DIR/usr/bin/discdiag"

# Compress man page
if [ -f "$PKG_DIR/usr/share/man/man1/discdiag.1" ]; then
    gzip -f -9 "$PKG_DIR/usr/share/man/man1/discdiag.1"
fi

# Build
dpkg-deb --build --root-owner-group "$PKG_DIR" "$OUTPUT"

echo ""
echo "✔  Built: $OUTPUT"
echo ""

# ── Optional: install locally ──────────────────────────────────────────────
if [[ "$1" == "--install" ]]; then
    echo "Installing..."
    sudo dpkg -i "$OUTPUT"
    echo "✔  Installed. Run: sudo discdiag"
    exit 0
fi

# ── Optional: set up a simple local apt repo ─────────────────────────────
if [[ "$1" == "--repo" ]]; then
    if ! command -v dpkg-scanpackages &>/dev/null; then
        echo "dpkg-scanpackages not found. Install: sudo apt install dpkg-dev"
        exit 1
    fi

    REPO_DIR="$(pwd)/apt-repo"
    mkdir -p "$REPO_DIR"
    cp "$OUTPUT" "$REPO_DIR/"

    cd "$REPO_DIR"
    dpkg-scanpackages --multiversion . > Packages
    gzip -k -f Packages

    echo ""
    echo "✔  Local apt repo created at: $REPO_DIR"
    echo ""
    echo "To use it on this machine, run:"
    echo "  echo \"deb [trusted=yes] file://$REPO_DIR ./\" | sudo tee /etc/apt/sources.list.d/discdiag.list"
    echo "  sudo apt update"
    echo "  sudo apt install discdiag"
    echo ""
    echo "To serve it on your server (armanispiryan.com), copy $REPO_DIR to"
    echo "your web root and point users to:"
    echo "  echo \"deb [trusted=yes] https://armanispiryan.com/apt ./\" | sudo tee /etc/apt/sources.list.d/discdiag.list"
    exit 0
fi

echo "Install with:"
echo "  sudo dpkg -i $OUTPUT"
echo ""
echo "Or set up an apt repo:"
echo "  ./build_deb.sh --repo"
