# Working on this repo

CI (`.github/workflows/tests.yml`) runs `tests/*.sh` on every push and PR. Run once per clone so your pushes run them first too (needs bash, git, Python 3.8+ (`checks.python.tests`) and, for `test-orchestrator.sh`, Node 22.18+ (`orchestrator/package.json` engines, the one place to change it)):

```bash
git config core.hooksPath .githooks
```

To run them yourself: `for t in tests/*.sh; do bash "$t"; done`.

## When you change X, also update Y

| You change | Also update | Checked by |
| --- | --- | --- |
| Plugin name, version, descriptions, category, hooks, settings, paths, check lists | Only `config/config.json`, then run `python3 scripts/sync-config.py`; never hand-edit the files it writes (manifests, marketplaces, `hooks/hooks.json`, `docs/settings.md`, the README install steps) | `test-config.sh` |
| Anything in `skills/`, `hooks/` or `scripts/` | `plugin.version` in `config/config.json`, then sync; Claude Code only delivers updates when it changes | `test-drift.sh` |
| A hook script's name or path | Its `config/config.json` hooks row; add a removed or renamed script to `retiredHookScripts` so the Cursor installer still cleans it up | `test-drift.sh`, `test-install-cursor.sh` |
| Anything that runs another install's copy, links an upstream repo (shipped files, README, AGENTS.md), or fetches over the network | Don't, unless the owner explicitly authorizes it; then add the line's exact text to `checks.authorizedUpstream` in `config/config.json` (upstream owners are listed in `checks.upstreamOwners`) | `test-drift.sh` |
| An environment setting a script reads | `config/config.json` settings, then sync; name new settings `PWF_…` so the check sees them; a default its description states must be the script's `${NAME:-default}` | `test-drift.sh` |
| A skill's name (add, rename, remove) | Its folder, its `name:`, `hooks/contract.md`, every `projects:<name>` mention | `test-drift.sh` |
| A file in a skill's folder (`references/`, `scripts/`, `templates/` or beside `SKILL.md`) | Every doc in that skill that names it; a new reference needs a link from `SKILL.md`, any other new file a doc or script that names it | `test-drift.sh` |
| A script (shebang or `.py`) | Keep it executable (`chmod +x`) and Python 3.6-compatible (`checks.python.scripts`); any `hooks/` or `tests/` file it names must exist | `test-drift.sh` |
| A slash command named in any doc | Prefix skills with the plugin name (e.g. `/projects:ponytail`); a bare name must be a skill or a host built-in (`checks.hostCommands`); this plugin ships no commands | `test-drift.sh` |
| A top-level folder | The Layout table in `README.md` | `test-drift.sh` |
| The workflow table or the ponytail rules | Only `hooks/contract.md` / `skills/ponytail/SKILL.md`; never copy them | `test-single-copy.sh` |
| Where specs or plans are saved | `paths` in `config/config.json`, `brainstorming` / `writing-plans` SKILL.md, `hooks/contract.md`, `docs/README.md`, `.gitignore` | `test-drift.sh` |
| The planning folder or SDD workspace name | `paths.planning` / `paths.sdd`, `.gitignore`, every script, hook, test and doc that names it; a rename may leave no old name behind | `test-drift.sh` |
| A skill, its description, or anything injected at session start | Stay within `checks.budgets` in `config/config.json`; raise a budget only on purpose | `test-drift.sh` |
| The orchestrator's model, tools, limits, or which skill files each step uses | Only `orchestrator` in `config/config.json` (`prompts` name files under `skills/`), plus its schema in `orchestrator/src/config.ts` for a new key; needs no plugin version bump; dependencies via `npm install` in `orchestrator/`, committing `package-lock.json` | `test-drift.sh`, `test-orchestrator.sh` |
| The task-observer observation file format | `orchestrator/src/tools.ts` `observationFile` (it writes the same format) | `test-orchestrator.sh` |
| What the repo map shows | Nothing by hand: `scripts/repo-map.py` builds it from `config/config.json`, the README's Layout and Skills tables, `hooks/contract.md`, this table, each `SKILL.md` and each hook's and test's header comment; a new kind of map data goes into the script, never into the page. When the map's sources change, republish it (the Stop hook in `.claude/settings.json` asks) and commit `docs/repo-map.json` | `test-repo-map.sh` |
| Install steps for a tool | `config/install.md`, then sync (it writes them into `README.md` with the repo and plugin name from config) | `test-config.sh`, `test-drift.sh` |

New config goes into `config/config.json`; if a tool reads it from a file, render that file in `scripts/sync-config.py`.

Found drift that no check catches? Fix it and add the check to `tests/test-drift.sh` in the same change.

Checks can't tell whether a skill's commands work or its claims are true. When you add or change skill text, run each command it gives in a fresh clone and test each claim it makes about git, tools or this repo.

## Integrating an upstream repo

1. Read its source directly. REA is for shipped builds without source; its own skill says to skip it for a complete source repository. If the owner asks for REA anyway, run it only on the JavaScript the upstream ships to users (hooks, CLI entry points), to show its imports for step 3's runtime check; read only `normalized_result.graph`.
2. Run `tests/test-drift.sh` before choosing what to ship: it enforces all three `checks.budgets` (session start, each `SKILL.md`, total skill descriptions).
3. Copy in only Markdown, bash or Python that passes the upstream-reach check. Anything with its own runtime, worker or network calls stays a separate plugin, covered by a README section.
4. Run each command the copied skills give and test their claims, as above; fix or cut what fails.
5. Add its owner to `checks.upstreamOwners`, credit the source (check its trademark or naming policy first; a protected name gets a neutral skill name credited as "adapted from"), and bump `plugin.version` when shipped files change.
