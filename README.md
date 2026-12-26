# Projects — one workflow plugin for coding agents

One plugin that brings the same workflow to Claude Code (including Claude Code
pointed at Ollama), Codex and Cursor.

**Repo map:** a Claude artifact that maps the whole repo, built from its own
files, with the code graph beside it. Its front page draws the code graph as
a contour map and reads `map.json` and `graph.json` when it loads. Build it with
`python3 scripts/repo-map.py <dir>`, save the code graph's layout with
`node scripts/save-layout.mjs <dir>` (needs Playwright; without this step, a first
visit to the code graph waits while the browser works the layout out) and publish `<dir>/index.html` as an
artifact with `map.html` (the detailed map), `map.json`, `code-graph.html`
(every node and link) and `graph.json` as its files.

| Source | Reviewed through | Role |
| --- | --- | --- |
| obra/superpowers | 22f0b46 | Process skills: brainstorming, writing-plans, TDD, debugging, review |
| OthmanAdi/planning-with-files | e400c9c | Durable `task_plan.md` / `findings.md` / `progress.md` + lifecycle hooks |
| DietrichGebert/ponytail | 2f9ecb8 | Smallest-complete-change implementation rules |
| rebelytics/one-skill-to-rule-them-all | 407f624 | task-observer: logs friction and corrections, proposes skill fixes through a reviewed branch (CC BY 4.0) |
| nextlevelbuilder/ui-ux-pro-max-skill | 95b29e8 | ui-ux-pro-max: offline UI/UX search and a persisted design system (MIT) |
| JuliusBrussee/caveman | 1564f48 | terse: short replies that keep every technical fact; adapted from Caveman, unofficial (Apache-2.0) |
| affaan-m/ECC | 4adeee6 | benchmark-optimization-loop, secure-coding, inherit-legacy-style (MIT); the high-risk questions in writing-plans (from change-impact) and the two-reviewer gate in requesting-code-review (from santa-method by Ronald Skelton) |

_Reviewed through_: the upstream commit (7-character ID) this repo's copy was last compared against; upstream changes after it are not reviewed yet.

**Contract:** Superpowers picks the _process_; planning files own _what/when_;
ponytail owns _how little code_. The full contract is
[`hooks/contract.md`](hooks/contract.md), injected at every session start.

## Skills

| Skill | Use it to |
| --- | --- |
| [brainstorming](skills/brainstorming/SKILL.md) | Turn an idea into an agreed design before building anything |
| [writing-plans](skills/writing-plans/SKILL.md) | Break a design into small, testable tasks |
| [executing-plans](skills/executing-plans/SKILL.md) | Work through a plan yourself, task by task |
| [subagent-driven-development](skills/subagent-driven-development/SKILL.md) | Hand each plan task to a fresh subagent, with review between tasks |
| [dispatching-parallel-agents](skills/dispatching-parallel-agents/SKILL.md) | Run independent tasks at the same time |
| [using-git-worktrees](skills/using-git-worktrees/SKILL.md) | Start feature work in its own isolated checkout |
| [test-driven-development](skills/test-driven-development/SKILL.md) | Write the failing test first, then the code |
| [systematic-debugging](skills/systematic-debugging/SKILL.md) | Find a bug's root cause before fixing it |
| [verification-before-completion](skills/verification-before-completion/SKILL.md) | Run the checks and show their output before saying "done" |
| [requesting-code-review](skills/requesting-code-review/SKILL.md) | Get a review before merging |
| [receiving-code-review](skills/receiving-code-review/SKILL.md) | Check review feedback before acting on it |
| [finishing-a-development-branch](skills/finishing-a-development-branch/SKILL.md) | Decide how to merge, open a PR or clean up finished work |
| [planning-with-files](skills/planning-with-files/SKILL.md) | Keep `task_plan.md`, `findings.md` and `progress.md` on disk across sessions |
| [ponytail](skills/ponytail/SKILL.md) | Make the smallest change that fully solves the task |
| [ponytail-review](skills/ponytail-review/SKILL.md) | Review one change: bugs, risks, tests and over-engineering |
| [ponytail-audit](skills/ponytail-audit/SKILL.md) | Rank bloat across the whole repo |
| [ponytail-debt](skills/ponytail-debt/SKILL.md) | List the shortcuts ponytail left behind |
| [task-observer](skills/task-observer/SKILL.md) | Log friction and corrections, then propose skill fixes |
| [ui-ux-pro-max](skills/ui-ux-pro-max/SKILL.md) | Search UI/UX styles, palettes, fonts and rules for interface work |
| [terse](skills/terse/SKILL.md) | Get short, direct replies that keep every technical detail |
| [benchmark-optimization-loop](skills/benchmark-optimization-loop/SKILL.md) | Make something faster with a measured, repeatable loop |
| [secure-coding](skills/secure-coding/SKILL.md) | Check security while writing code that handles logins, input, secrets or payments |
| [inherit-legacy-style](skills/inherit-legacy-style/SKILL.md) | Record a codebase's unwritten conventions before adding to it |
| [using-superpowers](skills/using-superpowers/SKILL.md) | Pick the right skill when unsure |

