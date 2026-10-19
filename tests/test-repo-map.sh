#!/usr/bin/env bash
# The repo map page is built from the repo's own sources and its copy at the repo root is current: every skill, hook script, test, top-level folder,
# workflow stage and orchestrator step is in its data, no placeholder is left unfilled, and the page carries
# the fingerprint the republish check compares. Its Stop hook asks once per change for a republish, never inside its
# own continuation, also asks for the code graph whenever it asks for the map (a graph or code graph template change counts as a change); the code graph page is built beside the map and the two link to each other, and goes quiet once --record stores the new fingerprint.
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
# The copy at the repo root is the same build, current with the sources.
root = re.search(r'<script id="repo-map-data" type="application/json">(.*?)</script>', open("repo-map.html", encoding="utf-8").read(), re.S) if os.path.exists("repo-map.html") else None
if not root or json.loads(root.group(1)).get("fingerprint") != sys.argv[2]:
    fails.append("repo-map.html at the repo root is missing or stale: run python3 scripts/repo-map.py repo-map.html")
# REPO-MAP.md, the copy GitHub renders in the repo, is current too and names every skill.
md = open("REPO-MAP.md", encoding="utf-8").read() if os.path.exists("REPO-MAP.md") else ""
if "fingerprint `%s`" % sys.argv[2] not in md or any("`%s`" % s["name"] not in md for s in d["skills"]):
    fails.append("REPO-MAP.md is missing or stale: run python3 scripts/repo-map.py REPO-MAP.md")
if fails:
    sys.exit("\n".join("FAIL: " + f for f in fails))
print("repo map: built from the repo's sources")
PY

# The Stop hook runs on a copy, so recording and its once-per-change note never touch this checkout.
tmp=$(mktemp -d "$TMP/XXXXXX")
tar -c --exclude=node_modules --exclude=.planning . | tar -x -C "$tmp"
(cd "$tmp" && rm -f "$(git rev-parse --git-path repo-map-notified)")  # this checkout's own once-per-change note
hook() { echo "$1" | python3 -I "$tmp/scripts/repo-map.py" --stop-hook; }
# One command rebuilds both committed copies; then --record quiets the hook.
rm -f "$tmp/repo-map.html" "$tmp/REPO-MAP.md"
python3 -I "$tmp/scripts/repo-map.py" --build
fp2=$(python3 -I "$tmp/scripts/repo-map.py" --fingerprint)
grep -q "\"fingerprint\": \"$fp2\"" "$tmp/repo-map.html" && grep -q "fingerprint \`$fp2\`" "$tmp/REPO-MAP.md" || fail "--build did not write current repo-map.html and REPO-MAP.md"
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
cmp -s "$cg" code-graph.html || fail "the committed code-graph.html is not current; run python3 scripts/repo-map.py --build"
python3 -I "$tmp/scripts/repo-map.py" --record
[ -z "$(hook '{}')" ] || fail "the hook asked for a republish although the published map is current"
python3 -I -c 'import json,sys; p=sys.argv[1]; d=json.load(open(p)); d["fingerprint"]="stale"; json.dump(d, open(p,"w"))' "$tmp/docs/repo-map.json"
[ -z "$(hook '{"stop_hook_active": true}')" ] || fail "the hook asked again inside its own continuation"
out=$(hook '{}')
url=$(python3 -I -c 'import json,sys; print(json.load(open(sys.argv[1]))["url"])' "$tmp/docs/repo-map.json")
case "$out" in *'"decision": "block"'*"$url"*) ;; *) fail "a stale map did not ask for a republish to $url: $out" ;; esac
# The code graph is published with the map: the request names its artifact, and new graph data changes the fingerprint.
graph=$(python3 -I -c 'import json,sys; print(json.load(open(sys.argv[1]))["codeGraphUrl"])' "$tmp/docs/repo-map.json")
case "$out" in *"$url"*code-graph.html*"$graph"*graph.json*) ;; *) fail "the republish request does not publish the code graph to $graph: $out" ;; esac
# The graph is refreshed and committed in the same step as the map.
case "$out" in *'/graphify --update'*graphify-out*) ;; *) fail "the republish request does not refresh and commit the graphify graph: $out" ;; esac
[ -z "$(hook '{}')" ] || fail "the hook asked twice for the same change"
python3 -I "$tmp/scripts/repo-map.py" --record
python3 -I -c 'import json,sys; d=json.load(open(sys.argv[1])); sys.exit(d["fingerprint"] == "stale")' "$tmp/docs/repo-map.json" || fail "--record did not store the new fingerprint"
echo ' ' >> "$tmp/graphify-out/graph.json"
[ "$(python3 -I "$tmp/scripts/repo-map.py" --fingerprint)" != "$fp2" ] || fail "new code graph data did not change the fingerprint"
fp3=$(python3 -I "$tmp/scripts/repo-map.py" --fingerprint)
echo ' ' >> "$tmp/scripts/code-graph.html"
[ "$(python3 -I "$tmp/scripts/repo-map.py" --fingerprint)" != "$fp3" ] || fail "editing the code graph template did not change the fingerprint"
# A hook must never stop a session: a missing published record leaves it quiet and exiting 0.
rm "$tmp/docs/repo-map.json"
quiet=$(hook '{}' 2>&1) || fail "the hook failed without docs/repo-map.json"
[ -z "$quiet" ] || fail "the hook printed without docs/repo-map.json: $quiet"
echo "repo map: the Stop hook asks once per change"
