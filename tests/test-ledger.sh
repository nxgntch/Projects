#!/usr/bin/env bash
# ledger-append.sh keeps one whole JSON line per entry when several agents append to one ledger at once, and caps each summary at 200 characters.
. "$(dirname "$0")/lib.bash"
L="$PWF/ledger-append.sh"
cd "$TMP"; git init -q
init_plan "Ledger Task"
export PLAN_ID; PLAN_ID="$(ls "$PLANNING")"
files=$(printf 'src/file%04d.py,' $(seq 1 100))
for i in $(seq 1 40); do sh "$L" progress "entry $i" --files "$files" >/dev/null 2>&1 & done
wait
python3 -I -c '
import json, sys
entries = [json.loads(line) for line in open(sys.argv[1])]
assert len(entries) == 40, f"{len(entries)} entries, not 40"
assert not [e for e in entries if "tick" in e], "entries still carry a tick nothing reads"
' "$PLANNING/$PLAN_ID/ledger-main.jsonl" || fail "concurrent appends to one ledger"
# An entry stays within one 1 KB write however many files it names; Git Bash splits longer writes, so concurrent appends interleave.
many=$(printf 'src/some/deeper/path/file%04d.py,' $(seq 1 600))
for i in $(seq 1 40); do sh "$L" progress "$(printf 'é%.0s' $(seq 1 200)) $i" --files "$many" --agent big >/dev/null 2>&1 & done
wait
python3 -I -c '
import json, sys
lines = open(sys.argv[1], "rb").read().split(b"\n")[:-1]
assert len(lines) == 40, f"{len(lines)} lines, not 40"
assert max(map(len, lines)) <= 1024, f"an entry is {max(map(len, lines))} bytes"
e = json.loads(lines[0])
assert e["files"][-1].startswith("+") and e["files"][-1].endswith(" more"), e["files"][-3:]
' "$PLANNING/$PLAN_ID/ledger-big.jsonl" || fail "a large --files entry is not kept within one 1 KB write"
# Multibyte file names count in bytes too, even under a dash that counts characters.
if command -v dash >/dev/null; then
  mb=$(printf 'src/日本語/ファイル%03d.py,' $(seq 1 120))
  dash "$L" progress "$(printf 'é%.0s' $(seq 1 200))" --files "$mb" --agent mb >/dev/null
  python3 -I -c 'import sys; n = len(open(sys.argv[1], "rb").read()); assert n <= 1024, f"{n} bytes"' "$PLANNING/$PLAN_ID/ledger-mb.jsonl" || fail "a multibyte --files entry is not kept within one 1 KB write"
fi
# The 200-character cap is for the whole summary, not each of its lines.
x=$(printf '%0100d' 0); sh "$L" note "$(printf '%s\n' "$x" "$x" "$x" "$x" "$x")" --agent cap >/dev/null
python3 -I -c 'import json,sys; n = len(json.load(open(sys.argv[1]))["summary"]); assert n <= 200, f"{n} chars"' "$PLANNING/$PLAN_ID/ledger-cap.jsonl" || fail "a multi-line summary is not capped at 200 characters"
# A long --phase is capped too, so the line stays within one 1 KB write.
sh "$L" progress "x" --phase "$(printf 'p%.0s' $(seq 1 1500))" --agent phase >/dev/null
[ "$(tail -n 1 "$PLANNING/$PLAN_ID/ledger-phase.jsonl" | wc -c)" -le 1024 ] || fail "a long --phase broke the 1 KB line limit"
# The phase cap never splits a multibyte character (GNU cut -c counts bytes).
sh "$L" progress "x" --phase "x$(printf 'é%.0s' $(seq 1 100))" --agent phasemb >/dev/null
python3 -I -c 'import json,sys; json.loads(open(sys.argv[1], "rb").read().decode("utf-8"))' "$PLANNING/$PLAN_ID/ledger-phasemb.jsonl" || fail "the --phase cap left invalid UTF-8"
# An unknown event is refused (exit 2) and writes nothing; an --agent name keeps only [A-Za-z0-9_-], so it cannot
# leave the plan folder.
exits 2 sh "$L" bogus x
sh "$L" note x --agent ../../evil >/dev/null
[ -f "$PLANNING/$PLAN_ID/ledger-evil.jsonl" ] && [ -z "$(find "$TMP" -maxdepth 1 -name '*.jsonl')" ] || fail "an --agent path was not cut to its name"
# A glob in --files stays literal even when it matches a file; an --agent over 64 characters is refused.
mkdir -p src; : > src/a.ts
sh "$L" progress x --agent glob --files 'src/*.ts,app/[id]/page.tsx' >/dev/null
[ "$(json '["files"]' < "$PLANNING/$PLAN_ID/ledger-glob.jsonl")" = "['src/*.ts', 'app/[id]/page.tsx']" ] || fail "--files globs were expanded"
exits 2 sh "$L" note x --agent "$(printf 'a%.0s' $(seq 1 65))"
# With no open plan (the only one finished), nothing is written, least of all in the project root.
F="$TMP/finished"; mkdir "$F"; cd "$F"; git init -q
init_plan "Done Task"
finish_plan "$PLANNING"/*/task_plan.md
refuses env -u PLAN_ID sh "$L" progress "late"
[ ! -e ledger-main.jsonl ] || fail "ledger-append wrote ledger-main.jsonl into the project root"
# A symlinked ledger is never appended through.
cd "$TMP"; echo keep > "$TMP/victim"; ln -sf "$TMP/victim" "$PLANNING/$PLAN_ID/ledger-main.jsonl"
exits 1 env PLAN_ID="$PLAN_ID" sh "$L" progress x; [ "$(cat "$TMP/victim")" = keep ] || fail "ledger-append wrote through a symlinked ledger"
echo PASS