## A first session

You don't call skills by hand; the agent picks them. Ask for something like
"add a dark mode toggle" and expect:

1. Questions, one per message, until the design is agreed; a bigger change
   ends with a spec in `docs/specs/`.
2. A plan of small tasks, saved in `docs/plans/`, with session progress in
   `.planning/<id>/` (and the SDD ledger under `.superpowers/sdd/` when using
   subagent-driven-development).
3. Each task built test-first, as the smallest change that works, and committed.
4. The checks run and their output shown before the agent says it's done, then
   a review.

The stages and what each one saves are in [`hooks/contract.md`](hooks/contract.md).

## Before you install

This plugin replaces the separately installed `superpowers`, `ponytail`, `planning-with-files`,
`task-observer` and `ui-ux-pro-max`. Leaving them on shows every skill twice, so
remove them first:

- **Claude Code:** turn those plugins off (in claude.ai, they sync from your
  organization's plugin settings), and delete any `.claude/skills/ui-ux-pro-max`
  folder you copied from upstream.
- **Codex:** uninstall them from `/plugins`.
- **Cursor:** delete their folders from `~/.cursor/skills` and their entries from
  `~/.cursor/hooks.json`.
- **Upstream task-observer installed as a skill** (the skills CLI,
  `.claude/skills/`, or a claude.ai upload) with an activation block in
  CLAUDE.md: remove that skill folder and the block. To keep its log, set
  `PWF_OBSERVE_ROOT` to the folder that holds its `skill-observations/`.

## Using it with claude-mem

claude-mem (thedotmack/claude-mem) is a separate memory plugin; this plugin
doesn't install or run it.

- **Install:** `npx claude-mem install --provider claude` (no hosted sign-in;
  compression uses your Claude plan).
- **Telemetry:** on by default. To opt out, answer No at the installer's prompt,
  run `npx claude-mem telemetry disable` afterwards, or export `DO_NOT_TRACK=1`
  before installing.

Three memories, one job each:

- Planning files hold this task's state.
- The task-observer log holds how a skill worked.
- claude-mem holds what happened in a project across sessions. Skills only
  recall from it, and only when its memory search tool (the `search` tool of
  its `mcp-search` server) is present.

Set this in `~/.claude-mem/settings.json` so claude-mem leaves work state to the
planning files:

```json
{ "CLAUDE_MEM_WORK_STATE_ENABLED": "false" }
```

Five claude-mem skills overlap this plugin's:

- make-plan: overlaps writing-plans
- do: overlaps executing-plans and subagent-driven-development
- handoff: overlaps planning-with-files
- design-is: overlaps ui-ux-pro-max (and hands off to make-plan)
- learn-codebase: reads every source file in full, against ponytail

Claude Code has no per-skill switch for a plugin's skills (`skillOverrides`
skips them; `/plugin` turns off the whole plugin), so there: don't call them.
claude-mem's Codex plugin ships them too; turn each off in
`~/.codex/config.toml`, one entry per skill:

