#!/bin/sh
# planning-with-files: lock the current task_plan.md content with a SHA-256 attestation.
#
# Use after you finalise (or intentionally edit) a plan. The hooks then refuse
# to inject plan content into the model context if the file diverges from the
# attested hash, surfacing a "[PLAN TAMPERED]" warning instead.
#
# Resolution:
#   1. --target root or <plan-id> → root or named plan under $PWF_PLAN_ROOT (default: cwd)
#   2. $PLAN_ID env var → ./.planning/$PLAN_ID/
#   3. The one open plan, else newest ./.planning/<dir>/ by mtime
#   4. Current directory when it is .planning/<valid-slug>/
#   5. Legacy ./task_plan.md at project root
#
# Usage:
#   sh scripts/attest-plan.sh         # attest the active plan
#   sh scripts/attest-plan.sh --show  # print the stored hash
#   sh scripts/attest-plan.sh --clear # remove the attestation (re-open the plan)
#   sh scripts/attest-plan.sh --target root      # attest the legacy root plan
#   sh scripts/attest-plan.sh --target <plan-id> # attest one named plan

set -u

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
RESOLVER="${SCRIPT_DIR}/resolve-plan-dir.sh"
# Shared helpers: slug check, Windows paths, trusted Python, canonicalize.
[ -f "${SCRIPT_DIR}/plan-paths.sh" ] || { echo "planning-with-files: plan-paths.sh is missing beside $0" >&2; exit 1; }
. "${SCRIPT_DIR}/plan-paths.sh"

resolve_from_slug_cwd() {
    slug_cwd="$(pwd -P 2>/dev/null)" || return 1
    planning_dir="${slug_cwd%/*}"
    [ "${planning_dir##*/}" = ".planning" ] || return 1
    plan_id="${slug_cwd##*/}"
    slug_is_valid "${plan_id}" || return 1
    [ -f "${slug_cwd}/task_plan.md" ] || return 1
    printf "%s\n" "${slug_cwd}/task_plan.md"
}

