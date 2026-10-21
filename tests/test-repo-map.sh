#!/usr/bin/env bash
# The repo map site is built from the repo's own sources: every skill, hook script, test, top-level folder,
# workflow stage and orchestrator step is in the map's data, no placeholder is left unfilled, and repo-map.py <dir>
# writes the map, the code graph and its graph.json as standards-mode pages that link each other by relative paths.
# CI builds and publishes the site on push to main, so no built copy is committed and no Stop hook asks for a republish.
. "$(dirname "$0")/lib.bash"
site=$(mktemp -d "$TMP/XXXXXX"); python3 -I scripts/repo-map.py "$site"
for f in index.html code-graph.html graph.json; do [ -s "$site/$f" ] || fail "repo-map.py did not write $f"; done
cmp -s "$site/graph.json" graphify-out/graph.json || fail "the site's graph.json is not graphify-out/graph.json"
for f in index.html code-graph.html; do
  [ "$(head -c 15 "$site/$f")" = '<!doctype html>' ] || fail "$f has no doctype, so browsers render it in quirks mode"
  grep -q 'name="viewport"' "$site/$f" || fail "$f has no viewport meta"
  ! grep -qE '\{\{[A-Z_]+\}\}|claude\.ai/artifact' "$site/$f" || fail "$f has a placeholder or a claude.ai link"
done
grep -qF 'href="code-graph.html"' "$site/index.html" || fail "the map does not link the code graph beside it"
grep -qF 'href="./"' "$site/code-graph.html" || fail "the code graph does not link back to the map"
grep -qF 'python3 scripts/repo-map.py _site' .github/workflows/repo-map.yml || fail "CI does not build the site"
for f in docs/repo-map.json repo-map.html REPO-MAP.md code-graph.html; do
  ! git ls-files --error-unmatch "$f" >/dev/null 2>&1 || fail "$f is still committed; CI builds the site"
done
! grep -q 'stop-hook' .claude/settings.json || fail "a Stop hook still asks for a republish"
python3 -I - "$site/index.html" <<'PY'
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
fails += ["skill %s has no row in the README Skills table, so the map shows no use" % s["name"] for s in d["skills"] if not s["use"]]
for s in d["skills"]:
    if "\\" in s["description"] or s["description"][:1] == '"':
        fails.append("skill %s description keeps YAML quoting: %s" % (s["name"], s["description"][:60]))
cfg = json.load(open("config/config.json", encoding="utf-8"))
same("hook scripts", [h["script"] for h in d["hooks"]], [r["run"].split()[0] for r in cfg["hooks"]])
same("tests", [t["name"] for t in d["tests"]], [os.path.basename(p) for p in glob.glob("tests/*.sh")])
graph = open("orchestrator/src/graph.ts", encoding="utf-8").read()
same("orchestrator steps", d["orchestrator"]["nodes"], re.findall(r'\.addNode\("(\w+)"', graph))
fails += ["orchestrator step %s has no edge leaving it: graph.ts links the map did not read" % n for n in d["orchestrator"]["nodes"] if n not in {a for a, b in d["orchestrator"]["edges"]}]
contract = open("hooks/contract.md", encoding="utf-8").read().split("## Default workflow", 1)[1].split("\n## ", 1)[0]
same("workflow stages", [w["stage"] for w in d["workflow"]], [r.split("|")[1].strip() for r in contract.splitlines() if r.startswith("| ")][1:])
tracked = [f for f in subprocess.run(["git", "ls-files", "-z", "--cached", "--others", "--exclude-standard"], stdout=subprocess.PIPE, universal_newlines=True, check=True).stdout.split("\0") if f]
mapped = [p for f in d["folders"] for p in f["paths"]]
for top in sorted({t.split("/")[0] for t in tracked if "/" in t}):
    if not any(p.rstrip("/").split("/")[0] == top for p in mapped):
        fails.append("top-level folder %s/ is not in the map" % top)
if d["counts"]["files"] != len(tracked):
    fails.append("file count %s, git tracks %s" % (d["counts"]["files"], len(tracked)))
if fails:
    sys.exit("\n".join("FAIL: " + f for f in fails))
print("repo map: built from the repo's sources")
PY
# graphify hashes file bytes, so every checkout must hold the same bytes: LF line endings on every OS, or a
# Windows checkout makes graphify re-read (and pay for) files that did not change.
[ "$(git check-attr eol -- README.md | sed 's/.*: //')" = lf ] || fail ".gitattributes does not pin LF line endings, so graphify would see a Windows checkout's files as changed"
# Claude Code loads a project's skills from .claude/skills/.
grep -q '^name: graphify' .claude/skills/graphify/SKILL.md 2>/dev/null || fail "graphify's skill is not under .claude/skills/, so Claude Code cannot refresh the code graph"
# Cloud sessions install graphify at session start, so they can query and refresh the graph.
grep -q 'CLAUDE_CODE_REMOTE.*uv tool install' .claude/settings.json || fail "no SessionStart hook installs graphify so cloud sessions can query and refresh the graph"
# graphify's update keeps the IDs other files link to; an upgrade of its skill must not drop this step.
grep -q '^## Keep existing node IDs' .agents/skills/graphify/references/update.md || fail "graphify's update.md lost the step that keeps existing node IDs"
grep -q 'include its node object with this exact ID' .agents/skills/graphify/references/update.md && grep -q 'listed node(s) missing from the chunks' .agents/skills/graphify/references/update.md || fail "graphify's update.md lost the check that every existing node of a re-read file is kept"
echo "repo map: CI builds the site"
