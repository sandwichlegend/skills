#!/usr/bin/env bash
# Point every installed agent's global instructions at this repo's copy.
# Safe to rerun. A file that would be replaced is kept as <name>.bak.
set -euo pipefail
src="$(cd "$(dirname "$0")" && pwd)/AGENTS.md"

for dest in ~/.codex/AGENTS.md ~/.claude/CLAUDE.md ~/.config/opencode/AGENTS.md ~/.gemini/AGENTS.md; do
  [ -d "$(dirname "$dest")" ] || continue
  if [ -L "$dest" ]; then
    rm "$dest"
  elif [ -e "$dest" ]; then
    [ ! -e "$dest.bak" ] || { echo "$dest.bak already exists; move it first." >&2; exit 1; }
    mv "$dest" "$dest.bak"
  fi
  ln -s "$src" "$dest"
  echo "$dest -> $src"
done
