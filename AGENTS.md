# Working on this repo

Run once per clone so every push (and so every PR) runs `tests/*.sh` first:

```bash
git config core.hooksPath .githooks
```

## When you change X, also update Y

| You change | Also update | Checked by |
| --- | --- | --- |
| Plugin name, version, descriptions, category, hooks, settings, paths, check lists | Only `config/config.json`, then run `python3 scripts/sync-config.py`; never hand-edit the files it writes (manifests, marketplaces, `hooks/hooks.json`, `docs/settings.md`) | `test-config.sh` |
| Anything in `skills/`, `hooks/` or `scripts/` | `plugin.version` in `config/config.json`, then sync; Claude Code only delivers updates when it changes | `test-drift.sh` |
| A hook script's name or path | Its `config/config.json` hooks row; add a removed or renamed script to `retiredHookScripts` so the Cursor installer still cleans it up | `test-drift.sh`, `test-install-cursor.sh` |
| Anything that runs another install's copy, links an upstream repo (shipped files, README, AGENTS.md), or fetches over the network | Don't, unless the owner explicitly authorizes it; then add the line's exact text to `checks.authorizedUpstream` in `config/config.json` | `test-drift.sh` |
| An environment setting a script reads | `config/config.json` settings, then sync | `test-drift.sh` |
| A skill's name (add, rename, remove) | Its folder, its `name:`, `hooks/contract.md`, every `projects:<name>` mention | `test-drift.sh` |
| A file in a skill's `references/`, `scripts/` or `templates/` | Every doc in that skill that names it; a new reference needs a link from `SKILL.md`, a new script a doc that says when to run it | `test-drift.sh` |
| A slash command named in any doc | Prefix skills with the plugin name (e.g. `/projects:ponytail`); a bare name must be a skill or a host built-in (`checks.hostCommands`); this plugin ships no commands | `test-drift.sh` |
| A top-level folder | The Layout table in `README.md` | `test-drift.sh` |
| The workflow table or the ponytail rules | Only `hooks/contract.md` / `skills/ponytail/SKILL.md`; never copy them | `test-single-copy.sh` |
| Where specs or plans are saved | `paths` in `config/config.json`, `brainstorming` / `writing-plans` SKILL.md, `hooks/contract.md`, `docs/README.md`, `.gitignore` | `test-drift.sh` |
| Install steps for a tool | That tool's section in `README.md` | — |

New config goes into `config/config.json`; if a tool reads it from a file, render that file in `scripts/sync-config.py`.

Found drift that no check catches? Fix it and add the check to `tests/test-drift.sh` in the same change.
