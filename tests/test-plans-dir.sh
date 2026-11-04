#!/usr/bin/env bash
# skills/writing-plans/scripts/plans-dir prints the folder to save a plan in: <toplevel>/<paths.plans> when
# PWF_PLANS_ROOT is unset, $PWF_PLANS_ROOT/<repo> when set, refuses a relative root, and warns when a synced
# log's clone (PWF_OBSERVE_REMOTE set) does not hold the folder (in a cloud session, CLAUDE_CODE_REMOTE=true, printing
# <toplevel>/<paths.plans> instead) or when run from the repo that holds PWF_PLANS_ROOT.
. "$(dirname "$0")/lib.bash"
unset CLAUDE_CODE_REMOTE  # the cloud fallback is tested on its own below
T=$TMP; S="$ROOT/skills/writing-plans/scripts/plans-dir"; PLANS=$(get paths.plans)
git init -q "$T/repo"; cd "$T/repo"
[ "$(bash "$S")" = "$T/repo/$PLANS" ] && [ -d "$T/repo/$PLANS" ] || fail "unset root: not <toplevel>/$PLANS"
[ "$(PWF_PLANS_ROOT="$T/log/plans" bash "$S")" = "$T/log/plans/repo" ] && [ -d "$T/log/plans/repo" ] || fail "set root: not \$PWF_PLANS_ROOT/<repo>"
out=$(PWF_PLANS_ROOT=rel bash "$S" 2>&1) && fail "a relative root was accepted"; case $out in *absolute*) ;; *) fail "relative root: no message naming absolute: $out" ;; esac
err=$(PWF_PLANS_ROOT="$T/log/plans" PWF_OBSERVE_REMOTE="$T/r.git" PWF_OBSERVE_CLONE="$T/log" bash "$S" 2>&1 >/dev/null); case $err in *"will not sync"*) ;; *) fail "no NOTE for a plans folder outside any clone" ;; esac
git init -q "$T/log"; err=$(PWF_PLANS_ROOT="$T/log/plans" PWF_OBSERVE_REMOTE="$T/r.git" PWF_OBSERVE_CLONE="$T/log" bash "$S" 2>&1 >/dev/null); [ -z "$err" ] || fail "NOTE for a plans folder inside its clone: $err"
# Run from the repo that holds PWF_PLANS_ROOT (the log itself), it warns that the cwd names the folder.
# In a cloud session (CLAUDE_CODE_REMOTE=true) a folder that will not sync is lost with the container: fall back to <toplevel>/$PLANS.
out=$(cd "$T/repo" && PWF_PLANS_ROOT="$T/away/plans" PWF_OBSERVE_REMOTE="$T/r.git" PWF_OBSERVE_CLONE="$T/log" CLAUDE_CODE_REMOTE=true bash "$S" 2>"$T/err")
[ "$out" = "$T/repo/$PLANS" ] || fail "cloud session: an unsynced PWF_PLANS_ROOT was not replaced by <toplevel>/$PLANS: $out"
has "$(cat "$T/err")" "saving in $T/repo/$PLANS"
# A cloud session without PWF_OBSERVE_REMOTE still loses a folder outside any clone: same fallback, with the NOTE.
out=$(cd "$T/repo" && PWF_PLANS_ROOT="$T/plans root" CLAUDE_CODE_REMOTE=true bash "$S" 2>"$T/err")
[ "$out" = "$T/repo/$PLANS" ] || fail "cloud session without PWF_OBSERVE_REMOTE: not <toplevel>/$PLANS: $out"
has "$(cat "$T/err")" "will not sync"
err=$(cd "$T/log" && PWF_PLANS_ROOT="$T/log/plans" bash "$S" 2>&1 >/dev/null); case $err in *"run it from the repo the plan is for"*) ;; *) fail "no NOTE when run from the repo holding PWF_PLANS_ROOT: $err" ;; esac
# The log's clone is found the way the observer finds it: a root whose redirect file names the clone keeps plans there.
mkdir -p "$T/a"; git init -q "$T/b"; printf '%s\n' "$T/b" > "$T/a/redirect"; git init -q "$T/repo2"
out=$(cd "$T/repo2" && PWF_OBSERVE_ROOT="$T/a" PWF_PLANS_ROOT="$T/b/plans" CLAUDE_CODE_REMOTE=true bash "$S" 2>"$T/err")
[ "$out" = "$T/b/plans/repo2" ] || fail "redirect: plans not kept in the clone the redirect names: $out"
case $(cat "$T/err") in *"not inside the clone"*) fail "redirect: NOTE for a folder inside the redirected clone" ;; esac
# A relative PWF_OBSERVE_ROOT follows no redirect, even one that names a clone: the cloud fallback is unchanged.
mkdir -p "$T/repo2/rel"; printf '%s\n' "$T/b" > "$T/repo2/rel/redirect"
out=$(cd "$T/repo2" && PWF_OBSERVE_ROOT=rel PWF_PLANS_ROOT="$T/b/plans" CLAUDE_CODE_REMOTE=true bash "$S" 2>/dev/null)
[ "$out" = "$T/repo2/$PLANS" ] || fail "relative observe root: not <toplevel>/$PLANS: $out"
echo "plans-dir: default, PWF_PLANS_ROOT, relative refusal, sync NOTE, wrong-repo NOTE and the observer redirect"
