#!/bin/bash
# planning-with-files: Post-tool-use hook for Cursor
# Injects a reminder after file modifications using postToolUse's context field.

# Issue #195 opt-out. The disabled branch reproduces this hook's own
# no-plan-file behaviour, so the Cursor protocol shape never changes.
[ "${PLANNING_DISABLED:-}" = "1" ] && { echo '{}'; exit 0; }

# Cursor user-level hooks may not start in the project; Cursor names it here.
[ -n "${CURSOR_PROJECT_DIR:-}" ] && cd "$CURSOR_PROJECT_DIR"

if [ -f task_plan.md ] && [ "${1:-}" = "claude" ]; then
    echo '{"hookSpecificOutput":{"hookEventName":"PostToolUse","additionalContext":"[planning-with-files] Update progress.md with what you just did. If a phase is now complete, update task_plan.md status."}}'
elif [ -f task_plan.md ]; then
    echo '{"additional_context":"[planning-with-files] Update progress.md with what you just did. If a phase is now complete, update task_plan.md status."}'
else
    echo '{}'
fi
exit 0
