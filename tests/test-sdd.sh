#!/usr/bin/env bash
# The SDD and executing-plans scripts: workspace ownership, task briefs, task-done and review-package refusals.
. "$(dirname "$0")/lib.bash"
SDD="$ROOT/skills/subagent-driven-development/scripts"
EP="$ROOT/skills/executing-plans/scripts"
cd "$TMP"; git init -q; git commit -q --allow-empty -m base
mkdir -p docs/a docs/b
printf '# P\n\n### Task 1: One\n\nfirst\n\n### Task 2: Two\n\nsecond\n\n## Final review\n\nnot a task\n' > docs/a/plan.md
cp docs/a/plan.md docs/b/plan.md

# The last task ends at the next heading of its level or higher; a task ID is letters and digits with a digit, dot-separated.
bash "$SDD/task-brief" docs/a/plan.md 2 "$TMP/b2.md" >/dev/null
grep -q second "$TMP/b2.md" || fail "task 2's brief lost its text"
! grep -q 'Final review' "$TMP/b2.md" || fail "the last task's brief swallowed a later section"
for bad in '*' 1. .1 1..2 x; do exits 2 bash "$SDD/task-brief" docs/a/plan.md "$bad" "$TMP/x.md"; done
exits 3 bash "$SDD/task-brief" docs/a/plan.md 1x "$TMP/x.md"
# An ID matches only itself (Task 6 is not 6b); a deeper heading that extends the ID (#### Task 7a) stays in Task 7.
printf '### Task 6: s\nsix\n### Task 6b: sb\nsix-b\n### Task A1: a\nay-one\n### Task 2.1: t\ntwo-one\n### Task 7: v\nseven\n#### Task 7a: va\nseven-a\n### Task 8: e\neight\n' > docs/a/ids.md
bash "$SDD/task-brief" docs/a/ids.md 6 "$TMP/i6.md" >/dev/null; ! grep -q six-b "$TMP/i6.md" || fail "task 6's brief took in task 6b"
for id in 6b:six-b A1:ay-one 2.1:two-one; do
  bash "$SDD/task-brief" docs/a/ids.md "${id%%:*}" "$TMP/id.md" >/dev/null && grep -q "${id#*:}" "$TMP/id.md" || fail "task ${id%%:*}'s brief lost its text"
done
bash "$SDD/task-brief" docs/a/ids.md 7 "$TMP/i7.md" >/dev/null; grep -q seven-a "$TMP/i7.md" || fail "task 7 lost its sub-task 7a"; ! grep -q eight "$TMP/i7.md" || fail "task 7 took in task 8"
# A fence that never closes hides every later Task heading: refuse the brief it would run on, name the fence when it hides the asked-for one, warn when it hides none, and name a swallowed line that would start a new section if the fence closed before it.
printf '### Task 1: a\none\n### Task 2: b\n```bash\necho open\n### Task 3: c\nthree\n' > docs/a/open.md
exits 4 bash "$SDD/task-brief" docs/a/open.md 2 "$TMP/o2.md"; has "$out" "never closes"; [ ! -e "$TMP/o2.md" ] || fail "a refused brief left its OUTFILE"
exits 3 bash "$SDD/task-brief" docs/a/open.md 3 "$TMP/o3.md"; has "$out" "never closes"
printf '### Task 1: a\none\n```\n' > docs/a/stray.md
exits 0 bash "$SDD/task-brief" docs/a/stray.md 1 "$TMP/s1.md"; has "$out" "is complete"; grep -q one "$TMP/s1.md" || fail "an unclosed fence that hides no Task heading lost the brief"
printf '### Task 1: a\none\n```\n## Notes\nlater\n' > docs/a/swallow.md
exits 0 bash "$SDD/task-brief" docs/a/swallow.md 1 "$TMP/w1.md"; has "$out" "line 4 would start a new section if the fence closed before it"; lacks "$out" "is complete"
printf '### Task 1: a\n```bash\n# install deps\n```\none\n```\n' > docs/a/closed.md
exits 0 bash "$SDD/task-brief" docs/a/closed.md 1 "$TMP/c1.md"; has "$out" "is complete"
# A UTF-8 BOM (a Windows editor) does not hide a first-line Task heading.
printf '\357\273\277### Task 1: a\none\n' > docs/a/bom.md
bash "$SDD/task-brief" docs/a/bom.md 1 "$TMP/bom.md" >/dev/null && grep -q one "$TMP/bom.md" || fail "a BOM hid the first Task heading"
# Task 1's brief stops before Task 10, and a task the plan lacks is exit 3, so task-start never hands over an empty brief.
printf '### Task 1: a\none\n### Task 10: b\nten\n' > docs/a/ten.md
bash "$SDD/task-brief" docs/a/ten.md 1 "$TMP/b1.md" >/dev/null; ! grep -q ten "$TMP/b1.md" || fail "task 1's brief took in task 10"
exits 3 bash "$SDD/task-brief" docs/a/ten.md 7 "$TMP/x.md"

