#!/usr/bin/env bash
# scripts/refresh-graph.py's checks, without graphify: a node of a re-read file that the extraction left out is caught
# before the merge, and a link that disappeared counts as safe only when its pair is still linked or one end was removed.
set -e
cd "$(dirname "$0")/.."
python3 -I - <<'PY'
import importlib.util, sys
spec = importlib.util.spec_from_file_location("refresh_graph", "scripts/refresh-graph.py")
rg = importlib.util.module_from_spec(spec)
spec.loader.exec_module(rg)
fails = []
def check(ok, msg):
    if not ok:
        fails.append(msg)

old = [{"id": "a", "source_file": "README.md"}, {"id": "b", "source_file": "README.md"}, {"id": "c", "source_file": "x.py"}]
check([n["id"] for n in rg.missing_nodes(old, [{"id": "a"}], {"README.md"})] == ["b"],
      "missing_nodes did not report b, the README.md node the chunk left out")

edge = lambda s, t, f: {"source": s, "target": t, "relation": "references", "source_file": f}
old_edges = [edge("x", "y", "spec.md"), edge("x", "z", "spec.md"), edge("x", "w", "spec.md"), edge("a", "y", "README.md")]
new_edges = [edge("y", "x", "AGENTS.md")]
lost = {(s, t): status for f, s, t, r, status in rg.lost_links(old_edges, new_edges, {"x", "y", "z"}, {"README.md"})}
check(lost.get(("x", "y")) == "still linked", "a pair now linked from another file was not 'still linked': %r" % lost)
check(lost.get(("x", "z")) == "lost", "a pair linked nowhere with both ends present was not 'lost': %r" % lost)
check(lost.get(("x", "w")) == "endpoint removed", "a link to a removed node was not 'endpoint removed': %r" % lost)
check(("a", "y") not in lost, "a link from a re-read file was reported: %r" % lost)
if fails:
    sys.exit("\n".join("FAIL: " + f for f in fails))
PY
echo "refresh-graph: checks pass"
