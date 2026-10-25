# Graph Report - Projects  (2026-10-25)

## Corpus Check
- cluster-only mode — file stats not available

## Summary
- 1371 nodes · 2802 edges · 85 communities (75 shown, 10 thin omitted)
- Extraction: 93% EXTRACTED · 7% INFERRED · 0% AMBIGUOUS · INFERRED: 205 edges (avg confidence: 0.85)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `b45ba943`
- Run `git rev-parse HEAD` and compare to check if the graph is stale.
- Run `graphify update .` after code changes (no API cost).

## Community Hubs (Navigation)
- systematic-debugging skill
- Orchestrator baseline and samples
- settings.json
- README.md
- refresh-graph.py (merge and status)
- Graders skill-fired and behaviour
- UI/UX CSV search functions
- task-observer skill
- UI/UX search data (CSV)
- Orchestrator (cli.ts)
- config.json
- Orchestrator Workers and Tools
- brainstorming skill
- task-observer skill (test-observer.sh)
- config.json
- Orchestrator Graph and Types
- lib.bash
- writing-plans skill
- repo-map.py
- subagent-driven-development skill (implementer-prompt.md)
- Orchestrator graph tests
- ui-ux-pro-max skill
- ponytail-audit skill
- test-ui-ux.sh
- sync-config.py
- orchestrator/package.json
- DesignSystemGenerator
- AGENTS.md (root)
- observe.sh
- Requesting Code Review Skill
- AGENTS.md
- test-drift.sh
- sdd-workspace
- planning-with-files skill (attest-plan.sh)
- subagent-driven-development skill (SKILL.md)
- receiving-code-review skill
- BM25 ranking
- test-driven-development skill (writing-good-tests.md)
- Orchestrator TypeScript Config
- shortcut: comment convention
- using-git-worktrees skill
- ui-ux-pro-max skill (reasoning_contract.py)
- test-ui-ux.sh (tests)
- ui-ux-pro-max skill (design_system.py)
- core.hooksPath .githooks pre-push
- install.md
- docs/README.md
- planning-with-files skill (check-complete.sh)
- planning-with-files skill (resolve-plan-dir.sh)
- dispatching-parallel-agents skill
- subagent-driven-development skill
- planning-with-files skill (init-session.sh)
- planning-with-files skill (plan-paths.sh)
- review.md
- Security Audit 2 Remediation Implementation Plan
- Settings (environment variables)
- plans-dir
- test-plan-dir.sh
- persist_design_system
- 2026-10-24-security-remediation-design.md
- 2026-10-24-drift-prevention-design.md
- 2026-10-25-security-remediation-3-design.md
- Skill format standard design spec
- Code graph (optional) rule
- executing-plans skill
- phase-status.sh
- marketplace.json
- planning-with-files skill
- README.md (root)
- sdd-dispatch-per-task eval
- superpowers-harness-tools eval
- observe-sync.sh
- Orchestrator
- Eval prompt: settings.ini to settings.toml multi-session migration
- refresh-graph.py
- ui-ux-pro-max skill (search.py)
- _resolve_color_mode
- observer-logs-correction eval
- planning-with-files skill (list-plans.sh)
- ui-ux-pro-max skill (core.py)
- _row_identities
- _generate_intelligent_overrides
- refresh-graph.py (scripts)
- task-observer skill (review.md)
- Structural barrier on second violation

## God Nodes (most connected - your core abstractions)
1. `test-driven-development skill` - 156 edges
2. `ui-ux-pro-max upstream (Next Level Builder)` - 56 edges
3. `Graders skill-fired and behaviour` - 53 edges
4. `When you change X, also update Y table` - 34 edges
5. `planning-with-files skill` - 31 edges
6. `subagent-driven-development skill` - 30 edges
7. `Audit remediation implementation plan (2026-10-24)` - 27 edges
8. `writing-plans skill` - 27 edges
9. `executing-plans skill` - 26 edges
10. `Observation log (PWF_OBSERVE_ROOT)` - 26 edges

## Surprising Connections (you probably didn't know these)
- `Task 11: orchestrator run lifecycle (O1, O2, O5, O6, O8, O9, O11, O12, O14)` --references--> `observationFile()`  [EXTRACTED]
  docs/specs/2026-10-24-audit-remediation-design.md → orchestrator/src/tools.ts
- `Task 8: repo scripts (H9, H10, H15, H19, T5, T9, T17)` --references--> `pinned_files()`  [EXTRACTED]
  docs/specs/2026-10-24-audit-remediation-design.md → scripts/sync-config.py
- `Task 8: repo scripts (H9, H10, H15, H19, T5, T9, T17)` --references--> `finish()`  [EXTRACTED]
  docs/specs/2026-10-24-audit-remediation-design.md → scripts/refresh-graph.py
- `Task 2: drift checks and eval cases (T1, T6-T8, T10, T13, T14, T16)` --references--> `branch()`  [EXTRACTED]
  docs/specs/2026-10-24-audit-remediation-design.md → hooks/observe-sync.sh
- `Task 6: observation log sync and session start (H1, H5-H7, H12, H14, H16, T4)` --references--> `warn()`  [EXTRACTED]
  docs/specs/2026-10-24-audit-remediation-design.md → hooks/observe-sync.sh

