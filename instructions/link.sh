#!/usr/bin/env bash
set -euo pipefail

source_file="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)/global.md"
[[ -f "$source_file" ]] || { echo "Missing $source_file" >&2; exit 1; }

targets=(
  "${CODEX_HOME:-$HOME/.codex}/AGENTS.md"
  "${CLAUDE_CONFIG_DIR:-$HOME/.claude}/CLAUDE.md"
  "${XDG_CONFIG_HOME:-$HOME/.config}/opencode/AGENTS.md"
)
if [[ -d "${PI_CODING_AGENT_DIR:-$HOME/.pi/agent}" ]]; then
  targets+=("${PI_CODING_AGENT_DIR:-$HOME/.pi/agent}/AGENTS.md")
fi

for target in "${targets[@]}"; do
  if [[ -L "$target" && "$target" -ef "$source_file" ]]; then
    echo "Linked $target"
  elif [[ -e "$target" || -L "$target" ]]; then
    echo "Kept existing $target" >&2
  else
    mkdir -p -- "$(dirname -- "$target")"
    ln -s "$source_file" "$target"
    echo "Created $target"
  fi
done
