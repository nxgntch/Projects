#!/bin/sh
# Path and interpreter helpers the planning scripts share. Source it; it
# defines PWF_PLANNING, PHASE_AWK and functions. Keep it POSIX sh: the scripts run it under sh, the hooks under bash.

# The planning folder name: the only code literal for it.
PWF_PLANNING=.planning  # config: paths.planning

# Bare lowercase SHA-256 of a file (sha256sum escapes a backslash in the name
# with a leading "\"; strip it). Returns 1 when no hash tool exists.
plan_sha256() {
    _pwf_sum="$(sha256sum "$1" 2>/dev/null || shasum -a 256 "$1" 2>/dev/null)" || return 1
    [ -n "${_pwf_sum}" ] || return 1
    _pwf_sum="${_pwf_sum%% *}"
    printf '%s\n' "${_pwf_sum#\\}"
}

# A value for a message, control characters as '?': a newline in it cannot forge a status line.
shown() { printf '%s' "$1" | LC_ALL=C tr '[:cntrl:]' '?'; }

# Plan-id safe-identifier check. Rejects whitespace, path separators, leading
# dots, and empty strings; accepts the YYYY-MM-DD-<slug> shape from
# init-session.sh as well as legacy hand-created names like "alpha" or
# "feature-foo". The intent is to filter garbage names without
# enforcing a date prefix that would break backward compatibility.
# Pure-sh case patterns; semantics match the previous
# grep -E '^[A-Za-z0-9_][A-Za-z0-9._-]*$' exactly, without a grep fork per
# candidate (the open-plan count calls this once per plan dir).
slug_is_valid() {
    case "$1" in
        '') return 1 ;;
        *[!A-Za-z0-9._-]*) return 1 ;;
        [A-Za-z0-9_]*) return 0 ;;
    esac
    return 1
}

# Pure-sh backslash-to-forward-slash normalizer; result lands in $NORM_OUT.
# Windows-native coreutils builds (e.g. C:\Program Files\coreutils on PATH
# ahead of Git's usr/bin) canonicalize MSYS-style /c/... input to C:\-style
# backslash output. The containment prefix match below is written with forward
# slashes, so without this normalization every canonical pair mismatches and
# resolution silently fails. On POSIX systems paths contain no backslash and
# this is the identity. A literal backslash in a Unix filename normalizes to
# "/" and at worst fails containment — the safe direction. No subshell, no
# fork: plain parameter expansion in a loop.
norm_slashes() {
    NORM_OUT=""
    _ns_rest="$1"
    while :; do
        case "${_ns_rest}" in
            *\\*)
                NORM_OUT="${NORM_OUT}${_ns_rest%%\\*}/"
                _ns_rest="${_ns_rest#*\\}"
                ;;
            *)
                NORM_OUT="${NORM_OUT}${_ns_rest}"
                break
                ;;
        esac
    done
}