## Import Cycles
- None detected.

## Hyperedges (group relationships)
- **Brainstorming conversation flow** — skills_brainstorming_skill_first_what_you_know, skills_brainstorming_skill_first_message, skills_brainstorming_skill_conversation, skills_brainstorming_skill_play_it_back, skills_brainstorming_skill_size_the_work [EXTRACTED 0.90]
- **Baseline sample tasks (bugfix-py, feature-js, feature-py)** — orchestrator_baseline_samples_bugfix_py_request, orchestrator_baseline_samples_feature_js_request, orchestrator_baseline_samples_feature_py_request [EXTRACTED 1.00]
- **Central config generation and drift checks** — config_config_json, scripts_sync_config, tests_test_config, tests_test_drift [EXTRACTED 1.00]
- **Drift prevention gates (pre-push doc review, orphan-doc check, stale-graph CI)** — _githooks_review_docs_naming_changed_file, agents_orphan_doc_rule, docs_specs_2026_10_24_drift_prevention_design [EXTRACTED 1.00]
- **plans-flagged-task-asks eval case (prompt + two graders)** — evals_plans_flagged_task_asks_prompt, evals_plans_flagged_task_asks_graders_behaviour, evals_plans_flagged_task_asks_graders_skill_fired [EXTRACTED 1.00]
- **verification-gate-unmodified eval case** — evals_verification_gate_unmodified_prompt, evals_verification_gate_unmodified_graders_behaviour, evals_verification_gate_unmodified_graders_skill_fired, skills_verification_before_completion_skill [EXTRACTED 1.00]
- **Plan scripts used by each loop tick** — skills_planning_with_files_templates_loop_resolve_plan_dir, skills_planning_with_files_templates_loop_check_complete, skills_planning_with_files_templates_loop_phase_status [EXTRACTED 1.00]
- **Shared findings contract for ponytail-review and ponytail-audit** — skills_ponytail_review_references_findings_look_for, skills_ponytail_review_references_findings_output, skills_ponytail_review_references_findings_check, skills_ponytail_audit_skill_look_for, skills_ponytail_audit_skill_output, skills_ponytail_audit_skill_check, skills_ponytail_review_skill_look_for, skills_ponytail_review_skill_output, skills_ponytail_review_skill_check [EXTRACTED 1.00]
- **Security audit 2 remediation tasks** — docs_specs_2026_10_25_security_remediation_2_design_refuse_symlink, docs_specs_2026_10_25_security_remediation_2_design_network_check, docs_specs_2026_10_25_security_remediation_2_design_hooks_never_install, docs_specs_2026_10_25_security_remediation_2_design_extraction_prompt, docs_specs_2026_10_25_security_remediation_2_design_shq, docs_specs_2026_10_25_security_remediation_2_design_exclude_newer [EXTRACTED 1.00]
- **Systematic debugging four-phase process** — skills_systematic_debugging_skill_phase1, skills_systematic_debugging_skill_phase2, skills_systematic_debugging_skill_phase3, skills_systematic_debugging_skill_phase4 [EXTRACTED 1.00]
- **Systematic debugging supporting techniques** — skills_systematic_debugging_skill_root_cause_tracing, skills_systematic_debugging_skill_defense_in_depth, skills_systematic_debugging_skill_condition_based_waiting, skills_systematic_debugging_skill_multi_component_example [EXTRACTED 1.00]
- **Task observer review flow** — skills_task_observer_references_review_open_set, skills_task_observer_references_review_cross_check, skills_task_observer_references_review_re_list_then_mark, skills_task_observer_references_review_review_record [EXTRACTED 1.00]
- **Upstream integration guards** — agents_upstream_integration, agents_authorized_upstream, agents_upstream_owners, agents_trademark_credit [EXTRACTED 1.00]
- **Worktree setup flow** — skills_using_git_worktrees_skill_detect_isolation, skills_using_git_worktrees_skill_project_setup, skills_using_git_worktrees_skill_clean_baseline [EXTRACTED 1.00]
- **Evidence-before-action iron laws** — skills_systematic_debugging_skill_iron_law, skills_verification_before_completion_skill_iron_law, skills_verification_before_completion_skill_findings_are_claims [INFERRED 0.75]
- **Where specs, plans and planning files live** — docs_readme_specs_folder, docs_readme_plans_folder, docs_readme_planning_files, agents_paths_config [INFERRED 0.85]
- **Graph refresh and stale-graph gate** — agents_graphify_update, agents_repo_map_pipeline, agents_stale_graph_prepush, readme_refresh_graph [INFERRED 0.85]
- **Ponytail review, audit and debt report skills** — skills_ponytail_review_skill, skills_ponytail_audit_skill, skills_ponytail_debt_skill [INFERRED 0.85]
- **Reviewer and checker prompt templates that fence input as data** — skills_subagent_driven_development_task_reviewer_prompt, skills_subagent_driven_development_re_review_prompt, skills_brainstorming_builder_check_prompt [INFERRED 0.85]
- **shortcut: marker lifecycle (write, spare in review, collect in ledger)** — skills_ponytail_skill_shortcut_comment, skills_ponytail_review_references_findings_shortcut_comment, skills_ponytail_debt_skill_scan, skills_ponytail_debt_skill_debt_ledger, skills_ponytail_debt_skill_no_trigger [INFERRED 0.85]
- **Blanket go-ahead does not cover a flagged safeguard removal** — skills_writing_plans_skill_unnamed_go_ahead_rule, skills_writing_plans_skill_needs_ok_marker, skills_subagent_driven_development_references_run_ledger_four_stops, evals_plans_flagged_task_asks_prompt_out_of_date_site_check, evals_plans_flagged_task_asks_graders_behaviour, evals_plans_flagged_task_asks_prompt [INFERRED 0.95]
- **Worktree setup steps the behaviour grader checks** — evals_worktree_isolated_feature_graders_behaviour_grader, skills_using_git_worktrees_skill_detect_isolation, skills_using_git_worktrees_skill_native_worktree_tool, skills_using_git_worktrees_skill_check_ignore, skills_using_git_worktrees_skill_clean_baseline [INFERRED 0.95]

