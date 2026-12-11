#!/usr/bin/env bash
# Check if all phases in task_plan.md are complete
# Default invocation: advisory echo, always exits 0.
# With --gate: deliberate completion gate, opt-in via .mode (plan dir or project root).
# The Stop hook calls it only with --gate, on a gated plan.
#
# Plan-file resolution (v2.40+):
#   1. $1 (explicit path) — the first argument that is not an option
#   2. resolve-plan-dir.sh: $PLAN_ID env → the one open plan
#   3. Legacy ./task_plan.md
#
# This restores slug-mode parity: the Stop hook and any caller invoking with
# zero args now respects the active plan dir instead of silently defaulting to
# the legacy root path.
#
# Gate mode (v3, --gate flag):
#   The gate is OFF unless ALL of these hold (design "Gate decision table"):
#     1. <plan-dir>/.mode or the project root's .mode contains "gate" (explicit opt-in)
#     2. an in_progress phase exists (not merely complete<total)
#     3. the block counter (<plan-dir>/.stop_blocks) is below cap (PWF_GATE_CAP)
#     4. the ledger advanced since the last block (stall → allow stop)
#   When all hold, it prints one "Gated plan incomplete" line and exits 0;
#   hooks/stop.sh turns that line into the host's block reply (and owns the
#   stop_hook_active loop guard). Otherwise it reports incomplete plans and exits 0;
#   completed plans stay silent in --gate mode, including legacy plans without .mode.
#   Without --gate, the explicit advisory report is unchanged.
#
# Per-invocation opt-out (PLANNING_DISABLED=1) for one-shot/unattended sessions that share
# a cwd with a plan but never opted into it.

[ "${PLANNING_DISABLED:-}" = "1" ] && exit 0
. "$(cd "$(dirname "$0")" && pwd)/plan-paths.sh"

GATE=0
PLAN_FILE=""
for _arg in "$@"; do
    case "$_arg" in
        --gate) GATE=1 ;;
        -*) echo "Unknown option: $_arg" >&2; exit 2 ;;
        *)
            if [ -z "$PLAN_FILE" ]; then
                PLAN_FILE="$_arg"
            fi
            ;;
    esac
done

PLAN_DIR=""
if [ -n "${PLAN_FILE}" ]; then
    PLAN_DIR="$(dirname "${PLAN_FILE}")"
else
    SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd 2>/dev/null)" || SCRIPT_DIR="."
    if [ "$(pwf_resolve --check-ambiguity 2>/dev/null)" = "PWF_PLAN_AMBIGUOUS_V1" ]; then
        [ "$GATE" -eq 1 ] || echo "[planning-with-files] Multiple plans are available. Set PLAN_ID=<slug> to read one plan's completion state."
        exit 0
    fi
    # The hooks' lookup: the selected plan, else the root plan under a
    # valid PWF_PLAN_ROOT pin or the cwd; empty when a selector is refused.
    PLAN_FILE="$(pwf_resolve --plan-file 2>/dev/null)"
    if [ -n "${PLAN_FILE}" ]; then
        PLAN_DIR="$(dirname "${PLAN_FILE}")"
    elif [ -n "${PLAN_ID:-}" ] || [ -n "${PWF_PLAN_ROOT:-}" ]; then
        # Explicit selectors are bindings, not hints. The shared
        # resolver rejected one, so the legacy cwd fallback below must not run:
        # answering a mistyped pin with the ROOT plan's completion state is the
        # same wrong-plan harm the binding removes, and here it would decide
        # whether an autonomous run is allowed to stop.
        echo "[planning-with-files] An explicit PLAN_ID or PWF_PLAN_ROOT did not resolve to a plan; no completion state was read and no other plan was substituted."
        exit 0
    else
        PLAN_FILE="task_plan.md"
        PLAN_DIR="."
    fi
fi

if [ ! -f "$PLAN_FILE" ]; then
    # Automatic gate checks have nothing to report without a plan (header:
    # "plans stay silent in --gate mode"); the explicit report keeps its notice.
    [ "$GATE" -eq 1 ] && exit 0
    echo "[planning-with-files] No task_plan.md found — no active planning session."
    exit 0
fi

# One status per phase, the same count every planning script uses.
IFS="$(printf '\t')" read -r TOTAL COMPLETE IN_PROGRESS PENDING _ UNTICKED <<EOF_COUNTS
$(phase_counts "$PLAN_FILE")
EOF_COUNTS
: "${TOTAL:=0}" "${COMPLETE:=0}" "${IN_PROGRESS:=0}" "${PENDING:=0}"

# No "### Phase" headings -> not a phase-structured plan. Report
# nothing rather than a false "0/0 phases complete" status. With TOTAL=0 the
# gate can never legitimately block (IN_PROGRESS is also 0), so exit is safe.
if [ "$TOTAL" -eq 0 ]; then
    exit 0
fi

