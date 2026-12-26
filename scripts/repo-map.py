#!/usr/bin/env python3
"""Build the repo map site from this repo's own sources.

  python3 scripts/repo-map.py <dir>    write <dir>/index.html (the overview), <dir>/map.html and its <dir>/map.json, <dir>/code-graph.html and <dir>/graph.json

Each section comes from one central file: config/config.json, the README's Layout and Skills
tables, hooks/contract.md, AGENTS.md, each hook's and test's header comment, each SKILL.md and
orchestrator/src/graph.ts. Nothing is typed into the page, so rebuilding it is all it takes to
bring it up to date. The code graph page loads graph.json, graphify-out/graph.json trimmed to the fields it reads (scripts/save-layout.mjs
then adds each dot's place); the
overview (atlas.html) loads map.json and graph.json. The site is published as a Claude artifact: index.html, with
map.html, map.json, code-graph.html and graph.json as its files;
tests/test-repo-map.sh checks the build still covers the whole repo.
"""
import html
import importlib.util
import json
import re
import subprocess
import sys
from pathlib import Path

# Loading sync-config.py must not leave a __pycache__ in the shipped scripts/ folder.
sys.dont_write_bytecode = True
ROOT = Path(__file__).resolve().parent.parent
TEMPLATE = Path(__file__).resolve().parent / "repo-map.html"
# The overview page, the site's index.html; it reads map.json and graph.json when it loads.
ATLAS = Path(__file__).resolve().parent / "atlas.html"
# The code graph page, copied beside the map.
CODE_GRAPH = Path(__file__).resolve().parent / "code-graph.html"
# The code graph page's data, published as graph.json beside it.
GRAPH = ROOT / "graphify-out" / "graph.json"


def page_graph(data):
    """graph.json with only the fields code-graph.html and the overview (atlas.html) read, so the published copy loads lighter."""
    keep = lambda d, keys: {k: d[k] for k in keys if k in d}
    out = {"nodes": [keep(n, ("id", "label", "community", "community_name", "source_file", "source_location", "file_type"))
                     for n in data["nodes"]],
           "links": [keep(l, ("source", "target", "relation", "confidence"))
                     for l in data["links"]],
           "hyperedges": [keep(h, ("id", "label", "nodes")) for h in data.get("hyperedges", [])]}
    if data.get("built_at_commit"):
        out["built_at_commit"] = data["built_at_commit"]
    return out


def text(rel):
    return (ROOT / rel).read_text(encoding="utf-8")


def git(*args):
    return subprocess.run(("git",) + args, cwd=str(ROOT), stdout=subprocess.PIPE, universal_newlines=True, check=True).stdout


def table(md, heading):
    """The cells of each body row of the first Markdown table after `heading`."""
    md = md.split(heading, 1)[1]
    rows = []
    for line in md.splitlines():
        if line.startswith("|"):
            cells = [c.strip() for c in line.strip().strip("|").split("|")]
            if not set("".join(cells)) <= set("-: "):
                rows.append(cells)
        elif rows:
            break
    return rows[1:]


def header(rel):
    """The comment block under a script's shebang, as one line."""
    lines = []
    for line in text(rel).splitlines()[1:]:
        if not line.startswith("#"):
            break
        lines.append(line.lstrip("#").strip())
    return re.sub(r"\s+", " ", " ".join(lines)).strip()


def frontmatter(md):
    """A SKILL.md's frontmatter keys, folded (`>`) values joined into one line."""
    out, key = {}, None
    for line in md.split("---", 2)[1].splitlines():
        m = re.match(r"^([a-z_-]+):\s*(.*)$", line)
        if m:
            key, value = m.group(1), m.group(2).strip()
            # A double-quoted value uses JSON-style escapes (\"), so decode it as one.
            out[key] = "" if value in (">", "|", ">-", "|-") else json.loads(value) if value[:1] == '"' else value
        elif key and line.strip():
            out[key] = (out[key] + " " + line.strip()).strip()
    return out