# A dangling .gitignore link in the workspace folder counts as existing: nothing is created through it.
( cd "$(mktemp -d "$TMP/XXXXXX")" && git init -q && mkdir -p .superpowers/sdd && ln -s "$TMP/made" .superpowers/sdd/.gitignore && mkdir -p docs/p && touch docs/p/plan.md && bash "$SDD/sdd-workspace" docs/p/plan.md >/dev/null )
[ ! -e "$TMP/made" ] || fail "sdd-workspace created .gitignore through a dangling link"

# A workspace folder a repo planted as a symlink is never used; a symlinked .superpowers is refused.
( cd "$(mktemp -d "$TMP/XXXXXX")" && git init -q && mkdir -p docs/p .superpowers/sdd "$TMP/out2" && touch docs/p/plan.md && ln -s "$TMP/out2" .superpowers/sdd/plan &&
  w=$(bash "$SDD/sdd-workspace" docs/p/plan.md) && [ ! -L "$w" ] ) || fail "sdd-workspace used a planted workspace symlink"
[ -z "$(ls -A "$TMP/out2")" ] || fail "sdd-workspace wrote through a planted workspace symlink"
( cd "$(mktemp -d "$TMP/XXXXXX")" && git init -q && mkdir -p docs/p "$TMP/out3" && touch docs/p/plan.md && ln -s "$TMP/out3" .superpowers &&
  ! bash "$SDD/sdd-workspace" docs/p/plan.md >/dev/null 2>&1 ) || fail "sdd-workspace accepted a symlinked .superpowers"

# Two plans with one file name get two workspaces; one plan always gets the same one.
wa=$(bash "$SDD/sdd-workspace" docs/a/plan.md); wb=$(bash "$SDD/sdd-workspace" docs/b/plan.md)
[ "$wa" != "$wb" ] || fail "docs/a/plan.md and docs/b/plan.md share workspace $wa"
[ "$(bash "$SDD/sdd-workspace" docs/a/plan.md)" = "$wa" ] || fail "the same plan got a second workspace"
[ -z "$(git status --porcelain --untracked-files=all -- "$(get paths.sdd)")" ] || fail "the SDD workspace shows in git status"

# task-start reads task-brief's report; task-done records only a passing run.
out=$(bash "$EP/task-start" docs/a/plan.md 1)
case "$out" in *"brief: $wa/task-1-brief.md"*"base: "*) ;; *) fail "task-start output: $out" ;; esac
base=$(git rev-parse HEAD)
refuses bash "$EP/task-done" docs/a/plan.md 1 "$base" -- false
! grep -q 'Task 1: complete' "$wa/progress.md" 2>/dev/null || fail "task-done recorded a failing run"
git commit -q --allow-empty -m work1
bash "$EP/task-done" docs/a/plan.md 1 "$base" -- true >/dev/null
grep -q 'Task 1: complete' "$wa/progress.md" || fail "task-done did not record a passing run"
# A test log or ledger a repo replaced with a symlink is never written through.
echo keep > "$TMP/v1"; echo keep > "$TMP/v2"; ln -s "$TMP/v1" "$wa/task-2-tests.log"
refuses bash "$EP/task-done" docs/a/plan.md 2 "$base" -- echo hi; [ "$(cat "$TMP/v1")" = keep ] || fail "task-done wrote through a symlinked test log"
mv "$wa/progress.md" "$TMP/ledger.bak"; ln -s "$TMP/v2" "$wa/progress.md"
refuses bash "$EP/task-done" docs/a/plan.md 3 "$base" -- true; [ "$(cat "$TMP/v2")" = keep ] || fail "task-done appended through a symlinked ledger"
unlink "$wa/progress.md"; unlink "$wa/task-2-tests.log"; mv "$TMP/ledger.bak" "$wa/progress.md"

# task-done refuses an empty range (unless the ledger rules on it), a dirty tracked tree, and a task the plan lacks.
head=$(git rev-parse HEAD); before=$(cat "$wa/progress.md")
exits 2 bash "$EP/task-done" docs/a/plan.md 2 "$head" -- true; has "$out" "no commits since BASE"; has "$out" "Task 2: Ruling:"
echo x > tracked.txt; git add tracked.txt; git commit -q -m t; echo y > tracked.txt
exits 2 bash "$EP/task-done" docs/a/plan.md 2 "$base" -- true; has "$out" "uncommitted changes"
git checkout -q tracked.txt
exits 3 bash "$EP/task-done" docs/a/plan.md 9 "$base" -- true
exits 4 bash "$EP/task-done" docs/a/open.md 2 "$base" -- true; has "$out" "never closes"
[ "$(cat "$wa/progress.md")" = "$before" ] || fail "a refused task-done changed the ledger"
# A ruling counts for its own task ID only: a dot in an ID is not a wildcard.
wi=$(bash "$SDD/sdd-workspace" docs/a/ids.md); echo "Task 2x1: Ruling: other task" >> "$wi/progress.md"
exits 2 bash "$EP/task-done" docs/a/ids.md 2.1 "$(git rev-parse HEAD)" -- true; has "$out" "no commits since BASE"
echo "Task 2.1: Ruling: no commit needed" >> "$wi/progress.md"
bash "$EP/task-done" docs/a/ids.md 2.1 "$(git rev-parse HEAD)" -- true >/dev/null || fail "task-done refused task 2.1's own ruling"
echo "Task 2: Ruling: already done" >> "$wa/progress.md"
bash "$EP/task-done" docs/a/plan.md 2 "$(git rev-parse HEAD)" -- true >/dev/null || fail "task-done refused a ruled empty range"
git reset -q --hard "$head"

