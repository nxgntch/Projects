#!/usr/bin/env bash
# skills/writing-plans/scripts/plans-dir prints the folder to save a plan in: <toplevel>/docs/plans when
# PWF_PLANS_ROOT is unset, $PWF_PLANS_ROOT/<repo> when set, refuses a relative root, and warns when a synced
# log's clone (PWF_OBSERVE_REMOTE set) does not hold the folder or when run from the repo that holds PWF_PLANS_ROOT.
set -e
T=$(mktemp -d); trap 'rm -rf "$T"' EXIT
fail() { echo "FAIL: $*"; exit 1; }
cd "$(dirname "$0")/.."
unset PWF_PLANS_ROOT PWF_OBSERVE_REMOTE PWF_OBSERVE_CLONE PWF_OBSERVE_ROOT
S="$PWD/skills/writing-plans/scripts/plans-dir"
git init -q "$T/repo"; cd "$T/repo"
[ "$(bash "$S")" = "$T/repo/docs/plans" ] && [ -d "$T/repo/docs/plans" ] || fail "unset root: not <toplevel>/docs/plans"
[ "$(PWF_PLANS_ROOT="$T/log/plans" bash "$S")" = "$T/log/plans/repo" ] && [ -d "$T/log/plans/repo" ] || fail "set root: not \$PWF_PLANS_ROOT/<repo>"
out=$(PWF_PLANS_ROOT=rel bash "$S" 2>&1) && fail "a relative root was accepted"; case $out in *absolute*) ;; *) fail "relative root: no message naming absolute: $out" ;; esac
err=$(PWF_PLANS_ROOT="$T/log/plans" PWF_OBSERVE_REMOTE="$T/r.git" PWF_OBSERVE_CLONE="$T/log" bash "$S" 2>&1 >/dev/null); case $err in *"will not sync"*) ;; *) fail "no NOTE for a plans folder outside any clone" ;; esac
git init -q "$T/log"; err=$(PWF_PLANS_ROOT="$T/log/plans" PWF_OBSERVE_REMOTE="$T/r.git" PWF_OBSERVE_CLONE="$T/log" bash "$S" 2>&1 >/dev/null); [ -z "$err" ] || fail "NOTE for a plans folder inside its clone: $err"
# Run from the repo that holds PWF_PLANS_ROOT (the log itself), it warns that the cwd names the folder.
err=$(cd "$T/log" && PWF_PLANS_ROOT="$T/log/plans" bash "$S" 2>&1 >/dev/null); case $err in *"run it from the repo the plan is for"*) ;; *) fail "no NOTE when run from the repo holding PWF_PLANS_ROOT: $err" ;; esac
echo "plans-dir: default, PWF_PLANS_ROOT, relative refusal, sync NOTE and wrong-repo NOTE"
