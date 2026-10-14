# Projects — one workflow plugin for coding agents

One plugin that brings the same workflow to Claude Code (including Claude Code
pointed at Ollama), Codex and Cursor:

| Source | Role |
| --- | --- |
| [obra/superpowers](https://github.com/obra/superpowers) | Process skills: brainstorming, writing-plans, TDD, debugging, review |
| [OthmanAdi/planning-with-files](https://github.com/OthmanAdi/planning-with-files) | Durable `task_plan.md` / `findings.md` / `progress.md` + lifecycle hooks |
| [DietrichGebert/ponytail](https://github.com/DietrichGebert/ponytail) | Smallest-complete-change implementation rules |

**Contract:** Superpowers picks the _process_; planning files own _what/when_;
ponytail owns _how little code_. The full contract is
[`hooks/contract.md`](hooks/contract.md), injected at every session start.

## Before you install

Turn off the separately installed `ponytail` and `planning-with-files` plugins
(in claude.ai, they sync from your organization's plugin settings). This plugin
replaces both; leaving them on shows every skill twice.

## Install

**Claude Code** (also covers Ollama, since that is Claude Code underneath):

```
/plugin marketplace add illestninja/Projects
/plugin install projects@projects
```

Skills appear as `projects:<name>`, e.g. `projects:brainstorming`.

**Codex:**

```bash
codex plugin marketplace add illestninja/Projects
codex plugin add projects@projects
```

Then run `codex`, open `/hooks`, and trust the plugin's hooks. Hooks are on by
default from Codex 0.162; older versions need `hooks = true` under `[features]`
in `~/.codex/config.toml`.

**Cursor** (clone + one-time script):

```bash
git clone https://github.com/illestninja/Projects
bash Projects/scripts/install-cursor.sh            # all projects (~/.cursor)
bash Projects/scripts/install-cursor.sh --project  # only the current project
```

Hooks and skills point into the clone, so keep it where it is. Update with
`git pull` and re-run the script; remove with `--uninstall`.

## Layout

| Path | What it is |
| --- | --- |
| `skills/` | Every skill, one copy |
| `hooks/` | Hook scripts (plan inject, contract inject, progress reminder, stop gate), `contract.md`, `hooks.json` for Claude Code + Codex |
| `.claude-plugin/` | Claude Code manifest + marketplace |
| `.codex-plugin/`, `.agents/plugins/` | Codex manifest + marketplace |
| `scripts/install-cursor.sh` | Cursor installer |
| `tests/` | `bash tests/test-session-start.sh`, `bash tests/test-install-cursor.sh` |
| `docs/superpowers/` | Design specs and plans |

Set `PLANNING_DISABLED=1` to silence the planning hooks for a session.
