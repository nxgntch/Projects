# Projects Repo Map

One workflow for coding agents: Superpowers process skills, planning-with-files durable plans, ponytail smallest-complete-change implementation, task-observer skill improvement from logged friction, terse replies, and ui-ux-pro-max offline UI/UX search.

302 tracked files · 21 skills · 8 hooks wired · 19 test scripts · v1.15.32. The interactive version is this repo's GitHub Pages site; `repo-map.html` is the same page.

## Top-level folders

| Folder | Files | What |
| --- | --- | --- |
| `skills/` | 119 | Every skill, one copy |
| `hooks/` | 11 | Hook scripts (plan inject, contract inject, progress reminder, stop gate, task-observer's `observe.sh`: the review line at session start, the lookup after each Skill call, and once a session at stop, a check that an observation the reply mentions was written; `observe-sync.sh`: with `PWF_OBSERVE_REMOTE` set, pulls the task-observer log at session start and pushes new observations at stop), `contract.md`, `hooks.json` for Claude Code + Codex |
| `.claude-plugin/` | 2 | Claude Code manifest + marketplace |
| `.codex-plugin/`, `.agents/plugins/` | 2 | Codex manifest + marketplace |
| `config/` | 2 | `config.json`: the one file to edit for plugin config; `install.md`: the README install steps; `scripts/sync-config.py` writes the rest |
| `scripts/` | 6 | `install-cursor.sh`: Cursor installer; `repo-map.py`: builds the repo map page from this repo's own files, with `repo-map.html` as its template, and the code graph page from `code-graph.html`; `refresh-graph.py`: refreshes the code graph for a change in two commands around its one model step |
| `orchestrator/` | 30 | Standalone LangGraph.js runner of the workflow; not shipped with the plugin |
| `tests/` | 20 | `for t in tests/*.sh; do bash "$t"; done` |
| `.githooks/` | 1 | `pre-push` runs every test, side by side, before a push |
| `evals/` | 70 | Skill behaviour tests for `claude plugin eval`: a request per case and graders for which skill loads and how it answers; see [`evals/README.md`](evals/README.md) |
| `.github/` | 3 | CI runs every test on each push and pull request, and the gate-tagged skill evals on a pull request that changes a skill, an eval or the config (with the `ANTHROPIC_API_KEY` secret); each push to main builds the repo map and publishes it as the GitHub Pages site |
| `.claude/` | 2 | `skills/graphify`: a link to `.agents/skills/graphify/`, so Claude Code sessions can refresh the code graph; `settings.json`: turns off plugins, skills and connectors this repo doesn't use (Slack, Notion, Figma, Linear, Asana, HubSpot and Atlassian, by URL in `deniedMcpServers`), for Claude Code sessions here; its Stop hook asks a session to republish the repo map when the map's sources changed; its `env` sets `PWF_OBSERVE_REMOTE`, the repo `hooks/observe-sync.sh` syncs the task-observer log with |
| `graphify-out/`, `.agents/skills/graphify/` | 16 | Knowledge graph of this repo built by graphify: `graph.html` (open in a browser), `graph.json`, `GRAPH_REPORT.md`; and graphify's skill |
| `docs/` | 9 | `specs/` from brainstorming, `plans/` from writing-plans; see [`docs/README.md`](docs/README.md) |
| `.gitattributes`, `.gitignore`, `.graphifyignore`, `AGENTS.md`, `CLAUDE.md`, `README.md`, `REPO-MAP.md`, `code-graph.html`, `repo-map.html` | 9 | Files at the repo root |

## The workflow a session follows

| Stage | Skill | Output |
| --- | --- | --- |
| Clarify intent / design | `brainstorming` | `docs/specs/YYYY-MM-DD-<topic>-design.md`; a small change stays in chat |
| Implementation plan | `writing-plans` | `docs/plans/YYYY-MM-DD-<feature-name>.md`, linked from `task_plan.md`'s `Plan file:` line |
| Execute tasks | `executing-plans` or `subagent-driven-development` | Commits per task; the SDD ledger (`.superpowers/sdd/<plan>/progress.md`) |
| Implement each task | `ponytail` + `test-driven-development` when writing code | Code + tests; skipped extras under `## Skipped (ponytail)` in `task_plan.md` |
| Bugs | `systematic-debugging` before speculative fixes | Root cause, a failing test that reproduces it, then the fix |
| Before claiming done | `verification-before-completion` | Fresh command output stated with the claim |
| Review | `requesting-code-review` / `ponytail-review` | Findings and a verdict in the reply; ponytail-review changes no code |
| Any multi-step task, from before its first tool call: corrections, friction, skill gaps | `task-observer` | One file each in the observation log; skills change only through its review, a request naming the skill, or a skill giving wrong output now |

## Skills

| Skill | Use | Lines | Supporting files |
| --- | --- | --- | --- |
| `brainstorming` | Turn an idea into an agreed design before building anything | 185 | 1 |
| `writing-plans` | Break a design into small, testable tasks | 218 | 1 |
| `executing-plans` | Work through a plan yourself, task by task | 232 | 3 |
| `subagent-driven-development` | Hand each plan task to a fresh subagent, with review between tasks | 192 | 10 |
| `dispatching-parallel-agents` | Run independent tasks at the same time | 58 | 0 |
| `using-git-worktrees` | Start feature work in its own isolated checkout | 107 | 0 |
| `test-driven-development` | Write the failing test first, then the code | 169 | 1 |
| `systematic-debugging` | Find a bug's root cause before fixing it | 146 | 5 |
| `verification-before-completion` | Run the checks and show their output before saying "done" | 76 | 0 |
| `requesting-code-review` | Get a review before merging | 40 | 1 |
| `receiving-code-review` | Check review feedback before acting on it | 66 | 0 |
| `finishing-a-development-branch` | Decide how to merge, open a PR or clean up finished work | 217 | 0 |
| `planning-with-files` | Keep `task_plan.md`, `findings.md` and `progress.md` on disk across sessions | 75 | 17 |
| `ponytail` | Make the smallest change that fully solves the task | 54 | 0 |
| `ponytail-review` | Review one change for over-engineering | 108 | 0 |
| `ponytail-audit` | Rank bloat across the whole repo | 109 | 0 |
| `ponytail-debt` | List the shortcuts ponytail left behind | 43 | 0 |
| `task-observer` | Log friction and corrections, then propose skill fixes | 114 | 11 |
| `ui-ux-pro-max` | Search UI/UX styles, palettes, fonts and rules for interface work | 131 | 44 |
| `terse` | Get short, direct replies that keep every technical detail | 101 | 2 |
| `using-superpowers` | Pick the right skill when unsure | 49 | 2 |

## Hooks

| Event | Runs | On | What it does |
| --- | --- | --- | --- |
| SessionStart | `plan-inject.sh` |  | planning-with-files: plan injection at session start. Claude Code and Codex run it from hooks/hooks.json; Cursor's session-start.sh wraps its output. Critical for session recovery after /clear — dumps actual content, not just advice. |
| SessionStart | `superpowers-session-start.sh claude` |  | Inject the workflow contract at session start (Cursor, or Claude Code/Codex with `claude`). Lives beside planning-with-files hooks; does not replace plan injection. |
| SessionStart | `observe-sync.sh start` |  | Keep the task-observer log in a git repo so it outlives a cloud container (tests/test-observe-sync.sh). The plugin's own SessionStart and Stop hooks run it, so it syncs whatever folder a session starts in. observe-sync.sh start clone PWF_OBSERVE_REMOTE into PWF_OBSERVE_CLONE (unset: the log root), or pull it if already there observe-sync.sh stop commit new observations and push them Unset PWF_OBSERVE_REMOTE: does nothing. Always exits 0: a hook must never stop a session. |
| PostToolUse | `post-tool-use.sh claude` | Write\|Edit | planning-with-files: Post-tool-use hook for Cursor, or Claude Code/Codex with `claude`. Injects a reminder after file modifications using each tool's context field. |
| PostToolUse | `observe.sh skill claude` | Skill | task-observer hooks. Always exits 0: a hook must never stop a session. observe.sh status session start: one line on the log's review state, or nothing observe.sh skill [claude] after a Skill call (hook JSON on stdin): the skill's open observations, else {} observe.sh stop [claude] Stop (hook JSON on stdin): once a session, block when the reply mentions an observation but no observation file changed since the session began The log root is PWF_OBSERVE_ROOT, as in the skill's scripts; a relative root counts as no log. |
| Stop | `observe.sh stop claude` |  | task-observer hooks. Always exits 0: a hook must never stop a session. observe.sh status session start: one line on the log's review state, or nothing observe.sh skill [claude] after a Skill call (hook JSON on stdin): the skill's open observations, else {} observe.sh stop [claude] Stop (hook JSON on stdin): once a session, block when the reply mentions an observation but no observation file changed since the session began The log root is PWF_OBSERVE_ROOT, as in the skill's scripts; a relative root counts as no log. |
| Stop | `observe-sync.sh stop` |  | Keep the task-observer log in a git repo so it outlives a cloud container (tests/test-observe-sync.sh). The plugin's own SessionStart and Stop hooks run it, so it syncs whatever folder a session starts in. observe-sync.sh start clone PWF_OBSERVE_REMOTE into PWF_OBSERVE_CLONE (unset: the log root), or pull it if already there observe-sync.sh stop commit new observations and push them Unset PWF_OBSERVE_REMOTE: does nothing. Always exits 0: a hook must never stop a session. |
| Stop | `stop.sh claude` |  | planning-with-files: Stop hook for Cursor, or Claude Code/Codex with `claude`. While a phase is in progress, Cursor gets a followup_message and Claude Code/Codex get one stop block, again only once the plan has changed. A gated plan (.mode has "gate") defers to the skill's completion gate instead. Always exits 0 — uses JSON stdout for control. |

## One config folder writes the rest

Edit `config/config.json`, `config/install.md`, then run `python3 scripts/sync-config.py`; it writes `.agents/plugins/marketplace.json`, `.agents/skills/graphify/.graphify_version`, `.claude-plugin/marketplace.json`, `.claude-plugin/plugin.json`, `.codex-plugin/plugin.json`, `README.md`, `docs/settings.md`, `hooks/hooks.json`.

## Standalone orchestrator

```mermaid
flowchart LR
  START(("start")) --> start
  ask --> brainstorm
  writePlan --> approvePlan
  implement --> verify
  debug --> verify
  stop --> observe
  observe --> END(("end"))
  approveSpec --> writePlan
  approveSpec --> brainstorm
  approvePlan --> implement
  approvePlan --> writePlan
  start --> stop
  start --> brainstorm
  brainstorm --> ask
  brainstorm --> approveSpec
  verify --> implement
  verify --> checkAll
  verify --> stop
  verify --> debug
  checkAll --> implement
  checkAll --> review
  review --> observe
  review --> implement
```

| Step | Prompt files |
| --- | --- |
| brainstorm | `brainstorming/SKILL.md` |
| plan | `writing-plans/SKILL.md` |
| implement | `ponytail/SKILL.md`, `test-driven-development/SKILL.md` |
| debug | `systematic-debugging/SKILL.md`, `ponytail/SKILL.md` |
| review | `requesting-code-review/code-reviewer.md`, `ponytail-review/SKILL.md` |
| observe | `task-observer/references/signals.md` |

## Tests

| Test | Checks that |
| --- | --- |
| `test-config.sh` | config/config.json is the one source: every generated file matches it, a hand edit is caught, a bad key fails loudly. |
| `test-cursor-hooks.sh` | Cursor-format session-start and post-tool-use hooks: plan context and edit reminder, found via CURSOR_PROJECT_DIR. |
| `test-drift.sh` | What the docs and configs point at still exists, the docs agree with config/config.json, and shipped changes bump the version. |
| `test-find-polluter.sh` | find-polluter.sh refuses to run when the path it watches for already exists, instead of reporting every test clean. |
| `test-install-cursor.sh` | Cursor installer: merges our hooks once, keeps foreign hooks (even another plugin's stop.sh), links skills, uninstalls cleanly; installed stop hook finds the project via CURSOR_PROJECT_DIR from any cwd; a moved clone's old entries and broken skill links are cleaned up on re-run. |
| `test-ledger.sh` | ledger-append.sh keeps one whole JSON line per entry when several agents append to one ledger at once, and caps each summary at 200 characters. |
| `test-observe-sync.sh` | hooks/observe-sync.sh keeps the task-observer log in a git repo (PWF_OBSERVE_REMOTE): start clones or pulls it, stop commits and pushes new observations, a second session sees them, and without a remote or with an unreachable one it does nothing and never fails a session. |
| `test-observer.sh` | The task-observer scripts resolve one log root (PWF_OBSERVE_ROOT), create and read the observation log, and refuse a relative root. |
| `test-orchestrator.sh` | The LangGraph.js orchestrator typechecks and its graph tests pass; needs the Node in orchestrator/package.json engines. |
| `test-plan-dir.sh` | Hooks find a plan created the skill's default way: <paths.planning>/<date>-<slug>/ via init-session.sh. All three hooks pick the same plan: a broken PLAN_ID or PWF_PLAN_ROOT selects none, a valid absolute pin its root plan. |
| `test-plan-select.sh` | Hooks pick the one open plan, refuse clearly when several are open, cap what they inject, and the stop gate blocks only while a phase is in progress and the plan has changed since its last block. |
| `test-plans-dir.sh` | skills/writing-plans/scripts/plans-dir prints the folder to save a plan in: <toplevel>/<paths.plans> when PWF_PLANS_ROOT is unset, $PWF_PLANS_ROOT/<repo> when set, refuses a relative root, and warns when a synced log's clone (PWF_OBSERVE_REMOTE set) does not hold the folder (in a cloud session, CLAUDE_CODE_REMOTE=true, printing <toplevel>/<paths.plans> instead) or when run from the repo that holds PWF_PLANS_ROOT. |
| `test-pre-push.sh` | .githooks/pre-push, the one copy of the test loop CI runs: it passes when every test passes, fails and prints the output of any test that fails, and refuses to run over uncommitted changes. |
| `test-refresh-graph.sh` | scripts/refresh-graph.py's checks, without graphify: a node of a re-read file that the extraction left out is caught before the merge (unless named in --drop), a link that disappeared counts as safe only when its node pair is still linked or one end was removed, and a re-clustered community keeps the old name only when it holds most of that community's members, so no stale or doubled name survives. clean() removes only the run's temp files, and finish with nothing pending says to run prepare first. With graphify installed (not on CI), a change that removes code and deletes a doc also refreshes end to end on a copy. |
| `test-repo-map.sh` | The repo map page is built from the repo's own sources and its copy at the repo root is current: every skill, hook script, test, top-level folder, workflow stage and orchestrator step is in its data, no placeholder is left unfilled, and the page carries the fingerprint the republish check compares. Its Stop hook asks once per change for a republish, never inside its own continuation or while a plan run (a paths.sdd workspace) is in progress, also asks for the code graph whenever it asks for the map (a graph or code graph template change counts as a change); the code graph page is built beside the map and the two link to each other, and goes quiet once --record stores the new fingerprint. The published pages are never behind: every file the code graph reads is in the fingerprint, and the record in docs/repo-map.json must match it, so a change fails here until the graph is refreshed and both pages republished. |
| `test-sdd.sh` | The SDD and executing-plans scripts: workspace ownership, task briefs, task-done and review-package refusals. |
| `test-session-start.sh` | Session start injects the workflow contract in both formats, even with no plan; test-drift.sh checks its size budget. |
| `test-single-copy.sh` | The workflow table, the ponytail rules and the plan-run ledger rules each exist in exactly one file: shipped or not (CLAUDE.md, docs, evals, the orchestrator), only dated specs and plans, tests and generated copies may repeat them. |
| `test-ui-ux.sh` | The vendored ui-ux-pro-max skill searches its local data and persists a design system. |

## When you change X, also update Y

| You change | Also update | Checked by |
| --- | --- | --- |
| Plugin name, version, descriptions, category, hooks, settings, paths, check lists | Only `config/config.json`, then run `python3 scripts/sync-config.py`; never hand-edit the files it writes (manifests, marketplaces, `hooks/hooks.json`, `docs/settings.md`, the README install steps) | `test-config.sh` |
| Anything in `skills/`, `hooks/` or `scripts/` | `plugin.version` in `config/config.json`, then sync; Claude Code only delivers updates when it changes | `test-drift.sh` |
| A hook script's name or path | Its `config/config.json` hooks row; add a removed or renamed script to `retiredHookScripts` so the Cursor installer still cleans it up | `test-drift.sh`, `test-install-cursor.sh` |
| Anything that runs another install's copy, links an upstream repo (shipped files, README, AGENTS.md), or fetches over the network | Don't, unless the owner explicitly authorizes it; then add the line's exact text to `checks.authorizedUpstream` in `config/config.json` (upstream owners are listed in `checks.upstreamOwners`) | `test-drift.sh` |
| An environment setting a script reads | `config/config.json` settings, then sync; name new settings `PWF_…` so the check sees them; a default its description states must be the script's `${NAME:-default}` | `test-drift.sh` |
| A pinned tool version (graphify, Claude Code CLI, mermaid, GitHub Actions) | Only `versions` in `config/config.json`, then sync; then the matching `checks.authorizedUpstream` line by hand (the owner re-authorizes the download) | `test-config.sh`, `test-drift.sh` |
| A skill's name (add, rename, remove) | Its folder, its `name:`, `hooks/contract.md`, every `projects:<name>` mention | `test-drift.sh` |
| A file in a skill's folder (`references/`, `scripts/`, `templates/` or beside `SKILL.md`) | Every doc in that skill that names it; a new reference needs a link from `SKILL.md`, any other new file a doc or script that names it | `test-drift.sh` |
| A script (shebang or `.py`) | Keep it executable (`chmod +x`) and Python 3.6-compatible (`checks.python.scripts`); any `hooks/` or `tests/` file it names must exist | `test-drift.sh` |
| A slash command named in any doc | Prefix skills with the plugin name (e.g. `/projects:ponytail`); a bare name must be a skill or a host built-in (`checks.hostCommands`); this plugin ships no commands | `test-drift.sh` |
| A top-level folder | The Layout table in `README.md` | `test-drift.sh` |
| The workflow table or the ponytail rules | Only `hooks/contract.md` / `skills/ponytail/SKILL.md`; never copy them | `test-single-copy.sh` |
| Where specs, plans or design systems are saved | `paths` in `config/config.json`, `brainstorming` / `writing-plans` SKILL.md, `hooks/contract.md`, `docs/README.md`, `.gitignore`, `ui-ux-pro-max/scripts/design_system.py` | `test-drift.sh` |
| The planning folder or SDD workspace name | `paths.planning` / `paths.sdd`, `.gitignore`, every script, hook, test and doc that names it; a rename may leave no old name behind | `test-drift.sh` |
| A skill, its description, or anything injected at session start | Stay within `checks.budgets` in `config/config.json`; raise a budget only on purpose | `test-drift.sh` |
| The orchestrator's model, tools, limits, or which skill files each step uses | Only `orchestrator` in `config/config.json` (`prompts` name files under `skills/`), plus its schema in `orchestrator/src/config.ts` for a new key; needs no plugin version bump; dependencies via `npm install` in `orchestrator/`, committing `package-lock.json` | `test-drift.sh`, `test-orchestrator.sh` |
| The task-observer observation file format | `orchestrator/src/tools.ts` `observationFile` (it writes the same format) | `test-orchestrator.sh` |
| What the repo map shows | Nothing by hand: `scripts/repo-map.py` builds it from `config/config.json`, the README's Layout and Skills tables, `hooks/contract.md`, this table, each `SKILL.md` and each hook's and test's header comment; a new kind of map data goes into the script, never into the page. Every file the graph reads counts as a source (`.graphifyignore` lists the ones it skips), and `test-repo-map.sh` fails until `docs/repo-map.json` matches, so a change carries its refresh and republish; Claude Code loads graphify's skill from `.claude/skills/graphify` and the CLI install is in the README's graphify section. When the map's or the code graph's sources change, run `$(cat graphify-out/.graphify_python) scripts/refresh-graph.py prepare` (the graphify skill's `--update` run as one script: it re-reads only changed files); when it prints an extraction prompt, give that to one agent, then run `refresh-graph.py finish --tokens <its token count>`, which checks the extraction, keeps community names and rebuilds `repo-map.html`, `REPO-MAP.md` and `code-graph.html` at the repo root (`python3 scripts/repo-map.py --build`). Then republish the repo map and the code graph together (`code-graph.html` with `graphify-out/graph.json` as its `graph.json`; both URLs are in `docs/repo-map.json`, and the Stop hook in `.claude/settings.json` asks for both whenever either changes) and commit them with `docs/repo-map.json` and the tracked `graphify-out/` files; `.github/workflows/repo-map.yml` deploys the page to GitHub Pages on each push to main | `test-repo-map.sh` |
| A skill's triggers or behaviour | Its case in `evals/` (or a new one: a request that never names the skill, a `tool_used: Skill` grader and an `llm` grader); the gate tag only in `evals.tag` in `config/config.json` | `claude plugin eval` (run locally, `evals/README.md`; CI runs the gate cases on pull requests, `.github/workflows/evals.yml`); `test-drift.sh` fails while any skill has no case |
| Install steps for a tool | `config/install.md`, then sync (it writes them into `README.md` with the repo and plugin name from config) | `test-config.sh`, `test-drift.sh` |
| A skill's `SKILL.md` | Follow the Skill format section below; inventory and compare before reshaping | `test-drift.sh` |

## Settings

| Variable | What it does |
| --- | --- |
| `PLANNING_DISABLED` | Set to 1 to silence the planning hooks for a session. |
| `PLAN_ID` | Use the named plan in .planning/<PLAN_ID>/ instead of the one open plan; the only way to select a finished plan. |
| `PWF_PLAN_ROOT` | Absolute path of the project whose plan to use when the session starts in a parent folder. A relative path, or one that isn't a folder, injects nothing. |
| `PWF_TRUSTED_PYTHON` | Absolute path of a Python the planning scripts may run to resolve a path when realpath and readlink -f both fail; a relative path is ignored. Unset, they run no Python. |
| `PYTHON_BIN` | Older name for PWF_TRUSTED_PYTHON. |
| `PWF_INJECT` | Plan shape the hooks inject: a compact summary (title, goal, next step, current phase, last 3 decisions) by default; full injects the first 50 lines. |
| `PWF_INJECT_BYTES` | Most bytes the hooks inject from task_plan.md; default 16384. |
| `PWF_REMIND_MINUTES` | Minutes after a progress.md update during which edits get no update-progress reminder; default 10, 0 reminds after every edit. |
| `PWF_OBSERVE_ROOT` | Absolute path of the folder that holds the task-observer log (skill-observations/) and staged skill updates (skill-updates/); default $HOME/.projects. Use one path for every tool and project; a relative path is refused. |
| `PWF_REVIEW_DAYS` | Days after the last task-observer review before session start offers the next one; default 7. |
| `PWF_OBSERVE_REMOTE` | Git URL of a repo that holds the task-observer log: set, the hooks clone or pull it into PWF_OBSERVE_CLONE at session start and push new observations at stop; unset, no sync. |
| `PWF_OBSERVE_CLONE` | Absolute path of the clone of PWF_OBSERVE_REMOTE, for a log root that is a folder inside the clone; unset, the log root is the clone. |
| `PWF_GATE_CAP` | How many times the completion gate blocks a stop; default 20. The gate is on only when the plan's .mode contains gate. (read by `check-complete.sh`) |
| `PWF_PLANS_ROOT` | Absolute folder that holds plans, one subfolder per repo; unset, plans stay in docs/plans. Synced with the observation log when inside its clone. Run plans-dir from the repo the plan is for. (read by `plans-dir`) |

Code graph: https://claude.ai/artifact/E5XDfGydi9SgNKwH4w7sqK

---

Built by `scripts/repo-map.py` from the repo's own files, fingerprint `267088e9a2ea332d`; do not edit by hand.
