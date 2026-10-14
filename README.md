# Projects — Planning with Files + Ponytail + Superpowers

One integrated agent workspace:

| Source                                                                            | Role here                                                                |
| --------------------------------------------------------------------------------- | ------------------------------------------------------------------------ |
| [obra/superpowers](https://github.com/obra/superpowers)                           | Process skills + session bootstrap                                       |
| [OthmanAdi/planning-with-files](https://github.com/OthmanAdi/planning-with-files) | Durable `task_plan.md` / `findings.md` / `progress.md` + lifecycle hooks |
| [DietrichGebert/ponytail](https://github.com/DietrichGebert/ponytail)             | Smallest-complete-change implementation rules                            |

## How it works

| Layer                                   | What it does                                            |
| --------------------------------------- | ------------------------------------------------------- |
| `skills/`                               | Superpowers + planning-with-files + ponytail skills     |
| `.cursor/skills/`, `.claude/skills/`    | Symlinks to `skills/` for Cursor / Claude Code discovery |
| `hooks/` (wired by `.cursor/hooks.json` and `.claude/settings.json`) | Plan inject, Superpowers bootstrap, pre/post/stop gates |
| `rules/` (`.cursor/rules` and `.claude/rules/ponytail.md` symlink here) | Always-on lazy implementation rules (`ponytail.mdc`)    |
| `scripts/`                              | Planning-with-files helpers                             |
| `templates/`                            | Plan templates including `## Skipped (ponytail)`        |
| `docs/superpowers/plans/`               | Default home for `writing-plans` documents              |
| `AGENTS.md`                             | Compact always-on contract                              |

**Contract:** Superpowers picks the _process_; planning files own _what/when_; ponytail owns _how little code_.

```
brainstorming → writing-plans → task_plan.md phases
       → executing-plans / subagent-driven-development
       → ponytail + test-driven-development per task
       → verification-before-completion
```

## Use in Cursor

Open this `Projects/` folder (or the repo root). Start a new Agent session so
both sessionStart hooks fire. For a complex task:

```bash
./scripts/init-session.sh "My Task"
```

Ask for something that should trigger Superpowers (e.g. “help me plan this
feature”). Keep phase memory in the planning files; implement with ponytail.
