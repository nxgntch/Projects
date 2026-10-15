# Config and drift-protection remediation

Status: planned, not started. Pick up from here in a later session.

## Gaps found (scan of 2026-10-15)

1. The `orchestrator` config section is checked in neither direction: `test-config.sh` skips it in its dead-key check, and `orchestrator/src/config.ts` casts it unchecked, so a renamed key is silently `undefined`.
2. Any change to `config/config.json` counts as shipped, so orchestrator-only changes force a plugin version bump.
3. Node 22.18 is hand-written in `orchestrator/package.json`, `AGENTS.md` and `README.md`; "Python 3.8+" in `AGENTS.md` has no source (it comes from `ast.parse(feature_version=)` in `test-drift.sh`).
4. Docs can name `orchestrator.<key>` settings that don't exist.
5. `.planning` is hardcoded in 10+ scripts, the hooks and `checkpointDb`; nothing checks `.gitignore` ignores it.

Smaller: (a) spec/plan file-name formats are duplicated in `graph.ts` and `docs/README.md`; (b) Claude Code tool lists are hardcoded in `workers.ts`; (c) CI and `.githooks/pre-push` each loop over `tests/*.sh`.

## Plan (one PR, in this order)

1. **Orchestrator schema (1, b).** `config.ts` parses `orchestrator` with a strict zod schema (unknown/missing/mistyped key fails at load and in tests). Move tool lists to `orchestrator.claudeCodeTools.{read,edit}`; keep the `claude-code:` prefix in code. Test: an extra key is rejected.
2. **No bump for orchestrator-only changes (2).** `test-drift.sh` compares `config/config.json` minus `orchestrator` against base; other shipped paths unchanged.
3. **Tool versions (3).** Node: `orchestrator/package.json` engines is the source; drift checks every "Node X+" in `AGENTS.md`/`README.md` matches. Python: add `checks.python: {"scripts": "3.6", "tests": "3.8"}`; drift uses `scripts` for `feature_version` and checks `AGENTS.md` states both.
4. **Doc keys (4).** Drift checks every backticked `orchestrator.<key>` in docs (not specs) exists in config.
5. **Planning folder (5).** Add `paths.planning: ".planning"`; orchestrator joins it with a plain checkpoint file name. Drift checks `.gitignore` ignores it and `resolve-plan-dir.sh` plus hooks use it. Scripts are not rewritten to read config at runtime.
6. **Smaller (a, c).** Orchestrator test reads name formats from `docs/README.md` and checks saved files against them. CI runs `.githooks/pre-push` so the test loop exists once.

Then update the changed `AGENTS.md` rows, sync, bump plugin to 1.5.3, run all tests, prove each new check by breaking it once, open the PR.

Estimate: ~120 lines across ~8 files, no new dependencies.
