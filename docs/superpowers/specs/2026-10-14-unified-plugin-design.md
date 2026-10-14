# One plugin for the whole workflow

## Intent

Today the workflow (Superpowers process skills + planning-with-files + ponytail)
lives in three overlapping places: this repo's workspace wiring, a synced
`ponytail` org plugin, and a synced `planning-with-files` org plugin. Skills show
up twice, rules exist in several copies, and every repo needs files copied in.

The owner wants **one plugin, maintained in one place (this repo)**, that brings
the whole workflow into any repo they work in, in every tool they use.

## Decided by the owner

- **One plugin** covering the whole workflow, not just ponytail.
- **Tools:** Claude Code, Codex, Cursor. Ollama is used through Claude Code
  (Claude Code pointed at Ollama), so it's covered by the Claude Code plugin.
- **This repo is only the plugin's home.** No project work happens in it, so
  its workspace wiring goes.
- **Install from the GitHub repo** (`illestninja/Projects`), not the claude.ai
  org catalog.
- **Delete the old plugin files**, so there is one thing to maintain.
- **Cursor installs by clone + one-time script** (no GitHub plugin install
  needed there); updating Cursor means `git pull` in that clone.

## Goals

- Installing the plugin in a repo gives a new session, in any of the three tools:
  - the workflow contract (which skill runs when, plans on disk, ponytail for every change),
  - all skills,
  - the planning hooks (plan injection at session start, progress reminder after edits, stop gate on unfinished phases).
- One copy of every skill, hook and rule, all in this repo.
- Lean startup context, so small local models (Ollama) still have room to work.

## Non-goals

- New workflow features. This is packaging, not redesign.
- Supporting tools beyond the three named.
- Ponytail's mode-switching hooks (`/ponytail lite|ultra` tracking). The level
  text stays in the skill; nothing tracks it.

## Anti-goals (fail even if it technically works)

- Skills or rules showing up twice in a session.
- A second copy of any rule text that can drift.
- Startup injection that crowds a local model's context.
- Silently bypassing permission prompts (no always-allow pre-tool hook).

## Constraints (facts found)

- **Claude Code:** plugin = `.claude-plugin/plugin.json` (+ `marketplace.json` for
  GitHub install: `/plugin marketplace add illestninja/Projects`). Skills from
  `skills/`, hooks from a hooks JSON referencing `${CLAUDE_PLUGIN_ROOT}`. Plugins
  cannot load an `AGENTS.md`/`CLAUDE.md` into other repos, so the contract must
  be injected by a hook.
- **Codex:** plugin = `.codex-plugin/plugin.json` with `skills` and `hooks`
  fields, marketplace = `.agents/plugins/marketplace.json`. Install:
  `codex plugin marketplace add illestninja/Projects`, then `codex plugin add`.
  The ponytail plugin points Codex and Claude Code at the **same** hooks file,
  which suggests Codex accepts Claude Code's hook format and sets
  `CLAUDE_PLUGIN_ROOT`. The builder must verify this before relying on it.
  (planning-with-files ships a separate Codex hook adapter, so differences may exist.)
- **Cursor:** no install-from-GitHub plugin mechanism was found in either
  existing plugin. Ponytail installs on Cursor by cloning the repo and running a
  script that merges hook entries into `~/.cursor/hooks.json`. Cursor's hook
  output format differs from Claude Code's (the repo's hooks already handle both,
  via a `claude` argument).
- Synced org plugins (`ponytail`, `planning-with-files`) come from claude.ai and
  re-sync if deleted locally; they must be turned off in claude.ai plugin settings.

## The design

### Layout (repo root is the plugin)

```
.claude-plugin/plugin.json        Claude Code manifest (skills, hooks)
.claude-plugin/marketplace.json   GitHub install for Claude Code
.codex-plugin/plugin.json         Codex manifest (same skills, same hooks file)
.agents/plugins/marketplace.json  GitHub install for Codex
hooks/hooks.json                  Claude Code + Codex hook wiring
hooks/*.sh                        the existing hook scripts, one copy
scripts/install-cursor.sh         Cursor: wire hooks + skills from this checkout
skills/                           every skill, one copy
README.md                         what it is + install per tool
```

### Workflow contract

The rules now in `AGENTS.md` (default workflow table, planning-on-disk rules,
the ponytail section, how the three fit together) move into one file shipped
with the plugin and injected at session start by the existing
`superpowers-session-start.sh`. That hook today injects the full
`using-superpowers` skill (~3.2 KB); the contract is ~3 KB. **Builder's call** how
to keep the combined injection lean (e.g. inject the contract plus a pointer to
the `using-superpowers` skill instead of its full text), as long as skills still
get invoked reliably.

### Hooks

Same scripts, same behavior as today. Each script picks its output format from
an argument (Claude Code/Codex format vs Cursor format), as `claude` does now.
Events: session start (plan inject + contract), after file edits (progress
reminder), stop (unfinished-phase gate, blocks once). No pre-tool hook.

### Deletions

- Workspace wiring: `.claude/`, `.cursor/`, `CLAUDE.md`, `GEMINI.md`,
  `AGENTS.md` (contents moved into the contract file), plan-file entries in `.gitignore`.
- Root `scripts/` and `templates/`: exact duplicates of
  `skills/planning-with-files/scripts|templates`, except `session-catchup.py`
  (the skill's copy is the one the skill uses and is kept) and upstream release
  tools (`bump-version.py`, `build-clawhub-upload.py`, `sync-ide-folders.py`,
  `_v240_update_hook_bodies.py`, `check-continue.sh`), which nothing here uses.
- `skills/ponytail-gain` and `skills/ponytail-help`: they depend on files and
  hooks only the upstream ponytail plugin has. Remove their mentions in
  `skills/planning-with-files/SKILL.md`.
- References to removed paths across skills and README (e.g. the "Cursor
  integration in this workspace" section of the planning-with-files skill).

### Owner's manual step

Turn off the synced `ponytail` and `planning-with-files` plugins in claude.ai
plugin settings, then install this one. The README says so.

## Calls made by Claude (check these)

- Plugin name `projects` (skills appear as `projects:<skill>`).
- Dropping `ponytail-gain`, `ponytail-help` and the root `scripts/`, `templates/`.
- No pre-tool hook in any tool.

## Left to the builder

- Exact manifest fields and versions; marketplace naming.
- How the hook scripts are told which format to emit.
- Keeping startup injection lean.
- Verifying Codex hook compatibility and Cursor global skills/hooks locations
  before building on them; report back if either assumption is wrong.

## Done when

- Fresh install from GitHub in Claude Code and Codex shows every skill once,
  injects the plan + contract at session start, and the stop gate blocks once
  on an unfinished plan.
- Cursor install script does the same for Cursor.
- No skill, rule or contract text exists in two places in the repo.
