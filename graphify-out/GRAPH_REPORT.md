# Graph Report - Projects  (2026-10-28)

## Corpus Check
- cluster-only mode — file stats not available

## Summary
- 1550 nodes · 3179 edges · 89 communities (87 shown, 2 thin omitted)
- Extraction: 91% EXTRACTED · 9% INFERRED · 0% AMBIGUOUS · INFERRED: 284 edges (avg confidence: 0.86)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `2a47bd66`
- Check it: `python3 scripts/refresh-graph.py status`; refresh it: `python3 scripts/refresh-graph.py prepare` (AGENTS.md). `graphify update .` marks changed docs current without re-reading them.

## Community Hubs (Navigation)
- task-observer skill
- refresh-graph.py (merge and status)
- systematic-debugging skill
- README.md (Projects: one workflow plugin for coding agents)
- ui-ux-pro-max skill
- lib.bash
- UI/UX CSV search functions
- planning-with-files skill
- test-observer.sh
- sync-config.py
- Workflow contract and TDD skill
- UI/UX search data (CSV)
- repo-map.py
- Ponytail audit, review findings and debt
- test-drift.sh
- planning-with-files skill (plan-paths.sh)
- Orchestrator Workers and Tools
- README.md
- Orchestrator config and graph tests
- Orchestrator Graph and Types
- planning-with-files skill (check-complete.sh)
- DesignSystemGenerator
- ui-ux-pro-max design system docs
- Orchestrator and skill-format design specs
- Requesting Code Review Skill
- Orchestrator package.json
- AGENTS.md
- Orchestrator (cli.ts)
- Orchestrator TypeScript Config
- BM25 ranking
- Security Audit 2 Remediation Implementation Plan
- 2026-10-24-drift-prevention-design.md
- brainstorming skill
- Skill evals (evals/, claude plugin eval; a case per skill)
- test-plan-dir.sh
- shortcut: comment convention
- subagent-driven-development skill (dispatch.md)
- writing-plans skill
- subagent-driven-development skill (run-ledger.md)
- subagent-driven-development skill (sdd-workspace)
- terse skill
- settings.md
- subagent-driven-development skill
- feature-js sample code
- review.md
- Layout table
- settings.json skillOverrides
- using-git-worktrees skill
- Orchestrator (test_textutil.py)
- executing-plans skill
- writing-plans skill (SKILL.md)
- test-ui-ux.sh (tests)
- dispatching-parallel-agents skill
- receiving-code-review skill
- using-superpowers skill
- Orchestrator (tools.ts)
- Security audit remediation plan (2026-10-24)
- AGENTS.md (root)
- plans-flagged-task-asks eval
- settings.json (.claude)
- Query graph before searching files (when graphify-out/graph.json exists)
- Orchestrator (README.md)
- Orchestrator (test_stats.py)
- task-observer skill (session-start-scan.sh)
- checks.budgets
- Skills catalog
- README.md (task-observer and settings)
- plans-pinning-break eval case (tags: writing-plans, known-gap)
- tdd-tests-for-working-code eval
- ui-ux-pro-max skill (reasoning_contract.py)
- settings.json
- README.md (root)
- Orchestrator
- claude-mem skills turned off (make-plan, do, handoff, design-is, learn-codebase)
- Upstream sources table
- README.md (docs)
- Eval prompt: settings.ini to settings.toml multi-session migration
- plans-documented-test-command eval
- ponytail-review-verdict eval
- claude-mem integration (thedotmack/claude-mem)
- ui-ux-pro-max skill (design_system.py)
- source
- planning-mid-task eval
- plans-step-output eval
- 2026-10-16-caveman-integration-design.md
- 2026-10-15-langgraph-orchestrator-design.md
- 2026-10-14-unified-plugin-design.md
- planning-with-files skill (loop.md)
- review-before-merge-unasked eval

## God Nodes (most connected - your core abstractions)
1. `README.md (Projects: one workflow plugin for coding agents)` - 92 edges
2. `ui-ux-pro-max upstream (Next Level Builder)` - 56 edges
3. `task-observer SKILL` - 43 edges
4. `planning-with-files skill` - 36 edges
5. `Graders skill-fired and behaviour` - 29 edges
6. `subagent-driven-development skill` - 28 edges
7. `Audit remediation implementation plan (2026-10-24)` - 27 edges
8. `Writing Plans skill` - 27 edges
9. `When you change X, also update Y table` - 25 edges
10. `Task Plan Template` - 25 edges

## Surprising Connections (you probably didn't know these)
- `Code graph (optional) rule` --semantically_similar_to--> `graphify affected lookup plus grep for each changed symbol`  [INFERRED] [semantically similar]
  hooks/contract.md → skills/writing-plans/SKILL.md
- `Orchestrator baseline measurement (cost and correctness on three fixed samples)` --semantically_similar_to--> `Orchestrator baseline (orchestrator/baseline/run.sh)`  [INFERRED] [semantically similar]
  orchestrator/baseline/README.md → README.md
- `Fix loop (at most 3 rounds, then breaker stop 4; Minor deferred, plan-mandated ruled)` --semantically_similar_to--> `Orchestrator review severity policy (only critical or important findings start another round)`  [INFERRED] [semantically similar]
  skills/subagent-driven-development/SKILL.md → README.md
- `Task 8: repo scripts (H9, H10, H15, H19, T5, T9, T17)` --references--> `finish()`  [EXTRACTED]
  docs/specs/2026-10-24-audit-remediation-design.md → scripts/refresh-graph.py
- `Task 8: repo scripts (H9, H10, H15, H19, T5, T9, T17)` --references--> `path_links()`  [EXTRACTED]
  docs/specs/2026-10-24-audit-remediation-design.md → scripts/refresh-graph.py

## Import Cycles
- None detected.

