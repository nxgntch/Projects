"""Prints "<file> links <target>" for each relative link in a tracked living doc that names no tracked file or folder.
Usage: md-links.py <specs folder>, from the repo root; dated specs in that folder are records and are skipped.
tests/test-drift.sh runs it on the repo, tests/test-dated-specs.sh on its own fixture."""
import os, posixpath, re, subprocess, sys
files = [f for f in subprocess.check_output(["git", "ls-files", "-z"]).decode("utf-8").split("\0") if f]
known = set(files) | {"."}
for f in files:
    d = posixpath.dirname(f)   # posixpath: git's paths have / on Windows too, where os.path would answer with a backslash
    while d:
        known.add(d)
        d = posixpath.dirname(d)
dated = re.compile(re.escape(sys.argv[1]) + r"/\d")
for f in files:
    if not f.endswith(".md") or dated.match(f) or not os.path.isfile(f):
        continue
    # Code is not a link: fenced blocks (``` or ~~~, indented or on a list item too, closed by the same character at least as long) and inline spans go first.
    text = re.sub(r"`[^`\n]*`", "", re.sub(r"(?ms)^[ \t]*(?:(?:[-*+]|\d+[.)])[ \t]+)?((`|~)\2\2+)[^`\n]*$.*?^[ \t]*\1\2*[ \t]*$", "", open(f, encoding="utf-8").read()))
    for target in re.findall(r'\]\(([^)\s]+)(?:\s+"[^"]*")?\)', text) + re.findall(r"(?m)^[ \t]{0,3}\[(?!\^)[^\]]+\]:[ \t]*(\S+)", text):
        path = target.split("#")[0]
        if path and not re.match(r"[a-z][a-z0-9+.-]*:", path) and not path.startswith("/") and \
                posixpath.normpath(posixpath.join(posixpath.dirname(f), path)) not in known:
            print(f + " links " + target)
