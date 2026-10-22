#!/bin/sh
# List saved named plans with their phase counts, or check the planning root.
# Usage: list-plans.sh [--verify-root]
# Operates on the current project; it never selects a plan or writes anything.
set -eu
# Shared helpers: slug check, containment, phase counts.
[ -f "$(cd "$(dirname "$0")" && pwd)/plan-paths.sh" ] || { echo "planning-with-files: plan-paths.sh is missing beside $0" >&2; exit 1; }
. "$(cd "$(dirname "$0")" && pwd)/plan-paths.sh"
pwf_project_root || { printf '%s\n' 'Error: PWF_PLAN_ROOT is not an absolute directory.' >&2; exit 1; }
PLAN_ROOT="${PROJECT_ROOT}/${PWF_PLANNING}"

root_error() {
    printf '%s\n' 'Error: planning directory is outside the project or cannot be verified.' >&2
    return 1
}

# Constant-time check for callers that are about to create a plan: the
# planning root, when present, must be inside the project.
verify_root() {
    if [ -d "${PLAN_ROOT}" ] && ! is_within_root "${PLAN_ROOT}"; then root_error; fi
}

list_plans() {
    if [ ! -d "${PLAN_ROOT}" ]; then
        printf '%s\n' 'No planning directory found.'
        return 0
    fi
    is_within_root "${PLAN_ROOT}" || root_error
    _found=0
    printf '%s\n' 'Available plans:'
    for _dir in "${PLAN_ROOT}"/*; do
        [ -d "${_dir}" ] || continue
        # A linked plan directory is never a plan: no resolver selects
        # it, so listing it would advertise a PLAN_ID every route refuses.
        [ -L "${_dir}" ] && continue
        _id="${_dir##*/}"
        slug_is_valid "${_id}" || continue
        is_within_root "${_dir}" || continue
        _plan_file="${_dir}/task_plan.md"
        [ -f "${_plan_file}" ] && [ -r "${_plan_file}" ] || continue
        is_within_root "${_plan_file}" || continue
        _status="$(phase_counts "${_plan_file}" | awk -F '\t' '{ printf "%d/%d complete, %d in_progress, %d pending", $2, $1, $3, $4 }')" || continue
        printf '%s\n' "- ${_id} - ${_status}"
        _found=1
    done
    if [ "${_found}" -eq 0 ]; then
        printf '%s\n' 'No named plans found.'
    else
        printf '%s\n' 'Set PLAN_ID to pin a session to one plan.'
    fi
}

case "${1:-}" in
    '') list_plans ;;
    --verify-root) verify_root ;;
    --help|-h)
        printf '%s\n' 'Usage: list-plans.sh [--verify-root]' \
            'Lists saved named plans in the current project without selecting a plan.' \
            '--verify-root checks the planning root without listing or selecting.' ;;
    *) printf '%s\n' "Error: unknown argument: $1" >&2; exit 1 ;;
esac
