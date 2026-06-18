#!/usr/bin/env bash
# Install the work-efficiency skill into the user-level Claude Code skills directory.
# Works on macOS, Linux, and Windows Git Bash.
set -euo pipefail

SRC_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TARGET_DIR="$HOME/.claude/skills/work-efficiency"

if [ ! -f "$SRC_DIR/SKILL.md" ]; then
  echo "error: SKILL.md not found next to install.sh (looked in $SRC_DIR)" >&2
  exit 1
fi

mkdir -p "$TARGET_DIR"
cp "$SRC_DIR/SKILL.md" "$TARGET_DIR/SKILL.md"

echo "installed: $TARGET_DIR/SKILL.md"
echo "use it in Claude Code with /work-efficiency (hot-reloads, no restart needed)"
