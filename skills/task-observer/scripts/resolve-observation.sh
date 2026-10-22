#!/usr/bin/env bash
# resolve-observation.sh — close one observation: set status:, resolved: and
# resolution: in its frontmatter and change nothing else.
#
# Usage:
#   bash scripts/resolve-observation.sh <id> <actioned|declined|superseded> "<resolution>"
#
#   <id>          the entry's number, padded or not (11 or 0011), or its file name
#                 (0011-x.md) when two files share the number
#   <resolution>  one line: what was done and where it now lives; stored
#                 literally as a double-quoted YAML string
#
# The log root is the absolute path in PWF_OBSERVE_ROOT, as for the other
# scripts. Prints the file's path and exits 0; any refusal prints why on
# stderr, exits 1 (2 for a relative log root) and leaves the file unchanged.

set -u

id="${1:-}"; status="${2:-}"; resolution="${3-}"
. "$(dirname "$0")/observe-env.sh"

case $id in
  (*.md) name=$id; id=${id%%-*} ;;
esac
case $id in
  (""|*[!0-9]*) echo "usage: resolve-observation.sh <id|file-name> <actioned|declined|superseded> \"<resolution>\"" >&2; exit 1 ;;
esac
case $status in
  (actioned|declined|superseded) ;;
  (*) echo "status must be actioned, declined or superseded: got '$status'" >&2; exit 1 ;;
esac
if [ -z "$resolution" ]; then echo "the resolution is empty: say what was done and where it lives" >&2; exit 1; fi
case $resolution in
  (*"
"*) echo "the resolution must be one line" >&2; exit 1 ;;
esac
observe_root_or_exit
d="$LOG_DIR"
if [ ! -d "$d" ]; then
  echo "STRUCTURE MISSING — expected '$d' (init-workspace.sh creates it)" >&2; exit 1
fi

prefix=$(printf '%04d' "$((10#$id))")
f=; n=0
for p in "$d/$prefix"-*.md; do [ -e "$p" ] && { [ -z "${name:-}" ] || [ "${p##*/}" = "$name" ]; } && { f=$p; n=$((n + 1)); }; done
if [ "$n" -ne 1 ]; then echo "expected one open-log file for id $prefix, found $n${name:+ named $name}$([ "$n" -gt 1 ] && echo "; pass the file name instead (e.g. $prefix-a.md)")" >&2; exit 1; fi

# Frontmatter only; keys match with a trailing CR ignored (a file saved on Windows).
current=$(awk "$STATUS_AWK"'NR==1 {next} /^---\r?$/ {exit} /^status:/ {print fm_status($0); exit}' "$f")
case $current in
  (actioned|declined|superseded) echo "$f is already $current; reopen it by hand if that is wrong" >&2; exit 1 ;;
esac

esc=$(printf '%s' "$resolution" | sed 's/\\/\\\\/g; s/"/\\"/g')
today=$(date +%F)
tmp="$f.tmp"
# The resolution reaches awk through the environment: -v would undo its backslash escapes.
RES="\"$esc\"" awk -v st="$status" -v day="$today" '
  function put(k, v) { print k ": " v cr; seen[k] = 1 }
  NR==1 { cr = /\r$/ ? "\r" : ""; print; next }
  !done && /^---\r?$/ { for (i = 1; i <= 3; i++) if (!(key[i] in seen)) print key[i] ": " want[key[i]] cr; done = 1; print; next }
  !done && /^status:/ { put("status", st); next }
  !done && /^resolved:/ { put("resolved", day); next }
  !done && /^resolution:/ { put("resolution", res); next }
  { print }
  BEGIN { res = ENVIRON["RES"]; want["status"] = st; want["resolved"] = day; want["resolution"] = res
          key[1] = "status"; key[2] = "resolved"; key[3] = "resolution" }
  END { if (!done) exit 3 }
' "$f" > "$tmp" && mv "$tmp" "$f" || { rm -f "$tmp"; echo "REFUSED — $f has no frontmatter closed by ---, or could not be written; it is unchanged" >&2; exit 1; }
printf '%s\n' "$f"
