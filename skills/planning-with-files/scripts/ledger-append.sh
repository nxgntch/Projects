#!/bin/sh
# planning-with-files: append one structured entry to the run-ledger (v3).
#
# The run-ledger is the machine layer of progress tracking: an append-only
# JSON-lines file per agent under the active plan dir. Workers append here;
# the orchestrator owns progress.md and task_plan.md. See architecture C3.
#
# Plan-dir resolution (via resolve-plan-dir.sh):
#   1. $PLAN_ID env var -> ./.planning/$PLAN_ID/
#   2. The one open plan
#   3. Legacy: project root (ledger lands beside ./task_plan.md)
#
# Usage:
#   sh scripts/ledger-append.sh <event> <summary> [options]
#
# Arguments:
#   <event>    one of: progress phase_complete error gate_block attest note
#   <summary>  free text, truncated to 200 chars, kept valid UTF-8,
#              newlines stripped
#
# Options:
#   --agent NAME      ledger owner (default "main"); sanitized to [A-Za-z0-9_-]
#   --phase N         phase number/name this entry concerns (default "")
#   --files f1,f2     comma-separated file list recorded as a JSON array;
#                     names that would push the line past 1 KB become one
#                     "+N more" item
#
# Writes ONE JSON line to <plan-dir>/ledger-<agent>.jsonl:
#   {"ts":"ISO8601Z","agent":"...","phase":"...",
#    "event":"...","summary":"...","files":["..."]}

set -u

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
RESOLVER="${SCRIPT_DIR}/resolve-plan-dir.sh"
. "${SCRIPT_DIR}/plan-paths.sh"

VALID_EVENTS="progress phase_complete error gate_block attest note"

usage() {
    printf "Usage: %s <event> <summary> [--agent NAME] [--phase N] [--files f1,f2]\n" "$0" >&2
    printf "  event one of: %s\n" "${VALID_EVENTS}" >&2
}

# The hooks' plan lookup; the legacy root plan's ledger lives beside it. A
# refused selector or several open plans print nothing, so nothing is written.
resolve_plan_dir() {
    [ -f "${RESOLVER}" ] || return 1
    plan_file="$(pwf_resolve --plan-file 2>/dev/null)"
    [ -f "${plan_file}" ] || return 1
    dirname "${plan_file}"
}

# Sanitize agent name to [A-Za-z0-9_-]; empty result falls back to "main".
sanitize_agent() {
    raw="$1"
    clean="$(printf '%s' "${raw}" | tr -cd 'A-Za-z0-9_-')"
    if [ -z "${clean}" ]; then
        clean="main"
    fi
    printf '%s' "${clean}"
}

# GNU cut -c counts bytes, so the 200 cut below can split a multibyte
# character and leave a tail strict UTF-8 readers reject. iconv -c drops it;
# its output is used whenever non-empty because GNU libiconv exits nonzero even
# after -c repaired the tail. Without a working iconv the text passes through.
utf8_trim_incomplete() {
    cleaned="$(printf '%s' "$1" | iconv -f UTF-8 -t UTF-8 -c 2>/dev/null)"
    printf '%s' "${cleaned:-$1}"
}

EVENT="${1:-}"
case "${EVENT}" in
    -h|--help|"")
        usage
        [ -z "${EVENT}" ] && exit 2 || exit 0
        ;;
esac
shift

SUMMARY="${1:-}"
if [ -z "${SUMMARY}" ]; then
    printf "[ledger] missing <summary> argument.\n" >&2
    usage
    exit 2
fi
shift

AGENT="main"
PHASE=""
FILES_CSV=""

while [ $# -gt 0 ]; do
    case "$1" in
        --agent)
            AGENT="${2:-}"
            [ $# -ge 2 ] || { printf "[ledger] --agent needs a value.\n" >&2; exit 2; }
            shift 2
            ;;
        --phase)
            PHASE="${2:-}"
            [ $# -ge 2 ] || { printf "[ledger] --phase needs a value.\n" >&2; exit 2; }
            shift 2
            ;;
        --files)
            FILES_CSV="${2:-}"
            [ $# -ge 2 ] || { printf "[ledger] --files needs a value.\n" >&2; exit 2; }
            shift 2
            ;;
        *)
            printf "[ledger] unknown option: %s\n" "$1" >&2
            usage
            exit 2
            ;;
    esac
done

# Validate event against the allowlist.
valid=0
for e in ${VALID_EVENTS}; do
    if [ "${EVENT}" = "${e}" ]; then valid=1; break; fi
done
if [ "${valid}" -ne 1 ]; then
    printf "[ledger] invalid event '%s' (allowed: %s)\n" "${EVENT}" "${VALID_EVENTS}" >&2
    exit 2
fi

