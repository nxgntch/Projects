#!/usr/bin/env bash
# checkpoint.sh — append one checkpoint line to the observation log's
# checkpoints.log: "YYYY-MM-DD HH:MM <note>", the date format skill-load.sh writes.
#
# Usage:
#   bash scripts/checkpoint.sh [note]     # note defaults to "no observations"
#
# The log root is the absolute path in PWF_OBSERVE_ROOT, as for the other
# scripts; this never creates it (init-workspace.sh does).

set -u

root="${PWF_OBSERVE_ROOT:-$HOME/.projects}"
note=$(printf '%s' "${1:-no observations}" | tr '\r\n' '  ')
case $root in
  (/*|[A-Za-z]:[/\\]*) ;;
  (*) echo "PWF_OBSERVE_ROOT must be an ABSOLUTE path, never relative to the cwd: got '$root'" >&2; exit 1 ;;
esac
if [ ! -d "$root/skill-observations" ]; then
  echo "STRUCTURE MISSING — expected '$root/skill-observations' (init-workspace.sh creates it)" >&2; exit 1
fi
printf '%s %s\n' "$(date '+%F %H:%M')" "$note" >> "$root/skill-observations/checkpoints.log"
