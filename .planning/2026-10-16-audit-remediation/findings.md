# Findings: audit remediation planning

## Source
Audit report (this session's chat), findings 1-20 + skill-description trimming.

## Planning scripts
- `set-active-plan.sh` already has the right phase parser (`phase_status`, lines 79-121): one status per phase, skips fences, primary beats inline. Comment mentions a "PowerShell helper" — no .ps1 in repo (stale).
- `plan-summary.sh` counts only inside `## Phases`, both formats per line (can double count).
- Pointer `.active_plan`: written by init-session.sh:265-311 via set-active-plan.sh; read by resolve-plan-dir.sh:185-202 only after the open-plan step; plan-inject.sh:42 uses its existence as a "competing .planning" signal; plan-doctor.sh:57 mentions it.
- tests/lib.bash `get()` runs python per call.
- Plan tests: tests/test-plan-dir.sh, tests/test-plan-select.sh (pattern: mktemp under $TMP, trap cleanup, `has`/`lacks` helpers in plan-dir).
- `resolve-plan-dir.sh --plan-file`: selected plan's task_plan.md; else `$PIN/task_plan.md` under a pin; else relative `task_plan.md` (legacy); empty on refused PLAN_ID or ambiguity. check-complete.sh already uses it. phase-status/ledger/attest use plain resolver + own fallbacks (refuse pinned legacy).
- attest-plan: hooks accept `.attestation` or `.plan-attestation` beside the plan (plan-inject.sh:64). attest's `resolve_from_slug_cwd` must run before the legacy `task_plan.md` result. Write block 197-284 → temp+mv.
- Phase heading regex in set-active-plan awk: `### Phase N` (+ Fase/المرحلة/阶段/階段). Templates use `### Phase N: Title` + `- **Status:** x`.
- Callers of counts: stop.sh:21 (`check-complete.sh --counts`), plan-inject.sh:83 (plan-summary.sh), resolver plan_is_finished (one per plan, 2 greps each).
- Decision #5: delete `.active_plan` pointer; reduce set-active-plan.sh to --list/--verify-root and rename to list-plans.sh.

## Orchestrator
- graph.ts:94 allChecks; :10 Task.verify; :159 planFile save; :163 implement->summary; :176-177 debug summary; :180-186 checkAll; :196 fix task. zod 4.6.7.
- cli.ts:31 rl; :41-49 reply; :71-74 end (no exit code). tools.ts:50 spawn (no stdio option).
- Tests asserting the joined string literal `check-1 && check-2`: graph.test.ts:96, :240-252 (+ maybe others; grep). CLI test :150-159 uses execFileSync (throws on non-zero) -> switch to spawnSync.
- Test harness: setup(overrides, git) -> {calls, toApprovedPlan, outcome, deps, step}.

## Hooks
- json.sh escape_for_json (bash; \\ " \n \r \t only) used by superpowers-session-start.sh, observe.sh. check-complete.sh:146 and ledger-append.sh:82 json_escape identical (sed+tr, controls->space). stop.sh:57 inline escaping. session-start.sh:12-24 python.

## ui-ux-pro-max
- core.py: `_search_csv` :466-470, `WEB_STACKS` :134, `STACK_CURRENT_APPLICABILITY` :149-172, `diagnostics=` param on `search` :755/:843-844 and `search_stack` :951/:991-992.
- design_system.py: SEARCH_CONFIG "product" :40; fallback scoring :449-468 (replace with `return results[0]`); `__main__` CLI :1656-1668; own loaders :292-319 (core `_load_csv(filepath)` returns cached list); three checklists :798-808 (ASCII, 7 items), :929-937 (markdown, 7), :1384-1400 (MASTER.md, 10 items, superset) -> one constant.
- pro-rules.md:64 heading "(canonical — the only one)".

## task-observer
- new-observation.sh:42 root check `(/*)` only; others accept `[A-Za-z]:[/\\]*`.
- Archive sweep new-observation.sh:54-70 (status actioned|declined|superseded AND resolved < today -> mv -n to archive/). tests/test-observer.sh has no `resolved:` case.
