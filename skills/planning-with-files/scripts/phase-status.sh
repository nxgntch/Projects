#!/bin/sh
# planning-with-files: set the status of one phase in task_plan.md (v3).
#
# This is the ONLY sanctioned concurrent-safe writer of task_plan.md status
# lines. The orchestrator owns task_plan.md; workers NEVER edit it directly.
# All status edits go through this read-modify-write under the portable
# <plan-dir>/.pwf-locks/phase-status.lock namespace. Lock ownership is the
# atomic no-clobber creation of its .owner file; the directory's mkdir exit
# status is only provisional because some Windows-native implementations can
# report success to two simultaneous creators. The plan rewrite still uses an
# atomic temp-file + mv swap so a torn write can never leave a half-rewritten
# plan on disk (architecture C4).
#
# Note: editing task_plan.md changes its SHA, so the orchestrator must
# re-attest at phase boundaries (see attest-plan.sh).
#
# Plan-dir resolution (via resolve-plan-dir.sh):
#   1. $PLAN_ID env var -> ./.planning/$PLAN_ID/
#   2. The one open plan
#   3. Legacy: project root ./task_plan.md
#
# Usage:
#   sh scripts/phase-status.sh <phase-number> <pending|in_progress|complete>
#
# Exits 1 with a message if the phase does not exist or the status is invalid;
# 4, naming the item, when a phase marked complete still has an unchecked item.

set -u

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
. "${SCRIPT_DIR}/plan-paths.sh"

usage() {
    printf "Usage: %s <phase-number> <pending|in_progress|complete>\n" "$0" >&2
}

PHASE_NUM="${1:-}"
NEW_STATUS="${2:-}"

if [ -z "${PHASE_NUM}" ] || [ -z "${NEW_STATUS}" ]; then
    usage
    exit 1
fi

# Validate phase number is a positive integer.
case "${PHASE_NUM}" in
    ''|*[!0-9]*)
        printf "[phase-status] phase number must be a positive integer, got '%s'.\n" "${PHASE_NUM}" >&2
        exit 1
        ;;
esac

# Validate status value against the allowlist.
case "${NEW_STATUS}" in
    pending|in_progress|complete) : ;;
    *)
        printf "[phase-status] invalid status '%s' (allowed: pending, in_progress, complete).\n" "${NEW_STATUS}" >&2
        exit 1
        ;;
esac

# This script WRITES a phase status, so a refused selector, several open plans or a missing file write nothing.
PLAN_FILE="$(pwf_plan_file)" || {
    if [ -n "${PLAN_ID:-}" ] || [ -n "${PWF_PLAN_ROOT:-}" ]; then
        printf "[phase-status] An explicit PLAN_ID or PWF_PLAN_ROOT did not resolve to a plan; nothing was written and no other plan was substituted.\n" >&2
    elif [ "$(pwf_resolve --check-ambiguity 2>/dev/null)" = "PWF_PLAN_AMBIGUOUS_V1" ]; then
        printf "[phase-status] Multiple plans are available. Set PLAN_ID=<slug>; nothing was written.\n" >&2
    else
        printf "[phase-status] No task_plan.md found. Create a plan first.\n" >&2
    fi
    exit 1
}

PLAN_DIR="$(dirname "${PLAN_FILE}")"
LOCK_ROOT="${PLAN_DIR}/.pwf-locks"
LOCK_DIR="${LOCK_ROOT}/phase-status.lock"
LOCK_TOKEN=""
LOCK_ACQUIRED=0

release_lock() {
    if [ "${LOCK_ACQUIRED}" -ne 1 ] || [ -z "${LOCK_TOKEN}" ]; then
        return 0
    fi
    owner_file="${LOCK_DIR}/.owner"
    owner_value="$(cat "${owner_file}" 2>/dev/null || true)"
    if [ "${owner_value}" = "${LOCK_TOKEN}" ]; then
        rm -f "${owner_file}" 2>/dev/null || true
        rmdir "${LOCK_DIR}" 2>/dev/null || true
    fi
    LOCK_ACQUIRED=0
}

claim_lock_owner() {
    owner_file="${LOCK_DIR}/.owner"
    # POSIX noclobber makes this redirection an exclusive create. This is the
    # actual ownership decision: a Windows-native mkdir may report success
    # after another process won the directory-creation race.
    if (
        umask 077
        set -C
        printf '%s\n' "${LOCK_TOKEN}" > "${owner_file}"
    ) 2>/dev/null; then
        LOCK_ACQUIRED=1
        return 0
    fi
    return 1
}

