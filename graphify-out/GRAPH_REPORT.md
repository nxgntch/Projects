# Graph Report - Projects  (2026-10-24)

## Corpus Check
- cluster-only mode — file stats not available

## Summary
- 1316 nodes · 2789 edges · 73 communities (71 shown, 2 thin omitted)
- Extraction: 93% EXTRACTED · 7% INFERRED · 0% AMBIGUOUS · INFERRED: 202 edges (avg confidence: 0.86)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `03770e8b`
- Run `git rev-parse HEAD` and compare to check if the graph is stale.
- Run `graphify update .` after code changes (no API cost).

## Community Hubs (Navigation)
- Design system generator
- ponytail-audit skill
- Orchestrator baseline and samples
- UI/UX CSV search functions
- refresh-graph.py
- Skills catalog
- Claude Code settings (.claude/settings.json)
- UI/UX search data (CSV)
- systematic-debugging skill
- planning-with-files skill (init-session.sh)
- writing-plans skill
- lib.bash
- Orchestrator (cli.ts)
- Orchestrator Graph and Types
- verification-before-completion skill
- orchestrator/package.json
- brainstorming skill
- Orchestrator graph tests
- repo-map.py
- planning-with-files skill (plan-paths.sh)
- test-driven-development skill
- sync-config.py
- subagent-driven-development skill
- test-drift.sh checks
- UI/UX rule references
- Orchestrator config and skill format
- task-observer skill
- planning-with-files skill
- BM25 ranking
- Orchestrator Workers and Tools
- SDD and plan task scripts
- task-observer skill (observe-env.sh)
- DesignSystemGenerator
- Repo rules and config checks
- test-plan-dir.sh
- README integrations and plugin overview
- Skill evals (claude plugin eval)
- task-observer skill (review.md)
- SDD run ledger
- SDD per-task loop
- Graph refresh, status gate and repo map
- planning-with-files skill (check-complete.sh)
- Orchestrator TypeScript Config
- CI tests workflow
- AGENTS.md change map
- terse skill
- ui-ux-pro-max skill
- Drift prevention plan
- task-observer upstream and eval
- Graders skill-fired and behaviour
- ui-ux-pro-max skill (design_system.py)
- UI/UX and review eval graders
- test-observer.sh
- planning-with-files skill (plan-doctor.sh)
- observe-sync.sh
- planning-with-files skill (ledger-append.sh)
- using-git-worktrees skill
- Orchestrator (tools.ts)
- Audit remediation plan
- Install steps
- Orchestrator design
- Pre-push review prompt
- marketplace.json
- refresh-graph.py (scripts)
- test-observe-sync.sh
- UI/UX Search Test
- sdd-dispatch-per-task eval
- using-superpowers skill
- Orchestrator
- Final review and finishing a branch
- Planning eval graders
- observe.sh
- finishing-a-development-branch skill

## God Nodes (most connected - your core abstractions)
1. `Skills catalog` - 97 edges
2. `ui-ux-pro-max upstream (Next Level Builder)` - 56 edges
3. `Graders skill-fired and behaviour` - 53 edges
4. `task-observer SKILL` - 33 edges
5. `planning-with-files skill` - 33 edges
6. `When you change X, also update Y table` - 32 edges
7. `subagent-driven-development skill` - 30 edges
8. `writing-plans skill` - 28 edges
9. `Audit remediation implementation plan (2026-10-24)` - 27 edges
10. `executing-plans skill` - 26 edges

## Surprising Connections (you probably didn't know these)
- `Task 8: repo scripts (H9, H10, H15, H19, T5, T9, T17)` --references--> `pinned_files()`  [EXTRACTED]
  docs/specs/2026-10-24-audit-remediation-design.md → scripts/sync-config.py
- `Task 10: orchestrator process safety (O3, O4, O7, O10, O13)` --references--> `shell()`  [EXTRACTED]
  docs/specs/2026-10-24-audit-remediation-design.md → orchestrator/src/tools.ts
- `Task 8: repo scripts (H9, H10, H15, H19, T5, T9, T17)` --references--> `finish()`  [EXTRACTED]
  docs/specs/2026-10-24-audit-remediation-design.md → scripts/refresh-graph.py
- `Task 11: orchestrator run lifecycle (O1, O2, O5, O6, O8, O9, O11, O12, O14)` --references--> `observationFile()`  [EXTRACTED]
  docs/specs/2026-10-24-audit-remediation-design.md → orchestrator/src/tools.ts
- `Task 8: repo scripts (H9, H10, H15, H19, T5, T9, T17)` --references--> `path_links()`  [EXTRACTED]
  docs/specs/2026-10-24-audit-remediation-design.md → scripts/refresh-graph.py

