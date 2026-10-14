# Central config: one file to edit

Date: 2026-10-14. Status: approved by the owner ("one file method").

## Problem

The same values are typed by hand into several files, and drift checks can
only catch the mistakes after the fact:

| Value | Hand-edited copies |
| --- | --- |
| Version | `.claude-plugin/plugin.json`, `.codex-plugin/plugin.json` |
| Name, owner, repo | 2 manifests, 2 marketplace files, README install lines |
| Descriptions | 4 different strings across manifests and marketplaces |
| Category | 3 copies (`productivity` once, `Productivity` twice) |
| Hook list (script, matcher, timeout) | `hooks/hooks.json` and the Python inside `scripts/install-cursor.sh` |
| Spec and plan folders, shipped folders, host commands | Hardcoded inside `tests/test-drift.sh` |
| Environment settings | 14 read by scripts; only `PLANNING_DISABLED` is documented |

## Decision

`config/config.json` is the only place config is edited.
`scripts/sync-config.py` writes every file a tool reads from it, and
`scripts/sync-config.py --check` (run by `tests/test-config.sh`, so by the
pre-push hook) fails when any of them differs from what the config produces.

- Generated, committed, same paths as today (each tool reads them there):
  `.claude-plugin/plugin.json`, `.claude-plugin/marketplace.json`,
  `.codex-plugin/plugin.json`, `.agents/plugins/marketplace.json`,
  `hooks/hooks.json`, and a new `docs/settings.md`.
- Read at run time: `scripts/install-cursor.sh` builds Cursor's hook entries
  and its cleanup pattern from the config's hook rows; `tests/test-drift.sh`
  reads its lists and paths from the config.
- Format: JSON. Python's standard library reads it; YAML needs a package and
  TOML needs Python 3.11, newer than macOS's system Python.
- Prose (README, `hooks/contract.md`, skills) stays hand-written; the drift
  test checks it against config values.

## Not centralized

- The copied planning-with-files scripts (about 10,000 lines). Making them
  read our config would make every upstream update harder. Their settings
  are documented in the config instead.
- `.gitignore`: one line is config-related; the drift test checks it.

## Settings, as found

- Read by this plugin's hooks (via `resolve-plan-dir.sh`):
  `PLANNING_DISABLED`, `PLAN_ID`, `PWF_PLAN_ROOT`, `PWF_TRUSTED_PYTHON`
  (`PYTHON_BIN` is its older name).
- Read only by planning scripts the hooks never call, so they do nothing in a
  normal session: `PWF_GATE_CAP`, `PWF_INJECT`, `PWF_PLAN_GUARD`,
  `PWF_FAST_PATH`, `PWF_PRETOOL`.
- Set by the scripts themselves: `PWF_PYTHON`, `PWF_ROOT_PIN`,
  `PWF_SESSION_ID`, `PWF_SHELL_PWD`.

## Also fixed in the same change

- `hooks/stop.sh` and `hooks/post-tool-use.sh` type their message twice;
  each keeps it in one variable.
- Skill docs say `/ponytail lite|full|ultra` and `/ponytail-debt`. Claude
  Code documents plugin skills as `/plugin-name:skill-name`
  (code.claude.com/docs/en/plugins), so they become `/projects:ponytail` and
  `/projects:ponytail-debt`.

## Calls made by Claude (check these)

- Descriptions drop from 4 strings to 2: `description` also becomes the
  Claude marketplace entry's text, and `shortDescription` also becomes the
  Claude marketplace's own description. The marketplace text changes
  slightly.
- One `category` value; the Claude marketplace keeps the lowercase spelling
  it has today.
- Hook scripts removed or renamed later go in `retiredHookScripts`, so the
  Cursor installer still cleans up old installs.
- Version 1.2.0 for the whole change.
