#!/usr/bin/env bash
# Hooks pick the one open plan, refuse clearly when several are open, cap what
# they inject, and the stop gate blocks only while a phase is in progress and
# the plan has changed since its last block.
set -e
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
INIT="$ROOT/skills/planning-with-files/scripts/init-session.sh"
H="$ROOT/hooks"
TMP=$(mktemp -d); trap 'rm -rf "$TMP"' EXIT
export XDG_CACHE_HOME="$TMP/cache"
finish() { sed 's/\*\*Status:\*\* [a-z_]*/**Status:** complete/' "$1" > "$1.new" && mv "$1.new" "$1"; }

# New plans are git-ignored, titled with the task name, and link the writing-plans doc.
T=$(mktemp -d "$TMP/XXXXXX"); cd "$T"; git init -q
bash "$INIT" "Alpha Task" >/dev/null 2>&1
[ -z "$(git status --porcelain)" ]
grep -q "^# Task Plan: Alpha Task$" .planning/*-alpha-task/task_plan.md
bash "$H/user-prompt-submit.sh" | grep -q "^Plan file:"

# An in-progress phase blocks once and names the plan; the loop guard then lets it stop.
echo '{}' | bash "$H/stop.sh" claude | grep -q '"decision": "block".*plan: .planning/'
[ -z "$(echo '{"stop_hook_active": true}' | bash "$H/stop.sh" claude)" ]
# Stall guard: an unchanged plan doesn't block again; a changed one does.
[ -z "$(echo '{}' | bash "$H/stop.sh" claude)" ]
echo "- note" >> .planning/*-alpha-task/task_plan.md
echo '{}' | bash "$H/stop.sh" claude | grep -q '"decision": "block"'

# A huge progress line stays capped.
python3 -I -c 'print("x" * 200000)' >> .planning/*-alpha-task/progress.md
[ "$(bash "$H/user-prompt-submit.sh" | wc -c)" -lt 40000 ]

# A finished plan doesn't compete with a new one.
finish .planning/*-alpha-task/task_plan.md
bash "$INIT" "Beta Task" >/dev/null 2>&1
bash "$H/user-prompt-submit.sh" | grep -q "Task Plan: Beta Task"

# Two open plans and no PLAN_ID: a notice, no injection, no gate, even beside a root plan.
cd "$(mktemp -d "$TMP/XXXXXX")"; git init -q
bash "$INIT" "One" >/dev/null 2>&1; bash "$INIT" "Two" >/dev/null 2>&1
cp .planning/*-one/task_plan.md task_plan.md
OUT="$(bash "$H/user-prompt-submit.sh")"
echo "$OUT" | grep -q "Multiple plans are available"; ! echo "$OUT" | grep -q "ACTIVE PLAN"
[ -z "$(echo '{}' | bash "$H/stop.sh" claude)" ]
PLAN_ID="$(ls .planning | grep -- -one$)" bash "$H/user-prompt-submit.sh" | grep -q "Task Plan: One"
PLAN_ID=nope bash "$H/user-prompt-submit.sh" | grep -q "PLAN_ID does not name a plan"

# Only pending phases (not started or abandoned): no block.
cd "$(mktemp -d "$TMP/XXXXXX")"
sed 's/in_progress/pending/' "$T"/.planning/*-beta-task/task_plan.md > task_plan.md
[ -z "$(echo '{}' | bash "$H/stop.sh" claude)" ]
# A leftover .planning/sessions/ folder does not make the root plan ambiguous.
bash "$ROOT/skills/planning-with-files/scripts/init-session.sh" "Named Task" >/dev/null 2>&1
mkdir -p .planning/sessions
bash "$H/user-prompt-submit.sh" | grep -q "Task Plan: Named Task"
echo PASS
