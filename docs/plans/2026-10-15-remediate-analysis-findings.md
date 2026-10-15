# Remediate Speed / Accuracy / Token / Size Findings Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use projects:subagent-driven-development (recommended) or projects:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Fix the two accuracy bugs, make the planning hooks do what the docs promise, and delete the ~135 KB standalone hook stack that no supported install runs.

**Architecture:** Three orchestrator fixes (review summary, brainstorm notes, prompt caching). Two plugin hooks gain the checks that today only exist in the standalone injector (attestation at session start, completion gate at stop), sharing one helper in `hooks/planning-env.sh`. Then `plan-doctor.sh` diagnoses the real hooks, the standalone stack is deleted, and two new drift checks stop it from coming back.

**Tech Stack:** bash/POSIX sh hooks and scripts, Python 3.6-compatible `scripts/sync-config.py`, TypeScript + LangGraph.js + vitest in `orchestrator/`.

**Spec:** the Findings section below (from the 2026-10-15 analysis). Before Task 1, run `bash skills/planning-with-files/scripts/init-session.sh "Remediate analysis findings"` and set its `Plan file:` line to this file.

## Findings (evidence, verified 2026-10-15 on 5ff6b09)

| # | Finding | Evidence | Task |
| --- | --- | --- | --- |
| F1 | The final review is told to "read the files git status lists", but every task is committed before review, so `git status` is empty when the 8,000-char diff is cut | `orchestrator/src/tools.ts:36`, `workers.ts` review prompt, `graph.ts` verify node commits with `git add -A` | 1 |
| F2 | Each brainstorm round is a fresh model call with read tools, so the model re-explores the project every question | `workers.ts` `claudeCodeArgs` (`--no-session-persistence`), brainstorming SKILL.md offers to look at the codebase | 2 |
| F3 | The API-key path (`--model anthropic:…`) sends the ~10K-char skill system prompt uncached on every agent turn | `workers.ts` `langchain()`; `anthropicPromptCachingMiddleware` ships in installed `langchain@1.5.16` | 3 |
| F4 | `init-session.sh --autonomous/--gated` attests the plan, but no plugin hook checks the attestation; only `inject-plan.sh` did | `hooks/user-prompt-submit.sh` injects unconditionally; check lives at `inject-plan.sh:1007-1081` | 4 |
| F5 | `--gated` / `PWF_GATE_CAP` do nothing in plugin installs: `hooks/stop.sh` runs only `check-complete.sh --counts`; `--gate` is reached only via `skill-hook.sh` → `gate-stop.sh` | `hooks/stop.sh:13`; running `check-complete.sh --gate` on a gated plan does print a block | 5 |
| F6 | `plan-doctor.sh` diagnoses `inject-plan.sh`, not the hooks that run | `plan-doctor.sh:66-151` | 6 |
| F7 | Standalone hook stack (~135 KB, ~20% of tracked bytes) runs in no supported install: SKILL.md frontmatter hooks exit when `CLAUDE_PLUGIN_ROOT` is set; Codex/Cursor run plugin hooks; the unified-plugin spec says "No pre-tool hook in any tool". The Python/shell equivalence test passes vacuously once the files are gone | `skills/planning-with-files/SKILL.md:9-33`, `docs/specs/2026-10-14-unified-plugin-design.md`, `tests/test-plan-dir.sh:19-25` | 7 |
| F8 | ~27 upstream issue-number tags and one non-existent `commands/plan-attest.md` mention in shipped scripts | `git grep -nE '#[0-9]{3}([^0-9]|$)' -- hooks skills` | 8 |

**Deliberately unchanged (checked, not worth code):** hook latency (2–36 ms), test suite (~7 s warm), git history (695 KB), merging `executing-plans` with `subagent-driven-development` (2.6 KB overlap, never loaded together), `session-catchup.py` (runs only on explicit request), the session-start budget measuring only the contract (plan summary is already capped by `PWF_INJECT_BYTES`).

## Global Constraints

- Once per clone: `git config core.hooksPath .githooks`; every `tests/*.sh` passes before each push.
- `plugin.version` in `config/config.json`: `1.5.7` → `1.6.0`, done once in Task 4 (first task touching `skills/`/`hooks/`/`scripts/`), then `python3 scripts/sync-config.py`.
- Never hand-edit files `sync-config.py` writes (manifests, marketplaces, `hooks/hooks.json`, `docs/settings.md`, README install block); change `config/config.json` and sync.
- Every config setting must still be read by some script, and every setting a script reads must be in config (`test-drift.sh`).
- Scripts stay executable and Python 3.6-compatible; `skills/*/scripts/*.sh` stay POSIX `sh`; `hooks/*.sh` stay bash.
- User-visible hook text starts with `[planning-with-files]`; hooks always exit 0.
- No literal `.planning` added to new code; derive paths from `PLAN_FILE` / `PWF_PLAN_ROOT` as `check-complete.sh` does.
- Orchestrator changes need no version bump; verify with `cd orchestrator && npm run check` (Node 22.18+).