```toml
[[skills.config]]
name = "claude-mem:make-plan"
enabled = false
```

Its Cursor install doesn't ship them.

With the orchestrator:

- Its steps have no MCP tools, so it turns off claude-mem's memory instructions
  and file read gate for them (`orchestrator.claudeCodeEnv`).
- Its steps run with every hook off, so no plugin's session-start text reaches
  them and claude-mem doesn't record them.

## Using it with graphify

graphify (Graphify-Labs/graphify) is a separate tool; this plugin doesn't
install or run it. This repo commits its own graph (`graphify-out/`).

- **Install:** `uv tool install graphifyy==0.9.93 --exclude-newer 2026-10-21`
- **Skill (optional):** `graphify install --platform claude` adds graphify's
  skill to Claude Code; `scripts/refresh-graph.py` reads the installed package,
  not the skill.
- **Build or refresh:** after a merge to main, from an up-to-date main:
  1. `python3 scripts/refresh-graph.py prepare` (the graphify skill's `--update` run
     as one script: it re-reads only changed files).
  2. When it writes an extraction prompt (`graphify-out/.graphify_prompt.md`;
     it prints the path), give that to one agent (a smaller model such as Sonnet
     is enough; `finish` checks its output), then run
     `python3 scripts/refresh-graph.py finish`. It checks the extraction, links each
     code or config file to the files it names, keeps community names and ends with those
     to name or re-check. It stops on a kept node whose label uses a word its file lost:
     leave it out of the chunk and pass `--drop ID`, or pass `--keep ID`. It also stops on a link
     a re-read doc stated that the extraction left out: add it back to the chunk, or, when the
     doc no longer states it, pass `--drop SOURCE:TARGET`.
  3. Name them in `graphify-out/.graphify_labels.json`, then run
     `python3 scripts/refresh-graph.py names` (until then `status` fails); commit `graphify-out/`.
  4. With a conflict in `graphify-out/`, merge main, take its copy and refresh again.

  `python3 scripts/refresh-graph.py status` lists stale files and naming still waiting for `names`. Skip `graphify update .`
  here: it reads code only (docs and other files need graphify's own skill), yet marks
  changed docs current without re-reading them, so `refresh-graph.py status` stops
  listing them.
- **Skipped files:** `.graphifyignore` keeps `scripts/*.html`, `README.md`,
  `AGENTS.md` and eval prompts and graders out of graphify's document re-reads,
  since each edit cost a model run; `repo-map.py` names the first three, so path
  links keep their file nodes. A file
  ignored after it was graphed leaves the graph at the next `prepare`.
- **Skip `graphify hook install` here:** it writes its post-commit, post-checkout,
  post-merge and post-rewrite hooks into `core.hooksPath`, which here is the
  tracked `.githooks/` folder.
- **Kept current:** one refresh covers several merges, so a push does not wait
  for it: `test-refresh-graph.sh` only notes how many files the graph is behind
  (it still fails on a refresh left half done). Refresh after a merge to main,
  then rebuild and republish the repo map (top of this page). Until then the
  graph can miss what the last merges added.

When `graphify-out/graph.json` exists, the workflow contract tells agents to
query the graph before searching files. writing-plans, systematic-debugging
and ponytail-review each name the command for their step; brainstorming and
ponytail-audit read `GRAPH_REPORT.md`. Without a graph, nothing changes.

## Coming from Caveman

`terse` is adapted from Caveman's reply voice (not the official Caveman).

- **Always on:** add `Use projects:terse for every reply.` to the project's
  `CLAUDE.md` or `AGENTS.md` (Cursor: a rule). `claude-code:` orchestrator
  steps read `CLAUDE.md` too but can't load skills, so there it is at most a
  hint to be brief; other models' steps don't read it.
- **Saved files stay plain:** specs, plans, commits and other saved files keep
  normal prose; only chat replies get shorter.
- **Want compress, stats, cavecrew or the Engine?** Those stay in the Caveman
  plugin. Its hooks already inject the voice, so with both installed, leave out
  the always-on line and don't call `projects:terse`. In Codex you can also
  turn ours off in `~/.codex/config.toml`:

```toml
[[skills.config]]
name = "projects:terse"
enabled = false
```

Claude Code and Cursor have no per-skill switch for a plugin's skills.

## Install

<!-- install: generated by scripts/sync-config.py from config/install.md; edit that file -->
**Claude Code** (also covers Ollama, since that is Claude Code underneath):

```
/plugin marketplace add nxgntch/Projects
/plugin install projects@projects
```

Skills appear as `projects:<name>`, e.g. `projects:brainstorming`.

**Codex:**

```bash
codex plugin marketplace add nxgntch/Projects
codex plugin add projects@projects
```

Then run `codex`, open `/hooks`, and trust the plugin's hooks. Plugin hooks are on
by default from Codex 0.131; 0.126 to 0.130 need `plugin_hooks = true` under
`[features]` in `~/.codex/config.toml`.

**Cursor** (clone + one-time script):

```bash
git clone https://github.com/nxgntch/Projects
bash Projects/scripts/install-cursor.sh            # all projects (~/.cursor)
bash Projects/scripts/install-cursor.sh --project  # only the current project
```

The script needs `python3` on your PATH. Hooks and skills point into the clone, so keep it where it is. On Windows, turn on Developer Mode first: the script links the skills.

- **Update:** `git pull`, then re-run the script.
- **Remove:** re-run it with `--uninstall`.
- **Moved the clone:** re-run the script from the new place; it replaces the old
  hook entries and drops broken skill links.
<!-- install end -->

## Troubleshooting

- **Every skill shows up twice:** the separate plugins are still on; see
  [Before you install](#before-you-install).
- **Hooks don't run in Codex:** trust them in `/hooks`; see the Codex steps in
  [Install](#install).
- **Cursor hooks or skills broke after moving the clone:** re-run
  `install-cursor.sh` from the new place.
- **The observation log looks empty:** the session-start scan names any filled
  log under or beside the working folder; set `PWF_OBSERVE_ROOT` to that folder.
- **Planning hooks are in the way for one session:** set `PLANNING_DISABLED=1`
  ([settings](docs/settings.md)).

## Standalone orchestrator (LangGraph.js)

`orchestrator/` runs the same workflow without a coding tool, as a TypeScript
LangGraph.js graph: brainstorm (one question at a time), approve the spec,
plan, approve the plan, then implement each task and run its check (debugging
when the check fails), and finish with a review.

- **Prompts:** each step's prompt is the matching skill from `skills/`
  (`orchestrator.prompts` in `config/config.json`).
- **When it stops:** only when every check passes and the review approves, or
  when a limit in `config/config.json` stops it. Once the run has its branch, it
  names it. A run stopped by a failing check ends with what its last debug step
  reported.
- **Debug:** when a check cannot start without a file the plan leaves out (such
  as `tests/__init__.py`), debug adds the smallest one. The run prints what each
  debug step reports.
- **Finish:** an approved run shows the finishing-a-development-branch menu:
  1 fast-forwards the branch you started on and deletes the run's branch, 2
  prints the push command (the orchestrator makes no network call), 3 keeps the
  branch. A run started on a detached HEAD has no option 1; `--auto` keeps.
- **Review:** only critical or important findings (by effect, as the reviewer
  text says) start another round; minor ones (style, extras the plan doesn't
  ask for) are listed at the end. The review diff leaves out the saved spec and plan; the plan reaches the reviewer in its prompt.
  A fix round runs on receiving-code-review: it checks each finding against the
  code first and may decline one with reasons, which the next review reads.
- **Resume:** progress is saved after every step to `.planning/orchestrator.sqlite`
  (`orchestrator.checkpointFile`, kept out of git). A run that stops on an error
  (e.g. a step the model refuses twice) keeps its checkpoints and prints the
  command that resumes it (the work so far is on the run's branch); a run that reaches an outcome (done, or stopped by a
  limit or a failing check) deletes them and cannot be resumed. Resume with the
  same `--root` (and the same `--model`, if you gave one): another root has another
  checkpoint file.
- **Commands:** every command the model wants to run asks you first. The check
  commands run without asking because you approved them in the plan. Every
  command runs without your secret environment variables (names matching
  `orchestrator.secretEnv`, values matching `orchestrator.secretValue`), so a
  check can't use an API key or token.
- **Commits:** start from a clean git tree. Each run switches to its own branch,
  `orchestrator/<request>-<start commit>`, and each task becomes a commit there
  once its check passes, so you can review or undo it on its own. Leave the
  project alone while a run works: what you save there lands in its commits, or
  is lost when the test-first check sets the project back.
- **Test-first check:** a task the plan marks `red` (new behaviour or a bug
  fix) must also fail its check with its non-test changes stashed; a check that
  passes without them doesn't test the change, and goes to debug. Files a check
  only needs to start (`conftest.py`, a test runner's config, an `__init__.py`
  that holds no code and held none before the task) stay in place. When a file
  that can hold such settings (`package.json`, `pyproject.toml`) changed beside
  other code, the check runs once more without only that code; a pass is noted
  for the review.
- **UI changes:** the brainstorm step names a design search; the orchestrator
  runs `skills/ui-ux-pro-max`'s search (needs `python3`) before the spec
  approval, writing `design-system/<project>/MASTER.md` into the project (or
  reusing an existing one), which is committed with the first task. A plan with
  a design system is reviewed against ui-ux-pro-max's delivery checks too.
- **One review, at the end:** as in the inline (executing-plans) path; a review
  per task would add a model call per task with no measured gain.
- **Observations:** when a run had friction (a spec or plan sent back, a failing
  check, a check that may not test its code, review findings), it ends with an observe step that logs task-observer
  observations to the same log your coding tool uses (`PWF_OBSERVE_ROOT`).

Needs Node 22.18+. Models:

- `claude-code:<model>` (default): runs each step through the `claude` CLI
  signed in with your Claude plan, so no API key is needed. Those steps can read
  and edit files but run no commands; the orchestrator runs every check itself.
- `--model ollama:<name>`.

Run it from the project you want to change, or point at it with `--root <dir>`:

```bash
npm ci --prefix Projects/orchestrator   # once per clone and after package-lock.json changes; downloads better-sqlite3's prebuilt binary (no lockfile hash covers it)
node Projects/orchestrator/src/cli.ts "add a dark mode toggle"
node Projects/orchestrator/src/cli.ts --thread <id> --root <dir> [--model <name>]   # resume a run that stopped on an error
```

- **Tokens:** each model call prints the tokens it used (and, for
  `claude-code:`, what it would cost at API prices).
- **Baseline:** `bash orchestrator/baseline/run.sh <out-dir>` runs three fixed
  sample tasks and reports tokens, time and whether hidden checks pass; see
  [`orchestrator/baseline/README.md`](orchestrator/baseline/README.md).
  [`orchestrator/benchmark/README.md`](orchestrator/benchmark/README.md) times it
  together with the hook and tooling tests.
- **`--auto`:** runs unattended, e.g. on a schedule. It answers the first question
  with `orchestrator.autoAnswer` (a second one stops the run), approves the spec and plan, and declines every
  command a model asks to run mid-step. The plan's checks still run and decide,
  unasked: they and the code they test are model-written, so run `--auto` only
  in a throwaway checkout or container.

## Layout

| Path | What it is |
| --- | --- |
| `skills/` | Every skill, one copy |
| `hooks/` | Hook scripts wired in `hooks.json` (Claude Code + Codex), listed under [Hooks](#hooks); `contract.md`, the workflow contract injected at session start |
| `.claude-plugin/` | Claude Code manifest + marketplace |
| `.codex-plugin/`, `.agents/plugins/` | Codex manifest + marketplace |
| `config/` | `config.json`: the one file to edit for plugin config; `install.md`: the README install steps; `scripts/sync-config.py` writes the rest |
| `scripts/` | `install-cursor.sh`: Cursor installer; `repo-map.py`: builds the repo map site from this repo's own files: the front page from the `atlas.html` template, the detailed map from the `repo-map.html` template, and `code-graph.html` (every node and link, with explain, affected and path lookups) with `graphify-out/graph.json` beside it; `save-layout.mjs`: puts the code graph's layout in the built site's `graph.json`, with Playwright; `refresh-graph.py`: refreshes the code graph for a change in two commands around its one model step |
| `orchestrator/` | Standalone LangGraph.js runner of the workflow; not shipped with the plugin |
| `tests/` | `for t in tests/*.sh; do bash "$t"; done` |
| `.githooks/` | `pre-commit`, `pre-push`, `review.md`, `re-review.md`, `run-tests.sh`: local commit and push gates; how they pick tests and when the review runs is in [`AGENTS.md`](AGENTS.md) |
| `evals/` | Skill behaviour tests for `claude plugin eval`: a request per case and graders for which skill loads and how it answers; see [`evals/README.md`](evals/README.md) |
| `.claude/` | `settings.json`: turns off plugins, skills and connectors this repo doesn't use (Slack, Notion, Figma, Linear, Asana, HubSpot and Atlassian, by URL in `deniedMcpServers`), for Claude Code sessions here; denies reading `.env` files, `~/.ssh` and `~/.aws`; two SessionStart hooks: one installs graphify (pinned in `versions`) in a cloud session that lacks it, one turns on the git hooks (`core.hooksPath .githooks`) unless a hooks path is already set |
| `.kilo/` | Kilo Code project config, kept thin: `kilo.json` loads root [`AGENTS.md`](AGENTS.md) as its instructions; no `command/` or `agent/` folders, no root `kilo.json`, and no MCP, provider or permission overrides unless asked |
| `.cursor/` | Cursor project config kept as thin as `.claude/`: `rules/agents.mdc` always applies and points at root [`AGENTS.md`](AGENTS.md) (`@AGENTS.md`, same idea as `CLAUDE.md`). Do not commit `hooks.json` or `skills/` here — those come from `scripts/install-cursor.sh` (`~/.cursor` or `--project`) |
| `graphify-out/` | Knowledge graph of this repo built by graphify: `graph.json`, `GRAPH_REPORT.md`, `manifest.json` and `.graphify_labels.json` (community names); refresh with `scripts/refresh-graph.py` |
| `docs/` | `specs/` from brainstorming, `plans/` from writing-plans, generated [`settings.md`](docs/settings.md); see [`docs/README.md`](docs/README.md) |

### Hooks

- `plan-inject.sh`: the open plan at session start.
- `session-start.sh`: wraps `plan-inject.sh` for Cursor.
- `superpowers-session-start.sh`: the contract; for a clone of this repo one folder down whose git hooks are off, it turns them on when the clone's origin has this plugin repo's owner, and names the command when it does not or cannot; a start after `/clear` or a compaction also forgets what the gates, the no-plan nudge and the observer's stop check asked that session, and the gates count only skills loaded since; every start removes gate and nudge marks, hook records and clear/compact cuts older than 30 days, and the first one records the session's git hooks for `verify-gate.sh`. In Claude Code each start also puts `git-wrapper/git` first on the Bash tool's PATH: it refuses a commit or push that would skip the repo's git hooks (a skip flag, an alias to one, any shell alias, a quoted alias to a commit or push, a typo `help.autocorrect` would run, a hooks folder other than the repo's own, a commit run outside its work tree, a hook weaker than this session's record), read after bash has parsed the command; it passes every other git call on to git with the same arguments (each commit or push, and any word not on its list of common commands, costs it a few git lookups first).
- `post-tool-use.sh`: the progress reminder after edits, and once a session, after 5 edits with no plan, a line asking for one (a subagent's edits do not count).
- `stop.sh`: the stop gate: a phase in progress.
- `review-gate.sh`: refuses the first merge of a pull request (a merge tool call, `gh pr merge`, or a `gh api` write to `pulls/<n>/merge`) until requesting-code-review is loaded.
- `verify-gate.sh`: refuses the first commit, push, pull request, GitHub file-tool write or `gh api` commit until verification-before-completion is loaded. It refuses every time: a commit or push that skips the git hooks as plainly written (a skip flag, `HOME`, `XDG_CONFIG_HOME` or `XDG_CACHE_HOME` set on the call, or `HOME=` in its quoted text, a dashed `git-commit` or `git-push`), a `git config` that unsets the hooks path or points it at `/dev/null`, a commit or push once the git hooks the session started with (or turned on since) are weaker (a hook gone, not executable, or with other content: an edited hook would run on the commit or push that carries it; one that origin's main branch, as last fetched, already holds is fine, a hook that main removed is still refused), and an API commit (a GitHub file-tool write, or a `gh api` write to the contents or git endpoints or GraphQL's `createCommitOnBranch`, or any other client naming those endpoints other than a plain `curl` read) to a repo the checkout pushes to (any remote, the checkout one folder down included) when it has a hooks path. It reads the command's text; in Claude Code `git-wrapper/git` also checks each git call after bash has parsed it, so a quoted flag, a moved git folder and hooks changed earlier in the same call are refused there. Codex has no wrapper, and a git started past it (a full path, a changed `PATH`) or older than 2.31 skips it: there a quoted flag goes unseen, and a hook changed in the same call is noticed at the next commit or push. A repo the session did not record (cloned after it started, or outside its folder and the ones one down) has no hooks to compare with, so changing them there is not noticed. To accept a hooks change on purpose, start a new session (`/clear` keeps the record).
- `code-gate.sh`: refuses the first edit of a project file that is not Markdown (a code notebook cell, or a file a Codex `apply_patch` names, included) until ponytail and test-driven-development are loaded.
- `observe.sh` (task-observer): the review line at session start, the lookup after each Skill call, a gate that refuses the session's first other Skill load until task-observer is loaded (a skill `skill-trigger.sh` asks for passes), and once a session at stop, a check that an observation the reply mentions was written.
- `observe-sync.sh`: with `PWF_OBSERVE_REMOTE` set, pulls the log at session start and pushes new observations at stop, holding back anything that looks like a secret.
- `skill-trigger.sh`: before each prompt, names the skill whose trigger phrases (config `skillTriggers`) the prompt carries, so it loads before a reply from memory.

`skill-trigger.sh` and the gates (`review-gate.sh`, `verify-gate.sh`, `code-gate.sh` and `observe.sh`'s gate) run in Claude Code and Codex only: the Cursor installer leaves them out. In Claude Code, a gate's refusal also covers the rest of the parallel batch it arrives in; the next call after the refusal reaches the session's transcript (a subagent's included) goes through. Codex's hook docs name no Skill tool, so there each gate asks once whatever was loaded, and `observe.sh`'s gate and per-skill lookup never fire; `code-gate.sh` reads the files a Codex `apply_patch` names, and with no project folder set the gates take the `cwd` Codex sends as the project. Cursor's hook tool names include no Skill tool either, so the per-skill lookup does not run there.

Changing this repo? Follow [`AGENTS.md`](AGENTS.md): it lists what to update
together, and `git config core.hooksPath .githooks` turns on the pre-commit and pre-push checks (Claude Code sessions here do it themselves; one opened in the parent folder turns them on for a clone whose origin has this repo's owner, and names the command otherwise).

Settings (environment variables): see [`docs/settings.md`](docs/settings.md).
