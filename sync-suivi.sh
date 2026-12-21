#!/bin/sh
# A placer a la racine du clone du depot de donnees (suivi-data).
cd "$(dirname "$0")" || exit 1
LOG="${TMPDIR:-/tmp}/suivi-sync.log"
{
  date
  git add -A
  git diff --cached --quiet || git commit -m "PC $(date '+%F %T')"
  git pull --rebase --autostash || { git rebase --abort; exit 1; }
  git push
} >> "$LOG" 2>&1
