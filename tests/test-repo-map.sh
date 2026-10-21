#!/usr/bin/env bash
# The repo map page is built from the repo's own sources and its copy at the repo root is current: every skill, hook script, test, top-level folder,
# workflow stage and orchestrator step is in its data, no placeholder is left unfilled, and the page carries
# the fingerprint the republish check compares. Its Stop hook asks once per change for a republish, never inside its
# own continuation or while a plan run (a paths.sdd workspace) is in progress, also asks for the code graph whenever it asks for the map (a graph or code graph template change counts as a change); the code graph page is built beside the map and the two link to each other, and goes quiet once --record stores the new fingerprint.
# The published pages are never behind: every file the code graph reads is in the fingerprint, and the record in docs/repo-map.json must match it, so a change fails here until the graph is refreshed and both pages republished.
. "$(dirname "$0")/lib.bash"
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
# docs/repo-map.json holds the fingerprint of what was last published, so any change to what the map shows or the
# code graph reads fails here until the graph is refreshed and both pages are republished and recorded.
rec = json.load(open("docs/repo-map.json", encoding="utf-8")).get("fingerprint")
if rec != sys.argv[2]:
    fails.append("the published pages are behind (docs/repo-map.json has %s, the repo is at %s): refresh the graph with the graphify skill's --update run, "
                 "run python3 scripts/repo-map.py --build, republish both pages, then python3 scripts/repo-map.py --record" % (rec, sys.argv[2]))
if fails:
    sys.exit("\n".join("FAIL: " + f for f in fails))
print("repo map: built from the repo's sources")
PY

