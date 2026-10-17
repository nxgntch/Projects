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
# The 200-character cap is for the whole summary, not each of its lines.
x=$(printf '%0100d' 0); sh "$L" note "$(printf '%s\n' "$x" "$x" "$x" "$x" "$x")" --agent cap >/dev/null
python3 -I -c 'import json,sys; n = len(json.load(open(sys.argv[1]))["summary"]); assert n <= 200, f"{n} chars"' ".planning/$PLAN_ID/ledger-cap.jsonl" ||
  { echo "FAIL: a multi-line summary is not capped at 200 characters"; exit 1; }
echo PASS
