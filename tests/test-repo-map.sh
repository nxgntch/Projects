#!/usr/bin/env bash
# The repo map site is built from the repo's own sources: every skill, hook script, test, top-level folder,
# workflow stage and orchestrator step is in the map's data, each arrow out of a step with several exits carries its
# graph.ts "// map:" label (a real arrow, settings filled in), no placeholder is left unfilled, and repo-map.py <dir>
# writes the overview (index.html, drawn at load from map.json and graph.json, no CDN script), the detailed map
# (map.html, its data also as map.json), the code graph (one canvas page with Explain, Affected and Path) and its
# graph.json as standards-mode pages that link each other by relative paths; save-layout.mjs saves the code graph's layout
# in that graph.json, and the page uses it.
# The site is published as a Claude artifact, so no built copy is committed and no Stop hook asks for a republish.
home=$HOME cache=${XDG_CACHE_HOME-}   # lib.bash moves both, and Playwright looks for its browsers there
. "$(dirname "$0")/lib.bash"
site=$(mktemp -d "$TMP/XXXXXX"); python3 -I scripts/repo-map.py "$site"
for f in index.html map.html map.json code-graph.html graph.json; do [ -s "$site/$f" ] || fail "repo-map.py did not write $f"; done
# The overview reads the map's and the graph's data when it loads, so a rebuild is all it needs; it loads no CDN script.
for want in 'fetch("map.json")' 'fetch("graph.json")' 'href="map.html"' 'href="code-graph.html"' "<title>$(get plugin.displayName) Repo Map</title>"; do
  grep -qF "$want" "$site/index.html" || fail "the overview lost $want"
done
! grep -qE '<script[^>]* src=' "$site/index.html" || fail "the overview loads a script from elsewhere"
# The detailed map's sticky side bar (a bar along the top on phones) and the code graph's header stay in view at every
# width; each links the main page (./) and the other page. The side bar runs buttons, filter, sections on desktop; on
# phones (max-width: 900px) the filter moves below the section tabs, so the rows run buttons, tabs, filter.
python3 -I - "$site" <<'PY' || fail "the detailed map's side bar or the code graph's header lacks the main-page and other-page links, or the side bar's rows are out of order"
import os, re, sys
page = lambda f: open(os.path.join(sys.argv[1], f), encoding="utf-8").read()
part = lambda f, tag: re.search(r"<%s\b.*?</%s>" % (tag, tag), page(f), re.S).group(0)
side, head = part("map.html", "aside"), part("code-graph.html", "header")
links = all(w in side for w in ('href="./"', 'href="code-graph.html"')) and all(w in head for w in ('href="./"', 'href="map.html"'))
rows = [side.find(w) for w in ('class="links"', 'class="search"', "<nav")]
phone = re.search(r"@media \(max-width: 900px\) \{.*?\n\}", page("map.html"), re.S)
sticky = re.search(r"^aside \{[^}]*position: sticky", page("map.html"), re.M)
sys.exit(not (links and min(rows) >= 0 and rows == sorted(rows) and sticky and phone and "aside .search { order: 1; }" in phone.group(0)))
PY
# The detailed map opens, like the code graph, with a strip holding its title and counts, above the side bar and sections;
# the strip's class is its own, so its rule styles nothing else (a skill card's name row once shared "top").
python3 -I - "$site/map.html" "$(get plugin.displayName)" <<'PY' || fail "the detailed map's tab title is not '<name> Detailed Map', its title and counts are not in a strip above the side bar, or the strip's class is used elsewhere"
import re, sys
page = open(sys.argv[1], encoding="utf-8").read()
top = re.search(r'<header class="([\w-]+)">.*?</header>', page, re.S)
shared = top and len(re.findall(r'class="[^"]*\b%s\b' % re.escape(top.group(1)), page)) != 1
sys.exit(not ("<title>%s Detailed Map</title>" % sys.argv[2] in page and top and not shared and 'id="title"' in top.group(0)
              and 'id="stats"' in top.group(0) and top.start() < page.find('<div class="shell">')))