acquire_lock() {
    mkdir -p "${LOCK_ROOT}" 2>/dev/null || {
        printf "[phase-status] Cannot create lock root %s.\n" "${LOCK_ROOT}" >&2
        return 1
    }
    LOCK_TOKEN="phase-status-$$-$(date +%s 2>/dev/null || printf 0)"
    started_at="$(date +%s 2>/dev/null || printf 0)"
    attempts=0
    while :; do
        # Directory creation is intentionally idempotent. The exclusive owner
        # file below, not this external utility's exit status, grants the lock.
        mkdir "${LOCK_DIR}" 2>/dev/null || true
        if [ -d "${LOCK_DIR}" ] && claim_lock_owner; then
            return 0
        fi
        attempts=$((attempts + 1))
        now="$(date +%s 2>/dev/null || printf 0)"
        if { [ "${started_at}" -gt 0 ] 2>/dev/null \
                && [ $((now - started_at)) -ge 5 ]; } \
            || [ "${attempts}" -ge 50 ]; then
            owner_pid="$(cat "${LOCK_DIR}/.owner" 2>/dev/null || true)"
            owner_pid="${owner_pid#phase-status-}"; owner_pid="${owner_pid%%-*}"
            # A run killed mid-edit never releases its lock: take it over once when its process is gone.
            # mkdir .reclaim lets only one waiter do it, and it re-reads .owner so it never removes a fresh claim.
            # kill -0 also fails for another user's live process (EPERM); ps -p, where present, settles it.
            if [ -z "${reclaimed:-}" ] && [ -n "${owner_pid}" ] && ! kill -0 "${owner_pid}" 2>/dev/null \
                && ! { command -v ps >/dev/null 2>&1 && ps -p "${owner_pid}" >/dev/null 2>&1; } \
                && mkdir "${LOCK_DIR}/.reclaim" 2>/dev/null; then
                reclaimed=1
                stale="$(cat "${LOCK_DIR}/.owner" 2>/dev/null || true)"
                case "${stale}" in "phase-status-${owner_pid}-"*) rm -f "${LOCK_DIR}/.owner" ;; esac
                claim_lock_owner; got=$?
                rmdir "${LOCK_DIR}/.reclaim" 2>/dev/null || true
                [ "${got}" -eq 0 ] && return 0
            fi
            printf "[phase-status] Timed out waiting for lock %s (held by PID %s; if no such process is running, delete %s). No plan changes were made.\n" \
                "${LOCK_DIR}" "${owner_pid:-unknown}" "${LOCK_DIR}/.owner" >&2
            return 75
        fi
        sleep 0.1
    done
}

trap 'release_lock' EXIT
trap 'release_lock; exit 1' HUP INT TERM

acquire_lock
lock_rc=$?
if [ "${lock_rc}" -ne 0 ]; then
    exit "${lock_rc}"
fi

# Rewrite the status word of Phase N's Status line, the one PHASE_AWK reads;
# its label and bullet stay, anything after the word goes. A phase with an
# unchecked item is not complete: name the item and write nothing (exit 4).
rewrite() {
    awk -v target="${PHASE_NUM}" -v newstatus="${NEW_STATUS}" -v file="$1" "${PHASE_AWK}"'
        { kind = phase_line(); ours = phase_no != "" && phase_no + 0 == target + 0 }
        ours && unchecked && newstatus == "complete" && !open_line { open_line = FNR }
        kind == "status" && ours && !done {
            cr = /\r$/ ? "\r" : ""   # a CRLF plan keeps its line ending
            sub(/(complete|in_progress|pending)([ \t].*|\r)?$/, newstatus cr)
            done = 1
        }
        { print }
        END {
            if (open_line) { printf "[phase-status] Phase %s has an unchecked item at line %d of %s; tick it or keep the phase in progress. Nothing was written.\n", target, open_line, file | "cat >&2"; exit 4 }
            if (!done) exit 3
        }
    ' "$1" > "$2"
}

TMP_FILE="${PLAN_FILE}.tmp.$$"
rewrite "${PLAN_FILE}" "${TMP_FILE}"
rewrite_rc=$?
if [ "${rewrite_rc}" -ne 0 ]; then
    rm -f "${TMP_FILE}" 2>/dev/null
    # 3 is the rewrite's own "no such phase", 4 an unchecked item it named; anything else is a write that failed (a full disk).
    [ "${rewrite_rc}" -eq 4 ] && exit 4
    if [ "${rewrite_rc}" -eq 3 ]; then
        printf "[phase-status] Phase %s or its **Status:** line not found in %s.\n" "${PHASE_NUM}" "${PLAN_FILE}" >&2
    else
        printf "[phase-status] could not write %s\n" "${TMP_FILE}" >&2
    fi
    exit 1
fi
mv -f "${TMP_FILE}" "${PLAN_FILE}" || { rm -f "${TMP_FILE}"; printf "[phase-status] could not write %s\n" "${PLAN_FILE}" >&2; exit 1; }

printf "[phase-status] Phase %s -> %s in %s\n" "${PHASE_NUM}" "${NEW_STATUS}" "${PLAN_FILE}"
exit 0