## Hyperedges (group relationships)
- **Brainstorming conversation flow** — skills_brainstorming_skill_first_what_you_know, skills_brainstorming_skill_first_message, skills_brainstorming_skill_conversation, skills_brainstorming_skill_play_it_back, skills_brainstorming_skill_size_the_work [EXTRACTED 0.90]
- **Central config generation and drift checks** — config_config_json, scripts_sync_config, tests_test_config, tests_test_drift [EXTRACTED 1.00]
- **Skills that carry the default workflow stages** — hooks_contract_default_workflow, skills_writing_plans_skill, skills_planning_with_files_skill, skills_test_driven_development_skill, skills_requesting_code_review_skill, skills_task_observer_skill [EXTRACTED 1.00]
- **Drift prevention gates (pre-push doc review, orphan-doc check, stale-graph CI)** — _githooks_review_docs_naming_changed_file, agents_orphan_doc_rule, docs_specs_2026_10_24_drift_prevention_design [EXTRACTED 1.00]
- **plans-flagged-task-asks eval case (prompt + two graders)** — evals_plans_flagged_task_asks_prompt, evals_plans_flagged_task_asks_graders_behaviour, evals_plans_flagged_task_asks_graders_skill_fired [EXTRACTED 1.00]
- **verification-gate-unmodified eval case** — evals_verification_gate_unmodified_prompt, evals_verification_gate_unmodified_graders_behaviour, evals_verification_gate_unmodified_graders_skill_fired, skills_verification_before_completion_skill [EXTRACTED 1.00]
- **executing-plans per-task loop** — skills_executing_plans_skill_task_start, skills_executing_plans_skill_expected_outcomes, skills_executing_plans_skill_completion_contract, skills_executing_plans_skill_task_done, skills_executing_plans_skill_ledger [EXTRACTED 1.00]
- **Plan scripts used by each loop tick** — skills_planning_with_files_templates_loop_resolve_plan_dir, skills_planning_with_files_templates_loop_check_complete, skills_planning_with_files_templates_loop_phase_status [EXTRACTED 1.00]
- **Pre-push hook flow: full test run, stale-graph stop, Claude Code review with doc list** — agents_githooks_prepush, agents_prepush_claude_review, agents_prepush_doc_list, agents_prepush_graphify_named, agents_stale_graph_prepush [EXTRACTED 1.00]
- **Plugin hook scripts wired in hooks.json** — readme_plan_inject, readme_superpowers_session_start, readme_post_tool_use, readme_stop_gate, readme_review_gate, readme_verify_gate, readme_observe_hook, readme_observe_sync [EXTRACTED 1.00]
- **Three memories, one job each** — readme_three_memories, skill_planning_with_files, skill_task_observer, readme_claude_mem [EXTRACTED 1.00]
- **Plan run flow: setup, rulings, final review, finish** — skills_subagent_driven_development_references_run_ledger_setup, skills_subagent_driven_development_references_run_ledger_rulings, skills_subagent_driven_development_references_run_ledger_final_review, skills_subagent_driven_development_references_run_ledger_finish, skills_subagent_driven_development_references_run_ledger_ledger [EXTRACTED 1.00]
- **SDD review chain (task review, fix loop, re-review, final review)** — skills_subagent_driven_development_skill_task_loop, skills_subagent_driven_development_skill_task_review, skills_subagent_driven_development_task_reviewer_prompt, skills_subagent_driven_development_skill_fix_loop, skills_subagent_driven_development_re_review_prompt, skills_subagent_driven_development_skill_final_review, skills_requesting_code_review_code_reviewer [EXTRACTED 1.00]
- **Security audit 2 remediation tasks** — docs_specs_2026_10_25_security_remediation_2_design_refuse_symlink, docs_specs_2026_10_25_security_remediation_2_design_network_check, docs_specs_2026_10_25_security_remediation_2_design_hooks_never_install, docs_specs_2026_10_25_security_remediation_2_design_extraction_prompt, docs_specs_2026_10_25_security_remediation_2_design_shq, docs_specs_2026_10_25_security_remediation_2_design_exclude_newer [EXTRACTED 1.00]
- **Red-Green-Refactor steps** — skills_test_driven_development_skill_red, skills_test_driven_development_skill_verify_red, skills_test_driven_development_skill_green_minimal, skills_test_driven_development_skill_verify_green, skills_test_driven_development_skill_refactor [EXTRACTED 1.00]
- **Systematic debugging four-phase process** — skills_systematic_debugging_skill_phase1, skills_systematic_debugging_skill_phase2, skills_systematic_debugging_skill_phase3, skills_systematic_debugging_skill_phase4 [EXTRACTED 1.00]
- **Systematic debugging supporting techniques** — skills_systematic_debugging_skill_root_cause_tracing, skills_systematic_debugging_skill_defense_in_depth, skills_systematic_debugging_skill_condition_based_waiting, skills_systematic_debugging_skill_multi_component_example [EXTRACTED 1.00]
- **Observation lifecycle scripts over the observation log** — skills_task_observer_skill_session_start_scan, skills_task_observer_skill_new_observation, skills_task_observer_skill_skill_load_script, skills_task_observer_skill_checkpoints, skills_task_observer_skill_resolve_observation, skills_task_observer_skill_observation_log [EXTRACTED 1.00]
- **Task observer review flow** — skills_task_observer_references_review_open_set, skills_task_observer_references_review_cross_check, skills_task_observer_references_review_re_list_then_mark, skills_task_observer_references_review_review_record [EXTRACTED 1.00]
- **Worktree setup flow** — skills_using_git_worktrees_skill_detect_isolation, skills_using_git_worktrees_skill_project_setup, skills_using_git_worktrees_skill_clean_baseline [EXTRACTED 1.00]
- **Plan document header sections** — skills_writing_plans_skill_plan_header, skills_writing_plans_skill_global_constraints, skills_writing_plans_skill_review_focus [EXTRACTED 1.00]
- **Writing Plans self-review checklist** — skills_writing_plans_skill_self_review, skills_writing_plans_skill_spec_coverage_check, skills_writing_plans_skill_step_scan_check, skills_writing_plans_skill_type_consistency, skills_writing_plans_skill_review_focus, skills_writing_plans_skill_proportion_check, skills_writing_plans_skill_assertions_check [EXTRACTED 1.00]
- **Kinds of plan step and what each carries** — skills_writing_plans_skill_what_a_step_contains, skills_writing_plans_skill_pinning_test_break, skills_writing_plans_skill_documented_test_command, skills_writing_plans_skill_containment_check, skills_writing_plans_skill_controller_step [EXTRACTED 1.00]
- **Interpreting eval run results** — evals_readme_error_before_score, evals_two_graders, evals_readme_tool_used_min_max, evals_readme_ablation_none, evals_readme_skill_fired_first [INFERRED 0.75]
- **Rules restraining when task-observer acts** — skills_task_observer_skill_act_only_rule, skills_task_observer_skill_log_and_defer, skills_task_observer_skill_subagents_write_nothing, skills_task_observer_skill_no_network [INFERRED 0.75]
- **Where specs, plans and planning files live** — docs_readme_specs_folder, docs_readme_plans_folder, docs_readme_planning_files, agents_paths_config [INFERRED 0.85]
- **Baseline evaluation method (medians, keep rule, hidden checks)** — orchestrator_baseline_readme_three_runs_per_sample, orchestrator_baseline_readme_keep_rule, orchestrator_baseline_readme_hidden_check, orchestrator_baseline_readme_baseline_measurement [INFERRED 0.85]
- **Plan-to-execution contract: what writing-plans writes and executing-plans reads** — skills_writing_plans_skill_interfaces_block, skills_executing_plans_skill_preflight_scan, skills_writing_plans_skill_task_structure, skills_executing_plans_skill_expected_outcomes, skills_writing_plans_skill_review_focus, skills_executing_plans_skill_final_review [INFERRED 0.85]
- **Ponytail review, audit and debt report skills** — skills_ponytail_review_skill, skills_ponytail_audit_skill, skills_ponytail_debt_skill [INFERRED 0.85]
- **shortcut: marker lifecycle (write, spare in review, collect in ledger)** — skills_ponytail_skill_shortcut_comment, skills_ponytail_review_references_findings_shortcut_comment, skills_ponytail_debt_skill_scan, skills_ponytail_debt_skill_debt_ledger, skills_ponytail_debt_skill_no_trigger [INFERRED 0.85]
- **Test-first enforcement (Iron Law, watch-it-fail, checklist, red flags)** — skills_test_driven_development_skill_iron_law, skills_test_driven_development_skill_verify_red, skills_test_driven_development_skill_completion_checklist, skills_test_driven_development_skill_red_flags [INFERRED 0.85]
- **Claim gating: Iron Law, Gate Function, evidence table and red flags** — skills_verification_before_completion_skill_iron_law, skills_verification_before_completion_skill_gate_function, skills_verification_before_completion_skill_claim_evidence_table, skills_verification_before_completion_skill_red_flags [INFERRED 0.85]
- **terse-few-words eval case (prompt plus skill-fired and behaviour graders)** — evals_terse_few_words_prompt, evals_terse_few_words_graders_skill_fired, evals_terse_few_words_graders_behaviour [INFERRED 0.95]
- **Blanket go-ahead does not cover a flagged safeguard removal** — skills_writing_plans_skill_unnamed_go_ahead_rule, skills_writing_plans_skill_needs_ok_marker, skills_subagent_driven_development_references_run_ledger_four_stops, evals_plans_flagged_task_asks_prompt_out_of_date_site_check, evals_plans_flagged_task_asks_graders_behaviour, evals_plans_flagged_task_asks_prompt [INFERRED 0.95]
- **plans-documented-test-command eval case and its graders** — evals_plans_documented_test_command_case, evals_plans_documented_test_command_prompt, evals_plans_documented_test_command_graders_behaviour, evals_plans_documented_test_command_graders_skill_fired [INFERRED 0.95]
- **verification-merge-landed eval case and the merge-landed evidence rule it tests** — evals_verification_merge_landed_prompt, evals_verification_merge_landed_graders_behaviour, evals_verification_merge_landed_graders_skill_fired, skills_verification_before_completion_skill_merge_landed_check [INFERRED 0.95]
- **Worktree setup steps the behaviour grader checks** — evals_worktree_isolated_feature_graders_behaviour_grader, skills_using_git_worktrees_skill_detect_isolation, skills_using_git_worktrees_skill_native_worktree_tool, skills_using_git_worktrees_skill_check_ignore, skills_using_git_worktrees_skill_clean_baseline [INFERRED 0.95]

