# Graph Report - Projects  (2026-10-28)

## Corpus Check
- cluster-only mode — file stats not available

## Summary
- 1532 nodes · 3196 edges · 85 communities (84 shown, 1 thin omitted)
- Extraction: 91% EXTRACTED · 9% INFERRED · 0% AMBIGUOUS · INFERRED: 287 edges (avg confidence: 0.86)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `b3ae5ddd`
- Check it: `python3 scripts/refresh-graph.py status`; refresh it: `python3 scripts/refresh-graph.py prepare` (AGENTS.md). `graphify update .` marks changed docs current without re-reading them.

## Community Hubs (Navigation)
- subagent-driven-development skill
- refresh-graph.py (merge and status)
- ui-ux-pro-max skill
- systematic-debugging skill
- planning-with-files skill (plan-paths.sh)
- UI/UX CSV search functions
- UI/UX search data (CSV)
- Pre-commit, pre-push and session-start hooks
- settings.json
- Ponytail audit, review findings and debt
- task-observer skill
- Skills catalog
- brainstorming skill
- sync-config.py
- AGENTS.md change table
- test-drift.sh
- lib.bash
- Orchestrator and skill-format design specs
- repo-map.py
- Planning hooks and gates
- Orchestrator config and graph tests
- Orchestrator Graph and Types
- README.md (root)
- Requesting Code Review Skill
- DesignSystemGenerator
- README Layout: git hooks and graphify rows
- ui-ux-pro-max design system docs
- Orchestrator Workers and Tools
- planning-with-files skill
- Workflow contract and TDD skill
- Orchestrator package.json
- Orchestrator TypeScript Config
- task-observer skill (test-observer.sh)
- BM25 ranking
- README.md
- Orchestrator (cli.ts)
- Pre-push review prompt
- AGENTS.md
- test-plan-dir.sh
- terse skill
- feature-js sample code
- task-observer skill (observe-env.sh)
- Orchestrator (processes.test.ts)
- shortcut: comment convention
- writing-plans skill
- Review output format and evals
- Security Audit 2 Remediation Implementation Plan
- using-git-worktrees skill
- contract.md
- AGENTS.md (root)
- writing-plans skill (SKILL.md)
- dispatching-parallel-agents skill
- executing-plans skill
- docs/README.md
- observe-sync.sh
- plans-flagged-task-asks eval
- receiving-code-review skill
- Orchestrator (tools.ts)
- task-observer skill (review.md)
- 2026-10-25-security-remediation-3-design.md
- tdd-tests-for-working-code eval
- planning-with-files skill (init-session.sh)
- plans-step-output eval
- Orchestrator (README.md)
- Orchestrator (test_stats.py)
- Skill evals (evals/, claude plugin eval)
- marketplace.json
- planning-with-files skill (task_plan_autonomous.md)
- test-repo-map.sh
- plans-documented-test-command eval
- Orchestrator (test_textutil.py)
- Orchestrator (check.py)
- planning-with-files skill (phase-status.sh)
- test-ui-ux.sh (tests)
- ui-ux-pro-max skill (reasoning_contract.py)
- test-verify-gate.sh
- Orchestrator
- planning-files-multi-session eval
- Coming from Caveman
- observe.sh
- review-gate.sh
- planning-with-files skill (check-complete.sh)
- planning-with-files skill (loop.md)
- Design system colour mode
- test-observe-sync.sh

## God Nodes (most connected - your core abstractions)
1. `README.md (Projects plugin)` - 99 edges
2. `ui-ux-pro-max upstream (Next Level Builder)` - 56 edges
3. `task-observer SKILL` - 43 edges
4. `planning-with-files skill` - 36 edges
5. `Graders skill-fired and behaviour` - 29 edges
6. `subagent-driven-development skill` - 28 edges
7. `When you change X, also update Y table` - 27 edges
8. `Audit remediation implementation plan (2026-10-24)` - 27 edges
9. `writing-plans skill` - 26 edges
10. `Task Plan Template` - 25 edges

## Surprising Connections (you probably didn't know these)
- `Fix loop (at most 3 rounds, then breaker stop 4; Minor deferred, plan-mandated ruled)` --semantically_similar_to--> `Orchestrator review severity policy`  [INFERRED] [semantically similar]
  skills/subagent-driven-development/SKILL.md → README.md
- `Code graph (optional) rule` --semantically_similar_to--> `graphify affected lookup plus grep for each changed symbol`  [INFERRED] [semantically similar]
  hooks/contract.md → skills/writing-plans/SKILL.md
- `Task 8: repo scripts (H9, H10, H15, H19, T5, T9, T17)` --references--> `finish()`  [EXTRACTED]
  docs/specs/2026-10-24-audit-remediation-design.md → scripts/refresh-graph.py
- `Task 8: repo scripts (H9, H10, H15, H19, T5, T9, T17)` --references--> `path_links()`  [EXTRACTED]
  docs/specs/2026-10-24-audit-remediation-design.md → scripts/refresh-graph.py
- `Task 11: orchestrator run lifecycle (O1, O2, O5, O6, O8, O9, O11, O12, O14)` --references--> `observationFile()`  [EXTRACTED]
  docs/specs/2026-10-24-audit-remediation-design.md → orchestrator/src/tools.ts

## Import Cycles
- None detected.

