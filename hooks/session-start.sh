#!/usr/bin/env bash
# Inject the selected plan as initial session context using Cursor's sessionStart schema.

if [ "${PLANNING_DISABLED:-}" = "1" ]; then
    echo '{}'
    exit 0
fi

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"

# Cursor user-level hooks may not start in the project; Cursor names it here.
[ -n "${CURSOR_PROJECT_DIR:-}" ] && cd "$CURSOR_PROJECT_DIR"
CONTEXT="$(bash "${SCRIPT_DIR}/user-prompt-submit.sh")"
if [ -z "${CONTEXT}" ]; then
    echo '{}'
    exit 0
fi

# JSON-escape the context with the Python the planning scripts run.
# -I keeps a json.py in the project directory from being imported.
PYTHON="$(sh "${SCRIPT_DIR}/../skills/planning-with-files/scripts/resolve-plan-dir.sh" --python 2>/dev/null)"
RESPONSE=""
[ -n "${PYTHON}" ] && RESPONSE="$(printf '%s' "${CONTEXT}" | "$PYTHON" -I -X utf8 -c 'import json,sys; print(json.dumps({"additional_context": sys.stdin.buffer.read().decode("utf-8", "replace")}))' 2>/dev/null)" || RESPONSE=""

# Keep the response valid when no Python runs; planning scripts require
# Python for their normal context-injection path as well.
if [ -n "${RESPONSE}" ]; then
    printf '%s\n' "${RESPONSE}"
else
    echo '{}'
fi
exit 0
