#!/bin/bash
# planning-with-files: Post-tool-use hook for Cursor, or Claude Code/Codex with `claude`.
# Injects a reminder after file modifications using each tool's context field.

DISABLED_REPLY='{}' . "$(dirname "$0")/planning-env.sh"

# The skill's resolver picks the plan file for every hook (empty = a refused PLAN_ID or PWF_PLAN_ROOT, no plan).
PLAN_FILE="$(sh "$SKILL_SCRIPTS/resolve-plan-dir.sh" --plan-file 2>/dev/null)"

MSG="[planning-with-files] Update progress.md with what you just did. If a phase is now complete, update task_plan.md status."
if [ -f "$PLAN_FILE" ] && [ "${1:-}" = "claude" ]; then
    echo "{\"hookSpecificOutput\":{\"hookEventName\":\"PostToolUse\",\"additionalContext\":\"$MSG\"}}"
elif [ -f "$PLAN_FILE" ]; then
    echo "{\"additional_context\":\"$MSG\"}"
else
    echo '{}'
fi
exit 0