[ "${#AGENT}" -le 64 ] || { printf "[ledger] --agent is longer than 64 characters.\n" >&2; exit 2; }
AGENT="$(sanitize_agent "${AGENT}")"

# Flatten line breaks, then truncate summary to 200 BEFORE escaping (200 is a
# source-text budget for the whole summary; cut -c works per line).
# GNU cut -c counts bytes and can land mid-codepoint on multibyte input;
# BSD cut -c counts characters and clips cleanly. The trim removes any
# incomplete trailing UTF-8 sequence so the JSONL line stays valid UTF-8.
SUMMARY="$(printf '%s' "${SUMMARY}" | tr '\r\n' '  ' | cut -c1-200)"
SUMMARY="$(utf8_trim_incomplete "${SUMMARY}")"

PLAN_DIR="$(resolve_plan_dir)" || {
    printf "[ledger-append] No single plan resolved (a refused PLAN_ID or PWF_PLAN_ROOT, or several open plans); nothing was written.\n" >&2
    exit 1
}
LEDGER_FILE="${PLAN_DIR}/ledger-${AGENT}.jsonl"

TS="$(date -u +%Y-%m-%dT%H:%M:%SZ)"

SUMMARY_ESC="$(json_escape "${SUMMARY}")"
PHASE="$(printf '%s' "${PHASE}" | tr '\r\n' '  ' | cut -c1-80)"
PHASE="$(utf8_trim_incomplete "${PHASE}")"
PHASE_ESC="$(json_escape "${PHASE}")"

# Git Bash splits a write past ~1 KB, and concurrent appends then interleave,
# so the whole line stays within 1024 bytes: the names get what the other
# fields leave, less 30 for the "+N more" item. C locale: bash then counts bytes in ${#}.
LC_ALL=C; export LC_ALL
FILES_MAX=$(( 1024 - 30 - $(printf '{"ts":"%s","agent":"%s","phase":"%s","event":"%s","summary":"%s","files":[]}
'     "${TS}" "${AGENT}" "${PHASE_ESC}" "${EVENT}" "${SUMMARY_ESC}" | wc -c) ))

# Build the files JSON array from the comma-separated list.
FILES_JSON="[]"
if [ -n "${FILES_CSV}" ]; then
    FILES_JSON="["; FILES_LEN=1
    # One escape pass for the whole list, not one per name: each pass starts
    # processes (about 0.1 s apiece in Git Bash). Escaping never adds or drops a comma.
    FILES_CSV="$(json_escape "${FILES_CSV}")"
    first=1
    # Word-split on commas only; no globbing, so a name like src/*.ts stays literal.
    set -f
    OLD_IFS="$IFS"
    IFS=','
    more=0
    for item in ${FILES_CSV}; do
        IFS="$OLD_IFS"
        [ -z "${item}" ] && { IFS=','; continue; }
        # Past the cap only count.
        [ "${more}" -gt 0 ] && { more=$((more + 1)); IFS=','; continue; }
        esc="${item}"
        # dash ignores LC_ALL set mid-script and counts characters, so non-ASCII names go through wc.
        case "${esc}" in
            *[!\ -~]*) esc_len=$(printf '%s' "${esc}" | wc -c) ;;
            *) esc_len=${#esc} ;;
        esac
        if [ "$(( FILES_LEN + esc_len + 3 ))" -gt "${FILES_MAX}" ]; then
            more=$((more + 1)); IFS=','; continue
        fi
        if [ "${first}" -eq 1 ]; then
            FILES_JSON="${FILES_JSON}\"${esc}\""
            first=0
        else
            FILES_JSON="${FILES_JSON},\"${esc}\""
        fi
        FILES_LEN=$((FILES_LEN + esc_len + 3))
        IFS=','
    done
    IFS="$OLD_IFS"
    set +f
    if [ "${more}" -gt 0 ]; then
        [ "${first}" -eq 1 ] || FILES_JSON="${FILES_JSON},"
        FILES_JSON="${FILES_JSON}\"+${more} more\""
    fi
    FILES_JSON="${FILES_JSON}]"
fi

refuse_symlink "${LEDGER_FILE}" || exit 1
# No lock: a line within 1 KB is one write to an O_APPEND file, so agents
# sharing a ledger never split each other's lines (tests/test-ledger.sh).
printf '{"ts":"%s","agent":"%s","phase":"%s","event":"%s","summary":"%s","files":%s}\n' \
    "${TS}" "${AGENT}" "${PHASE_ESC}" "${EVENT}" "${SUMMARY_ESC}" "${FILES_JSON}" \
    >> "${LEDGER_FILE}"
printf "[ledger] %s (event=%s agent=%s)\n" "${LEDGER_FILE}" "${EVENT}" "${AGENT}"
exit 0
