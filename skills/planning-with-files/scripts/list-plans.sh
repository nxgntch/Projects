#!/bin/sh
# List saved named plans with their phase counts, or check the planning root.
# Usage: list-plans.sh [--verify-root]
# Operates on the current project; it never selects a plan or writes anything.
set -eu
# Shared helpers: slug check, containment, phase counts.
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
    printf '%s\n' 'Available plans:'
    # A linked plan directory is never a plan: no resolver selects it, so
    # listing it would advertise a PLAN_ID every route refuses. The plan file's
    # one canonical path covers its (unlinked) directory too.
    set --
    for _dir in "${PLAN_ROOT}"/*; do
        [ -d "${_dir}" ] || continue
        [ -L "${_dir}" ] && continue
        slug_is_valid "${_dir##*/}" || continue
        _plan_file="${_dir}/task_plan.md"
        [ -f "${_plan_file}" ] && [ -r "${_plan_file}" ] || continue
        is_within_root "${_plan_file}" || continue
        set -- "$@" "${_plan_file}"
    done
    if [ $# -eq 0 ]; then
        printf '%s\n' 'No named plans found.'
        return 0
    fi
    # One awk reads every plan; rows come back keyed by file, printed in listing order.
    phase_counts "$@" | LIST_ORDER="$(printf '%s\n' "$@")" WHY="$UNTICKED_WHY" awk -F '\t' '
        { key = $0; for (k = 1; k <= 5; k++) sub(/^[^\t]*\t/, "", key)   # the file is the rest of the line: a path may hold a tab
          row[key] = sprintf("%d/%d complete, %d in_progress, %d pending", $2, $1, $3, $4) ($5 ? ", " $5 " " ENVIRON["WHY"] : "") }
        END {
            n = split(ENVIRON["LIST_ORDER"], f, "\n")
            for (k = 1; k <= n; k++) {
                id = f[k]; sub(/\/task_plan\.md$/, "", id); sub(/.*\//, "", id)
                print "- " id " - " row[f[k]]
            }
        }'
    printf '%s\n' 'Set PLAN_ID to pin a session to one plan.'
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