# The Stop hook runs on a copy, so recording and its once-per-change note never touch this checkout.
copy_repo; tmp=$PWD; cd "$ROOT"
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
map_url=$(json '["url"]' < "$tmp/docs/repo-map.json")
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
# While a plan run's workspace exists (paths.sdd/<plan>/, deleted when the run finishes), the hook waits for the run's end.
mkdir -p "$tmp/$(get paths.sdd)/run"; : > "$tmp/$(get paths.sdd)/run/progress.md"
[ -z "$(hook '{}')" ] || fail "the hook asked for a republish while a plan run was in progress"
rm -rf "$tmp/$(get paths.sdd)/run"
out=$(hook '{}')
url=$(json '["url"]' < "$tmp/docs/repo-map.json")
case "$out" in *'"decision": "block"'*"$url"*) ;; *) fail "a stale map did not ask for a republish to $url: $out" ;; esac
# The code graph is published with the map: the request names its artifact, and new graph data changes the fingerprint.
graph=$(json '["codeGraphUrl"]' < "$tmp/docs/repo-map.json")
case "$out" in *"$url"*code-graph.html*"$graph"*graph.json*) ;; *) fail "the republish request does not publish the code graph to $graph: $out" ;; esac
# The graph is refreshed and committed in the same step as the map.
case "$out" in *'/graphify --update'*graphify-out*) ;; *) fail "the republish request does not refresh and commit the graphify graph: $out" ;; esac
[ -z "$(hook '{}')" ] || fail "the hook asked twice for the same change"
python3 -I "$tmp/scripts/repo-map.py" --record
f=$(json '["fingerprint"]' < "$tmp/docs/repo-map.json"); [ "$f" != stale ] || fail "--record did not store the new fingerprint"
echo ' ' >> "$tmp/graphify-out/graph.json"
fp3=$(python3 -I "$tmp/scripts/repo-map.py" --fingerprint); [ "$fp3" != "$fp2" ] || fail "new code graph data did not change the fingerprint"
echo ' ' >> "$tmp/scripts/code-graph.html"
fp4=$(python3 -I "$tmp/scripts/repo-map.py" --fingerprint); [ "$fp4" != "$fp3" ] || fail "editing the code graph template did not change the fingerprint"
# Every file the code graph reads is in the fingerprint, so a code-only change or a new file asks for a graph refresh;
# the map's built copies and the published record are not, so rebuilding and recording never change it.
built="repo-map.html REPO-MAP.md code-graph.html docs/repo-map.json"
for f in $built; do echo ' ' >> "$tmp/$f"; done
[ "$(python3 -I "$tmp/scripts/repo-map.py" --fingerprint)" = "$fp4" ] || fail "rebuilding or recording changed the fingerprint"
echo '// changed' >> "$tmp/orchestrator/src/tools.ts"
fp5=$(python3 -I "$tmp/scripts/repo-map.py" --fingerprint)
[ "$fp5" != "$fp4" ] || fail "a code-only change did not change the fingerprint, so the code graph could go stale unnoticed"
echo 'x = 1' > "$tmp/new_module.py"; echo n > "$tmp/my notes.md"
# A new file counts before it is staged, so a map built before `git add` matches the commit that adds it; a name with a space is one file.
python3 -I "$tmp/scripts/repo-map.py" "$TMP/probe.html"
grep -q "\"counts\": {\"files\": $(git -C "$tmp" ls-files -z --cached --others --exclude-standard | tr -cd '\0' | wc -c | tr -d ' ')}" "$TMP/probe.html" || fail "the file count is not git's (an unstaged file, or a name with a space split in two)"
[ "$(python3 -I "$tmp/scripts/repo-map.py" --fingerprint)" != "$fp5" ] || fail "a new file did not change the fingerprint"
# .graphifyignore keeps graphify off the map's built copies and the published record, which only repeat what it
# already reads, and the fingerprint skips exactly the files it lists.
for f in $built; do grep -qx "/$f" .graphifyignore 2>/dev/null || fail ".graphifyignore does not list /$f, so every refresh would re-read it"; done
echo '/new_module.py' >> "$tmp/.graphifyignore"
fp6=$(python3 -I "$tmp/scripts/repo-map.py" --fingerprint); echo 'x = 2' > "$tmp/new_module.py"
[ "$(python3 -I "$tmp/scripts/repo-map.py" --fingerprint)" = "$fp6" ] || fail "a file .graphifyignore lists still changed the fingerprint"
# graphify hashes file bytes, so every checkout must hold the same bytes: LF line endings on every OS, or a
# Windows checkout makes graphify re-read (and pay for) files that did not change.
[ "$(git check-attr eol -- README.md | sed 's/.*: //')" = lf ] || fail ".gitattributes does not pin LF line endings, so graphify would see a Windows checkout's files as changed"
# The republish request names the graphify skill; Claude Code loads a project's skills from .claude/skills/.
grep -q '^name: graphify' .claude/skills/graphify/SKILL.md 2>/dev/null || fail "graphify's skill is not under .claude/skills/, so Claude Code cannot run the refresh the hook asks for"
# Cloud sessions install graphify at session start, so the refresh the gate demands can run there.
grep -q 'CLAUDE_CODE_REMOTE.*uv tool install' .claude/settings.json || fail "no SessionStart hook installs graphify in cloud sessions"
# graphify's update keeps the IDs other files link to; an upgrade of its skill must not drop this step.
grep -q '^## Keep existing node IDs' .agents/skills/graphify/references/update.md || fail "graphify's update.md lost the step that keeps existing node IDs"
grep -q 'include its node object with this exact ID' .agents/skills/graphify/references/update.md && grep -q 'listed node(s) missing from the chunks' .agents/skills/graphify/references/update.md || fail "graphify's update.md lost the check that every existing node of a re-read file is kept"
# A hook must never stop a session: a missing published record leaves it quiet and exiting 0.
rm "$tmp/docs/repo-map.json"
quiet=$(hook '{}' 2>&1) || fail "the hook failed without docs/repo-map.json"
[ -z "$quiet" ] || fail "the hook printed without docs/repo-map.json: $quiet"
echo "repo map: the Stop hook asks once per change"
