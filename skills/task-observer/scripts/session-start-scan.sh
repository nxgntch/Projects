#!/usr/bin/env bash
# session-start-scan.sh — the SKILL.md "Session start" scan of the observation
# log, as one command.
#
# Usage:
#   bash scripts/session-start-scan.sh [--full]
#
# The log root is the absolute path in PWF_OBSERVE_ROOT: the directory that
# holds skill-observations/. It is never resolved from the cwd, and may contain spaces.
#
# Prints, on stdout, in this order: any NOTE (including `NOTE: duplicate id NNNN: <a.md> <b.md>`) / LOST ENTRIES lines; the counts
# line (files, parsed, suspect, archive-suspect); the active principles'
# headings; and LAST one line per numbered entry whose header opens on line 1
# (after a BOM), in glob order:
#   <file> | status: <v> | skill: <v> | proposes_skill: <v> | title: <v>
# A value is the text after `key:`, minus a trailing `\r` and, unless it opens
# with a quote, a ` # comment`; an empty or absent one reads `(none)`. --full
# keeps the whole-frontmatter print instead: the frontmatter of every numbered
# entry, each header followed by one `---` line. Appends one line to
# skill-observations/checkpoints.log:
#   YYYY-MM-DD HH:MM [<cwd's last segment>] session-start scan: files=N parsed=N principles=N
#
# Exit status:
#   0  the scan ran (NOTE lines are findings, not failures)
#   1  SCAN COMMAND BROKEN — numbered files exist but no header parsed; the
#      scan halts there, before the checkpoint line and the content print
#   2  refused: a PWF_OBSERVE_ROOT that is not an absolute path or has no
#      skill-observations/, or an argument other than --full
#   any other non-zero status is the content print's own (the counts and the
#   checkpoint line above it already ran) — a refused or failed print is
#   never an empty log
#
# This is the scan upstream's SKILL.md ran inline. Its default print is
# shorter than upstream's, one line per entry; --full keeps upstream's. It
# moved into a file for two reasons. A reader can review it
# here, line by line, instead of as one block of awk regexes inside a numbered
# step. And it no longer travels through the agent's Bash tool as text: on a
# host whose tool halves runs of backslashes (Git for Windows' bash fed one
# `-c` argument), the suspect program's `\\` runs arrived altered, the program
# stopped compiling, and `suspect` read 0 with an error on stderr. A file
# read by bash arrives exact; the one-line invocation carries no backslash.
#
# bash, not sh: the invocation names bash, and every snippet in this skill is
# bash. Runs on bash 3.2 (stock macOS): case patterns are parenthesised.

set -u

case "$#:${1-}" in
  (0:) full= ;;
  (1:--full) full=1 ;;
  (*) echo "usage: bash scripts/session-start-scan.sh [--full]" >&2; exit 2 ;;
esac

. "$(dirname "$0")/observe-env.sh"
# A Windows drive path (C:/... or C:\...) is absolute there and is used as
# given: Git Bash's find, awk and dirname accept it, and the paths the scan
# prints keep the form the pin used.
observe_root_or_exit

# Every expansion of $root, $d and $p stays double-quoted: the pinned path
# routinely contains a space.
d="$LOG_DIR"
if [ ! -d "$d" ]; then
  echo "no observation log at '$d' — run scripts/init-workspace.sh first" >&2; exit 2
fi

# --- counts -------------------------------------------------------------------
# n: numbered, non-empty files — what the parse can read. Counted from the
# literal path, independent of $d, so the guard below compares two numbers
# derived by different means.
n=$(find "$OBS_DIR/observation-log" -maxdepth 1 -name '[0-9]*.md' ! -empty | wc -l | tr -d ' ')
# parsed: files whose header opens on line 1 (after a UTF-8 BOM, if any) and
# closes with a second `---`. Counted by its own command, never inside the
# printing loop.
parsed=$(LC_ALL=C find "$d" -maxdepth 1 -name '[0-9]*.md' -exec awk 'FNR==1 {sub(/^\357\273\277/, ""); fm=/^---[[:space:]]*$/; if (!fm) nextfile; next} fm && /^---[[:space:]]*$/ {print FILENAME; nextfile}' {} + | wc -l | tr -d ' ')