## Review Focus

1. Cursor `stop` with a gated plan: Cursor rejects `{"decision":…}`; it must get `{"followup_message": …}`. Test in Task 5.
2. Gated plan whose gate allows the stop (stall/cap): stop.sh must not fall through and block again with the old "Task incomplete" message. Test in Task 5.
3. A plan dir path containing a space (attestation and `.mode` reads must be quoted). Test in Task 4.
4. A `.planning/<id>/` plan with no `.mode` of its own but a project-root `.mode` containing `autonomous` is still enforced (root `.mode` is a floor). Test in Task 4.
5. `plan-doctor.sh` run through a symlinked skill folder (the Cursor install) must still find `hooks/`. Test in Task 6.

---

### Task 1: Review sees every changed file even when the diff is cut

**Files:**
- Modify: `orchestrator/src/tools.ts:34-39` (`changes`)
- Modify: `orchestrator/src/workers.ts` (`review` prompt text)
- Test: `orchestrator/test/graph.test.ts`

**Interfaces:**
- Produces: `changes(root, base)` output ends with `git diff --stat ${base}` then `git status --short`.

- [ ] **Step 1: Write the failing test** `test("the review's changes end with a summary of every changed file, even when the diff is cut", …)`: in a temp git repo (same setup as the existing test "the review's changes include new, untracked files"), commit a base, then commit `big.txt` larger than `settings.outputChars` plus `small.txt`; call `changes(root, base)`; assert `output` starts with `[cut to the last`, contains `big.txt |` and `small.txt |`.
- [ ] **Step 2: Run** `cd orchestrator && npx vitest run -t "summary of every changed file"` → FAIL (no `|` stat lines).
- [ ] **Step 3: Implement**: in `changes`, insert `git diff --stat ${base};` before `git status --short`; update the review prompt header to `Changes (the diff, then a per-file summary; if the diff is cut, read the files the summary lists):`.
- [ ] **Step 4: Run** `npm run check` → PASS.
- [ ] **Step 5: Commit** `git commit -m "Orchestrator review: list every changed file after a cut diff"`.

### Task 2: Brainstorm rounds reuse what earlier rounds learned