PY
# The code graph's matches close on a tap outside the search and come back on a tap in it (even one that keeps focus),
# on focus, or on typing; a tap on a match (inside the search) leaves them open so the pick lands.
node - "$site/code-graph.html" <<'JS' || fail "the code graph's matches do not close on a tap outside the search, or do not come back on focus and typing"
const page = require('fs').readFileSync(process.argv[2], 'utf8');
const hits = { hidden: false }, q = { on: {}, addEventListener(t, f) { this.on[t] = f; } }, on = {};
const document = { addEventListener(t, f) { (on[t] = on[t] || []).push(f); } }, $ = s => ({ '#hits': hits, '#q': q })[s];
eval(page.match(/^document\.addEventListener\('pointerdown'.*$/m)[0] + page.match(/^for \(const ev of \['focus', 'input'\]\).*$/m)[0]);
const tap = inside => on.pointerdown.forEach(f => f({ target: { closest: s => (inside && s === '.find' ? {} : null) } }));
const seen = [];
tap(true); seen.push(hits.hidden === false);
tap(false); seen.push(hits.hidden === true);
q.on.focus(); seen.push(hits.hidden === false);
tap(false); q.on.input(); seen.push(hits.hidden === false);
tap(false); tap(true); seen.push(hits.hidden === false);
process.exit(seen.every(Boolean) ? 0 : 1);
JS
# The code graph ends, like the detailed map, with a footer naming the repo, version and commit the site was built from.
python3 -I - "$site/code-graph.html" "$(get plugin.repo)" "v$(get plugin.version)" "$(git log -1 --format=%h)" <<'PY' || fail "the code graph has no footer naming the repo, version and commit it was built from"
import re, sys
foot = re.search(r"<footer\b.*?</footer>", open(sys.argv[1], encoding="utf-8").read(), re.S)
sys.exit(not (foot and all(v in foot.group(0) for v in sys.argv[2:])))
PY
# The code graph's search sits under its buttons in the header, so it stays in view, and names itself for screen readers.
python3 -I - "$site/code-graph.html" <<'PY' || fail "the code graph's search is not in its header after the buttons, or has no accessible name"
import re, sys
head = re.search(r"<header\b.*?</header>", open(sys.argv[1], encoding="utf-8").read(), re.S).group(0)
box = re.search(r'<input id="q"[^>]*>', head)
sys.exit(not (box and head.find("<nav") < box.start() and 'aria-label="' in box.group(0) and 'id="hits"' in head))
PY
# The overview's numbered frame and markers never sit under its text: clearSpot finds the point nearest the wanted one
# where a box clears every text zone and stays inside the hero, keeps a point that is already clear, and returns null
# when nothing fits (the hero then shrinks its peaks, or leaves the frame out).
node - "$site/index.html" <<'JS' || fail "the overview places its numbered frame without clearing the hero's text"
const page = require('fs').readFileSync(process.argv[2], 'utf8');
eval(page.match(/function clearSpot[\s\S]*?\n}\n/)[0] + page.match(/function boxClear[\s\S]*?\n}\n/)[0] + "globalThis.clearSpot = clearSpot; globalThis.boxClear = boxClear;");
const [x, y] = clearSpot(200, 100, 50, [[150, 0, 400, 120]], 400, 400);
const moved = (y - 50 >= 120 || x + 50 <= 150) && x - 50 >= 0 && x + 50 <= 400 && y + 50 <= 400 && Math.hypot(x - 200, y - 100) <= 80;
const kept = clearSpot(300, 300, 50, [[0, 0, 100, 100]], 400, 400).join() === "300,300";
const none = clearSpot(50, 50, 300, [[0, 0, 400, 400]], 400, 400) === null;
// boxClear, which places the markers too: a box must stay inside the hero and clear every zone; touching is fine.
const marks = [boxClear([10, 10, 60, 30], [[100, 0, 200, 50]], 300, 200), !boxClear([-5, 10, 40, 30], [], 300, 200),
  !boxClear([280, 10, 330, 30], [], 300, 200), !boxClear([90, 10, 140, 30], [[100, 0, 200, 50]], 300, 200),
  boxClear([50, 10, 100, 30], [[100, 0, 200, 50]], 300, 200)];
process.exit(moved && kept && none && marks.every(Boolean) ? 0 : 1);
JS
# textZones measures the hero's text from the text block's unshifted spot: a block shifted 40px up by the scroll fade
# (its rect 40px above its offsets) gives the same zones, and a hidden element (no offsetParent) gives none.
node - "$site/index.html" <<'JS' || fail "the overview measures its hero text with the scroll fade's shift, or counts hidden text"
const page = require('fs').readFileSync(process.argv[2], 'utf8');
eval(page.match(/function textZones[\s\S]*?\n}\n/)[0] + "globalThis.textZones = textZones;");
const el = (top, shown = true) => ({ offsetParent: shown ? {} : null, getBoundingClientRect: () => ({ left: 16, top, right: 200, bottom: top + 40 }) });
const block = shift => ({ offsetLeft: 16, offsetTop: 20, parentElement: { offsetLeft: 0, offsetTop: 0 },
  getBoundingClientRect: () => ({ left: 16, top: 20 + shift }), querySelectorAll: () => [el(60 + shift), el(0, false)] });