# Return true when a candidate path names the Microsoft Store WindowsApps
# directory. Store app aliases are not stable interpreter binaries and may
# present as executable while refusing script execution. Matching is
# case-insensitive and works before or after Windows slash normalization.
is_windowsapps_path() {
    norm_slashes "$1"
    case "${NORM_OUT}" in
        [Ww][Ii][Nn][Dd][Oo][Ww][Ss][Aa][Pp][Pp][Ss]|\
        [Ww][Ii][Nn][Dd][Oo][Ww][Ss][Aa][Pp][Pp][Ss]/*|\
        */[Ww][Ii][Nn][Dd][Oo][Ww][Ss][Aa][Pp][Pp][Ss]|\
        */[Ww][Ii][Nn][Dd][Oo][Ww][Ss][Aa][Pp][Pp][Ss]/*) return 0 ;;
    esac
    return 1
}

# Select only an interpreter path the caller explicitly trusted.
# PATH discovery is intentionally forbidden because resolver hooks can run in
# repositories that control PATH. Windows-native absolute paths are converted
# with Git Bash's fixed system cygpath, never a PATH-selected shim.
trusted_python() {
    for _tp_candidate in "${PWF_TRUSTED_PYTHON:-}"; do
        [ -n "${_tp_candidate}" ] || continue
        case "${_tp_candidate}" in
            \\\\*|//*) continue ;;
            [A-Za-z]:[\\/]*)
                is_windowsapps_path "${_tp_candidate}" && continue
                _tp_cygpath="/usr/bin/cygpath.exe"
                [ -f "${_tp_cygpath}" ] && [ -x "${_tp_cygpath}" ] || continue
                _tp_candidate="$("${_tp_cygpath}" -u "${_tp_candidate}" 2>/dev/null)" \
                    || continue
                ;;
            /*) ;;
            *) continue ;;
        esac
        is_windowsapps_path "${_tp_candidate}" && continue
        [ -f "${_tp_candidate}" ] || continue
        [ -x "${_tp_candidate}" ] || continue
        printf "%s\n" "${_tp_candidate}"
        return 0
    done
    return 1
}

# Portable path canonicalizer. realpath first (Linux, modern coreutils),
# then readlink -f (older GNU), then an explicitly trusted Python interpreter.
# Prints the canonical absolute path on success; prints nothing and returns 1
# on a full miss so containment fails closed. No Python spawn on the happy
# path: realpath/readlink cover Linux, WSL, Git-Bash, and modern macOS.
canonicalize() {
    target="$1"
    if command -v realpath >/dev/null 2>&1; then
        out="$(realpath "${target}" 2>/dev/null)" && [ -n "${out}" ] && {
            printf "%s\n" "${out}"; return 0; }
    fi
    if command -v readlink >/dev/null 2>&1; then
        out="$(readlink -f "${target}" 2>/dev/null)" && [ -n "${out}" ] && {
            printf "%s\n" "${out}"; return 0; }
    fi
    _canonical_python="$(trusted_python)" || _canonical_python=""
    if [ -n "${_canonical_python}" ]; then
        out="$("${_canonical_python}" -I -c "import os,sys;print(os.path.realpath(sys.argv[1]))" "${target}" 2>/dev/null)" \
            && [ -n "${out}" ] && { printf "%s\n" "${out}"; return 0; }
    fi
    return 1
}

# Containment guard (security A1.3): a resolved plan dir must canonicalize to a
# path under the project root (the CWD the script runs from). A symlink inside
# a valid slug dir pointing at /etc or outside the workspace would otherwise let
# the hooks hash and inject an arbitrary file. On any violation we return 1 so
# the caller treats the candidate as unresolved and falls back safely.
#
# The root canonicalizes via the relative token "." rather than the $PWD
# string. On some Windows/MSYS setups (8.3 short names, the /tmp mount alias)
# realpath("$PWD") and realpath(relative-candidate) resolve through different
# code paths and land on differently-spelled-but-equal targets, so the prefix
# match below fails and resolution silently goes dark. "." resolves through
# the same physical-cwd path candidates already use (the resolver kept the $PWD
# form until now). Both sides are backslash-normalized before comparison for
# Windows-native canonicalizers.
# The root is computed once per run: list-plans.sh calls this guard per plan
# dir, and each canonicalize costs a process spawn on Windows.
#
# With a PWF_PLAN_ROOT pin, containment is checked against THAT
# root instead of the cwd: candidates arrive ${PWF_PLAN_ROOT}/-prefixed, so
# both sides canonicalize through the same path spelling. Unpinned keeps the
# relative "." root — byte-identical to the legacy check.
ROOT_REAL=""
ROOT_REAL_SET=0
is_within_root() {
    candidate="$1"
    if [ "${ROOT_REAL_SET}" = "0" ]; then
        ROOT_REAL="$(canonicalize "${PWF_ROOT_PIN:-.}")" || ROOT_REAL=""
        norm_slashes "${ROOT_REAL}"
        ROOT_REAL="${NORM_OUT}"
        ROOT_REAL_SET=1
    fi
    # Canonicalize the candidate through its cwd-RELATIVE form whenever it
    # lives under ${PWD}. The candidate string is built from ${PWD} (an MSYS
    # long-form spelling), while the root canonicalizes from "." (the process
    # cwd, which a caller may have set with an 8.3 short-form string). A
    # Windows-native realpath does not unify those spellings, so canonicalizing
    # both sides from the same cwd base is the only spelling-stable comparison.
    # The emitted result keeps the original absolute candidate — only the
    # containment check uses the relative form.
    # Pinned resolution skips the rewrite: candidate and root then share the
    # ${PWF_PLAN_ROOT} spelling, so both canonicalize directly from it.
    if [ -n "${PWF_ROOT_PIN:-}" ]; then
        check_target="${candidate}"
    else
        case "${candidate}" in
            "${PWD}"/*) check_target=".${candidate#"${PWD}"}" ;;
            *) check_target="${candidate}" ;;
        esac
    fi
    cand_real="$(canonicalize "${check_target}")" || cand_real=""
    norm_slashes "${cand_real}"
    cand_real="${NORM_OUT}"
    if [ -z "${ROOT_REAL}" ] || [ -z "${cand_real}" ]; then
        # Slug validation blocks textual traversal, but only successful
        # canonicalization can rule out a symlink/junction escape.
        return 1
    fi
    case "${cand_real}" in
        "${ROOT_REAL}"|"${ROOT_REAL}"/*) return 0 ;;
        *) return 1 ;;
    esac
}

# The one phase-status rule, as awk source every phase reader runs:
#   awk "${PHASE_AWK}"' { kind = phase_line() ... }' FILE...
# phase_line() classifies the current line; call it once per line, in order
# (a new FILE starts afresh). It returns "fence" (a code fence or a line inside
# one), "phase" (a ### Phase N heading), "heading" (another heading: the phase
# ends), "status" (the phase's first valid Status line) or "". It keeps the
# current phase in phase_no ("" outside one), phase_status (an explicit Status
# line wins over a heading [status]; an unchecked list item makes a complete
# phase in_progress and sets phase_unticked) and phase_heading (without "### "). On the
# line that ends a phase it leaves that phase in ended_no, ended_status,
# ended_heading and ended_unticked (ended_no is "" otherwise); at END the last phase is current.
PHASE_AWK='
function phase_end() {
    if (phase_no != "") { ended_no = phase_no; ended_status = phase_status; ended_heading = phase_heading; ended_unticked = phase_unticked }
    phase_no = ""; phase_status = ""; phase_heading = ""; status_seen = 0; unchecked = 0; phase_unticked = 0
}
function phase_line(    line, trimmed, marker, run) {
    ended_no = ""
    if (FNR == 1) { fence = ""; phase_end() }
    line = $0
    # A UTF-8 BOM (a Windows editor) would hide the first heading; length() keeps this right in byte and character awks.
    if (FNR == 1 && index(line, "\357\273\277") == 1) line = substr(line, length("\357\273\277") + 1)
    sub(/\r$/, "", line)
    trimmed = line
    sub(/^ */, "", trimmed)
    if (line ~ /^ ? ? ?```/ || line ~ /^ ? ? ?~~~/) {
        marker = substr(trimmed, 1, 1)
        run = 0
        while (substr(trimmed, run + 1, 1) == marker) run++
        if (fence == "") { fence = marker; fence_length = run }
        else if (marker == fence && run >= fence_length && substr(trimmed, run + 1) ~ /^[ \t]*$/) fence = ""
        return "fence"
    }
    if (fence != "") return "fence"
    if (line ~ /^ ? ? ?###[ \t]+(Phase|Fase|المرحلة|阶段|階段)[ \t]+[0-9]+([^0-9A-Za-z_]|$)/) {
        phase_end()
        phase_heading = line
        sub(/^ ? ? ?###[ \t]+/, "", phase_heading)
        phase_no = phase_heading
        sub(/^[^ \t]+[ \t]+/, "", phase_no)
        sub(/[^0-9].*$/, "", phase_no)
        if (match(line, /\[(complete|in_progress|pending)\]/))
            phase_status = substr(line, RSTART + 1, RLENGTH - 2)
        return "phase"
    }
    if (line ~ /^ ? ? ?(###|##|#)([ \t]|$)/) { phase_end(); return "heading" }
    if (phase_no != "" && !status_seen && line ~ /^ ? ? ?(-[ \t]+)?\*\*(Status:|Estado:|الحالة:|状态：|狀態：)\*\*[ \t]+(complete|in_progress|pending)([ \t]|$)/) {
        sub(/^ ? ? ?(-[ \t]+)?\*\*(Status:|Estado:|الحالة:|状态：|狀態：)\*\*[ \t]+/, "", line)
        sub(/[ \t].*$/, "", line)
        phase_unticked = (line == "complete" && unchecked)
        phase_status = phase_unticked ? "in_progress" : line; status_seen = 1
        return "status"
    }
    if (phase_no != "" && line ~ /^[ \t]*([-*+]|[0-9]+[.)])[ \t]+\[ \]([ \t]|$)/) {
        unchecked = 1
        if (phase_status == "complete") { phase_status = "in_progress"; phase_unticked = 1 }
    }
    return ""
}
'

# Why a phase whose Status says complete counts as in progress; every report names it.
UNTICKED_WHY='marked complete with unchecked checklist items'

# One status per phase for each FILE, in one awk run. Prints
# TOTAL<TAB>COMPLETE<TAB>IN_PROGRESS<TAB>PENDING<TAB>UNTICKED<TAB>FILE per file (FILE last: a path may hold a tab)
# (UNTICKED: the in_progress phases whose Status says complete).
phase_counts() {
    awk "${PHASE_AWK}"'
        function tally(s, un) { if (s == "complete") c++; else if (s == "in_progress") i++; else if (s == "pending") p++; u += un }
        function flush() { printf "%d\t%d\t%d\t%d\t%d\t%s\n", t, c, i, p, u, file; t = c = i = p = u = 0 }
        {
            kind = phase_line()
            if (ended_no != "") tally(ended_status, ended_unticked)
            if (FNR == 1) { if (NR > 1) flush(); file = FILENAME; seen[FILENAME] = 1 }
            if (kind == "phase") t++
        }
        END {
            if (NR > 0) { if (phase_no != "") tally(phase_status, phase_unticked); flush() }
            for (n = 1; n < ARGC; n++) if (!(ARGV[n] in seen)) printf "0\t0\t0\t0\t0\t%s\n", ARGV[n]
        }
    ' "$@"
}

# refuse_symlink <path>: 0 unless <path> is a symlink; a repo can plant one where a script writes, to aim the write elsewhere.
refuse_symlink() {
    [ ! -L "$1" ] && return 0
    echo "planning-with-files: $1 is a symlink; refusing to write through it" >&2
    return 1
}

# plan_tracked <path/to/task_plan.md>: 0 when git tracks it, a plan that came with the repo and may be someone else's.
plan_tracked() {
    # A plan folder git reads as another repo (a bare one a clone carried) is foreign too: never this repo's own plan.
    [ "$(git -C "$(dirname "$1")" rev-parse --absolute-git-dir 2>/dev/null)" = "$(git -C "${PWF_PLAN_ROOT:-.}" rev-parse --absolute-git-dir 2>/dev/null)" ] || return 0
    git -C "$(dirname "$1")" ls-files --error-unmatch -- "$(basename "$1")" >/dev/null 2>&1
}

# attestation_path <path/to/task_plan.md>: the one file holding that plan's
# SHA-256, however the plan was reached: .attestation in a .planning/<id>/
# plan, .plan-attestation beside a root plan.
attestation_path() {
    case "$1" in
        "${PWF_PLANNING}"/*|*/"${PWF_PLANNING}"/*) printf '%s\n' "${1%task_plan.md}.attestation" ;;
        *) printf '%s\n' "${1%task_plan.md}.plan-attestation" ;;
    esac
}

# plan_mode_has <path/to/task_plan.md> <ERE>: 0 when the plan dir's .mode or
# the project root's .mode (PWF_PLAN_ROOT, else the cwd) matches, else 1. The
# root .mode is a floor: a plan may add a mode, never drop the project's.
plan_mode_has() {
    for _pm_file in "$(dirname "$1")/.mode" "${PWF_PLAN_ROOT:-.}/.mode"; do
        [ -f "${_pm_file}" ] && grep -qE "$2" "${_pm_file}" 2>/dev/null && return 0
    done
    return 1
}

# Escape a string for a JSON string literal: backslash, double quote, and every
# bare control character JSON forbids (0x01-0x1F becomes a space), so a tab in
# a phase heading or a newline in a ledger summary stays valid JSON.
json_escape() {
    printf '%s' "$1" \
        | sed -e 's/\\/\\\\/g' -e 's/"/\\"/g' \
        | tr '\001-\037' ' '
}

# Runs resolve-plan-dir.sh in a subshell of the calling script instead of a new
# sh (a fresh shell costs about 1 s per call in Git Bash): same arguments,
# output and exit. Callers set SCRIPT_DIR to this folder.
pwf_resolve() ( _pwf_in_process=1; . "${SCRIPT_DIR}/resolve-plan-dir.sh" )

# The hooks' plan lookup for scripts that write: prints the plan file, or
# nothing and fails for a refused selector, several open plans or no file.
pwf_plan_file() {
    _pwf_plan="$(pwf_resolve --plan-file 2>/dev/null)"
    [ -f "${_pwf_plan}" ] && printf "%s\n" "${_pwf_plan}"
}

# The project root the scripts that create or list plans work in: the
# PWF_PLAN_ROOT pin when set (absolute, as the resolver requires), else the
# cwd. Sets PROJECT_ROOT and PWF_ROOT_PIN (containment checks use the pin);
# fails when the pin is not an absolute directory, so no plan lands elsewhere.
pwf_project_root() {
    PWF_ROOT_PIN=""
    PROJECT_ROOT="${PWD}"
    [ -n "${PWF_PLAN_ROOT:-}" ] || return 0
    case "${PWF_PLAN_ROOT}" in
        \\\\*|//*|[A-Za-z]:[!\\/]*) return 1 ;;
        /*|[A-Za-z]:[\\/]*) ;;
        *) return 1 ;;
    esac
    [ -d "${PWF_PLAN_ROOT}" ] || return 1
    PWF_ROOT_PIN="${PWF_PLAN_ROOT}"
    PROJECT_ROOT="${PWF_PLAN_ROOT}"
}
