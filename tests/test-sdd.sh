#!/usr/bin/env bash
# The SDD and executing-plans scripts: workspace ownership, task briefs, task-done and review-package refusals.
. "$(dirname "$0")/lib.bash"
SDD="$ROOT/skills/subagent-driven-development/scripts"
EP="$ROOT/skills/executing-plans/scripts"
cd "$TMP"; git init -q; git commit -q --allow-empty -m base
mkdir -p docs/a docs/b
printf '# P\n\n### Task 1: One\n\nfirst\n\n### Task 2: Two\n\nsecond\n\n## Final review\n\nnot a task\n' > docs/a/plan.md
cp docs/a/plan.md docs/b/plan.md

# The last task ends at the next heading of its level or higher; the task number is digits only.
bash "$SDD/task-brief" docs/a/plan.md 2 "$TMP/b2.md" >/dev/null
grep -q second "$TMP/b2.md" || fail "task 2's brief lost its text"
! grep -q 'Final review' "$TMP/b2.md" || fail "the last task's brief swallowed a later section"
refuses bash "$SDD/task-brief" docs/a/plan.md '*' "$TMP/x.md"
refuses bash "$SDD/task-brief" docs/a/plan.md 1x "$TMP/x.md"
# Task 1's brief stops before Task 10, and a task the plan lacks is exit 3, so task-start never hands over an empty brief.
printf '### Task 1: a\none\n### Task 10: b\nten\n' > docs/a/ten.md
bash "$SDD/task-brief" docs/a/ten.md 1 "$TMP/b1.md" >/dev/null; ! grep -q ten "$TMP/b1.md" || fail "task 1's brief took in task 10"
st=0; bash "$SDD/task-brief" docs/a/ten.md 7 "$TMP/x.md" >/dev/null 2>&1 || st=$?; [ "$st" = 3 ] || fail "a task the plan lacks exited $st, not 3"

# Two plans with one file name get two workspaces; one plan always gets the same one.
wa=$(bash "$SDD/sdd-workspace" docs/a/plan.md); wb=$(bash "$SDD/sdd-workspace" docs/b/plan.md)
[ "$wa" != "$wb" ] || fail "docs/a/plan.md and docs/b/plan.md share workspace $wa"
[ "$(bash "$SDD/sdd-workspace" docs/a/plan.md)" = "$wa" ] || fail "the same plan got a second workspace"
[ -z "$(git status --porcelain --untracked-files=all -- "$(get paths.sdd)")" ] || fail "the SDD workspace shows in git status"

# task-start reads task-brief's report; task-done records only a passing run.
out=$(bash "$EP/task-start" docs/a/plan.md 1)
case "$out" in *"brief: $wa/task-1-brief.md"*"base: "*) ;; *) fail "task-start output: $out" ;; esac
base=$(git rev-parse HEAD)
refuses bash "$EP/task-done" docs/a/plan.md 1 "$base" -- false
! grep -q 'Task 1: complete' "$wa/progress.md" 2>/dev/null || fail "task-done recorded a failing run"
bash "$EP/task-done" docs/a/plan.md 1 "$base" -- true >/dev/null
grep -q 'Task 1: complete' "$wa/progress.md" || fail "task-done did not record a passing run"

# review-package refuses an empty range and a HEAD that does not descend from BASE.
refuses bash "$SDD/review-package" docs/a/plan.md HEAD HEAD
git commit -q --allow-empty -m one
side=$(git commit-tree -m side "$(git rev-parse HEAD^{tree})")
refuses bash "$SDD/review-package" docs/a/plan.md HEAD "$side"
bash "$SDD/review-package" docs/a/plan.md "$base" HEAD "$TMP/pkg.md" >/dev/null || fail "review-package refused a valid range"
echo PASS