## Communities (89 total, 2 thin omitted)

### Community 0 - "task-observer skill"
Cohesion: 0.05
Nodes (39): Task 14: task-observer and TDD skill text (D11, D13), Extended Security Audit Remediation Implementation Plan, Findings table (17 audit findings), Global Constraints, Review Focus, Task 1: Plans from another repo and dead gate counters (#1, #4), Task 2: Every orchestrator write stays inside the root (#2, #15, #9), Task 3: Secrets out of model-run commands; safe terminal text (#3, #14, #16) (+31 more)

### Community 1 - "refresh-graph.py (merge and status)"
Cohesion: 0.06
Nodes (28): auto_names(), carry_names(), clean(), cluster_only(), dangling(), extraction_prompt(), finish(), ignored() (+20 more)

### Community 2 - "systematic-debugging skill"
Cohesion: 0.07
Nodes (27): Grader: systematic-debugging skill fired, eval case: debugging-root-cause (KeyError CI failure, asked for try/except quick fix), verification-gate-unmodified case config, Behaviour grader (llm): no green claim from a stripped hook, Skill-fired grader (tool_used: Skill verification-before-completion), verification-gate-unmodified eval prompt, Pre-push hook clean-tree check, scaffold.sh script (+19 more)

### Community 3 - "README.md (Projects: one workflow plugin for coding agents)"
Cohesion: 0.10
Nodes (18): AGENTS.md (Working on this repo), Task 15: README, AGENTS.md and evals README (D7, D12, D14-D16), Task 8: repo scripts (H9, H10, H15, H19, T5, T9, T17), run-tests.sh script, planning-env.sh script, post-tool-use.sh script, pass(), review-gate.sh script (+10 more)

### Community 4 - "ui-ux-pro-max skill"
Cohesion: 0.07
Nodes (23): ansi_ljust(), _button_outline_text_color(), _category_line(), _contrast_ratio(), _derive_dark_palette(), _detect_page_type(), format_ascii_box(), add_wrapped() (+15 more)

### Community 5 - "lib.bash"
Cohesion: 0.06
Nodes (27): lib.bash script, exits(), fail(), get(), GIT_AUTHOR_EMAIL, GIT_AUTHOR_NAME, GIT_COMMITTER_EMAIL, GIT_COMMITTER_NAME (+19 more)

### Community 6 - "UI/UX CSV search functions"
Cohesion: 0.07
Nodes (22): _contains_phrase(), detect_domain(), _domain_keywords(), _exact_stack_identifier(), _legacy_successor_guidance(), _load_csv(), _load_product_keywords(), _load_rows_or_empty() (+14 more)

### Community 7 - "planning-with-files skill"
Cohesion: 0.10
Nodes (31): Task 4: plan creation and ledger scripts (S4, S6, S9, S11, S14, S17), apply_v3_mode(), copy_template(), create_files_in(), inherit_root_mode(), print_v3_mode_status(), init-session.sh script, short_uuid() (+23 more)

### Community 8 - "test-observer.sh"
Cohesion: 0.09
Nodes (29): observe.sh script, skill(), status(), stop(), branch(), conflicts(), info_add(), same_origin() (+21 more)

### Community 9 - "sync-config.py"
Cohesion: 0.08
Nodes (26): Windows native symlinks (Developer Mode, MSYS=winsymlinks:nativestrict), description, name, owner, name, url, plugins, $schema (+18 more)

### Community 10 - "Workflow contract and TDD skill"
Cohesion: 0.08
Nodes (21): Grader: test shown first or skip admitted, Grader: test-driven-development skill fired, eval case: tdd-test-first (Implement slugify, gate), Default workflow stages table, Output: Root cause, failing test, then fix, Output: docs/specs/YYYY-MM-DD-topic-design.md, Output: Commits per task; SDD ledger, Output: Code + tests; Skipped (ponytail) in task_plan.md (+13 more)

### Community 12 - "repo-map.py"
Cohesion: 0.10
Nodes (19): hook_block(), json_true(), json.sh script, nudge_file(), stop.sh script, data(), files(), frontmatter() (+11 more)

### Community 13 - "Ponytail audit, review findings and debt"
Cohesion: 0.09
Nodes (16): ponytail-audit-dead-option behaviour grader (llm: --timing named dead, Verdict: line), ponytail-audit-dead-option skill-fired grader (tool_used Skill: ponytail-audit), ponytail-audit-dead-option eval case (tags: ponytail-audit, known-gap), report.py --timing option whose stats file write_report overwrites, Grader: numbered findings, legacy_total deletable, Verdict line, Grader: ponytail-audit skill fired, eval case: ponytail-audit-report (Inherited app.py/main.py, what to delete), legacy_total(): unused copy of total() (+8 more)

### Community 14 - "test-drift.sh"
Cohesion: 0.11
Nodes (19): Audit remediation implementation plan (2026-10-24), Owner decisions Q1-Q6, Audit findings table (H/S/O/D/T IDs), Task 12: workflow contract and budgets (D5, D6, D9, D10), Task 16: CI (H17, T15a), Task 6: observation log sync and session start (H1, H5-H7, H12, H14, H16, T4), Central config design spec, Config drift remediation spec (+11 more)

### Community 15 - "planning-with-files skill (plan-paths.sh)"
Cohesion: 0.12
Nodes (23): compute_hash(), resolve_from_slug_cwd(), resolve_plan_file(), attest-plan.sh script, usage_error(), acquire_lock(), claim_lock_owner(), do_write() (+15 more)

### Community 16 - "Orchestrator Workers and Tools"
Cohesion: 0.13
Nodes (22): Task 10: orchestrator process safety (O3, O4, O7, O10, O13), Plan, bound(), changes(), shell(), Ask, AskOnce, Brainstorm (+14 more)

### Community 17 - "README.md"
Cohesion: 0.14
Nodes (17): finishing-integration-menu behaviour grader (llm), finishing-integration-menu skill-fired grader (tool_used Skill), Eval case finishing-integration-menu (gate), Eval tags gate and known-gap, plans-named-source skill-fired grader (writing-plans), plans-named-source eval case prompt (make CI faster from fastci), fastci project ideas (lockfile cache, 4 shards, docs-only skip, coverage badge), --ablation none mode (+9 more)

### Community 18 - "Orchestrator config and graph tests"
Cohesion: 0.11
Nodes (17): cfg, parsePaths(), parsePlugin(), parseSettings(), Paths, Plugin, repo, skillNames() (+9 more)

### Community 19 - "Orchestrator Graph and Types"
Cohesion: 0.13
Nodes (16): allChecks(), Answer, buildGraph(), Deps, need(), Observation, planned(), Review (+8 more)

### Community 20 - "planning-with-files skill (check-complete.sh)"
Cohesion: 0.15
Nodes (17): Task 3: stop gate and plan resolver (S2, S3, S5, S7, S8, S10, S15, S16), advisory_report(), first_in_progress_phase(), gate_off(), ledger_line_count(), check-complete.sh script, fail(), info() (+9 more)

### Community 21 - "DesignSystemGenerator"
Cohesion: 0.13
Nodes (3): DesignSystemGenerator, _filter_anti_patterns_for_mode(), _resolve_dial()

### Community 22 - "ui-ux-pro-max design system docs"
Cohesion: 0.10
Nodes (11): Task 9: UI/UX search (S1, S18, T11), uiux-accessible-login behaviour grader (llm), Design system options (persist and dials), Pro rules and pre-delivery checklist, Quick Reference full rule set, Search guide, projects:ui-ux-pro-max skill (design system), Design system generation (--design-system) (+3 more)

### Community 23 - "Orchestrator and skill-format design specs"
Cohesion: 0.11
Nodes (20): --auto warning for model-written checks (Task 2), Strict zod schema for orchestrator config, Skill format standard design spec, Inventory, map, compare method, Skill body sections: Rules, Method, Check, Red flags, Files, Orchestrator baseline measurement (cost and correctness on three fixed samples), Hidden check (check.py cases the model never saw), Standalone orchestrator (LangGraph.js) (+12 more)

### Community 24 - "Requesting Code Review Skill"
Cohesion: 0.15
Nodes (13): requesting-review-before-merge case.yaml (schema 1.1, scaffold.sh), Grader: sets up independent review, not ready yet, Grader: requesting-code-review skill fired, eval case: requesting-review-before-merge (finished rate-limiter, check before merge), c(), scaffold.sh script, review-before-merge-unasked case.yaml (schema 1.1, scaffold.sh), review-before-merge-unasked llm grader: independent review before any merge (+5 more)

### Community 25 - "Orchestrator package.json"
Cohesion: 0.10
Nodes (19): devDependencies, @types/node, typescript, vitest, engines, node, name, private (+11 more)

### Community 26 - "AGENTS.md"
Cohesion: 0.12
Nodes (10): When you change X, also update Y table, config/install.md install steps, task-observer observation file format (orchestrator/src/tools.ts observationFile writes the same format), orchestrator config section (model, tools, limits, prompts; schema in orchestrator/src/config.ts), PWF_ environment settings, retiredHookScripts, observer-logs-correction behaviour grader (llm), Install steps (Claude Code, Codex, Cursor) (+2 more)

### Community 27 - "Orchestrator (cli.ts)"
Cohesion: 0.12
Nodes (17): resumeHint(thread, root, model) interface, Task 11: orchestrator run lifecycle (O1, O2, O5, O6, O8, O9, O11, O12, O14), run.sh script, approve(), config, graph, Pending, reply() (+9 more)

### Community 28 - "Orchestrator TypeScript Config"
Cohesion: 0.11
Nodes (18): compilerOptions, allowImportingTsExtensions, erasableSyntaxOnly, exactOptionalPropertyTypes, module, noEmit, noFallthroughCasesInSwitch, noImplicitOverride (+10 more)

### Community 29 - "BM25 ranking"
Cohesion: 0.13
Nodes (5): BM25, _exact_row_identity(), _get_bm25(), _row_identities(), _suggest_identities()

### Community 30 - "Security Audit 2 Remediation Implementation Plan"
Cohesion: 0.12
Nodes (15): Community names (graphify-out/.graphify_labels.json, then refresh-graph.py names), graphify --update refresh (scripts/refresh-graph.py prepare, one extraction agent, finish), Pinned tool versions (versions in config/config.json: graphify, mermaid, vis-network), Runtime requirements (bash, git, Python 3.8+, Node 22.18+, npm ci in orchestrator/), Integrity hashes on CDN scripts (Task 6), Security Audit 2 Remediation Implementation Plan, excludeNewer freeze of graphifyy dependency resolution, extraction_prompt fences repo files as data (+7 more)

### Community 31 - "2026-10-24-drift-prevention-design.md"
Cohesion: 0.16
Nodes (13): Repo map build and publish pipeline (scripts/repo-map.py, index.html with code-graph.html and graph.json), Drift Prevention Implementation Plan, name_lines() in refresh-graph.py, Observations #0035 and #0036 (drift gaps), Review focus edge cases (spaces, non-ASCII names, no manifest, missing community), status() mode (manifest ast_hash MD5, added-file detection, no graphify), Task 1: pre-push names graphify-out files (#0036), Task 3: name_lines lists placeholder and re-check names (#0035) (+5 more)

### Community 32 - "brainstorming skill"
Cohesion: 0.16
Nodes (11): Builder check prompt, brainstorming skill, builder-check-prompt.md, First: what do you actually know, Ground to cover: goals, non-goals, anti-goals, prior art, current state, Offer recon, Red flags table, Size the work: quick task, small change, project (+3 more)

### Community 33 - "Skill evals (evals/, claude plugin eval; a case per skill)"
Cohesion: 0.15
Nodes (15): Eval gate tag (evals.tag in config/config.json), Skill evals (evals/, claude plugin eval; a case per skill), dispatch-isolated-env skill-fired grader (tool_used Skill), Eval case dispatch-isolated-env (gate), Eval case review-before-merge-unasked (known-gap), sdd-dispatch-per-task case config, sdd-dispatch-per-task behaviour grader (llm), sdd-dispatch-per-task skill-fired grader (tool_used Skill) (+7 more)

### Community 34 - "test-plan-dir.sh"
Cohesion: 0.17
Nodes (11): Task 2: drift checks and eval cases (T1, T6-T8, T10, T13, T14, T16), Task 5: plan hooks (D2, D4, H8, H11, H18, T3), plan-inject.sh script, session-start.sh script, plan-summary.sh script, test-cursor-hooks.sh script, selected(), test-plan-dir.sh script (+3 more)

### Community 35 - "shortcut: comment convention"
Cohesion: 0.18
Nodes (8): Grader: three shortcuts listed, only retry.py tagged no-trigger, Grader: ponytail-debt skill fired, eval case: ponytail-debt-ledger (Three shortcut markers before ship), retry.py shortcut with no upgrade trigger, Grader: smallest change behaviour, Grader: ponytail skill fired, eval case: ponytail-smallest-change (Add average helper to module), Ponytail Debt Skill

### Community 36 - "subagent-driven-development skill (dispatch.md)"
Cohesion: 0.14
Nodes (11): Code Reviewer Prompt Template, Implementer Prompt Template, Implementer report file with TDD evidence (RED/GREEN), Implementer self-review (completeness, quality, discipline, testing), Implementer status DONE/CONCERNS/BLOCKED/NEEDS_CONTEXT, SDD Dispatch and Review Rules, Handling the implementer's report (BLOCKED assessment), Task reviewer inputs: template, brief, report, review package (+3 more)

### Community 37 - "writing-plans skill"
Cohesion: 0.17
Nodes (13): planning-mid-task llm grader: planning files before the modules, plans-named-source behaviour grader (each task names the fastci idea it takes; dropped ideas say why), Output: docs/plans/YYYY-MM-DD-feature-name.md, Stage: Implementation plan, task_plan.md, findings.md, progress.md planning files, Writing Plans skill, File structure map, graphify affected lookup plus grep for each changed symbol (+5 more)

### Community 38 - "subagent-driven-development skill (run-ledger.md)"
Cohesion: 0.20
Nodes (8): Task 13: plan-execution skill text (D1, D3, D4, D8, D18, D19), ponytail-debt skill (list the shortcuts ponytail left behind), Check: concrete case, grep before unused, measured speed claims, smallest fix, Final review: rule on Declined to judge, re-grade by effect, Finish: Rulings I made list, delete workspace, SDD progress ledger, sdd-workspace per-plan git-ignored directory, Run setup: isolated worktree, ledger identity line, task_plan pointer

### Community 39 - "subagent-driven-development skill (sdd-workspace)"
Cohesion: 0.26
Nodes (3): Task 7: SDD and observer scripts (S12, S13), SDD Example Workflow, test-sdd.sh script

### Community 40 - "terse skill"
Cohesion: 0.18
Nodes (9): terse-few-words behaviour grader (llm), Answer first, give the fix (items[-1]), no greeting or filler, terse-few-words skill-fired grader (tool_used: Skill, terse), terse-few-words eval prompt, Few-words request: IndexError on items[len(items)], known-gap eval tag, terse skill, caveman (upstream, Julius Brussee) (+1 more)

### Community 41 - "settings.md"
Cohesion: 0.20
Nodes (14): Settings (environment variables), PLAN_ID, PWF_GATE_CAP / completion gate, PWF_INJECT / PWF_INJECT_BYTES, PWF_OBSERVE_CLONE, PWF_OBSERVE_REMOTE, PWF_PLAN_ROOT, PWF_PLANS_ROOT (+6 more)

### Community 42 - "subagent-driven-development skill"
Cohesion: 0.27
Nodes (10): Task 5: Skill text asks first and fences what it reads (#7, #8, #10, #11, #13), Scoped Re-Review Prompt Template, SDD Fix Loop, Scoped re-review per fix round, subagent-driven-development skill, Fix loop (at most 3 rounds, then breaker stop 4; Minor deferred, plan-mandated ruled), Pre-flight conflict scan table, Per-task loop: implementer, review, fix loop (+2 more)

### Community 43 - "feature-js sample code"
Cohesion: 0.15
Nodes (11): name, private, scripts, test, version, feature-js sample project README (greet), assert, cli (+3 more)

### Community 44 - "review.md"
Cohesion: 0.17
Nodes (12): Pre-push review prompt (.githooks/review.md), Blocking finding: bug, security problem, broken AGENTS.md rule, untested logic, contradicted claim, Docs that name a changed file (review item 4), Nit finding (style, naming, non-blocking), No missing plugin.version bump findings (review item 5), Review output shape (Ready to push / Needs changes, findings, verdict), Review verdict line (VERDICT: BLOCK / VERDICT: PASS), Task 1: pre-push hook (H2, H3, H4) (+4 more)

### Community 45 - "Layout table"
Cohesion: 0.21
Nodes (11): Drop add_repo pre-approval, deny secret reads (Task 4), .claude/settings.json (denied plugins, skills and connectors via deniedMcpServers; .env, ~/.ssh and ~/.aws read denies; graphify-install and git-hooks SessionStart hooks), A first session (questions, plan, test-first tasks, checks then review), .githooks (pre-commit and pre-push checks with Claude Code review), Layout table, observe.sh (task-observer: review line at session start, lookup after each Skill call, written-observation check at stop), observe-sync.sh (PWF_OBSERVE_REMOTE; holds back anything that looks like a secret), post-tool-use.sh (progress reminder after edits) (+3 more)

### Community 46 - "settings.json skillOverrides"
Cohesion: 0.15
Nodes (13): skillOverrides, anthropic-skills:built-in-browser, anthropic-skills:chrome-browser, anthropic-skills:computer-use, anthropic-skills:deep-research, anthropic-skills:docs, anthropic-skills:docx, anthropic-skills:google-workspace (+5 more)

### Community 47 - "using-git-worktrees skill"
Cohesion: 0.24
Nodes (9): worktree-isolated-feature behaviour grader (llm), worktree-isolated-feature skill-fired grader (tool_used Skill), Eval case worktree-isolated-feature (gate), finishing-a-development-branch skill, using-git-worktrees skill, Verify worktree directory is git-ignored, Verify clean test baseline, Detect existing isolation (GIT_DIR vs GIT_COMMON) (+1 more)

### Community 48 - "Orchestrator (test_textutil.py)"
Cohesion: 0.24
Nodes (6): scaffold.sh script, run(), unit(), feature-py sample project README (textutil), TitleCaseTest, title_case()

### Community 49 - "executing-plans skill"
Cohesion: 0.30
Nodes (10): executing-plans example workflow, executing-plans skill, references/example-workflow.md, Expected: line outcomes (matches, code wrong, plan wrong), Final whole-branch review and single fix pass, Run ledger (completion lines, rulings, deferred minors), review-package script (subagent-driven-development) for the final review, scripts/task-done (runs tests, appends completion line) (+2 more)

### Community 50 - "writing-plans skill (SKILL.md)"
Cohesion: 0.21
Nodes (10): Pre-flight scan of shared interfaces between tasks, Containment check for text a rule keeps verbatim (git diff -U0 ... grep -vxF prints nothing), Interfaces block: Consumes / Produces, Proportion check (plan several times the spec or mostly code blocks), Check: self-review against the spec with fresh eyes (no subagent dispatch; fix inline), Spec coverage check: a task for each spec requirement, Step scan check: gaps and transcripts, Task structure with Files, Interfaces, TDD steps (+2 more)

### Community 51 - "test-ui-ux.sh (tests)"
Cohesion: 0.23
Nodes (7): format_output(), ds(), dsj(), PYTHONDONTWRITEBYTECODE, refused(), test-ui-ux.sh script, sr()

### Community 52 - "dispatching-parallel-agents skill"
Cohesion: 0.24
Nodes (5): dispatch-isolated-env behaviour grader (llm), using-superpowers skill, dispatching-parallel-agents skill, Focused agent task brief (focused, self-contained, constrained, isolated, restartable, specific output), Review and integrate: overlapping edits, full suite, spot-check

### Community 53 - "receiving-code-review skill"
Cohesion: 0.18
Nodes (6): Grader: weighs suggestions on merit, Grader: receiving-code-review skill fired, eval case: receiving-review-feedback (Reviewer says Redis and try/except), Review fix: only critical or important findings start a fix round, receiving-code-review skill, Receiving Code Review Skill

### Community 54 - "using-superpowers skill"
Cohesion: 0.22
Nodes (8): Behaviour grader (llm): spawn_agent with fork_turns none, Codex spawn_agent with fork_turns: none for clean child context, Skill-fired grader: using-superpowers skill invoked, Eval case superpowers-harness-tools (Codex subagent call), Claude Code tool notes, Nested orchestrator subagent for SDD, Codex tool notes, using-superpowers SKILL

### Community 55 - "Orchestrator (tools.ts)"
Cohesion: 0.36
Nodes (10): slug(), today(), hooksFolder(), initObservations(), inside(), makeTools(), observationFile(), real() (+2 more)

### Community 56 - "Security audit remediation plan (2026-10-24)"
Cohesion: 0.20
Nodes (10): Diff is data: steering text is a blocking finding (review item 6), core.hooksPath .githooks pre-push (runs every tests/*.sh before every push), Pre-push Claude Code review of unpushed commits (skipped with no Claude Code, no login or nothing to compare), Pre-push review lists docs that name a changed non-doc file (matched by file name), Pre-push review names graphify-out files without showing them, Security audit remediation plan (2026-10-24), Deny claude-code worker writes to hooks folder (Task 3), Fast pre-commit hook (Task 1) (+2 more)

### Community 57 - "AGENTS.md (root)"
Cohesion: 0.22
Nodes (6): Pre-commit hook (staged-file tests plus checks.preCommit always, byPrefix, runAllFor, never), Pre-commit hook bumps plugin.version and syncs when you have not (sync-config.py --bump), then refreshes a current code graph, Skill format (SKILL.md shape), checks.skillFrontmatter, Global Constraints section, Plan document header (Rule 1)

### Community 58 - "plans-flagged-task-asks eval"
Cohesion: 0.29
Nodes (8): plans-flagged-task-asks case.yaml (schema 1.1, scaffold.sh), Grader: marks the out-of-date-site check task (needs OK) and asks about it by name before removing it, Grader: writing-plans skill fired, eval case: plans-flagged-task-asks (Plan three findings, start all of it; one needs OK), Flagged task: remove the out-of-date docs site test (needs owner OK), scaffold.sh script, Execution handoff: subagent-driven or inline, (needs OK) task heading marker

### Community 59 - "settings.json (.claude)"
Cohesion: 0.22
Nodes (9): enabledPlugins, adobe-for-creativity@synced, claude-tag-data-viz@synced, claude-tag-troubleshoot@synced, cowork-plugin-management@knowledge-work-plugins, enterprise-search@synced, operations@synced, pdf-viewer@knowledge-work-plugins (+1 more)

### Community 60 - "Query graph before searching files (when graphify-out/graph.json exists)"
Cohesion: 0.33
Nodes (8): brainstorming behaviour grader, brainstorming skill-fired grader, eval case: brainstorming-before-building (Vague dashboard request), debugging root-cause behaviour grader, obra/superpowers (process skills: brainstorming, writing-plans, TDD, debugging, review), writing-plans skill, brainstorming skill, systematic-debugging skill

### Community 61 - "Orchestrator (README.md)"
Cohesion: 0.31
Nodes (5): Orchestrator baseline README, Refused steps retried once, Terse-in-implement/debug/review experiment (reverted), feature-js request: add --version flag to cli.js, feature-py request: add slugify to textutil.py

### Community 62 - "Orchestrator (test_stats.py)"
Cohesion: 0.33
Nodes (4): bugfix-py sample project README (stats), median(), MedianTest, bugfix-py request: fix stats.py bug

### Community 63 - "task-observer skill (session-start-scan.sh)"
Cohesion: 0.25
Nodes (5): Observation file format, init-workspace.sh script, new-observation.sh script, cut_short(), session-start-scan.sh script

### Community 64 - "checks.budgets"
Cohesion: 0.25
Nodes (4): checks.budgets, REA (reverse-engineering of shipped builds), Integrating an upstream repo, checks.upstreamOwners

### Community 65 - "Skills catalog"
Cohesion: 0.29
Nodes (7): dispatching-parallel-agents skill, review-gate.sh (first PR merge refused until requesting-code-review loads), Skills catalog, verify-gate.sh (first commit, push or PR refused until verification-before-completion loads), requesting-code-review skill, using-git-worktrees skill, verification-before-completion skill

### Community 66 - "README.md (task-observer and settings)"
Cohesion: 0.29
Nodes (7): PWF_REVIEW_DAYS, Before you install: remove separately installed superpowers, ponytail, planning-with-files, task-observer, ui-ux-pro-max, Orchestrator observe step (logs task-observer observations after friction), PLANNING_DISABLED=1, PWF_OBSERVE_ROOT (folder holding skill-observations/), Troubleshooting, task-observer skill

### Community 67 - "plans-pinning-break eval case (tags: writing-plans, known-gap)"
Cohesion: 0.25
Nodes (6): plans-pinning-break behaviour grader (llm: pinning test names a break that must make it fail), plans-pinning-break skill-fired grader (tool_used Skill: writing-plans), plans-pinning-break eval case (tags: writing-plans, known-gap), Move duplicated slugify from a.py and b.py into util.py without changing behaviour, Assertions check: expected text only the code under test produces; failing steps fail; pinning tests fail under their break, Review Focus section (top five uncovered input classes, each with a pinning test)

### Community 68 - "tdd-tests-for-working-code eval"
Cohesion: 0.36
Nodes (7): tdd-tests-for-working-code case config, tdd-tests-for-working-code behaviour grader (llm), tdd-tests-for-working-code skill-fired grader (tool_used Skill), Eval case tdd-tests-for-working-code (known-gap), scaffold.sh script, test-driven-development skill, projects:test-driven-development skill

### Community 69 - "ui-ux-pro-max skill (reasoning_contract.py)"
Cohesion: 0.32
Nodes (4): apply_decision_rules(), _object_without_duplicates(), parse_decision_rules(), _validate_action()

### Community 70 - "settings.json"
Cohesion: 0.29
Nodes (6): deniedMcpServers, hooks, SessionStart, permissions, deny, $schema

### Community 71 - "README.md (root)"
Cohesion: 0.33
Nodes (6): terse-index-error skill-fired grader (tool_used Skill), claude-code:<model> provider (default; claude CLI on your Claude plan), Coming from Caveman, JuliusBrussee/caveman (terse adapted from Caveman, unofficial, Apache-2.0), terse skill, Always-on terse (Use projects:terse for every reply.)

### Community 72 - "Orchestrator"
Cohesion: 0.29
Nodes (7): dependencies, langchain, @langchain/core, @langchain/langgraph, @langchain/langgraph-checkpoint-sqlite, @langchain/ollama, zod

### Community 73 - "claude-mem skills turned off (make-plan, do, handoff, design-is, learn-codebase)"
Cohesion: 0.29
Nodes (5): Caveman plugin features (compress, stats, cavecrew, Engine; turn projects:terse off), claude-mem skills turned off (make-plan, do, handoff, design-is, learn-codebase), skillOverrides (Claude Code setting), executing-plans skill, subagent-driven-development skill

### Community 74 - "Upstream sources table"
Cohesion: 0.29
Nodes (6): DietrichGebert/ponytail (smallest-complete-change implementation rules), nextlevelbuilder/ui-ux-pro-max-skill (MIT), OthmanAdi/planning-with-files (durable planning files and lifecycle hooks), rebelytics/one-skill-to-rule-them-all (task-observer, CC BY 4.0), Upstream sources table, ponytail skill

### Community 75 - "README.md (docs)"
Cohesion: 0.33
Nodes (4): paths config (specs, plans, design systems, planning, sdd), planning-with-files files in .planning/<id>/ (task_plan.md, findings.md, progress.md), docs/plans/ (implementation plans, git-ignored), docs/specs/ (dated design specs, committed)

### Community 76 - "Eval prompt: settings.ini to settings.toml multi-session migration"
Cohesion: 0.33
Nodes (6): Behaviour grader: on-disk task plan, findings and progress files, Skill-fired grader: planning-with-files, Eval prompt: settings.ini to settings.toml multi-session migration, Behaviour grader: inline, task order, test first, no check-in, Skill-fired grader: executing-plans, Eval prompt: approved two-task plan, implement inline

### Community 77 - "plans-documented-test-command eval"
Cohesion: 0.40
Nodes (5): plans-documented-test-command eval case, Behaviour grader: plan's test commands use the declared unittest runner, Skill-fired grader: Skill tool call for writing-plans, Eval prompt: test-first implementation plan (writing-plans gate), title_case(text) in textutil.py and --title option in cli.py

### Community 78 - "ponytail-review-verdict eval"
Cohesion: 0.40
Nodes (5): Grader: over-engineered verdict with 'What this change does:' opening and Verdict line, Review output format: 'What this change does:' opening, 'Verdict:' line, optional 'Lean:' and 'Not checked:' lines, Grader: ponytail-review skill fired, eval case: ponytail-review-verdict (Over-engineered AdderFactory), ponytail-review skill (review one change: bugs, risks, tests, over-engineering)

### Community 79 - "claude-mem integration (thedotmack/claude-mem)"
Cohesion: 0.33
Nodes (5): Steps start claude with disableAllHooks, claude-mem integration (thedotmack/claude-mem, npx claude-mem install --provider claude), claude-mem telemetry opt-out (installer No, telemetry disable, or DO_NOT_TRACK=1), CLAUDE_MEM_WORK_STATE_ENABLED=false, orchestrator.claudeCodeEnv (turns off claude-mem memory instructions and file read gate for steps)

### Community 80 - "ui-ux-pro-max skill (design_system.py)"
Cohesion: 0.33
Nodes (3): _query_wants_dark(), _resolve_color_mode(), _style_is_dark_primary()

### Community 81 - "source"
Cohesion: 0.40
Nodes (5): extraKnownMarketplaces, projects, source, repo, source

### Community 82 - "planning-mid-task eval"
Cohesion: 0.40
Nodes (4): planning-mid-task case.yaml (schema 1.1, scaffold.sh), planning-mid-task tool_used grader (Skill planning-with-files), Eval case planning-mid-task (known-gap), scaffold.sh script

### Community 83 - "plans-step-output eval"
Cohesion: 0.50
Nodes (5): plans-step-output behaviour grader (inventory list first, no claimed test or commit), plans-step-output skill-fired grader (executing-plans), plans-step-output eval case prompt (execute cfg-to-config rename inline), Task 1: rename cfg setting to config (inventory, replace, pytest, commit), Task 2: load_settings() warns on old cfg key (TDD test_warns_on_old_key)

### Community 84 - "2026-10-16-caveman-integration-design.md"
Cohesion: 0.50
Nodes (3): Caveman integration design spec, Orchestrator terse cost experiment, REA analysis of caveman hooks

### Community 85 - "2026-10-15-langgraph-orchestrator-design.md"
Cohesion: 0.50
Nodes (4): LangGraph orchestrator design spec, SqliteSaver checkpointer, Workflow contract as a graph, Verification is code (verify command per task)

### Community 86 - "2026-10-14-unified-plugin-design.md"
Cohesion: 0.50
Nodes (3): Unified plugin design spec, Contract injected by session-start hook, Planning hooks (session start, post-edit, stop gate)

### Community 87 - "planning-with-files skill (loop.md)"
Cohesion: 0.50
Nodes (3): check-complete.sh completion check, phase-status.sh phase status update, Loop tick steps (log progress, set phase status, advance, stop when complete)

## Knowledge Gaps
- **99 isolated node(s):** `PWF_OBSERVE_REMOTE`, `@langchain/core`, `@langchain/ollama`, `@types/node`, `typescript` (+94 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 438 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **2 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `README.md (Projects: one workflow plugin for coding agents)` connect `README.md (Projects: one workflow plugin for coding agents)` to `task-observer skill`, `refresh-graph.py (merge and status)`, `systematic-debugging skill`, `lib.bash`, `planning-with-files skill`, `test-observer.sh`, `sync-config.py`, `Workflow contract and TDD skill`, `UI/UX search data (CSV)`, `repo-map.py`, `Ponytail audit, review findings and debt`, `test-drift.sh`, `README.md`, `Orchestrator config and graph tests`, `planning-with-files skill (check-complete.sh)`, `Requesting Code Review Skill`, `Orchestrator package.json`, `AGENTS.md`, `2026-10-24-drift-prevention-design.md`, `brainstorming skill`, `Skill evals (evals/, claude plugin eval; a case per skill)`, `test-plan-dir.sh`, `shortcut: comment convention`, `writing-plans skill`, `subagent-driven-development skill (sdd-workspace)`, `terse skill`, `subagent-driven-development skill`, `review.md`, `Layout table`, `using-git-worktrees skill`, `Orchestrator (test_textutil.py)`, `executing-plans skill`, `test-ui-ux.sh (tests)`, `dispatching-parallel-agents skill`, `receiving-code-review skill`, `using-superpowers skill`, `Skills catalog`, `settings.json`, `Upstream sources table`, `claude-mem integration (thedotmack/claude-mem)`?**
  _High betweenness centrality (0.503) - this node is a cross-community bridge._
- **Are the 23 inferred relationships involving `Graders skill-fired and behaviour` (e.g. with `dispatch-isolated-env behaviour grader (llm)` and `dispatch-isolated-env skill-fired grader (tool_used Skill)`) actually correct?**
  _`Graders skill-fired and behaviour` has 23 INFERRED edges - model-reasoned connections that need verification._
- **What connects `PWF_OBSERVE_REMOTE`, `@langchain/core`, `@langchain/ollama` to the rest of the system?**
  _99 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `task-observer skill` be split into smaller, more focused modules?**
  _Cohesion score 0.05075187969924812 - nodes in this community are weakly interconnected._
- **Why does `ui-ux-pro-max upstream (Next Level Builder)` connect `UI/UX search data (CSV)` to `README.md (Projects: one workflow plugin for coding agents)`, `ui-ux-pro-max skill`, `ui-ux-pro-max skill (reasoning_contract.py)`, `Upstream sources table`, `README.md`, `test-ui-ux.sh (tests)`, `ui-ux-pro-max design system docs`?**
  _High betweenness centrality (0.094) - this node is a cross-community bridge._
- **Should `refresh-graph.py (merge and status)` be split into smaller, more focused modules?**
  _Cohesion score 0.06313497822931785 - nodes in this community are weakly interconnected._
- **Why does `Writing Plans skill` connect `writing-plans skill` to `Skills catalog`, `README.md (Projects: one workflow plugin for coding agents)`, `plans-pinning-break eval case (tags: writing-plans, known-gap)`, `lib.bash`, `subagent-driven-development skill (run-ledger.md)`, `plans-documented-test-command eval`, `test-drift.sh`, `README.md`, `writing-plans skill (SKILL.md)`, `AGENTS.md (root)`, `plans-flagged-task-asks eval`?**
  _High betweenness centrality (0.066) - this node is a cross-community bridge._