#!/usr/bin/env python3
"""Build the repo map page from this repo's own sources.

  python3 scripts/repo-map.py <out.html>       write the page
  python3 scripts/repo-map.py <out.md>         write the same map as Markdown, which GitHub renders in the repo
  python3 scripts/repo-map.py --build          rebuild the committed copies: repo-map.html, REPO-MAP.md and code-graph.html
  python3 scripts/repo-map.py --fingerprint    print the hash that changes whenever the page would
  python3 scripts/repo-map.py --record         after publishing: store that hash in docs/repo-map.json
  python3 scripts/repo-map.py --stop-hook      Claude Code Stop hook: ask once per change for a republish

Each section comes from one central file: config/config.json, the README's Layout and Skills
tables, hooks/contract.md, AGENTS.md, each hook's and test's header comment, each SKILL.md and
orchestrator/src/graph.ts. Nothing is typed into the page, so rebuilding it is all it takes to
bring it up to date. repo-map.html at the repo root is the committed build; tests/test-repo-map.sh checks
it is current and that the build still covers the whole repo.
"""
import hashlib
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
# The code graph page, which --build writes beside the map with the map's URL filled in.
CODE_GRAPH = Path(__file__).resolve().parent / "code-graph.html"
# Where the map and the code graph are published and the fingerprint of the versions there.
PUBLISHED = ROOT / "docs" / "repo-map.json"
# The code graph page's data; its page is published from graph.json beside it.
GRAPH = ROOT / "graphify-out" / "graph.json"
# The committed copies --build writes at the repo root.
BUILT = ("repo-map.html", "REPO-MAP.md", "code-graph.html")


def text(rel):
    return (ROOT / rel).read_text(encoding="utf-8")


def git(*args):
    return subprocess.run(("git",) + args, cwd=str(ROOT), stdout=subprocess.PIPE, universal_newlines=True, check=True).stdout


def table(md, heading=None):
    """The cells of each body row of the first Markdown table after `heading`."""
    if heading:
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


def sync_config():
    spec = importlib.util.spec_from_file_location("sync_config", str(ROOT / "scripts" / "sync-config.py"))
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


def orchestrator(cfg):
    """Steps and links of the LangGraph graph, read from graph.ts; each step's prompt files from the config."""
    src = text("orchestrator/src/graph.ts")
    nodes = re.findall(r'\.addNode\("(\w+)"', src)
    edges = [[a.strip('"'), b.strip('"')] for a, b in re.findall(r'\.addEdge\((\w+|"\w+"), (\w+|"\w+")\)', src)]
    for m in re.finditer(r'\.addNode\("(\w+)".*\{ ends: \[([^\]]*)\] \}\)', src):
        edges += [[m.group(1), t] for t in re.findall(r'"(\w+)"', m.group(2))]
    for chunk in src.split(".addConditionalEdges(")[1:]:
        names = re.findall(r'"(\w+)"', chunk.split("\n    .add", 1)[0])
        edges += [[names[0], t] for t in names[1:] if t in nodes]
    unique = []
    for e in edges:
        if e not in unique:
            unique.append(e)
    return {"nodes": nodes, "edges": unique, "prompts": cfg["orchestrator"]["prompts"]}


def mermaid(graph):
    shape = {"START": 'START(("start"))', "END": 'END(("end"))'}
    return "\n".join(["flowchart LR"] + ["  %s --> %s" % (shape.get(a, a), shape.get(b, b)) for a, b in graph["edges"]])


def files():
    """Tracked and new (unstaged, not ignored) files; -z keeps names with spaces or accents whole."""
    return [f for f in git("ls-files", "-z", "--cached", "--others", "--exclude-standard").split("\0") if f]