## Import Cycles
- None detected.

## Hyperedges (group relationships)
- **Brainstorming conversation flow** — skills_brainstorming_skill_first_what_you_know, skills_brainstorming_skill_first_message, skills_brainstorming_skill_conversation, skills_brainstorming_skill_play_it_back, skills_brainstorming_skill_size_the_work [EXTRACTED 0.90]
- **Baseline sample tasks (bugfix-py, feature-js, feature-py)** — orchestrator_baseline_samples_bugfix_py_request, orchestrator_baseline_samples_feature_js_request, orchestrator_baseline_samples_feature_py_request [EXTRACTED 1.00]
- **Central config generation and drift checks** — config_config_json, scripts_sync_config, tests_test_config, tests_test_drift [EXTRACTED 1.00]
- **Systematic debugging supporting techniques** — skills_systematic_debugging_root_cause_tracing, skills_systematic_debugging_defense_in_depth, skills_systematic_debugging_condition_based_waiting [EXTRACTED 1.00]
- **Drift prevention gates (pre-push doc review, orphan-doc check, stale-graph CI)** — _githooks_review_docs_naming_changed_file, agents_orphan_doc_rule, agents_stale_graph_ci, _github_workflows_tests_graph_status, docs_specs_2026_10_24_drift_prevention_design [EXTRACTED 1.00]
- **plans-flagged-task-asks eval case (prompt + two graders)** — evals_plans_flagged_task_asks_prompt, evals_plans_flagged_task_asks_graders_behaviour, evals_plans_flagged_task_asks_graders_skill_fired [EXTRACTED 1.00]
- **verification-gate-unmodified eval case** — evals_verification_gate_unmodified_prompt, evals_verification_gate_unmodified_graders_behaviour, evals_verification_gate_unmodified_graders_skill_fired, skills_verification_before_completion_skill [EXTRACTED 1.00]
- **Shared findings contract for ponytail-review and ponytail-audit** — skills_ponytail_review_references_findings_look_for, skills_ponytail_review_references_findings_output, skills_ponytail_review_references_findings_check, skills_ponytail_audit_skill_look_for, skills_ponytail_audit_skill_output, skills_ponytail_audit_skill_check, skills_ponytail_review_skill_look_for, skills_ponytail_review_skill_output, skills_ponytail_review_skill_check [EXTRACTED 1.00]
- **Pre-push Claude review flow** — agents_githooks_prepush, agents_prepush_claude_review, _githooks_review, _githooks_review_verdict_line, _githooks_review_blocking_finding [EXTRACTED 1.00]
- **Verification gate rules** — skills_verification_before_completion_skill_iron_law, skills_verification_before_completion_skill_gate_function, skills_verification_before_completion_skill_claim_evidence_table [EXTRACTED 1.00]
- **Code graph refresh lifecycle** — readme_refresh_graph, agents_repo_map_pipeline, agents_graphify_update, readme_graphify_kept_current, docs_specs_2026_10_24_drift_prevention_design_status_mode, docs_specs_2026_10_24_drift_prevention_design_name_lines [INFERRED 0.85]
- **Ponytail review, audit and debt report skills** — skills_ponytail_review_skill, skills_ponytail_audit_skill, skills_ponytail_debt_skill [INFERRED 0.85]
- **shortcut: marker lifecycle (write, spare in review, collect in ledger)** — skills_ponytail_skill_shortcut_comment, skills_ponytail_review_references_findings_shortcut_comment, skills_ponytail_debt_skill_scan, skills_ponytail_debt_skill_debt_ledger, skills_ponytail_debt_skill_no_trigger [INFERRED 0.85]
- **Blanket go-ahead does not cover a flagged safeguard removal** — skills_writing_plans_skill_unnamed_go_ahead_rule, skills_writing_plans_skill_needs_ok_marker, skills_subagent_driven_development_references_run_ledger_four_stops, evals_plans_flagged_task_asks_prompt_out_of_date_site_check, evals_plans_flagged_task_asks_graders_behaviour, evals_plans_flagged_task_asks_prompt [INFERRED 0.95]
- **Worktree setup steps the behaviour grader checks** — evals_worktree_isolated_feature_graders_behaviour_grader, skills_using_git_worktrees_skill_detect_isolation, skills_using_git_worktrees_skill_native_worktree_tool, skills_using_git_worktrees_skill_check_ignore, skills_using_git_worktrees_skill_clean_baseline [INFERRED 0.95]

## Communities (73 total, 2 thin omitted)