**Files:**
- Modify: `orchestrator/src/graph.ts` (`Deps.brainstorm`, `State`, `brainstorm` node)
- Modify: `orchestrator/src/workers.ts` (`Brainstorm` schema, `brainstorm` prompt)
- Test: `orchestrator/test/graph.test.ts` (also add `notes: null` to the `setup()` fake's returns)

**Interfaces:**
- Produces: `Deps.brainstorm(input: { request; answers; feedback; notes: string | null }) → { question; topic; spec; notes: string | null }`; `State.notes: string | null` (default `null`).

- [ ] **Step 1: Write the failing test** `test("each brainstorm round gets the notes the previous round wrote", …)`: override `brainstorm` to record `notes` and return `{ question: "Which pages?", …, notes: "uses React" }` first, then a spec with `notes: null`; run `step({request})`, `step(resume "all")`; assert recorded notes `toEqual([null, "uses React"])`.
- [ ] **Step 2: Run** `npx vitest run -t "notes the previous round"` → FAIL (type error / `undefined`).
- [ ] **Step 3: Implement**: schema field `notes: z.string().nullable().describe("Project facts you looked up this round that a later round needs (files, conventions); the next round gets these instead of re-reading. Null if none")`; node passes `s.notes` and stores `notes: r.notes ?? s.notes`; prompt appends `\n\nYour notes from earlier rounds; don't re-read what they cover:\n${notes}` when non-null.
- [ ] **Step 4: Run** `npm run check` → PASS.
- [ ] **Step 5: Commit** `git commit -m "Orchestrator brainstorm: carry project notes between rounds"`.

### Task 3: Cache the system prompt on the Anthropic API path

**Files:**
- Modify: `orchestrator/src/workers.ts` (`langchain()`: both `createAgent` calls)

- [ ] **Step 1: Implement**: import `anthropicPromptCachingMiddleware` from `langchain`; pass `middleware: [anthropicPromptCachingMiddleware({ unsupportedModelBehavior: "ignore" })]` to both `createAgent` calls (`"ignore"` keeps Ollama runs quiet; defaults for ttl/minMessages stay).
- [ ] **Step 2: Run** `npm run check` → PASS. No unit test: the middleware only acts on a live `ChatAnthropic` call.
- [ ] **Step 3: Commit** `git commit -m "Orchestrator: cache the skill system prompt on the Anthropic API path"`.

### Task 4: Session start refuses unattested or changed autonomous plans

**Files:**
- Modify: `hooks/planning-env.sh` (add helper)
- Modify: `hooks/user-prompt-submit.sh` (before the `ACTIVE PLAN` echo)
- Modify: `config/config.json` (`plugin.version` → `1.6.0`), then sync
- Test: `tests/test-plan-dir.sh`

**Interfaces:**
- Produces: `plan_mode_has <plan_file> <ERE>` in `hooks/planning-env.sh`: exit 0 when `"$(dirname "$plan_file")/.mode"` or `"${PWF_PLAN_ROOT:-.}/.mode"` matches `grep -qE "<ERE>"`, else 1 (same files as `check-complete.sh` guard 1).

| Condition (only when `plan_mode_has "$PLAN_FILE" 'autonomous\|gate'`) | Output, nothing else injected |
| --- | --- |
| Neither `<plan-dir>/.attestation` nor `<plan-dir>/.plan-attestation` exists | `[planning-with-files] Autonomous plan is not attested; nothing injected. Run sh scripts/attest-plan.sh after approving it.` |
| SHA-256 of `task_plan.md` (`sha256sum`, else `shasum -a 256`, leading `\` stripped) ≠ the first existing attestation file's whitespace-stripped content | `[planning-with-files] [PLAN TAMPERED — injection blocked] task_plan.md changed since it was attested. Run sh scripts/attest-plan.sh to approve the current contents, or restore it from git.` |

- [ ] **Step 1: Write the failing tests** (new block in `tests/test-plan-dir.sh`, in a temp dir whose name contains a space): `init-session.sh --autonomous "Auto"` → hook output has `ACTIVE PLAN`; append a line to its `task_plan.md` → output has `PLAN TAMPERED` and no `ACTIVE PLAN`; `sh attest-plan.sh` → `ACTIVE PLAN`; delete `.attestation` → `not attested`; a plain `init-session.sh "Plain"` plan plus `echo autonomous > .mode` at the project root → `not attested`.
- [ ] **Step 2: Run** `bash tests/test-plan-dir.sh` → FAIL at the tampered assertion.
- [ ] **Step 3: Implement** the helper and the table above in `user-prompt-submit.sh`; bump the version; `python3 scripts/sync-config.py`.
- [ ] **Step 4: Run** `bash .githooks/pre-push` → all checks pass.
- [ ] **Step 5: Commit** `git commit -m "SessionStart hook enforces plan attestation in autonomous mode"`.

### Task 5: Stop hook runs the completion gate for gated plans

**Files:**
- Modify: `hooks/stop.sh`
- Test: `tests/test-plan-dir.sh`

**Interfaces:**
- Consumes: `plan_mode_has` (Task 4).

- [ ] **Step 1: Write the failing tests** with `init-session.sh --gated "Gate"` (its Phase 1 is `in_progress`): `echo '{}' | stop.sh claude` matches `"decision":"block".*Gated plan incomplete`; `echo '{"stop_hook_active": true}' | stop.sh claude` is empty; the next `echo '{}' | stop.sh claude` (gate counted 1 block, ledger unchanged) is empty, not `Task incomplete`; after `echo 0 > <plan-dir>/.stop_blocks`, `echo '{}' | stop.sh` (Cursor) starts with `{"followup_message":` and contains `Gated plan incomplete`. Existing non-gated stop tests stay unchanged.
- [ ] **Step 2: Run** `bash tests/test-plan-dir.sh` → FAIL (gets `Task incomplete`).
- [ ] **Step 3: Implement**: read stdin once (`[ -t 0 ] || INPUT="$(cat)"`) and make the existing `stop_hook_active` grep read `$INPUT`. After the `IN_PROGRESS -eq 0` exit, if `plan_mode_has "$PLAN_FILE" gate`: pipe `$INPUT` to `bash "$SKILL_SCRIPTS/check-complete.sh" --gate "$PLAN_FILE"`; when its output starts with `{"decision":"block"`, print it as-is for `claude`, or for Cursor with `sed 's/^{"decision":"block","reason":/{"followup_message":/'`; then `exit 0` either way, so the gate alone decides for gated plans.
- [ ] **Step 4: Run** `bash .githooks/pre-push` → pass.
- [ ] **Step 5: Commit** `git commit -m "Stop hook runs the completion gate for gated plans"`.

### Task 6: plan-doctor diagnoses the hooks that actually run

**Files:**
- Modify: `skills/planning-with-files/scripts/plan-doctor.sh` (sections `[3] hook injection` and `[6] hook latency`; `SCRIPT_DIR` uses `pwd -P`)
- Modify: `config/config.json` (`settings.internal`: drop `PWF_SESSION_ID`, its only reader is the removed session-isolation warning), then sync
- Test: `tests/test-plan-dir.sh`

- [ ] **Step 1: Write the failing tests**: in an `init-session.sh` plan dir, `sh plan-doctor.sh` output contains `emits plan context`; the same through a symlink (`ln -s "$ROOT/skills/planning-with-files" "$TMP/linked"; sh "$TMP/linked/scripts/plan-doctor.sh"`); for the tampered autonomous plan from Task 4 it contains `re-approve`.
- [ ] **Step 2: Run** `bash tests/test-plan-dir.sh` → FAIL.
- [ ] **Step 3: Implement**: hooks dir = `$SCRIPT_DIR/../../../hooks`; run `bash "$HOOKS/user-prompt-submit.sh"` and classify its output: `*ACTIVE PLAN*` → ok `injection: emits plan context (N bytes)`; `*PLAN TAMPERED*` → warn with `re-approve`; `*not attested*`, `*Ambiguous plan*`, `*PWF_PLAN_ROOT is not*`, `*PLAN_ID does not name*`, `*Multiple plans*` → warn with the existing advice; empty → fail when a plan resolves (`PLANNING_DISABLED=1` or dark hooks), else ok; anything else → warn. No hooks dir → warn `hooks/ not found beside this skill`. Latency times the same hook. Drop the session-isolation arm.
- [ ] **Step 4: Run** `bash .githooks/pre-push` → pass.
- [ ] **Step 5: Commit** `git commit -m "plan-doctor checks the plugin's SessionStart hook"`.

### Task 7: Delete the standalone hook stack

**Files:**
- Delete: `skills/planning-with-files/scripts/{skill-hook.sh,inject-plan.sh,inject-plan.py,gate-stop.sh}`
- Modify: `skills/planning-with-files/SKILL.md` (remove the whole `hooks:` frontmatter block, lines 9-33)
- Modify: `tests/test-plan-dir.sh` (remove the inject-plan.py/.sh equivalence loop, lines 19-25)
- Modify: `config/config.json`: remove settings `PWF_PLAN_GUARD`, `PWF_FAST_PATH`, `PWF_PRETOOL`; `internal` → `["PWF_ROOT_PIN"]`; `PWF_INJECT` text drops "Running inject-plan.sh yourself, smart opts into the summary."; then sync
- Modify: `init-session.sh` (remove `gen_nonce` and the `.nonce` write; only the deleted injector read it), `attest-plan.sh` (`--show` stops printing `Nonce:`)
- Modify comments naming deleted files: `check-complete.sh:167`, `set-active-plan.sh:24`, `resolve-plan-dir.sh:97`, `init-session.sh:154`, `ledger-summary.sh:21`, `hooks/user-prompt-submit.sh:15,40`
- Test: `tests/test-drift.sh`

- [ ] **Step 1: Add the drift check** next to the "A path renamed in config/config.json" check: for each basename in `git diff --name-only --diff-filter=D "$base" -- hooks skills scripts`, `git grep -nwF` over `skills hooks scripts config tests README.md AGENTS.md docs/README.md` must find nothing, else `fail "<name> was deleted; the lines above still name it"`.
- [ ] **Step 2: Delete the files, then run** `bash tests/test-drift.sh` → FAIL listing the lines above.
- [ ] **Step 3: Make every listed edit**, sync, and confirm `git grep -nE 'inject-plan|skill-hook|gate-stop|\.nonce' -- skills hooks scripts config tests` is empty.
- [ ] **Step 4: Run** `bash .githooks/pre-push` → pass; `git ls-files | xargs cat | wc -c` drops by ~135 KB.
- [ ] **Step 5: Commit** `git commit -m "Remove the standalone skill-hook stack no install runs"`.

### Task 8: Drop upstream issue tags and dead paths from shipped scripts

**Files:**
- Modify: every file `git grep -lE '#[0-9]{3}([^0-9]|$)' -- hooks skills` lists (12 after Task 7), plus `resolve-plan-dir.sh:240` (`commands/plan-attest.md`)
- Test: `tests/test-drift.sh`

- [ ] **Step 1: Add the drift check**: `git grep -nE '#[0-9]{3}([^0-9]|$)|commands/[a-z-]+\.md' -- hooks skills scripts` must be empty (checked 2026-10-15: no false positives), else `fail "shipped files cite upstream issues or commands/ files this plugin does not have"`.
- [ ] **Step 2: Run** `bash tests/test-drift.sh` → FAIL listing ~27 lines.
- [ ] **Step 3: Edit**: delete each `(issue #NNN)` / `(#NNN)` tag, keeping the sentence's reason; rewrite the `commands/plan-attest.md` sentence to name `attest-plan.sh`. Comments only; no behavior change.
- [ ] **Step 4: Run** `bash .githooks/pre-push` → pass.
- [ ] **Step 5: Commit** `git commit -m "Remove upstream issue tags from shipped scripts"`.