const want = JSON.stringify([[0, 48, 216, 112]]);
process.exit(JSON.stringify(textZones(block(0))) === want && JSON.stringify(textZones(block(-40))) === want ? 0 : 1);
JS
# The terrain is never left blank: run the page's own terrain() in a stand-in browser, resize mid-way through the opening
# animation, then let the web fonts finish loading; the canvas must be painted after its last clear. The frame it then
# draws sits where space was cleared for it: clear of a key panel just right of that space, and no marker on it.
node - "$site/index.html" <<'JS' || fail "the overview's terrain is left blank after a resize during its opening animation and a late font load, or its frame is not drawn where space was cleared for it"
const page = require('fs').readFileSync(process.argv[2], 'utf8');
const grab = n => page.match(new RegExp("function " + n + "[\\s\\S]*?\\n}\\n"))[0];
let paints = 0, resize, fontsLoaded;
const frames = [], timers = [], reduce = false;
const ctx = new Proxy({}, { get: (t, k) => k === "fillRect" ? () => paints++ : k in t ? t[k] : () => {}, set: (t, k, v) => (t[k] = v, true) });
const canvas = { set width(v) { paints = 0; }, set height(v) {}, getContext: () => ctx };
const wrap = { offsetLeft: 16, offsetTop: 20, parentElement: { offsetLeft: 0, offsetTop: 0 }, getBoundingClientRect: () => ({ left: 16, top: 20 }),
  querySelectorAll: () => [{ offsetParent: {}, getBoundingClientRect: () => ({ left: 16, top: 20, right: 300, bottom: 60 }) },
    { offsetParent: {}, getBoundingClientRect: () => ({ left: 712, top: 300, right: 960, bottom: 440 }) }] };
const hero = { clientWidth: 1200, clientHeight: 800, getBoundingClientRect: () => ({ left: 0, top: 0 }), querySelector: () => wrap, addEventListener() {} };
const nodes = { "#top": hero, "#terrain": canvas, "#overlay": { innerHTML: "" }, "#tip": { style: {} }, "#ring": { style: {} } }, $ = s => nodes[s];
const devicePixelRatio = 1, requestAnimationFrame = f => frames.push(f), cancelAnimationFrame = () => { frames.length = 0; };
const setTimeout = f => timers.push(f), clearTimeout = () => {}, getComputedStyle = () => ({ getPropertyValue: () => "rgb(1 2 3)" });
const matchMedia = () => ({ addEventListener() {} }), MutationObserver = class { observe() {} }, ResizeObserver = class { constructor(f) { resize = f; } observe() {} };
const document = { documentElement: {}, fonts: { ready: new Promise(r => { fontsLoaded = r; }) } };
eval([/^const GA = .*$/m, /^const hash = .*$/m, /^const pad = .*$/m, /^const esc = .*$/m].map(r => page.match(r)[0]).join("\n") + "\n"
  + ["density", "isoline", "peak", "textZones", "boxClear", "clearSpot", "terrain"].map(grab).join("") + "globalThis.run = terrain;");
const comms = Array.from({ length: 8 }, (_, i) => ({ id: i, name: "c" + i, nodes: Array.from({ length: 12 - i }, (_, k) => ({ id: i + "-" + k, label: "n" })) }));
run({ links: [] }, comms);
frames.shift()(performance.now() + 300);
hero.clientWidth = 1000; resize(); timers.shift()();
fontsLoaded();
document.fonts.ready.then(() => new Promise(r => setImmediate(r))).then(() => {
  const html = nodes["#overlay"].innerHTML, f = html.match(/class="frame[^"]*" style="left:([-\d.]+)px;top:([-\d.]+)px;width:([\d.]+)px;height:([\d.]+)px"/);
  const frame = f && [+f[1], +f[2], +f[1] + +f[3], +f[2] + +f[4]];
  const marks = [...html.matchAll(/class="mk" style="left:([-\d.]+)px;top:([-\d.]+)px"/g)].map(m => [+m[1] - 14, +m[2] - 14, +m[1] + 50, +m[2] + 14]);
  const placed = frame && boxClear(frame, textZones(wrap), 1000, 800) && marks.every(b => boxClear(b, [frame], 1000, 800));
  process.exit(paints > 0 && placed ? 0 : 1);
});
JS
# The overview fades sections as they scroll; every rule that does so sits inside one block guarded by
# prefers-reduced-motion: no-preference and @supports (animation-timeline: view()), so a reader who asked for less
# motion, or a browser without scroll timelines, sees the whole page at rest.
python3 -I - "$site/index.html" <<'PY' || fail "the overview's scroll fades are missing or sit outside the reduced-motion and @supports guard"
import re, sys
css = open(sys.argv[1], encoding="utf-8").read().split("</style>", 1)[0]
start = css.find("@media (prefers-reduced-motion: no-preference) { @supports (animation-timeline: view()) {")
depth, end = 0, -1
for i in range(max(start, 0), len(css)):
    depth += {"{": 1, "}": -1}.get(css[i], 0)
    if start >= 0 and depth == 0 and css[i] == "}":
        end = i
        break
