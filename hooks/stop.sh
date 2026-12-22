#!/bin/bash
# planning-with-files: Stop hook for Cursor, or Claude Code/Codex with `claude`.
# While a phase is in progress, Cursor gets a followup_message and Claude
# Code/Codex get one stop block, again only once a phase has changed. With no plan,
# the first stop after post-tool-use.sh counted limits.planNudgeEdits or more edits in a session blocks once to ask for one.
# A gated plan (.mode has "gate") defers to the skill's completion gate instead.
# Always exits 0 — uses JSON stdout for control.

DISABLED_REPLY='' . "$(dirname "$0")/planning-env.sh"
INPUT=''; [ -t 0 ] || INPUT="$(cat)"

# The skill's resolver picks the plan file for every hook (empty = a refused PLAN_ID or PWF_PLAN_ROOT, or several
# open plans: no "no plan" nudge then; no plan at all = a task_plan.md that does not exist).
PLAN_FILE="$(pwf_resolve --plan-file 2>/dev/null)"

if [ ! -f "$PLAN_FILE" ]; then
    # No plan: the first stop after post-tool-use.sh counted limits.planNudgeEdits or more edits in this session asks once for one.
    [ -n "$PLAN_FILE" ] && COUNT="$(nudge_file "$INPUT")" || exit 0
    json_true stop_hook_active "$INPUT" && exit 0
    EDITS=$(( $(wc -l 2>/dev/null < "$COUNT") + 0 ))
    [ -e "$COUNT.asked" ] || [ "$EDITS" -lt "$CFG_NUDGE_EDITS" ] && exit 0
    : > "$COUNT.asked" 2>/dev/null
    hook_block "${1:-cursor}" "[planning-with-files] $EDITS edits this session and no plan. If this is multi-step work, start one now (task_plan.md, findings.md, progress.md), or say in one line why it needs none. Asked once per session."
    exit 0
fi
# A plan committed to git may be someone else's: it never keeps the session going.
plan_tracked "$PLAN_FILE" && exit 0

# The skill's one phase count (plan-paths.sh, loaded by planning-env.sh).
IFS=$'\t' read -r TOTAL COMPLETE IN_PROGRESS _ UNTICKED _ <<< "$(phase_counts "$PLAN_FILE" 2>/dev/null)"
: "${TOTAL:=0}" "${COMPLETE:=0}"

# No "### Phase" headings -> not phase-structured. Avoid the false
# "0/0 phases done ... continue working" auto-continue message.
if [ "$TOTAL" -eq 0 ]; then
    exit 0
fi

if [ "${IN_PROGRESS:-0}" -eq 0 ]; then
    # Nothing in progress (all complete, or only pending/abandoned phases):
    # stay silent. Cursor submits a followup_message as the next user message,
    # so an idle plan must not produce one.
    exit 0
fi
# Gated plan: the gate alone decides (its own loop guard, block cap and stall check).
if plan_mode_has "$PLAN_FILE" gate; then
    json_true stop_hook_active "$INPUT" && exit 0
    OUT="$("$BASH" "$SKILL_SCRIPTS/check-complete.sh" --gate "$PLAN_FILE" 2>/dev/null)"
    case "$OUT" in
        '[planning-with-files] Gated plan incomplete'*) hook_block "${1:-cursor}" "$OUT" ;;
    esac
    exit 0
fi
# Claude Code/Codex: block the stop once; stop_hook_active means we already did (loop guard; Cursor's is cursorLoopLimit).
json_true stop_hook_active "$INPUT" && exit 0
# Stall guard: block again only after a phase changed (added, removed or a new status) since
# the last block, so notes and a new Next Step don't cost an extra turn each.
STALL_DIR="$HOOK_CACHE/pwf-stop"
read -r STALL_KEY _ <<<"$(cd "$(dirname "$PLAN_FILE")" && pwd | cksum)"
STALL="$STALL_DIR/$STALL_KEY"
SUM="$(awk "${PHASE_AWK}"'{ phase_line(); if (ended_no != "") printf "%s=%s ", ended_no, ended_status }
    END { if (phase_no != "") printf "%s=%s", phase_no, phase_status }' "$PLAN_FILE" 2>/dev/null)"
PREV=''; { IFS= read -r PREV < "$STALL"; } 2>/dev/null
[ "$SUM" = "$PREV" ] && exit 0
{ mkdir -p "$STALL_DIR" && printf '%s\n' "$SUM" > "$STALL"; } 2>/dev/null
WHY=''; [ "${UNTICKED:-0}" -gt 0 ] && WHY=" $UNTICKED phase(s) $UNTICKED_WHY: tick them or set the status back."
MSG="[planning-with-files] Task incomplete ($COMPLETE/$TOTAL phases done, plan: ${PLAN_FILE#"$PWD"/}).$WHY Update progress.md, then read task_plan.md and continue working on the in-progress phase. If you are waiting for the user's answer or approval, say so in one line and stop."
# Block the stop: Claude Code gets a block decision, Cursor a followup_message that auto-continues
hook_block "${1:-cursor}" "$MSG"
exit 0
