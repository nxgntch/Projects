#!/usr/bin/env bash
# Inject the selected plan as initial session context using Cursor's sessionStart schema.

HOOK_DIR="$(cd "$(dirname "$0")" && pwd)"  # not SCRIPT_DIR: planning-env.sh sets that for pwf_resolve
DISABLED_REPLY='{}' . "$HOOK_DIR/planning-env.sh"
CONTEXT="$("$BASH" "${HOOK_DIR}/plan-inject.sh")"
if [ -z "${CONTEXT}" ]; then
    echo '{}'
    exit 0
fi

. "$HOOK_DIR/json.sh"
printf '{"additional_context":"%s"}\n' "$(escape_for_json "$CONTEXT")"
exit 0
