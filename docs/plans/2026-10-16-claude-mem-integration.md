# claude-mem Integration Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use projects:subagent-driven-development (recommended) or projects:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Make the plugin work well next to an installed claude-mem: its skills use claude-mem's cross-session memory when it is there, nothing of claude-mem competes with the plugin's process skills or planning files, and orchestrator steps are not misdirected by it.

**Architecture:** Coexist, don't vendor. claude-mem stays its own plugin, installed with its own installer. This plugin adds one memory-recall line to two skills, a README section with the settings that remove the overlaps, and (only if a check on a machine with claude-mem installed shows its hooks fire in `claude -p`) two environment overrides on the orchestrator's claude-code steps.

**Tech Stack:** Markdown skills, `config/config.json` + `scripts/sync-config.py`, TypeScript + zod + vitest in `orchestrator/`.

**Spec:** the Findings and Decisions sections below (the owner asked for the plan directly; the decisions are Claude's calls, for the owner to approve). Sources: claude-mem `thedotmack/claude-mem` at `9731e7e` (v13.36.0, Apache-2.0); REA at `6183544`. Before Task 1, run `bash skills/planning-with-files/scripts/init-session.sh "claude-mem integration"` (or reuse `.planning/2026-10-16-claude-mem-integration/`) and set its `Plan file:` line to this file.

## Findings (evidence, read 2026-10-16; nothing here was run against a live claude-mem)

| # | Finding | Evidence |
| --- | --- | --- |
| F1 | REA is for shipped artifacts; its skill says to skip it for a complete source repository. claude-mem's `plugin/scripts/*.cjs` are built from the same repo's `src/`, so the source was read directly, as REA's skill directs. Building REA's CLI was also blocked here (`npm ci` refused by the session's permission classifier) | `rea/.agents/skills/reverse-engineer-anything/SKILL.md` description and opening |
| F2 | claude-mem is a runtime, not a skill pack: 7 hook events each run `node bun-runner.js worker-service.cjs hook claude-code <event>`; a Bun worker on port `37700 + uid%100`; SQLite at `~/.claude-mem/claude-mem.db`; Chroma via `uv`; bundles of 3.4 MB (worker), 2.2 MB (server), 450 KB (MCP server) | `plugin/hooks/hooks.json`, `plugin/scripts/`, `src/shared/SettingsDefaultsManager.ts:401,468` |
| F3 | Every tool call is sent to an observer model (default provider `claude`, model `claude-haiku-4-5-20251001`) that writes compressed observations; skill loads are not recorded (`CLAUDE_MEM_SKIP_TOOLS` includes `Skill`) | `SettingsDefaultsManager.ts:398,418,427` |
| F4 | Vendoring fails the repo's own rules: the bundles need Bun and a running worker, the observer and Chroma reach the network, and AGENTS.md forbids running another install's copy or fetching without owner authorization | `AGENTS.md` upstream row, `tests/test-drift.sh` upstream-reach block |
| F5 | Session start: this plugin injects 3,142 of its 3,300-char budget (3,243 in a cloud session). claude-mem adds `MEMORY_PLUGIN_INSTRUCTIONS` (about 1,400 chars) plus a timeline of up to 10,000 chars. No room for a contract row; recall must live in skills, which load on demand | `env -u CLAUDE_CODE_REMOTE bash hooks/superpowers-session-start.sh claude \| wc -c`; `src/cli/handlers/context.ts:95`, its #4112 comment |
| F6 | claude-mem's own work tracking competes with planning-with-files: the injected instructions say "Use work_state_write for to-do lists", and `work_state_*` tools plus a SessionStart work-state section are on by default. `CLAUDE_MEM_WORK_STATE_ENABLED=false` removes the tools and section, documented "for hosts that track work their own way"; the instruction then names a missing tool and its "when available" makes it inert | `src/shared/memory-instructions.ts`, `src/shared/work-state-setting.ts`, `SettingsDefaultsManager.ts:490` |
| F7 | claude-mem ships 23 skills; five overlap this plugin's process: `make-plan` (vs writing-plans), `do` (vs executing-plans / subagent-driven-development), `handoff` (HANDOFF.md vs planning-with-files), `design-is` (hands off to make-plan; vs ui-ux-pro-max), `learn-codebase` ("reading every source file in full", against ponytail). `mem-search` and `smart-explore` add what this plugin lacks | `plugin/skills/*/SKILL.md` descriptions |
| F8 | Claude Code hides a plugin skill with `skillOverrides` `"<plugin>:<skill>": "off"`; this repo already does so | `.claude/settings.json` |
| F9 | The MCP tool for recall is `mem_search` (also `search`, `timeline`, `get_observations`); it exists on every host claude-mem supports (Claude Code, Codex, Cursor, others) | `src/servers/mcp-server.ts:488-660`, `plugin/hooks/codex-hooks.json`, `cursor-hooks/` |
| F10 | Orchestrator steps run `claude -p --no-session-persistence --strict-mcp-config --tools Read,Glob,Grep[,Edit,Write]`: no MCP tools, but no flag disables plugin hooks. If claude-mem's hooks fire there, each step gets instructions naming tools it lacks, and the read gate can deny a full Read of a code file of 32 KB or more with prior observations, pointing to `smart_outline`, which the step lacks (a targeted Read still passes). **Unverified:** no claude-mem install is available here | `orchestrator/src/workers.ts:54`; `src/cli/handlers/file-context.ts:33,260-282,391` |
| F11 | A claude-mem setting given as an environment variable of the same name overrides `settings.json` in hook processes; both settings in F10 are read hook-side | `SettingsDefaultsManager.applyEnvOverrides` (`loadFromFile` default `true`); `context.ts:95`, `file-context.ts:370` |
| F12 | Telemetry (PostHog) is on unless `DO_NOT_TRACK=1` or `CLAUDE_MEM_TELEMETRY=off`. The installer offers a hosted provider with browser sign-in unless `--provider` is passed; `npx claude-mem install --provider claude` keeps compression on the user's Claude plan | `src/services/telemetry/consent.ts`; `src/npx-cli/index.ts:28,90` |
| F13 | `skills/task-observer/SKILL.md` is 15,995 chars against its test's 16,000 cap, so the memory split is explained in the README, not there | `wc -c`; `tests/test-observer.sh` |

## Decisions (Claude's calls, for owner approval)

- **D1 Coexist, don't vendor** (F2, F4). This plugin installs and runs nothing of claude-mem.
- **D2 Three memories, one job each:** planning files hold this task's state; the task-observer log holds how a skill worked; claude-mem holds what happened in a project across sessions. Skills consult claude-mem only to recall, and only when its tool is present.
- **D3 Recommended claude-mem settings:** `CLAUDE_MEM_WORK_STATE_ENABLED=false` (F6); `skillOverrides` off for the five overlapping skills (F7); install with `--provider claude`; telemetry opt-out shown, the owner's choice (F12).
- **D4 Name, don't link:** the README names claude-mem as plain text (as the source table names `obra/superpowers`), so no upstream link needs authorizing. `thedotmack` joins `checks.upstreamOwners` so a later link is caught.
- **D5 Orchestrator change only on evidence** (F10): Task 2 starts with a check on a machine with claude-mem installed and stops there if claude-mem's hooks do not fire in `claude -p`.
- Plugin `1.8.0` → `1.9.0` (skills change). The orchestrator change needs no version bump.

## Global Constraints

- Once per clone: `git config core.hooksPath .githooks`; every `tests/*.sh` passes before each push.
- Edit only `config/config.json` for manifests and generated files, then `python3 scripts/sync-config.py`.
- Never raise a budget: session start stays ≤ 3,300 chars (unchanged by this plan); descriptions ≤ 4,100; each `SKILL.md` ≤ 20,000.
- No GitHub link to claude-mem, no `~/.claude/plugins/...` path, and no `npx`/`curl` in any shipped script.
- In `.md` text, no word starts with `/` unless it is a skill or host command: write skills as `claude-mem:make-plan`, never with a leading slash.
- Never copy contract or ponytail text into new lines (`test-single-copy.sh`).
- A `<plugin>:<skill>` mention fails the drift test when `<skill>` is one of this plugin's skills; the five `claude-mem:` names in D3 are not.
- No model identifiers in commits.

## Review Focus

1. claude-mem not installed: the two skill lines are conditional ("when a `mem_search` tool is available") and must not send the agent looking for it or stall. Pinned in Task 1 Step 2 by wording review.
2. Codex or Cursor: the tool is named `mem_search` there too, so skill text names it bare, never with a `mcp__…` prefix. Pinned in Task 1 Step 3's grep.
3. The orchestrator's environment override keeps the parent environment (`PATH`, the `claude` sign-in), so steps still run. Pinned in Task 2 Step 3.
4. With the overrides, an orchestrator step on a machine without claude-mem behaves exactly as before (unknown variables are ignored). Pinned in Task 2 Step 3 (only keys added, none removed).
5. A future README edit adds a `github.com/thedotmack/` link: the drift test fails until the owner authorizes it. Pinned in Task 1 Step 3.

---

### Task 1: Memory recall in two skills, and the README coexistence guide

**Files:**
- Modify: `skills/brainstorming/SKILL.md` ("First: What Do You Actually Know?", after line 16), `skills/systematic-debugging/SKILL.md` (Phase 1 step 3, line 47), `README.md` (new section after "Before you install"), `config/config.json` (`plugin.version` `1.9.0`; `checks.upstreamOwners` add `thedotmack`)
- Generated: `.claude-plugin/*`, `.codex-plugin/plugin.json`, `.agents/plugins/marketplace.json`

**Interfaces:**
- Produces: the README heading `## Using it with claude-mem` (Task 2 adds one sentence to it).

- [ ] **Step 1: Add the recall lines** (exact text):
  - brainstorming, a new paragraph after "Before you reply, ask: what do I know about what they want, and why?": `If a \`mem_search\` tool (claude-mem) is available, search it for the topic first: earlier decisions and rejected options count as what you know.`
  - systematic-debugging, Phase 1 step 3 becomes: `3. **Check recent changes.** Git diff, recent commits, new dependencies, config changes, environment differences. If a \`mem_search\` tool (claude-mem) is available, search it for earlier fixes in the same files.`

- [ ] **Step 2: Write the README section** `## Using it with claude-mem`, after "Before you install", about 25 lines:
  - One paragraph: claude-mem (thedotmack/claude-mem, plain text) is a separate memory plugin; install it with its own installer, `npx claude-mem install --provider claude` (no hosted sign-in; compression uses your Claude plan). This plugin does not install or run it.
  - The three-memories split from D2, one line each.
  - `~/.claude-mem/settings.json`: `{ "CLAUDE_MEM_WORK_STATE_ENABLED": "false" }`, one line why (planning files track the work).
  - `~/.claude/settings.json` (Claude Code): `"skillOverrides"` with `"claude-mem:make-plan"`, `"claude-mem:do"`, `"claude-mem:handoff"`, `"claude-mem:design-is"`, `"claude-mem:learn-codebase"` each `"off"`, and one line why (they duplicate brainstorming, writing-plans, executing-plans and planning-with-files). In Codex and Cursor, leave those skills unused.
  - One line: telemetry is on by default; `DO_NOT_TRACK=1` turns it off.

- [ ] **Step 3: Config, sync, verify**
  Apply the `config/config.json` changes, run `python3 scripts/sync-config.py`, then:
  Run: `for t in tests/*.sh; do bash "$t" || exit 1; done && ! git grep -nE 'mcp__[a-z_-]*mem|github\.com/thedotmack' -- skills README.md && git grep -c 'mem_search' -- skills/brainstorming/SKILL.md skills/systematic-debugging/SKILL.md`
  Expected: every test prints `PASS`; the negative grep prints nothing; the count prints `1` for each skill.

- [ ] **Step 4: Commit**
  `git add skills/brainstorming skills/systematic-debugging README.md config .claude-plugin .codex-plugin .agents && git commit -m "Recall claude-mem memory in brainstorming and debugging; document coexistence"`

### Task 2: Orchestrator steps opt out of claude-mem's misdirections (only on evidence)

**Files:**
- Modify: `config/config.json` (`orchestrator.claudeCodeEnv`), `orchestrator/src/config.ts` (schema), `orchestrator/src/workers.ts` (spawn env), `README.md` (one sentence in `## Using it with claude-mem`)
- Test: `orchestrator/test/graph.test.ts`

**Interfaces:**
- Consumes: Task 1's README heading.
- Produces: `config.json` `orchestrator.claudeCodeEnv` = `{ "CLAUDE_MEM_MEMORY_INSTRUCTIONS_ENABLED": "false", "CLAUDE_MEM_FILE_READ_GATE_ENABLED": "false" }`; `config.ts` schema key `claudeCodeEnv: z.record(z.string(), z.string())`; `workers.ts` `export const claudeCodeEnv = (): NodeJS.ProcessEnv` returning `{ ...process.env, ...settings.claudeCodeEnv }`, passed as `env` to the `spawn("claude", …)` call.

- [ ] **Step 1: Evidence gate (owner's machine, claude-mem installed, worker running)**
  Run: `sqlite3 ~/.claude-mem/claude-mem.db 'select count(*) from sdk_sessions'`, then `echo hi | claude -p --no-session-persistence --strict-mcp-config --tools Read`, wait 10 s, then the same count.
  Expected: if the count rose, claude-mem's hooks fire in orchestrator steps: continue. If not, stop here, mark Task 2 skipped in `task_plan.md` with both counts, and leave the README unchanged.

- [ ] **Step 2: Write the failing test** `test("claude-code steps get claude-mem's step overrides on top of the parent environment")`: `const env = claudeCodeEnv()`; expect `env.CLAUDE_MEM_MEMORY_INSTRUCTIONS_ENABLED` `"false"`, `env.CLAUDE_MEM_FILE_READ_GATE_ENABLED` `"false"`, `env.PATH` equal to `process.env.PATH`.
  Run: `bash tests/test-orchestrator.sh`
  Expected: FAIL (`claudeCodeEnv` is not exported)

- [ ] **Step 3: Implement** the Interfaces above, and add to the README section: `The orchestrator's steps have no MCP tools, so it turns off claude-mem's tool instructions and file read gate for them; claude-mem still records each step.`
  Run: `for t in tests/*.sh; do bash "$t" || exit 1; done`
  Expected: every test prints `PASS`

- [ ] **Step 4: Commit**
  `git add config/config.json orchestrator README.md && git commit -m "Orchestrator: turn off claude-mem's tool instructions and read gate in steps"`

### After the last task

- [ ] Push the branch (`git push -u origin <branch>`; the pre-push hook runs every test).
- [ ] Report as **unverified** until a new session with claude-mem installed shows: claude-mem's timeline at session start without `work_state` text, the five overlapping skills absent from the skill list, and brainstorming searching `mem_search` before its first question.
