#!/usr/bin/env bash
# config/config.json is the one source: every generated file matches it, a hand edit is caught, a bad key fails loudly.
set -e
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"
python3 -I scripts/sync-config.py --check

TMP="$(mktemp -d)"; trap 'rm -rf "$TMP"' EXIT
copy() { T="$(mktemp -d "$TMP/copy.XXXXXX")"; tar -C "$ROOT" --exclude=node_modules -cf - . | tar -xf - -C "$T"; cd "$T"; }

copy
sed -i.bak 's/"version": "[^"]*"/"version": "9.9.9"/' .codex-plugin/plugin.json && rm .codex-plugin/plugin.json.bak
out=$(python3 -I scripts/sync-config.py --check 2>&1) && { echo "FAIL: hand edit not caught"; exit 1; }
echo "$out" | grep -q 'stale: .codex-plugin/plugin.json'
echo "$out" | grep -q 'edit config/config.json'

copy
sed -i.bak 's/"version": "[^"]*"/"version": "9.9.9"/' config/config.json && rm config/config.json.bak
if python3 -I scripts/sync-config.py --check >/dev/null; then echo "FAIL: config edit not caught"; exit 1; fi
python3 -I scripts/sync-config.py >/dev/null
python3 -I scripts/sync-config.py --check
[ "$(python3 -I scripts/sync-config.py --get plugin.version)" = "9.9.9" ]
grep -q '"version": "9.9.9"' .claude-plugin/plugin.json
grep -q '"version": "9.9.9"' .codex-plugin/plugin.json

cd "$ROOT"
python3 -I - <<'PY'
import json, re
cfg = json.load(open("config/config.json"))
hooks = json.load(open(cfg["plugin"]["hooksFile"][2:]))["hooks"]
for event in {r["event"] for r in cfg["hooks"]}:
    matchers = {r.get("matcher") for r in cfg["hooks"] if r["event"] == event}
    assert len(hooks[event]) == len(matchers), (event, hooks[event])
order = [h["command"].split("/hooks/")[1].split('"')[0] for groups in hooks.values() for g in groups for h in g["hooks"]]
assert order == [r["run"].split()[0] for r in cfg["hooks"]], order
# A hook script reports the event its config row wires it to.
for r in cfg["hooks"]:
    for event in re.findall(r"hookEventName\W+(\w+)", open("hooks/" + r["run"].split()[0]).read()):
        assert event == r["event"], (r["run"], event, r["event"])
# Every config key is read by the generator, the Cursor installer or the drift test.
src = "".join(open(f).read() for f in ["scripts/sync-config.py", "scripts/install-cursor.sh", "tests/test-drift.sh"])
keys = set(cfg) | set(cfg["plugin"]) | {k for r in cfg["hooks"] for k in r} | set(cfg["paths"]) | set(cfg["settings"]) | set(cfg["checks"])
dead = sorted(k for k in keys if not re.search(r"[\s\"'.]%s\b" % re.escape(k), src))
assert not dead, "config keys nothing reads: %s" % dead
PY

set +e; out=$(python3 -I scripts/sync-config.py --get nope.key 2>&1); rc=$?; set -e
[ "$rc" = 2 ] && [ "$out" = "no such key: nope.key" ]
cd "$ROOT"; . tests/lib.bash
[ "$(get plugin.version)" = "$(python3 -I scripts/sync-config.py --get plugin.version)" ]
[ "$(get settings.hooks)" = "$(python3 -I scripts/sync-config.py --get settings.hooks)" ]
echo PASS
