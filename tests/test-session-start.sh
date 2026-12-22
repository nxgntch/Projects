#!/usr/bin/env bash
# Session start injects the workflow contract in both formats, even with no plan; test-drift.sh checks its size budget.
. "$(dirname "$0")/lib.bash"
T=$(mktemp -d "$TMP/XXXXXX"); cd "$T"
c=$(bash "$ROOT/hooks/superpowers-session-start.sh" claude | json '["hookSpecificOutput"]["additionalContext"]')
has "$c" "Default workflow"; has "$c" using-superpowers
has "$(bash "$ROOT/hooks/superpowers-session-start.sh" | json '["additional_context"]')" "Default workflow"
# A broken PATH (no bash, no cat to find) still injects the contract.
has "$(PATH=/nonexistent "$BASH" "$ROOT/hooks/superpowers-session-start.sh" claude 2>/dev/null | json '["hookSpecificOutput"]["additionalContext"]')" "Default workflow"
# The code-graph rule is injected only where a graph exists, in the cwd or (Cursor's user-level hooks) CURSOR_PROJECT_DIR.
G=$(mktemp -d "$TMP/XXXXXX"); mkdir -p "$G/graphify-out"; touch "$G/graphify-out/graph.json"
c=$(cd "$G" && bash "$ROOT/hooks/superpowers-session-start.sh" claude | json '["hookSpecificOutput"]["additionalContext"]')
has "$c" "## Code graph"; has "$c" "## Implementation"
has "$(cd / && CURSOR_PROJECT_DIR="$G" bash "$ROOT/hooks/superpowers-session-start.sh" | json '["additional_context"]')" "## Code graph"
N=$(mktemp -d "$TMP/XXXXXX")
c=$(cd "$N" && bash "$ROOT/hooks/superpowers-session-start.sh" claude | json '["hookSpecificOutput"]["additionalContext"]')
lacks "$c" "## Code graph"; has "$c" "## Implementation (ponytail)"; lacks "$c" "## Planning on disk"
# A session opened at the parent of this repo's clone skips the clone's own SessionStart setup: the hook turns the clone's
# git hooks on itself (an agent in auto mode may be refused that command) and says so, once.
W=$(mktemp -d "$TMP/XXXXXX"); git init -q "$W/p"; git -C "$W/p" remote add origin "https://github.com/$(get plugin.repo).git"; mkdir "$W/p/.githooks" "$W/p/hooks"; touch "$W/p/.githooks/pre-push" "$W/p/hooks/contract.md"
c=$(cd "$W" && bash "$ROOT/hooks/superpowers-session-start.sh" claude | json '["hookSpecificOutput"]["additionalContext"]')
has "$c" "./p: turned its git hooks on"; has "$c" "README section \"Using it with graphify\""
[ "$(git -C "$W/p" config core.hooksPath)" = .githooks ] || fail "session start left ./p's git hooks off"
lacks "$(cd "$W" && bash "$ROOT/hooks/superpowers-session-start.sh" claude | json '["hookSpecificOutput"]["additionalContext"]')" "git hooks"
# When the write fails (here a held config lock), the step is named instead.
git init -q "$W/q"; git -C "$W/q" remote add origin "git@github.com:$(get plugin.repo).git"; mkdir "$W/q/.githooks" "$W/q/hooks"; touch "$W/q/.githooks/pre-push" "$W/q/hooks/contract.md" "$W/q/.git/config.lock"
has "$(cd "$W" && bash "$ROOT/hooks/superpowers-session-start.sh" claude | json '["hookSpecificOutput"]["additionalContext"]')" "./q: git hooks are off (its own session setup did not run): git -C ./q config core.hooksPath .githooks"
# A repo can copy those two files but not its clone's origin: one with another owner, or none, is only named.
X=$(mktemp -d "$TMP/XXXXXX"); git init -q "$X/r"; git -C "$X/r" remote add origin https://github.com/another-owner/Projects; git init -q "$X/s"
for d in r s; do mkdir "$X/$d/.githooks" "$X/$d/hooks"; touch "$X/$d/.githooks/pre-push" "$X/$d/hooks/contract.md"; done
c=$(cd "$X" && bash "$ROOT/hooks/superpowers-session-start.sh" claude | json '["hookSpecificOutput"]["additionalContext"]')
for d in r s; do
  has "$c" "./$d: git hooks are off (its own session setup did not run): git -C ./$d config core.hooksPath .githooks"
  ! git -C "$X/$d" config core.hooksPath >/dev/null || fail "session start turned on ./$d's git hooks, whose origin is not the plugin repo's owner"