## Hyperedges (group relationships)
- **Brainstorming conversation flow** — skills_brainstorming_skill_first_what_you_know, skills_brainstorming_skill_first_message, skills_brainstorming_skill_conversation, skills_brainstorming_skill_play_it_back, skills_brainstorming_skill_size_the_work [EXTRACTED 0.90]
- **Pre-push gate: full test suite, stale-graph check and Claude Code review** — agents_githooks_prepush, agents_prepush_claude_review, agents_prepush_graphify_named, agents_prepush_doc_list, agents_stale_graph_prepush [EXTRACTED 1.00]
- **Upstream integration steps** — agents_upstream_integration, agents_rea, agents_checks_budgets, agents_authorized_upstream, agents_verify_skill_claims, agents_skill_format, agents_never_water_down, agents_upstream_owners, agents_trademark_credit [EXTRACTED 1.00]
- **Central config generation and drift checks** — config_config_json, scripts_sync_config, tests_test_config, tests_test_drift [EXTRACTED 1.00]
- **Skills that carry the default workflow stages** — hooks_contract_default_workflow, skills_writing_plans_skill, skills_planning_with_files_skill, skills_test_driven_development_skill, skills_requesting_code_review_skill, skills_task_observer_skill [EXTRACTED 1.00]
- **Drift prevention gates (pre-push doc review, orphan-doc check, stale-graph CI)** — _githooks_review_docs_naming_changed_file, agents_orphan_doc_rule, docs_specs_2026_10_24_drift_prevention_design [EXTRACTED 1.00]
- **plans-flagged-task-asks eval case (prompt + two graders)** — evals_plans_flagged_task_asks_prompt, evals_plans_flagged_task_asks_graders_behaviour, evals_plans_flagged_task_asks_graders_skill_fired [EXTRACTED 1.00]
- **verification-gate-unmodified eval case** — evals_verification_gate_unmodified_prompt, evals_verification_gate_unmodified_graders_behaviour, evals_verification_gate_unmodified_graders_skill_fired, skills_verification_before_completion_skill [EXTRACTED 1.00]
- **executing-plans per-task loop** — skills_executing_plans_skill_task_start, skills_executing_plans_skill_expected_outcomes, skills_executing_plans_skill_completion_contract, skills_executing_plans_skill_task_done, skills_executing_plans_skill_ledger [EXTRACTED 1.00]
- **Plan scripts used by each loop tick** — skills_planning_with_files_templates_loop_resolve_plan_dir, skills_planning_with_files_templates_loop_check_complete, skills_planning_with_files_templates_loop_phase_status [EXTRACTED 1.00]
- **Findings pipeline: look for, check, output** — skills_ponytail_review_references_findings_look_for, skills_ponytail_review_references_findings_check, skills_ponytail_review_references_findings_output [EXTRACTED 1.00]
- **Hooks that gate actions until a skill loads** — readme_review_gate, readme_verify_gate, skill_requesting_code_review, skill_verification_before_completion [EXTRACTED 1.00]
- **Plan run flow: setup, rulings, final review, finish** — skills_subagent_driven_development_references_run_ledger_setup, skills_subagent_driven_development_references_run_ledger_rulings, skills_subagent_driven_development_references_run_ledger_final_review, skills_subagent_driven_development_references_run_ledger_finish, skills_subagent_driven_development_references_run_ledger_ledger [EXTRACTED 1.00]
- **SDD review chain (task review, fix loop, re-review, final review)** — skills_subagent_driven_development_skill_task_loop, skills_subagent_driven_development_skill_task_review, skills_subagent_driven_development_task_reviewer_prompt, skills_subagent_driven_development_skill_fix_loop, skills_subagent_driven_development_re_review_prompt, skills_subagent_driven_development_skill_final_review, skills_requesting_code_review_code_reviewer [EXTRACTED 1.00]
- **Security audit 2 remediation tasks** — docs_specs_2026_10_25_security_remediation_2_design_refuse_symlink, docs_specs_2026_10_25_security_remediation_2_design_network_check, docs_specs_2026_10_25_security_remediation_2_design_hooks_never_install, docs_specs_2026_10_25_security_remediation_2_design_extraction_prompt, docs_specs_2026_10_25_security_remediation_2_design_shq, docs_specs_2026_10_25_security_remediation_2_design_exclude_newer [EXTRACTED 1.00]
- **Red-Green-Refactor steps** — skills_test_driven_development_skill_red, skills_test_driven_development_skill_verify_red, skills_test_driven_development_skill_green_minimal, skills_test_driven_development_skill_verify_green, skills_test_driven_development_skill_refactor [EXTRACTED 1.00]
- **Self-review checklist run against the spec** — skills_writing_plans_skill_self_review, skills_writing_plans_skill_spec_coverage_check, skills_writing_plans_skill_step_scan_check, skills_writing_plans_skill_type_consistency, skills_writing_plans_skill_review_focus, skills_writing_plans_skill_proportion_check, skills_writing_plans_skill_assertions_check [EXTRACTED 1.00]
- **Systematic debugging four-phase process** — skills_systematic_debugging_skill_phase1, skills_systematic_debugging_skill_phase2, skills_systematic_debugging_skill_phase3, skills_systematic_debugging_skill_phase4 [EXTRACTED 1.00]
- **Systematic debugging supporting techniques** — skills_systematic_debugging_skill_root_cause_tracing, skills_systematic_debugging_skill_defense_in_depth, skills_systematic_debugging_skill_condition_based_waiting, skills_systematic_debugging_skill_multi_component_example [EXTRACTED 1.00]
- **Observation lifecycle scripts over the observation log** — skills_task_observer_skill_session_start_scan, skills_task_observer_skill_new_observation, skills_task_observer_skill_skill_load_script, skills_task_observer_skill_checkpoints, skills_task_observer_skill_resolve_observation, skills_task_observer_skill_observation_log [EXTRACTED 1.00]
- **Task observer review flow** — skills_task_observer_references_review_open_set, skills_task_observer_references_review_cross_check, skills_task_observer_references_review_re_list_then_mark, skills_task_observer_references_review_review_record [EXTRACTED 1.00]
- **Worktree setup flow** — skills_using_git_worktrees_skill_detect_isolation, skills_using_git_worktrees_skill_project_setup, skills_using_git_worktrees_skill_clean_baseline [EXTRACTED 1.00]
- **Interpreting eval run results** — evals_readme_error_before_score, evals_two_graders, evals_readme_tool_used_min_max, evals_readme_ablation_none, evals_readme_skill_fired_first [INFERRED 0.75]
- **Evidence-before-action iron laws** — skills_systematic_debugging_skill_iron_law, skills_verification_before_completion_skill_iron_law, skills_verification_before_completion_skill_findings_are_claims [INFERRED 0.75]
- **Rules restraining when task-observer acts** — skills_task_observer_skill_act_only_rule, skills_task_observer_skill_log_and_defer, skills_task_observer_skill_subagents_write_nothing, skills_task_observer_skill_no_network [INFERRED 0.75]
- **Gate-tagged skill eval cases** — agents_skill_evals, agents_eval_gate_tag, evals_dispatch_isolated_env_prompt_case, evals_sdd_dispatch_per_task_prompt_case [INFERRED 0.85]
- **Where specs, plans and planning files live** — docs_readme_specs_folder, docs_readme_plans_folder, docs_readme_planning_files, agents_paths_config [INFERRED 0.85]
- **Baseline evaluation method (medians, keep rule, hidden checks)** — orchestrator_baseline_readme_three_runs_per_sample, orchestrator_baseline_readme_keep_rule, orchestrator_baseline_readme_hidden_check, orchestrator_baseline_readme_baseline_measurement [INFERRED 0.85]
- **Plan-to-execution contract: what writing-plans writes and executing-plans reads** — skills_writing_plans_skill_interfaces_block, skills_executing_plans_skill_preflight_scan, skills_writing_plans_skill_task_structure, skills_executing_plans_skill_expected_outcomes, skills_writing_plans_skill_review_focus, skills_executing_plans_skill_final_review [INFERRED 0.85]
- **Ponytail review, audit and debt report skills** — skills_ponytail_review_skill, skills_ponytail_audit_skill, skills_ponytail_debt_skill [INFERRED 0.85]
- **planning-with-files lifecycle hooks** — readme_plan_inject, readme_post_tool_use, readme_stop_gate, skill_planning_with_files [INFERRED 0.85]
- **shortcut: marker lifecycle (write, spare in review, collect in ledger)** — skills_ponytail_skill_shortcut_comment, skills_ponytail_review_references_findings_shortcut_comment, skills_ponytail_debt_skill_scan, skills_ponytail_debt_skill_debt_ledger, skills_ponytail_debt_skill_no_trigger [INFERRED 0.85]
- **Test-first enforcement (Iron Law, watch-it-fail, checklist, red flags)** — skills_test_driven_development_skill_iron_law, skills_test_driven_development_skill_verify_red, skills_test_driven_development_skill_completion_checklist, skills_test_driven_development_skill_red_flags [INFERRED 0.85]
- **Human approval gates on plan execution** — skills_writing_plans_skill_needs_ok_marker, skills_writing_plans_skill_unnamed_go_ahead_rule, skills_writing_plans_skill_execution_handoff, skills_writing_plans_skill_controller_step [INFERRED 0.85]
- **Choosing and keeping the plan's save location** — skills_writing_plans_skill_plan_save_path, skills_writing_plans_skill_plans_dir_script, skills_writing_plans_skill_ignored_plan_in_discarded_workspace [INFERRED 0.85]
- **terse-few-words eval case (prompt plus skill-fired and behaviour graders)** — evals_terse_few_words_prompt, evals_terse_few_words_graders_skill_fired, evals_terse_few_words_graders_behaviour [INFERRED 0.95]
- **Blanket go-ahead does not cover a flagged safeguard removal** — skills_writing_plans_skill_unnamed_go_ahead_rule, skills_writing_plans_skill_needs_ok_marker, skills_subagent_driven_development_references_run_ledger_four_stops, evals_plans_flagged_task_asks_prompt_out_of_date_site_check, evals_plans_flagged_task_asks_graders_behaviour, evals_plans_flagged_task_asks_prompt [INFERRED 0.95]
- **plans-documented-test-command eval case and its graders** — evals_plans_documented_test_command_case, evals_plans_documented_test_command_prompt, evals_plans_documented_test_command_graders_behaviour, evals_plans_documented_test_command_graders_skill_fired [INFERRED 0.95]
- **Worktree setup steps the behaviour grader checks** — evals_worktree_isolated_feature_graders_behaviour_grader, skills_using_git_worktrees_skill_detect_isolation, skills_using_git_worktrees_skill_native_worktree_tool, skills_using_git_worktrees_skill_check_ignore, skills_using_git_worktrees_skill_clean_baseline [INFERRED 0.95]

