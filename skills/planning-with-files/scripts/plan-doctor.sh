#!/bin/sh
# planning-with-files: plan-doctor — one-pass self-check for the mechanisms
# that fail silently. Run from the project root:
#
#   sh scripts/plan-doctor.sh
#
# Answers:
#   - does plan resolution work here, and which plan wins?
#   - does hook injection actually emit plan context?
#   - is the canonicalizer producing comparable paths? (Windows-native
#     coreutils emit C:\-style output; older planning-with-files went
#     silently dark on such machines)
#   - is the plan attested, and is the attestation file where hooks look?
#   - what does one hook fire cost in wall-clock?
#
# Diagnostic only. Writes nothing.
# Always exits 0.

set -u

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd -P 2>/dev/null)" || SCRIPT_DIR="."
. "${SCRIPT_DIR}/plan-paths.sh"

ok()   { printf 'PASS  %s\n' "$1"; }
warn() { printf 'WARN  %s\n' "$1"; }
fail() { printf 'FAIL  %s\n' "$1"; }
info() { printf 'info  %s\n' "$1"; }

echo '=== planning-with-files plan-doctor ==='
info "cwd: ${PWD}"
info "uname: $(uname -s 2>/dev/null || echo unknown)"
[ "${PLANNING_DISABLED:-}" = "1" ] && warn "PLANNING_DISABLED=1 is set — every hook exits immediately in this environment"

# --- [1] canonicalizer probe -------------------------------------------------
CANON="$(realpath . 2>/dev/null)" || CANON=""
[ -z "${CANON}" ] && { CANON="$(readlink -f . 2>/dev/null)" || CANON=""; }
case "${CANON}" in
    '')
        warn "no realpath/readlink canonicalizer answered — nothing resolves; set PWF_TRUSTED_PYTHON=<absolute python3 path>"
        ;;
    *\\*)
        info "canonicalizer emits Windows-style paths (${CANON}) — handled here; older planning-with-files resolved nothing on this machine"
        ;;
    *)
        info "canonicalizer: ${CANON}"
        ;;
esac

# --- [2] plan resolution -----------------------------------------------------
RES=""
if [ -f "${SCRIPT_DIR}/resolve-plan-dir.sh" ]; then
    RES="$(pwf_resolve 2>/dev/null)" || RES=""
    ROOT_PLAN="$(pwf_resolve --plan-file 2>/dev/null)" || ROOT_PLAN=""
    if [ -n "${RES}" ]; then
        ok "resolver: active plan dir = ${RES}"
    elif [ -n "${ROOT_PLAN}" ] && [ -f "${ROOT_PLAN}" ]; then
        ok "resolver: legacy root plan (./task_plan.md)"
    elif [ "$(pwf_resolve --check-ambiguity 2>/dev/null)" = "PWF_PLAN_AMBIGUOUS_V1" ]; then
        info "resolver: several plans are open, so none is picked (see below)"
    elif [ -d "${PWF_PLANNING}" ]; then
        fail "resolver: ${PWF_PLANNING}/ exists but nothing resolves — check that plan dirs contain task_plan.md"
    else
        info "resolver: no plan in this directory (run bash scripts/init-session.sh to create one)"
    fi
else
    warn "resolve-plan-dir.sh not found next to plan-doctor — unexpected install layout"
fi

# --- [3] hook injection ------------------------------------------------------
# The plugin's SessionStart hook is what injects the plan: <root>/hooks/ sits
# three levels above this script (SCRIPT_DIR is physical, so a symlinked
# Cursor install finds it too).
HOOKS="${SCRIPT_DIR}/../../../hooks"
if [ -f "${HOOKS}/plan-inject.sh" ]; then
    OUT="$(bash "${HOOKS}/plan-inject.sh" 2>/dev/null)" || OUT=""
    # Classify on the hook's FIRST line, never on substrings of the whole
    # output: the plan body follows the banner verbatim, so a
    # phase line reading "fix the false PLAN TAMPERED warning" would otherwise
    # report a hash mismatch on a correctly attested plan. Every refusal is one
    # line and the injected plan always starts with the ACTIVE PLAN banner. An
    # unrecognized line warns instead of passing.
    FIRST="$(printf '%s\n' "${OUT}" | head -n 1)"
    BYTES="$(printf '%s' "${OUT}" | wc -c | tr -d '[:space:]')"
    case "${FIRST}" in
        '')
            if [ -n "${RES}" ] || [ -f task_plan.md ]; then
                fail "injection: a plan resolves but plan-inject.sh emitted NOTHING — hooks are dark. Known silent causes: older planning-with-files with a Windows-native realpath on PATH; PLANNING_DISABLED=1; a plan dir outside the project root."
            else
                ok "injection: silent because no plan exists here (correct behavior)"
            fi
            ;;
        *'ACTIVE PLAN'*)
            ok "injection: emits plan context (${BYTES} bytes)"
            ;;
        *'PLAN TAMPERED'*)
            warn "injection: plan is attested but the hash mismatches — run sh scripts/attest-plan.sh to re-approve the current plan"
            ;;
        *'not attested'*)
            warn "injection: autonomous plan without attestation — run sh scripts/attest-plan.sh once to arm injection"
            ;;
        *'Multiple plans'*)
            warn "injection: several plans are open and none is chosen — set PLAN_ID=<slug> for this session (sh scripts/list-plans.sh shows them); hooks refuse to guess"
            ;;
        *'Ambiguous plan'*)
            warn "injection: nested-plan ambiguity — a project directly below this cwd carries its own plan, so hooks refuse to guess. Pin the thread with PWF_PLAN_ROOT=<absolute project root> or PLAN_ID=<slug>"
            ;;
        *'PWF_PLAN_ROOT is not a supported absolute local directory'*)
            warn "injection: PWF_PLAN_ROOT points at something that is not an absolute local directory — fix or unset the pin; a broken pin fails closed and injects nothing"
            ;;
        *'PLAN_ID does not name a plan directory'*)
            warn "injection: PLAN_ID names no plan directory — fix or unset the pin; a set PLAN_ID is a binding and fails closed rather than selecting another plan"
            ;;
        *)
            warn "injection: plan-inject.sh emitted ${BYTES} bytes but no ACTIVE PLAN banner, so no plan context reached the model. This is a notice this doctor does not recognize; read it directly with: bash ${HOOKS}/plan-inject.sh"
            ;;
    esac
else
    warn "hooks/ not found beside this skill — this install route ships no hook payload"
fi

# --- [4] attestation ---------------------------------------------------------
ATT="$(attestation_path "$(pwf_resolve --plan-file 2>/dev/null)")"
if [ -f "${ATT}" ]; then
    info "attestation present: ${ATT}"
else
    info "attestation: none (opt-in in legacy mode; default-on in v3 modes; run sh scripts/attest-plan.sh after approving the plan)"
fi

# --- [6] hook latency --------------------------------------------------------
if [ -f "${HOOKS}/plan-inject.sh" ]; then
    T0="$(date +%s%N 2>/dev/null)" || T0=""
    bash "${HOOKS}/plan-inject.sh" >/dev/null 2>&1
    T1="$(date +%s%N 2>/dev/null)" || T1=""
    case "${T0}${T1}" in
        ''|*[!0-9]*)
            info "hook latency: skipped (no nanosecond clock on this date binary)"
            ;;
        *)
            MS=$(( (T1 - T0) / 1000000 ))
            info "one plan-inject.sh fire: ${MS}ms wall-clock"
            ;;
    esac
fi

echo '=== plan-doctor done ==='
exit 0