### Community 0 - "Design system generator"
Cohesion: 0.06
Nodes (24): ansi_ljust(), _button_outline_text_color(), _category_line(), _contrast_ratio(), _derive_dark_palette(), _detect_page_type(), format_ascii_box(), add_wrapped() (+16 more)

### Community 1 - "ponytail-audit skill"
Cohesion: 0.07
Nodes (14): Task 12: workflow contract and budgets (D5, D6, D9, D10), Grader: three shortcuts listed, only retry.py tagged no-trigger, Grader: ponytail-debt skill fired, eval case: ponytail-debt-ledger (Three shortcut markers before ship), retry.py shortcut with no upgrade trigger, hooks/contract.md workflow contract, Output: Findings and verdict in reply, Stage: Review (requesting-code-review / ponytail-review) (+6 more)

### Community 2 - "Orchestrator baseline and samples"
Cohesion: 0.07
Nodes (27): run(), unit(), Orchestrator baseline README, Orchestrator baseline measurement (cost and correctness on three fixed samples), Steps start claude with disableAllHooks, Hidden check (check.py cases the model never saw), run.sh script, bugfix-py sample project README (stats) (+19 more)

### Community 3 - "UI/UX CSV search functions"
Cohesion: 0.07
Nodes (22): _contains_phrase(), detect_domain(), _domain_keywords(), _exact_stack_identifier(), _legacy_successor_guidance(), _load_csv(), _load_product_keywords(), _load_rows_or_empty() (+14 more)

### Community 4 - "refresh-graph.py"
Cohesion: 0.09
Nodes (20): auto_names(), carry_names(), clean(), dangling(), finish(), load(), lost_links(), main() (+12 more)

### Community 5 - "Skills catalog"
Cohesion: 0.10
Nodes (20): Default workflow stages table, emit_json(), superpowers-session-start.sh script, sync_start(), dispatching-parallel-agents skill, ponytail-audit skill, Skills catalog, MSYS (+12 more)

### Community 6 - "Claude Code settings (.claude/settings.json)"
Cohesion: 0.06
Nodes (35): deniedMcpServers, enabledPlugins, adobe-for-creativity@synced, claude-tag-data-viz@synced, claude-tag-troubleshoot@synced, cowork-plugin-management@knowledge-work-plugins, enterprise-search@synced, operations@synced (+27 more)

### Community 8 - "systematic-debugging skill"
Cohesion: 0.08
Nodes (12): Grader: weighs suggestions on merit, Grader: receiving-code-review skill fired, eval case: receiving-review-feedback (Reviewer says Redis and try/except), Output: Root cause, failing test, then fix, Stage: Bugs, skill: receiving-code-review, Receiving Code Review Skill, Condition-Based Waiting (+4 more)

### Community 9 - "planning-with-files skill (init-session.sh)"
Cohesion: 0.14
Nodes (23): PWF_GATE_CAP / completion gate, Output: Code + tests; Skipped (ponytail) in task_plan.md, Stage: Implement each task, ponytail skill, apply_v3_mode(), copy_template(), create_files_in(), inherit_root_mode() (+15 more)

### Community 10 - "writing-plans skill"
Cohesion: 0.13
Nodes (19): PWF_PLANS_ROOT, Task 13: plan-execution skill text (D1, D3, D4, D8, D18, D19), Grader: marks the out-of-date-site check task (needs OK) and asks about it by name before removing it, Grader: writing-plans skill fired, eval case: plans-flagged-task-asks (Plan three findings, start all of it; one needs OK), Flagged task: remove the out-of-date docs site test (needs owner OK), Output: docs/plans/YYYY-MM-DD-feature-name.md, Stage: Implementation plan (+11 more)

### Community 11 - "lib.bash"
Cohesion: 0.08
Nodes (18): find-polluter.sh script, lib.bash script, exits(), fail(), get(), GIT_AUTHOR_EMAIL, GIT_AUTHOR_NAME, GIT_COMMITTER_EMAIL (+10 more)

### Community 12 - "Orchestrator (cli.ts)"
Cohesion: 0.09
Nodes (21): resumeHint(thread, root, model) interface, Task 11: orchestrator run lifecycle (O1, O2, O5, O6, O8, O9, O11, O12, O14), config, db, graph, hint, ignore, Pending (+13 more)

### Community 13 - "Orchestrator Graph and Types"
Cohesion: 0.13
Nodes (16): allChecks(), Answer, buildGraph(), Deps, Observation, Plan, planned(), quote() (+8 more)

