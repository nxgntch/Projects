#!/bin/sh
# planning-with-files: resolve active plan directory.
#
# Resolution order:
#   1. $PLAN_ID env var → ./.planning/$PLAN_ID/ if exists
#   2. Several open plans → empty stdout (ambiguous; finished plans don't count)
#   3. Exactly one open plan → that plan
#   4. Otherwise empty stdout (caller falls back to legacy ./task_plan.md);
#      a finished plan is selected only by PLAN_ID
#
# Always exits 0. Never errors out the agent loop.
#
# Usage:
#   PLAN_DIR="$(sh scripts/resolve-plan-dir.sh)"
#   PLAN_FILE="${PLAN_DIR:+$PLAN_DIR/}task_plan.md"
#   PLAN_FILE="$(sh scripts/resolve-plan-dir.sh --plan-file)"  # empty = no plan; a bare task_plan.md may not exist, so check -f
#   Scripts that load plan-paths.sh call pwf_resolve with the same arguments.

set -u

# Optional probe distinguishes ambiguity from the empty legacy-root result.
# Both modes keep stdout data-only and always exit zero.
CHECK_AMBIGUITY=0
if [ "${1:-}" = "--check-ambiguity" ]; then
    CHECK_AMBIGUITY=1
    shift
fi
# --plan-file prints the task_plan.md the hooks read instead (see the end).
PLAN_FILE_MODE=0
if [ "${1:-}" = "--plan-file" ]; then
    PLAN_FILE_MODE=1
    shift
fi
# Shared helpers: slug check, Windows paths, trusted Python, canonicalize.
# Started through pwf_resolve, the caller has already loaded plan-paths.sh.
if [ -z "${_pwf_in_process:-}" ]; then
    [ -f "$(cd "$(dirname "$0")" && pwd)/plan-paths.sh" ] || { echo "planning-with-files: plan-paths.sh is missing beside $0" >&2; exit 0; }
    . "$(cd "$(dirname "$0")" && pwd)/plan-paths.sh"
fi
PLAN_ROOT="${1:-${PWD}/${PWF_PLANNING}}"

