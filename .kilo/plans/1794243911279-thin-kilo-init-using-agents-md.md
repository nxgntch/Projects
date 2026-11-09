# Plan: Initialize repo using `AGENTS.md` with a thin `.kilo` folder

## Context

- This repo already includes an `AGENTS.md` file at the project root with detailed instructions for how agents should work on the repository.
- Project-level Kilo config currently lives in `.kilo/kilo.json` with minimal content:
  ```jsonc
  {
    "$schema": "https://app.kilo.ai/config.json",
    "instructions": [
      "AGENTS.md"
    ],
    "default_agent": "code",
    "snapshot": false
  }
  ```
- The `.kilo` directory currently contains:
  - `.kilo/kilo.json` (project config)
  - `.kilo/agent-manager.json` (Agent Manager state; not configuration)
  - `.kilo/plans/` (empty, used only for planning documents)
- There are no project-specific commands or agents defined in `.kilo/command/` or `.kilo/agent/`, which aligns with the request to keep the folder thin.

## Goals

1. Use `AGENTS.md` as the primary instruction source for agents working on this repo.
2. Keep the `.kilo` folder minimal: just the necessary project config and no extra commands/agents until explicitly needed.
3. Ensure Kilo discovers this config reliably when running from the repo.
4. Avoid modifying `AGENTS.md` or any shipped plugin files; only adjust config as needed.

## Design Decisions

1. **Config location**
   - Use `.kilo/kilo.json` as the project config file.
   - Do **not** add a second `kilo.json` at the repo root to avoid duplication and confusion.

2. **Instruction source**
   - Rely solely on `AGENTS.md` via the `instructions` field.
   - Do not add additional instruction files or glob patterns unless a future requirement appears.

3. **Default agent and features**
   - Keep `default_agent` as `"code"` (the standard coding agent).
   - Leave `snapshot: false` to avoid automatic git snapshots, consistent with a thin, low-friction setup.

4. **Folder thinness**
   - Do not create `.kilo/command/` or `.kilo/agent/` directories in this initialization.
   - Do not introduce per-repo MCP, provider, or permission overrides unless explicitly requested.
   - Leave `.kilo/agent-manager.json` untouched; treat it as runtime state only.

## Implementation Steps (for an implementation-capable agent)

1. **Verify current `.kilo` structure**
   - List `.kilo/` contents and confirm it only includes:
     - `.gitignore`
     - `kilo.json`
     - `agent-manager.json`
     - `plans/`
   - Confirm there are no `.kilo/command/` or `.kilo/agent/` directories.

2. **Confirm `AGENTS.md` is discoverable**
   - Verify `AGENTS.md` exists at the repo root and is readable.
   - Confirm that `.kilo/kilo.json` includes `"instructions": ["AGENTS.md"]` exactly, so the file is loaded as an instruction source.

3. **Normalize `.kilo/kilo.json` content**
   - Open `.kilo/kilo.json` and ensure it matches this minimal structure:
     ```jsonc
     {
       "$schema": "https://app.kilo.ai/config.json",
       "instructions": ["AGENTS.md"],
       "default_agent": "code",
       "snapshot": false
     }
     ```
   - If additional fields are present, remove them unless there is a strong, documented reason to keep them.
   - Preserve JSON formatting that is compatible with the schema.

4. **Ensure no duplicate project config**
   - Check the repo root for `kilo.json`, `kilo.jsonc`, `opencode.json`, or `opencode.jsonc`.
   - If any exist and are not needed, remove them (after verifying they are not used by other tooling) so `.kilo/kilo.json` is the single source of truth.

5. **Sanity-check Agent Manager state (no structural changes)**
   - Optionally inspect `.kilo/agent-manager.json` to confirm it contains only UI/worktree/session state and no conflicting config.
   - Do **not** edit this file as part of initialization.

## Validation Plan

After making the changes above, validate that the repo is correctly initialized:

1. **Kilo config resolution**
   - Start Kilo in the repo root.
   - Confirm it picks up `.kilo/kilo.json` as the project config (e.g., via any available status or debug output).

2. **Instruction injection from `AGENTS.md`**
   - Create a new session in the repo.
   - Verify that the agent receives context from `AGENTS.md` (the working-on-this-repo instructions) in its system or instruction block.

3. **Thin folder check**
   - Re-list `.kilo/` and confirm it still only contains:
     - `.gitignore`
     - `kilo.json`
     - `agent-manager.json`
     - `plans/`
   - Confirm that no new subdirectories (commands, agents, skills, MCP config) were introduced by this initialization.

4. **Git/hook compatibility**
   - Ensure no changes were made to hooks, `config/config.json`, or shipped plugin files described in `AGENTS.md`.
   - Run at least a targeted subset of tests relevant to config changes if any repo-level scripts depend on Kilo config (if applicable).

## Rollback Strategy

If initialization causes unexpected behavior:

1. Use git to restore `.kilo/kilo.json` to its previous version.
2. Remove any newly added project-level config files at the repo root (e.g., `kilo.json`) that were introduced by this plan.
3. Restart Kilo to confirm behavior matches the original, pre-initialization state.

This plan keeps the `.kilo` folder minimal while ensuring `AGENTS.md` is the authoritative instruction source for agents working on this repository.