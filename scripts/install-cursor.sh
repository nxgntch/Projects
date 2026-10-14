#!/usr/bin/env bash
# Install this workflow into Cursor from this clone: merge our hooks into
# ~/.cursor/hooks.json (or ./.cursor/hooks.json with --project) and link our
# skills into the matching skills/ folder. Re-run after `git pull` to update;
# --uninstall removes only our entries and links.
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
BASE="$HOME/.cursor"
MODE=install
for arg in "$@"; do
  case "$arg" in
    --project) BASE="$PWD/.cursor" ;;
    --uninstall) MODE=uninstall ;;
    *) echo "usage: $0 [--project] [--uninstall]" >&2; exit 2 ;;
  esac
done
mkdir -p "$BASE/skills"

# A malformed hooks.json makes json.load fail before anything is written.
python3 -I - "$BASE/hooks.json" "$ROOT" "$MODE" <<'PY'
import json, os, sys
path, root, mode = sys.argv[1:]
data = json.load(open(path)) if os.path.exists(path) else {"version": 1}
hooks = data.setdefault("hooks", {})
ours = f"{root}/hooks/"
for event in list(hooks):
    hooks[event] = [e for e in hooks[event] if ours not in e.get("command", "")]
if mode == "install":
    cmd = lambda script: f'bash "{root}/hooks/{script}"'
    for event, entry in [
        ("sessionStart", {"command": cmd("session-start.sh"), "timeout": 5}),
        ("sessionStart", {"command": cmd("superpowers-session-start.sh"), "timeout": 10}),
        ("postToolUse", {"command": cmd("post-tool-use.sh"), "matcher": "Write|Edit", "timeout": 5}),
        ("stop", {"command": cmd("stop.sh"), "timeout": 10, "loop_limit": 3}),
    ]:
        hooks.setdefault(event, []).append(entry)
data["hooks"] = {event: entries for event, entries in hooks.items() if entries}
with open(path, "w") as f:
    json.dump(data, f, indent=2)
    f.write("\n")
PY

for skill in "$ROOT"/skills/*/; do
  skill="${skill%/}"
  link="$BASE/skills/$(basename "$skill")"
  if [ "$MODE" = uninstall ]; then
    [ "$(readlink "$link" 2>/dev/null)" = "$skill" ] && rm "$link"
  elif [ -e "$link" ] && [ ! -L "$link" ]; then
    echo "skipped $link: a skill folder with that name already exists" >&2
  else
    ln -sfn "$skill" "$link"
  fi
done
echo "Cursor ${MODE} done: $BASE"
