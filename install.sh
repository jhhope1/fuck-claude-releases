#!/usr/bin/env bash
# fuck-claude 원라인 설치 스크립트
#
# 사용법:
#   curl -fsSL https://github.com/jhhope1/fuck-claude/raw/main/install.sh | bash
#
# 하는 일:
#   1. 최신 릴리즈에서 fuck-claude.app.zip 다운로드
#   2. /Applications/ 에 설치
#   3. quarantine 속성 제거 (Gatekeeper 우회 — ad-hoc 서명이라 필수)

set -e

REPO="jhhope1/fuck-claude-releases"
APP_NAME="fuck-claude.app"
APP_DEST="/Applications/$APP_NAME"
TMP_DIR="$(mktemp -d)"
trap 'rm -rf "$TMP_DIR"' EXIT

echo "[1/4] 최신 릴리즈 확인"
DOWNLOAD_URL=$(curl -fsSL "https://api.github.com/repos/$REPO/releases/latest" \
  | grep -o "https://[^\"]*fuck-claude.app.zip" | head -1)
if [ -z "$DOWNLOAD_URL" ]; then
    echo "  릴리즈 zip 을 못 찾음. https://github.com/$REPO/releases 에서 수동 다운받아주세요."
    exit 1
fi
echo "  → $DOWNLOAD_URL"

echo "[2/4] 다운로드 (100MB+ 라서 좀 걸림)"
curl -fL# "$DOWNLOAD_URL" -o "$TMP_DIR/fuck-claude.app.zip"

echo "[3/4] /Applications/ 에 설치"
if [ -d "$APP_DEST" ]; then
    echo "  기존 설치 제거"
    rm -rf "$APP_DEST"
fi
unzip -q "$TMP_DIR/fuck-claude.app.zip" -d /Applications/

echo "[4/4] quarantine 속성 제거 (Gatekeeper 우회)"
xattr -cr "$APP_DEST"

echo ""
echo "✓ 설치 완료: $APP_DEST"
echo ""
echo "주의:"
echo "  - Node v20+ 필수 (node --version 확인)"
echo "  - claude CLI 로그인 필수 (npm install -g @anthropic-ai/claude-code && claude)"
echo ""
echo "실행: open $APP_DEST"