def data():
    sync = sync_config()
    cfg = sync.load()
    # New files count before they are staged, so a map built before `git add` matches the commit that adds them.
    tracked = files()
    readme = text("README.md")
    published = json.loads(PUBLISHED.read_text(encoding="utf-8"))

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
            "files": [t[len(prefix):] for t in tracked if t.startswith(prefix) and t != prefix + "SKILL.md"],
        })
    order = list(use)
    skills.sort(key=lambda s: order.index(s["name"]) if s["name"] in order else len(order))

    hooks = []
    for row in cfg["hooks"]:
        script = row["run"].split()[0]
        hooks.append({"event": row["event"], "matcher": row.get("matcher", ""), "script": script,
                      "run": row["run"], "about": header("hooks/" + script)})

    settings = [{"name": k, "does": v, "script": ""} for k, v in cfg["settings"]["hooks"].items()]
    settings += [{"name": k, "does": v["does"], "script": v["script"]} for k, v in cfg["settings"]["scripts"].items()]
    commit, date = git("log", "-1", "--format=%h %cs").split()
    branch = git("rev-parse", "--abbrev-ref", "HEAD").strip()
    return {
        "plugin": {k: cfg["plugin"][k] for k in ("displayName", "version", "repo", "description")},
        "built": {"commit": commit, "date": date, "branch": branch},
        "counts": {"files": len(tracked)},
        "links": {"repoMap": published["url"], "codeGraph": published["codeGraphUrl"]},
        "folders": folders,
        "workflow": [{"stage": s, "skill": k, "output": o} for s, k, o in table(text("hooks/contract.md"), "## Default workflow")],
        "skills": skills,
        "hooks": hooks,
        "generated": {"sources": [t for t in tracked if t.startswith("config/")], "outputs": sorted(sync.render(sync.load()))},
        "orchestrator": orchestrator(cfg),
        "tests": [{"name": p.name, "about": header(str(p.relative_to(ROOT)))} for p in sorted(ROOT.glob("tests/*.sh"))],
        "rules": [{"change": c, "update": u, "checked": k} for c, u, k in table(text("AGENTS.md"), "## When you change X")],
        "settings": settings,
    }


def markdown(d):
    """The map as GitHub-flavoured Markdown: the page's sections as tables, the orchestrator as a mermaid block."""
    cell = lambda v: str(v).replace("|", "\\|")
    def rows(head, body):
        return ["| %s |" % " | ".join(head), "|" + " --- |" * len(head)] + ["| %s |" % " | ".join(cell(v) for v in r) for r in body]
    p = d["plugin"]
    out = ["# %s Repo Map" % p["displayName"], "", p["description"], "",
           "%s tracked files · %s skills · %s hooks wired · %s test scripts · v%s. The interactive version is this repo's "
           "GitHub Pages site; `repo-map.html` is the same page." % (d["counts"]["files"], len(d["skills"]), len(d["hooks"]), len(d["tests"]), p["version"]),
           "", "## Top-level folders", ""]
    out += rows(["Folder", "Files", "What"], [[", ".join("`%s`" % x for x in f["paths"]), f["files"], f["what"]] for f in d["folders"]])
    out += ["", "## The workflow a session follows", ""] + rows(["Stage", "Skill", "Output"], [[w["stage"], w["skill"], w["output"]] for w in d["workflow"]])
    out += ["", "## Skills", ""] + rows(["Skill", "Use", "Lines", "Supporting files"], [["`%s`" % s["name"], s["use"] or s["description"], s["lines"], len(s["files"])] for s in d["skills"]])
    out += ["", "## Hooks", ""] + rows(["Event", "Runs", "On", "What it does"], [[h["event"], "`%s`" % h["run"], h["matcher"], h["about"]] for h in d["hooks"]])
    out += ["", "## One config folder writes the rest", "", "Edit %s, then run `python3 scripts/sync-config.py`; it writes %s." % (
        ", ".join("`%s`" % x for x in d["generated"]["sources"]), ", ".join("`%s`" % x for x in d["generated"]["outputs"]))]
    out += ["", "## Standalone orchestrator", "", "```mermaid", mermaid(d["orchestrator"]), "```", ""]
    out += rows(["Step", "Prompt files"], [[k, ", ".join("`%s`" % f for f in v)] for k, v in d["orchestrator"]["prompts"].items()])
    out += ["", "## Tests", ""] + rows(["Test", "Checks that"], [["`%s`" % t["name"], t["about"]] for t in d["tests"]])
    out += ["", "## When you change X, also update Y", ""] + rows(["You change", "Also update", "Checked by"], [[r["change"], r["update"], r["checked"]] for r in d["rules"]])
    out += ["", "## Settings", ""] + rows(["Variable", "What it does"], [["`%s`" % x["name"], x["does"] + (" (read by `%s`)" % x["script"] if x["script"] else "")] for x in d["settings"]])
    out += ["", "Code graph: %s" % d["links"]["codeGraph"]]
    out += ["", "---", "", "Built by `scripts/repo-map.py` from the repo's own files, fingerprint `%s`; do not edit by hand." % d["fingerprint"], ""]
    return "\n".join(out)