# --- PWF_PLAN_ROOT: absolute plan-root binding. ---
# A thread whose cwd is a shared PARENT of the real project (e.g. /workspace
# holding /workspace/project with its own .planning) resolves the parent's
# plan on every call and never sees the nested one. PWF_PLAN_ROOT names the
# project root whose .planning must be used. It is the highest-precedence
# binding: it overrides both the ${PWD} default and the positional argument,
# because an adapter passing ".planning" is spelling out the cwd default, not
# overriding a user's deliberate pin. A pin that is not a directory fails
# CLOSED: the resolver emits nothing, so no caller can be handed the
# ambiguous cwd plan the pin was escaping (the injection routes own the
# user-facing notice; stdout here is the data channel and must stay clean).
# With the variable unset, behavior is byte-identical to the legacy shape.
PWF_ROOT_PIN=""
if [ -n "${PWF_PLAN_ROOT:-}" ]; then
    case "${PWF_PLAN_ROOT}" in
        \\\\*|//*|[A-Za-z]:[!\\/]*) _pwf_pin_absolute=0 ;;
        /*|[A-Za-z]:[\\/]*) _pwf_pin_absolute=1 ;;
        *) _pwf_pin_absolute=0 ;;
    esac
    if [ "$_pwf_pin_absolute" = "1" ] && [ -d "${PWF_PLAN_ROOT}" ]; then
        PWF_ROOT_PIN="${PWF_PLAN_ROOT}"
        PLAN_ROOT="${PWF_PLAN_ROOT}/${PWF_PLANNING}"
    else
        exit 0
    fi
fi

# A linked plan directory (symlink or junction; `-L` sees both under Git
# Bash) is never selectable: not by PLAN_ID, and it never counts below.
resolve_from_env() {
    plan_id="${PLAN_ID:-}"
    slug_is_valid "${plan_id}" || return 1
    candidate="${PLAN_ROOT}/${plan_id}"
    [ -L "${candidate}" ] && return 1
    if [ -d "${candidate}" ] && is_within_root "${candidate}"; then
        printf "%s\n" "${candidate}"
        return 0
    fi
    return 1
}

# A set PLAN_ID is a BINDING, not a hint.
#
# resolve_from_env returns 1 both when no selector was set and when the
# selector was rejected, so continuing the chain after it turned a
# one-character typo into a silent switch: another plan
# answered instead, attest-plan.sh locked THAT plan at rc=0, and injection
# followed the attestation onto it. attest-plan.sh must never fall back to
# another plan.
#
# Any non-empty PLAN_ID therefore terminates resolution here, whether it was
# rejected for slug shape (traversal), for naming no directory, or for failing
# containment. The caller receives an empty result and takes its own
# fail-closed path rather than a different plan. PWF_PLAN_ROOT, the sibling
# selector, has always failed closed on any bad value; the two selectors
# now agree.
#
# An EMPTY PLAN_ID still means "unset": init-session.sh passes
# PLAN_ID="${PLAN_ID:-}" into attest-plan.sh on the legacy path and depends on
# that spelling resolving the root plan.
#
# Exit status stays 0 on the refusal (see the header contract). Emptiness is
# the fail-closed signal on this channel, exactly as the PWF_PLAN_ROOT guard
# above already does it; a non-zero status would kill callers running under
# set -e for a condition that is not an internal error.
# Count conservatively, just like injection: slug-valid live plan files.
# Finished plans (every phase complete) don't compete, so finishing task A and
# starting task B never turns ambiguous. A plan without phases stays open.
PLAN_AMBIGUOUS=0
OPEN_PLAN=""
if [ -z "${PLAN_ID:-}" ]; then
    PLAN_COUNT=0
    set --
    for plan_candidate in "${PLAN_ROOT}"/*/task_plan.md; do
        plan_candidate_dir="${plan_candidate%/task_plan.md}"
        [ -L "$plan_candidate_dir" ] && continue
        [ -f "$plan_candidate" ] || continue
        slug_is_valid "${plan_candidate_dir##*/}" || continue
        set -- "$@" "$plan_candidate"
    done
    if [ "$#" -gt 0 ]; then
        _tab="$(printf '\t')"
        while IFS="$_tab" read -r _t _c _i _p plan_candidate; do
            [ "$_t" -gt 0 ] && [ "$_c" -eq "$_t" ] && continue
            OPEN_PLAN="${plan_candidate%/task_plan.md}"
            PLAN_COUNT=$((PLAN_COUNT + 1))
        done <<EOF_COUNTS
$(phase_counts "$@")
EOF_COUNTS
        [ "$PLAN_COUNT" -gt 1 ] && PLAN_AMBIGUOUS=1
    fi
fi
# The one open plan, when finished plans are all that compete with it.
resolve_open_plan() {
    [ -n "$OPEN_PLAN" ] && [ "${PLAN_COUNT:-0}" -eq 1 ] && is_within_root "$OPEN_PLAN" &&
        printf "%s\n" "$OPEN_PLAN"
}
if [ "$CHECK_AMBIGUITY" = "1" ]; then
    [ "$PLAN_AMBIGUOUS" = "1" ] && printf '%s\n' 'PWF_PLAN_AMBIGUOUS_V1'
    exit 0
fi

# --plan-file: the hooks' one plan lookup. Prints the selected plan's
# task_plan.md, else the legacy root one (under the pin when PWF_PLAN_ROOT is
# set). A refused PLAN_ID prints nothing, like a refused PWF_PLAN_ROOT above:
# a broken selector picks no plan, never the cwd one it was escaping. Several
# open plans print nothing too (callers check --check-ambiguity for the notice).
if [ "$PLAN_FILE_MODE" = "1" ]; then
    PLAN_DIR=""
    if [ -n "${PLAN_ID:-}" ]; then
        PLAN_DIR="$(resolve_from_env)" || exit 0
    elif [ "$PLAN_AMBIGUOUS" = "0" ]; then
        PLAN_DIR="$(resolve_open_plan)"
    else
        exit 0
    fi
    [ -n "$PLAN_DIR" ] || PLAN_DIR="${PWF_ROOT_PIN}"
    printf '%s\n' "${PLAN_DIR:+$PLAN_DIR/}task_plan.md"
    exit 0
fi
[ "$PLAN_AMBIGUOUS" = "1" ] && exit 0

if [ -n "${PLAN_ID:-}" ]; then
    resolve_from_env && exit 0
    exit 0
fi
resolve_open_plan
exit 0
