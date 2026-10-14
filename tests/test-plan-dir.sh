#!/usr/bin/env bash
# Hooks find a plan created the skill's default way: .planning/<date>-<slug>/ via init-session.sh.
set -e
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
T=$(mktemp -d); cd "$T"; git init -q
bash "$ROOT/skills/planning-with-files/scripts/init-session.sh" "Demo Task" >/dev/null 2>&1
[ ! -f task_plan.md ] && ls .planning/*/task_plan.md >/dev/null
bash "$ROOT/hooks/user-prompt-submit.sh" | grep -q "ACTIVE PLAN"
bash "$ROOT/hooks/post-tool-use.sh" claude | grep -q additionalContext
echo '{}' | bash "$ROOT/hooks/stop.sh" claude | grep -q '"decision": "block"'
echo PASS
