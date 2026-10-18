#!/bin/bash
# planning-with-files: Stop hook for Cursor, or Claude Code/Codex with `claude`.
# While a phase is in progress, Cursor gets a followup_message and Claude
# Code/Codex get one stop block, again only once the plan has changed.
# A gated plan (.mode has "gate") defers to the skill's completion gate instead.
# Always exits 0 — uses JSON stdout for control.

HOOK_DIR="$(dirname "$0")"
DISABLED_REPLY='' . "$HOOK_DIR/planning-env.sh"
INPUT=''; [ -t 0 ] || INPUT="$(cat)"

# The skill's resolver picks the plan file for every hook (empty = a refused PLAN_ID or PWF_PLAN_ROOT, no plan).
PLAN_FILE="$("$BASH" --posix "$SKILL_SCRIPTS/resolve-plan-dir.sh" --plan-file 2>/dev/null)"

if [ ! -f "$PLAN_FILE" ]; then
    # No plan file = no planning session, allow stop
    exit 0
fi

# The skill's completion check owns the phase count.
read -r TOTAL COMPLETE IN_PROGRESS PENDING <<EOF
$("$BASH" "$SKILL_SCRIPTS/check-complete.sh" --counts "$PLAN_FILE" 2>/dev/null)
EOF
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
    OUT="$(printf '%s' "$INPUT" | "$BASH" "$SKILL_SCRIPTS/check-complete.sh" --gate "$PLAN_FILE" 2>/dev/null)"
    case "$OUT" in
        '{"decision":"block"'*)
            if [ "${1:-}" = "claude" ]; then printf '%s\n' "$OUT"
            else printf '%s\n' "$OUT" | sed 's/^{"decision":"block","reason":/{"followup_message":/'; fi ;;
    esac
    exit 0
fi
# Claude Code: block the stop once; stop_hook_active means we already did (loop guard).
[ "${1:-}" = "claude" ] && [[ $INPUT =~ \"stop_hook_active\":\ *true ]] && exit 0
# Stall guard: block again only after the plan changed since the last block,
# so an untouched in-progress plan doesn't cost an extra turn every turn.
STALL_DIR="${XDG_CACHE_HOME:-${HOME:-/tmp}/.cache}/pwf-stop"
read -r STALL_KEY _ <<<"$(cd "$(dirname "$PLAN_FILE")" && pwd | cksum)"
STALL="$STALL_DIR/$STALL_KEY"
SUM="$(cksum < "$PLAN_FILE")"
PREV=''; { read -r PREV < "$STALL"; } 2>/dev/null
[ "$SUM" = "$PREV" ] && exit 0
{ mkdir -p "$STALL_DIR" && printf '%s\n' "$SUM" > "$STALL"; } 2>/dev/null
. "$HOOK_DIR/json.sh"
MSG="[planning-with-files] Task incomplete ($COMPLETE/$TOTAL phases done, plan: ${PLAN_FILE#"$PWD"/}). Update progress.md, then read task_plan.md and continue working on the in-progress phase."
MSG="$(escape_for_json "$MSG")"
if [ "${1:-}" = "claude" ]; then
    echo "{\"decision\": \"block\", \"reason\": \"$MSG\"}"
else
    # Cursor: auto-continue via followup_message
    echo "{\"followup_message\": \"$MSG\"}"
fi
exit 0
