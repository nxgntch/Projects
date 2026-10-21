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

. "$(dirname "$0")/observe-env.sh"
observe_root_or_exit
note=$(printf '%s' "${1:-no observations}" | tr '\r\n' '  ')
if [ ! -d "$OBS_DIR" ]; then
  echo "STRUCTURE MISSING — expected '$OBS_DIR' (init-workspace.sh creates it)" >&2; exit 1
fi
printf '%s %s\n' "$(date '+%F %H:%M')" "$note" >> "$OBS_DIR/checkpoints.log"
