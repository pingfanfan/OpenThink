#!/bin/sh
# personal-wiki installer
# Usage: curl -fsSL https://raw.githubusercontent.com/pingfanfan/OpenThink/main/install.sh | sh

set -e

SKILL_URL="https://raw.githubusercontent.com/pingfanfan/OpenThink/main/SKILL.md"
SKILL_NAME="personal-wiki"

green() { printf '\033[32m%s\033[0m\n' "$1"; }
dim()   { printf '\033[2m%s\033[0m\n'  "$1"; }
bold()  { printf '\033[1m%s\033[0m\n'  "$1"; }

echo ""
bold "personal-wiki installer"
echo ""

# Download SKILL.md
TMP=$(mktemp)
if command -v curl >/dev/null 2>&1; then
  curl -fsSL "$SKILL_URL" -o "$TMP"
elif command -v wget >/dev/null 2>&1; then
  wget -qO "$TMP" "$SKILL_URL"
else
  echo "Error: curl or wget is required." >&2
  exit 1
fi

INSTALLED=0

# Claude Code
if [ -d "$HOME/.claude" ]; then
  DEST="$HOME/.claude/skills/$SKILL_NAME"
  mkdir -p "$DEST"
  cp "$TMP" "$DEST/SKILL.md"
  green "✓ Claude Code  →  $DEST"
  INSTALLED=$((INSTALLED + 1))
fi

# Agentskills standard (~/.agentskills)
if [ -d "$HOME/.agentskills" ]; then
  DEST="$HOME/.agentskills/$SKILL_NAME"
  mkdir -p "$DEST"
  cp "$TMP" "$DEST/SKILL.md"
  green "✓ AgentSkills   →  $DEST"
  INSTALLED=$((INSTALLED + 1))
fi

# Generic fallback (~/.skills)
if [ -d "$HOME/.skills" ]; then
  DEST="$HOME/.skills/$SKILL_NAME"
  mkdir -p "$DEST"
  cp "$TMP" "$DEST/SKILL.md"
  green "✓ ~/.skills     →  $DEST"
  INSTALLED=$((INSTALLED + 1))
fi

rm -f "$TMP"

if [ "$INSTALLED" -eq 0 ]; then
  echo ""
  echo "No supported AI agent detected."
  echo "Manually copy SKILL.md to your agent's skills directory."
  echo ""
  echo "  Claude Code:   ~/.claude/skills/personal-wiki/SKILL.md"
  echo "  AgentSkills:   ~/.agentskills/personal-wiki/SKILL.md"
  exit 1
fi

echo ""
bold "Done! Start your first wiki:"
echo ""
dim "  Open Claude Code (or your AI agent) and say:"
echo ""
echo '  "Help me set up a wiki to keep track of my reading notes"'
echo ""
dim "  Or in Chinese:"
echo ""
echo '  "帮我建一个 wiki，用来记录我的读书笔记"'
echo ""