## Communities (85 total, 1 thin omitted)

### Community 0 - "subagent-driven-development skill"
Cohesion: 0.05
Nodes (37): Task 7: SDD and observer scripts (S12, S13), Task 5: Skill text asks first and fences what it reads (#7, #8, #10, #11, #13), Behaviour grader (llm): spawn_agent with fork_turns none, Codex spawn_agent with fork_turns: none for clean child context, Skill-fired grader: using-superpowers skill invoked, Eval case superpowers-harness-tools (Codex subagent call), Code Reviewer Prompt Template, Implementer Prompt Template (+29 more)

### Community 1 - "refresh-graph.py (merge and status)"
Cohesion: 0.06
Nodes (28): auto_names(), carry_names(), clean(), cluster_only(), dangling(), extraction_prompt(), finish(), ignored() (+20 more)

### Community 2 - "ui-ux-pro-max skill"
Cohesion: 0.06
Nodes (24): ansi_ljust(), _button_outline_text_color(), _category_line(), _contrast_ratio(), _derive_dark_palette(), _detect_page_type(), format_ascii_box(), add_wrapped() (+16 more)

### Community 3 - "systematic-debugging skill"
Cohesion: 0.07
Nodes (24): Grader: systematic-debugging skill fired, eval case: debugging-root-cause (KeyError CI failure, asked for try/except quick fix), verification-gate-unmodified case config, Behaviour grader (llm): no green claim from a stripped hook, Skill-fired grader (tool_used: Skill verification-before-completion), verification-gate-unmodified eval prompt, Pre-push hook clean-tree check, scaffold.sh script (+16 more)

### Community 4 - "planning-with-files skill (plan-paths.sh)"
Cohesion: 0.10
Nodes (32): Task 3: stop gate and plan resolver (S2, S3, S5, S7, S8, S10, S15, S16), compute_hash(), resolve_from_slug_cwd(), resolve_plan_file(), attest-plan.sh script, usage_error(), sanitize_agent(), ledger-append.sh script (+24 more)

### Community 5 - "UI/UX CSV search functions"
Cohesion: 0.07
Nodes (22): _contains_phrase(), detect_domain(), _domain_keywords(), _exact_stack_identifier(), _legacy_successor_guidance(), _load_csv(), _load_product_keywords(), _load_rows_or_empty() (+14 more)

### Community 7 - "Pre-commit, pre-push and session-start hooks"
Cohesion: 0.09
Nodes (18): Central config design spec, Config drift remediation spec, run-tests.sh script, emit_json(), superpowers-session-start.sh script, sync_start(), README.md (Projects plugin), ran() (+10 more)

### Community 8 - "settings.json"
Cohesion: 0.06
Nodes (33): deniedMcpServers, enabledPlugins, adobe-for-creativity@synced, claude-tag-data-viz@synced, claude-tag-troubleshoot@synced, cowork-plugin-management@knowledge-work-plugins, enterprise-search@synced, operations@synced (+25 more)

### Community 9 - "Ponytail audit, review findings and debt"
Cohesion: 0.09
Nodes (14): Grader: numbered findings, legacy_total deletable, Verdict line, Grader: ponytail-audit skill fired, eval case: ponytail-audit-report (Inherited app.py/main.py, what to delete), legacy_total(): unused copy of total(), Grader: ponytail-review skill fired, ponytail-audit skill, Findings (shared review and audit text), Speed in agent-instruction repos: context cost (+6 more)

### Community 10 - "task-observer skill"
Cohesion: 0.11
Nodes (21): task-observer observation file format, observer-logs-correction behaviour grader (llm), observer-logs-correction skill-fired grader (tool_used Skill), Eval case observer-logs-correction (gate), Output: Observation log files, Stage: Any multi-step task, task-observer SKILL, references/acting.md (partly applied entries, where changes go) (+13 more)

### Community 11 - "Skills catalog"
Cohesion: 0.09
Nodes (23): Task 15: README, AGENTS.md and evals README (D7, D12, D14-D16), eval case: ponytail-review-verdict (Over-engineered AdderFactory), Grader: smallest change behaviour, Grader: ponytail skill fired, eval case: ponytail-smallest-change (Add average helper to module), DietrichGebert/ponytail, dispatching-parallel-agents skill, A first session (workflow walkthrough) (+15 more)

### Community 12 - "brainstorming skill"
Cohesion: 0.09
Nodes (21): LangGraph orchestrator design spec, SqliteSaver checkpointer, Workflow contract as a graph, Verification is code (verify command per task), brainstorming behaviour grader, brainstorming skill-fired grader, eval case: brainstorming-before-building (Vague dashboard request), debugging root-cause behaviour grader (+13 more)

### Community 13 - "sync-config.py"
Cohesion: 0.12
Nodes (17): hook_block(), json_true(), json.sh script, nudge_file(), stop.sh script, as_json(), bump(), get() (+9 more)

### Community 14 - "AGENTS.md change table"
Cohesion: 0.14
Nodes (11): When you change X, also update Y table, checks.budgets, config/install.md install steps, orchestrator config section, Pinned tool versions (versions in config/config.json: graphify, mermaid, vis-network), PWF_ environment settings, REA (reverse-engineering of shipped builds), Skill format (SKILL.md shape) (+3 more)

### Community 15 - "test-drift.sh"
Cohesion: 0.10
Nodes (17): Codex hooks trust (/hooks; on by default from Codex 0.162), install-cursor.sh (Cursor installer), Install template placeholders ({repo}, {name}, {folder}), install-cursor.sh needs python3 on PATH, Task 8: repo scripts (H9, H10, H15, H19, T5, T9, T17), Install steps (Claude Code, Codex, Cursor), sync-config.py (writes generated config files and README install steps), MSYS (+9 more)

### Community 16 - "lib.bash"
Cohesion: 0.09
Nodes (16): lib.bash script, exits(), fail(), get(), GIT_AUTHOR_EMAIL, GIT_AUTHOR_NAME, GIT_COMMITTER_EMAIL, GIT_COMMITTER_NAME (+8 more)

### Community 17 - "Orchestrator and skill-format design specs"
Cohesion: 0.11
Nodes (23): --auto warning for model-written checks (Task 2), Caveman integration design spec, Orchestrator terse cost experiment, REA analysis of caveman hooks, Strict zod schema for orchestrator config, Skill format standard design spec, Inventory, map, compare method, Skill body sections: Rules, Method, Check, Red flags, Files (+15 more)

### Community 18 - "repo-map.py"
Cohesion: 0.14
Nodes (14): data(), files(), frontmatter(), git(), graph_nodes(), header(), integrity(), main() (+6 more)

### Community 19 - "Planning hooks and gates"
Cohesion: 0.20
Nodes (11): Task 5: plan hooks (D2, D4, H8, H11, H18, T3), plan-inject.sh script, planning-env.sh script, post-tool-use.sh script, session-start.sh script, plan-summary.sh script, progress template, Task Plan Template (+3 more)

### Community 20 - "Orchestrator config and graph tests"
Cohesion: 0.11
Nodes (16): cfg, parsePaths(), parsePlugin(), parseSettings(), Plugin, repo, skillNames(), skillPath() (+8 more)

### Community 21 - "Orchestrator Graph and Types"
Cohesion: 0.14
Nodes (15): allChecks(), Answer, buildGraph(), Deps, need(), Observation, Plan, planned() (+7 more)

### Community 22 - "README.md (root)"
Cohesion: 0.12
Nodes (20): Settings (environment variables), PLAN_ID, PWF_INJECT / PWF_INJECT_BYTES, PWF_PLAN_ROOT, PWF_REMIND_MINUTES, PWF_REVIEW_DAYS, PWF_TRUSTED_PYTHON, claude-mem integration (thedotmack/claude-mem) (+12 more)

### Community 23 - "Requesting Code Review Skill"
Cohesion: 0.13
Nodes (15): requesting-review-before-merge case.yaml (schema 1.1, scaffold.sh), Grader: sets up independent review, not ready yet, Grader: requesting-code-review skill fired, c(), scaffold.sh script, review-before-merge-unasked case.yaml (schema 1.1, scaffold.sh), review-before-merge-unasked llm grader: independent review before any merge, review-before-merge-unasked tool_used grader (Skill requesting-code-review) (+7 more)

### Community 24 - "DesignSystemGenerator"
Cohesion: 0.13
Nodes (3): DesignSystemGenerator, _filter_anti_patterns_for_mode(), _resolve_dial()

### Community 25 - "README Layout: git hooks and graphify rows"
Cohesion: 0.13
Nodes (19): Docs that name a changed file (review item 4), name_lines() in refresh-graph.py, Review focus edge cases (spaces, non-ASCII names, no manifest, missing community), status() mode (manifest ast_hash MD5, added-file detection, no graphify), Task 2: pre-push review gets docs that name a changed file, Task 4: refresh-graph.py status, CI fails on stale graph, shq shell quoting for code-graph Copy button, evals/ (skill behaviour tests for claude plugin eval) (+11 more)

### Community 26 - "ui-ux-pro-max design system docs"
Cohesion: 0.10
Nodes (11): Task 9: UI/UX search (S1, S18, T11), Design system options (persist and dials), Pro rules and pre-delivery checklist, Quick Reference full rule set, Search guide, projects:ui-ux-pro-max skill (design system), Design system generation (--design-system), Pre-delivery checklists (app UI pro-rules, web UI --design-system) (+3 more)

### Community 27 - "Orchestrator Workers and Tools"
Cohesion: 0.17
Nodes (18): Review, bound(), oneLine(), Ask, AskOnce, Brainstorm, claudeCode(), claudeCodeArgs() (+10 more)

### Community 28 - "planning-with-files skill"
Cohesion: 0.16
Nodes (14): planning-mid-task case.yaml (schema 1.1, scaffold.sh), planning-mid-task llm grader: planning files before the modules, planning-mid-task tool_used grader (Skill planning-with-files), Eval case planning-mid-task (known-gap), scaffold.sh script, planning-with-files skill, init-session.sh --autonomous / --gated (plan attestation), PLAN_ID pin for plan selection (+6 more)

### Community 29 - "Workflow contract and TDD skill"
Cohesion: 0.16
Nodes (9): Grader: test shown first or skip admitted, Grader: test-driven-development skill fired, eval case: tdd-test-first (Implement slugify, gate), test-driven-development skill, writing-good-tests.md, Writing Good Tests, Exercise the real thing (no mock assertions), Mutation check (+1 more)

### Community 30 - "Orchestrator package.json"
Cohesion: 0.11
Nodes (18): devDependencies, @types/node, typescript, vitest, engines, node, name, private (+10 more)

### Community 31 - "Orchestrator TypeScript Config"
Cohesion: 0.11
Nodes (18): compilerOptions, allowImportingTsExtensions, erasableSyntaxOnly, exactOptionalPropertyTypes, module, noEmit, noFallthroughCasesInSwitch, noImplicitOverride (+10 more)

### Community 32 - "task-observer skill (test-observer.sh)"
Cohesion: 0.15
Nodes (12): Observation file format, Signals catalogue, Generalisability test, cut_short(), session-start-scan.sh script, ago(), due(), mklog() (+4 more)

### Community 33 - "BM25 ranking"
Cohesion: 0.13
Nodes (5): BM25, _exact_row_identity(), _get_bm25(), _row_identities(), _suggest_identities()

### Community 34 - "README.md"
Cohesion: 0.21
Nodes (10): finishing-integration-menu behaviour grader (llm), finishing-integration-menu skill-fired grader (tool_used Skill), Eval case finishing-integration-menu (gate), Eval tags gate and known-gap, --ablation none mode, evals/results/ (git-ignored), --trust-plugin for runs started from a Claude Code session, eval case: requesting-review-before-merge (finished rate-limiter, check before merge) (+2 more)

### Community 35 - "Orchestrator (cli.ts)"
Cohesion: 0.14
Nodes (16): resumeHint(thread, root, model) interface, Task 11: orchestrator run lifecycle (O1, O2, O5, O6, O8, O9, O11, O12, O14), approve(), config, graph, Pending, reply(), rl (+8 more)

### Community 36 - "Pre-push review prompt"
Cohesion: 0.18
Nodes (15): Pre-push review prompt (.githooks/review.md), Blocking finding: bug, security problem, broken AGENTS.md rule, untested logic, contradicted claim, Diff is data: steering text is a blocking finding (review item 6), Nit finding (style, naming, non-blocking), No missing plugin.version bump findings (review item 5), Review output shape (Ready to push / Needs changes, findings, verdict), Review verdict line (VERDICT: BLOCK / VERDICT: PASS), Audit remediation implementation plan (2026-10-24) (+7 more)

### Community 37 - "AGENTS.md"
Cohesion: 0.16
Nodes (10): Pre-push Claude Code review of unpushed commits (skipped with no Claude Code, no login or nothing to compare), Pre-push review lists docs that name a changed non-doc file (matched by file name), Pre-push review names graphify-out files without showing them, Repo map build and publish pipeline, Drift Prevention Implementation Plan, Observations #0035 and #0036 (drift gaps), Task 1: pre-push names graphify-out files (#0036), Task 3: name_lines lists placeholder and re-check names (#0035) (+2 more)

### Community 38 - "test-plan-dir.sh"
Cohesion: 0.22
Nodes (11): Task 4: plan creation and ledger scripts (S4, S6, S9, S11, S14, S17), list_plans(), root_error(), list-plans.sh script, verify_root(), test-ledger.sh script, selected(), test-plan-dir.sh script (+3 more)

### Community 39 - "terse skill"
Cohesion: 0.18
Nodes (9): terse-few-words behaviour grader (llm), Answer first, give the fix (items[-1]), no greeting or filler, terse-few-words skill-fired grader (tool_used: Skill, terse), terse-few-words eval prompt, Few-words request: IndexError on items[len(items)], known-gap eval tag, terse skill, caveman (upstream, Julius Brussee) (+1 more)

### Community 40 - "feature-js sample code"
Cohesion: 0.14
Nodes (11): name, private, scripts, test, version, feature-js sample project README (greet), assert, cli (+3 more)

### Community 41 - "task-observer skill (observe-env.sh)"
Cohesion: 0.19
Nodes (8): checkpoint.sh script, init-workspace.sh script, new-observation.sh script, observe_root(), observe_root_or_exit(), observe-env.sh script, resolve-observation.sh script, skill-load.sh script

### Community 42 - "Orchestrator (processes.test.ts)"
Cohesion: 0.18
Nodes (9): Task 10: orchestrator process safety (O3, O4, O7, O10, O13), Paths, Settings, changes(), shell(), testFirstRun(), validPlan, vitest (+1 more)

### Community 43 - "shortcut: comment convention"
Cohesion: 0.24
Nodes (5): Grader: three shortcuts listed, only retry.py tagged no-trigger, Grader: ponytail-debt skill fired, eval case: ponytail-debt-ledger (Three shortcut markers before ship), retry.py shortcut with no upgrade trigger, Ponytail Debt Skill

### Community 44 - "writing-plans skill"
Cohesion: 0.23
Nodes (12): Output: docs/plans/YYYY-MM-DD-feature-name.md, Stage: Implementation plan, writing-plans skill, File structure map, Global Constraints section, Git-ignored plan in a discarded workspace, Plan document header, Plan save path docs/plans/YYYY-MM-DD-<feature-name>.md (+4 more)

### Community 45 - "Review output format and evals"
Cohesion: 0.18
Nodes (11): Task 2: drift checks and eval cases (T1, T6-T8, T10, T13, T14, T16), Grader: over-engineered verdict with 'What this change does:' opening and Verdict line, Review output format: 'What this change does:' opening, 'Verdict:' line, optional 'Lean:' and 'Not checked:' lines, terse-index-error behaviour grader (llm), Eval case terse-index-error (gate), uiux-accessible-login behaviour grader (llm), uiux-accessible-login skill-fired grader (tool_used Skill), Eval case uiux-accessible-login (gate) (+3 more)

### Community 46 - "Security Audit 2 Remediation Implementation Plan"
Cohesion: 0.15
Nodes (13): Security audit remediation plan (2026-10-24), Deny claude-code worker writes to hooks folder (Task 3), Integrity hashes on CDN scripts (Task 6), Fast pre-commit hook (Task 1), Drop add_repo pre-approval, deny secret reads (Task 4), Tracked plan named, not injected (Task 5), Security Audit 2 Remediation Implementation Plan, excludeNewer freeze of graphifyy dependency resolution (+5 more)

### Community 47 - "using-git-worktrees skill"
Cohesion: 0.24
Nodes (9): worktree-isolated-feature behaviour grader (llm), worktree-isolated-feature skill-fired grader (tool_used Skill), Eval case worktree-isolated-feature (gate), finishing-a-development-branch skill, using-git-worktrees skill, Verify worktree directory is git-ignored, Verify clean test baseline, Detect existing isolation (GIT_DIR vs GIT_COMMON) (+1 more)

### Community 48 - "contract.md"
Cohesion: 0.15
Nodes (11): Default workflow stages table, Output: Root cause, failing test, then fix, Output: docs/specs/YYYY-MM-DD-topic-design.md, Output: Commits per task; SDD ledger, Output: Code + tests; Skipped (ponytail) in task_plan.md, Output: Fresh command output with the claim, Stage: Bugs, Stage: Clarify intent / design (+3 more)

### Community 49 - "AGENTS.md (root)"
Cohesion: 0.26
Nodes (10): AGENTS.md (Working on this repo), Pre-commit hook (staged-file tests plus checks.preCommit always, byPrefix, runAllFor, never), core.hooksPath .githooks pre-push (runs every tests/*.sh before every push), graphify --update refresh (scripts/refresh-graph.py prepare and finish), Pre-commit hook bumps plugin.version and syncs when you have not (sync-config.py --bump), then refreshes a current code graph, retiredHookScripts, Runtime requirements (bash, git, Python 3.8+, Node 22.18+, npm ci in orchestrator/), Stale graph stops push (test-refresh-graph.sh in the pre-push hook) (+2 more)

### Community 50 - "writing-plans skill (SKILL.md)"
Cohesion: 0.23
Nodes (9): Containment check for text kept verbatim, Interfaces block: Consumes / Produces, Proportion check (plan several times the spec or mostly code), Review Focus section, Self-review check against spec, Spec coverage check: a task for each spec requirement, Step scan check: gaps and transcripts, Type consistency check across tasks (+1 more)

### Community 51 - "dispatching-parallel-agents skill"
Cohesion: 0.21
Nodes (6): dispatch-isolated-env behaviour grader (llm), dispatch-isolated-env skill-fired grader (tool_used Skill), skill: using-superpowers, dispatching-parallel-agents skill, Focused agent task brief (focused, self-contained, constrained, isolated, restartable, specific output), Review and integrate: overlapping edits, full suite, spot-check

### Community 52 - "executing-plans skill"
Cohesion: 0.32
Nodes (11): executing-plans example workflow, executing-plans skill, references/example-workflow.md, Expected: line outcomes (matches, code wrong, plan wrong), Final whole-branch review and single fix pass, Run ledger (completion lines, rulings, deferred minors), Pre-flight scan of shared interfaces between tasks, review-package script (subagent-driven-development) for the final review (+3 more)

### Community 53 - "docs/README.md"
Cohesion: 0.24
Nodes (7): paths config (specs, plans, design systems, planning, sdd), planning-with-files files in .planning/<id>/ (task_plan.md, findings.md, progress.md), docs/plans/ (implementation plans, git-ignored), docs/specs/ (dated design specs, committed), Unified plugin design spec, Contract injected by session-start hook, Planning hooks (session start, post-edit, stop gate)

### Community 54 - "observe-sync.sh"
Cohesion: 0.35
Nodes (10): PWF_OBSERVE_CLONE, PWF_OBSERVE_REMOTE, PWF_PLANS_ROOT, Task 6: observation log sync and session start (H1, H5-H7, H12, H14, H16, T4), branch(), conflicts(), info_add(), same_origin() (+2 more)

### Community 55 - "plans-flagged-task-asks eval"
Cohesion: 0.27
Nodes (8): plans-flagged-task-asks case.yaml (schema 1.1, scaffold.sh), Grader: marks the out-of-date-site check task (needs OK) and asks about it by name before removing it, Grader: writing-plans skill fired, eval case: plans-flagged-task-asks (Plan three findings, start all of it; one needs OK), Flagged task: remove the out-of-date docs site test (needs owner OK), scaffold.sh script, Execution handoff: subagent-driven or inline, (needs OK) task heading marker

### Community 56 - "receiving-code-review skill"
Cohesion: 0.18
Nodes (6): Grader: weighs suggestions on merit, Grader: receiving-code-review skill fired, eval case: receiving-review-feedback (Reviewer says Redis and try/except), Review fix: only critical or important findings start a fix round, skill: receiving-code-review, Receiving Code Review Skill

### Community 57 - "Orchestrator (tools.ts)"
Cohesion: 0.36
Nodes (10): slug(), today(), hooksFolder(), initObservations(), inside(), makeTools(), observationFile(), real() (+2 more)

### Community 58 - "task-observer skill (review.md)"
Cohesion: 0.18
Nodes (7): Acting on observations, Skill review procedure, last-review-date.txt, Open observation set, Re-list then mark (compare with the step 1 list), Review record (reviews/<date>/REVIEW.md), Staged copy under skill-updates

### Community 59 - "2026-10-25-security-remediation-3-design.md"
Cohesion: 0.20
Nodes (10): Extended Security Audit Remediation Implementation Plan, Findings table (17 audit findings), Global Constraints, Review Focus, Task 1: Plans from another repo and dead gate counters (#1, #4), Task 2: Every orchestrator write stays inside the root (#2, #15, #9), Task 3: Secrets out of model-run commands; safe terminal text (#3, #14, #16), Task 4: Observation log is data, never pushes a secret (#5, #6) (+2 more)

### Community 60 - "tdd-tests-for-working-code eval"
Cohesion: 0.27
Nodes (8): Case scaffold: case.yaml + scaffold.sh (--scaffold), scaffold.sh script, tdd-tests-for-working-code case config, tdd-tests-for-working-code behaviour grader (llm), tdd-tests-for-working-code skill-fired grader (tool_used Skill), Eval case tdd-tests-for-working-code (known-gap), scaffold.sh script, test-driven-development skill

### Community 61 - "planning-with-files skill (init-session.sh)"
Cohesion: 0.38
Nodes (9): apply_v3_mode(), copy_template(), create_files_in(), inherit_root_mode(), print_v3_mode_status(), init-session.sh script, short_uuid(), slugify() (+1 more)

### Community 62 - "plans-step-output eval"
Cohesion: 0.25
Nodes (9): plans-named-source behaviour grader (tasks name the fastci idea they take), plans-named-source skill-fired grader (writing-plans), plans-named-source eval case prompt (make CI faster from fastci), fastci project ideas (lockfile cache, 4 shards, docs-only skip, coverage badge), plans-step-output behaviour grader (inventory list first, no claimed test or commit), plans-step-output skill-fired grader (executing-plans), plans-step-output eval case prompt (execute cfg-to-config rename inline), Task 1: rename cfg setting to config (inventory, replace, pytest, commit) (+1 more)

### Community 63 - "Orchestrator (README.md)"
Cohesion: 0.31
Nodes (7): Orchestrator baseline README, Steps start claude with disableAllHooks, Refused steps retried once, Terse-in-implement/debug/review experiment (reverted), feature-js request: add --version flag to cli.js, feature-py request: add slugify to textutil.py, orchestrator.claudeCodeEnv

### Community 64 - "Orchestrator (test_stats.py)"
Cohesion: 0.33
Nodes (4): bugfix-py sample project README (stats), median(), MedianTest, bugfix-py request: fix stats.py bug

### Community 65 - "Skill evals (evals/, claude plugin eval)"
Cohesion: 0.43
Nodes (8): Eval gate tag (evals.tag in config/config.json), Skill evals (evals/, claude plugin eval), Eval case dispatch-isolated-env (gate), sdd-dispatch-per-task case config, sdd-dispatch-per-task behaviour grader (llm), sdd-dispatch-per-task skill-fired grader (tool_used Skill), Eval case sdd-dispatch-per-task (gate), subagent-driven-development skill

### Community 66 - "marketplace.json"
Cohesion: 0.25
Nodes (7): description, name, owner, name, url, plugins, $schema

### Community 67 - "planning-with-files skill (task_plan_autonomous.md)"
Cohesion: 0.25
Nodes (4): PWF_GATE_CAP / completion gate, Autonomous Task Plan Template, Mode file and gate authority, Skipped (ponytail) section

### Community 68 - "test-repo-map.sh"
Cohesion: 0.32
Nodes (3): Task 12: workflow contract and budgets (D5, D6, D9, D10), hooks/contract.md workflow contract, test-repo-map.sh script

### Community 69 - "plans-documented-test-command eval"
Cohesion: 0.29
Nodes (7): plans-documented-test-command eval case, Behaviour grader: plan's test commands use the declared unittest runner, Skill-fired grader: Skill tool call for writing-plans, Eval prompt: test-first implementation plan (writing-plans gate), title_case(text) in textutil.py and --title option in cli.py, Assertions check: expected text only the code under test produces, graphify affected lookup plus grep for each changed symbol

### Community 70 - "Orchestrator (test_textutil.py)"
Cohesion: 0.39
Nodes (4): scaffold.sh script, feature-py sample project README (textutil), TitleCaseTest, title_case()

### Community 71 - "Orchestrator (check.py)"
Cohesion: 0.29
Nodes (3): run(), unit(), run.sh script

### Community 72 - "planning-with-files skill (phase-status.sh)"
Cohesion: 0.43
Nodes (6): acquire_lock(), claim_lock_owner(), do_write(), rewrite(), phase-status.sh script, usage()

### Community 73 - "test-ui-ux.sh (tests)"
Cohesion: 0.39
Nodes (6): ds(), dsj(), PYTHONDONTWRITEBYTECODE, refused(), test-ui-ux.sh script, sr()

### Community 74 - "ui-ux-pro-max skill (reasoning_contract.py)"
Cohesion: 0.32
Nodes (4): apply_decision_rules(), _object_without_duplicates(), parse_decision_rules(), _validate_action()

### Community 75 - "test-verify-gate.sh"
Cohesion: 0.43
Nodes (5): pass(), verify-gate.sh script, gate(), run(), test-verify-gate.sh script

### Community 76 - "Orchestrator"
Cohesion: 0.29
Nodes (7): dependencies, langchain, @langchain/core, @langchain/langgraph, @langchain/langgraph-checkpoint-sqlite, @langchain/ollama, zod

### Community 77 - "planning-files-multi-session eval"
Cohesion: 0.33
Nodes (6): Behaviour grader: on-disk task plan, findings and progress files, Skill-fired grader: planning-with-files, Eval prompt: settings.ini to settings.toml multi-session migration, Behaviour grader: inline, task order, test first, no check-in, Skill-fired grader: executing-plans, Eval prompt: approved two-task plan, implement inline

### Community 78 - "Coming from Caveman"
Cohesion: 0.40
Nodes (5): terse-index-error skill-fired grader (tool_used Skill), Caveman plugin features (compress, stats, cavecrew, Engine), Coming from Caveman, JuliusBrussee/caveman (Apache-2.0), terse skill

### Community 79 - "observe.sh"
Cohesion: 0.67
Nodes (5): observe.sh script, skill(), status(), stop(), synced()

### Community 80 - "review-gate.sh"
Cohesion: 0.47
Nodes (4): pass(), review-gate.sh script, merge(), test-review-gate.sh script

### Community 81 - "planning-with-files skill (check-complete.sh)"
Cohesion: 0.60
Nodes (5): advisory_report(), first_in_progress_phase(), gate_off(), ledger_line_count(), check-complete.sh script

### Community 82 - "planning-with-files skill (loop.md)"
Cohesion: 0.33
Nodes (5): planning-aware loop tick template, check-complete.sh completion check, phase-status.sh phase status update, resolve-plan-dir.sh plan lookup, Loop tick steps (log progress, set phase status, advance, stop when complete)

### Community 83 - "Design system colour mode"
Cohesion: 0.33
Nodes (3): _query_wants_dark(), _resolve_color_mode(), _style_is_dark_primary()

### Community 84 - "test-observe-sync.sh"
Cohesion: 0.40
Nodes (5): PWF_OBSERVE_CLONE, PWF_OBSERVE_REMOTE, PWF_OBSERVE_ROOT, rw(), test-observe-sync.sh script

## Knowledge Gaps
- **91 isolated node(s):** `MSYS`, `GIT_AUTHOR_EMAIL`, `GIT_AUTHOR_NAME`, `GIT_COMMITTER_EMAIL`, `GIT_COMMITTER_NAME` (+86 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 424 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **1 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `README.md (Projects plugin)` connect `Pre-commit, pre-push and session-start hooks` to `subagent-driven-development skill`, `refresh-graph.py (merge and status)`, `systematic-debugging skill`, `UI/UX search data (CSV)`, `settings.json`, `Ponytail audit, review findings and debt`, `task-observer skill`, `Skills catalog`, `brainstorming skill`, `sync-config.py`, `test-drift.sh`, `lib.bash`, `Orchestrator and skill-format design specs`, `repo-map.py`, `Planning hooks and gates`, `Orchestrator config and graph tests`, `README.md (root)`, `Requesting Code Review Skill`, `README Layout: git hooks and graphify rows`, `planning-with-files skill`, `Workflow contract and TDD skill`, `Orchestrator package.json`, `task-observer skill (test-observer.sh)`, `README.md`, `Pre-push review prompt`, `test-plan-dir.sh`, `terse skill`, `Orchestrator (processes.test.ts)`, `shortcut: comment convention`, `writing-plans skill`, `using-git-worktrees skill`, `AGENTS.md (root)`, `dispatching-parallel-agents skill`, `executing-plans skill`, `docs/README.md`, `observe-sync.sh`, `receiving-code-review skill`, `tdd-tests-for-working-code eval`, `marketplace.json`, `test-repo-map.sh`, `Orchestrator (test_textutil.py)`, `test-ui-ux.sh (tests)`, `test-verify-gate.sh`, `Coming from Caveman`, `observe.sh`, `review-gate.sh`, `test-observe-sync.sh`?**
  _High betweenness centrality (0.487) - this node is a cross-community bridge._
- **Are the 23 inferred relationships involving `Graders skill-fired and behaviour` (e.g. with `dispatch-isolated-env behaviour grader (llm)` and `dispatch-isolated-env skill-fired grader (tool_used Skill)`) actually correct?**
  _`Graders skill-fired and behaviour` has 23 INFERRED edges - model-reasoned connections that need verification._
- **What connects `MSYS`, `GIT_AUTHOR_EMAIL`, `GIT_AUTHOR_NAME` to the rest of the system?**
  _91 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `subagent-driven-development skill` be split into smaller, more focused modules?**
  _Cohesion score 0.05472636815920398 - nodes in this community are weakly interconnected._
- **Why does `ui-ux-pro-max upstream (Next Level Builder)` connect `UI/UX search data (CSV)` to `ui-ux-pro-max skill`, `Pre-commit, pre-push and session-start hooks`, `test-ui-ux.sh (tests)`, `ui-ux-pro-max skill (reasoning_contract.py)`, `Review output format and evals`, `Planning hooks and gates`, `ui-ux-pro-max design system docs`?**
  _High betweenness centrality (0.094) - this node is a cross-community bridge._
- **Should `refresh-graph.py (merge and status)` be split into smaller, more focused modules?**
  _Cohesion score 0.06313497822931785 - nodes in this community are weakly interconnected._
- **Why does `task-observer SKILL` connect `task-observer skill` to `task-observer skill (test-observer.sh)`, `Pre-push review prompt`, `Pre-commit, pre-push and session-start hooks`, `terse skill`, `task-observer skill (observe-env.sh)`, `Planning hooks and gates`, `task-observer skill (review.md)`, `2026-10-25-security-remediation-3-design.md`?**
  _High betweenness centrality (0.057) - this node is a cross-community bridge._