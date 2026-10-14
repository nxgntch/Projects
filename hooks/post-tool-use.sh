#!/bin/bash
# planning-with-files: Post-tool-use hook for Cursor, or Claude Code/Codex with `claude`.
# Injects a reminder after file modifications using each tool's context field.

# Issue #195 opt-out. The disabled branch reproduces this hook's own
# no-plan-file behaviour, so the Cursor protocol shape never changes.
[ "${PLANNING_DISABLED:-}" = "1" ] && { echo '{}'; exit 0; }

# Cursor user-level hooks may not start in the project; Cursor names it here.
[ -n "${CURSOR_PROJECT_DIR:-}" ] && cd "$CURSOR_PROJECT_DIR"

# Named plans live in .planning/<slug>/; the skill's resolver finds them (empty = root task_plan.md).
PLAN_DIR="$(sh "$(dirname "$0")/../skills/planning-with-files/scripts/resolve-plan-dir.sh" 2>/dev/null)"
PLAN_FILE="${PLAN_DIR:+$PLAN_DIR/}task_plan.md"

if [ -f "$PLAN_FILE" ] && [ "${1:-}" = "claude" ]; then
    echo '{"hookSpecificOutput":{"hookEventName":"PostToolUse","additionalContext":"[planning-with-files] Update progress.md with what you just did. If a phase is now complete, update task_plan.md status."}}'
elif [ -f "$PLAN_FILE" ]; then
    echo '{"additional_context":"[planning-with-files] Update progress.md with what you just did. If a phase is now complete, update task_plan.md status."}'
else
    echo '{}'
fi
exit 0