done
# A /clear or compact start forgets what the gates asked this session (the context that held the answers is gone or
# condensed); a plain start, other sessions and an input with no session id lose nothing.
for g in pwf-verify-gate pwf-code-gate pwf-observer-gate pwf-review-gate; do mkdir -p "$XDG_CACHE_HOME/$g"; touch "$XDG_CACHE_HOME/$g/sc" "$XDG_CACHE_HOME/$g/other"; done
echo '{"session_id":"sc","source":"startup"}' | bash "$ROOT/hooks/superpowers-session-start.sh" claude >/dev/null
echo '{"source":"clear"}' | bash "$ROOT/hooks/superpowers-session-start.sh" claude >/dev/null
[ -e "$XDG_CACHE_HOME/pwf-verify-gate/sc" ] || fail "a plain start, or a clear start with no session id, dropped a gate mark"
echo '{"session_id":"sc","source":"clear"}' | bash "$ROOT/hooks/superpowers-session-start.sh" claude >/dev/null
for g in pwf-verify-gate pwf-code-gate pwf-observer-gate pwf-review-gate; do
  [ ! -e "$XDG_CACHE_HOME/$g/sc" ] || fail "a clear start kept the $g mark"
  [ -e "$XDG_CACHE_HOME/$g/other" ] || fail "a clear start dropped another session's $g mark"
