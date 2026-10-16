#!/bin/sh
# Print a compact plan summary: title, Goal / Next Step / Current Phase, a phase
# count, the first in_progress phase in full, and the last 3 Decisions rows.
# Exits 9 with no output when the plan has no "### Phase" headings, so callers
# fall back to its first lines. POSIX awk only.
# Usage: sh scripts/plan-summary.sh <task_plan.md>
. "$(cd "$(dirname "$0")" && pwd)/plan-paths.sh"
COUNTS="$(phase_counts "$1" 2>/dev/null)"
awk -v counts="$COUNTS" '
    function close_phase() {
        if (inphase && curprog && act == "") act = curbuf
        inphase = 0; curprog = 0; curbuf = ""
    }
    { sub(/\r$/, "") }
    /^## / { close_phase(); insec = "" }
    /^## Goal/ { insec = "keep" }
    /^## Next Step/ { insec = "keep" }
    /^## Current Phase/ { insec = "keep" }
    /^## Phases/ { insec = "phases"; next }
    /^## Decisions Made/ { insec = "dec"; next }
    title == "" && /^# / { title = $0; next }
    insec == "keep" { keep = keep $0 "\n"; next }
    insec == "phases" && /^ ? ? ?###[ \t]+(Phase|Fase|المرحلة|阶段|階段)[ \t]+[0-9]+([^0-9A-Za-z_]|$)/ {
        close_phase(); inphase = 1; curbuf = $0 "\n"
        if ($0 ~ /\[in_progress\]/) curprog = 1
        next
    }
    insec == "phases" && inphase {
        curbuf = curbuf $0 "\n"
        if ($0 ~ /\*\*Status:\*\* in_progress/ || $0 ~ /\[in_progress\]/) curprog = 1
        next
    }
    insec == "dec" && /^\|/ {
        if (dhdr == "") { dhdr = $0; next }
        if (dsep == "") { dsep = $0; next }
        dn++; drow[dn] = $0; next
    }
    END {
        close_phase()
        split(counts, c, "\t")
        if (c[1] + 0 == 0) exit 9
        if (title != "") print title
        printf "%s", keep
        print "phases: " c[2] + 0 "/" c[1] " complete"
        if (act != "") { print ""; printf "%s", act }
        if (dhdr != "" && dn > 0) {
            print ""
            print "## Decisions Made (last 3)"
            print dhdr
            if (dsep != "") print dsep
            s = dn - 2; if (s < 1) s = 1
            for (i = s; i <= dn; i++) print drow[i]
        }
    }
' "$1" 2>/dev/null
