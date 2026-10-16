#!/usr/bin/env bash
# ledger-append.sh gives every entry a unique tick when several agents append to one plan at once.
set -e
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
TMP=$(mktemp -d); trap 'rm -rf "$TMP"' EXIT
command -v flock >/dev/null || { echo "SKIP: no flock (ledger-append.sh appends without a lock there)"; exit 0; }
cd "$TMP"; git init -q
bash "$ROOT/skills/planning-with-files/scripts/init-session.sh" "Ledger Task" >/dev/null 2>&1
export PLAN_ID; PLAN_ID="$(ls .planning)"
for i in $(seq 1 40); do sh "$ROOT/skills/planning-with-files/scripts/ledger-append.sh" progress "entry $i" --agent "a$i" >/dev/null 2>&1 & done
wait
cat ".planning/$PLAN_ID"/ledger-*.jsonl | python3 -I -c '
import collections, json, sys
ticks = [json.loads(line)["tick"] for line in sys.stdin]
dup = sorted(t for t, n in collections.Counter(ticks).items() if n > 1)
assert len(ticks) == 40, f"{len(ticks)} entries, not 40"
assert not dup, f"duplicate ticks: {dup}"
' || { echo "FAIL: concurrent appends did not get unique ticks"; exit 1; }
echo PASS