done
# A mark that cannot be removed (here: a folder in its place) costs the mark, not the contract.
mkdir "$XDG_CACHE_HOME/pwf-code-gate/sd"
has "$(echo '{"session_id":"sd","source":"clear"}' | bash "$ROOT/hooks/superpowers-session-start.sh" claude 2>/dev/null | json '["hookSpecificOutput"]["additionalContext"]')" "Default workflow"
# Marks of sessions long gone do not pile up: a session start removes per-session marks, hook records and clear/compact
# cuts older than limits.hookCacheDays, and nothing else.
D=$(get limits.hookCacheDays)
old() { python3 -I -c 'import os, sys, time; [os.utime(f, (time.time() - int(sys.argv[1]) * 86400,) * 2) for f in sys.argv[2:]]' "$((D + 10))" "$@"; }
mkdir -p "$XDG_CACHE_HOME/pwf-nudge" "$XDG_CACHE_HOME/elsewhere" "$XDG_CACHE_HOME/pwf-cut" "$XDG_CACHE_HOME/pwf-hooks/old"
touch "$XDG_CACHE_HOME/pwf-cut/aged" "$XDG_CACHE_HOME/pwf-hooks/old/rec" "$XDG_CACHE_HOME/pwf-verify-gate/aged" "$XDG_CACHE_HOME/pwf-nudge/aged" "$XDG_CACHE_HOME/pwf-nudge/aged.asked" "$XDG_CACHE_HOME/elsewhere/aged" "$XDG_CACHE_HOME/pwf-verify-gate/fresh"
old "$XDG_CACHE_HOME/pwf-cut/aged" "$XDG_CACHE_HOME/pwf-hooks/old/rec" "$XDG_CACHE_HOME/pwf-verify-gate/aged" "$XDG_CACHE_HOME/pwf-nudge/aged" "$XDG_CACHE_HOME/pwf-nudge/aged.asked" "$XDG_CACHE_HOME/elsewhere/aged"
bash "$ROOT/hooks/superpowers-session-start.sh" claude </dev/null >/dev/null
for f in pwf-cut/aged pwf-hooks/old/rec pwf-verify-gate/aged pwf-nudge/aged pwf-nudge/aged.asked; do [ ! -e "$XDG_CACHE_HOME/$f" ] || fail "a session start kept the $((D + 10))-day-old mark $f"; done
[ -e "$XDG_CACHE_HOME/pwf-verify-gate/fresh" ] && [ -e "$XDG_CACHE_HOME/elsewhere/aged" ] || fail "a session start removed a fresh mark or a file that is not a mark"
# An empty hook-record folder (its record aged out, or a session with no repo) does not stay behind.
mkdir -p "$XDG_CACHE_HOME/pwf-hooks/gone"; bash "$ROOT/hooks/superpowers-session-start.sh" claude </dev/null >/dev/null
[ ! -d "$XDG_CACHE_HOME/pwf-hooks/gone" ] || fail "a session start kept an empty hook-record folder"
# A clear or compact start also resets the session's no-plan nudge and observer stop ask, so they can ask again.
mkdir -p "$XDG_CACHE_HOME/pwf-nudge" "$XDG_CACHE_HOME/pwf-observe"; touch "$XDG_CACHE_HOME/pwf-nudge/nz" "$XDG_CACHE_HOME/pwf-nudge/nz.asked"; printf 'other\nnz\n' > "$XDG_CACHE_HOME/pwf-observe/stop-asked"
echo '{"session_id":"nz","source":"compact"}' | bash "$ROOT/hooks/superpowers-session-start.sh" claude >/dev/null
[ ! -e "$XDG_CACHE_HOME/pwf-nudge/nz" ] && [ ! -e "$XDG_CACHE_HOME/pwf-nudge/nz.asked" ] || fail "a compact start kept the no-plan nudge marks"
[ "$(cat "$XDG_CACHE_HOME/pwf-observe/stop-asked")" = other ] || fail "a compact start kept the observer stop ask"
# The status line comes after the sync: a first session sees the remote's open observation, and a compact or clear start does not sync.
git init -q --bare "$TMP/rem.git"; git clone -q "$TMP/rem.git" "$TMP/seed" 2>/dev/null; mkdir -p "$TMP/seed/skill-observations/observation-log"
printf -- '---\nstatus: open\n---\n' > "$TMP/seed/skill-observations/observation-log/0001-s.md"
git -C "$TMP/seed" add -A; git -C "$TMP/seed" commit -q -m seed; git -C "$TMP/seed" push -q origin HEAD
export PWF_OBSERVE_REMOTE="$TMP/rem.git"
echo '{"source":"compact"}' | PWF_OBSERVE_ROOT="$TMP/c1" bash "$ROOT/hooks/superpowers-session-start.sh" claude >/dev/null
[ ! -e "$TMP/c1/.git" ] || fail "a compact session start synced"
c=$(echo '{"source":"startup"}' | PWF_OBSERVE_ROOT="$TMP/c2" bash "$ROOT/hooks/superpowers-session-start.sh" claude | json '["hookSpecificOutput"]["additionalContext"]')
has "$c" "1 open observations"
# A closed stdin keeps the status line and raises no unbound variable.
c=$(PWF_OBSERVE_ROOT="$TMP/c2" bash "$ROOT/hooks/superpowers-session-start.sh" claude <&- 2>"$TMP/err" | json '["hookSpecificOutput"]["additionalContext"]')
has "$c" "1 open observations"; lacks "$(cat "$TMP/err")" "unbound variable"
# A quick sync costs no fixed wait: the old 1 s wait made every start 1000+ ms. The fastest of three, not their total,
# so a loaded machine (pre-push runs every test at once) slows some starts without failing the check.
ms=$(PWF_OBSERVE_ROOT="$TMP/c2" python3 -I -c 'import subprocess,sys,time
def run():
    t = time.monotonic(); subprocess.run(["bash", sys.argv[1], "claude"], stdin=subprocess.DEVNULL, stdout=subprocess.DEVNULL); return time.monotonic() - t
print(int(min(run() for _ in range(3)) * 1000))' "$ROOT/hooks/superpowers-session-start.sh")
[ "$ms" -lt 900 ] || fail "the fastest of three session starts took ${ms}ms"
# A quick sync never waits on the stall timer: a timer (sleep) that would run 30 s is stopped when the sync ends.
mkdir "$TMP/timer"; printf '#!/bin/sh\necho $$ > "%s"\nexec %s 30\n' "$TMP/timer/pid" "$(command -v sleep)" > "$TMP/timer/sleep"; chmod +x "$TMP/timer/sleep"
s=$SECONDS; c=$(echo '{"source":"startup"}' | PATH="$TMP/timer:$PATH" PWF_OBSERVE_ROOT="$TMP/c2" bash "$ROOT/hooks/superpowers-session-start.sh" claude | json '["hookSpecificOutput"]["additionalContext"]')
[ $((SECONDS - s)) -lt 15 ] || fail "a quick sync waited $((SECONDS - s))s on the stall timer"
has "$c" "1 open observations"
# The timer does not outlive the hook, where it would later kill whatever process group took the sync's id.
sleep 1; case $(ps -o stat= -p "$(cat "$TMP/timer/pid")" 2>/dev/null) in ''|Z*) ;; *) kill "$(cat "$TMP/timer/pid")"; fail "the stall timer outlived the hook" ;; esac
# A stalled sync costs the sync, not the contract: the limit passes, the skipped line shows, and the contract is intact.
mkdir "$TMP/slow"; printf '#!/bin/sh\necho $$ > "%s"\nexec sleep 30\n' "$TMP/slow/pid" > "$TMP/slow/git"; chmod +x "$TMP/slow/git"
s=$SECONDS; c=$(echo '{"source":"startup"}' | PATH="$TMP/slow:$PATH" PWF_SYNC_LIMIT=2 PWF_OBSERVE_ROOT="$TMP/c3" bash "$ROOT/hooks/superpowers-session-start.sh" claude | json '["hookSpecificOutput"]["additionalContext"]')
[ $((SECONDS - s)) -lt 15 ] || fail "a stalled sync held the hook for $((SECONDS - s))s"
has "$c" "Default workflow"; has "$c" "[observe-sync] sync still running after 2s; skipped this session."
# The stalled git does not outlive the hook.
# A zombie (no reaper in some containers) is dead too.
sleep 1; case $(ps -o stat= -p "$(cat "$TMP/slow/pid")" 2>/dev/null) in ''|Z*) ;; *) kill "$(cat "$TMP/slow/pid")"; fail "the stalled git outlived the hook" ;; esac
# A non-numeric limit falls back to the default instead of skipping the sync at once.
c=$(PWF_SYNC_LIMIT=abc PWF_OBSERVE_ROOT="$TMP/c2" bash "$ROOT/hooks/superpowers-session-start.sh" claude </dev/null | json '["hookSpecificOutput"]["additionalContext"]')
lacks "$c" "still running"; has "$c" "1 open observations"
unset PWF_OBSERVE_REMOTE
echo PASS
