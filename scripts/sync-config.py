#!/usr/bin/env python3
"""Write every config file a tool reads from config/config.json, the one file to edit.

  python3 scripts/sync-config.py          write the generated files
  python3 scripts/sync-config.py --check  exit 1 if any generated file differs
  python3 scripts/sync-config.py --get a.b  print a value (one line per item)
"""
import json
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
CONFIG = ROOT / "config" / "config.json"


def load():
    return json.loads(CONFIG.read_text())


def as_json(obj):
    return json.dumps(obj, indent=2, ensure_ascii=False) + "\n"


def hooks_json(rows):
    groups = {}
    for row in rows:
        script, _, args = row["run"].partition(" ")
        command = 'bash "${CLAUDE_PLUGIN_ROOT}/hooks/%s"' % script + (" " + args if args else "")
        event = groups.setdefault(row["event"], [])
        group = next((g for g in event if g.get("matcher") == row.get("matcher")), None)
        if group is None:
            group = {"matcher": row["matcher"]} if "matcher" in row else {}
            group["hooks"] = []
            event.append(group)
        group["hooks"].append({"type": "command", "command": command, "timeout": row["timeout"]})
    return {"hooks": groups}


def render(cfg):
    p = cfg["plugin"]
    author = {"name": p["owner"], "url": "https://github.com/" + p["owner"]}
    manifest = {
        "name": p["name"],
        "version": p["version"],
        "description": p["description"],
        "author": author,
        "repository": "https://github.com/" + p["repo"],
        "skills": p["skillsDir"],
        "hooks": p["hooksFile"],
    }
    codex = dict(manifest, interface={
        "displayName": p["displayName"],
        "shortDescription": p["shortDescription"],
        "category": p["category"],
        "capabilities": p["capabilities"],
    })
    claude_market = {
        "$schema": p["claudeMarketplaceSchema"],
        "name": p["name"],
        "description": p["shortDescription"],
        "owner": author,
        # Keeps the lowercase category this file has always used.
        "plugins": [{"name": p["name"], "description": p["description"], "source": "./",
                     "category": p["category"].lower()}],
    }
    codex_market = {
        "name": p["name"],
        "interface": {"displayName": p["displayName"]},
        "plugins": [{
            "name": p["name"],
            "source": {"source": "url", "url": "https://github.com/%s.git" % p["repo"], "ref": p["branch"]},
            "policy": p["codexPolicy"],
            "category": p["category"],
        }],
    }
    return {
        ".claude-plugin/plugin.json": as_json(manifest),
        ".claude-plugin/marketplace.json": as_json(claude_market),
        ".codex-plugin/plugin.json": as_json(codex),
        ".agents/plugins/marketplace.json": as_json(codex_market),
        p["hooksFile"][2:]: as_json(hooks_json(cfg["hooks"])),
    }


def get(cfg, path):
    value = cfg
    for key in path.split("."):
        if isinstance(value, list) and value and all(isinstance(v, dict) for v in value):
            found = [v[key] for v in value if key in v]
            if not found:
                return None
            value = found
        elif isinstance(value, dict) and key in value:
            value = value[key]
        else:
            return None
    return value


def main(argv):
    cfg = load()
    if argv[:1] == ["--get"] and len(argv) == 2:
        value = get(cfg, argv[1])
        if value is None:
            print("no such key: " + argv[1], file=sys.stderr)
            return 2
        for item in value if isinstance(value, (list, dict)) else [value]:
            print(item)
        return 0
    files = render(cfg)
    if argv == ["--check"]:
        stale = [path for path, text in files.items()
                 if not (ROOT / path).exists() or (ROOT / path).read_text() != text]
        for path in stale:
            print("stale: " + path)
        if stale:
            print("edit config/config.json, then run python3 scripts/sync-config.py")
        return 1 if stale else 0
    if argv:
        print(__doc__.strip())
        return 2
    for path, text in files.items():
        (ROOT / path).parent.mkdir(parents=True, exist_ok=True)
        (ROOT / path).write_text(text)
    print("wrote %d files" % len(files))
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
