#!/usr/bin/env bash
# The repo map page is built from the repo's own sources: every skill, hook script, test, top-level folder,
# workflow stage and orchestrator step is in its data, no placeholder is left unfilled, and the page carries
# the fingerprint the daily refresh compares with docs/repo-map.json. --build writes the map, REPO-MAP.md and the code
# graph page, which link to each other; --record stores the fingerprint; every file the code graph reads is in it.
# A change does not refresh or republish: the daily refresh on main does (AGENTS.md), so stale copies pass here.
set -e
TMP=$(mktemp -d); trap 'rm -rf "$TMP"' EXIT
fail() { echo "FAIL: $*"; exit 1; }
cd "$(dirname "$0")/.."
out="$(mktemp -d "$TMP/XXXXXX")/repo-map.html"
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
tracked = subprocess.run(["git", "ls-files", "--cached", "--others", "--exclude-standard"], stdout=subprocess.PIPE, universal_newlines=True, check=True).stdout.split()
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

# Building and recording run on a copy, so they never touch this checkout.
tmp=$(mktemp -d "$TMP/XXXXXX")
tar -c --exclude=node_modules --exclude=.planning . | tar -x -C "$tmp"
# One command rebuilds the committed copies; REPO-MAP.md names every skill.
rm -f "$tmp/repo-map.html" "$tmp/REPO-MAP.md"
python3 -I "$tmp/scripts/repo-map.py" --build
fp2=$(python3 -I "$tmp/scripts/repo-map.py" --fingerprint)
grep -q "\"fingerprint\": \"$fp2\"" "$tmp/repo-map.html" && grep -q "fingerprint \`$fp2\`" "$tmp/REPO-MAP.md" || fail "--build did not write current repo-map.html and REPO-MAP.md"
for s in skills/*/SKILL.md; do n=${s#skills/}; n=${n%/SKILL.md}; grep -qF "\`$n\`" "$tmp/REPO-MAP.md" || fail "REPO-MAP.md does not name skill $n"; done
# The code graph page is built beside the map from its template, links back to the map, and the map links to it.
cg="$tmp/code-graph.html"
[ -f "$cg" ] || fail "--build did not write code-graph.html"
! grep -qE '\{\{[A-Z_]+\}\}' "$cg" || fail "code-graph.html left a template placeholder unfilled"
! grep -qi '<!doctype' "$cg" || fail "code-graph.html carries a page wrapper; the publish adds its own"
map_url=$(python3 -I -c 'import json,sys; print(json.load(open(sys.argv[1]))["url"])' "$tmp/docs/repo-map.json")
grep -qF "href=\"$map_url\"" "$cg" || fail "code-graph.html does not link the repo map at $map_url"
python3 -I - "$tmp/repo-map.html" "$tmp/docs/repo-map.json" <<'PY' || fail "repo-map.html does not link the code graph"
import json, re, sys
d = json.loads(re.search(r'<script id="repo-map-data" type="application/json">(.*?)</script>', open(sys.argv[1], encoding="utf-8").read(), re.S).group(1))
sys.exit(d.get("links", {}).get("codeGraph") != json.load(open(sys.argv[2]))["codeGraphUrl"])
PY
python3 -I -c 'import json,sys; p=sys.argv[1]; d=json.load(open(p)); d["fingerprint"]="stale"; json.dump(d, open(p,"w"))' "$tmp/docs/repo-map.json"
python3 -I "$tmp/scripts/repo-map.py" --record
python3 -I -c 'import json,sys; d=json.load(open(sys.argv[1])); sys.exit(d["fingerprint"] == "stale")' "$tmp/docs/repo-map.json" || fail "--record did not store the new fingerprint"
echo ' ' >> "$tmp/graphify-out/graph.json"
[ "$(python3 -I "$tmp/scripts/repo-map.py" --fingerprint)" != "$fp2" ] || fail "new code graph data did not change the fingerprint"
fp3=$(python3 -I "$tmp/scripts/repo-map.py" --fingerprint)
echo ' ' >> "$tmp/scripts/code-graph.html"
[ "$(python3 -I "$tmp/scripts/repo-map.py" --fingerprint)" != "$fp3" ] || fail "editing the code graph template did not change the fingerprint"
# Every file the code graph reads is in the fingerprint, so a code-only change or a new file asks for a graph refresh;
# the map's built copies and the published record are not, so rebuilding and recording never change it.
fp4=$(python3 -I "$tmp/scripts/repo-map.py" --fingerprint)
for f in repo-map.html REPO-MAP.md code-graph.html docs/repo-map.json; do echo ' ' >> "$tmp/$f"; done
[ "$(python3 -I "$tmp/scripts/repo-map.py" --fingerprint)" = "$fp4" ] || fail "rebuilding or recording changed the fingerprint"
echo '// changed' >> "$tmp/orchestrator/src/tools.ts"
fp5=$(python3 -I "$tmp/scripts/repo-map.py" --fingerprint)
[ "$fp5" != "$fp4" ] || fail "a code-only change did not change the fingerprint, so the code graph could go stale unnoticed"
echo 'x = 1' > "$tmp/new_module.py"
# A new file counts before it is staged, so a map built before `git add` matches the commit that adds it.
python3 -I "$tmp/scripts/repo-map.py" "$TMP/probe.html"
grep -q "\"counts\": {\"files\": $(git -C "$tmp" ls-files --cached --others --exclude-standard | wc -l | tr -d ' ')}" "$TMP/probe.html" || fail "an unstaged new file is not counted, so a map built before git add goes stale on commit"
[ "$(python3 -I "$tmp/scripts/repo-map.py" --fingerprint)" != "$fp5" ] || fail "a new file did not change the fingerprint"
# .graphifyignore keeps graphify off the map's built copies and the published record, which only repeat what it
# already reads, and the fingerprint skips exactly the files it lists.
for f in repo-map.html REPO-MAP.md code-graph.html docs/repo-map.json; do grep -qx "/$f" .graphifyignore 2>/dev/null || fail ".graphifyignore does not list /$f, so every refresh would re-read it"; done
echo '/new_module.py' >> "$tmp/.graphifyignore"
fp6=$(python3 -I "$tmp/scripts/repo-map.py" --fingerprint); echo 'x = 2' > "$tmp/new_module.py"
[ "$(python3 -I "$tmp/scripts/repo-map.py" --fingerprint)" = "$fp6" ] || fail "a file .graphifyignore lists still changed the fingerprint"
# graphify hashes file bytes, so every checkout must hold the same bytes: LF line endings on every OS, or a
# Windows checkout makes graphify re-read (and pay for) files that did not change.
[ "$(git check-attr eol -- README.md | sed 's/.*: //')" = lf ] || fail ".gitattributes does not pin LF line endings, so graphify would see a Windows checkout's files as changed"
# The daily refresh runs the graphify skill; Claude Code loads a project's skills from .claude/skills/.
grep -q '^name: graphify' .claude/skills/graphify/SKILL.md 2>/dev/null || fail "graphify's skill is not under .claude/skills/, so Claude Code cannot run the refresh"
# Cloud sessions install graphify at session start, so the daily refresh can run there.
grep -q 'CLAUDE_CODE_REMOTE.*uv tool install' .claude/settings.json || fail "no SessionStart hook installs graphify in cloud sessions"
# graphify's update keeps the IDs other files link to; an upgrade of its skill must not drop this step.
grep -q '^## Keep existing node IDs' .agents/skills/graphify/references/update.md || fail "graphify's update.md lost the step that keeps existing node IDs"
grep -q 'include its node object with this exact ID' .agents/skills/graphify/references/update.md && grep -q 'listed node(s) missing from the chunks' .agents/skills/graphify/references/update.md || fail "graphify's update.md lost the check that every existing node of a re-read file is kept"
echo "repo map: built, fingerprinted and recorded on a copy"
