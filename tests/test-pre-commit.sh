#!/usr/bin/env bash
# .githooks/pre-commit runs, side by side, checks.preCommit's always tests plus each test naming a staged file or listed
# for its byPrefix folder (a runAllFor path selects every test; never tests never run), stops the commit on a failure and
# notes a working tree that differs from the index; it runs scripts/sync-config.py --bump first and commits what that stages (a config/config.json only the raise staged selects no extra tests), with a refresh of a code graph that was current. The SessionStart command in .claude/settings.json turns the hooks on, never over a hooks path already set.
. "$(dirname "$0")/lib.bash"
hook=$(python3 -I -c 'import json; print(next(h["command"] for e in json.load(open(".claude/settings.json"))["hooks"]["SessionStart"] for h in e["hooks"] if "core.hooksPath" in h["command"]))')
mkdir -p "$TMP/repo/tests" "$TMP/repo/config" "$TMP/repo/src"; cd "$TMP/repo"; git init -q
printf '{"checks": {"preCommit": {"always": ["tests/test-always.sh"], "never": ["tests/test-never.sh"], "runAllFor": ["tests/lib.bash"], "byPrefix": {"lib/": ["tests/test-other.sh"]}}}}\n' > config/config.json
for t in always names-a other never; do printf 'touch "$TMP/ran-%s"\n' "$t" > "tests/test-$t.sh"; done
echo '# src/my a.sh' >> tests/test-names-a.sh; echo '# src/my a.sh' >> tests/test-never.sh
echo x > tests/lib.bash; git add -A; git commit -qm base --no-verify; export TMP
ran() { [ -e "$TMP/ran-$1" ]; }
run() { rm -f "$TMP"/ran-*; out=$(bash "$ROOT/.githooks/pre-commit" 2>&1) || fail "pre-commit failed: $out"; }
run; ran always && fail "ran a test with nothing staged"
echo 1 > "src/my a.sh"; git add -A; run
ran always && ran names-a || fail "skipped a selected test: $out"; ran other && fail "ran an unrelated test"; ran never && fail "ran a never test"
git commit -qm a --no-verify; mkdir lib; echo 1 > lib/x.ts; git add -A; run
ran other || fail "a byPrefix path did not select its test"; git commit -qm lib --no-verify; git rm -q "src/my a.sh"; run
ran names-a || fail "a deletion skipped the test naming the file"; git commit -qm rm --no-verify
echo y > tests/lib.bash; git add -A; run
ran other || fail "a runAllFor path did not select every test"; ran never && fail "ran a never test"
echo 'echo broken; exit 1' >> tests/test-other.sh; git add -A
exits 1 bash "$ROOT/.githooks/pre-commit"; has "$out" broken; has "$out" "tests/test-other.sh failed; commit stopped."
git commit -qm b --no-verify; echo 'exit 0' > tests/test-other.sh; git add -A; echo z > tests/lib.bash; run
has "$out" "the checks ran on the working tree"
# A rename runs the tests naming the old path; a broken config stops the commit instead of skipping every check.
mkdir -p src; echo 1 > "src/my a.sh"; git add -A; git commit -qm back --no-verify; git mv "src/my a.sh" src/b.sh; run
ran names-a || fail "a rename skipped the test naming the old path"; git commit -qm mv --no-verify
cp config/config.json good.json; echo '{' > config/config.json; git add -A
exits 1 bash "$ROOT/.githooks/pre-commit"; mv good.json config/config.json; git add -A
# Through git: commit -a hands the hook an absolute GIT_INDEX_FILE, which a test's own temp repo must not inherit.
printf 'cd "$(mktemp -d)" && git init -q && git commit -q --allow-empty -m inner\n' > tests/test-inner.sh
git add -A; git commit -qm inner --no-verify; git config core.hooksPath "$ROOT/.githooks"
echo "# 2" >> tests/test-inner.sh; out=$(git commit -qam outer 2>&1) || fail "commit -a failed through the hook: $out"
git fsck --no-dangling 2>&1 | grep -q . && fail "the hook's tests wrote into the repo's index"; git config --unset core.hooksPath
# A commit runs scripts/sync-config.py --bump first, so the version it raises and the files it stages go in with it.
mkdir -p scripts; printf 'import subprocess, sys\nassert sys.argv[1:] == ["--bump"]\nopen("bumped", "w").write("1")\nsubprocess.run(["git", "add", "bumped"])\n' > scripts/sync-config.py
echo 2 > src/b.sh; git add -A; run
git diff --cached --name-only | grep -qx bumped || fail "pre-commit did not run sync-config.py --bump or dropped what it staged: $out"
git commit -qm bump --no-verify
# The raise stages config/config.json, a runAllFor path: only a config change the commit itself stages runs every test.
sed 's/"runAllFor": \[/"runAllFor": ["config\/config.json", /' config/config.json > c.json && mv c.json config/config.json; git add -A; git commit -qm all --no-verify
printf 'import subprocess\nopen("config/config.json", "a").write("\\n")\nsubprocess.run(["git", "add", "config/config.json"])\n' > scripts/sync-config.py
git add -A; git commit -qm raise --no-verify; echo 6 > src/b.sh; git add -A; run
ran names-a && fail "the version raise alone ran every test: $out"; git commit -qm one --no-verify
# Nor do the files the raise writes select the tests that name them; the commit's own files still do.
echo '# config.json' >> tests/test-names-a.sh; echo '# src/b.sh' >> tests/test-inner.sh; echo 'touch "$TMP/ran-inner"' >> tests/test-inner.sh; git add -A; git commit -qm names --no-verify
echo 7 > src/b.sh; git add -A; run; ran inner || fail "the commit's own file selected no test: $out"
ran names-a && fail "a file only the raise staged selected a test that names it: $out"; git commit -qm two --no-verify
echo ' ' >> config/config.json; git add -A; run; ran names-a || fail "a staged config change did not run every test"
git commit -qm cfg --no-verify; git checkout -q HEAD~6 -- scripts/sync-config.py; git commit -qm restore --no-verify
# A failed check leaves the raise staged: the retry still picks only the commit's own files; an edit beside the version counts.
python3 -I -c 'import json; p = "config/config.json"; c = json.load(open(p)); c["version"] = "1.0.0"; json.dump(c, open(p, "w"), indent=1)'
printf 'import subprocess\np = "config/config.json"; s = open(p).read().replace(chr(34) + "1.0.0" + chr(34), chr(34) + "1.0.1" + chr(34)); open(p, "w").write(s)\nsubprocess.run(["git", "add", p])\n' > scripts/sync-config.py
git add -A; git commit -qm retry --no-verify; echo 8 > src/b.sh; git add -A; echo 'exit 1' >> tests/test-always.sh; exits 1 bash "$ROOT/.githooks/pre-commit"
git diff --cached --name-only | grep -qx config/config.json || fail "the raise is not staged: the retry below proves nothing"
git checkout -q tests/test-always.sh; run; { ran inner && ! ran names-a; } || ! git diff -I x --numstat >/dev/null 2>&1 || fail "a retry after a failed check ran the tests the raise alone names: $out"
sed 's/"always"/"extra": 1, "always"/' config/config.json > c.json && mv c.json config/config.json; git add -A; run; ran names-a || fail "a config edit staged beside the raise did not run every test"
git commit -qm retried --no-verify; sed 's/"1.0.1"/"1.0.2"/' config/config.json > c.json && mv c.json config/config.json; git add -A; run; ran always || fail "a commit of the version alone ran no check"
git commit -qm version --no-verify
# Only the raise's own line in the files it writes is skipped: a line that holds more, or a version line in another file, counts.
sed 's/"version": "1.0.2"/&, "more": 1/' config/config.json > c.json && mv c.json config/config.json; git add -A; run; ran names-a || fail "an edit on the version line itself did not run every test"
git commit -qm more --no-verify; echo ' "version": "1.0",' >> src/b.sh; git add -A; run; ran inner || fail "a version line in another file selected no test: $out"
git commit -qm elsewhere --no-verify
# A raise rewrites graphed config files: a graph current before it is refreshed (no model step) and staged with it; a
# graph already stale stays for the refresh after the merge.
printf 'print("raised plugin.version to 1.0.1")\n' > scripts/sync-config.py
printf 'import os, sys\nif sys.argv[1] == "status": sys.exit(int(os.environ.get("STALE", "0")) or os.path.exists(".stops"))\nos.makedirs("graphify-out", exist_ok=True)\nopen("graphify-out/graph.json", "a").write("refreshed\\n")\nif os.environ.get("STOPS"): open(".stops", "w")\n' > scripts/refresh-graph.py
echo 3 > src/b.sh; git add -A; run
git diff --cached --name-only | grep -qx graphify-out/graph.json || fail "pre-commit did not refresh and stage the graph a version raise made stale: $out"
git commit -qm graph --no-verify; echo 4 > src/b.sh; git add -A; export STALE=1; run; unset STALE
! git diff --cached --name-only | grep -qx graphify-out/graph.json || fail "pre-commit refreshed a graph that was stale before the raise"
git commit -qm stale --no-verify
# A refresh that stops for a model step (prepare exits 0, the graph is still stale) is not staged, and the hook says so.
echo 5 > src/b.sh; git add -A; export STOPS=1; run; unset STOPS; rm -f .stops
! git diff --cached --name-only | grep -qx graphify-out/graph.json || fail "pre-commit staged a graph its refresh left stale"
has "$out" "refresh the code graph by hand"
git commit -qm stops --no-verify; rm scripts/refresh-graph.py
# run_tests keeps its own variables: the caller's t survives.
t=keep; . "$ROOT/.githooks/run-tests.sh"; run_tests x y tests/test-always.sh; [ "$t" = keep ] || fail "run_tests overwrote the caller's t"
# A passing test's NOTE lines are shown, the rest of its output is not.
printf 'echo quiet; echo "NOTE: look here"\n' > "$TMP/note.sh"; out=$(. "$ROOT/.githooks/run-tests.sh"; run_tests x y "$TMP/note.sh"); [ "$out" = "NOTE: look here" ] || fail "a passing test's note was lost, or more was printed: $out"
# run_tests removes its temp folder when it is stopped, not only when it finishes.
d=$(mktemp -d "$TMP/XXXXXX"); printf 'echo $$ > "$TMP/slow.pid"; sleep 5\n' > "$TMP/slow.sh"
( export TMPDIR="$d"; . "$ROOT/.githooks/run-tests.sh"; run_tests x y "$TMP/slow.sh" ) & p=$!
sleep 1; kill -TERM "$p"; wait "$p" 2>/dev/null || true
[ -z "$(ls -A "$d")" ] || fail "run_tests left its temp folder after being stopped"
! kill -0 "$(cat "$TMP/slow.pid")" 2>/dev/null || fail "run_tests left its tests running after being stopped"
# run_tests runs its tests side by side: one waits (up to 5 s) for a file the other creates.
printf 'for i in $(seq 50); do [ -e "$TMP/up" ] && exit 0; sleep 0.1; done; exit 1\n' > "$TMP/wait.sh"; printf 'touch "$TMP/up"\n' > "$TMP/up.sh"
( . "$ROOT/.githooks/run-tests.sh"; run_tests x y "$TMP/wait.sh" "$TMP/up.sh" ) >/dev/null || fail "run_tests ran the tests one after another, not side by side"
# The session hook sets the repo's hooks path once and leaves another one alone.
repo; bash -c "$hook"; [ "$(git config core.hooksPath)" = .githooks ] || fail "the session hook did not turn the hooks on"
repo; git config core.hooksPath .husky; bash -c "$hook"; [ "$(git config core.hooksPath)" = .husky ] || fail "the session hook replaced a hooks path"
echo PASS
