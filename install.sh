#!/usr/bin/env bash
# Pasang skill + subagent untuk semua project (macOS / Linux)
set -euo pipefail
src="$(cd "$(dirname "$0")" && pwd)"
dest="${CLAUDE_CONFIG_DIR:-$HOME/.claude}"
mkdir -p "$dest/skills/prompt-fix" "$dest/agents"
cp "$src/skills/prompt-fix/SKILL.md" "$dest/skills/prompt-fix/"
cp "$src/agents/research-scout.md" "$dest/agents/"
echo "Terpasang di $dest. Buka ulang Claude Code, lalu ketik /prompt-fix"