uses = [m.start() for m in re.finditer(r"animation-timeline:|@keyframes", css)]
sys.exit(not (start >= 0 and end > start and uses and all(start < u < end for u in uses)))
PY
# The overview draws the graph's density as contour lines: a lone peak of 1 on a 5x5 grid of 10px cells crosses level
# 0.25 three quarters of the way to each neighbour (4 cells, one segment each), and one point's density keeps its mass,
# peaks on its own cell and spreads 9 cells (three box blurs of radius 3), no further; a wide screen's grid has a peak.
node - "$site/index.html" <<'JS' || fail "the overview's contour lines do not cross where the density meets the level"
const page = require('fs').readFileSync(process.argv[2], 'utf8');
eval(page.match(/function isoline[\s\S]*?\n}\n/)[0] + page.match(/function density[\s\S]*?\n}\n/)[0] + page.match(/function peak[\s\S]*?\n}\n/)[0]
  + "globalThis.isoline = isoline; globalThis.density = density; globalThis.peak = peak;");
const g = new Float32Array(25); g[12] = 1;
const segs = isoline(g, 5, 5, 0.25, 10), ends = segs.flatMap(s => [[s[0], s[1]], [s[2], s[3]]]);
const ring = segs.length === 4 && ends.every(([x, y]) => (x === 20 && Math.abs(y - 20) === 7.5) || (y === 20 && Math.abs(x - 20) === 7.5));
const d = density([{ x: 200, y: 120 }], 41, 25, 10, 3), sum = d.reduce((a, b) => a + b, 0);
const lone = d.indexOf(Math.max(...d)) === 12 * 41 + 20 && Math.abs(sum - 1) < 1e-6 && d[12 * 41 + 29] > 0 && d[12 * 41 + 30] === 0;
// A 2560px-wide hero's grid has about 145k cells: the peak must not come from spreading them into Math.max, which
// overflows the call stack (Chrome) or the argument limit (65,536 in Safari).
const big = new Float32Array(641 * 226); big[99999] = 3;
let high; try { high = peak(big) === 3; } catch (e) { high = false; }
process.exit(ring && lone && high ? 0 : 1);
JS
refuses python3 -I scripts/repo-map.py --build
# Copied graphify commands quote node names for the shell, so a crafted label stays one word.
shq=$(grep -m1 '^const shq' "$site/code-graph.html") || fail "the code graph quotes no copied command"
node -e "$shq; process.exit(shq(\"a'b \$(x)\") === \"'a'\\\\''b \$(x)'\" ? 0 : 1)" || fail "shq does not quote for the shell"
! grep -qE 'graphify (explain|affected|path) "\$\{' "$site/code-graph.html" || fail "a copied graphify command puts a node name in double quotes"
# The CDN scripts carry config's integrity hashes, so a changed file on the CDN does not run.
grep -qF "$(get integrity.mermaid)" "$site/map.html" || fail "the map's mermaid script has no integrity hash"
grep -qF "$(get integrity.vis-network)" "$site/code-graph.html" || fail "the code graph's vis-network script has no integrity hash"
! grep -qF "{{INTEGRITY:" "$site/index.html" "$site/map.html" "$site/code-graph.html" || fail "an integrity placeholder was left unfilled"
# Every map section folds; the orchestrator diagram names each step in words and sits in a section open on load,
# since the artifact viewer draws diagrams on load and cannot measure one inside a closed section.
python3 -I - "$site/map.html" <<'PY'
import re, sys
page = open(sys.argv[1], encoding="utf-8").read()
sections = re.findall(r"<section\b.*?</section>", page, re.S)
drawn = [s for s in sections if 'class="mermaid"' in s]
fails = ["a map section does not fold"] if not sections or not all("<details" in s for s in sections) else []
if len(drawn) != 1 or "<details open>" not in drawn[0]:
    fails.append("the orchestrator diagram is not in a section open on load, so the viewer cannot measure it")
fails += ["the orchestrator diagram lacks %s" % w for w in ("stateDiagram-v2", 'state "write plan" as writePlan', "[*] --&gt; start", "observe --&gt; [*]",
                                                            "verify --&gt; debug : check failed")
          if not drawn or w not in drawn[0]]
sys.exit("\n".join("FAIL: " + f for f in fails) or None)
PY
python3 -I - "$site/graph.json" <<'PY' || fail "the site's graph.json is not the trimmed graph"
import json, os, sys
site, full = json.load(open(sys.argv[1], encoding="utf-8")), json.load(open("graphify-out/graph.json", encoding="utf-8"))
links = lambda d: {(l["source"], l["target"], l["relation"]) for l in d["links"]}
ok = ({n["id"] for n in site["nodes"]} == {n["id"] for n in full["nodes"]} and links(site) == links(full)
      and all(set(n) <= {"id", "label", "community", "community_name", "source_file", "source_location", "file_type"} for n in site["nodes"])
      and all(set(l) <= {"source", "target", "relation", "confidence"} for l in site["links"])
      and set(site) <= {"nodes", "links", "hyperedges", "built_at_commit"}
      and os.path.getsize(sys.argv[1]) < 0.85 * os.path.getsize("graphify-out/graph.json"))
