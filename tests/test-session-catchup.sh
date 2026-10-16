#!/usr/bin/env bash
# session-catchup.py finds the previous Claude Code session's unsynced work for a plan in .planning/<id>/,
# and keeps a POSIX path under a one-letter folder as it is.
set -e
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
CATCHUP="$ROOT/skills/planning-with-files/scripts/session-catchup.py"
TMP=$(mktemp -d); trap 'rm -rf "$TMP"' EXIT
fail() { echo "FAIL: $*"; exit 1; }

P="$TMP/proj"; mkdir -p "$P/.planning/feat" "$TMP/home"; touch "$P/.planning/feat/task_plan.md"
P="$(cd "$P" && pwd -P)"
STORE="$TMP/home/.claude/projects/$(printf '%s' "$P" | sed 's/[^A-Za-z0-9_-]/-/g')"; mkdir -p "$STORE"
# One session: a write to the plan, then more work the plan never recorded (padded past MIN_SESSION_BYTES).
python3 -I - "$STORE/s1.jsonl" "$P" <<'PY'
import json, sys
out, p = sys.argv[1:]
lines = [
    {"type": "assistant", "cwd": p, "message": {"content": [{"type": "tool_use", "id": "t1", "name": "Write", "input": {"file_path": p + "/.planning/feat/task_plan.md"}}]}},
    {"type": "user", "cwd": p, "message": {"content": "now add the second part of the work " + "x" * 6000}},
]
open(out, "w").write("\n".join(json.dumps(l) for l in lines) + "\n")
PY

out=$(HOME="$TMP/home" python3 -I "$CATCHUP" --metadata "$P")
echo "$out" | grep -q "SESSION CATCHUP AVAILABLE" || fail "no catchup for a plan in .planning/: $out"
[ -z "$(HOME="$TMP/home" python3 -I "$CATCHUP" "$P")" ] || fail "the default mode read history"

# OpenCode: the same detection from its SQLite store; a query the store can't answer means no catchup, not a crash.
OC="$TMP/.opencode/skills/planning-with-files/scripts"; mkdir -p "$OC" "$TMP/data/opencode"; cp "$CATCHUP" "$OC/"
opencode_db() {  # $1: the part table's columns
  rm -f "$TMP/data/opencode/opencode.db"
  python3 -I - "$TMP/data/opencode/opencode.db" "$P" "$1" <<'PY'
import json, sqlite3, sys
db, p, part_cols = sys.argv[1:]
c = sqlite3.connect(db)
c.execute("CREATE TABLE session (id TEXT, directory TEXT, time_created INTEGER)")
c.execute(f"CREATE TABLE part ({part_cols})")
c.executemany("INSERT INTO session VALUES (?, ?, ?)", [("old", p, 1), ("new", p, 2)])
write = {"type": "tool", "tool": "write", "state": {"input": {"filePath": p + "/.planning/feat/task_plan.md"}}}
later = {"type": "text", "text": "more work the plan never recorded"}
rows = [("old", 1, json.dumps(write)), ("old", 2, json.dumps(later))]
if part_cols.startswith("id "):
    rows = [(str(i), *r) for i, r in enumerate(rows)]
c.executemany(f"INSERT INTO part ({part_cols.replace(' TEXT', '').replace(' INTEGER', '')}) VALUES ({','.join('?' * len(rows[0]))})", rows)
c.commit()
PY
}
opencode_db "id TEXT, session_id TEXT, time_created INTEGER, data TEXT"
out=$(XDG_DATA_HOME="$TMP/data" python3 -I "$OC/session-catchup.py" --metadata "$P")
echo "$out" | grep -q "Runtime: opencode" || fail "no OpenCode catchup: $out"
opencode_db "session_id TEXT, time_created INTEGER, data TEXT"
out=$(XDG_DATA_HOME="$TMP/data" python3 -I "$OC/session-catchup.py" --metadata "$P" 2>&1) || fail "OpenCode catchup crashed: $out"
[ -z "$out" ] || fail "an unanswerable OpenCode store printed: $out"

python3 -I - "$CATCHUP" <<'PY' || fail "a /w/app path was rewritten"
import importlib.util, os, sys
spec = importlib.util.spec_from_file_location("catchup", sys.argv[1]); m = importlib.util.module_from_spec(spec); spec.loader.exec_module(m)
if os.name != "nt":
    assert m.normalize_path("/w/app") == "/w/app", m.normalize_path("/w/app")
    assert m.same_project_path("/w/app", m.normalize_path("/w/app"))
PY
echo PASS
