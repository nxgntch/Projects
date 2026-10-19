#!/usr/bin/env bash
# scripts/refresh-graph.py's checks, without graphify: a node of a re-read file that the extraction left out is caught
# before the merge, a link that disappeared counts as safe only when its pair is still linked or one end was removed,
# and a re-clustered group keeps the old name of the group whose members it mostly holds.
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
chunk_edges = [edge("doc_a", "new_fn", "/r/README.md"), edge("doc_a", "ghost", "/r/README.md")]
check(rg.dangling(chunk_edges, [{"id": "doc_a"}], old, [{"id": "new_fn"}], {"README.md"}) == ["ghost"],
      "a link to a node this run's code pass made was called dangling, or a link to nothing was missed")
node = lambda i, c, name: {"id": i, "label": i, "community": c, "community_name": name}
before = [node(i, 4, "Repo Map Build") for i in "abc"] + [node("x", 5, "Old Two"), node("y", 5, "Old Two")]
after = ([node(i, 9, "a") for i in "abcd"] + [node(i, 10, "e") for i in "efg"] + [node(i, 11, "Kept Name") for i in "hij"]
         + [node("x", 12, "x"), node("y", 12, "x")])
names, unnamed = rg.carry_names(before, after)
check(names.get(9) == "Repo Map Build", "a cluster holding most of an old one's members did not keep its name: %r" % names)
check(unnamed == [10], "only the new, auto-named cluster of 3+ nodes should need a name: %r" % unnamed)
check(12 not in names and 12 not in unnamed, "a cluster of 2 nodes was renamed or listed: %r %r" % (names, unnamed))
if fails:
    sys.exit("\n".join("FAIL: " + f for f in fails))
PY
echo "refresh-graph: checks pass"