sys.exit(not ok)
PY
[ "$(ls "$site" | tr '\n' ' ')" = "code-graph.html graph.json index.html map.html map.json " ] || fail "repo-map.py writes a page beyond the overview, the map and the one code graph"
vis=$(get versions.vis-network) || fail "versions has no vis-network pin"
for want in "vis-network@$vis" "<title>$(get plugin.displayName) Code Graph</title>" 'data-tab="explain"' 'data-tab="affected"' 'data-tab="path"' 'id="trail"' 'id="file"'; do
  grep -qF "$want" "$site/code-graph.html" || fail "the code graph lost $want"
done
for f in index.html map.html code-graph.html; do
  [ "$(head -c 15 "$site/$f")" = '<!doctype html>' ] || fail "$f has no doctype, so browsers render it in quirks mode"
  grep -q 'name="viewport"' "$site/$f" || fail "$f has no viewport meta"
  ! grep -qE '\{\{[A-Z_]+\}\}|claude\.ai/artifact' "$site/$f" || fail "$f has a placeholder or a claude.ai link"
done
grep -qF 'href="code-graph.html"' "$site/map.html" || fail "the map does not link the code graph beside it"
grep -qF "'contains', 'method'" "$site/code-graph.html" || fail "the trail does not climb from a function to its file"
grep -qF 'aside > * { min-width: 0; }' "$site/code-graph.html" || fail "the sidebar lets wide content push past its edge"
# The trail anchors a file on the node named after it, else graphify's own node for the file (main_node's rule), and
# Path follows real links before the part_of spine, which says only where a node sits.
node - "$site/code-graph.html" <<'JS' || fail "the code graph anchors a file on a section or a note, or routes Path through the part_of spine past real links"
const page = require('fs').readFileSync(process.argv[2], 'utf8');
const G = { data: { nodes: [] }, adj: new Map() };
const add = (s, t, relation) => {
  for (const x of [s, t]) if (!G.adj.has(x)) G.adj.set(x, []);
  const l = { source: s, target: t, relation };
  G.adj.get(s).push([l, t, 'out']); G.adj.get(t).push([l, s, 'in']);
};
eval(page.match(/const fileMain = [\s\S]*?\n};\n/)[0] + page.match(/function shortestPath[\s\S]*?\n}\n/)[0]
  + "globalThis.fileMain = fileMain; globalThis.shortestPath = shortestPath;");
G.data.nodes = [{ id: 'sec', label: 'A section', source_file: 'skills/s/SKILL.md' }, { id: 'skills_s_skill', label: 's SKILL', source_file: 'skills/s/SKILL.md' }];
add('sec', 'x1', 'references'); add('sec', 'x2', 'references'); add('skills_s_skill', 'x3', 'references');
const anchor = fileMain('skills/s/SKILL.md');
G.data.nodes.push({ id: 'why', label: 'why', file_type: 'rationale', source_file: 'skills/s/ref.md' }, { id: 'idea', label: 'an idea', file_type: 'concept', source_file: 'skills/s/ref.md' });
add('why', 'x1', 'references'); add('why', 'x2', 'references'); add('idea', 'x3', 'references');
const visible = fileMain('skills/s/ref.md');
add('a', 'x', 'part_of'); add('x', 'b', 'part_of'); add('a', 'c', 'calls'); add('c', 'd', 'calls'); add('d', 'b', 'references'); add('e', 'x', 'part_of');
const real = shortestPath('a', 'b', false), spine = shortestPath('e', 'b', false);
process.exit(anchor === 'skills_s_skill' && visible === 'idea' && real.join() === 'a,c,d,b' && spine.join() === 'e,x,b' ? 0 : 1);
JS
# The code graph hands its colour tokens to vis-network, which parses only hex and comma-separated rgb() and rgba().
python3 -I - "$site/code-graph.html" <<'PY' || fail "a code graph colour token is in a form vis-network cannot parse"
import re, sys
css = open(sys.argv[1], encoding="utf-8").read().split("</style>", 1)[0]
vals = [v.strip() for v in re.findall(r"--[\w-]+:\s*((?:#|rgba?\()[^;]*);", css)]
sys.exit(not vals or not all(re.fullmatch(r"#[0-9a-fA-F]{6}|rgba?\(\d+, \d+, \d+(, [\d.]+)?\)", v) for v in vals))
PY
grep -qF 'id="areas"' "$site/code-graph.html" || fail "the code graph has no area legend"
grep -qF 'drawThreshold: depth ? 1 : 9' "$site/code-graph.html" || fail "focused views hide labels"
grep -qF "'code-graph-layout:'" "$site/code-graph.html" || fail "the code graph lays out from scratch on every visit"
# save-layout.mjs puts every dot's place in the built site's graph.json, so no visitor's browser works the layout out. A
# stand-in for vis-network (offline) lays node i out at 10i + 0.4, -10i - 0.4 when the page asks for a layout and keeps
# the places it is given otherwise; like vis-network it leaves hidden nodes out of getPositions unless asked by ID, and
# never finishes laying out an empty graph.
browser() { HOME=$home XDG_CACHE_HOME=$cache "$@"; }
layout() { browser python3 -I -c 'import subprocess, sys; sys.exit(subprocess.run(sys.argv[1:], timeout=60).returncode)' node "$@" scripts/save-layout.mjs "$lay"; }
places() { python3 -I -c 'import json, sys; print(*("%s:%s,%s" % (n["id"], n.get("x"), n.get("y")) for n in json.load(open(sys.argv[1], encoding="utf-8"))["nodes"]))' "$lay/graph.json"; }
lay=$(mktemp -d "$TMP/XXXXXX"); cp "$site/code-graph.html" "$lay/"; echo '{"nodes":[],"links":[]}' > "$lay/graph.json"
# NODE_PATH cannot hide a Playwright in a node_modules folder here or above.
NODE_PATH="$lay" browser node -e 'require("playwright")' 2>/dev/null || { NODE_PATH="$lay" exits 1 layout; has "$out" "Playwright"; }
exits 2 node scripts/save-layout.mjs; has "$out" "usage"
if browser node -e 'require("playwright").chromium.launch().then(b => b.close(), () => process.exit(1))' 2>/dev/null; then
  python3 -I - "$lay" "$vis" <<'PY'
