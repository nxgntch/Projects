#!/usr/bin/env bash
# verify-gate.sh on long commands: each answer is right and comes inside the hook's own time limit, past which Claude Code
# runs the command unchecked. The rules themselves: test-verify-gate.sh. A refusal for skipping the hooks comes before the
# session's record of its hooks is read, so one kind of session is enough there; the other checks run in both.
. "$(dirname "$0")/lib.bash"
. "$ROOT/tests/verify-gate.bash"
# A command that commits nothing costs no quote-stripping: 20000 quoted words took about 8 s when every command paid it.
# The bound is on the gate's CPU time, 90% of the hook's own timeout (past it Claude Code stops the gate). CPU time, unlike wall time, does not grow
# when the suite runs side by side (fixed gate: 432 ms idle, 416 ms beside 4 busy loops); wall time failed pushes (3202 ms against 3 s, observation 0122).
limit_ms=$(python3 -I -c 'import json,sys; print(int(next(h["timeout"] for m in json.load(sys.stdin)["hooks"]["PreToolUse"] for h in m["hooks"] if "verify-gate.sh" in h["command"]) * 900))' < hooks/hooks.json)
# cpu CMD...: runs CMD here with stdout in $T/out, and sets ms to its user+sys CPU (digits only, so a decimal comma works too).
cpu() { local TIMEFORMAT='%3U %3S' u s; { time "$@" >"$T/out" 2>&3; } 3>&2 2>"$T/cpu"; read -r u s <"$T/cpu"; ms=$(( 10#${u//[!0-9]/} + 10#${s//[!0-9]/} )); }
# The canary runs as deep as run | gate: a pipeline into a function that starts bash.
busy() { bash -c 'i=0; while ((i<300000)); do ((i++)); done'; }
canary() { printf x | busy; }
cpu canary; [ "$ms" -gt 100 ] || fail "a busy loop read ${ms}ms of CPU: this bash or OS reports no child CPU time, so every timing check would pass"
big=$(printf ' \\"a\\"%.0s' $(seq 20000))
cpu run s16 plain "echo$big"; [ "$(<"$T/out")" = "{}" ] || fail "the gate refused a long echo"
[ "$ms" -lt "$limit_ms" ] || fail "verify-gate used ${ms}ms of CPU on a command that commits nothing"
# A commit with that many quoted words: its quotes are paired in one pass.
cpu run s17 verified "git commit -m x$big"; [ "$(<"$T/out")" = "{}" ] || fail "the gate refused a long commit"
[ "$ms" -lt "$limit_ms" ] || fail "verify-gate used ${ms}ms of CPU on a commit with 20000 quoted words"
# And with 13000 escaped quotes outside quotes (\"a\"), none of which opens a span.
esc=$(printf ' \\\\\\"a\\\\\\"%.0s' $(seq 13000)); cpu run s17 verified "git commit -m x$esc"; [ "$(<"$T/out")" = "{}" ] || fail "the gate refused a commit with escaped quotes"
[ "$ms" -lt "$limit_ms" ] || fail "verify-gate used ${ms}ms of CPU on a commit with 13000 escaped quotes"
# Both again with a non-ASCII letter in a UTF-8 locale (most machines), where bash's pattern replacement took tens of seconds.
if utf8=$(locale -a 2>/dev/null | grep -im1 'utf-\{0,1\}8$'); then
  for c in "echo$big é" "git commit -m x$big é"; do
    LC_ALL="$utf8" cpu run s17 verified "$c"; [ "$(<"$T/out")" = "{}" ] || fail "the gate refused a long command in $utf8: ${c:0:15}"
    [ "$ms" -lt "$limit_ms" ] || fail "verify-gate used ${ms}ms of CPU on a long command in $utf8: ${c:0:15}"
  done
fi
hooks_on; start "$H/p" h1
# A long -<letters> word is split at most where the folder's name is in it: the gate stays under its timeout.
long=$(printf 'x%.0s' $(seq 20000))
cpu hcmd h1 "echo -$long; git commit -m x"; [ "$(<"$T/out")" = "{}" ] || fail "the gate refused a long -x word"
[ "$ms" -lt "$limit_ms" ] || fail "verify-gate used ${ms}ms of CPU on a long -x word"
cpu hcmd h1 "echo -$long.githooks; git commit -m x"; has "$(<"$T/out")" "in the same call"
[ "$ms" -lt "$limit_ms" ] || fail "verify-gate used ${ms}ms of CPU on a long -x word naming the folder"
# Many 2>&1 stream copies: each is dropped once, not by rescanning the whole text.
many=$(printf 'echo 2>&1; %.0s' $(seq 5000)); cpu hcmd h1 "${many}cp x .githooks/pre-commit; git commit -m x"; has "$(<"$T/out")" "in the same call"
[ "$ms" -lt "$limit_ms" ] || fail "verify-gate used ${ms}ms of CPU on many 2>&1 copies"
# A long message of many git words naming core.hooksPath: the git config check tries one start, not one per git.
gx=$(printf 'git x %.0s' $(seq 20000)); cpu hcmd h1 "git commit -m \\\"$gx core.hooksPath\\\""; [ "$(<"$T/out")" = "{}" ] || fail "the gate refused a long message naming core.hooksPath"
[ "$ms" -lt "$limit_ms" ] || fail "verify-gate used ${ms}ms of CPU on many git words naming core.hooksPath"
# Many repeated parts: each distinct part is checked once (the two readings, and a trailing backslash copying both, repeat most of them).
for c in "$(printf 'git config --get core.hooksPath;%.0s' $(seq 3000))rm .githooks/pre-commit; git commit -m x" "$(printf 'x;%.0s' $(seq 20000))rm .githooks/pre-commit; git commit -m x \\\\"; do
  cpu hcmd h1 "$c"; has "$(<"$T/out")" "in the same call"
  [ "$ms" -lt "$limit_ms" ] || fail "verify-gate used ${ms}ms of CPU on many repeated parts: ${c:0:15}"
done
# Many /dev/null redirects on a part naming the hooks folder: dropped in one pass, not one rescan each.
dn="ls .githooks$(printf ' >/dev/null%.0s' $(seq 11000)); rm .githooks/pre-commit; git commit -m x"
cpu hcmd h1 "$dn"; has "$(<"$T/out")" "in the same call"
[ "$ms" -lt "$limit_ms" ] || fail "verify-gate used ${ms}ms of CPU on many /dev/null redirects"
# Many distinct lines, each with a CR and continued after a # comment: the CR copy and the parts check see each distinct part once.
crl=$(for i in $(seq 8000); do printf 'a%d\\r b \\\\\\n# c; ' "$i"; done)
for c in "run s104 verified" "hcmd h1"; do cpu $c "${crl}git commit -m x\\\\"; o=$(<"$T/out"); [ "$o" = "{}" ] || fail "the gate refused many CR lines: $c: ${o:0:200}"
  [ "$ms" -lt "$limit_ms" ] || fail "verify-gate used ${ms}ms of CPU on many CR lines: $c"
done
crp=$(printf 'a%d\\r;' $(seq 21000))   # 160 KB of distinct parts: the parts check tries its config regex only on a part naming config
for c in "run s105 verified" "hcmd h1"; do cpu $c "${crp}git commit -m x"; o=$(<"$T/out"); [ "$o" = "{}" ] || fail "the gate refused many CR parts: $c: ${o:0:200}"
  [ "$ms" -lt "$limit_ms" ] || fail "verify-gate used ${ms}ms of CPU on many distinct CR parts: $c"
done
cpu hcmd h1 "${crl}rm .githooks/pre-commit; git commit -m x"; has "$(<"$T/out")" "in the same call"
[ "$ms" -lt "$limit_ms" ] || fail "verify-gate used ${ms}ms of CPU on many CR lines before a hook change"
# A commit naming neither the hooks folder nor core.hooksPath skips the record loop's read check: no sort, cut or uniq
# starts (each process start costs, most on Windows).
pc=$(mktemp -d "$TMP/XXXXXX"); for x in sort cut uniq; do printf '#!/bin/sh\n: > "%s/ran"\nexec %s "$@"\n' "$pc" "$(command -v "$x")" > "$pc/$x"; chmod +x "$pc/$x"; done
printf '#!/bin/sh\ncase "$*" in *config*) : > "%s/ran" ;; esac\nexec %s "$@"\n' "$pc" "$(command -v grep)" > "$pc/grep"; chmod +x "$pc/grep"   # the transcript check greps on every call: only a grep for a git config counts
o=$(PATH="$pc:$PATH" hcmd h1 'git commit -m x'); [ "$o" = "{}" ] && [ ! -e "$pc/ran" ] || fail "a plain commit ran the record loop's read check or the parts check's grep: $o"
has "$(PATH="$pc:$PATH" hcmd h1 'git config --get core.hooksPath; rm .githooks/pre-commit; git commit -m x')" "in the same call"; [ -e "$pc/ran" ] || fail "the wrapped tools never ran: the check above proves nothing"
# Many unquoted git words before a trailing backslash: the skip-hooks checks see each distinct part once too, in either session.
gc=$(printf ' git commit%.0s' $(seq 3500))
for c in "run s72 verified" "hcmd h1"; do cpu $c "echo$gc; git config core.hooksPath /tmp/evil; git commit -m x; echo \\\\"; has "$(<"$T/out")" "in the same call"
  [ "$ms" -lt "$limit_ms" ] || fail "verify-gate used ${ms}ms of CPU on many git words: $c"
done
# Many distinct git config reads of core.worktree (about 610 KB): the parts check greps all parts at once, not a =~ per part.
xs="$(for i in $(seq 16000); do printf 'git config -l core.worktree \\"\\" %d; ' "$i"; done)git commit -m x"
cpu run s109 verified "$xs"; o=$(<"$T/out"); [ "$o" = "{}" ] || fail "many config reads were refused: ${o:0:200}"
[ "$ms" -lt "$limit_ms" ] || fail "verify-gate used ${ms}ms of CPU on 16000 distinct config reads"
# 28000 git words in one part before a commit: commit detection scans each part once, not once per git.
xs="echo$(printf ' git -C x%.0s' $(seq 28000)); git commit -m x"
cpu run s110 verified "$xs"; o=$(<"$T/out"); [ "$o" = "{}" ] || fail "28000 git words were refused: ${o:0:200}"
[ "$ms" -lt "$limit_ms" ] || fail "verify-gate used ${ms}ms of CPU on 28000 git words in one part"
# 60000 parts before a flag and a trailing backslash: the parts are split by tr, linear, not by a bash replacement.
xs="$(printf 'x;%.0s' $(seq 60000))git commit -m x --no-verify \\\\"
for c in "run s74 verified"; do cpu $c "$xs"; has "$(<"$T/out")" "skips the repo's git hooks"
  [ "$ms" -lt "$limit_ms" ] || fail "verify-gate used ${ms}ms of CPU on 60000 parts: $c"
done
# 60000 escapes before a flag, ending in a lone backslash: escapes resolve once, before the copies.
ea=$(printf '\\\\a%.0s' $(seq 60000))
x="echo $ea; git commit -m x --no-verify; echo \\\\"; for c in "run s78 verified"; do
  cpu $c "$x"; has "$(<"$T/out")" "skips the repo's git hooks"
  [ "$ms" -lt "$limit_ms" ] || fail "verify-gate used ${ms}ms of CPU on 60000 escapes: $c ${x: -12}"
done
# About 160 KB of redirect pairs or of short lines, ending in a lone backslash: the replacements run before the copies are made, lines turn into ; after repeats are dropped.
for x in "git commit -m x --no-verify; echo $(printf '>&%.0s' $(seq 80000)) \\\\" "git commit -m x --no-verify $(printf 'a\\n%.0s' $(seq 80000))\\\\"; do
  for c in "run s76 verified"; do cpu $c "$x"; has "$(<"$T/out")" "skips the repo's git hooks"
    [ "$ms" -lt "$limit_ms" ] || fail "verify-gate used ${ms}ms of CPU on many of ${x:27:9}: $c"
done; done
# Many git words on a continued line, which joins into one long part per reading: each pattern tries one start per part, not one per git.
for w in ' git commit' ' git config'; do gw=$(printf "$w%.0s" $(seq 3000)); for c in "run s75 verified" "hcmd h1"; do
  cpu $c 'echo \\\"x\"'"$gw"' \\\n'"$gw"'; git config core.hooksPath /tmp/evil; git commit -m x'; has "$(<"$T/out")" "in the same call"
  [ "$ms" -lt "$limit_ms" ] || fail "verify-gate used ${ms}ms of CPU on a continued line of$w words: $c"
done; done
# Many git-like words in one part: the -c core.hooksPath pattern and the parts check's git config pattern start at a part's start too.
xg="git commit -m x; echo$(printf ' -xgit%.0s' $(seq 20000))"
for c in "run s96 verified" "hcmd h1"; do cpu $c "$xg"; o=$(<"$T/out"); [ "$o" = "{}" ] || fail "the gate refused many -xgit words: $c: ${o:0:200}"
  [ "$ms" -lt "$limit_ms" ] || fail "verify-gate used ${ms}ms of CPU on many -xgit words: $c"
done
# Many distinct sets of the hooks path to the hooks folder: each value is checked once (the check forks).
hs=$(for i in $(seq 1000); do printf 'git config core.hooksPath .githooks 2>x%s; ' "$i"; done)
for c in "run s97 verified" "hcmd h1"; do cpu $c "${hs}git config core.hooksPath /tmp/evil; git commit -m x"; has "$(<"$T/out")" "in the same call"
  [ "$ms" -lt "$limit_ms" ] || fail "verify-gate used ${ms}ms of CPU on 1000 sets to the hooks folder: $c"
done
# Many distinct git config reads before a hooks change, with recorded hooks: the record loop matches the read pattern once per reading, not once per part.
rs=$(for i in $(seq 2000); do printf 'git config --get core.hooksPath %s\\n' "$i"; done)
cpu hcmd h1 "${rs}rm .githooks/pre-commit; git commit -m x"; has "$(<"$T/out")" "in the same call"
[ "$ms" -lt "$limit_ms" ] || fail "verify-gate used ${ms}ms of CPU on 2000 distinct reads"
# With recorded hooks, in a UTF-8 locale: a long commit with a non-ASCII letter, and many lines ending in a lone backslash.
if [ -n "${utf8-}" ]; then
  for c in "git commit -m x$big é" "$(printf 'echo a\\n%.0s' $(seq 2000))git commit -m é \\\\"; do
    LC_ALL="$utf8" cpu hcmd h1 "$c"; [ "$(<"$T/out")" = "{}" ] || fail "the gate refused a long command in $utf8 with recorded hooks: ${c:0:15}"
    [ "$ms" -lt "$limit_ms" ] || fail "verify-gate used ${ms}ms of CPU on a long command in $utf8 with recorded hooks: ${c:0:15}"
  done
fi
# A gh api write, and an echo naming the API.
P=$(mktemp -d "$TMP/XXXXXX"); git init -q "$P"; git -C "$P" remote add origin https://github.com/O/r.git
git -C "$P" config core.hooksPath .githooks
# A long call is refused inside the hook's time limit too: past it Claude Code runs the command unchecked.
CLAUDE_PROJECT_DIR="$P" cpu run s62 verified "gh api repos/O/r/contents/a -f m=x$big"; has "$(<"$T/out")" "git hooks never run"
[ "$ms" -lt "$limit_ms" ] || fail "verify-gate used ${ms}ms of CPU on a long gh api call"
# A command naming the API costs no quote pairing: 20000 quoted words beside the URL took about 7 s with it.
CLAUDE_PROJECT_DIR="$P" cpu run s89 verified "echo https://api.github.com/repos/O/r/contents/a$big"; [ "$(<"$T/out")" = "{}" ] || fail "the gate refused an echo naming the API"
[ "$ms" -lt "$limit_ms" ] || fail "verify-gate used ${ms}ms of CPU on a long command naming the API"
echo PASS
