# Working on this repo

Run once per clone so every push (and so every PR) runs `tests/*.sh` first:

```bash
git config core.hooksPath .githooks
```

## When you change X, also update Y

| You change | Also update | Checked by |
| --- | --- | --- |
| Anything in `skills/`, `hooks/`, `scripts/` or a manifest | `version` in both `.claude-plugin/plugin.json` and `.codex-plugin/plugin.json`; Claude Code only delivers updates when it changes | `test-drift.sh` |
| A manifest's name, description or other shared field | The same field in the other `plugin.json`, both marketplace files, the README install lines | `test-drift.sh` |
| A hook script's name or path | `hooks/hooks.json`, and in `scripts/install-cursor.sh` both the entry and the cleanup pattern | `test-drift.sh` |
| A skill's name (add, rename, remove) | Its folder, its `name:`, `hooks/contract.md`, every `projects:<name>` mention | `test-drift.sh` |
| A file in a skill's `references/`, `scripts/` or `templates/` | Every doc in that skill that names it; a new reference needs a link from `SKILL.md`, a new script a doc that says when to run it | `test-drift.sh` |
| A slash command named in any doc | It must be a skill or a host built-in; this plugin ships no commands | `test-drift.sh` |
| A top-level folder | The Layout table in `README.md` | `test-drift.sh` |
| The workflow table or the ponytail rules | Only `hooks/contract.md` / `skills/ponytail/SKILL.md`; never copy them | `test-single-copy.sh` |
| Where specs or plans are saved | `brainstorming` / `writing-plans` SKILL.md, `hooks/contract.md`, `docs/README.md`, `.gitignore` | `test-drift.sh` |
| Install steps for a tool | That tool's section in `README.md` | — |

Found drift that no check catches? Fix it and add the check to `tests/test-drift.sh` in the same change.