# --- suspect: headers that look like invalid YAML by shape (a floor) ----------
# The awk program `sus` is assembled from the named parts below, then run
# once over the active directory and once over archive/. One rule per line
# of the program, each printing the file name at its first hit:
#   1. line 1 opens the header (state resets per file, so an unclosed header
#      cannot leak into the next file under find -exec … +)
#   2. the closing `---` ends the header
#   3. a plain (unquoted) value holding `: `
#   4. text after a closing quote, double- or single-quoted
#   5. a value opening with a backtick, @ or %
#   6. a double-quoted value holding an escape YAML does not define
#   7. a [ … ] list whose unquoted part holds a colon
# Every rule allows any number of spaces after the key's colon and any
# &anchor / !tag before the value. The program holds no literal brace pair:
# find -exec … {} + would replace it.
key='^[a-z_]+:[ ]+([&!][^[:space:]]*[[:space:]]+)*'   # a key, its spaces, any &anchor or !tag
hx='[[:xdigit:]]'   # one hex digit
# cut_short N: N hex digits cut short — k hex digits (k < N), then a non-hex
# character, as one alternation: cut_short 2 is `[^h]|h[^h]`, h being $hx.
cut_short() {
  local k i pre alt=
  for ((k = 0; k < $1; k++)); do
    pre=
    for ((i = 0; i < k; i++)); do pre="$pre$hx"; done
    alt="$alt${alt:+|}$pre[^[:xdigit:]]"
  done
  printf '%s' "$alt"
}
# The escapes a double-quoted YAML scalar defines: one character from the set,
# or \x, \u, \U followed by exactly 2, 4 and 8 hex digits.
esc_ok='\\[0abtnvfre \t\r"\/\\N_LP]|\\x'"$hx$hx"'|\\u'"$hx$hx$hx$hx"'|\\U'"$hx$hx$hx$hx$hx$hx$hx$hx"
# What follows a backslash in an undefined escape: a character outside the
# set, or \x, \u, \U with too few hex digits.
esc_bad='[^0abtnvfre \t\r"\/\\N_LPxuU]|x('"$(cut_short 2)"')|u('"$(cut_short 4)"')|U('"$(cut_short 8)"')'
sus='FNR==1 {sub(/^\357\273\277/, ""); fm = (/^---[[:space:]]*$/ ? 1 : 0); if (!fm) nextfile; next}
  fm && /^---[[:space:]]*$/ {fm=0; nextfile}
  fm && /'"$key"'[^"\047[{|>#&![:space:]].*: / {print FILENAME; nextfile}
  fm && /'"$key"'("([^"\\]|\\.)*"[[:space:]]*[^[:space:]#]|\047([^\047]|\047\047)*\047([[:space:]]+[^[:space:]#]|[^[:space:]#\047]))/ {print FILENAME; nextfile}
  fm && /'"$key"'[`@%]/ {print FILENAME; nextfile}
  fm && /'"$key"'"([^"\\]|('"$esc_ok"'))*\\('"$esc_bad"')/ {print FILENAME; nextfile}
  fm && /^[a-z_]+:[ ]+\[/ {v=$0; sub(/^[a-z_]+:[ ]+/,"",v); gsub(/"([^"\\]|\\.)*"/,"",v); gsub(/\047[^\047]*\047/,"",v); sub(/[[:space:]]#.*/,"",v); if (v ~ /:/) {print FILENAME; nextfile}}'
suspect=$(LC_ALL=C find "$d" -maxdepth 1 -name '[0-9]*.md' -exec awk "$sus" {} + | wc -l | tr -d ' ')
a_sus=0; [ -d "$d/archive" ] && a_sus=$(LC_ALL=C find "$d/archive" -maxdepth 1 -name '*.md' -exec awk "$sus" {} + | wc -l | tr -d ' ')   # archive/ may not exist yet

# --- principles: count the headings under `## Active Principles` --------------
# A fenced block is skipped, so a template inside the file is not a principle.
p="$OBS_DIR/cross-cutting-principles.md"
pa='/^(\140\140\140|~~~)/ {f=!f} f {next} /^## Active Principles/ {a=1; h=1; next} a && /^## / {a=0}'
pr=absent; [ -f "$p" ] && pr=$(awk "$pa"' a && /^### / {n++} END {print (h ? n+0 : "unparsed")}' "$p")
[ "$pr" = unparsed ] && echo "NOTE: the principles file has no '## Active Principles' heading — 'could not parse', not 'no principles'; read it directly"

# --- the guard: files present and nothing parsed is a broken command ----------
# The sync pushes only a root inside its clone (hooks/observe-sync.sh stop).
clone="${PWF_OBSERVE_CLONE:-$root}"
if [ -n "${PWF_OBSERVE_REMOTE:-}" ] && ! in_clone "$clone" "$root"; then
  echo "NOTE: PWF_OBSERVE_REMOTE is set but $root is not inside the clone at $clone (PWF_OBSERVE_CLONE), so this log will not sync: point PWF_OBSERVE_CLONE at the clone that holds it, or push the observations by hand"
fi
# A session opened at the parent of the clones gets an empty default log while the real one sits under or beside the working folder.
if [ "$n" -eq 0 ]; then
  for f in "$PWD"/*/observation/skill-observations/observation-log/[0-9]*.md "$PWD"/../*/observation/skill-observations/observation-log/[0-9]*.md \
           "$PWD"/*/skill-observations/observation-log/[0-9]*.md "$PWD"/../*/skill-observations/observation-log/[0-9]*.md; do
    [ -s "$f" ] && echo "NOTE: this log is empty, but $(cd "${f%/skill-observations/*}" && pwd) holds one: write that path as the first line of $root_set/redirect so every script and hook uses it (a variable you export reaches only your own commands)" && break
  done
fi
if [ "$n" -gt 0 ] && [ "$parsed" -eq 0 ]; then echo "SCAN COMMAND BROKEN — $n files present, 0 headers parsed"; exit 1; fi

# --- findings ----------------------------------------------------------------
# Lost entries: a zero-byte numbered file, or one with no opening `---`.
lost=$( { find "$d" -maxdepth 1 -name '[0-9]*.md' -empty; LC_ALL=C find "$d" -maxdepth 1 -name '[0-9]*.md' ! -empty -exec awk 'FNR==1 {sub(/^\357\273\277/, ""); if (!/^---[[:space:]]*$/) print FILENAME; nextfile}' {} +; } | sed 's|.*/||' | LC_ALL=C sort | tr '\n' ' ')
[ -n "$lost" ] && echo "LOST ENTRIES — no header, an interrupted write; report each, never reuse or delete: $lost"
# Two files sharing an id (parallel sessions issued the same one): name each id once.
( cd "$d" && for f in [0-9]*.md; do [ -e "$f" ] && echo "${f%%-*} $f"; done ) | LC_ALL=C sort | awk '{ids[$1] = ids[$1] " " $2; c[$1]++} END {for (i in c) if (c[i] > 1) print "NOTE: duplicate id " i ":" ids[i]}' | LC_ALL=C sort
# Headers that did not parse, by name: no opening, or no closing `---`.
[ "$parsed" -lt "$n" ] && echo "NOTE: $((n - parsed)) of $n headers did not parse (no opening or no closing ---):" && LC_ALL=C find "$d" -maxdepth 1 -name '[0-9]*.md' -exec awk 'FNR==1 {if (NR>1 && fm) print f; f=FILENAME; sub(/^\357\273\277/, ""); fm=/^---[[:space:]]*$/; if (!fm) {print f; nextfile}; next} fm && /^---[[:space:]]*$/ {fm=0; nextfile} END {if (fm) print f}' {} +
[ "$suspect" -gt 0 ] || [ "$a_sus" -gt 0 ] && echo "NOTE: $suspect of $n headers (and $a_sus in archive/) look like invalid YAML (an unquoted ': ', text after a closing quote, a value opening with a backtick, @ or %, an undefined escape, a colon in an unquoted list entry) — quote or fix them (references/file-format.md)"
printf 'files: %s  parsed: %s  suspect (awk, a floor): %s  archive-suspect: %s\n' "$n" "$parsed" "$suspect" "$a_sus"

# --- the trace: one line per session, with date, time and source -------------
printf '%s [%s] session-start scan: files=%s parsed=%s principles=%s\n' "$(date '+%F %H:%M')" "${PWD##*/}" "$n" "$parsed" "$pr" \
  >> "$OBS_DIR/checkpoints.log"

# --- content: printed with the headers below ---------------------------------
# The active principles' headings.
[ -f "$p" ] && awk "$pa"' a && /^### / {sub(/\r$/, ""); print}' "$p"
# LAST: one line per numbered entry, or with --full its whole frontmatter; one
# awk for the whole set over the directory's own glob (no word splitting of a
# spaced path). This is the only half a content classifier can refuse, so
# everything above has already run when it is.
( export LC_ALL=C; [ "$n" -eq 0 ] || { cd "$d" && if [ -n "$full" ]; then awk 'FNR==1 && NR>1 && fm {print "---"}
    FNR==1 {sub(/^\357\273\277/, ""); fm=/^---[[:space:]]*$/; if (!fm) {print "---"; nextfile}; print "# " FILENAME; next}
    fm && /^---[[:space:]]*$/ {fm=0; print "---"; nextfile}
    fm
    END {if (fm) print "---"}' [0-9]*.md
  else awk 'function emit() {
      if (fm) printf "%s | status: %s | skill: %s | proposes_skill: %s | title: %s\n", fn, g("status"), g("skill"), g("proposes_skill"), g("title")
      fm = 0
    }
    function g(k) {return (k in v) ? v[k] : "(none)"}
    FNR==1 {emit(); fn=FILENAME; sub(/^\357\273\277/, ""); fm=/^---[[:space:]]*$/; if (!fm) nextfile; split("", v); blk=0; next}
    fm && /^---[[:space:]]*$/ {emit(); nextfile}
    fm && blk && /^[[:space:]]+-[[:space:]]/ {x=$0; sub(/^[[:space:]]+-[[:space:]]*/, "", x); sub(/\r$/, "", x); v["skill"] = (v["skill"] == "(none)" ? x : v["skill"] ", " x); next}
    fm && /^[A-Za-z_]/ {blk=0}
    fm && /^(status|skill|proposes_skill|title):/ {
      k=$0; sub(/:.*/, "", k)
      if (!(k in v)) {
        x=$0; sub(/^[a-z_]+:[ ]*/, "", x); sub(/\r$/, "", x)
        if (x !~ /^["\047]/) {sub(/^#.*/, "", x); sub(/[[:space:]]+#.*/, "", x)}
        sub(/[[:space:]]+$/, "", x); v[k] = (x == "" ? "(none)" : x); if (k == "skill" && x == "") blk=1
      }
    }
    END {emit()}' [0-9]*.md
  fi; } )