import re, sys
f = sys.argv[1] + "/code-graph.html"; page = open(f, encoding="utf-8").read()
stub = """<script>
window.vis = {
  DataSet: class { constructor(rows) { this.rows = new Map(rows.map(r => [r.id, r])); } get(id) { return this.rows.get(id); } update(rows) { for (const r of rows) Object.assign(this.rows.get(r.id), r); } },
  Network: class {
    constructor(el, { nodes }, { physics }) { this.rows = nodes.rows; vis.laidOut = !!physics; if (physics) [...this.rows.values()].forEach((n, i) => { n.x = 10 * i + 0.4; n.y = -10 * i - 0.4; }); }
    on() {} fit() {} setOptions() {}
    once(event, done) { if (this.rows.size) setTimeout(done); }
    getPositions(ids = [...this.rows.keys()].filter(id => !this.rows.get(id).hidden)) { return Object.fromEntries(ids.map(id => [id, { x: this.rows.get(id).x, y: this.rows.get(id).y }])); }
  },
};
</script>"""
page, n = re.subn(r'<script src="https://unpkg\.com/vis-network@%s/[^>]*></script>' % re.escape(sys.argv[2]), lambda m: stub, page)
assert n == 1, "the code graph's vis-network tag moved"
open(f, "w", encoding="utf-8").write(page)
PY
  graph() { printf '{"nodes":[{"id":"a","label":"é","community":0%s},{"id":"why","label":"w","community":0,"file_type":"rationale"%s},{"id":"b","label":"b","community":0%s}],"links":[{"source":"a","target":"b","relation":"calls"}],"hyperedges":[]}' "$1" "$2" "$3" > "$lay/graph.json"; }
  graph '' '' ''; ln "$lay/graph.json" "$TMP/linked.json"; cp "$lay/graph.json" "$TMP/before.json"
  layout || fail "save-layout.mjs failed on a small graph"
  [ "$(places)" = "a:0,0 why:10,-10 b:20,-20" ] || fail "save-layout.mjs did not save every dot's place, hidden notes included, in whole pixels: $(places)"
  python3 -I -c 'import json, sys; g = json.load(open(sys.argv[1], encoding="utf-8")); [n.pop(k) for n in g["nodes"] for k in "xy"]; sys.exit(g != json.load(open(sys.argv[2], encoding="utf-8")))' "$lay/graph.json" "$TMP/before.json" || fail "save-layout.mjs changed more than the places"
  # Written in place, a full disk would leave half a graph.json: the old file's other name must still hold the old bytes.
  cmp -s "$TMP/linked.json" "$TMP/before.json" || fail "save-layout.mjs writes into graph.json instead of replacing it whole"
  graph ',"x":7,"y":8' ',"x":5,"y":6' ',"x":-3,"y":4'; layout
  [ "$(places)" = "a:7,8 why:5,6 b:-3,4" ] || fail "the code graph does not use the places graph.json has, a note's included: $(places)"
  graph ',"x":7,"y":8' '' ''; layout
  [ "$(places)" = "a:0,0 why:10,-10 b:20,-20" ] || fail "the code graph does not lay out again when a visible dot has no place: $(places)"
  # Without every place in graph.json, a viewer waits for the layout on the first visit only, or on each if storage is blocked.
  graph ',"x":7,"y":8' '' ''
  browser node - "$lay" <<'JS' || fail "the code graph does not keep a viewer's own layout for the next visit, or needs storage to lay out"
