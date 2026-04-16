#!/usr/bin/env bash
# fuck-claude one-line installer
#
# Usage:
#   curl -fsSL https://github.com/jhhope1/fuck-claude-releases/raw/main/install.sh | bash
#
# What it does:
#   1. Downloads fuck-claude.app.zip from the latest release
#   2. Installs to /Applications/
#   3. Strips the macOS quarantine attribute (Gatekeeper bypass — required
#      because the app is only ad-hoc signed, not Apple notarized)

set -e

REPO="jhhope1/fuck-claude-releases"
APP_NAME="fuck-claude.app"
APP_DEST="/Applications/$APP_NAME"
TMP_DIR="$(mktemp -d)"
trap 'rm -rf "$TMP_DIR"' EXIT

echo "[1/4] Fetching latest release info"
DOWNLOAD_URL=$(curl -fsSL "https://api.github.com/repos/$REPO/releases/latest" \
  | grep -o "https://[^\"]*fuck-claude.app.zip" | head -1)
if [ -z "$DOWNLOAD_URL" ]; then
    echo "  Could not find release zip. Download manually from:"
    echo "  https://github.com/$REPO/releases"
    exit 1
fi
echo "  → $DOWNLOAD_URL"

echo "[2/4] Downloading (100MB+, takes a moment)"
curl -fL# "$DOWNLOAD_URL" -o "$TMP_DIR/fuck-claude.app.zip"

echo "[3/4] Installing to /Applications/"
if [ -d "$APP_DEST" ]; then
    echo "  Removing existing install"
    rm -rf "$APP_DEST"
fi
unzip -q "$TMP_DIR/fuck-claude.app.zip" -d /Applications/

echo "[4/4] Stripping quarantine attribute (Gatekeeper bypass)"
xattr -cr "$APP_DEST"

echo ""
echo "✓ Installed: $APP_DEST"
echo ""
echo "Requirements:"
echo "  - Node v20+   (check: node --version)"
echo "  - Claude CLI  (install: npm install -g @anthropic-ai/claude-code && claude)"
echo ""
echo "Launch: open $APP_DEST"