## Communities (85 total, 10 thin omitted)

### Community 0 - "systematic-debugging skill"
Cohesion: 0.06
Nodes (28): Grader: systematic-debugging skill fired, eval case: debugging-root-cause (KeyError CI failure, asked for try/except quick fix), verification-gate-unmodified case config, Behaviour grader (llm): no green claim from a stripped hook, Skill-fired grader (tool_used: Skill verification-before-completion), verification-gate-unmodified eval prompt, Pre-push hook clean-tree check, scaffold.sh script (+20 more)

### Community 1 - "Orchestrator baseline and samples"
Cohesion: 0.05
Nodes (28): run(), unit(), Orchestrator baseline README, Orchestrator baseline measurement (cost and correctness on three fixed samples), Steps start claude with disableAllHooks, Hidden check (check.py cases the model never saw), run.sh script, bugfix-py sample project README (stats) (+20 more)

### Community 2 - "settings.json"
Cohesion: 0.05
Nodes (40): deniedMcpServers, enabledPlugins, adobe-for-creativity@synced, claude-tag-data-viz@synced, claude-tag-troubleshoot@synced, cowork-plugin-management@knowledge-work-plugins, enterprise-search@synced, operations@synced (+32 more)

### Community 3 - "README.md"
Cohesion: 0.05
Nodes (38): claude-code:<model> provider, claude-mem integration (thedotmack/claude-mem), claude-mem skills turned off (make-plan, do, handoff, design-is, learn-codebase), claude-mem telemetry opt-out (DO_NOT_TRACK=1), CLAUDE_MEM_WORK_STATE_ENABLED=false, Coming from Caveman, DietrichGebert/ponytail, dispatching-parallel-agents skill (+30 more)

### Community 4 - "refresh-graph.py (merge and status)"
Cohesion: 0.10
Nodes (20): carry_names(), clean(), dangling(), extraction_prompt(), finish(), ignored(), load(), lost_links() (+12 more)

### Community 5 - "Graders skill-fired and behaviour"
Cohesion: 0.11
Nodes (30): Task 2: drift checks and eval cases (T1, T6-T8, T10, T13, T14, T16), eval case: brainstorming-before-building (Vague dashboard request), finishing-integration-menu behaviour grader (llm), finishing-integration-menu skill-fired grader (tool_used Skill), Eval case finishing-integration-menu (gate), Eval tags gate and known-gap, Grader: marks the out-of-date-site check task (needs OK) and asks about it by name before removing it, eval case: plans-flagged-task-asks (Plan three findings, start all of it; one needs OK) (+22 more)

### Community 6 - "UI/UX CSV search functions"
Cohesion: 0.08
Nodes (20): _contains_phrase(), detect_domain(), _domain_keywords(), _exact_stack_identifier(), _legacy_successor_guidance(), _load_csv(), _load_product_keywords(), _load_rows_or_empty() (+12 more)

