#!/usr/bin/env bash
# verify-gate.sh on long commands: each answer is right and comes inside the hook's own time limit, past which Claude Code
# runs the command unchecked. The rules themselves: test-verify-gate.sh.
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
# A long -<letters> word, then a flag: commit's -n is looked for once per word.
long=$(printf 'x%.0s' $(seq 20000))
cpu hcmd h1 "echo -$long; git commit -m x"; [ "$(<"$T/out")" = "{}" ] || fail "the gate refused a long -x word"
[ "$ms" -lt "$limit_ms" ] || fail "verify-gate used ${ms}ms of CPU on a long -x word"
cpu hcmd h1 "git commit -$long; git commit -n -m x"; has "$(<"$T/out")" "skips the repo's git hooks"
[ "$ms" -lt "$limit_ms" ] || fail "verify-gate used ${ms}ms of CPU on a long -x word before a flag"
# A long message of many git words naming core.hooksPath: the git config check tries one start, not one per git.
gx=$(printf 'git x %.0s' $(seq 20000)); cpu hcmd h1 "git commit -m \\\"$gx core.hooksPath\\\""; [ "$(<"$T/out")" = "{}" ] || fail "the gate refused a long message naming core.hooksPath"
[ "$ms" -lt "$limit_ms" ] || fail "verify-gate used ${ms}ms of CPU on many git words naming core.hooksPath"
# Many parts before a flag: repeated reads of the hooks path, distinct ones, short ones, and lines with a CR continued after a comment.
crl=$(for i in $(seq 8000); do printf 'a%d\\r b \\\\\\n# c; ' "$i"; done); rs=$(for i in $(seq 2000); do printf 'git config --get core.hooksPath %s\\n' "$i"; done)
for c in "$(printf 'git config --get core.hooksPath;%.0s' $(seq 3000))" "$rs" "$(printf 'x;%.0s' $(seq 60000))" "$crl"; do
  cpu hcmd h1 "${c}git commit -m x"; o=$(<"$T/out"); [ "$o" = "{}" ] || fail "the gate refused many parts: ${c:0:30}: ${o:0:200}"
  [ "$ms" -lt "$limit_ms" ] || fail "verify-gate used ${ms}ms of CPU on many parts: ${c:0:30}"
  cpu hcmd h1 "${c}git commit -m x --no-verify \\\\"; has "$(<"$T/out")" "skips the repo's git hooks"
  [ "$ms" -lt "$limit_ms" ] || fail "verify-gate used ${ms}ms of CPU on many parts before a flag: ${c:0:30}"
done
# Many git words before a setting that turns the hooks off: the skip patterns try one start per part, not one per git.
for w in ' git commit' ' git config' ' -xgit'; do gw=$(printf "$w%.0s" $(seq 3500)); cpu hcmd h1 "echo$gw; git config core.hooksPath /dev/null; git commit -m x"; has "$(<"$T/out")" "skips the repo's git hooks"
  [ "$ms" -lt "$limit_ms" ] || fail "verify-gate used ${ms}ms of CPU on many$w words"
done
# 28000 git words in one part before a commit: commit detection scans each part once, not once per git.
xs="echo$(printf ' git -C x%.0s' $(seq 28000)); git commit -m x"
cpu run s110 verified "$xs"; o=$(<"$T/out"); [ "$o" = "{}" ] || fail "28000 git words were refused: ${o:0:200}"
[ "$ms" -lt "$limit_ms" ] || fail "verify-gate used ${ms}ms of CPU on 28000 git words in one part"
# 60000 escapes before a flag, ending in a lone backslash: escapes resolve once, before the copies.
ea=$(printf '\\\\a%.0s' $(seq 60000))
x="echo $ea; git commit -m x --no-verify; echo \\\\"; for c in "run s78 verified"; do
  cpu $c "$x"; has "$(<"$T/out")" "skips the repo's git hooks"
  [ "$ms" -lt "$limit_ms" ] || fail "verify-gate used ${ms}ms of CPU on 60000 escapes: $c ${x: -12}"
done
# About 160 KB of redirect pairs, or of short lines, after a flag.
for x in "git commit -m x --no-verify; echo $(printf '>&%.0s' $(seq 80000))" "git commit -m x --no-verify $(printf 'a\\n%.0s' $(seq 80000))"; do
  cpu run s76 verified "$x"; has "$(<"$T/out")" "skips the repo's git hooks"
  [ "$ms" -lt "$limit_ms" ] || fail "verify-gate used ${ms}ms of CPU on many of ${x:27:9}"
done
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
