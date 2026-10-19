#!/usr/bin/env bash
# ledger-append.sh keeps one whole JSON line per entry when several agents append to one ledger at once, and caps each summary at 200 characters.
set -e
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
TMP=$(mktemp -d); trap 'rm -rf "$TMP"' EXIT
L="$ROOT/skills/planning-with-files/scripts/ledger-append.sh"
cd "$TMP"; git init -q
bash "$ROOT/skills/planning-with-files/scripts/init-session.sh" "Ledger Task" >/dev/null 2>&1
export PLAN_ID; PLAN_ID="$(ls .planning)"
files=$(printf 'src/file%04d.py,' $(seq 1 100))
for i in $(seq 1 40); do sh "$L" progress "entry $i" --files "$files" >/dev/null 2>&1 & done
wait
python3 -I -c '
import json, sys
entries = [json.loads(line) for line in open(sys.argv[1])]
assert len(entries) == 40, f"{len(entries)} entries, not 40"
assert not [e for e in entries if "tick" in e], "entries still carry a tick nothing reads"
' ".planning/$PLAN_ID/ledger-main.jsonl" || { echo "FAIL: concurrent appends to one ledger"; exit 1; }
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
' ".planning/$PLAN_ID/ledger-big.jsonl" || { echo "FAIL: a large --files entry is not kept within one 1 KB write"; exit 1; }
# Multibyte file names count in bytes too, even under a dash that counts characters.
if command -v dash >/dev/null; then
  mb=$(printf 'src/日本語/ファイル%03d.py,' $(seq 1 120))
  dash "$L" progress "$(printf 'é%.0s' $(seq 1 200))" --files "$mb" --agent mb >/dev/null
  python3 -I -c 'import sys; n = len(open(sys.argv[1], "rb").read()); assert n <= 1024, f"{n} bytes"' ".planning/$PLAN_ID/ledger-mb.jsonl" ||
    { echo "FAIL: a multibyte --files entry is not kept within one 1 KB write"; exit 1; }
fi
# The 200-character cap is for the whole summary, not each of its lines.
x=$(printf '%0100d' 0); sh "$L" note "$(printf '%s\n' "$x" "$x" "$x" "$x" "$x")" --agent cap >/dev/null
python3 -I -c 'import json,sys; n = len(json.load(open(sys.argv[1]))["summary"]); assert n <= 200, f"{n} chars"' ".planning/$PLAN_ID/ledger-cap.jsonl" ||
  { echo "FAIL: a multi-line summary is not capped at 200 characters"; exit 1; }
# A long --phase is capped too, so the line stays within one 1 KB write.
sh "$L" progress "x" --phase "$(printf 'p%.0s' $(seq 1 1500))" --agent phase >/dev/null
[ "$(tail -n 1 ".planning/$PLAN_ID/ledger-phase.jsonl" | wc -c)" -le 1024 ] || { echo "FAIL: a long --phase broke the 1 KB line limit"; exit 1; }
# The phase cap never splits a multibyte character (GNU cut -c counts bytes).
sh "$L" progress "x" --phase "x$(printf 'é%.0s' $(seq 1 100))" --agent phasemb >/dev/null
python3 -I -c 'import json,sys; json.loads(open(sys.argv[1], "rb").read().decode("utf-8"))' ".planning/$PLAN_ID/ledger-phasemb.jsonl" ||
  { echo "FAIL: the --phase cap left invalid UTF-8"; exit 1; }
# With no open plan (the only one finished), nothing is written, least of all in the project root.
F="$TMP/finished"; mkdir "$F"; cd "$F"; git init -q
bash "$ROOT/skills/planning-with-files/scripts/init-session.sh" "Done Task" >/dev/null 2>&1
sed 's/\*\*Status:\*\* [a-z_]*/**Status:** complete/' .planning/*/task_plan.md > t && mv t .planning/*/task_plan.md
if (unset PLAN_ID; sh "$L" progress "late" >/dev/null 2>&1); then echo "FAIL: ledger-append succeeded with no open plan"; exit 1; fi
[ ! -e ledger-main.jsonl ] || { echo "FAIL: ledger-append wrote ledger-main.jsonl into the project root"; exit 1; }
echo PASS
