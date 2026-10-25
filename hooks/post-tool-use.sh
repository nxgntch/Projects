#!/bin/bash
# planning-with-files: Post-tool-use hook for Cursor, or Claude Code/Codex with `claude`.
# Injects a reminder after file modifications using each tool's context field;
# with no plan yet, the 5th edit in a session nudges once to start one.

DISABLED_REPLY='{}' . "$(dirname "$0")/planning-env.sh"
. "$(dirname "$0")/json.sh"

# The skill's resolver picks the plan file for every hook (empty = a refused PLAN_ID or PWF_PLAN_ROOT, no plan).
PLAN_FILE="$(pwf_resolve --plan-file 2>/dev/null)"
[ -t 0 ] || INPUT="$(cat)"

# Each reminder costs the model a turn: none for edits to the plan files
# themselves, or while progress.md changed in the last PWF_REMIND_MINUTES.
# A plan committed to git may be someone else's: it gets no reminders either.
if [ -f "$PLAN_FILE" ] && plan_tracked "$PLAN_FILE"; then echo '{}'; exit 0; fi
if [ -f "$PLAN_FILE" ]; then
    # Match the edited file's name; without a file_path, the whole input.
    FILE=''; [[ ${INPUT:-} =~ \"file_path\"\ *:\ *\"([^\"]*)\" ]] && FILE="${BASH_REMATCH[1]}"
    if [ -n "$FILE" ]; then
        case "${FILE##*[/\\]}" in task_plan.md|progress.md|findings.md) echo '{}'; exit 0 ;; esac
    else
        case "${INPUT:-}" in *task_plan.md*|*progress.md*|*findings.md*) echo '{}'; exit 0 ;; esac
    fi
    # A finished plan needs no reminder (0 phases is an open plan, not a finished one).
    IFS=$'\t' read -r TOTAL COMPLETE _ <<< "$(phase_counts "$PLAN_FILE" 2>/dev/null)"
    if [ "${TOTAL:-0}" -gt 0 ] && [ "$TOTAL" = "${COMPLETE:-}" ]; then echo '{}'; exit 0; fi
    case $PLAN_FILE in */*) PLAN_DIR="${PLAN_FILE%/*}" ;; *) PLAN_DIR=. ;; esac
    if [ -n "$(find "$PLAN_DIR/progress.md" -mmin "-${PWF_REMIND_MINUTES:-10}" 2>/dev/null)" ]; then
        echo '{}'; exit 0
    fi
    MSG="[planning-with-files] Update progress.md with what you just did. If a phase is now complete, update task_plan.md status."
else
    # The skill's "5+ tool calls" as a count, not a judgment: one line per edit, keyed by the session.
    MSG=''; re='"(session_id|conversation_id)"[[:space:]]*:[[:space:]]*"([^"/\\]+)"'
    if [[ ${INPUT:-} =~ $re ]]; then
        COUNT="${XDG_CACHE_HOME:-${HOME:-/tmp}/.cache}/pwf-nudge/${BASH_REMATCH[2]}"
        { mkdir -p "${COUNT%/*}" && echo >> "$COUNT"; } 2>/dev/null
        [ "$(wc -l < "$COUNT" 2>/dev/null)" -eq 5 ] 2>/dev/null &&
            MSG="[planning-with-files] 5 edits and no plan: if this is multi-step work, start one now (task_plan.md, findings.md, progress.md). Skip in a subagent."
    fi
fi

[ -n "$MSG" ] || { echo '{}'; exit 0; }
MSG="$(escape_for_json "$MSG")"
if [ "${1:-}" = "claude" ]; then
    echo "{\"hookSpecificOutput\":{\"hookEventName\":\"PostToolUse\",\"additionalContext\":\"$MSG\"}}"
else
    echo "{\"additional_context\":\"$MSG\"}"
fi
exit 0
