# Task-Observer Integration Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use projects:subagent-driven-development (recommended) or projects:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Add rebelytics' task-observer to the plugin as one trimmed skill, task-observer, that logs friction and corrections from every session and from orchestrator runs, then improves the plugin's own skills through a reviewed branch.

**Architecture:** One skill folder (`skills/task-observer/`): a rewritten `SKILL.md` under the skill budget, two references, and four upstream bash scripts that do every write. One new hook script (`hooks/observe.sh`) adds a review-state line to the existing session-start injection and runs the per-skill lookup after each Skill call. The orchestrator gets a final `observe` step that turns a run's friction into observation files through the same scripts.

**Tech Stack:** bash 3.2-compatible scripts, `config/config.json` + `scripts/sync-config.py`, TypeScript + LangGraph.js + vitest in `orchestrator/`.

**Spec:** the Findings and Decisions sections below (owner skipped the design questions on 2026-10-15; the decisions are Claude's calls). Upstream source: `rebelytics/one-skill-to-rule-them-all` at `56e8907` (Release 3.6.0). Before Task 1, run `bash skills/planning-with-files/scripts/init-session.sh "Task-observer integration"` and set its `Plan file:` line to this file.

## Findings (evidence, verified 2026-10-15)

| # | Finding | Evidence |
| --- | --- | --- |
| F1 | REA does not apply: its skill says to skip it for ordinary source repositories; task-observer is Markdown, bash and Python only | `rea/.agents/skills/reverse-engineer-anything/SKILL.md` description and opening |
| F2 | Upstream `SKILL.md` is 44,715 chars; `checks.budgets.skillChars` is 20,000 | `wc -c SKILL.md` |
| F3 | Upstream references total 456 KB; most of it covers Cowork, Windows, `.skill` bundles, upstream PR pre-flights and pre-3.0 migration, none of which this plugin ships | `references/*.md` headings |
| F4 | Budget room: session start 2,829/3,300 chars; descriptions 2,919/4,100 chars | `hooks/superpowers-session-start.sh claude \| wc -c`, the drift test's awk |
| F5 | Upstream's feedback pre-flight and upstream check fetch from GitHub; AGENTS.md forbids upstream reach unless authorized | `references/skill-authoring.md` "Feedback on this skill", `curl` at line 466 |
| F6 | Licence is CC BY 4.0: a copy must credit the author, link the source and licence, and say it was changed. The drift test blocks GitHub links to listed upstream owners unless the exact line is in `checks.authorizedUpstream` | `LICENSE.txt`, `tests/test-drift.sh` upstream-reach block |
| F7 | Upstream wants its log at one stable path outside any checkout, shared by every tool and project; cloud containers discard `$HOME`, so there it must report observations in full in the final reply | `references/environments.md` "Anchoring the workspace", "Claude Code Projects"; `CLAUDE_CODE_REMOTE` is set in cloud sessions |
| F8 | Upstream ranks plugin-installed skills as "never edit in place". The durable route for this plugin's skills is a branch of the plugin repo that follows AGENTS.md, which the owner then merges | `references/weekly-review.md` Step 2 table |
| F9 | The upstream scripts already enforce the hard rules (id derivation, archival sweep, collision guard, broken-scan guard). Upstream says that where a script can run, it is the only write path | `scripts/new-observation.sh`, `scripts/session-start-scan.sh`, `scripts/skill-load.sh` headers |
| F10 | Orchestrator runs record friction (rejected spec or plan, failed checks, review findings) that no step learns from today | `orchestrator/src/graph.ts` `approval`, `verify`, `review` nodes |

## Decisions (Claude's calls)

- Skill name `task-observer` (shows with the plugin prefix). Plugin `1.6.1` → `1.7.0`.
- Ship: rewritten `SKILL.md` (≤ 16,000 chars), `references/signals.md` (upstream, two pointers fixed), `references/review.md` (new, ≤ 9,000 chars, condensed from `weekly-review.md`), scripts `init-workspace.sh` (upstream "Workspace creation" snippet without the legacy guard), `new-observation.sh`, `session-start-scan.sh`, `skill-load.sh`.
- Drop: `environments.md`, `migration.md`, `skill-authoring.md`, `starter-principles.md`, `observation-log.md` (its essential rules move into `SKILL.md`), `weekly-review.md` (replaced by `review.md`), `migrate-log.py`, `validate-skill-bundle.py`, `.skill` bundles, the feedback pre-flight, the upstream check, the Stop-hook backstop (Projects already has a Stop gate; one block per working session is friction this plugin avoids).
- Keep the observation file format byte-compatible with upstream 3.6.0 (same frontmatter fields, order and quoting), so an existing upstream log works unchanged.
- Log root: setting `PWF_OBSERVE_ROOT`, default `$HOME/.projects`; the scripts take no root argument.
- Review offer: setting `PWF_REVIEW_DAYS`, default `7`.
- Plugin skills are improved on a branch of the plugin repo (AGENTS.md rules, version bump, tests). Other skills are staged under `skill-updates/<date>/<skill>/`. Nothing is edited in place.
- Attribution: one footer line in `SKILL.md`, authorized in `checks.authorizedUpstream`; `rebelytics` joins `checks.upstreamOwners`. **The owner's approval of this plan authorizes that one link** (AGENTS.md row "links an upstream repo").

## Global Constraints

- Once per clone: `git config core.hooksPath .githooks`; every `tests/*.sh` passes before each push.
- Edit only `config/config.json` for manifests, `hooks/hooks.json`, `docs/settings.md` and README install steps, then `python3 scripts/sync-config.py`.
- `skills/task-observer/SKILL.md` ≤ 16,000 chars (budget 20,000); total descriptions ≤ `checks.budgets.descriptionChars` (4,100); `superpowers-session-start.sh claude` output ≤ `checks.budgets.sessionStartChars` (3,300). Never raise a budget for this work.
- Shell scripts stay bash 3.2-compatible, executable (`chmod +x`), and quote every expansion of the root (it may contain a space).
- No network, no `curl`/`git fetch`/`npx` in any script, and no GitHub link except the authorized footer line.
- Settings are named `PWF_…`, and every script uses exactly `${PWF_OBSERVE_ROOT:-$HOME/.projects}` and `${PWF_REVIEW_DAYS:-7}`.
- Never copy contract or ponytail text into the new files (`test-single-copy.sh`).
- In `.md` text, never start a word with `/` unless it is a skill or host command (drift check); write paths as `$HOME/...` or `skill-observations/...`.
- No model identifiers in commits or shipped files.

## Review Focus

1. A root holding a space (`PWF_OBSERVE_ROOT="$T/obs root"`): every script and `observe.sh` works. Pinned in Task 1 and Task 3.
2. A relative `PWF_OBSERVE_ROOT`: scripts exit 2 and create nothing; `observe.sh status` prints nothing, and `observe.sh skill claude` prints `{}`. Pinned in Task 1 and Task 3.
3. A fresh install with no log yet: session start adds no line outside the cloud, and the Skill hook creates nothing. Pinned in Task 3.
4. A cloud container (`CLAUDE_CODE_REMOTE=true`) with no log: the status line still says to put each observation in full in the final reply, because the log dies with the container. Pinned in Task 3.
5. A clean orchestrator run makes no observe call; an observation title starting with four digits and a hyphen, or with no letters at all, still gets a valid file name. Pinned in Task 4.

---

### Task 1: Observation scripts and the log-root setting

**Files:**
- Create: `skills/task-observer/scripts/init-workspace.sh`, `new-observation.sh`, `session-start-scan.sh`, `skill-load.sh`
- Modify: `config/config.json` (`settings.hooks`: add `PWF_OBSERVE_ROOT`)
- Generated: `docs/settings.md`
- Test: `tests/test-observer.sh` (new)

**Interfaces:**
- Produces, all with root `R="${PWF_OBSERVE_ROOT:-$HOME/.projects}"`, refused with exit 2 unless it starts with `/` or a Windows drive:
  - `bash init-workspace.sh` → creates `R/skill-observations/{observation-log/archive/, last-review-date.txt ("never"), cross-cutting-principles.md}`, appends a `workspace: created=…` line to `checkpoints.log`, exit 0; idempotent.
  - `bash new-observation.sh <slug>` → prints the created file's absolute path `R/skill-observations/observation-log/NNNN-<slug>.md`; exit 1 on a bad slug or missing structure.
  - `bash session-start-scan.sh` → upstream output, including the line `files: N  parsed: N  suspect (awk, a floor): N  archive-suspect: N`.
  - `bash skill-load.sh <skill-name>` → first line `<skill-name>: N open observations`, then matching file names; exit 2 when the log does not exist.

- [ ] **Step 1: Write the failing tests** in `tests/test-observer.sh` (`set -e`, `T=$(mktemp -d)`, `export PWF_OBSERVE_ROOT="$T/obs root"`, `S=skills/task-observer/scripts`, ends with `echo PASS`):
  - `bash $S/init-workspace.sh` run twice succeeds; `last-review-date.txt` reads `never`; `observation-log/archive` exists.
  - `bash $S/new-observation.sh first-one` prints a path ending `/0001-first-one.md`; a second call with `second` prints a path ending `/0002-second.md`; `new-observation.sh Bad_Slug` exits non-zero.
  - Write a body into `0001-first-one.md` with `status: open` and `skill: [ponytail]` (and `siblings_checked: "none"`); `bash $S/skill-load.sh projects:ponytail` prints `projects:ponytail: 1 open observations` then `0001-first-one.md`.
  - `bash $S/session-start-scan.sh` output contains `parsed: 2`.
  - `PWF_OBSERVE_ROOT=rel bash $S/new-observation.sh x` exits 2 or 1 and creates no `rel` folder.
  - `grep -rhoE 'PWF_OBSERVE_ROOT:-[^}]*' skills hooks | sort -u` prints exactly one line, `PWF_OBSERVE_ROOT:-$HOME/.projects`.

- [ ] **Step 2: Run to verify it fails**
  Run: `bash tests/test-observer.sh`
  Expected: FAIL (no such file `skills/task-observer/scripts/init-workspace.sh`)

- [ ] **Step 3: Vendor the scripts.** Copy the three upstream scripts unchanged except root resolution: replace each `root="${N:-${TASK_OBSERVER_WORKSPACE:-}}"` (and `skill-load.sh`'s `root="${1:-}"` / `name="${2:-}"`) with `root="${PWF_OBSERVE_ROOT:-$HOME/.projects}"` and shift the remaining arguments (`new-observation.sh <slug>`, `skill-load.sh <skill-name>`, `session-start-scan.sh` with none). Update each usage line, header comment and error message to name `PWF_OBSERVE_ROOT`. Make `init-workspace.sh` the upstream `observation-log.md` "Workspace creation" snippet as a script with `d="$root/skill-observations"` and without the legacy `log.md` line. Keep the absolute-path `case` in all four. `chmod +x` all four.

- [ ] **Step 4: Add the setting** to `config/config.json` `settings.hooks`, then `python3 scripts/sync-config.py` (`PWF_REVIEW_DAYS` comes in Task 3 with the script that reads it; the drift test fails on a setting nothing reads):
  - `PWF_OBSERVE_ROOT`: `Absolute path of the folder that holds the task-observer log (skill-observations/) and staged skill updates (skill-updates/); default $HOME/.projects. Use one path for every tool and project; a relative path is refused.`

- [ ] **Step 5: Run to verify it passes**
  Run: `bash tests/test-observer.sh && bash tests/test-config.sh`
  Expected: both print `PASS` (`test-drift.sh` passes after Task 2)

- [ ] **Step 6: Commit**
  `git add skills/task-observer/scripts tests/test-observer.sh config/config.json docs/settings.md && git commit -m "Add task-observer scripts with a PWF_OBSERVE_ROOT log root"`

### Task 2: The task-observer skill text, attribution and release

**Files:**
- Create: `skills/task-observer/SKILL.md`, `skills/task-observer/references/signals.md`, `skills/task-observer/references/review.md`
- Modify: `config/config.json` (`plugin.version` `1.7.0`; `plugin.description` and `plugin.shortDescription` add task-observer; `checks.upstreamOwners` add `rebelytics`; `checks.authorizedUpstream` add the footer line), `README.md` (source table row; "Before you install" names `task-observer`)
- Generated: `.claude-plugin/*`, `.codex-plugin/plugin.json`, `.agents/plugins/marketplace.json`
- Test: `tests/test-observer.sh` (extend)

**Interfaces:**
- Consumes: Task 1 script names and arguments.
- Produces: `skills/task-observer/references/signals.md` (Task 4's prompt file); the skill name `task-observer`.

- [ ] **Step 1: Extend the failing tests** in `tests/test-observer.sh`:
  - `SKILL.md` names each of `scripts/init-workspace.sh`, `scripts/new-observation.sh`, `scripts/session-start-scan.sh`, `scripts/skill-load.sh`, `references/signals.md`, `references/review.md`.
  - `SKILL.md` contains the lines `status: open            # open | actioned | declined | superseded | parked` and `siblings_checked:` (the upstream template, verbatim).
  - `[ "$(wc -c < skills/task-observer/SKILL.md)" -le 16000 ]` and `[ "$(wc -c < skills/task-observer/references/review.md)" -le 9000 ]`.
  - `! grep -rnE 'curl|skill-authoring\.md|environments\.md|weekly-review\.md|observation-log\.md|\.skill bundle' skills/task-observer`.

- [ ] **Step 2: Run to verify it fails**
  Run: `bash tests/test-observer.sh`
  Expected: FAIL (no `skills/task-observer/SKILL.md`)

- [ ] **Step 3: Write `SKILL.md`.** Frontmatter, exactly:
  ```
  ---
  name: task-observer
  description: Use during any multi-step task or work session to log user corrections, friction and skill gaps as observation files, and to review them into proposed skill changes. Also when the user mentions skill observations, the observation log or a skill review.
  license: CC-BY-4.0
  ---
  ```
  Body sections, in order, condensed from upstream `SKILL.md` 3.6.0 (the upstream section names in brackets). Keep each rule's substance, and drop its war stories and platform branches:
  1. *Where the log lives* (~1,500 chars): root `PWF_OBSERVE_ROOT` (default `$HOME/.projects`); the layout tree (`skill-observations/` with `observation-log/`, `archive/.id-floor`, `cross-cutting-principles.md`, `skill-families.md`, `last-review-date.txt`, `checkpoints.log`; `skill-updates/` with `PENDING.md`); never derive it from the cwd or put it inside a skills folder; report-back mode (each observation in full in the final reply) when the session-start note says the container is discarded, or when a write is denied (e.g. a sandbox that only allows the project folder). [workspace paragraph, How to Log denial rule]
  2. *Load on demand* (~400): `references/signals.md` when unsure whether something is an observation; `references/review.md` when a review is due, asked for, or scheduled. [Reference files]
  3. *Session start* (~1,800): in the first tool batch run `scripts/init-workspace.sh` then `scripts/session-start-scan.sh`, read frontmatter only and hold it in mind without surfacing it; an empty scan over a log known to be non-empty is a broken command; when the session-start note says "Offer the review", offer it in one line and never gate the user's work on it (above ~15 open, offer the 10 oldest or one skill's slice); name unresolved `skill:` targets and staged work awaiting install in one line each. [Session Start Protocol 1–3, 5, 6]
  4. *What to watch for* (~2,600): the whole session including discussion; signals for new / improve / simplify; an unresolved defect becomes an observation at the second hypothesis; the do-not-log list; the restatement check; validate the target (`skill:`, `proposes_skill:`, `target_file:`); the sibling check with a mandatory `siblings_checked:` value; log your own rule violations; on a second violation, propose a structural barrier, never rewording. [When to Observe, What to Watch For]
  5. *How to log* (~2,800): write in the same turn or the next; `scripts/new-observation.sh <slug>` is the only way to create a file (it archives, derives the id and creates the file), then write the body into the printed path; checkpoints are writes (every 3rd completed todo, every handed-over deliverable, every failed external write): write pending observations or append a `no observations` line to `checkpoints.log`; per-skill lookup: in Claude Code the plugin's hook runs it after each Skill call, and in other tools run `scripts/skill-load.sh <skill-name>` in the same batch as loading the skill, then apply what the open entries say to this task only; a subagent writes nothing and reports findings to its controller; the orchestrator logs its own runs. [How to Log, activation block's subagent paragraph]
  6. *File format* (~2,400): the upstream frontmatter template and the Issue → Suggested improvement → Principle body, verbatim; the quoting rule; `parked` needs `parked_until:`; `reference:` must be a durable path; an open-source Principle is fully generalised; change only the frontmatter fields you mean to; cite by id. [File format, Referencing, Taxonomy, Archival on Write]
  7. *Surfacing and acting* (~2,600): grouped end-of-session summary built from a fresh listing, not memory; log-and-defer; act only in a review, on a request that names the artefact, or when a skill is producing wrong output now; read the full body before resolving; set `status`/`resolved`/`resolution` in the same turn; carrier pattern for partial fixes; where changes go: this plugin's skills on a branch of its repo (follow its AGENTS.md, bump the version, run its tests; merging installs it), other skills as a staged copy under `skill-updates/<date>/<skill>/` with a `PENDING.md` entry; never a harness skill-save control. [Surfacing Protocol, Acting on Observations, weekly-review Step 2 (b)]
  8. *With the other skills* (~500): `findings.md` (planning-with-files) holds facts about the task, and the observation log holds how a skill worked; a broken ponytail, TDD or verification rule is an observation; review findings that recur are signals; feedback about this skill is logged with `skill: [task-observer]`. [Feedback on this skill, replacing the pre-flight]
  9. Footer, one line, exactly:
  `Adapted from task-observer 3.6.0 by Eoghan Henn and contributors (https://github.com/rebelytics/one-skill-to-rule-them-all), licensed CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/); trimmed and changed for this plugin.`

- [ ] **Step 4: Vendor `references/signals.md`** from upstream; change its `observation-log.md` pointer (line 135) to `SKILL.md` ("How to log") and its `environments.md` pointer (line 213) to `SKILL.md` ("Where the log lives").

- [ ] **Step 5: Write `references/review.md`** (≤ 9,000 chars) condensed from upstream `weekly-review.md`: the approval policy (interactive: read bodies, bucket, present counts, wait for an explicit go; a dismissed prompt is not approval; scheduled: apply what needs no decision, escalate new skills, removals or restructures the agent proposes, self-flagged uncertainty, and conflicts); then steps 1 load (run `scripts/session-start-scan.sh`, write `review-started.txt`); 2 inventory targets (this plugin's skills are user-owned through the plugin repo, never edited in the installed copy); 3 cross-check every OPEN body, cluster restatements, close entries already fixed; 4 check changed skills against `cross-cutting-principles.md`; 5 apply on a fresh read of the live file, verifying factual claims first, on the destination from SKILL.md "Surfacing and acting"; 6 re-list the log, fold in arrivals, mark `actioned` with a `resolution` naming where the change lives; 7 write today's date to `last-review-date.txt` and `completed YYYY-MM-DD` to `review-started.txt`; 8 summarise proposed, staged and merged changes separately.

- [ ] **Step 6: Config, README, sync.** Apply the `config/config.json` changes listed under Files, with `checks.authorizedUpstream` holding the exact footer line from Step 3.9. In `README.md`, add a source row `| rebelytics/one-skill-to-rule-them-all | task-observer: logs friction and corrections, proposes skill fixes through a reviewed branch (CC BY 4.0) |`, and add `task-observer` to the plugins "Before you install" says to turn off. Run `python3 scripts/sync-config.py`.

- [ ] **Step 7: Run to verify it passes**
  Run: `for t in tests/*.sh; do bash "$t" || exit 1; done`
  Expected: every test prints `PASS`

- [ ] **Step 8: Commit**
  `git add skills/task-observer config README.md .claude-plugin .codex-plugin .agents tests/test-observer.sh && git commit -m "Add the task-observer skill, trimmed to the plugin's budgets"`

### Task 3: Hooks — review state at session start, lookup after each Skill call

**Files:**
- Create: `hooks/observe.sh`
- Modify: `hooks/superpowers-session-start.sh` (append the status line after the contract), `hooks/contract.md` (one table row), `config/config.json` (`hooks`: one row; `settings.hooks`: add `PWF_REVIEW_DAYS` = `Days after the last task-observer review before session start offers the next one; default 7.`; `plugin.version` stays `1.7.0`), `AGENTS.md` (one row)
- Generated: `hooks/hooks.json`, `docs/settings.md`
- Test: `tests/test-observer.sh` (extend)

**Interfaces:**
- Consumes: Task 1 `skill-load.sh <skill-name>`, `PWF_OBSERVE_ROOT`, `PWF_REVIEW_DAYS`.
- Produces:
  - `bash hooks/observe.sh status` → plain text, at most one line, exit 0. With a log present: `[task-observer] N open observations; last review: <date|never>.`, plus ` Offer the review.` when N > 0 and the last review is `never` or at least `PWF_REVIEW_DAYS` days old. When `CLAUDE_CODE_REMOTE` is non-empty, with or without a log: append (or print alone, with the `[task-observer]` prefix) ` This cloud container is discarded at the end: also put each observation in full in your final reply.` Otherwise it prints nothing. Open = files in `observation-log/` whose frontmatter has `status: open`.
  - `bash hooks/observe.sh skill [claude]` → reads the hook JSON on stdin, takes `tool_input.skill`, runs `skill-load.sh` on it; when N > 0 prints `{"hookSpecificOutput":{"hookEventName":"PostToolUse","additionalContext":"<skill-load output; read these bodies and apply them to this task>"}}` (`claude`) or `{"additional_context":"…"}` (otherwise). Every other case prints `{}`.
- Contract row (exact), as the table's last row:
  `| All session: corrections, friction, skill gaps | `task-observer` | One file each in the observation log; skills change only in its review |`
- Config hooks row (exact): `{ "event": "PostToolUse", "matcher": "Skill", "run": "observe.sh skill claude", "cursorRun": "observe.sh skill", "timeout": 5 }` (inert in Cursor and Codex, which have no Skill tool).
- AGENTS.md row: `| The task-observer observation file format | `orchestrator/src/tools.ts` `observationFile` (it writes the same format) | `test-orchestrator.sh` |`

- [ ] **Step 1: Extend the failing tests** in `tests/test-observer.sh`, each case with its own `PWF_OBSERVE_ROOT` under `$T` and `CLAUDE_CODE_REMOTE` unset unless stated:
  - No log: `bash hooks/observe.sh status` prints nothing, and `echo '{"tool_name":"Skill","tool_input":{"skill":"projects:ponytail"}}' | bash hooks/observe.sh skill claude` prints `{}` and creates no `skill-observations` folder.
  - No log, `CLAUDE_CODE_REMOTE=true`: status output contains `final reply`.
  - Log with one `status: open` entry naming `ponytail` and `last-review-date.txt` = `never`: status contains `1 open observations` and `Offer the review.`; the skill hook's output parses as JSON (`python3 -I -c 'import json,sys; json.load(sys.stdin)'`) and its `additionalContext` contains `0001-`.
  - Same log with `last-review-date.txt` = today: status has no `Offer the review.`. With a date 30 days old it has the phrase, and with `PWF_REVIEW_DAYS=60` and that same date it does not.
  - `PWF_OBSERVE_ROOT=rel`: status prints nothing; the skill hook prints `{}`.
  - `bash hooks/superpowers-session-start.sh claude` (with the "never" log) still parses as JSON and its context contains both `Default workflow` and `[task-observer]`.

- [ ] **Step 2: Run to verify it fails**
  Run: `bash tests/test-observer.sh`
  Expected: FAIL (no `hooks/observe.sh`)

- [ ] **Step 3: Implement `hooks/observe.sh`** (`#!/usr/bin/env bash`, executable). Compute "days ago" with GNU `date -d "N days ago" +%F`, else BSD `date -v-Nd +%F`, and compare ISO dates with `sort`, never `<` inside `[ ]`. Extract the skill name with `sed`, JSON-escape `\`, `"` and newlines as `superpowers-session-start.sh`'s `escape_for_json` does, and always exit 0.

- [ ] **Step 4: Wire it.** In `superpowers-session-start.sh`, after reading the contract, append `\n\n` + `$(bash "$SCRIPT_DIR/observe.sh" status 2>/dev/null)` to the contract content when that output is non-empty. Add the contract row, the config hooks row and the AGENTS.md row. Run `python3 scripts/sync-config.py`.

- [ ] **Step 5: Run to verify it passes**
  Run: `for t in tests/*.sh; do bash "$t" || exit 1; done`
  Expected: every test prints `PASS` (the drift budget confirms session start ≤ 3,300 chars)

- [ ] **Step 6: Commit**
  `git add hooks config AGENTS.md tests/test-observer.sh && git commit -m "Hooks: task-observer review state at session start, lookup after each Skill call"`

### Task 4: Orchestrator `observe` step

**Files:**
- Modify: `orchestrator/src/config.ts`, `graph.ts`, `workers.ts`, `tools.ts`, `cli.ts`; `config/config.json` (`orchestrator.prompts.observe`); `README.md` (one sentence in "Standalone orchestrator")
- Test: `orchestrator/test/graph.test.ts`

**Interfaces:**
- Consumes: Task 1 `init-workspace.sh`, `new-observation.sh <slug>`, `session-start-scan.sh`; Task 2 `skills/task-observer/references/signals.md`.
- Produces:
  - `config.ts`: `steps` gains `"observe"`; `export const repo` (already computed); `export function skillNames(step: Step): string[]` = the unique first path segments of `settings.prompts[step]` (e.g. `implement` → `["ponytail", "test-driven-development"]`).
  - `config/config.json`: `"observe": ["task-observer/references/signals.md"]`.
  - `graph.ts`: `export const Observation = z.object({ title, skill: z.array(z.string()), area, issue, improvement, principle, siblings_checked })` (all strings except `skill`; `.describe()` each field with upstream's template comment); `Deps.observe(input: { request: string; friction: string[] }): Promise<string[]>` returns the written file paths; state gains `friction: string[]` and `observations: string[]` (both default `[]`); export the existing `slug` and `today` helpers for `tools.ts`.
  - Friction entries, each prefixed `[<step>: <skillNames(step) joined ", ">] `: spec sent back (`brainstorm`, text `The user sent the spec back: <feedback>`), plan sent back (`plan`, `The user sent the plan back: <feedback>`), a failed check (`implement` when `attempts` was 0, else `debug`; `"<task title>" failed \`<verify>\`: <output>`), a check a later task broke (`implement`; `A later task broke \`<verify>\`: <output>`), review findings (`review`; `Review findings: <findings>`).
  - Node `observe`: `friction.length ? { observations: await deps.observe({ request, friction }) } : {}`. Edges: `review` → `observe` when `outcome` is set (else `implement`), `stop` → `observe`, `observe` → `END`.
  - `tools.ts`: `export function observationFile(o: Observation, id: number, date: string, context: string): string` writes upstream's frontmatter in upstream's field order: `status: open`, `type: internal`, `proposes_skill: []`, `target_file: []`, `commands_verified: none`, empty `parked_until:`/`resolved:`/`resolution:`/`reference:`. Every prose value is `JSON.stringify`-quoted (a JSON string is a valid YAML double-quoted scalar), and so is any `skill` entry holding `:`. Then the `**Issue:**` / `**Suggested improvement:**` / `**Principle:**` body. `export async function writeObservation(o: Observation, context: string): Promise<string>` runs `init-workspace.sh`, then `new-observation.sh <s>` with `s = slug(o.title)`, prefixed `obs-` when it starts with four digits and a hyphen, and `observation` when it is empty. It reads the id from the printed file name and writes `observationFile(o, id, today, context)` into that path. Scripts run with `execFile("bash", [path, …])` from `repo` and inherit `process.env`.
  - `workers.ts` `observe`: `ask("observe", false, prompt, z.object({ observations: z.array(Observation) }))`. The prompt gives the request and the friction entries and says to return only findings worth logging under these rules, tagged with the skills in each entry's brackets, with none being a valid answer. Then it calls `writeObservation(o, \`orchestrator run: ${request}\`)` for each, one after another, and returns the paths.
  - `cli.ts`: after the outcome line, when `end.observations.length`, print `Logged N task-observer observation(s):` followed by one path per line.

- [ ] **Step 1: Write the failing tests** in `orchestrator/test/graph.test.ts`. `setup()`'s fake `observe` records each input in an `observed` array, returns `[]`, and does not touch `calls`:
  - `test("a clean run makes no observe call")`: `await toApprovedPlan()` with default deps ends `done` and `observed` is `[]`.
  - `test("friction from feedback, failed checks and review findings reaches the observe step, tagged with each step's skills")`: (a) the first test's flow (spec feedback `cover settings too`) → `observed[0].friction` has an entry starting `[brainstorm: brainstorming] ` containing `cover settings too`; (b) the "stops … when a task's check keeps failing" flow → an entry starting `[implement: ponytail, test-driven-development] ` containing `1 failed`; (c) the "stops when review keeps finding problems" flow → an entry starting `[review: ` containing a finding.
  - `test("observation files the orchestrator writes pass the task-observer scan")`: `process.env.PWF_OBSERVE_ROOT = mkdtemp(...) + "/obs root"`; `writeObservation` twice (title `Debug: retried "same" fix` with `skill: ["ponytail"]`, then title `2026-10 plan` with `skill: []`, then title `!!!`); expect basenames `0001-debug-retried-same-fix.md`, `0002-obs-2026-10-plan.md`, `0003-observation.md`; `execSync("bash skills/task-observer/scripts/session-start-scan.sh", { cwd: repo })` output contains `files: 3  parsed: 3  suspect (awk, a floor): 0`.

- [ ] **Step 2: Run to verify it fails**
  Run: `bash tests/test-orchestrator.sh`
  Expected: FAIL (`observe` missing from `Deps` / `writeObservation` not exported)

- [ ] **Step 3: Implement** the Interfaces above, plus one README sentence: `When a run had friction (a spec or plan sent back, a failing check, review findings), it ends with an observe step that logs task-observer observations to the same log your coding tool uses (\`PWF_OBSERVE_ROOT\`).`

- [ ] **Step 4: Run to verify it passes**
  Run: `for t in tests/*.sh; do bash "$t" || exit 1; done`
  Expected: every test prints `PASS`

- [ ] **Step 5: Commit**
  `git add orchestrator config/config.json README.md && git commit -m "Orchestrator: observe step logs a run's friction as task-observer observations"`

### After the last task

- [ ] Push the branch (`git push -u origin <branch>`; the pre-push hook runs every test).
- [ ] Report activation as **unverified** until a new session (not this one) shows the session-start line and the agent loading the task-observer skill on its own; give the owner that check as the first step of their next session.
