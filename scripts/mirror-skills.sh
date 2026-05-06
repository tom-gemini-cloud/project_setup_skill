#!/usr/bin/env bash
# Mirror canonical .agents/skills/ to .claude/skills/ so Claude Code can discover them.
# Run from anywhere in the repo. Re-run after cloning or after editing any SKILL.md.
set -euo pipefail

repo_root="$(cd "$(dirname "$0")/.." && pwd)"
src="$repo_root/.agents/skills"
dst="$repo_root/.claude/skills"

if [ ! -d "$src" ]; then
  echo "error: $src not found — run from a repo using this scaffold" >&2
  exit 1
fi

rm -rf "$dst"
mkdir -p "$repo_root/.claude"
cp -R "$src" "$repo_root/.claude/"

echo "mirrored .agents/skills/ -> .claude/skills/"
