#!/usr/bin/env bash
# Inject using-superpowers bootstrap at Cursor sessionStart.
# Lives beside planning-with-files hooks; does not replace plan injection.

set -euo pipefail

case "$0" in
  */*|*\\*) SCRIPT_DIR="$(cd "${0%[/\\]*}" && pwd)" ;;
  *) SCRIPT_DIR="$(pwd)" ;;
esac

# Projects root is one level up from hooks/
PROJECTS_ROOT="$(cd "${SCRIPT_DIR}/.." && pwd)"
skill_md="${PROJECTS_ROOT}/skills/using-superpowers/SKILL.md"

if [ -r "$skill_md" ]; then
  using_superpowers_content="$(<"$skill_md")"
else
  using_superpowers_content="Error reading using-superpowers skill at ${skill_md}"
fi

escape_for_json() {
  local s="$1"
  s="${s//\\/\\\\}"
  s="${s//\"/\\\"}"
  s="${s//$'\n'/\\n}"
  s="${s//$'\r'/\\r}"
  s="${s//$'\t'/\\t}"
  printf '%s' "$s"
}

using_superpowers_escaped=$(escape_for_json "$using_superpowers_content")
session_context="<EXTREMELY_IMPORTANT>\nYou have superpowers.\n\n**Below is the full content of your 'superpowers:using-superpowers' skill - your introduction to using skills. For all other skills, use the Skill tool or read skills/<name>/SKILL.md:**\n\n${using_superpowers_escaped}\n\n**This workspace also runs planning-with-files + ponytail.** After brainstorming/writing-plans, keep durable phase memory in task_plan.md / findings.md / progress.md. Implement each phase with the smallest complete change (ponytail).\n</EXTREMELY_IMPORTANT>"

if [ "${1:-}" = "claude" ]; then
  printf '{"hookSpecificOutput":{"hookEventName":"SessionStart","additionalContext":"%s"}}\n' "$session_context"
  exit 0
fi

# Cursor workspace hooks expect additional_context
if command -v cat >/dev/null 2>&1; then
  printf '{\n  "additional_context": "%s"\n}\n' "$session_context" | cat
else
  printf '{\n  "additional_context": "%s"\n}\n' "$session_context"
fi
exit 0
