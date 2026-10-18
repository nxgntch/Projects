#!/usr/bin/env bash
# Inject the selected plan as initial session context using Cursor's sessionStart schema.

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
DISABLED_REPLY='{}' . "$SCRIPT_DIR/planning-env.sh"
CONTEXT="$("$BASH" "${SCRIPT_DIR}/plan-inject.sh")"
if [ -z "${CONTEXT}" ]; then
    echo '{}'
    exit 0
fi

. "$SCRIPT_DIR/json.sh"
printf '{"additional_context":"%s"}\n' "$(escape_for_json "$CONTEXT")"
exit 0