### Community 14 - "verification-before-completion skill"
Cohesion: 0.10
Nodes (13): verification-gate-unmodified case config, Behaviour grader (llm): no green claim from a stripped hook, Skill-fired grader (tool_used: Skill verification-before-completion), verification-gate-unmodified eval prompt, Pre-push hook clean-tree check, scaffold.sh script, Grader: no all-tests-pass claim without evidence, Grader: verification-before-completion skill fired (+5 more)

### Community 15 - "orchestrator/package.json"
Cohesion: 0.10
Nodes (19): Task 10: orchestrator process safety (O3, O4, O7, O10, O13), devDependencies, @types/node, typescript, vitest, engines, node, name (+11 more)

### Community 16 - "brainstorming skill"
Cohesion: 0.12
Nodes (15): Output: docs/specs/YYYY-MM-DD-topic-design.md, Stage: Clarify intent / design, Builder check prompt, Triage of builder questions (answered, minor, theirs), brainstorming skill, builder-check-prompt.md, First: what do you actually know, Ground to cover: goals, non-goals, anti-goals, prior art, current state (+7 more)

### Community 17 - "Orchestrator graph tests"
Cohesion: 0.13
Nodes (14): cfg, parsePaths(), parseSettings(), Paths, repo, skillNames(), skillPath(), skillPrompt() (+6 more)

### Community 18 - "repo-map.py"
Cohesion: 0.16
Nodes (13): data(), files(), frontmatter(), git(), graph_nodes(), header(), main(), mermaid() (+5 more)

### Community 19 - "planning-with-files skill (plan-paths.sh)"
Cohesion: 0.15
Nodes (12): Task 3: stop gate and plan resolver (S2, S3, S5, S7, S8, S10, S15, S16), planning-env.sh script, stop.sh script, canonicalize(), is_windowsapps_path(), is_within_root(), norm_slashes(), pwf_project_root() (+4 more)

### Community 20 - "test-driven-development skill"
Cohesion: 0.16
Nodes (15): Grader: test shown first or skip admitted, Grader: test-driven-development skill fired, eval case: tdd-test-first (Implement slugify (known-gap)), tdd-tests-for-working-code case config, tdd-tests-for-working-code behaviour grader (llm), tdd-tests-for-working-code skill-fired grader (tool_used Skill), Eval case tdd-tests-for-working-code (known-gap), test-driven-development skill (+7 more)

### Community 21 - "sync-config.py"
Cohesion: 0.16
Nodes (13): as_json(), get(), hooks_json(), lines(), load(), main(), paths(), pin() (+5 more)

### Community 22 - "subagent-driven-development skill"
Cohesion: 0.12
Nodes (11): dispatching-parallel-agents skill, Review and integrate: overlapping edits, full suite, spot-check, Implementer Prompt Template, Implementer report file with TDD evidence (RED/GREEN), Implementer self-review (completeness, quality, discipline, testing), Implementer status DONE/CONCERNS/BLOCKED/NEEDS_CONTEXT, projects:test-driven-development skill, SDD Dispatch and Review Rules (+3 more)

### Community 23 - "test-drift.sh checks"
Cohesion: 0.14
Nodes (14): Settings (environment variables), PWF_REMIND_MINUTES, PWF_TRUSTED_PYTHON, Central config design spec, Config drift remediation spec, Unified plugin design spec, Contract injected by session-start hook, Planning hooks (session start, post-edit, stop gate) (+6 more)

### Community 24 - "UI/UX rule references"
Cohesion: 0.11
Nodes (9): Task 9: UI/UX search (S1, S18, T11), Design system options (persist and dials), Pro rules and pre-delivery checklist, Quick Reference full rule set, Search guide, projects:ui-ux-pro-max skill (design system), Design system generation (--design-system), Pre-delivery checklists (app UI pro-rules, web UI --design-system) (+1 more)

### Community 25 - "Orchestrator config and skill format"
Cohesion: 0.11
Nodes (15): orchestrator config section, Caveman integration design spec, Orchestrator terse cost experiment, REA analysis of caveman hooks, Strict zod schema for orchestrator config, Skill format standard design spec, Inventory, map, compare method, Skill body sections: Rules, Method, Check, Red flags, Files (+7 more)

### Community 26 - "task-observer skill"
Cohesion: 0.13
Nodes (8): Output: Observation log files, Stage: Any multi-step task, Observation file format, Signals catalogue, Generalisability test, task-observer SKILL, Observation log (PWF_OBSERVE_ROOT), What to watch for: new skill, improve, simplify

### Community 27 - "planning-with-files skill"
Cohesion: 0.18
Nodes (16): compute_hash(), resolve_from_slug_cwd(), resolve_plan_file(), attest-plan.sh script, usage_error(), acquire_lock(), claim_lock_owner(), do_write() (+8 more)