# review-package refuses an empty range and a HEAD that does not descend from BASE.
refuses bash "$SDD/review-package" docs/a/plan.md HEAD HEAD
git commit -q --allow-empty -m one
side=$(git commit-tree -m side "$(git rev-parse HEAD^{tree})")
refuses bash "$SDD/review-package" docs/a/plan.md HEAD "$side"
out=$(bash "$SDD/review-package" docs/a/plan.md "$base" HEAD "$TMP/pkg.md") || fail "review-package refused a valid range"
has "$out" ": $(git rev-list --count "$base..HEAD") commit(s)"

# A brief keeps a task whole across 4-backtick and ~~~ fences holding "#" lines, and appends Global Constraints.
cat > docs/a/fence.md <<'EOT'
# P

## Global Constraints

- Python 3.8+

## Tasks

### Task 3: Docs

````markdown
```bash
# install the dependencies first
```
````

~~~markdown
## Section
~~~

- [ ] **Step 2: Commit**

### Task 4: Other

four
EOT
bash "$SDD/task-brief" docs/a/fence.md 3 "$TMP/f3.md" >/dev/null
for w in 'Step 2: Commit' '## Section' 'Python 3.8+' '## Global Constraints'; do grep -qF "$w" "$TMP/f3.md" || fail "brief lacks: $w"; done
! grep -q four "$TMP/f3.md" || fail "brief took in task 4"

mkdir -p "docs/sp ace"; cp docs/a/fence.md "docs/sp ace/plan.md"
out=$(bash "$EP/task-start" "docs/sp ace/plan.md" 3); has "$out" "task-3-brief.md"
sbase=$(git rev-parse HEAD)
exits 2 bash "$EP/task-done" "docs/sp ace/plan.md" 3 "$sbase" -- true
git commit -q --allow-empty -m spaced
bash "$EP/task-done" "docs/sp ace/plan.md" 3 "$sbase" -- true >/dev/null || fail "task-done failed on a spaced path"
grep -q 'Task 3: complete' "$(bash "$SDD/sdd-workspace" "docs/sp ace/plan.md")/progress.md" || fail "spaced path: no ledger line"
exits 3 bash "$EP/task-done" "docs/sp ace/plan.md" 8 "$sbase" -- true
[ ! -e "$(bash "$SDD/sdd-workspace" "docs/sp ace/plan.md")/task-8-brief.md" ] || fail "an empty brief was left behind"

# CRLF plans brief the same: the fence closes, the task stops, the constraints follow.
sed 's/$/\r/' docs/a/fence.md > docs/a/crlf.md
bash "$SDD/task-brief" docs/a/crlf.md 3 "$TMP/c3.md" >/dev/null
for w in 'Step 2: Commit' '## Section' 'Python 3.8+'; do grep -qF "$w" "$TMP/c3.md" || fail "CRLF brief lacks: $w"; done
! grep -q four "$TMP/c3.md" || fail "CRLF brief took in task 4"

# A failed brief keeps an existing OUTFILE (S12), and the missing-plan and no-path refusals each name themselves (T12).
printf 'keep me\n' > "$TMP/keep.md"
exits 3 bash "$SDD/task-brief" docs/a/ten.md 7 "$TMP/keep.md"
[ "$(cat "$TMP/keep.md")" = "keep me" ] || fail "a failed task-brief changed its OUTFILE"
exits 2 bash "$SDD/review-package" docs/a/nope.md HEAD HEAD; has "$out" "no such plan file"
exits 2 bash "$SDD/sdd-workspace" docs/a/nope.md; has "$out" "no such plan file"
exits 2 bash "$SDD/task-brief" docs/a/nope.md 1 "$TMP/nope.md"; has "$out" "no such plan file"
mkdir -p "$TMP/fakesdd/executing-plans" "$TMP/fakesdd/subagent-driven-development/scripts"; cp -R "$EP" "$TMP/fakesdd/executing-plans/scripts"
printf '#!/usr/bin/env bash\necho nothing\n' > "$TMP/fakesdd/subagent-driven-development/scripts/task-brief"
exits 1 bash "$TMP/fakesdd/executing-plans/scripts/task-start" docs/a/plan.md 1; has "$out" "did not report a path"

# Outside git, the scripts fail and leave no .superpowers/; a folder with a space is fine inside git.
ng=$(mktemp -d "${TMPDIR:-/tmp}/no git.XXXXXX"); trap 'rm -rf "$TMP" "$ng"' EXIT; printf '### Task 1: a\none\n' > "$ng/plan.md"; cd "$ng"
refuses bash "$SDD/sdd-workspace" plan.md
refuses bash "$EP/task-start" plan.md 1
[ ! -e .superpowers ] || fail "a script made .superpowers/ outside git"
echo PASS
