#!/usr/bin/env bash
# Install this workflow into Cursor from this clone: merge our hooks into
# ~/.cursor/hooks.json (or ./.cursor/hooks.json with --project) and link our
# skills into the matching skills/ folder. Re-run after `git pull` to update;
# --uninstall removes only our entries and links.
set -euo pipefail
# Git Bash: fail instead of silently copying the skills when symlinks are off.
export MSYS="${MSYS:+$MSYS }winsymlinks:nativestrict"  # keeps any MSYS options already set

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
[ "$MODE" = install ] || [ -d "$BASE" ] || { echo "nothing to remove: $BASE"; exit 0; }
mkdir -p "$BASE/skills"

# A malformed hooks.json makes json.load fail before anything is written.
python3 -I - "$BASE/hooks.json" "$ROOT" "$MODE" "$ROOT/config/config.json" <<'PY'
import json, os, re, shlex, sys
path, root, mode, config = sys.argv[1:]
cfg = json.load(open(config))
data = json.load(open(path)) if os.path.exists(path) else {"version": 1}
hooks = data.setdefault("hooks", {})
# Drop the command shape we write when it points into this clone, or into a moved clone whose
# script is gone; another plugin's same-named hooks stay. retiredHookScripts keeps cleaning up
# hooks the config no longer lists.
names = [r["cursorRun"].split()[0] for r in cfg["hooks"] if "cursorRun" in r] + cfg["retiredHookScripts"]
# The path is shell-quoted (shlex: bare when safe, else in single quotes); older installs wrote it in double quotes.
shape = re.compile(r'^bash ("(.*/hooks/(?:%s)\.sh)"|(\S*/hooks/(?:%s)\.sh)|(\'.*/hooks/(?:%s)\.sh\'))( .*)?$' % ((
    "|".join(re.escape(re.sub(r"\.sh$", "", n)) for n in names),) * 3))
def ours(command):
    m = shape.match(command)
    if not m:
        return False
    path = m.group(2) or m.group(3) or shlex.split(m.group(4))[0]
    return path.startswith(root + "/hooks/") or not os.path.exists(path)
for event in list(hooks):
    hooks[event] = [e for e in hooks[event] if not ours(e.get("command", ""))]
if mode == "install":
    for row in cfg["hooks"]:
        if "cursorRun" not in row:
            continue  # a Claude Code/Codex-only hook
        script, _, args = row["cursorRun"].partition(" ")
        entry = {"command": "bash " + shlex.quote(f"{root}/hooks/{script}") + (" " + args if args else "")}
        if "matcher" in row:
            entry["matcher"] = row["matcher"]
        entry["timeout"] = row["timeout"]
        if "cursorLoopLimit" in row:
            entry["loop_limit"] = row["cursorLoopLimit"]
        hooks.setdefault(row["event"][0].lower() + row["event"][1:], []).append(entry)
data["hooks"] = {event: entries for event, entries in hooks.items() if entries}
with open(path, "w") as f:
    json.dump(data, f, indent=2)
    f.write("\n")
PY

for skill in "$ROOT"/skills/*/; do
  skill="${skill%/}"
  link="$BASE/skills/$(basename "$skill")"
  target="$(readlink "$link" 2>/dev/null)" || target=""
  if [ "$MODE" = uninstall ]; then
    [ "$target" = "$skill" ] && rm "$link"
  elif [ -L "$link" ] && [ -e "$link" ] && [ "$target" != "$skill" ]; then
    echo "skipped $link: it links to $target; remove it to use this plugin's skill" >&2
  elif [ -e "$link" ] && [ ! -L "$link" ]; then
    echo "skipped $link: a skill folder with that name already exists" >&2
  else
    ln -sfn "$skill" "$link"
  fi
done
# Drop broken skill links (skills deleted from the repo, or links into a moved
# clone); another tool's broken link to a differently named folder stays.
for link in "$BASE"/skills/*; do
  [ -L "$link" ] && [ ! -e "$link" ] || continue
  case "$(readlink "$link")" in */skills/"${link##*/}") rm "$link" ;; esac
done
echo "Cursor ${MODE} done: $BASE"
