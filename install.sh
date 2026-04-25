#!/bin/bash
# Security Audit Skill 설치 스크립트
# 사용법: bash install.sh [프로젝트경로]
#
# 프로젝트 경로를 지정하면 해당 프로젝트에 설치하고,
# 지정하지 않으면 글로벌(~/.claude/commands/)에 설치합니다.

set -e

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
SKILL_FILE="$SCRIPT_DIR/security-audit.md"
GUIDE_FILE="$SCRIPT_DIR/SECURITY_SKILL_GUIDE.md"

if [ ! -f "$SKILL_FILE" ]; then
  echo "[ERROR] security-audit.md not found in $SCRIPT_DIR"
  exit 1
fi

if [ -n "$1" ]; then
  # 프로젝트 로컬 설치
  TARGET_DIR="$1/.claude/commands"
  DOCS_DIR="$1/docs"
  echo "[INFO] Installing to project: $1"
else
  # 글로벌 설치
  TARGET_DIR="$HOME/.claude/commands"
  DOCS_DIR=""
  echo "[INFO] Installing globally to $TARGET_DIR"
fi

mkdir -p "$TARGET_DIR"
cp "$SKILL_FILE" "$TARGET_DIR/security-audit.md"
echo "[OK] Skill installed: $TARGET_DIR/security-audit.md"

if [ -n "$DOCS_DIR" ] && [ -f "$GUIDE_FILE" ]; then
  mkdir -p "$DOCS_DIR"
  cp "$GUIDE_FILE" "$DOCS_DIR/SECURITY_SKILL_GUIDE.md"
  echo "[OK] Guide installed: $DOCS_DIR/SECURITY_SKILL_GUIDE.md"
fi

echo ""
echo "=== Installation Complete ==="
echo "Run '/security-audit' in Claude Code to start."