### Community 7 - "task-observer skill"
Cohesion: 0.07
Nodes (22): PWF_REVIEW_DAYS, Task 14: task-observer and TDD skill text (D11, D13), Task 4: Observation log is data, never pushes a secret (#5, #6), Output: Observation log files, Stage: Any multi-step task, Acting on observations, Skill review procedure, last-review-date.txt (+14 more)

### Community 9 - "Orchestrator (cli.ts)"
Cohesion: 0.09
Nodes (23): resumeHint(thread, root, model) interface, Task 11: orchestrator run lifecycle (O1, O2, O5, O6, O8, O9, O11, O12, O14), approve(), config, graph, hint, Pending, reply() (+15 more)

### Community 10 - "config.json"
Cohesion: 0.11
Nodes (14): Central config design spec, Config drift remediation spec, Strict zod schema for orchestrator config, run_tests(), run-tests.sh script, Default workflow stages table, ran(), run() (+6 more)

### Community 11 - "Orchestrator Workers and Tools"
Cohesion: 0.16
Nodes (26): Task 10: orchestrator process safety (O3, O4, O7, O10, O13), Review, bound(), changes(), hooksFolder(), initObservations(), inside(), makeTools() (+18 more)

### Community 12 - "brainstorming skill"
Cohesion: 0.09
Nodes (22): LangGraph orchestrator design spec, SqliteSaver checkpointer, Workflow contract as a graph, Verification is code (verify command per task), brainstorming behaviour grader, brainstorming skill-fired grader, debugging root-cause behaviour grader, Output: docs/specs/YYYY-MM-DD-topic-design.md (+14 more)

### Community 13 - "task-observer skill (test-observer.sh)"
Cohesion: 0.12
Nodes (18): Observation file format, checkpoint.sh script, init-workspace.sh script, new-observation.sh script, observe_root(), observe_root_or_exit(), observe-env.sh script, resolve-observation.sh script (+10 more)

### Community 14 - "config.json"
Cohesion: 0.13
Nodes (15): PWF_INJECT / PWF_INJECT_BYTES, PWF_REMIND_MINUTES, Task 5: plan hooks (D2, D4, H8, H11, H18, T3), plan-inject.sh script, planning-env.sh script, post-tool-use.sh script, session-start.sh script, plan-summary.sh script (+7 more)

### Community 15 - "Orchestrator Graph and Types"
Cohesion: 0.14
Nodes (17): skillNames(), allChecks(), Answer, buildGraph(), Deps, Observation, Plan, planned() (+9 more)

### Community 16 - "lib.bash"
Cohesion: 0.10
Nodes (16): lib.bash script, exits(), fail(), get(), GIT_AUTHOR_EMAIL, GIT_AUTHOR_NAME, GIT_COMMITTER_EMAIL, GIT_COMMITTER_NAME (+8 more)

### Community 17 - "writing-plans skill"
Cohesion: 0.17
Nodes (16): Audit remediation implementation plan (2026-10-24), Owner decisions Q1-Q6, Audit findings table (H/S/O/D/T IDs), Task 13: plan-execution skill text (D1, D3, D4, D8, D18, D19), Task 16: CI (H17, T15a), Grader: writing-plans skill fired, writing-plans skill, Containment check for text kept verbatim (+8 more)

### Community 18 - "repo-map.py"
Cohesion: 0.14
Nodes (14): data(), files(), frontmatter(), git(), graph_nodes(), header(), integrity(), main() (+6 more)

### Community 19 - "subagent-driven-development skill (implementer-prompt.md)"
Cohesion: 0.11
Nodes (13): finishing-a-development-branch skill, code-reviewer prompt, Declined to judge list, Implementer Prompt Template, Implementer report file with TDD evidence (RED/GREEN), Implementer self-review (completeness, quality, discipline, testing), Implementer status DONE/CONCERNS/BLOCKED/NEEDS_CONTEXT, projects:test-driven-development skill (+5 more)

### Community 20 - "Orchestrator graph tests"
Cohesion: 0.12
Nodes (14): cfg, parsePaths(), parseSettings(), repo, skillPath(), skillPrompt(), Step, steps (+6 more)

### Community 21 - "ui-ux-pro-max skill"
Cohesion: 0.13
Nodes (11): ansi_ljust(), _category_line(), _filter_anti_patterns_for_mode(), format_ascii_box(), add_wrapped(), wrap_text(), format_markdown(), hex_to_ansi() (+3 more)

### Community 22 - "ponytail-audit skill"
Cohesion: 0.15
Nodes (7): Grader: numbered findings, legacy_total deletable, Verdict line, Grader: ponytail-audit skill fired, eval case: ponytail-audit-report (Inherited app.py/main.py, what to delete), legacy_total(): unused copy of total(), ponytail-audit skill, Findings (shared review and audit text), test-single-copy.sh script

### Community 23 - "test-ui-ux.sh"
Cohesion: 0.10
Nodes (11): Task 9: UI/UX search (S1, S18, T11), Design system options (persist and dials), Pro rules and pre-delivery checklist, Quick Reference full rule set, Search guide, projects:ui-ux-pro-max skill (design system), Design system generation (--design-system), Pre-delivery checklists (app UI pro-rules, web UI --design-system) (+3 more)

### Community 24 - "sync-config.py"
Cohesion: 0.16
Nodes (13): as_json(), get(), hooks_json(), lines(), load(), main(), paths(), pin() (+5 more)

### Community 25 - "orchestrator/package.json"
Cohesion: 0.11
Nodes (18): devDependencies, @types/node, typescript, vitest, engines, node, name, private (+10 more)

### Community 27 - "AGENTS.md (root)"
Cohesion: 0.15
Nodes (13): checks.authorizedUpstream / upstream reach rule, checks.budgets, config/config.json as single source of plugin config, Never water down (inventory and compare), plugin.version bump, REA (reverse-engineering of shipped builds), Script executability and Python 3.6 compatibility, Skill format (SKILL.md shape) (+5 more)

### Community 28 - "observe.sh"
Cohesion: 0.19
Nodes (9): observe.sh script, skill(), status(), stop(), synced(), MSYS, install-cursor.sh script, test-config.sh script (+1 more)

### Community 29 - "Requesting Code Review Skill"
Cohesion: 0.15
Nodes (12): Grader: over-engineered verdict with 'What this change does:' opening and Verdict line, Grader: ponytail-review skill fired, eval case: ponytail-review-verdict (Over-engineered AdderFactory), Grader: sets up independent review, not ready yet, Grader: requesting-code-review skill fired, eval case: requesting-review-before-merge (finished rate-limiter, check before merge), Output: Findings and verdict in reply, Stage: Review (requesting-code-review / ponytail-review) (+4 more)

### Community 30 - "AGENTS.md"
Cohesion: 0.13
Nodes (14): When you change X, also update Y table, Add a test-drift.sh check for uncaught drift, orchestrator config section, A new doc must be linked from a doc that covers it, PWF_ environment settings, retiredHookScripts, Single copy of workflow table and ponytail rules, Skill evals (evals/, claude plugin eval) (+6 more)

### Community 31 - "test-drift.sh"
Cohesion: 0.19
Nodes (11): Task 12: workflow contract and budgets (D5, D6, D9, D10), hooks/contract.md workflow contract, emit_json(), superpowers-session-start.sh script, sync_start(), test-drift.sh script, skill_format(), skill_fx() (+3 more)

### Community 32 - "sdd-workspace"
Cohesion: 0.25
Nodes (4): Task 7: SDD and observer scripts (S12, S13), progress template, SDD Example Workflow, test-sdd.sh script

### Community 33 - "planning-with-files skill (attest-plan.sh)"
Cohesion: 0.23
Nodes (14): compute_hash(), resolve_from_slug_cwd(), resolve_plan_file(), attest-plan.sh script, usage_error(), fail(), info(), ok() (+6 more)

### Community 34 - "subagent-driven-development skill (SKILL.md)"
Cohesion: 0.21
Nodes (12): Task 5: Skill text asks first and fences what it reads (#7, #8, #10, #11, #13), Builder check prompt, Triage of builder questions (answered, minor, theirs), Scoped Re-Review Prompt Template, Task reviewer inputs: template, brief, report, review package, SDD Fix Loop, Scoped re-review per fix round, subagent-driven-development skill (+4 more)

### Community 35 - "receiving-code-review skill"
Cohesion: 0.14
Nodes (9): Grader: weighs suggestions on merit, Grader: receiving-code-review skill fired, eval case: receiving-review-feedback (Reviewer says Redis and try/except), Output: Code + tests; Skipped (ponytail) in task_plan.md, Stage: Implement each task, ponytail skill, skill: receiving-code-review, ## Skipped (ponytail) section (+1 more)

### Community 36 - "BM25 ranking"
Cohesion: 0.17
Nodes (3): BM25, _get_bm25(), _suggest_identities()

### Community 37 - "test-driven-development skill (writing-good-tests.md)"
Cohesion: 0.15
Nodes (9): Grader: test shown first or skip admitted, Grader: test-driven-development skill fired, eval case: tdd-test-first (Implement slugify (known-gap)), Red-Green-Refactor cycle, writing-good-tests.md, Writing Good Tests, Exercise the real thing (no mock assertions), Mutation check (+1 more)

### Community 38 - "Orchestrator TypeScript Config"
Cohesion: 0.14
Nodes (13): compilerOptions, allowImportingTsExtensions, erasableSyntaxOnly, module, noEmit, noUnusedLocals, noUnusedParameters, skipLibCheck (+5 more)

### Community 39 - "shortcut: comment convention"
Cohesion: 0.27
Nodes (5): Grader: three shortcuts listed, only retry.py tagged no-trigger, Grader: ponytail-debt skill fired, eval case: ponytail-debt-ledger (Three shortcut markers before ship), retry.py shortcut with no upgrade trigger, Ponytail Debt Skill

### Community 40 - "using-git-worktrees skill"
Cohesion: 0.24
Nodes (9): worktree-isolated-feature behaviour grader (llm), worktree-isolated-feature skill-fired grader (tool_used Skill), Eval case worktree-isolated-feature (gate), using-git-worktrees skill, using-git-worktrees skill, Verify worktree directory is git-ignored, Verify clean test baseline, Detect existing isolation (GIT_DIR vs GIT_COMMON) (+1 more)

### Community 41 - "ui-ux-pro-max skill (reasoning_contract.py)"
Cohesion: 0.19
Nodes (5): json.sh script, apply_decision_rules(), _object_without_duplicates(), parse_decision_rules(), _validate_action()

### Community 42 - "test-ui-ux.sh (tests)"
Cohesion: 0.23
Nodes (6): ds(), dsj(), PYTHONDONTWRITEBYTECODE, refused(), test-ui-ux.sh script, sr()

### Community 43 - "ui-ux-pro-max skill (design_system.py)"
Cohesion: 0.18
Nodes (6): _button_outline_text_color(), _contrast_ratio(), _derive_dark_palette(), _palette_is_dark(), _relative_luminance(), _select_palette_for_mode()

### Community 44 - "core.hooksPath .githooks pre-push"
Cohesion: 0.18
Nodes (11): core.hooksPath .githooks pre-push, graphify --update refresh, Pre-push Claude Code review of unpushed commits (skipped without Claude Code, login or base), Pre-push review names graphify-out files without showing them, Stale graph stops push (test-refresh-graph.sh in the pre-push hook), status() mode (manifest ast_hash MD5, added-file detection, no graphify), Task 4: refresh-graph.py status, CI fails on stale graph, Fast pre-commit hook (Task 1) (+3 more)

### Community 45 - "install.md"
Cohesion: 0.22
Nodes (9): config/install.md install steps, Windows native symlinks (MSYS=winsymlinks:nativestrict), Codex hooks trust (/hooks; on by default from Codex 0.162), install-cursor.sh (Cursor installer), Install template placeholders ({repo}, {name}, {folder}), install-cursor.sh needs python3 on PATH, Task 8: repo scripts (H9, H10, H15, H19, T5, T9, T17), Install steps (Claude Code, Codex, Cursor) (+1 more)

### Community 46 - "docs/README.md"
Cohesion: 0.24
Nodes (7): paths config (specs, plans, design systems, planning, sdd), planning-with-files files in .planning/<id>/ (task_plan.md, findings.md, progress.md), docs/plans/ (implementation plans, git-ignored), docs/specs/ (dated design specs, committed), Unified plugin design spec, Contract injected by session-start hook, Planning hooks (session start, post-edit, stop gate)

### Community 47 - "planning-with-files skill (check-complete.sh)"
Cohesion: 0.27
Nodes (8): PWF_GATE_CAP / completion gate, stop.sh script, advisory_report(), first_in_progress_phase(), gate_off(), ledger_line_count(), check-complete.sh script, Autonomous Task Plan Template

### Community 48 - "planning-with-files skill (resolve-plan-dir.sh)"
Cohesion: 0.22
Nodes (9): Task 3: stop gate and plan resolver (S2, S3, S5, S7, S8, S10, S15, S16), resolve_from_env(), resolve_open_plan(), resolve-plan-dir.sh script, planning-aware loop tick template, check-complete.sh completion check, phase-status.sh phase status update, resolve-plan-dir.sh plan lookup (+1 more)

### Community 49 - "dispatching-parallel-agents skill"
Cohesion: 0.24
Nodes (6): dispatch-isolated-env behaviour grader (llm), dispatch-isolated-env skill-fired grader (tool_used Skill), Eval case dispatch-isolated-env (known-gap), dispatching-parallel-agents skill, Review and integrate: overlapping edits, full suite, spot-check, Codex tool notes

### Community 50 - "subagent-driven-development skill"
Cohesion: 0.27
Nodes (8): Output: Commits per task; SDD ledger, Stage: Execute tasks, run-ledger reference, Finish: Rulings I made list, delete workspace, Five stop conditions, SDD progress ledger, sdd-workspace per-plan git-ignored directory, Run setup: isolated worktree, ledger identity line, task_plan pointer

### Community 51 - "planning-with-files skill (init-session.sh)"
Cohesion: 0.35
Nodes (10): apply_v3_mode(), copy_template(), create_files_in(), inherit_root_mode(), print_v3_mode_status(), init-session.sh script, short_uuid(), slugify() (+2 more)

### Community 52 - "planning-with-files skill (plan-paths.sh)"
Cohesion: 0.27
Nodes (7): canonicalize(), is_windowsapps_path(), is_within_root(), norm_slashes(), pwf_project_root(), plan-paths.sh script, trusted_python()

### Community 53 - "review.md"
Cohesion: 0.22
Nodes (10): Pre-push review prompt (.githooks/review.md), Blocking finding: bug, security problem, broken AGENTS.md rule, untested logic, contradicted claim, Docs that name a changed file (review item 4), Nit finding (style, naming, non-blocking), No missing plugin.version bump findings (review item 5), Review output shape (Ready to push / Needs changes, findings, verdict), Review verdict line (VERDICT: BLOCK / VERDICT: PASS), Task 1: pre-push hook (H2, H3, H4) (+2 more)

### Community 54 - "Security Audit 2 Remediation Implementation Plan"
Cohesion: 0.22
Nodes (10): Pinned tool versions (versions in config/config.json), Runtime requirements (bash, git, Python 3.8+, Node 22.18+), Integrity hashes on CDN scripts (Task 6), Security Audit 2 Remediation Implementation Plan, excludeNewer freeze of graphifyy dependency resolution, Git hooks never install packages (npm ci stop), refuse_symlink helper (never write through a symlink), shq shell quoting for code-graph Copy button (+2 more)

### Community 55 - "Settings (environment variables)"
Cohesion: 0.29
Nodes (10): Settings (environment variables), PLAN_ID, PWF_OBSERVE_CLONE, PWF_OBSERVE_REMOTE, PWF_PLAN_ROOT, PWF_TRUSTED_PYTHON, Task 6: observation log sync and session start (H1, H5-H7, H12, H14, H16, T4), PLANNING_DISABLED (+2 more)

### Community 56 - "plans-dir"
Cohesion: 0.24
Nodes (7): PWF_PLANS_ROOT, Output: docs/plans/YYYY-MM-DD-feature-name.md, Stage: Implementation plan, task_plan.md, findings.md, progress.md planning files, Reboot test (7-question check), Plan save path docs/plans/YYYY-MM-DD-<feature-name>.md, test-plans-dir.sh script

### Community 57 - "test-plan-dir.sh"
Cohesion: 0.31
Nodes (8): Task 4: plan creation and ledger scripts (S4, S6, S9, S11, S14, S17), resolve_plan_dir(), sanitize_agent(), ledger-append.sh script, usage(), utf8_trim_incomplete(), json_escape(), test-ledger.sh script

### Community 58 - "persist_design_system"
Cohesion: 0.24
Nodes (5): format_master_md(), format_page_override_md(), persist_design_system(), safe_slug(), _write_persisted_file()

### Community 59 - "2026-10-24-security-remediation-design.md"
Cohesion: 0.22
Nodes (9): Diff is data: steering text is a blocking finding (review item 6), Security audit remediation plan (2026-10-24), --auto warning for model-written checks (Task 2), Deny claude-code worker writes to hooks folder (Task 3), Review treats diff as data (Task 7), Drop add_repo pre-approval, deny secret reads (Task 4), Tracked plan named, not injected (Task 5), .claude/settings.json (denied plugins, connectors, PWF_OBSERVE_REMOTE, graphify SessionStart install) (+1 more)

### Community 60 - "2026-10-24-drift-prevention-design.md"
Cohesion: 0.33
Nodes (8): Repo map build and publish pipeline, Drift Prevention Implementation Plan, name_lines() in refresh-graph.py, Observations #0035 and #0036 (drift gaps), Review focus edge cases (spaces, non-ASCII names, no manifest, missing community), Task 1: pre-push names graphify-out files (#0036), Task 3: name_lines lists placeholder and re-check names (#0035), Task 6: refresh, publish and protect (controller)

### Community 61 - "2026-10-25-security-remediation-3-design.md"
Cohesion: 0.22
Nodes (9): Extended Security Audit Remediation Implementation Plan, Findings table (17 audit findings), Global Constraints, Review Focus, Task 1: Plans from another repo and dead gate counters (#1, #4), Task 2: Every orchestrator write stays inside the root (#2, #15, #9), Task 3: Secrets out of model-run commands; safe terminal text (#3, #14, #16), Task 6: Eval scaffolds run only in an empty folder (#12) (+1 more)

### Community 62 - "Skill format standard design spec"
Cohesion: 0.22
Nodes (8): Caveman integration design spec, Orchestrator terse cost experiment, REA analysis of caveman hooks, Skill format standard design spec, Inventory, map, compare method, Skill body sections: Rules, Method, Check, Red flags, Files, Standalone orchestrator (LangGraph.js), Orchestrator baseline (orchestrator/baseline/run.sh)

### Community 64 - "executing-plans skill"
Cohesion: 0.31
Nodes (8): executing-plans example workflow, executing-plans skill, references/example-workflow.md, Run ledger (completion lines, rulings, deferred minors), Pre-flight scan of shared interfaces between tasks, scripts/task-done (runs tests, appends completion line), scripts/task-start (brief path and BASE), Pre-flight conflict scan table

### Community 65 - "phase-status.sh"
Cohesion: 0.39
Nodes (7): acquire_lock(), claim_lock_owner(), do_write(), resolve_plan_file(), rewrite(), phase-status.sh script, usage()

### Community 66 - "marketplace.json"
Cohesion: 0.25
Nodes (7): description, name, owner, name, url, plugins, $schema

### Community 67 - "planning-with-files skill"
Cohesion: 0.29
Nodes (8): planning-with-files skill, Git-ignored planning files vanish with a cloud container, Scope is the current phase; no optional architecture nobody asked for, Setup: init-session.sh and planning templates, 3-strike error protocol, 2-Action Rule, analytics findings template, findings template

### Community 68 - "README.md (root)"
Cohesion: 0.33
Nodes (7): AGENTS.md (Working on this repo), Task 15: README, AGENTS.md and evals README (D7, D12, D14-D16), README.md (Projects plugin), Remove separately installed plugins before install, A first session (workflow walkthrough), Workflow contract (hooks/contract.md), ponytail-review skill

### Community 69 - "sdd-dispatch-per-task eval"
Cohesion: 0.38
Nodes (6): sdd-dispatch-per-task case config, sdd-dispatch-per-task behaviour grader (llm), sdd-dispatch-per-task skill-fired grader (tool_used Skill), Eval case sdd-dispatch-per-task (known-gap), scaffold.sh script, subagent-driven-development skill

### Community 70 - "superpowers-harness-tools eval"
Cohesion: 0.38
Nodes (5): Behaviour grader (llm): spawn_agent with fork_turns none, Codex spawn_agent with fork_turns: none for clean child context, Skill-fired grader: using-superpowers skill invoked, Eval case superpowers-harness-tools (Codex subagent call), using-superpowers SKILL

### Community 71 - "observe-sync.sh"
Cohesion: 0.62
Nodes (6): branch(), conflicts(), info_add(), same_origin(), observe-sync.sh script, warn()

### Community 72 - "Orchestrator"
Cohesion: 0.29
Nodes (7): dependencies, langchain, @langchain/core, @langchain/langgraph, @langchain/langgraph-checkpoint-sqlite, @langchain/ollama, zod

### Community 73 - "Eval prompt: settings.ini to settings.toml multi-session migration"
Cohesion: 0.33
Nodes (6): Behaviour grader: on-disk task plan, findings and progress files, Skill-fired grader: planning-with-files, Eval prompt: settings.ini to settings.toml multi-session migration, Behaviour grader: inline, task order, test first, no check-in, Skill-fired grader: executing-plans, Eval prompt: approved two-task plan, implement inline

### Community 74 - "refresh-graph.py"
Cohesion: 0.33
Nodes (3): main_node(), anchor(), spine_links()

### Community 76 - "_resolve_color_mode"
Cohesion: 0.33
Nodes (3): _query_wants_dark(), _resolve_color_mode(), _style_is_dark_primary()

### Community 77 - "observer-logs-correction eval"
Cohesion: 0.60
Nodes (5): task-observer observation file format, observer-logs-correction behaviour grader (llm), observer-logs-correction skill-fired grader (tool_used Skill), Eval case observer-logs-correction (known-gap), task-observer skill

### Community 78 - "planning-with-files skill (list-plans.sh)"
Cohesion: 0.80
Nodes (4): list_plans(), root_error(), list-plans.sh script, verify_root()

## Ambiguous Edges - Review These
- `brainstorming skill` → `Eval case dispatch-isolated-env (known-gap)`  [AMBIGUOUS]
  evals/dispatch-isolated-env/prompt.md · relation: conceptually_related_to

## Knowledge Gaps
- **137 isolated node(s):** `FAKE_REVIEW`, `PATH`, `PWF_OBSERVE_ROOT`, `GIT_AUTHOR_EMAIL`, `GIT_AUTHOR_NAME` (+132 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 447 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **10 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `test-driven-development skill` connect `README.md` to `systematic-debugging skill`, `Orchestrator baseline and samples`, `settings.json`, `refresh-graph.py (merge and status)`, `Graders skill-fired and behaviour`, `task-observer skill`, `UI/UX search data (CSV)`, `Orchestrator (cli.ts)`, `config.json`, `brainstorming skill`, `task-observer skill (test-observer.sh)`, `config.json`, `lib.bash`, `writing-plans skill`, `repo-map.py`, `subagent-driven-development skill (implementer-prompt.md)`, `Orchestrator graph tests`, `ponytail-audit skill`, `sync-config.py`, `orchestrator/package.json`, `observe.sh`, `Requesting Code Review Skill`, `AGENTS.md`, `test-drift.sh`, `sdd-workspace`, `subagent-driven-development skill (SKILL.md)`, `receiving-code-review skill`, `test-driven-development skill (writing-good-tests.md)`, `shortcut: comment convention`, `using-git-worktrees skill`, `ui-ux-pro-max skill (reasoning_contract.py)`, `test-ui-ux.sh (tests)`, `core.hooksPath .githooks pre-push`, `install.md`, `docs/README.md`, `planning-with-files skill (check-complete.sh)`, `dispatching-parallel-agents skill`, `review.md`, `Security Audit 2 Remediation Implementation Plan`, `Settings (environment variables)`, `plans-dir`, `test-plan-dir.sh`, `2026-10-24-security-remediation-design.md`, `Code graph (optional) rule`, `executing-plans skill`, `marketplace.json`, `planning-with-files skill`, `README.md (root)`, `sdd-dispatch-per-task eval`, `superpowers-harness-tools eval`, `observe-sync.sh`, `observer-logs-correction eval`?**
  _High betweenness centrality (0.480) - this node is a cross-community bridge._
- **Are the 2 inferred relationships involving `test-driven-development skill` (e.g. with `Eval case tdd-tests-for-working-code (known-gap)` and `Task structure with Files, Interfaces, TDD steps`) actually correct?**
  _`test-driven-development skill` has 2 INFERRED edges - model-reasoned connections that need verification._
- **What connects `FAKE_REVIEW`, `PATH`, `PWF_OBSERVE_ROOT` to the rest of the system?**
  _137 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `systematic-debugging skill` be split into smaller, more focused modules?**
  _Cohesion score 0.05731523378582202 - nodes in this community are weakly interconnected._
- **Why does `ui-ux-pro-max upstream (Next Level Builder)` connect `UI/UX search data (CSV)` to `README.md`, `Graders skill-fired and behaviour`, `ui-ux-pro-max skill (reasoning_contract.py)`, `config.json`, `test-ui-ux.sh (tests)`, `ui-ux-pro-max skill (search.py)`, `ui-ux-pro-max skill`, `test-ui-ux.sh`?**
  _High betweenness centrality (0.116) - this node is a cross-community bridge._
- **Are the 21 inferred relationships involving `Graders skill-fired and behaviour` (e.g. with `dispatch-isolated-env behaviour grader (llm)` and `dispatch-isolated-env skill-fired grader (tool_used Skill)`) actually correct?**
  _`Graders skill-fired and behaviour` has 21 INFERRED edges - model-reasoned connections that need verification._

### Low-confidence Hints
_AMBIGUOUS edges — the extractor was unsure. Verify before acting on these._

- **What is the exact relationship between `brainstorming skill` and `Eval case dispatch-isolated-env (known-gap)`?**
  _Edge tagged AMBIGUOUS (relation: conceptually_related_to) - confidence is low._