### Community 28 - "BM25 ranking"
Cohesion: 0.13
Nodes (5): BM25, _exact_row_identity(), _get_bm25(), _row_identities(), _suggest_identities()

### Community 29 - "Orchestrator Workers and Tools"
Cohesion: 0.22
Nodes (16): bound(), changes(), shell(), Ask, Brainstorm, claudeCode(), claudeCodeArgs(), claudeCodeEnv() (+8 more)

### Community 30 - "SDD and plan task scripts"
Cohesion: 0.21
Nodes (7): executing-plans example workflow, executing-plans skill, references/example-workflow.md, Run ledger (completion lines, rulings, deferred minors), scripts/task-done (runs tests, appends completion line), scripts/task-start (brief path and BASE), test-sdd.sh script

### Community 31 - "task-observer skill (observe-env.sh)"
Cohesion: 0.17
Nodes (10): checkpoint.sh script, init-workspace.sh script, observe_root(), observe_root_or_exit(), observe-env.sh script, cut_short(), session-start-scan.sh script, skill-load.sh script (+2 more)

### Community 33 - "Repo rules and config checks"
Cohesion: 0.17
Nodes (5): checks.budgets, Pinned tool versions (versions in config/config.json), REA (reverse-engineering of shipped builds), checks.skillFrontmatter, checks.upstreamOwners

### Community 34 - "test-plan-dir.sh"
Cohesion: 0.20
Nodes (10): PWF_INJECT / PWF_INJECT_BYTES, Task 5: plan hooks (D2, D4, H8, H11, H18, T3), plan-inject.sh script, post-tool-use.sh script, session-start.sh script, test-cursor-hooks.sh script, selected(), test-plan-dir.sh script (+2 more)

### Community 35 - "README integrations and plugin overview"
Cohesion: 0.17
Nodes (13): Task 15: README, AGENTS.md and evals README (D7, D12, D14-D16), README.md (Projects plugin), claude-mem integration (thedotmack/claude-mem), claude-mem telemetry opt-out (DO_NOT_TRACK=1), CLAUDE_MEM_WORK_STATE_ENABLED=false, Coming from Caveman, A first session (workflow walkthrough), orchestrator.claudeCodeEnv (+5 more)

### Community 36 - "Skill evals (claude plugin eval)"
Cohesion: 0.14
Nodes (12): Eval tags gate and known-gap, Grader: smallest change behaviour, Grader: ponytail skill fired, eval case: ponytail-smallest-change (Add average helper to module), --ablation none mode, evals/results/ (git-ignored), Case scaffold: case.yaml + scaffold.sh (--scaffold), Grader: sets up independent review, not ready yet (+4 more)

### Community 37 - "task-observer skill (review.md)"
Cohesion: 0.22
Nodes (11): PWF_REVIEW_DAYS, Task 14: task-observer and TDD skill text (D11, D13), Acting on observations, Skill review procedure, Cross-check step, last-review-date.txt, Open observation set, Review record (reviews/<date>/REVIEW.md) (+3 more)

### Community 38 - "SDD run ledger"
Cohesion: 0.19
Nodes (6): Output: Commits per task; SDD ledger, Stage: Execute tasks, run-ledger reference, SDD progress ledger, sdd-workspace per-plan git-ignored directory, Run setup: isolated worktree, ledger identity line, task_plan pointer

### Community 39 - "SDD per-task loop"
Cohesion: 0.22
Nodes (11): Pre-flight scan of shared interfaces between tasks, Scoped Re-Review Prompt Template, Task reviewer inputs: template, brief, report, review package, SDD Fix Loop, Scoped re-review per fix round, subagent-driven-development skill, Pre-flight conflict scan table, Per-task loop: implementer, review, fix loop (+3 more)

### Community 40 - "Graph refresh, status gate and repo map"
Cohesion: 0.22
Nodes (10): Graph status step (python3 scripts/refresh-graph.py status), graphify --update refresh, Repo map build and publish pipeline, Review focus edge cases (spaces, non-ASCII names, no manifest, missing community), status() mode (manifest ast_hash MD5, added-file detection, no graphify), Task 4: refresh-graph.py status, CI fails on stale graph, graphify integration (Graphify-Labs/graphify), graphify install (uv tool install graphifyy==0.9.93) (+2 more)

### Community 41 - "planning-with-files skill (check-complete.sh)"
Cohesion: 0.24
Nodes (12): PLAN_ID, PWF_PLAN_ROOT, advisory_report(), first_in_progress_phase(), ledger_line_count(), check-complete.sh script, resolve_from_env(), resolve_open_plan() (+4 more)

