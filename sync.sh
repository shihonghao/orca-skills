#!/usr/bin/env bash
# 把库里的自写规则同步到 Orca bot 目录。用法：./sync.sh [--dry-run]
set -euo pipefail
cd "$(dirname "$0")"
BOTS="${ORCA_BOTS:-$HOME/.orca/bots}"
DRY="${1:-}"
while IFS=$'\t' read -r skill bot; do
  [ -z "$skill" ] && continue
  src="skills/$skill/SKILL.md"
  dst="$BOTS/$bot/skills/$skill/SKILL.md"
  if [ "$DRY" = "--dry-run" ]; then
    if cmp -s "$src" "$dst" 2>/dev/null; then echo "same    $skill -> $bot"; else echo "would-sync $skill -> $bot"; fi
  else
    mkdir -p "$(dirname "$dst")"
    cp "$src" "$dst"
    echo "synced  $skill -> $bot"
  fi
done < manifest.tsv
