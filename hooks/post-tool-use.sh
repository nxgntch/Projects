#!/bin/bash
# planning-with-files: Post-tool-use hook for Cursor, or Claude Code/Codex with `claude`.
# Injects a reminder after file modifications using each tool's context field;
# with no plan yet, the 5th edit in a session (a subagent's do not count) nudges once to start one.

DISABLED_REPLY='{}' . "$(dirname "$0")/planning-env.sh"

# The skill's resolver picks the plan file for every hook (empty = a refused PLAN_ID or PWF_PLAN_ROOT, or several
# open plans: no "no plan" nudge then; no plan at all = a task_plan.md that does not exist).
PLAN_FILE="$(pwf_resolve --plan-file 2>/dev/null)"
[ -t 0 ] || INPUT="$(cat)"

# Each reminder costs the model a turn: none for edits to the plan files
# themselves, or while progress.md changed in the last PWF_REMIND_MINUTES.
# A plan committed to git may be someone else's: it gets no reminders either.
if [ -f "$PLAN_FILE" ] && plan_tracked "$PLAN_FILE"; then echo '{}'; exit 0; fi
if [ -f "$PLAN_FILE" ]; then
    # Match the edited file's name (a notebook's is notebook_path); without one, the whole input.
    FILE=''; [[ ${INPUT:-} =~ \"(file_path|notebook_path)\"\ *:\ *\"([^\"]*)\" ]] && FILE="${BASH_REMATCH[2]}"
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
    # The skill's "N+ tool calls" (limits.planNudgeEdits) as a count, not a judgment: one line per edit, keyed by the session. A
    # subagent's edits do not count (agent_id, which Claude Code 2.1.356 sends only from one): one would use up the ask.
    MSG=''
    if [ -n "$PLAN_FILE" ] && [[ ! ${INPUT:-} =~ \"agent_id\"[[:space:]]*:[[:space:]]*\"[^\"] ]] && COUNT="$(nudge_file "${INPUT:-}")"; then
        { mkdir -p "${COUNT%/*}" && echo >> "$COUNT"; } 2>/dev/null
        [ "$(wc -l < "$COUNT" 2>/dev/null)" -eq "$CFG_NUDGE_EDITS" ] 2>/dev/null &&
            MSG="[planning-with-files] $CFG_NUDGE_EDITS edits and no plan: if this is multi-step work, start one now (task_plan.md, findings.md, progress.md). Skip in a subagent."
    fi
fi

[ -n "$MSG" ] || { echo '{}'; exit 0; }
hook_context "${1:-cursor}" PostToolUse "$MSG"
exit 0