const { chromium } = require('playwright'), path = require('path');
(async () => {
  const browser = await chromium.launch(), laidOut = [];
  for (const blocked of [false, true]) {
    const page = await browser.newPage();
    if (blocked) await page.addInitScript(() => Object.defineProperty(window, 'localStorage', { get() { throw new Error('blocked'); } }));
    await page.route('https://fonts.googleapis.com/**', r => r.abort());
    for (const f of ['code-graph.html', 'graph.json']) await page.route(`http://localhost/${f}`, r => r.fulfill({ path: path.resolve(process.argv[2], f) }));
    for (let visit = 0; visit < 2; visit++) {
      await page.goto('http://localhost/code-graph.html');
      await page.waitForFunction(() => /nodes$/.test(document.querySelector('#status').textContent));
      laidOut.push(await page.evaluate(() => vis.laidOut));
    }
  }
  await browser.close();
  process.exit(laidOut.join() === 'true,false,true,true' ? 0 : 1);
})();
JS
  echo '{"nodes":[],"links":[]}' > "$lay/graph.json"; layout || fail "the code graph never finishes on an empty graph"
  # A font server that never answers must not hold the step up: a stylesheet still loading holds back the page's scripts.
  cat > "$TMP/fonts.cjs" <<'JS'
const { chromium } = require("module").createRequire(process.argv[1])("playwright"), launch = chromium.launch;
chromium.launch = async () => {
  const browser = await launch.call(chromium), context = await browser.newContext();
  await context.route("https://fonts.googleapis.com/**", () => {});
  browser.newPage = () => context.newPage();
  return browser;
};
JS
  graph '' '' ''; layout -r "$TMP/fonts.cjs" || fail "save-layout.mjs waits for a font server that never answers"
  # A write that fails leaves graph.json as it was, and nothing beside it.
  echo 'require("fs").renameSync = () => { throw new Error("no space left"); }; require("module").syncBuiltinESMExports();' > "$TMP/full.cjs"
  graph '' '' ''; exits 1 layout -r "$TMP/full.cjs"; has "$out" "no space left"
  cmp -s "$TMP/before.json" "$lay/graph.json" || fail "save-layout.mjs changed graph.json in a write that failed"
  # A page that cannot draw (no vis-network) fails the step and leaves graph.json as it was.
  sed -i.bak 's/window\.vis = /window.gone = /' "$lay/code-graph.html" && rm "$lay/code-graph.html.bak"; graph '' '' ''
  exits 1 layout; cmp -s "$TMP/before.json" "$lay/graph.json" || fail "save-layout.mjs wrote graph.json though the page could not draw"
  [ "$(ls "$lay" | tr '\n' ' ')" = "code-graph.html graph.json " ] || fail "save-layout.mjs left a file behind: $(ls "$lay")"
  # Nor may a page stuck in a loop: the limit, cut to 3 s here, ends the step.
  sed -i.bak 's/window\.gone = /for (;;); &/' "$lay/code-graph.html" && rm "$lay/code-graph.html.bak"
  echo 'const wait = setTimeout; globalThis.setTimeout = (f, ms, ...rest) => wait(f, ms === 10 * 60 * 1000 ? 3000 : ms, ...rest);' > "$TMP/limit.cjs"
  exits 1 layout -r "$TMP/limit.cjs"; has "$out" "did not draw in"
else
  echo "NOTE: no Playwright browser here, so the saved layout was not tested"
fi
grep -qF '<input id="notes" type="checkbox">' "$site/code-graph.html" || fail "the code graph has no notes toggle, or it starts on"
for f in docs/repo-map.json repo-map.html REPO-MAP.md code-graph.html; do
  ! git ls-files --error-unmatch "$f" >/dev/null 2>&1 || fail "$f is still committed; repo-map.py builds the site"
done
! grep -q 'stop-hook' .claude/settings.json || fail "a Stop hook still asks for a republish"
python3 -I - "$site/map.html" "$site/map.json" <<'PY'
import glob, json, os, re, subprocess, sys
page = open(sys.argv[1], encoding="utf-8").read()
fails = []
if re.search(r"\{\{[A-Z_]+\}\}", page):
    fails.append("a template placeholder was left unfilled")
raw = re.search(r'<script id="repo-map-data" type="application/json">(.*?)</script>', page, re.S).group(1)
d = json.loads(raw)
# HTML's script-data states let "<!--" then "<script" keep the tag's own </script> from closing it (seen in Chromium 157).
if "<" in raw:
    fails.append("the map's inline data holds a raw <, which can end its script tag early (<!-- then <script)")