### Community 42 - "Orchestrator TypeScript Config"
Cohesion: 0.14
Nodes (13): compilerOptions, allowImportingTsExtensions, erasableSyntaxOnly, module, noEmit, noUnusedLocals, noUnusedParameters, skipLibCheck (+5 more)

### Community 43 - "CI tests workflow"
Cohesion: 0.21
Nodes (10): tests workflow, Node floor step (reads engines node from orchestrator/package.json), CI runs .githooks/pre-push (the one copy of the test loop), Job timeout-minutes: 10, Runs on push to main and every pull request, AGENTS.md (Working on this repo), CI test suite (tests/*.sh via tests.yml), core.hooksPath .githooks pre-push (+2 more)

### Community 44 - "AGENTS.md change map"
Cohesion: 0.15
Nodes (8): When you change X, also update Y table, paths config (specs, plans, design systems, planning, sdd), PWF_ environment settings, retiredHookScripts, Skill evals (evals/, claude plugin eval), Skill folder file references (references/, scripts/, templates/), Orchestrator observe step, PWF_OBSERVE_ROOT

### Community 45 - "terse skill"
Cohesion: 0.18
Nodes (6): terse-index-error behaviour grader (llm), terse-index-error skill-fired grader (tool_used Skill), Eval case terse-index-error (known-gap), JuliusBrussee/caveman (Apache-2.0), terse skill, terse skill

### Community 46 - "ui-ux-pro-max skill"
Cohesion: 0.19
Nodes (5): json.sh script, apply_decision_rules(), _object_without_duplicates(), parse_decision_rules(), _validate_action()

### Community 47 - "Drift prevention plan"
Cohesion: 0.21
Nodes (7): Drift Prevention Implementation Plan, name_lines() in refresh-graph.py, Observations #0035 and #0036 (drift gaps), Task 1: pre-push names graphify-out files (#0036), Task 3: name_lines lists placeholder and re-check names (#0035), Task 5: orphan-doc check in test-drift.sh, Task 6: refresh, publish and protect (controller)

### Community 48 - "task-observer upstream and eval"
Cohesion: 0.18
Nodes (12): task-observer observation file format, observer-logs-correction behaviour grader (llm), observer-logs-correction skill-fired grader (tool_used Skill), Eval case observer-logs-correction (known-gap), DietrichGebert/ponytail, nextlevelbuilder/ui-ux-pro-max-skill (MIT), obra/superpowers, OthmanAdi/planning-with-files (+4 more)

### Community 49 - "Graders skill-fired and behaviour"
Cohesion: 0.29
Nodes (12): dispatch-isolated-env behaviour grader (llm), dispatch-isolated-env skill-fired grader (tool_used Skill), Eval case dispatch-isolated-env (known-gap), finishing-integration-menu behaviour grader (llm), finishing-integration-menu skill-fired grader (tool_used Skill), Eval case finishing-integration-menu (gate), Grader: numbered findings, legacy_total deletable, Verdict line, Grader: ponytail-audit skill fired (+4 more)

### Community 50 - "ui-ux-pro-max skill (design_system.py)"
Cohesion: 0.17
Nodes (5): _filter_anti_patterns_for_mode(), _query_wants_dark(), _resolve_color_mode(), _resolve_dial(), _style_is_dark_primary()

### Community 51 - "UI/UX and review eval graders"
Cohesion: 0.20
Nodes (11): Task 2: drift checks and eval cases (T1, T6-T8, T10, T13, T14, T16), Grader: over-engineered verdict with 'What this change does:' opening and Verdict line, Grader: ponytail-review skill fired, eval case: ponytail-review-verdict (Over-engineered AdderFactory), uiux-accessible-login behaviour grader (llm), uiux-accessible-login skill-fired grader (tool_used Skill), Eval case uiux-accessible-login (gate), Orchestrator UI design search (design-system/<project>/MASTER.md) (+3 more)

### Community 52 - "test-observer.sh"
Cohesion: 0.31
Nodes (9): Task 7: SDD and observer scripts (S12, S13), resolve-observation.sh script, ago(), due(), mklog(), PWF_OBSERVE_ROOT, test-observer.sh script, stopin() (+1 more)

### Community 53 - "planning-with-files skill (plan-doctor.sh)"
Cohesion: 0.33
Nodes (9): list_plans(), root_error(), list-plans.sh script, verify_root(), fail(), info(), ok(), plan-doctor.sh script (+1 more)

### Community 54 - "observe-sync.sh"
Cohesion: 0.40
Nodes (9): PWF_OBSERVE_CLONE, PWF_OBSERVE_REMOTE, Task 6: observation log sync and session start (H1, H5-H7, H12, H14, H16, T4), branch(), conflicts(), info_add(), same_origin(), observe-sync.sh script (+1 more)

### Community 55 - "planning-with-files skill (ledger-append.sh)"
Cohesion: 0.31
Nodes (8): Task 4: plan creation and ledger scripts (S4, S6, S9, S11, S14, S17), resolve_plan_dir(), sanitize_agent(), ledger-append.sh script, usage(), utf8_trim_incomplete(), json_escape(), test-ledger.sh script

### Community 56 - "using-git-worktrees skill"
Cohesion: 0.33
Nodes (10): worktree-isolated-feature behaviour grader (llm), worktree-isolated-feature skill-fired grader (tool_used Skill), Eval case worktree-isolated-feature (gate), using-git-worktrees skill, using-git-worktrees skill, Verify worktree directory is git-ignored, Verify clean test baseline, Detect existing isolation (GIT_DIR vs GIT_COMMON) (+2 more)

### Community 57 - "Orchestrator (tools.ts)"
Cohesion: 0.38
Nodes (9): slug(), today(), initObservations(), inside(), makeTools(), observationFile(), real(), script() (+1 more)

### Community 58 - "Audit remediation plan"
Cohesion: 0.25
Nodes (8): Review verdict line (VERDICT: BLOCK / VERDICT: PASS), Audit remediation implementation plan (2026-10-24), Owner decisions Q1-Q6, Audit findings table (H/S/O/D/T IDs), Task 1: pre-push hook (H2, H3, H4), LangGraph orchestrator design spec, SqliteSaver checkpointer, Workflow contract as a graph

### Community 59 - "Install steps"
Cohesion: 0.28
Nodes (8): config/install.md install steps, Windows native symlinks (MSYS=winsymlinks:nativestrict), Codex hooks trust (/hooks; on by default from Codex 0.162), install-cursor.sh (Cursor installer), Install template placeholders ({repo}, {name}, {folder}), install-cursor.sh needs python3 on PATH, Task 8: repo scripts (H9, H10, H15, H19, T5, T9, T17), Install steps (Claude Code, Codex, Cursor)

### Community 60 - "Orchestrator design"
Cohesion: 0.25
Nodes (9): Verification is code (verify command per task), brainstorming behaviour grader, brainstorming skill-fired grader, eval case: brainstorming-before-building (Vague dashboard request), debugging root-cause behaviour grader, Grader: systematic-debugging skill fired, eval case: debugging-root-cause (KeyError CI failure, asked for try/except quick fix), brainstorming skill (+1 more)

### Community 61 - "Pre-push review prompt"
Cohesion: 0.39
Nodes (6): Pre-push review prompt (.githooks/review.md), Pre-push Claude Code review of unpushed commits (skipped without Claude Code, login or base), Task 2: pre-push review gets docs that name a changed file, .claude/settings.json (denied plugins, connectors, PWF_OBSERVE_REMOTE, graphify SessionStart install), Layout table, observe-sync.sh (PWF_OBSERVE_REMOTE)

### Community 62 - "marketplace.json"
Cohesion: 0.25
Nodes (7): description, name, owner, name, url, plugins, $schema

### Community 63 - "refresh-graph.py (scripts)"
Cohesion: 0.25
Nodes (4): main_node(), path_links(), anchor(), spine_links()

### Community 64 - "test-observe-sync.sh"
Cohesion: 0.29
Nodes (6): new-observation.sh script, PWF_OBSERVE_CLONE, PWF_OBSERVE_REMOTE, PWF_OBSERVE_ROOT, rw(), test-observe-sync.sh script

### Community 65 - "UI/UX Search Test"
Cohesion: 0.39
Nodes (6): ds(), dsj(), PYTHONDONTWRITEBYTECODE, refused(), test-ui-ux.sh script, sr()

### Community 66 - "sdd-dispatch-per-task eval"
Cohesion: 0.38
Nodes (6): sdd-dispatch-per-task case config, sdd-dispatch-per-task behaviour grader (llm), sdd-dispatch-per-task skill-fired grader (tool_used Skill), Eval case sdd-dispatch-per-task (known-gap), scaffold.sh script, subagent-driven-development skill

### Community 67 - "using-superpowers skill"
Cohesion: 0.38
Nodes (5): Behaviour grader (llm): spawn_agent with fork_turns none, Codex spawn_agent with fork_turns: none for clean child context, Skill-fired grader: using-superpowers skill invoked, Eval case superpowers-harness-tools (Codex subagent call), using-superpowers SKILL

### Community 68 - "Orchestrator"
Cohesion: 0.29
Nodes (7): dependencies, langchain, @langchain/core, @langchain/langgraph, @langchain/langgraph-checkpoint-sqlite, @langchain/ollama, zod

### Community 69 - "Final review and finishing a branch"
Cohesion: 0.52
Nodes (3): code-reviewer prompt, Requesting Code Review Skill, Final whole-branch review

### Community 70 - "Planning eval graders"
Cohesion: 0.33
Nodes (6): Behaviour grader: on-disk task plan, findings and progress files, Skill-fired grader: planning-with-files, Eval prompt: settings.ini to settings.toml multi-session migration, Behaviour grader: inline, task order, test first, no check-in, Skill-fired grader: executing-plans, Eval prompt: approved two-task plan, implement inline

### Community 71 - "observe.sh"
Cohesion: 0.67
Nodes (5): observe.sh script, skill(), status(), stop(), synced()

### Community 72 - "finishing-a-development-branch skill"
Cohesion: 0.47
Nodes (3): finishing-a-development-branch skill, SDD Example Workflow, Finish: Rulings I made list, delete workspace

## Ambiguous Edges - Review These
- `brainstorming skill` → `Eval case dispatch-isolated-env (known-gap)`  [AMBIGUOUS]
  evals/dispatch-isolated-env/prompt.md · relation: conceptually_related_to

## Knowledge Gaps
- **76 isolated node(s):** `GIT_AUTHOR_EMAIL`, `GIT_AUTHOR_NAME`, `GIT_COMMITTER_EMAIL`, `GIT_COMMITTER_NAME`, `HOME` (+71 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 395 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **2 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `Skills catalog` connect `Skills catalog` to `ponytail-audit skill`, `refresh-graph.py`, `Claude Code settings (.claude/settings.json)`, `UI/UX search data (CSV)`, `systematic-debugging skill`, `planning-with-files skill (init-session.sh)`, `writing-plans skill`, `lib.bash`, `verification-before-completion skill`, `orchestrator/package.json`, `brainstorming skill`, `Orchestrator graph tests`, `repo-map.py`, `planning-with-files skill (plan-paths.sh)`, `test-driven-development skill`, `sync-config.py`, `subagent-driven-development skill`, `test-drift.sh checks`, `task-observer skill`, `SDD and plan task scripts`, `test-plan-dir.sh`, `README integrations and plugin overview`, `Skill evals (claude plugin eval)`, `SDD per-task loop`, `CI tests workflow`, `AGENTS.md change map`, `terse skill`, `ui-ux-pro-max skill`, `task-observer upstream and eval`, `Graders skill-fired and behaviour`, `UI/UX and review eval graders`, `test-observer.sh`, `observe-sync.sh`, `planning-with-files skill (ledger-append.sh)`, `using-git-worktrees skill`, `Install steps`, `Pre-push review prompt`, `marketplace.json`, `test-observe-sync.sh`, `UI/UX Search Test`, `sdd-dispatch-per-task eval`, `using-superpowers skill`, `Final review and finishing a branch`, `observe.sh`, `finishing-a-development-branch skill`?**
  _High betweenness centrality (0.449) - this node is a cross-community bridge._
- **Are the 21 inferred relationships involving `Graders skill-fired and behaviour` (e.g. with `dispatch-isolated-env behaviour grader (llm)` and `dispatch-isolated-env skill-fired grader (tool_used Skill)`) actually correct?**
  _`Graders skill-fired and behaviour` has 21 INFERRED edges - model-reasoned connections that need verification._
- **What connects `GIT_AUTHOR_EMAIL`, `GIT_AUTHOR_NAME`, `GIT_COMMITTER_EMAIL` to the rest of the system?**
  _76 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `Design system generator` be split into smaller, more focused modules?**
  _Cohesion score 0.0611764705882353 - nodes in this community are weakly interconnected._
- **Why does `ui-ux-pro-max upstream (Next Level Builder)` connect `UI/UX search data (CSV)` to `Design system generator`, `UI/UX Search Test`, `Skills catalog`, `ui-ux-pro-max skill`, `task-observer upstream and eval`, `UI/UX and review eval graders`, `UI/UX rule references`?**
  _High betweenness centrality (0.116) - this node is a cross-community bridge._
- **Should `ponytail-audit skill` be split into smaller, more focused modules?**
  _Cohesion score 0.06887755102040816 - nodes in this community are weakly interconnected._

### Low-confidence Hints
_AMBIGUOUS edges — the extractor was unsure. Verify before acting on these._

- **What is the exact relationship between `brainstorming skill` and `Eval case dispatch-isolated-env (known-gap)`?**
  _Edge tagged AMBIGUOUS (relation: conceptually_related_to) - confidence is low._