def script(name):
    """A sibling script as a module (its dashed file name cannot be imported)."""
    spec = importlib.util.spec_from_file_location(name.replace("-", "_"), str(ROOT / "scripts" / (name + ".py")))
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


def integrity(page, digests):
    """The page with each {{INTEGRITY:<name>}} set to config's hash for that CDN script."""
    for name, digest in digests.items():
        page = page.replace("{{INTEGRITY:%s}}" % name, digest)
    return page


def graph_nodes(g):
    """Each file's main node in the code graph (refresh-graph.py's choice), so map entries can open it."""
    return script("refresh-graph").file_mains(g["nodes"], g["links"])


def orchestrator(cfg):
    """Steps and links of the LangGraph graph, read from graph.ts, with what takes each arrow from its "// map: a>b=label"
    comment ({setting} filled from the orchestrator config); each step's prompt files from the config."""
    src = text("orchestrator/src/graph.ts")
    nodes = re.findall(r'\.addNode\("(\w+)"', src)
    edges = [[a.strip('"'), b.strip('"')] for a, b in re.findall(r'\.addEdge\((\w+|"\w+"), (\w+|"\w+")\)', src)]
    for m in re.finditer(r'\.addNode\("(\w+)".*\{ ends: \[([^\]]*)\] \}\)', src):
        edges += [[m.group(1), t] for t in re.findall(r'"(\w+)"', m.group(2))]
    for chunk in src.split(".addConditionalEdges(")[1:]:
        # Comment lines ("// map:" labels) are text, so a quoted step name in one is no arrow.
        code = "\n".join(l for l in chunk.split("\n    .add", 1)[0].split("\n") if not l.lstrip().startswith("//"))
        names = re.findall(r'"(\w+)"', code)
        edges += [[names[0], t] for t in names[1:] if t in nodes]
    unique = []
    for e in edges:
        if e not in unique:
            unique.append(e)
    labels = {}
    for line in re.findall(r"^\s*// map: (.*)$", src, re.M):
        for pair in line.split("; "):
            key, eq, label = pair.partition("=")
            if not eq or key.strip() in labels:
                sys.exit('graph.ts: the // map: pair "%s" needs the form a>b=label, once per arrow' % pair)
            labels[key.strip()] = re.sub(r"\{(\w+)\}", lambda m: str(cfg["orchestrator"].get(m.group(1), m.group(0))), label.strip())
    return {"nodes": nodes, "edges": unique, "labels": labels, "prompts": cfg["orchestrator"]["prompts"]}


def mermaid(graph):
    """The orchestrator as a state diagram, each step named in words (writePlan: "write plan")."""
    words = lambda n: re.sub(r"([A-Z])", r" \1", n).lower()
    end = lambda n: "[*]" if n in ("START", "END") else n
    return "\n".join(["stateDiagram-v2", "  direction LR"]
                     + ['  state "%s" as %s' % (words(n), n) for n in graph["nodes"] if words(n) != n]
                     + ["  %s --> %s" % (end(a), end(b)) + (" : " + graph["labels"]["%s>%s" % (a, b)] if "%s>%s" % (a, b) in graph["labels"] else "")
                        for a, b in graph["edges"]])


def files():
    """Tracked and new (unstaged, not ignored) files; -z keeps names with spaces or accents whole."""
    return [f for f in git("ls-files", "-z", "--cached", "--others", "--exclude-standard").split("\0") if f]


