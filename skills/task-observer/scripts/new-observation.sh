#!/usr/bin/env bash
# new-observation.sh — derive the next observation id AND create the file,
# as one command that cannot be split.
#
# Usage:
#   bash scripts/new-observation.sh <slug> [-]
#
#   <slug>            kebab-case, no id prefix, no extension ("short-slug")
#   -                 read the whole file from stdin: its first frontmatter id:
#                     line gets the issued id; a body without status: or with an
#                     empty siblings_checked: is refused before any id is claimed
#
# The log root is the absolute path in PWF_OBSERVE_ROOT: the directory that
# holds skill-observations/. It is never resolved from the cwd.
#
# Prints the created file's absolute path on stdout (one line) and exits 0.
# Any guard firing prints its message on stderr and exits 1 with NO file
# created (a relative log root exits 2); a failed floor write only prints a NOTE: (the file exists, exit 0). Write the observation body into the printed path, with the id
# from its NNNN- prefix in the `id:` field — copied, never retyped.
#
# Deriving the id and creating the file are one command, so an id can't be
# carried in memory to a later write; two writers at once never share one.
# Steps: archive stale resolved files → next id → claim it → create → floor.
#
# bash, not sh: the `10#` arithmetic is a bash extension. Runs on bash 3.2
# (stock macOS): case patterns are parenthesised for that reason.

set -u

slug="${1:-}"
. "$(dirname "$0")/observe-env.sh"

if [ -z "$slug" ]; then
  echo "usage: new-observation.sh <slug>  (log root: PWF_OBSERVE_ROOT)" >&2; exit 1
fi
case $slug in
  (*[!a-z0-9-]*|-*|*-|*--*|"")
    echo "slug must be kebab-case (a-z, 0-9, single hyphens): got '$slug'" >&2; exit 1 ;;
esac
case $slug in
  ([0-9][0-9][0-9][0-9]-*) echo "slug must not start with an id prefix: got '$slug'" >&2; exit 1 ;;
esac
observe_root_or_exit

d="$LOG_DIR"   # may contain a space: every expansion stays quoted
if [ ! -d "$d" ] || [ ! -d "$d/archive" ]; then
  echo "STRUCTURE MISSING — expected '$d' and '$d/archive' (init-workspace.sh creates them); HALT and re-probe, never recreate from here" >&2
  exit 1
fi

today=$(date +%F)

