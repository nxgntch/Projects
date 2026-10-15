#!/bin/bash
# Sourced by every planning hook. Set DISABLED_REPLY first to what the hook
# prints when PLANNING_DISABLED=1 (issue #195): the same as its no-plan reply,
# so each tool's protocol shape never changes.
[ "${PLANNING_DISABLED:-}" = "1" ] && { [ -n "${DISABLED_REPLY:-}" ] && echo "$DISABLED_REPLY"; exit 0; }

# The planning skill's scripts, found before any cd.
SKILL_SCRIPTS="$(cd "$(dirname "${BASH_SOURCE[0]}")/../skills/planning-with-files/scripts" && pwd)"

# Cursor user-level hooks may not start in the project; Cursor names it here.
[ -n "${CURSOR_PROJECT_DIR:-}" ] && cd "$CURSOR_PROJECT_DIR"

# plan_mode_has <plan_file> <ERE>: 0 when the plan dir's .mode or the project
# root's .mode matches (the files check-complete.sh guard 1 reads), else 1.
plan_mode_has() {
    local f
    for f in "$(dirname "$1")/.mode" "${PWF_PLAN_ROOT:-.}/.mode"; do
        [ -f "$f" ] && grep -qE "$2" "$f" 2>/dev/null && return 0
    done
    return 1
}
