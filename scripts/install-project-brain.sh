#!/usr/bin/env bash
set -euo pipefail

SRC_DIR="${1:-$(cd "$(dirname "$0")/.." && pwd)/project-brain}"

install_one() {
  local target="$1"
  mkdir -p "$target"
  cp -r "$SRC_DIR"/* "$target"/
  echo "Installed to $target"
}

install_one "$HOME/.claude/skills/project-brain"
install_one "$HOME/.codex/skills/project-brain"

echo "Done. Verify with:"
echo "  find ~/.claude/skills/project-brain -type f"
echo "  find ~/.codex/skills/project-brain -type f"
