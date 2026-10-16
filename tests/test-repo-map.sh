#!/usr/bin/env bash
# The repo map page is built from the repo's own sources: every skill, hook script, test, top-level folder,
# workflow stage and orchestrator step is in its data, no placeholder is left unfilled, and the page carries
# the fingerprint the republish check compares.
set -e
cd "$(dirname "$0")/.."
out="$(mktemp -d)/repo-map.html"
python3 -I scripts/repo-map.py "$out"
fp=$(python3 -I scripts/repo-map.py --fingerprint)
python3 -I - "$out" "$fp" <<'PY'
import glob, json, os, re, subprocess, sys
page = open(sys.argv[1], encoding="utf-8").read()
fails = []
if re.search(r"\{\{[A-Z_]+\}\}", page):
    fails.append("a template placeholder was left unfilled")
d = json.loads(re.search(r'<script id="repo-map-data" type="application/json">(.*?)</script>', page, re.S).group(1))
def same(what, got, want):
    if set(got) != set(want):
        fails.append("%s: map has %s, repo has %s" % (what, sorted(set(got) - set(want)), sorted(set(want) - set(got))))
same("skills", [s["name"] for s in d["skills"]], [os.path.basename(os.path.dirname(p)) for p in glob.glob("skills/*/SKILL.md")])
cfg = json.load(open("config/config.json", encoding="utf-8"))
same("hook scripts", [h["script"] for h in d["hooks"]], [r["run"].split()[0] for r in cfg["hooks"]])
same("tests", [t["name"] for t in d["tests"]], [os.path.basename(p) for p in glob.glob("tests/*.sh")])
graph = open("orchestrator/src/graph.ts", encoding="utf-8").read()
same("orchestrator steps", d["orchestrator"]["nodes"], re.findall(r'\.addNode\("(\w+)"', graph))
contract = open("hooks/contract.md", encoding="utf-8").read().split("## Default workflow", 1)[1].split("\n## ", 1)[0]
same("workflow stages", [w["stage"] for w in d["workflow"]], [r.split("|")[1].strip() for r in contract.splitlines() if r.startswith("| ")][1:])
tracked = subprocess.run(["git", "ls-files"], stdout=subprocess.PIPE, universal_newlines=True, check=True).stdout.split()
mapped = [p for f in d["folders"] for p in f["paths"]]
for top in sorted({t.split("/")[0] for t in tracked if "/" in t}):
    if not any(p.rstrip("/").split("/")[0] == top for p in mapped):
        fails.append("top-level folder %s/ is not in the map" % top)
if d["counts"]["files"] != len(tracked):
    fails.append("file count %s, git tracks %s" % (d["counts"]["files"], len(tracked)))
# The republish check compares fingerprints: the page carries the one --fingerprint prints, and a rebuild of
# unchanged sources gives the same one, so only a real change to what the map shows republishes it.
if d.get("fingerprint") != sys.argv[2] or not re.fullmatch(r"[0-9a-f]{16}", sys.argv[2]):
    fails.append("page fingerprint %r, --fingerprint printed %r" % (d.get("fingerprint"), sys.argv[2]))
if fails:
    sys.exit("\n".join("FAIL: " + f for f in fails))
print("repo map: built from the repo's sources")
PY
