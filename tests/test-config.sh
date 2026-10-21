#!/usr/bin/env bash
# config/config.json is the one source: every generated file matches it, a hand edit is caught, a bad key fails loudly.
. "$(dirname "$0")/lib.bash"
python3 -I scripts/sync-config.py --check

copy_repo
sed -i.bak 's/"version": "[^"]*"/"version": "9.9.9"/' .codex-plugin/plugin.json && rm .codex-plugin/plugin.json.bak
out=$(python3 -I scripts/sync-config.py --check 2>&1) && fail "hand edit not caught"
echo "$out" | grep -q 'stale: .codex-plugin/plugin.json'
echo "$out" | grep -q 'edit config/config.json'

copy_repo
sed -i.bak 's/"version": "[^"]*"/"version": "9.9.9"/' config/config.json && rm config/config.json.bak
refuses python3 -I scripts/sync-config.py --check
python3 -I scripts/sync-config.py >/dev/null
python3 -I scripts/sync-config.py --check
( . tests/lib.bash; [ "$(get plugin.version)" = "9.9.9" ] )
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
# A hook script reports only events its config rows wire it to (observe.sh has two rows).
for r in cfg["hooks"]:
    script = r["run"].split()[0]
    for event in re.findall(r"hookEventName\W+(\w+)", open("hooks/" + script).read()):
        assert event in {x["event"] for x in cfg["hooks"] if x["run"].split()[0] == script}, (r["run"], event)
# Every config key is read by the generator, the Cursor installer or the drift test.
src = "".join(open(f).read() for f in ["scripts/sync-config.py", "scripts/install-cursor.sh", "tests/test-drift.sh"])
keys = set(cfg) | set(cfg["plugin"]) | {k for r in cfg["hooks"] for k in r} | set(cfg["paths"]) | set(cfg["settings"]) | set(cfg["checks"]) \
    | set(cfg["checks"]["budgets"]) | set(cfg["checks"]["python"]) | set(cfg["evals"])
dead = sorted(k for k in keys if not re.search(r"[\s\"'.]%s\b" % re.escape(k), src))
assert not dead, "config keys nothing reads: %s" % dead
PY

refuses get nope.key

copy_repo
sed -i.bak 's/graphifyy==[0-9.]*/graphifyy==0.0.1/' README.md && rm README.md.bak
out=$(python3 -I scripts/sync-config.py --check 2>&1) && fail "a hand-edited pin was not caught"
has "$out" 'stale: README.md'
sed -i.bak 's/"graphifyy": "[^"]*"/"graphifyy": "9.9.9"/' config/config.json && rm config/config.json.bak
spec=$(git ls-files docs/specs | head -1); echo 'graphifyy==0.0.2' >> "$spec"
python3 -I scripts/sync-config.py >/dev/null
grep -qF 'graphifyy==9.9.9' .claude/settings.json && grep -qF 'graphifyy==9.9.9' README.md || fail "versions.graphifyy not rendered"
[ "$(cat .agents/skills/graphify/.graphify_version)" = 9.9.9 ] || fail ".graphify_version not rendered"
grep -qF 'graphifyy==0.9.93' config/config.json || fail "sync rewrote an owner authorization"
grep -qF 'graphifyy==0.0.2' "$spec" || fail "sync rewrote a dated spec"
# A version ends on its last word character: a full stop after it is prose.
printf 'pip install graphifyy==0.0.3.\n' >> README.md
python3 -I scripts/sync-config.py >/dev/null
grep -qF 'pip install graphifyy==9.9.9.' README.md || fail "sync swallowed the full stop after a pinned version"
echo PASS
