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

# JSON-escape the context with the first interpreter that actually runs: the
# trusted Python the planning scripts run (PWF_TRUSTED_PYTHON, then PYTHON_BIN)
# before PATH, where python3 can be a stub (the Windows Store alias), so python
# is tried next. -I keeps a json.py in the project directory from being imported.
RESPONSE=""
for PYTHON in "${PWF_TRUSTED_PYTHON:-}" "${PYTHON_BIN:-}" "$(command -v python3 2>/dev/null)" "$(command -v python 2>/dev/null)"; do
    [ -n "${PYTHON}" ] || continue
    RESPONSE="$(printf '%s' "${CONTEXT}" | "$PYTHON" -I -X utf8 -c 'import json,sys; print(json.dumps({"additional_context": sys.stdin.buffer.read().decode("utf-8", "replace")}))' 2>/dev/null)" || RESPONSE=""
    [ -n "${RESPONSE}" ] && break
done

# Keep the response valid when no Python runs; planning scripts require
# Python for their normal context-injection path as well.
if [ -n "${RESPONSE}" ]; then
    printf '%s\n' "${RESPONSE}"
else
    echo '{}'
fi
exit 0