# Explicit status reports retain completion text. Automatic gate checks have
# nothing to report on success; keep evaluating all gate guards before here.
advisory_report() {
    if [ "$COMPLETE" -eq "$TOTAL" ]; then
        [ "$GATE" -eq 1 ] && return 0
        echo "[planning-with-files] ALL PHASES COMPLETE ($COMPLETE/$TOTAL). If the user has additional work, add new phases to task_plan.md before starting."
    else
        echo "[planning-with-files] Task in progress ($COMPLETE/$TOTAL phases complete). Update progress.md before stopping."
        if [ "${UNTICKED:-0}" -gt 0 ]; then
            echo "[planning-with-files] $UNTICKED phase(s) $UNTICKED_WHY: tick them or set the status back."
        fi
        if [ "$IN_PROGRESS" -gt 0 ]; then
            echo "[planning-with-files] $IN_PROGRESS phase(s) still in progress."
        fi
        if [ "$PENDING" -gt 0 ]; then
            echo "[planning-with-files] $PENDING phase(s) pending."
        fi
    fi
}

# ---- Default (advisory) path: byte-equivalent to v2.43 ----
if [ "$GATE" -ne 1 ]; then
    advisory_report
    exit 0
fi

# ---- Gate path (--gate). Resolves to advisory unless every guard says block. ----

# Guard 1: gated mode. "gate" in the plan dir's .mode or the project root's
# .mode (a floor a plan cannot drop) arms it; otherwise advisory mode.
if ! plan_mode_has "${PLAN_FILE}" gate; then
    advisory_report
    exit 0
fi

# Guard 2: an in_progress phase must exist. Merely complete<total is a normal
# state and must NOT block.
if [ "$IN_PROGRESS" -le 0 ]; then
    advisory_report
    exit 0
fi

# ledger_line_count: total lines across all <plan-dir>/ledger-*.jsonl files.
# Echoes a single integer (0 when no ledger files exist).
ledger_line_count() {
    _total=0
    for _lf in "${PLAN_DIR}"/ledger-*.jsonl; do
        [ -f "${_lf}" ] || continue
        _n=$(grep -c '' "$_lf" 2>/dev/null); _total=$((_total + ${_n:-0}))
    done
    printf "%s" "${_total}"
}

case "${PWF_GATE_CAP:-}" in *[!0-9]*) unset PWF_GATE_CAP ;; esac
CAP="${PWF_GATE_CAP:-20}"

BLOCKS_FILE="${PLAN_DIR}/.stop_blocks"
{ read -r BLOCKS < "${BLOCKS_FILE}"; } 2>/dev/null || BLOCKS=0
case "${BLOCKS}" in
    ''|*[!0-9]*) BLOCKS=0 ;;
esac

LEDGER_FILE="${PLAN_DIR}/.gate_last_ledger"
{ read -r LEDGER_PREV < "${LEDGER_FILE}"; } 2>/dev/null || LEDGER_PREV=0
case "${LEDGER_PREV}" in
    ''|*[!0-9]*) LEDGER_PREV=0 ;;
esac
LEDGER_NOW="$(ledger_line_count)"

# Guard 4: block-count cap. At or over the cap, allow the stop.
if [ "${BLOCKS}" -ge "${CAP}" ]; then
    advisory_report
    echo "[planning-with-files] gate cap reached ($BLOCKS/$CAP) — allowing stop."
    exit 0
fi

# Guard 5: stall detection. If we have blocked before (BLOCKS > 0) and the
# ledger line count has not advanced since the last block, nothing progressed:
# allow the stop instead of looping.
if [ "${BLOCKS}" -gt 0 ] && [ "${LEDGER_NOW}" -eq "${LEDGER_PREV}" ]; then
    advisory_report
    echo "[planning-with-files] no progress since last gate block — allowing stop."
    exit 0
fi

# All guards passed: block the stop.
# first_in_progress_phase: heading text (without "### ") of the first phase
# whose status is in_progress, by the phase rule the counts use.
first_in_progress_phase() {
    awk "${PHASE_AWK}"'
        { phase_line() }
        ended_no != "" && ended_status == "in_progress" { print ended_unticked " " ended_heading; found = 1; exit }
        END { if (!found && phase_status == "in_progress") print phase_unticked " " phase_heading }
    ' "$PLAN_FILE"
}

PHASE_NAME="$(first_in_progress_phase)"
PHASE_STATE="is in_progress"
case "${PHASE_NAME}" in 1\ *) PHASE_STATE="has unchecked checklist items" ;; esac
PHASE_NAME="${PHASE_NAME#[01] }"
if [ -z "${PHASE_NAME}" ]; then
    PHASE_NAME="unknown phase"
fi

# A gate file a repo replaced with a symlink is never written through, and one it made a folder cannot count;
# without its counter the gate cannot cap, so it stays off.
gate_off() { echo "[planning-with-files] Gate off: a gate file is a symlink or not a file, so the gate cannot count its blocks."; exit 0; }
for f in "${BLOCKS_FILE}" "${LEDGER_FILE}"; do
    refuse_symlink "$f" 2>/dev/null && { [ ! -e "$f" ] || [ -f "$f" ]; } || gate_off
done
NEW_BLOCKS=$((BLOCKS + 1))
{ printf "%s\n" "${NEW_BLOCKS}" > "${BLOCKS_FILE}" && printf "%s\n" "${LEDGER_NOW}" > "${LEDGER_FILE}"; } 2>/dev/null || gate_off

printf "[planning-with-files] Gated plan incomplete: phase '%s' %s (%s/%s complete, gate block %s/%s). Finish or update the plan, then stop.\n" \
    "${PHASE_NAME}" "${PHASE_STATE}" "${COMPLETE}" "${TOTAL}" "${NEW_BLOCKS}" "${CAP}"
exit 0
