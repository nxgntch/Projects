# Drift Prevention Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use the executor named at handoff (projects:subagent-driven-development or projects:executing-plans) to implement this plan task-by-task. Progress is tracked in the run ledger, not by ticking the step checkboxes (`- [ ]`).

**Goal:** Fix the two drift gaps found on 2026-10-24 (observations #0035, #0036) and stop new drift: the pre-push review sees the docs that name a changed file, a new doc must be linked from somewhere, and CI fails while the committed code graph is stale.

**Architecture:** Small additions to the existing gates; no new tools. `.githooks/pre-push` shapes what the local Claude review reads (Tasks 1-2). `scripts/refresh-graph.py` gets a pure `name_lines()` for its naming output (Task 3) and a `status` mode that needs no graphify, run as a CI step outside `tests/*.sh` so pre-push and mid-plan pushes never wait on a refresh (Task 4, the cause of observations #0031 and #0033). `tests/test-drift.sh` gets an orphan-doc check (Task 5).

**Tech Stack:** bash (3.2-compatible), Python 3.6+, GitHub Actions, Markdown.

**Spec:** this file. The design was agreed in chat on 2026-10-24 (items 1-5 of the proposal; the graph check blocks, it does not warn). It lives in `docs/specs/` because `docs/plans/` is git-ignored and a cloud container is discarded (same reason as `2026-10-24-audit-remediation-design.md`).

## Global Constraints

- Follow every row of `AGENTS.md` "When you change X, also update Y". Config changes only in `config/config.json`, then `python3 scripts/sync-config.py`.
- Bump `plugin.version` once on the branch, `1.15.56` → `1.15.57` (Task 3 does it, the first `scripts/` change), then sync.
- Scripts stay bash 3.2- and Python 3.6-compatible (`checks.python.scripts`) and executable.
- `status` makes no network call and never imports graphify; CI has neither.
- Tests write only under `$TMP`, never run the real `claude` (the fake in `tests/test-pre-push.sh` stays first on PATH) and never need graphify.
- Never raise a `checks.budgets` value.
- Header comments of changed tests are updated in the same task: the repo map shows them.

## Review Focus

1. A changed file whose name has a space (`scripts/my tool.sh`) → listed whole in the doc list, not split (Task 2 test).
2. A push whose only change is under `graphify-out/` → the review still runs and names the files, with none of their contents (Task 1 test).
3. A new doc with a non-ASCII name (`docs/café.md`) → `status` lists it once, unquoted (Task 4 test).
4. A repo with no committed `graphify-out/manifest.json` → `status` prints `graph: none committed` and exits 0 (Task 4 test).
5. A community number missing from `.graphify_labels.json` → its line shows `Community N` as the placeholder (Task 3 test).

---

### Task 1: Pre-push review names generated graph files instead of showing them (#0036)

**Files:**
- Modify: `.githooks/pre-push:27` (the `review=$( { ... } | claude ...)` line)
- Modify: `AGENTS.md:9` (the pre-push paragraph)
- Test: `tests/test-pre-push.sh`

**Interfaces:**
- Produces: the review prompt shows `git diff "$BASE"...HEAD -- . ':(exclude)graphify-out'`, then `git diff --stat "$BASE"...HEAD -- graphify-out` (file names and counts only). Task 2 appends after these.

- [ ] **Step 1: Write the failing test.** In `tests/test-pre-push.sh`, after the line `has "$(cat "$TMP/args")" "--tools Read,Grep,Glob"; ...`, add:

```bash
# Generated graph files are named in the review, never shown: one large file must not crowd out the rest.
before=$(git rev-parse HEAD); mkdir -p graphify-out; echo '{"GRAPHDATA": 1}' > graphify-out/graph.json; git add -A; git commit -qm graph
out=$(printf 'refs/heads/x %s refs/heads/x %s\n' "$(git rev-parse HEAD)" "$before" | bash "$ROOT/.githooks/pre-push" 2>&1) || fail "graph-only push failed: $out"
has "$out" "graphify-out/graph.json"; lacks "$out" "GRAPHDATA"; lacks "$out" "review skipped"
```

Add to the header comment: `Files under graphify-out/ are named in the review, not shown.`

- [ ] **Step 2: Run it to verify it fails.** `bash tests/test-pre-push.sh` → `FAIL: unwanted 'GRAPHDATA' in: ...`
- [ ] **Step 3: Change the review line** in `.githooks/pre-push` to the two `git diff` commands in Interfaces, in place of `git diff "$BASE"...HEAD`.
- [ ] **Step 4: Run it to verify it passes.** `bash tests/test-pre-push.sh` → `PASS`
- [ ] **Step 5: AGENTS.md.** In the pre-push paragraph, after `(a new branch: everything since \`origin/<plugin.branch>\`)`, add `, with files under \`graphify-out/\` named but not shown,`.
- [ ] **Step 6: Commit.** `git add .githooks/pre-push tests/test-pre-push.sh AGENTS.md && git commit -m "pre-push: name graphify-out files in the review instead of showing them"`

### Task 2: Pre-push review gets the docs that name a changed file

**Files:**
- Modify: `.githooks/pre-push` (the review prompt, after Task 1's lines)
- Modify: `.githooks/review.md` (a new numbered item 4)
- Modify: `AGENTS.md:9`, `README.md` Layout `.githooks/` row
- Test: `tests/test-pre-push.sh`

**Interfaces:**
- Consumes: Task 1's prompt order.
- Produces: the prompt ends with a line `Docs that name a changed file:` followed by one `<doc>: <changed file>` line per pair, sorted and unique, or the line `none`.

- [ ] **Step 1: Write the failing test.** After Task 1's block, add:

```bash
# Docs that name a changed file reach the review, so a stale line outside the diff is checked; dated specs are records.
mkdir -p docs/specs scripts; echo 'Run tool.sh to build.' > docs/guide.md; echo 'tool.sh was planned.' > docs/specs/old.md
echo 'Use my tool.sh.' > docs/spaces.md; echo 'echo 1' > scripts/tool.sh; echo 'echo 1' > "scripts/my tool.sh"; git add -A; git commit -qm docs
echo 'echo 2' > scripts/tool.sh; echo 'echo 2' > "scripts/my tool.sh"; git add -A; git commit -qm tool
out=$(bash "$ROOT/.githooks/pre-push" 2>&1) || fail "pre-push failed: $out"
has "$out" "Docs that name a changed file:"; has "$out" "docs/guide.md: scripts/tool.sh"
has "$out" "docs/spaces.md: scripts/my tool.sh"; lacks "$out" "docs/specs/old.md: "   # the diff itself names old.md
```

Add to the header comment: `The prompt lists the docs (dated specs aside) that name a changed file.`

- [ ] **Step 2: Run it to verify it fails.** `bash tests/test-pre-push.sh` → `FAIL: want 'Docs that name a changed file:' in: ...`
- [ ] **Step 3: Build the list in `.githooks/pre-push`.** Changed files: `git diff -z --name-only "$BASE"...HEAD -- . ':(exclude)*.md' ':(exclude)graphify-out'`, read with `while IFS= read -r -d '' f`. For each, the docs: `git grep -l -z -F -e "${f##*/}" -- '*.md' ':(exclude)docs/specs'`. Print `Docs that name a changed file:` then the `doc: file` lines through `sort -u`, or `none` when empty, as the last part of the prompt.
- [ ] **Step 4: Run it to verify it passes.** `bash tests/test-pre-push.sh` → `PASS`
- [ ] **Step 5: review.md.** Add item 4: `Read each doc under \`Docs that name a changed file:\` where it names that file. A statement there the changed code no longer makes true is blocking (item 3: a claim in a doc the code contradicts).`
- [ ] **Step 6: Docs.** AGENTS.md pre-push paragraph: after Task 1's words add `and a list of the docs that name a changed file`. README Layout `.githooks/` row becomes: `` `pre-push` runs every test, side by side, before a push, then a Claude Code review (`review.md`) of the change and of the docs that name its files, which stops it on blocking findings ``.
- [ ] **Step 7: Commit.** `git add .githooks/ tests/test-pre-push.sh AGENTS.md README.md && git commit -m "pre-push: review the docs that name a changed file"`

### Task 3: Graph refresh lists names to re-check and placeholder names (#0035)

**Files:**
- Modify: `scripts/refresh-graph.py` (new `name_lines()`; `finish()` lines 436-445 use it)
- Modify: `config/config.json` (`plugin.version` → `1.15.57`), then `python3 scripts/sync-config.py`
- Modify: `AGENTS.md` "What the repo map shows" row
- Test: `tests/test-refresh-graph.sh`

**Interfaces:**
- Produces: `name_lines(nodes: list[dict], carried: dict[str, str], unnamed: list[int], labels: dict[str, str], changed: set[str]) -> list[str]`. First one line per unnamed community, in `unnamed` order: `needs a name: community <c>, graphify placeholder "<labels[str(c)] or 'Community <c>'>" (<top 3 'file xN'>)`. Then one line per carried community (by number) whose nodes' `source_file` meets `changed`: `check the name still fits: community <c> "<name>" (changed: <those files, sorted, comma-separated>)`.

- [ ] **Step 1: Write the failing test.** In the Python block of `tests/test-refresh-graph.sh`, after the `auto_names` check, add:

```python
ln = [{"id": "a", "community": 1, "source_file": "evals/README.md"}, {"id": "b", "community": 1, "source_file": "x.py"},
      {"id": "c", "community": 2, "source_file": "y.md"}, {"id": "d", "community": 3, "source_file": "t.sh"},
      {"id": "e", "community": 3, "source_file": "t.sh"}, {"id": "f", "community": 4, "source_file": "u.sh"}]
check(rg.name_lines(ln, {"1": "Eval gate in CI", "2": "Other"}, [3, 4], {"3": "t.sh"}, {"evals/README.md"}) == [
    'needs a name: community 3, graphify placeholder "t.sh" (t.sh x2)',
    'needs a name: community 4, graphify placeholder "Community 4" (u.sh x1)',
    'check the name still fits: community 1 "Eval gate in CI" (changed: evals/README.md)'],
    "name_lines did not show each unnamed community's placeholder (Community N when none) and each carried name whose files changed")
```

Add to the header comment: `name_lines shows each unnamed community's placeholder and each carried name whose files changed.`

- [ ] **Step 2: Run it to verify it fails.** `bash tests/test-refresh-graph.sh` → `AttributeError: module 'refresh_graph' has no attribute 'name_lines'`
- [ ] **Step 3: Implement `name_lines`** in `scripts/refresh-graph.py` beside `auto_names`, per Interfaces. In `finish()`, read `.graphify_labels.json` after `name_communities` (its `graphify cluster-only` run writes a hub name for each community without one, so the file holds the placeholders by then; seen 2026-10-24, graphify 0.9.93), set `changed = reread_docs | rel(inc.get("new_files", {}).get("code", []))`, print `name_lines(...)` in place of the `needs a name` loop, and when it returned any line print `Name or confirm those in graphify-out/.graphify_labels.json and run graphify cluster-only . --no-viz`.
- [ ] **Step 4: Run it to verify it passes.** `bash tests/test-refresh-graph.sh` → `refresh-graph: checks pass`
- [ ] **Step 5: Version and docs.** Set `plugin.version` to `1.15.57`, run `python3 scripts/sync-config.py`. In the AGENTS.md map row, `keeps community names` becomes `keeps community names and lists those to name or re-check`.
- [ ] **Step 6: Run** `bash tests/test-config.sh && bash tests/test-drift.sh` → both `PASS`.
- [ ] **Step 7: Commit.** `git add scripts/refresh-graph.py tests/test-refresh-graph.sh config/ .claude-plugin/ .codex-plugin/ AGENTS.md && git commit -m "refresh-graph: list placeholder names and carried names whose files changed"`

### Task 4: CI fails while the code graph is stale

**Files:**
- Modify: `scripts/refresh-graph.py` (new `status()`; `main()` runs it before the graphify check)
- Modify: `.github/workflows/tests.yml` (a step after `bash .githooks/pre-push`)
- Modify: `AGENTS.md` "What the repo map shows" row; `README.md` Layout `.github/` row and graphify "Kept current" bullet
- Test: `tests/test-refresh-graph.sh`

**Interfaces:**
- Produces: `python3 scripts/refresh-graph.py status`: exit 0 printing `graph: current`, or `graph: none committed` when `graphify-out/manifest.json` is missing. Otherwise exit 1, one `stale: <path> (changed|deleted|added)` line per file, sorted, then `Refresh it: python3 scripts/refresh-graph.py prepare (AGENTS.md). If prepare says no files changed, add the listed files to .graphifyignore.`
- Stale means: a manifest file is gone (`deleted`) or its bytes' MD5 is no longer its `ast_hash` (`changed`; checked 2026-10-24: `ast_hash` is the MD5 of the raw bytes, and `.gitattributes` `eol=lf` keeps those bytes the same on every OS). Or a file was added since the last commit that touched `graphify-out/manifest.json` (`git diff -z --name-only --no-renames --diff-filter=A <that commit> HEAD`; with no such commit, skip this part) and it is: not in the manifest, not under `graphify-out/`, not matched by a `.graphifyignore` line (`fnmatch`), and either has a suffix some manifest file has or has no suffix and starts with `#!` (`added`).

- [ ] **Step 1: Write the failing test.** Append to `tests/test-refresh-graph.sh`, after the Python block:

```bash
# status: the committed graph's manifest still matches every file it covers and no graphed file was added since; no graphify needed.
s=$TMP/st; mkdir -p "$s/scripts" "$s/docs"; cp scripts/refresh-graph.py "$s/scripts/"; cd "$s"; git init -q
echo a > docs/a.md; echo b > docs/gone.md; printf '#!/bin/sh\n' > tool; echo '*.skip.md' > .graphifyignore
exits 0 python3 -I scripts/refresh-graph.py status; has "$out" "graph: none committed"
python3 -c 'import hashlib,json,os; os.makedirs("graphify-out"); json.dump({f: {"ast_hash": hashlib.md5(open(f,"rb").read()).hexdigest()} for f in ("docs/a.md","docs/gone.md","tool")}, open("graphify-out/manifest.json","w"))'
git add -A; git commit -qm graph
exits 0 python3 -I scripts/refresh-graph.py status; has "$out" "graph: current"
echo changed > docs/a.md; rm docs/gone.md; echo n > docs/new.md; echo n > "docs/café.md"; echo x > data.csv; echo x > LICENSE
printf '#!/bin/sh\n' > tool2; echo x > docs/x.skip.md; git add -A; git commit -qm work
exits 1 python3 -I scripts/refresh-graph.py status
has "$out" "stale: docs/a.md (changed)"; has "$out" "stale: docs/gone.md (deleted)"; has "$out" "stale: docs/new.md (added)"
has "$out" "stale: docs/café.md (added)"; has "$out" "stale: tool2 (added)"; has "$out" "Refresh it:"
lacks "$out" "data.csv"; lacks "$out" "LICENSE"; lacks "$out" "x.skip.md"; lacks "$out" "graph: current"
cd "$ROOT"; grep -q 'python3 scripts/refresh-graph.py status' .github/workflows/tests.yml || fail "CI no longer fails on a stale graph"
```

Add to the header comment: `status fails while a file the committed graph covers changed or went away, or a graphed file was added since the last refresh; CI runs it.`

- [ ] **Step 2: Run it to verify it fails.** `bash tests/test-refresh-graph.sh` → `FAIL: 'python3 -I scripts/refresh-graph.py status' exited 2, not 0: ...`
- [ ] **Step 3: Implement `status() -> int`** in `scripts/refresh-graph.py` per Interfaces (`hashlib.md5`, `fnmatch`, `subprocess` with `cwd=str(ROOT)`, `-z` output decoded as UTF-8). Make `main()` return `status()` for `argv == ["status"]` before its graphify check. Add `status` to the module docstring's usage.
- [ ] **Step 4: Run it to verify it passes.** `bash tests/test-refresh-graph.sh` → `refresh-graph: checks pass`
- [ ] **Step 5: CI step.** In `.github/workflows/tests.yml`, after `- run: bash .githooks/pre-push # the one copy of the test loop`, add `- run: python3 scripts/refresh-graph.py status # the committed graph covers this commit (AGENTS.md)`. Run `python3 scripts/sync-config.py && bash tests/test-config.sh` → `PASS` (sync keeps a hand-edited step).
- [ ] **Step 6: Docs.**
  - AGENTS.md map row: replace `No test waits on a refresh;` with `CI fails while the graph is stale (\`python3 scripts/refresh-graph.py status\` lists the files), so refresh as a branch's last commit; with a conflict in \`graphify-out/\`, merge main, take its copy and refresh again;`. Add `, CI's \`refresh-graph.py status\`` to that row's Checked by.
  - README Layout `.github/` row: `CI runs every test on every push to \`main\` and every pull request, and fails while the code graph is stale (\`refresh-graph.py status\`)`.
  - README graphify bullet **Kept current:** `CI fails a pull request or push to \`main\` whose graph is stale; refresh as the branch's last commit, then republish the repo map artifact once it merges.`
- [ ] **Step 7: Run** `bash tests/test-drift.sh && bash tests/test-repo-map.sh` → both `PASS`.
- [ ] **Step 8: Commit.** `git add scripts/refresh-graph.py tests/test-refresh-graph.sh .github/workflows/tests.yml AGENTS.md README.md && git commit -m "ci: fail while the code graph is stale (refresh-graph.py status)"`

### Task 5: A new doc must be linked from another file

**Files:**
- Modify: `tests/test-drift.sh` (a new check beside the README Layout check, line ~170)
- Modify: `AGENTS.md` (a new table row)

**Interfaces:**
- Produces: `test-drift.sh` fails with `<doc> is named by no other file: link it from a doc that covers it` for any tracked `.md` named by no other tracked text file outside `graphify-out/` (by its repo path, or by its path relative to the naming file's folder). Exempt: the root `README.md`, `docs/specs/`, `evals/*/` case folders (not `evals/README.md`), `orchestrator/baseline/samples/`, `graphify-out/`.

- [ ] **Step 1: Show the gap (mutation, the check is new).** `t=$(mktemp -d) && git clone -q . "$t" && cd "$t" && echo x > docs/orphan.md && git add -A && git -c user.name=t -c user.email=t@t commit -qm orphan && bash tests/test-drift.sh; cd -` → `PASS` (the gap: nothing catches an orphan doc).
- [ ] **Step 2: Add the check** to `tests/test-drift.sh` per Interfaces (a `python3 -I` heredoc over `git ls-files -z`, like the file's other checks), with the comment `# Every doc is linked from another file, so a new one is findable; dated specs, eval cases and orchestrator samples are found by their tools.`
- [ ] **Step 3: Verify it catches the orphan.** Copy the changed `tests/test-drift.sh` into `$t`, rerun Step 1's commit and command → `FAIL: docs/orphan.md is named by no other file: link it from a doc that covers it`
- [ ] **Step 4: Verify the repo passes.** `bash tests/test-drift.sh` → `PASS`
- [ ] **Step 5: AGENTS.md row** after the "A top-level folder" row: `| A new doc (\`.md\`) | Link it from a doc that covers it (\`README.md\`, \`docs/README.md\`, \`AGENTS.md\` or its skill's \`SKILL.md\`); dated specs, eval cases and orchestrator samples are exempt | \`test-drift.sh\` |`
- [ ] **Step 6: Commit.** `git add tests/test-drift.sh AGENTS.md && git commit -m "drift: every doc is linked from another file"`

### Task 6: Refresh, publish and protect (controller)

- [ ] **Step 1: Full suite.** `for t in tests/*.sh; do bash "$t" || echo "FAIL $t"; done` → no `FAIL` line.
- [ ] **Step 2: See the gate fire.** `python3 scripts/refresh-graph.py status` → exit 1, listing this branch's changed files.
- [ ] **Step 3 (controller): Refresh the graph.** `python3 scripts/refresh-graph.py prepare`, give its prompt to one general-purpose agent, then `finish --tokens <n>`; name or confirm each line `name_lines` prints. `status` → `graph: current`. Commit `graphify-out/`.
- [ ] **Step 4 (controller): Push and open the PR.** CI must pass both steps.
- [ ] **Step 5 (controller): Ask the owner** to make the `tests` check required on `main` in the repo's branch protection settings, if it isn't already; without that, a red check warns but does not block a merge.
- [ ] **Step 6 (controller): After merge,** rebuild and republish the repo map (`python3 scripts/repo-map.py <dir>`, AGENTS.md), and resolve observations #0035 and #0036 with `resolve-observation.sh`, naming the commits.