if json.load(open(sys.argv[2], encoding="utf-8")) != d:
    fails.append("map.json is not the data the detailed map shows")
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
if not {"README.md", "docs/settings.md", "hooks/hooks.json"} <= set(d["generated"]["outputs"]):
    fails.append("the map does not list the files sync-config.py writes")
same("tests", [t["name"] for t in d["tests"]], [os.path.basename(p) for p in glob.glob("tests/*.sh")])
fails += ["%s has no header comment, so the map says nothing about it" % e.get("script", e.get("name")) for e in d["hooks"] + d["tests"] if not e["about"]]
# The map's change rules are every row of AGENTS.md's table (a blank line inside it would end the table the map reads).
rules = open("AGENTS.md", encoding="utf-8").read().split("## When you change X", 1)[1].split("\n## ", 1)[0]
same("AGENTS.md change rules", [r["change"] for r in d["rules"]], re.findall(r"^\| (.+?) \| .+ \| .+ \|$", rules, re.M)[2:])
g = json.load(open("graphify-out/graph.json", encoding="utf-8"))
wp = [x["id"] for x in g["nodes"] if x.get("source_file") == "skills/writing-plans/SKILL.md"]
if any("node" not in e for e in d["skills"] + d["hooks"] + d["tests"]) or next(s for s in d["skills"] if s["name"] == "writing-plans")["node"] not in wp \
        or "code-graph.html#" not in page:
    fails.append("map entries do not link their code-graph node")
graph = open("orchestrator/src/graph.ts", encoding="utf-8").read()
same("orchestrator steps", d["orchestrator"]["nodes"], re.findall(r'\.addNode\("(\w+)"', graph))
fails += ["orchestrator step %s has no edge leaving it: graph.ts links the map did not read" % n for n in d["orchestrator"]["nodes"] if n not in {a for a, b in d["orchestrator"]["edges"]}]
# Each arrow out of a step with several exits says what takes it (a "// map:" comment in graph.ts); a label names a real arrow.
edges, labels = d["orchestrator"]["edges"], d["orchestrator"]["labels"]
fails += ["the map label %s names no arrow in graph.ts" % k for k in labels if k.split(">") not in [list(e) for e in edges]]
fails += ["the arrow %s>%s has no // map: label in graph.ts" % (a, b) for a, b in edges if sum(1 for e in edges if e[0] == a) > 1 and "%s>%s" % (a, b) not in labels]
fails += ["the map label %s has text the diagram cannot hold (; # %% { }), or a {setting} left unfilled: %r" % (k, v) for k, v in labels.items() if not re.fullmatch(r"[^;#%{}]+", v)]
fails += ["graph.ts line %r looks like a map label but is not \"// map: a>b=label\", so it is skipped" % l.strip() for l in graph.splitlines() if re.match(r"\s*//\s*map\s*:", l, re.I) and not re.match(r"\s*// map: \S", l)]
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
# Cloud sessions install graphify at session start, so they can query and refresh the graph.
grep -q 'CLAUDE_CODE_REMOTE.*uv tool install' .claude/settings.json || fail "no SessionStart hook installs graphify so cloud sessions can query and refresh the graph"
! git grep -nF -e '.agents/skills/graphify' -e '.claude/skills/graphify' -- ':!graphify-out' ':!docs/specs' ':!tests/test-repo-map.sh' || fail "something still names the vendored graphify skill"
# "// map:" comments: a quoted step name inside one is label text, never an arrow; a pair lacking "=", or one arrow
# labelled twice, stops the build with a message naming it.
err=$(python3 -I - 2>&1 <<'PY'
import importlib.util, sys
spec = importlib.util.spec_from_file_location("repo_map", "scripts/repo-map.py"); m = importlib.util.module_from_spec(spec); spec.loader.exec_module(m)
m.text = lambda rel: '.addNode("a", x)\n    .addNode("b", x)\n    .addNode("c", x)\n    .addConditionalEdges("a", (s) => (s.x ? "b" : "c"))\n    // map: a>b=back to "a" later; a>c=done\n    .addEdge("b", "c")\n'
if not (m.orchestrator({"orchestrator": {"prompts": {}}})["edges"] == [["b", "c"], ["a", "b"], ["a", "c"]]):
    sys.exit("a // map: comment's quoted step name became an arrow")
for bad in ("a>b", "a>b=x; a>b=y"):
    m.text = lambda rel: '.addNode("a", x)\n    .addNode("b", x)\n    // map: %s\n    .addEdge("a", "b")\n' % bad
    try:
        m.orchestrator({"orchestrator": {"prompts": {}}})
        stopped = None
    except SystemExit as e:
        stopped = str(e.code)
    if stopped is None or "a>b" not in stopped:
        sys.exit("a malformed // map: pair (%s) did not stop the build with a message naming it" % bad)
PY
) || fail "$err"
echo "repo map: the site builds from the sources"