body=
case ${2-} in
  ("") ;;
  (-)
    body=$(cat)
    why=$(printf '%s\n' "$body" | awk 'NR==1 {if (!/^---[[:space:]]*$/) {print "the first line is not ---"; bad=1; exit}; next}
      /^---[[:space:]]*$/ {done=1; exit}
      /^id:/ {id=1}
      /^status:/ {v=$0; sub(/^status:[[:space:]]*/, "", v); sub(/^#.*/, "", v); sub(/[[:space:]]+#.*$/, "", v); sub(/[[:space:]]+$/, "", v); if (v != "") st=1}
      /^siblings_checked:/ {v=$0; sub(/^siblings_checked:[[:space:]]*/, "", v); sub(/^#.*/, "", v); sub(/[[:space:]]+#.*$/, "", v); sub(/[[:space:]]+$/, "", v); sb=(v != "" && v != "\"\"" && v != "\047\047")}
      END {if (bad) exit; if (!done) print "the frontmatter is not closed with ---"; else if (!id) print "no id: line";
           else if (!st) print "no status: value"; else if (!sb) print "siblings_checked: is missing or empty"}')
    if [ -n "$why" ]; then
      echo "BODY REFUSED — $why" >&2; exit 1
    fi ;;
  (*) echo "usage: new-observation.sh <slug> [-]  (- reads the file from stdin)" >&2; exit 1 ;;
esac

# --- archival sweep: stale resolved files move before the id is read --------
n_files=$(find "$d" -maxdepth 1 -name '[0-9]*.md' ! -empty | wc -l | tr -d ' ')   # a zero-byte file gives awk no line to count
seen=$(cd "$d" && awk 'FNR==1 {n++; nextfile} END {print n+0}' [0-9]*.md 2>/dev/null)   # files the sweep's glob reaches, counted apart from the sweep
if [ "$n_files" -gt 0 ] && [ "${seen:-0}" -eq 0 ]; then
  echo "ARCHIVAL SWEEP BROKEN — $n_files files present, 0 examined" >&2; exit 1
fi
# one awk for the whole set (a process per file crosses a tool timeout on a
# large log); one mv per stale resolved file, bounded by the files due
( cd "$d" && LC_ALL=C awk -v today="$today" "$STATUS_AWK"'FNR==1 {st=""; r=""; sub(/^\357\273\277/, ""); fm=/^---[[:space:]]*$/; if (!fm) nextfile; next}
    fm && /^---[[:space:]]*$/ {if (st ~ /^(actioned|declined|superseded)$/ && r ~ /^[0-9][0-9][0-9][0-9]-[0-9][0-9]-[0-9][0-9]$/ && r < today) print FILENAME; nextfile}
    fm && /^status:/ {st=fm_status($0)}
    fm && /^resolved:/ {r=$2; sub(/\r$/, "", r)}' [0-9]*.md 2>/dev/null | while IFS= read -r x; do
      mv -n "$x" archive/ 2>/dev/null   # -n: never overwrite a same-named archived file
      if [ -e "$x" ]; then
        if [ -e "archive/$x" ]; then echo "NOTE: $x not archived — archive/$x already exists; compare the two copies by hand" >&2
        else echo "NOTE: $x not archived — the move failed" >&2; fi
      fi
    done )

# --- id: max of active prefixes, archive prefixes and the floor, plus one ---
# Globs and builtins list the files, never `ls`: a profile alias or function
# can rebind that word. The floor is read as digits only (a CRLF or padded
# file still reads), and 10# keeps a zero-padded number out of octal.
floor=$(sed '1!d; s/[^0-9]//g' "$d/archive/.id-floor" 2>/dev/null); floor=$((10#${floor:-0}))
# Up to three attempts, a second apart: a writer running at the same moment
# can create a file between the listing and find's count; a broken listing
# disagrees every time.
for attempt in 1 2 3; do
  ids=$(for p in "$d"/[0-9]*.md "$d"/archive/[0-9]*.md; do [ -e "$p" ] && printf '%s\n' "${p##*/}"; done | grep -oE '^[0-9]+')
  [ "$(printf '%s' "$ids" | grep -c .)" -eq "$(find "$d" "$d/archive" -maxdepth 1 -name '[0-9]*.md' | wc -l)" ] && break
  if [ "$attempt" -eq 3 ]; then
    echo "ID COMMAND BROKEN — the listing and find disagree on the prefixed files" >&2; exit 1
  fi
  sleep 1
done
hi=$(printf '%s\n' "$ids" | sort -n | tail -1); hi=$((10#${hi:-0}))
if [ "$hi" -lt "$floor" ]; then
  echo "NOTE: highest file id $hi is below .id-floor $floor — ids issued without a file; the new id goes above the floor" >&2
fi
next_id=$(( (hi > floor ? hi : floor) + 1 ))
prefix=$(printf '%04d' "$next_id")

# floor-staleness note: the floor lags the directory when an issuer skipped
# the floor write. Harmless here (max-of-three absorbs it) but worth a line,
# because a lagging floor is the precondition for a restart once the active
# directory is archived down.
top_active=$(for p in "$d"/[0-9]*.md; do [ -e "$p" ] && printf '%s\n' "${p##*/}"; done | grep -oE '^[0-9]+' | sort -n | tail -1)
if [ -s "$d/archive/.id-floor" ] && [ -n "${top_active:-}" ] && [ "$floor" -lt "$((10#$top_active))" ] \
   && [ ! -e "$d/archive/.id-claims/$(printf '%04d' "$((10#$top_active))")" ]; then   # a claimed id is a writer still running, not a skip
  echo "NOTE: .id-floor ($floor) is below the highest active id ($((10#$top_active))) — an issuer skipped the floor write; corrected now" >&2
fi

# --- claim the NUMBER atomically ---------------------------------------------
# Two writers running at once derive the same number from the same listing,
# and the guard below cannot see a file the other has not created yet. The
# claim is a noclobber create of an empty marker named by the number alone,
# so exactly one writer gets each number; the other moves up one and tries
# again. Markers are never removed (nothing here needs delete permission),
# and a marker left by a run that stopped before its create only leaves a
# gap in the ids.
c="$d/archive/.id-claims"
mkdir -p "$c" || { echo "CLAIM DIR FAILED — cannot create '$c'" >&2; exit 1; }
tries=0
until (set -C; : > "$c/$prefix") 2>/dev/null; do
  tries=$((tries + 1))
  if [ "$tries" -ge 100 ]; then
    echo "CLAIM FAILED — 100 consecutive numbers up to $next_id already claimed under '$c'" >&2; exit 1
  fi
  next_id=$((next_id + 1)); prefix=$(printf '%04d' "$next_id")
done

# --- collision guard on the id PREFIX, across active and archive ------------
# Two writers deriving the same number with different slugs produce two
# different paths; a path check passes both. The invariant is a unique
# number, so the guard is keyed on the number.
if [ -n "$(find "$d" -maxdepth 2 -name "${prefix}-*.md")" ]; then
  echo "COLLISION — id $next_id already used; re-derive (re-run this script)" >&2; exit 1
fi

# --- noclobber create: never truncate an existing file ----------------------
f="$d/${prefix}-${slug}.md"
if ! (set -C; : > "$f") 2>/dev/null; then
  echo "CREATE FAILED — $f exists or is unwritable" >&2; exit 1
fi

[ -z "$body" ] || printf '%s\n' "$body" | awk -v id="$prefix" 'NR>1 && !fmdone && /^---[[:space:]]*$/ {fmdone=1}
  NR>1 && !fmdone && !set && /^id:/ {print "id: " id (/\r$/ ? "\r" : ""); set=1; next} {print}' > "$f" \
  || { echo "WRITE FAILED — $f was created but its body could not be written" >&2; exit 1; }

# --- floor write, after the create: never lower (next_id > floor) ------------
# The floor takes the highest CLAIMED number, not only this run's: a writer
# that finished first must not be left above the floor by a slower one.
top_claim=$(for p in "$c"/[0-9]*; do [ -e "$p" ] && printf '%s\n' "${p##*/}"; done | sort -n | tail -1)
top_claim=$((10#${top_claim:-0})); [ "$top_claim" -gt "$next_id" ] || top_claim=$next_id
printf '%s\n' "$top_claim" > "$d/archive/.id-floor" || echo "NOTE: floor write failed — $d/archive/.id-floor (the file $f exists; ids also come from the files; fix the floor by hand)" >&2

printf '%s\n' "$f"
