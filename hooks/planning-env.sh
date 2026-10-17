#!/bin/bash
# Sourced by every planning hook. Set DISABLED_REPLY first to what the hook
# prints when PLANNING_DISABLED=1: the same as its no-plan reply,
# so each tool's protocol shape never changes.
[ "${PLANNING_DISABLED:-}" = "1" ] && { [ -n "${DISABLED_REPLY:-}" ] && echo "$DISABLED_REPLY"; exit 0; }

# The planning skill's scripts, found before any cd.
SKILL_SCRIPTS="$(cd "$(dirname "${BASH_SOURCE[0]}")/../skills/planning-with-files/scripts" && pwd)"

# Cursor user-level hooks may not start in the project; Cursor names it here.
[ -n "${CURSOR_PROJECT_DIR:-}" ] && cd "$CURSOR_PROJECT_DIR"

# The skill's shared helpers (plan_mode_has, attestation_path).
. "$SKILL_SCRIPTS/plan-paths.sh"
