# Audit Remediation Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use projects:subagent-driven-development or projects:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Fix audit findings 1–20, trim four skill descriptions, and leave every test green with a smaller repo.

**Architecture:** Thirteen tasks, one per subsystem, each test-first: planning scripts (1–3), hooks (4), dead code (5, 10), installer (6), task-observer (7), orchestrator (8–9), skill text (11), tests/CI (12), then the repo map and push (13). Every change deletes or reuses existing code; nothing new is added beyond two small shared helpers in `plan-paths.sh`.

**Tech Stack:** POSIX `sh` and bash, Python 3.6+ scripts, TypeScript on Node 22.18+ (zod 4.6, vitest), Markdown skills.

**Spec:** The 2026-10-16 audit report (this session's chat), findings 1–20, plus "Trimming skill descriptions". Decisions made while planning are listed below.

## Global Constraints

- `skills/planning-with-files/scripts/*.sh` run under POSIX `sh`, except `init-session.sh` and `check-complete.sh` (bash). Hooks run under bash.
- Python scripts stay 3.6-compatible (`checks.python.scripts`). Tests may use 3.8.
- `plugin.version` is bumped once, `1.10.1` → `1.11.0`, in `config/config.json`, then `python3 scripts/sync-config.py`. Never hand-edit the files it writes.
- Budgets in `checks.budgets`: session start ≤ 3300 chars, each `SKILL.md` ≤ 20000, all descriptions ≤ 4100.
- Every file in a skill folder stays named by a doc or script, and every reference file stays linked from its `SKILL.md` (`test-drift.sh`).
- Scripts keep their executable bit. No new dependencies, no new config keys.
- Each task ends with `for t in tests/*.sh; do bash "$t" || break; done` all `PASS`, then one commit. Push once, in Task 13, to `claude/epic-albattani-fx5imt`.

## Decisions

- **#5:** delete the `.planning/.active_plan` pointer. It never picks between open plans, by design. `set-active-plan.sh` becomes `list-plans.sh` (list by default, `--verify-root`).
- **#11:** delete `session-catchup.py` and its test.
- **#3:** the saved plan file gets a "Checks this plan runs" list. The model's `markdown` field is unchanged.
- **#7:** the installer replaces a skill link only if the link is broken or already ours. The broken-link sweep removes only links whose target ends in `/skills/<name>`.
- **#9:** with no `file_path` in the hook input, the edit hook keeps today's whole-input match.
- **#15:** the 10-item MASTER.md checklist becomes the one checklist in `design_system.py`.
- **#14:** the shared running rules (narration, continuous execution, rulings, the four stops) move to `subagent-driven-development/references/run-ledger.md`, which both plan-run skills already read at setup.

## Review Focus

1. A plan saved with CRLF line endings counts phases the same as LF (Task 1 test).
2. A plan folder whose path contains a space (Tasks 1 and 3 tests use `with space.XXXXXX`).
3. A non-English phase heading (`### Fase 3`) still counts (Task 1 test).
4. A check command that ends in a `#` comment, or `cd`s, cannot change the checks after it (Task 8 test).
5. A second install run with our own links already present changes nothing (Task 6: the existing double run plus a `readlink` assertion).

## File Map

| File | Tasks |
| --- | --- |
| `config/config.json` (+ files `sync-config.py` writes) | 1 |
| `skills/planning-with-files/scripts/plan-paths.sh` | 1, 2, 3 |
| `…/check-complete.sh` | 1, 3 |
| `…/resolve-plan-dir.sh` | 1, 2 |
| `…/plan-summary.sh` | 1 |
| `…/set-active-plan.sh` → `…/list-plans.sh` | 1, 2 |
| `…/init-session.sh`, `…/plan-doctor.sh`, `skills/planning-with-files/SKILL.md` | 2, 5 |
| `…/phase-status.sh`, `…/ledger-append.sh`, `…/attest-plan.sh` | 2 (comments), 3 |
| `…/session-catchup.py`, `tests/test-session-catchup.sh` (deleted) | 5 |
| `hooks/plan-inject.sh` | 2 |
| `hooks/post-tool-use.sh`, `hooks/session-start.sh`, `hooks/json.sh`, `hooks/stop.sh` | 4 |
| `scripts/install-cursor.sh` | 6 |
| `skills/task-observer/scripts/new-observation.sh` | 7 |
| `orchestrator/src/{cli,graph,tools}.ts`, `orchestrator/test/graph.test.ts` | 8, 9 |
| `skills/ui-ux-pro-max/scripts/{core,design_system}.py`, `…/references/pro-rules.md` | 10 |
| Skill Markdown files, `hooks/contract.md` | 11 |
| `.github/workflows/tests.yml`, `.githooks/pre-push`, `scripts/sync-config.py`, `tests/*.sh` | 12 |
| `docs/repo-map.json` | 13 |

---

### Task 1: One phase counter for every script (#4, #17) + version bump

**Files:**
- Modify: `config/config.json` (`plugin.version` → `1.11.0`), then run sync
- Modify: `skills/planning-with-files/scripts/plan-paths.sh` (add `phase_counts`)
- Modify: `check-complete.sh:94-122`, `resolve-plan-dir.sh:255-279`, `plan-summary.sh`, `set-active-plan.sh:79-121` (all in `skills/planning-with-files/scripts/`)
- Test: `tests/test-plan-select.sh`

**Interfaces:**
- Produces: `phase_counts FILE...`, a POSIX sh function in `plan-paths.sh`. It runs one `awk` over all the files and prints one line per file: `TOTAL<TAB>COMPLETE<TAB>IN_PROGRESS<TAB>PENDING<TAB>FILE`.
- Its rules are `set-active-plan.sh`'s current `phase_status` awk, moved as-is:
  - one status per phase; a `**Status:**` line wins over a heading `[status]`;
  - fenced blocks are skipped and a trailing CR is stripped;
  - headings are `### Phase|Fase|المرحلة|阶段|階段 N`;
  - the previous file is finished on `FNR==1`.

- [ ] **Step 1: Write the failing tests** (append before the final `echo PASS` in `tests/test-plan-select.sh`)

```bash
CC="$ROOT/skills/planning-with-files/scripts/check-complete.sh"
# A finished plan with a fenced status example is finished: no block, and a new plan is injected.
F=$(mktemp -d "$TMP/with space.XXXXXX"); cd "$F"; git init -q
bash "$INIT" "Done" >/dev/null 2>&1; finish .planning/*-done/task_plan.md
printf '```\n**Status:** in_progress\n```\n' >> .planning/*-done/task_plan.md
set -- $(bash "$CC" --counts .planning/*-done/task_plan.md); [ "$1" = "$2" ] && [ "$3" = 0 ]
[ -z "$(echo '{}' | bash "$H/stop.sh" claude)" ]
bash "$INIT" "Next" >/dev/null 2>&1; bash "$H/plan-inject.sh" | grep -q "Task Plan: Next"
# Heading statuses, CRLF and a non-English heading count once per phase.
printf '# T\r\n## Phases\r\n### Phase 1: A [complete]\r\n### Phase 2: B [in_progress]\r\n### Fase 3: C\r\n- **Status:** pending\r\n' > "$F/crlf.md"
[ "$(bash "$CC" --counts "$F/crlf.md")" = "3 1 1 1" ]
sh "$ROOT/skills/planning-with-files/scripts/plan-summary.sh" "$F/crlf.md" | grep -q "phases: 1/3 complete"
sh "$ROOT/skills/planning-with-files/scripts/plan-summary.sh" "$F/crlf.md" | grep -q "Phase 2: B"
```

- [ ] **Step 2: Run the tests to see them fail**

Run: `bash tests/test-plan-select.sh`
Expected: exits non-zero at the `--counts` assertion (today it counts the fenced line).

- [ ] **Step 3: Implement**
  - **`check-complete.sh`:** replace lines 94-122 with one `phase_counts "$PLAN_FILE"` read into `TOTAL COMPLETE IN_PROGRESS PENDING`, and source `plan-paths.sh` at the top. Its `--counts` output stays space-separated, because `stop.sh:21` reads it.
  - **`resolve-plan-dir.sh`:**
    - Collect the candidate files with today's filters (not a symlink, valid slug, file exists) into `"$@"`.
    - Call `phase_counts` once and read its lines through a here-document, not a pipe, so `PLAN_COUNT` and `OPEN_PLAN` survive.
    - A plan is finished when `TOTAL > 0`, `IN_PROGRESS = 0` and `PENDING = 0`.
    - Delete `plan_is_finished`.
  - **`plan-summary.sh`:**
    - Print the `phases:` line from `phase_counts`.
    - In the awk, match phase starts with the same heading regex, and set `curprog` from a heading `[in_progress]` too.
  - **`set-active-plan.sh`:** delete `phase_status`. `--list` prints `C/T complete, I in_progress, P pending` from `phase_counts`.

- [ ] **Step 4: Run the tests to see them pass**

Run: `bash tests/test-plan-select.sh && bash tests/test-plan-dir.sh`
Expected: `PASS` twice.

- [ ] **Step 5: Measure the hot path**

In a scratch repo with 60 finished plans and 1 open plan, time 20 runs of `hooks/post-tool-use.sh claude`. Expected: under 30 ms per run (it was 144 ms), and the time stays flat as plans are added.

- [ ] **Step 6: Bump the version and commit**

Set `plugin.version` to `1.11.0` in `config/config.json`, then run `python3 scripts/sync-config.py`, then the full suite.

```bash
git add -A && git commit -m "planning: one phase counter for hooks, gate, summary and resolver"
```

(Every task commits with `git add -A`: `.planning/` and `docs/plans/` are git-ignored, so only the task's files go in.)

### Task 2: Remove the plan pointer; `list-plans.sh` (#5, #16 `is_within_root`)

**Files:**
- Modify: `plan-paths.sh` (move `is_within_root` and its `ROOT_REAL` cache here; read `${PWF_ROOT_PIN:-}`)
- Modify: `resolve-plan-dir.sh`. Delete `ACTIVE_FILE`, `resolve_from_active_file`, header step 4 and the call at line 301. Delete its own `is_within_root` copy (107-147).
- Rename: `git mv set-active-plan.sh list-plans.sh`. Keep `list_plans` (default, also `--list`) and `verify_root`, minus the pointer check. Delete `current_active`, `pointer_is_unsafe`, the set and show branches, the `[active]` marker and its own `is_within_root` copy.
- Modify: `init-session.sh:265-311`. Use `list-plans.sh --verify-root`, delete the pointer write and the "Active plan recorded" line, and keep the `export PLAN_ID` hint.
- Modify: `hooks/plan-inject.sh:30,42` (drop the `.active_plan` competing check), `plan-doctor.sh:57,98`, `SKILL.md:61`, and the resolution-order comments in `check-complete.sh:11`, `phase-status.sh:19`, `ledger-append.sh:10` and `attest-plan.sh:11`.
- Test: `tests/test-plan-select.sh`

- [ ] **Step 1: Write the failing test**

```bash
L="$ROOT/skills/planning-with-files/scripts/list-plans.sh"
cd "$(mktemp -d "$TMP/XXXXXX")"; git init -q
bash "$INIT" "One" >/dev/null 2>&1; bash "$INIT" "Two" >/dev/null 2>&1
[ ! -e .planning/.active_plan ]
out=$(sh "$L"); echo "$out" | grep -q -- "-one - " && echo "$out" | grep -q -- "-two - "
sh "$L" --verify-root
```

- [ ] **Step 2: Run it to see it fail**

Run: `bash tests/test-plan-select.sh`
Expected: fails at `[ ! -e .planning/.active_plan ]`.

- [ ] **Step 3: Implement the file changes above.**

- [ ] **Step 4: Verify**

Run: `git grep -nE 'set-active-plan|active_plan' -- ':!docs/specs'`
Expected: no output.
Then the full suite: all `PASS`.

- [ ] **Step 5: Commit** `planning: drop the shared plan pointer; list-plans.sh lists plans`

### Task 3: Writer scripts use the hooks' plan lookup (#6) + smaller attest write + one `json_escape` (#16) + a `phase-status` test (#18)

**Files:**
- Modify: `phase-status.sh` `resolve_plan_file`. Use `plan_file="$(sh "$RESOLVER" --plan-file)"`; refuse (return 1) unless `[ -f "$plan_file" ]`. Delete the cwd fallback.
- Modify: `ledger-append.sh` `resolve_plan_dir`. Use `dirname` of the `--plan-file` result. An empty result refuses.
- Modify: `attest-plan.sh` `resolve_plan_file` default branch. Use `--plan-file` and keep the ambiguity message. When the result is the bare `task_plan.md`, try `resolve_from_slug_cwd` first.
- Modify: `attest-plan.sh:197-284`. Write `"${attestation_file}.tmp.$$"`, then `mv -f` it into place, or print "Failed to write" and exit 1. Keep the three `[plan-attest] Locked/SHA-256/Hooks will block` lines.
- Modify: `plan-paths.sh`. Add `json_escape` (the identical `sed`+`tr` body from `check-complete.sh:146` / `ledger-append.sh:82`), and delete both copies.
- Test: `tests/test-plan-dir.sh`

- [ ] **Step 1: Write the failing tests** (append before `echo PASS`; `$R` is the pinned root plan from line 21)

```bash
cd "$(mktemp -d "$TMP/XXXXXX")"
PWF_PLAN_ROOT="$R" sh "$P/phase-status.sh" 1 complete
grep -q '^\*\*Status:\*\* complete' "$R/task_plan.md"
PWF_PLAN_ROOT="$R" sh "$P/ledger-append.sh" note "pinned" && [ -s "$R/ledger-main.jsonl" ]
PWF_PLAN_ROOT="$R" sh "$P/attest-plan.sh" >/dev/null && [ -f "$R/.attestation" ]
# phase-status edits only the named phase, and refuses bad input and ambiguity.
# (`! cmd` never trips set -e, so refusals use this helper.)
refuses() { if "$@" 2>/dev/null; then echo "FAIL: accepted: $*"; exit 1; fi; }
S=$(mktemp -d "$TMP/with space.XXXXXX"); cd "$S"; git init -q
bash "$P/init-session.sh" "Edit" >/dev/null 2>&1
sh "$P/phase-status.sh" 2 in_progress
[ "$(grep -c '\*\*Status:\*\* in_progress' .planning/*/task_plan.md)" = 2 ]
refuses sh "$P/phase-status.sh" 9 complete
refuses sh "$P/phase-status.sh" 1 done
bash "$P/init-session.sh" "Other" >/dev/null 2>&1
printf '### Phase 1\n**Status:** pending\n' > task_plan.md
refuses sh "$P/phase-status.sh" 1 complete
grep -q 'pending' task_plan.md
```

- [ ] **Step 2: Run to see it fail**

Run: `bash tests/test-plan-dir.sh`
Expected: `phase-status.sh` exits 1 ("did not resolve").

- [ ] **Step 3: Implement the file changes above.**

- [ ] **Step 4: Verify**

Run: `bash tests/test-plan-dir.sh && bash tests/test-ledger.sh && bash tests/test-plan-select.sh`
Expected: `PASS` ×3.
Then: `grep -c 'json_escape()' skills/planning-with-files/scripts/*.sh` lists 1 total (`plan-paths.sh`).

- [ ] **Step 5: Commit** `planning: writers act on the plan the hooks use; one json_escape`

### Task 4: Hooks: edit reminder, Cursor session start without Python, stop escaping (#9)

**Files:**
- Modify: `hooks/post-tool-use.sh:14`. Take the first `"file_path"` value from `$INPUT` with `sed -n 's/.*"file_path" *: *"\([^"]*\)".*/\1/p'`, then `case "${FILE##*/}" in task_plan.md|progress.md|findings.md)`. With no `file_path`, keep today's whole-input `case`.
- Modify: `hooks/json.sh`. As the first line of `escape_for_json`, add `s="${s//[$'\001'-$'\010'$'\013'$'\014'$'\016'-$'\037']/}"`. It is bash-only, so it still works when PATH is broken (`test-session-start.sh`).
- Modify: `hooks/session-start.sh:12-24`. Source `json.sh` and print `{"additional_context":"<escape_for_json CONTEXT>"}`. Delete the Python lookup and the false comment.
- Modify: `hooks/stop.sh:57-58`. Source `json.sh` and build `MSG` from the raw path, then `MSG="$(escape_for_json "$MSG")"`. Delete the inline `SHOWN` escaping.
- Test: `tests/test-plan-dir.sh`, `tests/test-cursor-hooks.sh`

- [ ] **Step 1: Write the failing tests**

In `test-plan-dir.sh` after line 15:

```bash
[ "$(echo '{"tool_input":{"file_path":"README.md","new_string":"see progress.md"}}' | PWF_REMIND_MINUTES=0 bash "$ROOT/hooks/post-tool-use.sh" claude)" != "{}" ]
[ "$(echo '{"tool_input":{"file_path":"docs/old-progress.md"}}' | PWF_REMIND_MINUTES=0 bash "$ROOT/hooks/post-tool-use.sh" claude)" != "{}" ]
```

In `test-cursor-hooks.sh` before `echo PASS`:

```bash
PY="$(command -v python3)"; B="$(mktemp -d)"
for c in /usr/bin/* /bin/*; do case "${c##*/}" in python*|py) ;; *) ln -sf "$c" "$B/" ;; esac; done
CURSOR_PROJECT_DIR="$P" PATH="$B" bash "$ROOT/hooks/session-start.sh" | "$PY" -I -c 'import json,sys; assert "ACTIVE PLAN" in json.load(sys.stdin)["additional_context"]'
printf '# T\001itle\n### Phase 1\n**Status:** pending\n' > "$P/task_plan.md"
CURSOR_PROJECT_DIR="$P" bash "$ROOT/hooks/session-start.sh" | "$PY" -I -c 'import json,sys; json.load(sys.stdin)'
```

- [ ] **Step 2: Run to see them fail**

Run: `bash tests/test-plan-dir.sh; bash tests/test-cursor-hooks.sh`
Expected: both fail (a `{}` reply, and no `additional_context` key).

- [ ] **Step 3: Implement the file changes above.**

- [ ] **Step 4: Verify**

Run the full suite: all `PASS`. Including `test-session-start.sh` (broken-PATH contract injection).

- [ ] **Step 5: Commit** `hooks: match the edited file, inject Cursor context without Python`

### Task 5: Delete `session-catchup.py` (#11)

**Files:**
- Delete: `skills/planning-with-files/scripts/session-catchup.py`, `tests/test-session-catchup.sh`
- Modify: `skills/planning-with-files/SKILL.md:23`. Keep "Recovery stops at the planning files." and delete the sentence after it.

- [ ] **Step 1:** Run `git rm` on the two files and edit `SKILL.md:23`.
- [ ] **Step 2: Verify**

Run: `git grep -n session-catchup -- ':!docs/specs'`
Expected: no output.
Then `bash tests/test-drift.sh && bash tests/test-repo-map.sh`: `PASS` ×2.

- [ ] **Step 3: Commit** `planning: remove session-catchup.py (no caller, wrong session on --replay)`

### Task 6: The Cursor installer leaves other skills alone (#7)

**Files:**
- Modify: `scripts/install-cursor.sh:58-66`
- Test: `tests/test-install-cursor.sh`

**Interfaces:**
- **Install** links `$link → $skill` only when `$link` does not exist, is a broken link, or already reads `$skill`.
- **Skip with a message** when it is a folder or file (as today), or a live link elsewhere: `skipped $link: it links to <target>; remove it to use this plugin's skill`.
- **The sweep** removes `[ -L "$link" ] && [ ! -e "$link" ]` only when `readlink "$link"` ends in `/skills/${link##*/}`.

- [ ] **Step 1: Write the failing test**

Put this right after the `ln -s /old/clone/skills/gone …` line:

```bash
mkdir -p "$HOME/other/brainstorming"; ln -s "$HOME/other/brainstorming" "$HOME/.cursor/skills/brainstorming"
ln -s /nonexistent/myskill "$HOME/.cursor/skills/myskill"
```

Add these two checks twice: after the second `install-cursor.sh` run (line 13), and after the `--uninstall` run (line 28).

```bash
[ "$(readlink "$HOME/.cursor/skills/brainstorming")" = "$HOME/other/brainstorming" ]
[ -L "$HOME/.cursor/skills/myskill" ]
```

- [ ] **Step 2: Run to see it fail**

Run: `bash tests/test-install-cursor.sh`
Expected: fails at the `brainstorming` `readlink` check.

- [ ] **Step 3: Implement the change in `install-cursor.sh`.**
- [ ] **Step 4: Verify** — `bash tests/test-install-cursor.sh` prints `PASS` (the existing stale-link and moved-clone checks still pass).
- [ ] **Step 5: Commit** `install-cursor: never replace or delete another skill's link`

### Task 7: task-observer: Windows roots and an archive-sweep test (#8, #18)

**Files:**
- Modify: `skills/task-observer/scripts/new-observation.sh:42` → `(/*|[A-Za-z]:[/\\]*) ;;`
- Test: `tests/test-observer.sh`

- [ ] **Step 1: Write the failing tests** (before the final `echo PASS`)

```bash
out=$(cd "$T" && PWF_OBSERVE_ROOT='C:/obs' bash "$S/new-observation.sh" x 2>&1) || true
case $out in *ABSOLUTE*) fail "new-observation.sh refused a drive-letter root" ;; esac
# Entries resolved before today move to archive/; one resolved today stays.
log="$d/observation-log"
p3=$(bash "$S/new-observation.sh" old-done)
printf -- '---\nid: %s\ntitle: old\nstatus: actioned\nresolved: 2020-01-01\nsiblings_checked: "none"\n---\n' "$(basename "$p3" | cut -c1-4)" > "$p3"
p4=$(bash "$S/new-observation.sh" done-today)
printf -- '---\nid: %s\ntitle: today\nstatus: actioned\nresolved: %s\nsiblings_checked: "none"\n---\n' "$(basename "$p4" | cut -c1-4)" "$(date +%F)" > "$p4"
bash "$S/new-observation.sh" after-sweep >/dev/null
[ -f "$log/archive/$(basename "$p3")" ] && [ ! -e "$p3" ] && [ -f "$p4" ] || fail "archive sweep"
```

(`date +%F` matches `new-observation.sh:52`.)

- [ ] **Step 2: Run to see it fail**

Run: `bash tests/test-observer.sh`
Expected: `FAIL: new-observation.sh refused a drive-letter root`.

- [ ] **Step 3: Implement the one-line change.**
- [ ] **Step 4: Verify** — `bash tests/test-observer.sh` prints `PASS`.
- [ ] **Step 5: Commit** `task-observer: accept drive-letter roots in new-observation.sh`

### Task 8: Orchestrator: honest exit code, safe joined checks, visible commands (#1, #2, #3)

**Files:**
- Modify: `orchestrator/src/cli.ts:71-74`. Add `process.exitCode = end.outcome === "done" ? 0 : 1;`.
- Modify: `orchestrator/src/graph.ts:10`. Use `verify: z.string().regex(/\S/, "a check command is required").describe(…)`.
- Modify: `orchestrator/src/graph.ts:94`. Export `allChecks`, and join with `.map((v) => \`(${v}\n)\`).join(" && ")`.
- Modify: `orchestrator/src/graph.ts:159`. The saved plan file is `plan.markdown` followed by:
  - a heading `## Checks this plan runs`;
  - the line `Each task is committed only when its command exits 0:`;
  - one numbered line per task, ``<n>. <title>: `<verify>` ``.

  `state.plan.markdown` is unchanged.
- Test: `orchestrator/test/graph.test.ts`

- [ ] **Step 1: Write the failing tests**
  - **`a stopped cli run exits 1`:**
    - Change the test at :150-159 to `spawnSync("node", [cli, "--root", root, "--auto", "x"])`.
    - Assert `.status` is `1` on the non-git root.
    - Keep both `.gitignore` assertions.
  - **`joined checks keep each command's cd and comment to itself`:**
    - Make a temp dir holding `sub/` and `top.txt`.
    - Use `const plan = (...v: string[]) => ({ title: "p", markdown: "", constraints: "", tasks: v.map((verify) => ({ title: verify, brief: "", verify })) })`.
    - `await shell(dir, allChecks(plan("cd sub && true", "test -f top.txt # why", "false")))` gives `ok: false`.
    - The same call without `"false"` gives `ok: true`.
  - **`a failed commit stops the run`:**
    - Call `setup({}, async (c) => c.startsWith("git add") ? { ok: false, output: "hook rejected" } : cleanRepo(c))`.
    - After `toApprovedPlan()`, the outcome is `"stopped"`, `failure` contains `Could not commit: hook rejected`, and `calls` has no `"review"`.
  - **`a step that throws resumes at that step`:**
    - `implement` throws `new Error("boom")` the first time only.
    - `await expect(toApprovedPlan()).rejects.toThrow("boom")`, then `await step(null)`.
    - The outcome is `"done"` and `calls.filter((c) => c === "plan")` has length 1.
  - **`a blank check fails plan validation`:** `Task.safeParse({ title: "t", brief: "b", verify: "  " }).success` is `false`.
  - **`the saved plan lists every task's check command`:** after `toApprovedPlan()`, the plan file under `paths.plans` contains ``1. t1: `check-1` `` and ``2. t2: `check-2` ``.
  - **Existing expectations:** replace each `"shell check-1 && check-2"`, and the fake shell's `command === "check-1 && check-2"` at :241, with the new joined string (find them with `grep -n "check-1 && check-2" test/graph.test.ts`).

- [ ] **Step 2: Run to see them fail**

Run: `cd orchestrator && npm ci && npm run check`
Expected: the 4 new or changed tests fail.

- [ ] **Step 3: Implement the file changes above.**
- [ ] **Step 4: Verify** — run `npm run check`; tsc is clean and every test passes. Then `bash tests/test-orchestrator.sh` prints `PASS`.
- [ ] **Step 5: Commit** `orchestrator: exit 1 when stopped, isolate joined checks, show checks in the plan`

### Task 9: Orchestrator: no hangs, no repeated work (#10, #20)

**Files:**
- Modify: `orchestrator/src/tools.ts:50`. Add `stdio: ["ignore", "pipe", "pipe"]` to `spawn`.
- Modify: `orchestrator/src/cli.ts:31`. After `createInterface`, add `rl.on("SIGINT", () => process.kill(process.pid, "SIGINT"));`.
- Modify: `orchestrator/src/cli.ts:48`. Use `return /^y(es)?$/i.test(a) || a || reply(p);` (an empty reply asks again).
- Modify: `orchestrator/src/graph.ts`:
  - delete `summary` (:85);
  - `implement` awaits `deps.implement` and returns `{}` (:163);
  - `debug` keeps a local `summary` and returns only `tried` (:175-178);
  - `checkAll` returns `{}` without running anything when the task that just passed already ran exactly this command (:180-182).
    - With `const all = allChecks(s.plan!)` and `const last = s.plan!.tasks.at(-1)!`, skip when `last.verify === all || allChecks({ ...s.plan!, tasks: [last] }) === all`.
    - The second clause covers a one-task plan.
- Test: `orchestrator/test/graph.test.ts`

- [ ] **Step 1: Write the failing tests**
  - **`a check gets no stdin`:** `expect(await shell(dir, "read x; echo got", 3)).toEqual({ ok: true, output: "got\n" })`.
  - **Expected call lists** (with `J = "shell (check-1\n) && (check-2\n)"`):
    - In `turns review findings…` (:96), `calls.slice(-3)` becomes `[J, "implement Address review findings", J]`. Its `review` override pushes nothing.
    - In `re-runs every check…` (:240-252), `calls.slice(-5)` becomes `["shell check-2", J, "implement Fix checks that a later task broke", J, "review"]`.
    - Task 8 already switched that test's fake-shell comparison to the new joined string.
- [ ] **Step 2: Run to see them fail** — `npm run check`: those tests fail, and the stdin test times out at 3 s.
- [ ] **Step 3: Implement the file changes above.**
- [ ] **Step 4: Verify**
  - `npm run check`: every test passes.
  - By hand, in a real terminal: start a run in a clean git repo with one commit, and press Ctrl+C during a step. The process ends at once with exit code 130.
  - Pressing Enter alone at an approval prompt asks again.
- [ ] **Step 5: Commit** `orchestrator: close check stdin, stop on Ctrl+C, skip a duplicate check run`

### Task 10: ui-ux-pro-max: delete dead and repeated code (#15)

**Files:**
- Modify: `skills/ui-ux-pro-max/scripts/core.py`. Delete:
  - `WEB_STACKS` (:134);
  - `STACK_CURRENT_APPLICABILITY` (:149-172);
  - `_search_csv` (:466-470);
  - the `diagnostics` parameter of `search` (:755) and `search_stack` (:951), with their `if diagnostics:` blocks (:843-844, :991-992).
- Modify: `skills/ui-ux-pro-max/scripts/design_system.py`:
  - **Duplicate search:** delete the `"product"` entry from `SEARCH_CONFIG` (:40).
  - **Unused fallback:** replace the fallback scoring (:449-468) with `return results[0]`.
  - **Second CLI:** delete `__main__` (:1656-1668).
  - **Own loaders:** `_load_reasoning`/`_load_styles` use `list(_load_csv(path))` (import `_load_csv` from `core`; keep the `exists()` guards). `_load_landing_patterns` reads its rows the same way.
  - **One checklist:** add a module constant `PRE_DELIVERY_CHECKLIST`, the 10 items at :1391-1400 without the `- [ ] ` prefix, and render it in all three places (:798-808, :929-937, :1384-1400).
- Modify: `references/pro-rules.md:64`. Drop " — the only one".

- [ ] **Step 1: Capture the baseline**

```bash
S=skills/ui-ux-pro-max/scripts; O="$(mktemp -d)"
for q in "saas dashboard" "fintech mobile app" "portfolio landing"; do
  python3 -I $S/search.py "$q" --design-system; python3 -I $S/search.py "$q" --design-system -f markdown
done > "$O/before.txt"
python3 -I $S/search.py glassmorphism --domain style >> "$O/before.txt"
python3 -I $S/search.py "useEffect cleanup" --stack react >> "$O/before.txt"
python3 -I $S/search.py "serif headings" --domain google-fonts >> "$O/before.txt"
```

- [ ] **Step 2: Delete everything except the checklist change**

Rerun Step 1 into `after.txt`, then `diff before.txt after.txt`.
Expected: no output.

- [ ] **Step 3: Make the checklist change**

Rerun into `after2.txt` and run `diff`.
Expected: only checklist lines change. ASCII and markdown each gain 3 items and match MASTER.md's wording.

- [ ] **Step 4: Verify**

Run: `bash tests/test-ui-ux.sh && bash tests/test-drift.sh`
Expected: `PASS` ×2.
Then: `git grep -nE '_search_csv\b|WEB_STACKS|STACK_CURRENT_APPLICABILITY|diagnostics='` has no output.

- [ ] **Step 5: Commit** `ui-ux-pro-max: remove dead code, the double product search and two checklist copies`

### Task 11: Skill text: one rule each, less repeated text, shorter descriptions (#12, #13, #14, descriptions)

**Files and exact edits:**
- **`skills/ponytail/SKILL.md:38`:** delete ` Trivial changes need none.`
- **`skills/requesting-code-review/SKILL.md:10`:** delete `after each task in subagent-driven development, `.
- **`skills/requesting-code-review/code-reviewer.md`:**
  - `:158` becomes `[Optimization opportunities, documentation polish]`;
  - delete `### Recommendations` and its line (:166-167);
  - delete `Recommendations, ` from `:194`.
- **`hooks/contract.md:25-34`:** replace the section body with: ``For multi-step work, use `planning-with-files`: its `.planning/<id>/` files hold the plan, and that `progress.md` is the session log, not the SDD ledger.``
- **Running rules:** move the merged running rules into a new `## Running rules` section at the top of `skills/subagent-driven-development/references/run-ledger.md`. That covers `subagent-driven-development/SKILL.md:12-32` and `executing-plans/SKILL.md:18-38`: Narration, Continuous execution, Rulings not stalls (keep both skills' sentences), and the four stops. Each `SKILL.md` keeps one line: `Running rules (narration, continuous execution, rulings, the four stops): [references/run-ledger.md](…) — read it before the first task.`
- **Placeholder lists:**
  - In `task-reviewer-prompt.md:208-225` and `re-review-prompt.md:119-131`, delete the `**Placeholders:**` list and the `**…returns:**` paragraph.
  - First confirm each placeholder's meaning is stated in the prompt block's bracket hint, `SKILL.md:190-205` or `references/fix-loop.md`.
  - Move any meaning stated nowhere else into its bracket hint.
- **Unrunnable example:** delete `skills/systematic-debugging/condition-based-waiting-example.ts` and the sentence at `condition-based-waiting.md:82`.
- **Descriptions** (frontmatter `description:`):
  - **verification-before-completion:** `Use when about to claim work is complete, fixed, or passing, before committing or creating PRs`
  - **receiving-code-review:** `Use when receiving code review feedback, before implementing suggestions, especially if feedback seems unclear or technically questionable`
  - **using-git-worktrees:** `Use when starting feature work that needs isolation from the current workspace, or before executing implementation plans`
  - **ui-ux-pro-max:** drop the leading `UI/UX design intelligence for web, mobile and desktop. ` and start at `Use when designing…`

- [ ] **Step 1: Record the starting measurements**

```bash
CLAUDE_PLUGIN_ROOT=$PWD bash hooks/superpowers-session-start.sh claude </dev/null | wc -c   # 3243
```

The description total comes from `test-drift.sh`'s awk at :229-231 (3728).

- [ ] **Step 2: Make the edits above.**

- [ ] **Step 3: Verify**

Run: `bash tests/test-drift.sh && bash tests/test-single-copy.sh && bash tests/test-session-start.sh`
Expected: `PASS` ×3. Session start is under 3000 chars and the description total is ≤ 3380.
Then: `git grep -n "Trivial changes need none\|condition-based-waiting-example"` has no output.

- [ ] **Step 4: Commit** `skills: settle three contradicting rules, drop copied text, trim descriptions`

### Task 12: Tests and CI do less work and clean up (#19)

**Files:**
- **`.github/workflows/tests.yml:2`:** `on: { push: { branches: [main] }, pull_request: {} }` (written as YAML blocks).
- **`.githooks/pre-push:4`:** `[ -z "$(git status --porcelain)" ] || { echo "pre-push: commit, stash or remove your changes first (untracked files too); the checks run on the working tree."; exit 1; }`
- **`tests/test-drift.sh:77-79`:** delete the placeholder loop. It never runs: `grep -ohE '\`[[{][A-Z_]+[]}]\`' skills/*/SKILL.md` matches nothing.
- **`scripts/sync-config.py`:** add `--dump`. It prints `path<TAB>item` for every path that `--get` accepts, using the same items `--get` prints (dicts recursed). Document it in the docstring.
- **`tests/lib.bash`:** `CONFIG_DUMP="$(python3 -I scripts/sync-config.py --dump)"`, and `get` becomes an `awk -F'\t'` filter over it. Both callers (`test-drift.sh:9`, `test-single-copy.sh:5`) already `cd` to the repo root before sourcing.
- **Temporary folders:** add `TMP=$(mktemp -d); trap 'rm -rf "$TMP"' EXIT`, and create every other temp folder under `$TMP`, in `test-repo-map.sh` (:9, :47), `test-install-cursor.sh` (:7 `HOME="$TMP/home"`, :25, :32), `test-cursor-hooks.sh` (:5-6), `test-session-start.sh` (:5) and `test-ui-ux.sh` (:6).

- [ ] **Step 1: Write the failing checks**

In `test-config.sh`, before its end:

```bash
. tests/lib.bash
[ "$(get plugin.version)" = "$(python3 -I scripts/sync-config.py --get plugin.version)" ]
[ "$(get settings.hooks)" = "$(python3 -I scripts/sync-config.py --get settings.hooks)" ]
```

(It first `cd`s to the repo root; check that line exists.)

- [ ] **Step 2: Run to see it fail** — `bash tests/test-config.sh` fails because there is no `--dump`.
- [ ] **Step 3: Implement the file changes above.**
- [ ] **Step 4: Verify**
  - `n=$(ls -d ${TMPDIR:-/tmp}/tmp.* 2>/dev/null | wc -l)`, then the full suite, then the same count. Expected: unchanged.
  - `time bash tests/test-drift.sh`: about 0.7 s faster than before (2.5 s).
  - `touch x.tmp && bash .githooks/pre-push; rm x.tmp`: exits 1 with the new message.
- [ ] **Step 5: Commit** `tests: one config read, clean temp folders, CI once per PR push`

### Task 13: Rebuild the repo map, run everything, push

- [ ] **Step 1: Rebuild and republish the map**
  1. Check that `python3 scripts/repo-map.py --fingerprint` differs from `docs/repo-map.json`'s `fingerprint`.
  2. Build the page: `python3 scripts/repo-map.py <scratchpad>/repo-map.html`.
  3. Republish it to the `url` in `docs/repo-map.json` with the Artifact tool (same URL).
  4. Run `python3 scripts/repo-map.py --record`.
- [ ] **Step 2: Full suite** — `for t in tests/*.sh; do bash "$t" || exit 1; done` gives all `PASS`.
- [ ] **Step 3: Size check**

Run `git diff --shortstat origin/main...HEAD` and report the net line change. Expect about 1,400 lines fewer. If it is far less, name the task that kept code.
- [ ] **Step 4: Commit and push**

```bash
git add docs/repo-map.json && git commit -m "repo map: republish after the audit fixes"
git push -u origin claude/epic-albattani-fx5imt
```