def graph_inputs():
    """A hash of every file the code graph reads: tracked and new files, less graphify's output and what
    .graphifyignore lists (the map's built copies and the published record), so a code-only change counts but
    rebuilding and recording never do."""
    ignore = ROOT / ".graphifyignore"
    skip = {l.strip().lstrip("/") for l in (ignore.read_text(encoding="utf-8").splitlines() if ignore.exists() else []) if l.strip() and not l.startswith("#")}
    out = str(GRAPH.parent.relative_to(ROOT)) + "/"
    h = hashlib.sha256()
    for f in sorted(files()):
        if f not in skip and not f.startswith(out):
            p = ROOT / f
            h.update(f.encode("utf-8") + b"\0" + (p.read_bytes() if p.is_file() else b"") + b"\0")
    return h.hexdigest()


def fingerprint(d, template):
    """Changes when the page would (the template and every value on it except when it was built), the code
    graph's data does, or any file the graph reads does, so the two pages are always republished together."""
    shown = {k: v for k, v in d.items() if k != "built"}
    graph = GRAPH.read_bytes() if GRAPH.exists() else b""
    return hashlib.sha256((template + json.dumps(shown, sort_keys=True) + graph_inputs()).encode("utf-8") + graph).hexdigest()[:16]


def stop_hook(current):
    """Ask the session to republish when the map's sources changed since the last publish, once per change."""
    if json.load(sys.stdin).get("stop_hook_active"):
        return 0
    # A plan run (its workspace lives until the run finishes) refreshes and republishes once, at its end.
    if any((ROOT / sync_config().load()["paths"]["sdd"]).glob("*/progress.md")):
        return 0
    published = json.loads(PUBLISHED.read_text(encoding="utf-8"))
    note = Path(git("rev-parse", "--git-path", "repo-map-notified").strip())
    note = note if note.is_absolute() else ROOT / note
    if current in (published["fingerprint"], note.read_text().strip() if note.exists() else None):
        return 0
    note.write_text(current + "\n")
    print(json.dumps({"decision": "block", "reason": (
        "The repo map's or the code graph's sources changed since they were last published. Run "
        "`$(cat graphify-out/.graphify_python) scripts/refresh-graph.py prepare` (the `/graphify --update` run as one "
        "script; it calls no model when only code changed); when it prints an extraction prompt, give it to one agent, "
        "then run `refresh-graph.py finish --tokens <its token count>`, which also runs "
        "`python3 scripts/repo-map.py --build`. Then publish both with the Artifact tool (read each artifact first "
        "if this session has not): repo-map.html to %s, and code-graph.html to %s with graphify-out/graph.json as "
        "its file graph.json. Then run `python3 scripts/repo-map.py --record` and commit repo-map.html, REPO-MAP.md, "
        "code-graph.html, docs/repo-map.json and the tracked graphify-out files with the change."
        % (published["url"], published["codeGraphUrl"]))}))
    return 0


def code_graph(d):
    """The code graph page, linking back to the published repo map."""
    return CODE_GRAPH.read_text(encoding="utf-8").replace("{{REPO_MAP_URL}}", html.escape(d["links"]["repoMap"]))


def main(argv):
    if argv == ["--build"]:
        return max(main([str(ROOT / name)]) for name in BUILT)
    if len(argv) != 1 or (argv[0].startswith("-") and argv[0] not in ("--fingerprint", "--record", "--stop-hook", "--build")):
        print(__doc__.strip(), file=sys.stderr)
        return 2
    if argv[0] == "--stop-hook":
        try:
            d = data()
            return stop_hook(fingerprint(d, TEMPLATE.read_text(encoding="utf-8") + CODE_GRAPH.read_text(encoding="utf-8")))
        except Exception:  # a hook must never stop a session
            return 0
    d = data()
    page = TEMPLATE.read_text(encoding="utf-8")
    d["fingerprint"] = fingerprint(d, page + CODE_GRAPH.read_text(encoding="utf-8"))
    if argv[0] == "--fingerprint":
        print(d["fingerprint"])
        return 0
    if argv[0] == "--record":
        published = json.loads(PUBLISHED.read_text(encoding="utf-8"))
        published["fingerprint"] = d["fingerprint"]
        PUBLISHED.write_text(json.dumps(published, indent=2) + "\n", encoding="utf-8")
        return 0
    if Path(argv[0]).name == "code-graph.html":
        Path(argv[0]).write_text(code_graph(d), encoding="utf-8")
        return 0
    if argv[0].endswith(".md"):
        Path(argv[0]).write_text(markdown(d), encoding="utf-8")
        return 0
    page = page.replace("{{TITLE}}", html.escape("%s Repo Map" % d["plugin"]["displayName"]))
    page = page.replace("{{MERMAID}}", html.escape(mermaid(d["orchestrator"]), quote=False))
    page = page.replace("{{DATA}}", json.dumps(d, ensure_ascii=False).replace("</", "<\\/"))
    Path(argv[0]).write_text(page, encoding="utf-8")
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