resolve_plan_file() {
    if [ -n "${target:-}" ]; then
        if [ "${target}" = "root" ]; then
            target_root="."
            if [ -n "${PWF_PLAN_ROOT:-}" ]; then
                # Match the shared resolver's supported absolute local pins.
                # A valid project-root junction is intentional, so resolve it.
                case "${PWF_PLAN_ROOT}" in
                    \\\\*|//*|[A-Za-z]:[!\\/]*) return 1 ;;
                    /*|[A-Za-z]:[\\/]*) ;;
                    *) return 1 ;;
                esac
                target_root="$(cd "${PWF_PLAN_ROOT}" 2>/dev/null && pwd -P)" || return 1
            fi
            [ ! -L "${target_root}/task_plan.md" ] || return 1
            [ -f "${target_root}/task_plan.md" ] || return 1
            printf "%s\n" "${target_root}/task_plan.md"
            return 0
        fi
        slug_is_valid "${target}" || return 1
        # Reuse the binding, project-pin and containment rules. A flag replaces
        # PLAN_ID for this call only; it does not change the shared pointer.
        [ -f "${RESOLVER}" ] || return 1
        target_dir="$(PLAN_ID="${target}" sh "${RESOLVER}" 2>/dev/null)" || return 1
        [ -n "${target_dir}" ] || return 1
        # Use the shell's physical path spelling: native Windows backslashes
        # make sha256sum prefix its output with an escaped-filename marker.
        target_dir="$(cd "${target_dir}" 2>/dev/null && pwd -P)" || return 1
        [ ! -L "${target_dir}/task_plan.md" ] || return 1
        [ -f "${target_dir}/task_plan.md" ] || return 1
        printf "%s\n" "${target_dir}/task_plan.md"
        return 0
    fi

    # The hooks' plan lookup. A bare task_plan.md means no named plan was
    # picked; an absolute script path does not change the invoking shell's
    # cwd, so a slug plan directory as cwd keeps slug-mode storage.
    [ -f "${RESOLVER}" ] || return 1
    plan_file="$(sh "${RESOLVER}" --plan-file 2>/dev/null)"
    if [ -z "${plan_file}" ] && [ "$(sh "${RESOLVER}" --check-ambiguity 2>/dev/null)" = "PWF_PLAN_AMBIGUOUS_V1" ]; then
        printf "[plan-attest] Multiple plans are available. Set PLAN_ID=<slug>; nothing was attested.\n" >&2
        return 1
    fi
    if [ "${plan_file}" = "task_plan.md" ]; then
        resolve_from_slug_cwd && return 0
        plan_file="./task_plan.md"
    fi
    [ -f "${plan_file}" ] || return 1
    printf "%s\n" "${plan_file}"
}

attestation_path_for() {
    plan_file="$1"
    plan_dir="$(dirname "${plan_file}")"
    if [ "${target:-}" = "root" ]; then
        printf "%s\n" "${plan_dir}/.plan-attestation"
    elif [ "${plan_dir}" = "." ]; then
        # Legacy mode: store at project root.
        printf "%s\n" "./.plan-attestation"
    else
        printf "%s\n" "${plan_dir}/.attestation"
    fi
}

compute_hash() {
    target="$1"
    if command -v sha256sum >/dev/null 2>&1; then
        sha256sum "${target}" | awk '{print $1}'
    elif command -v shasum >/dev/null 2>&1; then
        shasum -a 256 "${target}" | awk '{print $1}'
    else
        printf "ERROR: no sha256 utility available\n" >&2
        return 1
    fi
}

mode="attest"
target=""
usage_error() {
    printf "Usage: %s [--show|--clear|--target root|<plan-id>]\n" "$0" >&2
    exit 2
}
case "${1:-}" in
    --show)  [ "$#" -eq 1 ] || usage_error; mode="show"  ;;
    --clear) [ "$#" -eq 1 ] || usage_error; mode="clear" ;;
    --target)
        [ "$#" -eq 2 ] || usage_error
        [ -n "$2" ] || usage_error
        target="$2"
        ;;
    "") [ "$#" -eq 0 ] || usage_error ;;
    *) usage_error ;;
esac

plan_file="$(resolve_plan_file)" || {
    # Name the actual cause. "No task_plan.md found" is true but misleading
    # when the plan exists and an explicit selector was rejected: a mistyped
    # PLAN_ID used to attest a DIFFERENT plan at rc=0, and an operator
    # who now sees a generic not-found is likely to go looking for the wrong
    # problem. The selectors are bindings, so say which one refused.
    if [ -n "${target:-}" ]; then
        printf "[plan-attest] --target %s did not resolve to a plan. An explicit target is a binding: nothing was attested and no other plan was substituted.\n" "${target}" >&2
    elif [ -n "${PLAN_ID:-}" ]; then
        printf "[plan-attest] PLAN_ID=%s names no plan directory under .planning. An explicit selector is a binding: nothing was attested and no other plan was substituted.\n" "${PLAN_ID}" >&2
    elif [ -n "${PWF_PLAN_ROOT:-}" ]; then
        printf "[plan-attest] PWF_PLAN_ROOT=%s did not resolve to a project root holding a plan. An explicit pin is a binding: nothing was attested and no other plan was substituted.\n" "${PWF_PLAN_ROOT}" >&2
    else
        printf "[plan-attest] No task_plan.md found. Create a plan first.\n" >&2
    fi
    exit 1
}

attestation_file="$(attestation_path_for "${plan_file}")"

case "${mode}" in
    show)
        if [ -f "${attestation_file}" ]; then
            printf "Plan: %s\n" "${plan_file}"
            printf "Attestation: %s\n" "${attestation_file}"
            printf "SHA-256: %s\n" "$(cat "${attestation_file}")"
        else
            printf "[plan-attest] No attestation set for %s.\n" "${plan_file}"
            exit 1
        fi
        ;;
    clear)
        if [ -f "${attestation_file}" ]; then
            rm -f "${attestation_file}"
            printf "[plan-attest] Cleared attestation for %s.\n" "${plan_file}"
        else
            printf "[plan-attest] No attestation to clear.\n"
        fi
        ;;
    attest)
        printf "Plan: %s\n" "${plan_file}"
        printf "Attestation: %s\n" "${attestation_file}"
        hash_val="$(compute_hash "${plan_file}")" || exit 1

        # Atomic rename: a concurrent verifier reads the old hash or the new
        # one, never a torn write.
        tmp_file="${attestation_file}.tmp.$$"
        if ! { printf "%s\n" "${hash_val}" > "${tmp_file}" && mv -f "${tmp_file}" "${attestation_file}"; } 2>/dev/null; then
            rm -f "${tmp_file}" 2>/dev/null
            printf "[plan-attest] Failed to write attestation %s\n" "${attestation_file}" >&2
            exit 1
        fi

        short_hash="$(printf "%s" "${hash_val}" | cut -c1-12)"
        printf "[plan-attest] Locked %s\n" "${plan_file}"
        printf "[plan-attest] SHA-256: %s... (stored in %s)\n" "${short_hash}" "${attestation_file}"
        printf "[plan-attest] Hooks will block injection if the file is modified without re-running this command.\n"
        ;;
esac

exit 0
