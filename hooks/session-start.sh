#!/usr/bin/env bash
# Inject the selected plan as initial session context using Cursor's sessionStart schema.

HOOK_DIR="$(cd "$(dirname "$0")" && pwd)"
CONTEXT="$("$BASH" "${HOOK_DIR}/plan-inject.sh")"
if [ -z "${CONTEXT}" ]; then
    echo '{}'
    exit 0
fi

. "$HOOK_DIR/json.sh"
printf '{"additional_context":"%s"}\n' "$(escape_for_json "$CONTEXT")"
exit 0
