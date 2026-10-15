#!/usr/bin/env bash
# Inject the workflow contract at session start (Cursor, or Claude Code/Codex with `claude`).
# Lives beside planning-with-files hooks; does not replace plan injection.

set -euo pipefail

case "$0" in
  */*|*\\*) SCRIPT_DIR="$(cd "${0%[/\\]*}" && pwd)" ;;
  *) SCRIPT_DIR="$(pwd)" ;;
esac

contract_md="${SCRIPT_DIR}/contract.md"

if [ -r "$contract_md" ]; then
  contract_content="$(<"$contract_md")"
else
  contract_content="Error reading workflow contract at ${contract_md}"
fi

observe_status="$(bash "$SCRIPT_DIR/observe.sh" status 2>/dev/null)"
[ -z "$observe_status" ] || contract_content="${contract_content}"$'\n\n'"${observe_status}"

escape_for_json() {
  local s="$1"
  s="${s//\\/\\\\}"
  s="${s//\"/\\\"}"
  s="${s//$'\n'/\\n}"
  s="${s//$'\r'/\\r}"
  s="${s//$'\t'/\\t}"
  printf '%s' "$s"
}

contract_escaped=$(escape_for_json "$contract_content")
session_context="<EXTREMELY_IMPORTANT>\n${contract_escaped}\n</EXTREMELY_IMPORTANT>"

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
