#!/usr/bin/env bash
# Cursor installer: merges our hooks once, keeps foreign hooks, links skills, uninstalls cleanly;
# installed stop hook finds the project via CURSOR_PROJECT_DIR from any cwd.
set -e
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
export HOME="$(mktemp -d)"
mkdir -p "$HOME/.cursor"
echo '{"version":1,"hooks":{"stop":[{"command":"echo foreign"}]}}' > "$HOME/.cursor/hooks.json"
bash "$ROOT/scripts/install-cursor.sh" >/dev/null
bash "$ROOT/scripts/install-cursor.sh" >/dev/null
python3 -I - "$HOME/.cursor/hooks.json" "$ROOT" <<'PY'
import json,sys
h=json.load(open(sys.argv[1]))["hooks"]; root=sys.argv[2]
cmds=[e["command"] for v in h.values() for e in v]
assert "echo foreign" in cmds, cmds
for s in ("session-start.sh","superpowers-session-start.sh","post-tool-use.sh","stop.sh"):
    assert sum(f"{root}/hooks/{s}" in c for c in cmds)==1, (s,cmds)
assert not any("pre-tool-use" in c for c in cmds)
PY
[ "$(readlink -f "$HOME/.cursor/skills/ponytail")" = "$ROOT/skills/ponytail" ]
P="$(mktemp -d)"; printf '### Phase 1\n**Status:** complete\n### Phase 2\n**Status:** pending\n' > "$P/task_plan.md"
STOP_CMD=$(python3 -I -c 'import json,sys; print([e["command"] for e in json.load(open(sys.argv[1]))["hooks"]["stop"] if "stop.sh" in e["command"]][0])' "$HOME/.cursor/hooks.json")
(cd / && CURSOR_PROJECT_DIR="$P" bash -c "$STOP_CMD" </dev/null) | grep -q followup_message
bash "$ROOT/scripts/install-cursor.sh" --uninstall >/dev/null
python3 -I -c 'import json,sys; h=json.load(open(sys.argv[1]))["hooks"]; assert [e["command"] for v in h.values() for e in v]==["echo foreign"], h' "$HOME/.cursor/hooks.json"
[ ! -e "$HOME/.cursor/skills/ponytail" ]
echo PASS