def data(sync, cfg, graph):
    # New files count before they are staged, so a map built before `git add` matches the commit that adds them.
    tracked = files()
    readme = text("README.md")
    node = graph_nodes(graph)

    folders = []
    for cell, what in table(readme, "## Layout"):
        paths = re.findall(r"`([^`]+)`", cell)
        count = sum(1 for t in tracked for p in paths if (t.startswith(p) if p.endswith("/") else t == p))
        folders.append({"paths": paths, "what": what, "files": count})
    root_files = [t for t in tracked if "/" not in t]
    folders.append({"paths": root_files, "what": "Files at the repo root", "files": len(root_files)})

    use = {re.search(r"\[([^\]]+)\]", name).group(1): line for name, line in table(readme, "## Skills")}
    skills = []
    for path in sorted(ROOT.glob("skills/*/SKILL.md")):
        md = path.read_text(encoding="utf-8")
        name = path.parent.name
        prefix = "skills/%s/" % name
        skills.append({
            "name": name,
            "use": use.get(name, ""),
            "description": frontmatter(md).get("description", ""),
            "lines": md.count("\n"),
            "node": node.get(prefix + "SKILL.md", ""),
            "files": [t[len(prefix):] for t in tracked if t.startswith(prefix) and t != prefix + "SKILL.md"],
        })
    order = list(use)
    skills.sort(key=lambda s: order.index(s["name"]) if s["name"] in order else len(order))

    hooks = []
    for row in cfg["hooks"]:
        script = row["run"].split()[0]
        hooks.append({"event": row["event"], "matcher": row.get("matcher", ""), "script": script,
                      "run": row["run"], "about": header("hooks/" + script), "node": node.get("hooks/" + script, "")})

    settings = [{"name": k, "does": v, "script": ""} for k, v in cfg["settings"]["hooks"].items()]
    settings += [{"name": k, "does": v["does"], "script": v["script"]} for k, v in cfg["settings"]["scripts"].items()]
    commit, date = git("log", "-1", "--format=%h %cs").split()
    return {
        "plugin": {k: cfg["plugin"][k] for k in ("displayName", "version", "repo", "description")},
        "built": {"commit": commit, "date": date},
        "counts": {"files": len(tracked)},
        "folders": folders,
        "workflow": [{"stage": s, "skill": k, "output": o} for s, k, o in table(text("hooks/contract.md"), "## Default workflow")],
        "skills": skills,
        "hooks": hooks,
        "generated": {"sources": [t for t in tracked if t.startswith("config/")], "outputs": sorted(sync.render(cfg))},
        "orchestrator": orchestrator(cfg),
        "tests": [{"name": p.name, "about": header(str(p.relative_to(ROOT))), "node": node.get("tests/" + p.name, "")}
                  for p in sorted(ROOT.glob("tests/*.sh"))],
        "rules": [{"change": c, "update": u, "checked": k} for c, u, k in table(text("AGENTS.md"), "## When you change X")],
        "settings": settings,
    }


def main(argv):
    if len(argv) != 1 or argv[0].startswith("-"):
        print(__doc__.strip(), file=sys.stderr)
        return 2
    out = Path(argv[0])
    out.mkdir(parents=True, exist_ok=True)
    sync = script("sync-config")
    cfg = sync.load()
    graph = json.loads(GRAPH.read_text(encoding="utf-8"))
    d = data(sync, cfg, graph)
    page = TEMPLATE.read_text(encoding="utf-8")
    page = page.replace("{{TITLE}}", html.escape("%s Detailed Map" % d["plugin"]["displayName"]))
    page = page.replace("{{MERMAID}}", html.escape(mermaid(d["orchestrator"]), quote=False))
    page = page.replace("{{DATA}}", json.dumps(d, ensure_ascii=False).replace("<", "\\u003c"))
    (out / "map.html").write_text(integrity(page, cfg["integrity"]), encoding="utf-8")
    (out / "map.json").write_text(json.dumps(d, ensure_ascii=False), encoding="utf-8")
    (out / "index.html").write_text(ATLAS.read_text(encoding="utf-8").replace(
        "{{TITLE}}", html.escape("%s Repo Map" % d["plugin"]["displayName"])), encoding="utf-8")
    (out / "code-graph.html").write_text(integrity(CODE_GRAPH.read_text(encoding="utf-8").replace(
        "{{TITLE}}", html.escape("%s Code Graph" % d["plugin"]["displayName"])).replace("{{BUILT}}", html.escape(
        "%s v%s at %s (%s)" % (d["plugin"]["repo"], d["plugin"]["version"], d["built"]["commit"], d["built"]["date"]))),
        cfg["integrity"]), encoding="utf-8")
    (out / "graph.json").write_text(json.dumps(page_graph(graph), ensure_ascii=False,
                                               separators=(",", ":")), encoding="utf-8")
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
