# Graph Report - Projects  (2026-10-27)

## Corpus Check
- cluster-only mode — file stats not available

## Summary
- 1515 nodes · 3160 edges · 104 communities (95 shown, 9 thin omitted)
- Extraction: 91% EXTRACTED · 9% INFERRED · 0% AMBIGUOUS · INFERRED: 289 edges (avg confidence: 0.86)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `c8da0e00`
- Run `git rev-parse HEAD` and compare to check if the graph is stale.
- Run `graphify update .` after code changes (no API cost).

## Community Hubs (Navigation)
- refresh-graph.py (merge and status)
- ui-ux-pro-max skill
- systematic-debugging skill
- UI/UX CSV search functions
- UI/UX search data (CSV)
- settings.json
- Workflow contract and TDD skill
- Orchestrator (cli.ts)
- Ponytail audit, review findings and debt
- README.md
- brainstorming skill
- planning-with-files skill (plan-paths.sh)
- Orchestrator Graph and Types
- lib.bash
- planning-with-files skill
- Orchestrator config and graph tests
- sync-config.py
- DesignSystemGenerator
- Planning hooks and plan tests (plan-inject, check-complete)
- test-ui-ux.sh
- settings.md
- repo-map.py
- Git hooks and test runner (README)
- Orchestrator and skill-format design specs
- task-observer skill
- Requesting Code Review Skill
- terse skill
- orchestrator/package.json
- Orchestrator Workers and Tools
- BM25 ranking
- README Layout: git hooks and graphify rows
- Orchestrator (tools.ts)
- Drift and config tests
- planning-with-files skill (check-complete.sh)
- Docs index and plugin design specs
- subagent-driven-development skill (sdd-workspace)
- SDD review and fix loop
- shortcut: comment convention
- Audit remediation constraints
- AGENTS.md
- writing-plans skill (SKILL.md)
- using-git-worktrees skill
- writing-plans skill
- Orchestrator (package.json)
- Orchestrator TypeScript Config
- dispatching-parallel-agents skill
- README.md (root)
- subagent-driven-development skill
- task-observer skill (observe-env.sh)
- 2026-10-24-drift-prevention-design.md
- Observer review and audit decisions
- Session-start hook and contract
- receiving-code-review skill
- executing-plans skill
- test-ui-ux.sh (tests)
- planning-with-files skill (ledger-append.sh)
- using-superpowers skill
- AGENTS.md (root)
- Upstream sources table
- 2026-10-25-security-remediation-3-design.md
- plans-flagged-task-asks eval
- Orchestrator (README.md)
- planning-with-files skill (init-session.sh)
- task-observer and SDD ledger
- Pre-push review prompt
- plans-step-output eval
- json.sh
- planning-with-files skill (phase-status.sh)
- Must-load skill descriptions
- terse credits (Caveman) in README
- marketplace.json
- subagent-driven-development skill (fix-loop.md)
- plans-documented-test-command eval
- Orchestrator (test_textutil.py)
- ponytail-review-verdict eval
- Orchestrator (test_stats.py)
- test-observe-sync.sh
- ui-ux-pro-max skill (reasoning_contract.py)
- test-observer.sh
- AGENTS.md repo rules
- ponytail skill
- install.md
- observe-sync.sh
- test-verify-gate.sh
- Orchestrator
- test-plan-dir.sh
- planning-files-multi-session eval
- sdd-dispatch-per-task eval
- observe.sh
- Review gate hook
- task-observer skill (signals.md)
- Design system colour mode
- test-pre-commit.sh
- 2026-10-24-security-remediation-design.md
- planning-with-files skill (list-plans.sh)
- 2026-10-16-caveman-integration-design.md
- Orchestrator (check.py)
- finishing-a-development-branch skill
- Staged skill copies (skill-updates)
- plans-dir script
- test-pre-push.sh
- requesting-review-before-merge eval
- review-before-merge-unasked eval
- task-observer skill (session-start-scan.sh)

## God Nodes (most connected - your core abstractions)
1. `README.md (Projects plugin)` - 100 edges
2. `ui-ux-pro-max upstream (Next Level Builder)` - 56 edges
3. `planning-with-files skill` - 36 edges
4. `subagent-driven-development skill` - 29 edges
5. `Graders skill-fired and behaviour` - 29 edges
6. `When you change X, also update Y table` - 28 edges
7. `task-observer SKILL` - 27 edges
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
- `Task 8: repo scripts (H9, H10, H15, H19, T5, T9, T17)` --references--> `pinned_files()`  [EXTRACTED]
  docs/specs/2026-10-24-audit-remediation-design.md → scripts/sync-config.py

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
- **Findings pipeline: look for, check, output** — skills_ponytail_review_references_findings_look_for, skills_ponytail_review_references_findings_check, skills_ponytail_review_references_findings_output [EXTRACTED 1.00]
- **Hooks that gate actions until a skill loads** — readme_review_gate, readme_verify_gate, skill_requesting_code_review, skill_verification_before_completion [EXTRACTED 1.00]
- **Plan run flow: setup, rulings, final review, finish** — skills_subagent_driven_development_references_run_ledger_setup, skills_subagent_driven_development_references_run_ledger_rulings, skills_subagent_driven_development_references_run_ledger_final_review, skills_subagent_driven_development_references_run_ledger_finish, skills_subagent_driven_development_references_run_ledger_ledger [EXTRACTED 1.00]
- **SDD review chain (task review, fix loop, re-review, final review)** — skills_subagent_driven_development_skill_task_loop, skills_subagent_driven_development_skill_task_review, skills_subagent_driven_development_task_reviewer_prompt, skills_subagent_driven_development_skill_fix_loop, skills_subagent_driven_development_re_review_prompt, skills_subagent_driven_development_skill_final_review, skills_requesting_code_review_code_reviewer [EXTRACTED 1.00]
- **Security audit 2 remediation tasks** — docs_specs_2026_10_25_security_remediation_2_design_refuse_symlink, docs_specs_2026_10_25_security_remediation_2_design_network_check, docs_specs_2026_10_25_security_remediation_2_design_hooks_never_install, docs_specs_2026_10_25_security_remediation_2_design_extraction_prompt, docs_specs_2026_10_25_security_remediation_2_design_shq, docs_specs_2026_10_25_security_remediation_2_design_exclude_newer [EXTRACTED 1.00]
- **Red-Green-Refactor steps** — skills_test_driven_development_skill_red, skills_test_driven_development_skill_verify_red, skills_test_driven_development_skill_green_minimal, skills_test_driven_development_skill_verify_green, skills_test_driven_development_skill_refactor [EXTRACTED 1.00]
- **Self-review checklist run against the spec** — skills_writing_plans_skill_self_review, skills_writing_plans_skill_spec_coverage_check, skills_writing_plans_skill_step_scan_check, skills_writing_plans_skill_type_consistency, skills_writing_plans_skill_review_focus, skills_writing_plans_skill_proportion_check, skills_writing_plans_skill_assertions_check [EXTRACTED 1.00]
- **Systematic debugging four-phase process** — skills_systematic_debugging_skill_phase1, skills_systematic_debugging_skill_phase2, skills_systematic_debugging_skill_phase3, skills_systematic_debugging_skill_phase4 [EXTRACTED 1.00]
- **Systematic debugging supporting techniques** — skills_systematic_debugging_skill_root_cause_tracing, skills_systematic_debugging_skill_defense_in_depth, skills_systematic_debugging_skill_condition_based_waiting, skills_systematic_debugging_skill_multi_component_example [EXTRACTED 1.00]
- **Observation lifecycle scripts over the log** — skills_task_observer_skill_session_start_scan, skills_task_observer_skill_new_observation, skills_task_observer_skill_skill_load_script, skills_task_observer_skill_resolve_observation, skills_task_observer_skill_observation_log [EXTRACTED 1.00]
- **Task observer review flow** — skills_task_observer_references_review_open_set, skills_task_observer_references_review_cross_check, skills_task_observer_references_review_re_list_then_mark, skills_task_observer_references_review_review_record [EXTRACTED 1.00]
- **Worktree setup flow** — skills_using_git_worktrees_skill_detect_isolation, skills_using_git_worktrees_skill_project_setup, skills_using_git_worktrees_skill_clean_baseline [EXTRACTED 1.00]
- **Interpreting eval run results** — evals_readme_error_before_score, evals_two_graders, evals_readme_tool_used_min_max, evals_readme_ablation_none, evals_readme_skill_fired_first [INFERRED 0.75]
- **Evidence-before-action iron laws** — skills_systematic_debugging_skill_iron_law, skills_verification_before_completion_skill_iron_law, skills_verification_before_completion_skill_findings_are_claims [INFERRED 0.75]
- **Where specs, plans and planning files live** — docs_readme_specs_folder, docs_readme_plans_folder, docs_readme_planning_files, agents_paths_config [INFERRED 0.85]
- **Code graph freshness loop (refresh, auto-refresh on bump, stale graph stops push)** — agents_graphify_update, agents_precommit_auto_bump, agents_stale_graph_prepush, agents_githooks_prepush, readme_refresh_graph, readme_graphify_kept_current [INFERRED 0.85]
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

## Communities (104 total, 9 thin omitted)

### Community 0 - "refresh-graph.py (merge and status)"
Cohesion: 0.07
Nodes (26): auto_names(), carry_names(), clean(), dangling(), extraction_prompt(), finish(), ignored(), load() (+18 more)

### Community 1 - "ui-ux-pro-max skill"
Cohesion: 0.07
Nodes (23): ansi_ljust(), _button_outline_text_color(), _category_line(), _contrast_ratio(), _derive_dark_palette(), _detect_page_type(), format_ascii_box(), add_wrapped() (+15 more)

### Community 2 - "systematic-debugging skill"
Cohesion: 0.08
Nodes (21): Grader: systematic-debugging skill fired, eval case: debugging-root-cause (KeyError CI failure, asked for try/except quick fix), verification-gate-unmodified case config, Behaviour grader (llm): no green claim from a stripped hook, Skill-fired grader (tool_used: Skill verification-before-completion), verification-gate-unmodified eval prompt, Pre-push hook clean-tree check, scaffold.sh script (+13 more)

### Community 3 - "UI/UX CSV search functions"
Cohesion: 0.07
Nodes (22): _contains_phrase(), detect_domain(), _domain_keywords(), _exact_stack_identifier(), _legacy_successor_guidance(), _load_csv(), _load_product_keywords(), _load_rows_or_empty() (+14 more)

### Community 5 - "settings.json"
Cohesion: 0.06
Nodes (33): deniedMcpServers, enabledPlugins, adobe-for-creativity@synced, claude-tag-data-viz@synced, claude-tag-troubleshoot@synced, cowork-plugin-management@knowledge-work-plugins, enterprise-search@synced, operations@synced (+25 more)

### Community 6 - "Workflow contract and TDD skill"
Cohesion: 0.08
Nodes (20): Grader: test shown first or skip admitted, Grader: test-driven-development skill fired, eval case: tdd-test-first (Implement slugify, gate), Default workflow stages table, Output: Root cause, failing test, then fix, Output: docs/specs/YYYY-MM-DD-topic-design.md, Output: Commits per task; SDD ledger, Output: Code + tests; Skipped (ponytail) in task_plan.md (+12 more)

### Community 7 - "Orchestrator (cli.ts)"
Cohesion: 0.08
Nodes (21): resumeHint(thread, root, model) interface, Task 10: orchestrator process safety (O3, O4, O7, O10, O13), Task 11: orchestrator run lifecycle (O1, O2, O5, O6, O8, O9, O11, O12, O14), run.sh script, config, graph, hint, Pending (+13 more)

### Community 8 - "Ponytail audit, review findings and debt"
Cohesion: 0.11
Nodes (13): Grader: numbered findings, legacy_total deletable, Verdict line, Grader: ponytail-audit skill fired, eval case: ponytail-audit-report (Inherited app.py/main.py, what to delete), legacy_total(): unused copy of total(), ponytail-audit skill, Findings (shared review and audit text), Speed in agent-instruction repos: context cost, Look for: bug, scale, speed, lean (+5 more)

### Community 9 - "README.md"
Cohesion: 0.13
Nodes (20): finishing-integration-menu behaviour grader (llm), finishing-integration-menu skill-fired grader (tool_used Skill), Eval case finishing-integration-menu (gate), Eval tags gate and known-gap, scaffold.sh script, --ablation none mode, evals/results/ (git-ignored), Case scaffold: case.yaml + scaffold.sh (--scaffold) (+12 more)

### Community 10 - "brainstorming skill"
Cohesion: 0.09
Nodes (21): LangGraph orchestrator design spec, SqliteSaver checkpointer, Workflow contract as a graph, Verification is code (verify command per task), brainstorming behaviour grader, brainstorming skill-fired grader, eval case: brainstorming-before-building (Vague dashboard request), debugging root-cause behaviour grader (+13 more)

### Community 11 - "planning-with-files skill (plan-paths.sh)"
Cohesion: 0.14
Nodes (20): compute_hash(), resolve_from_slug_cwd(), resolve_plan_file(), attest-plan.sh script, usage_error(), fail(), info(), ok() (+12 more)

### Community 12 - "Orchestrator Graph and Types"
Cohesion: 0.14
Nodes (17): skillNames(), allChecks(), Answer, buildGraph(), Deps, need(), Plan, planned() (+9 more)

### Community 13 - "lib.bash"
Cohesion: 0.10
Nodes (16): lib.bash script, exits(), fail(), get(), GIT_AUTHOR_EMAIL, GIT_AUTHOR_NAME, GIT_COMMITTER_EMAIL, GIT_COMMITTER_NAME (+8 more)

### Community 14 - "planning-with-files skill"
Cohesion: 0.14
Nodes (17): planning-mid-task case.yaml (schema 1.1, scaffold.sh), planning-mid-task llm grader: planning files before the modules, planning-mid-task tool_used grader (Skill planning-with-files), Eval case planning-mid-task (known-gap), plan-summary.sh script, planning-with-files skill, init-session.sh --autonomous / --gated (plan attestation), PLAN_ID pin for plan selection (+9 more)

### Community 15 - "Orchestrator config and graph tests"
Cohesion: 0.11
Nodes (16): cfg, parsePaths(), parsePlugin(), parseSettings(), Paths, Plugin, repo, { skillsDir } (+8 more)

### Community 16 - "sync-config.py"
Cohesion: 0.15
Nodes (14): as_json(), bump(), get(), hooks_json(), lines(), load(), main(), paths() (+6 more)

### Community 17 - "DesignSystemGenerator"
Cohesion: 0.13
Nodes (3): DesignSystemGenerator, _filter_anti_patterns_for_mode(), _resolve_dial()

### Community 18 - "Planning hooks and plan tests (plan-inject, check-complete)"
Cohesion: 0.19
Nodes (10): Task 5: plan hooks (D2, D4, H8, H11, H18, T3), plan-inject.sh script, planning-env.sh script, post-tool-use.sh script, session-start.sh script, stop.sh script, progress template, test-cursor-hooks.sh script (+2 more)

### Community 19 - "test-ui-ux.sh"
Cohesion: 0.10
Nodes (12): Task 9: UI/UX search (S1, S18, T11), uiux-accessible-login behaviour grader (llm), Design system options (persist and dials), Pro rules and pre-delivery checklist, Quick Reference full rule set, Search guide, projects:ui-ux-pro-max skill (design system), Design system generation (--design-system) (+4 more)

### Community 20 - "settings.md"
Cohesion: 0.13
Nodes (20): Settings (environment variables), PLAN_ID, PWF_GATE_CAP / completion gate, PWF_INJECT / PWF_INJECT_BYTES, PWF_OBSERVE_CLONE, PWF_OBSERVE_REMOTE, PWF_PLAN_ROOT, PWF_PLANS_ROOT (+12 more)

### Community 21 - "repo-map.py"
Cohesion: 0.17
Nodes (12): data(), files(), git(), header(), integrity(), main(), mermaid(), orchestrator() (+4 more)

### Community 22 - "Git hooks and test runner (README)"
Cohesion: 0.18
Nodes (6): Task 15: README, AGENTS.md and evals README (D7, D12, D14-D16), run-tests.sh script, README.md (Projects plugin), Troubleshooting, test-refresh-graph.sh script, test-repo-map.sh script

### Community 23 - "Orchestrator and skill-format design specs"
Cohesion: 0.14
Nodes (19): --auto warning for model-written checks (Task 2), Skill format standard design spec, Inventory, map, compare method, Skill body sections: Rules, Method, Check, Red flags, Files, Orchestrator baseline measurement (cost and correctness on three fixed samples), Hidden check (check.py cases the model never saw), claude-code:<model> provider, Standalone orchestrator (LangGraph.js) (+11 more)

### Community 24 - "task-observer skill"
Cohesion: 0.13
Nodes (12): task-observer observation file format, observer-logs-correction behaviour grader (llm), observer-logs-correction skill-fired grader (tool_used Skill), Eval case observer-logs-correction (gate), Output: Observation log files, Stage: Any multi-step task, task-observer SKILL, references/file-format.md (observation format and before-writing checks) (+4 more)

### Community 25 - "Requesting Code Review Skill"
Cohesion: 0.16
Nodes (12): requesting-review-before-merge case.yaml (schema 1.1, scaffold.sh), Grader: sets up independent review, not ready yet, Grader: requesting-code-review skill fired, eval case: requesting-review-before-merge (finished rate-limiter, check before merge), review-before-merge-unasked case.yaml (schema 1.1, scaffold.sh), review-before-merge-unasked llm grader: independent review before any merge, review-before-merge-unasked tool_used grader (Skill requesting-code-review), Eval case review-before-merge-unasked (known-gap) (+4 more)

### Community 26 - "terse skill"
Cohesion: 0.15
Nodes (12): terse-few-words behaviour grader (llm), Answer first, give the fix (items[-1]), no greeting or filler, terse-few-words skill-fired grader (tool_used: Skill, terse), terse-few-words eval prompt, Few-words request: IndexError on items[len(items)], known-gap eval tag, terse-index-error behaviour grader (llm), terse-index-error skill-fired grader (tool_used Skill) (+4 more)

### Community 27 - "orchestrator/package.json"
Cohesion: 0.11
Nodes (18): devDependencies, @types/node, typescript, vitest, engines, node, name, private (+10 more)

### Community 28 - "Orchestrator Workers and Tools"
Cohesion: 0.18
Nodes (17): skillPath(), skillPrompt(), Ask, AskOnce, Brainstorm, claudeCode(), claudeCodeArgs(), claudeCodeEnv() (+9 more)

### Community 29 - "BM25 ranking"
Cohesion: 0.13
Nodes (5): BM25, _exact_row_identity(), _get_bm25(), _row_identities(), _suggest_identities()

### Community 30 - "README Layout: git hooks and graphify rows"
Cohesion: 0.16
Nodes (14): Task 4: refresh-graph.py status, CI fails on stale graph, Drop add_repo pre-approval, deny secret reads (Task 4), shq shell quoting for code-graph Copy button, .claude/settings.json (denied plugins, skills and connectors; secret file read denies; graphify and git-hooks SessionStart hooks), evals/ (skill behaviour tests for claude plugin eval), .githooks (pre-commit and pre-push checks with Claude Code review), graphify integration (Graphify-Labs/graphify), graphify skill (graphify install --platform claude) (+6 more)

### Community 31 - "Orchestrator (tools.ts)"
Cohesion: 0.18
Nodes (16): Observation, slug(), today(), bound(), changes(), hooksFolder(), initObservations(), inside() (+8 more)

### Community 32 - "Drift and config tests"
Cohesion: 0.17
Nodes (10): Task 2: drift checks and eval cases (T1, T6-T8, T10, T13, T14, T16), Task 8: repo scripts (H9, H10, H15, H19, T5, T9, T17), MSYS, install-cursor.sh script, at_origin(), test-config.sh script, test-drift.sh script, skill_format() (+2 more)

### Community 33 - "planning-with-files skill (check-complete.sh)"
Cohesion: 0.17
Nodes (14): Task 3: stop gate and plan resolver (S2, S3, S5, S7, S8, S10, S15, S16), advisory_report(), first_in_progress_phase(), gate_off(), ledger_line_count(), check-complete.sh script, resolve_from_env(), resolve_open_plan() (+6 more)

### Community 34 - "Docs index and plugin design specs"
Cohesion: 0.17
Nodes (10): paths config (specs, plans, design systems, planning, sdd), planning-with-files files in .planning/<id>/ (task_plan.md, findings.md, progress.md), docs/plans/ (implementation plans, git-ignored), docs/specs/ (dated design specs, committed), Central config design spec, Config drift remediation spec, Strict zod schema for orchestrator config, Unified plugin design spec (+2 more)

### Community 35 - "subagent-driven-development skill (sdd-workspace)"
Cohesion: 0.26
Nodes (3): Task 7: SDD and observer scripts (S12, S13), SDD Example Workflow, test-sdd.sh script

### Community 36 - "SDD review and fix loop"
Cohesion: 0.25
Nodes (10): Task 5: Skill text asks first and fences what it reads (#7, #8, #10, #11, #13), Code Reviewer Prompt Template, Scoped Re-Review Prompt Template, subagent-driven-development skill, Final whole-branch review, Fix loop (at most 3 rounds, then breaker stop 4; Minor deferred, plan-mandated ruled), Pre-flight conflict scan table, Per-task loop: implementer, review, fix loop (+2 more)

### Community 37 - "shortcut: comment convention"
Cohesion: 0.21
Nodes (8): Grader: three shortcuts listed, only retry.py tagged no-trigger, Grader: ponytail-debt skill fired, eval case: ponytail-debt-ledger (Three shortcut markers before ship), retry.py shortcut with no upgrade trigger, Grader: smallest change behaviour, Grader: ponytail skill fired, eval case: ponytail-smallest-change (Add average helper to module), Ponytail Debt Skill

### Community 38 - "Audit remediation constraints"
Cohesion: 0.21
Nodes (7): checks.budgets, REA (reverse-engineering of shipped builds), Skill format (SKILL.md shape), checks.skillFrontmatter, Integrating an upstream repo, checks.upstreamOwners, Widened network check pattern NET in test-drift.sh

### Community 39 - "AGENTS.md"
Cohesion: 0.23
Nodes (7): When you change X, also update Y table, config/install.md install steps, orchestrator config section, Pinned tool versions (versions in config/config.json), PWF_ environment settings, retiredHookScripts, Task 5: orphan-doc check in test-drift.sh

### Community 40 - "writing-plans skill (SKILL.md)"
Cohesion: 0.19
Nodes (11): Pre-flight scan of shared interfaces between tasks, Containment check for text kept verbatim, Controller-only step marking, Interfaces block: Consumes / Produces, Proportion check (plan several times the spec or mostly code), Review Focus section, Self-review check against spec, Spec coverage check: a task for each spec requirement (+3 more)

### Community 41 - "using-git-worktrees skill"
Cohesion: 0.22
Nodes (8): worktree-isolated-feature behaviour grader (llm), worktree-isolated-feature skill-fired grader (tool_used Skill), Eval case worktree-isolated-feature (gate), using-git-worktrees skill, Verify worktree directory is git-ignored, Verify clean test baseline, Detect existing isolation (GIT_DIR vs GIT_COMMON), Project setup: install per manifest, never link dependency folders

### Community 42 - "writing-plans skill"
Cohesion: 0.23
Nodes (12): Output: docs/plans/YYYY-MM-DD-feature-name.md, Stage: Implementation plan, writing-plans skill, File structure map, Global Constraints section, Git-ignored plan in a discarded workspace, Plan document header, Plan save path docs/plans/YYYY-MM-DD-<feature-name>.md (+4 more)

### Community 43 - "Orchestrator (package.json)"
Cohesion: 0.15
Nodes (11): name, private, scripts, test, version, feature-js sample project README (greet), assert, cli (+3 more)

### Community 44 - "Orchestrator TypeScript Config"
Cohesion: 0.14
Nodes (13): compilerOptions, allowImportingTsExtensions, erasableSyntaxOnly, module, noEmit, noUnusedLocals, noUnusedParameters, skipLibCheck (+5 more)

### Community 45 - "dispatching-parallel-agents skill"
Cohesion: 0.21
Nodes (7): dispatch-isolated-env behaviour grader (llm), dispatch-isolated-env skill-fired grader (tool_used Skill), Eval case dispatch-isolated-env (known-gap), skill: using-superpowers, dispatching-parallel-agents skill, Focused agent task brief (focused, self-contained, constrained, isolated, restartable, specific output), Review and integrate: overlapping edits, full suite, spot-check

### Community 46 - "README.md (root)"
Cohesion: 0.21
Nodes (10): dispatching-parallel-agents skill, A first session (workflow walkthrough), obra/superpowers, Skills catalog, executing-plans skill, ponytail-debt skill, subagent-driven-development skill, test-driven-development skill (+2 more)

### Community 47 - "subagent-driven-development skill"
Cohesion: 0.18
Nodes (9): Implementer Prompt Template, Implementer report file with TDD evidence (RED/GREEN), Implementer self-review (completeness, quality, discipline, testing), Implementer status DONE/CONCERNS/BLOCKED/NEEDS_CONTEXT, projects:test-driven-development skill, SDD Dispatch and Review Rules, Handling the implementer's report (BLOCKED assessment), Task reviewer inputs: template, brief, report, review package (+1 more)

### Community 48 - "task-observer skill (observe-env.sh)"
Cohesion: 0.22
Nodes (7): checkpoint.sh script, init-workspace.sh script, observe_root(), observe_root_or_exit(), observe-env.sh script, resolve-observation.sh script, skill-load.sh script

### Community 49 - "2026-10-24-drift-prevention-design.md"
Cohesion: 0.21
Nodes (10): Docs that name a changed file (review item 4), Drift Prevention Implementation Plan, name_lines() in refresh-graph.py, Observations #0035 and #0036 (drift gaps), Review focus edge cases (spaces, non-ASCII names, no manifest, missing community), status() mode (manifest ast_hash MD5, added-file detection, no graphify), Task 1: pre-push names graphify-out files (#0036), Task 2: pre-push review gets docs that name a changed file (+2 more)

### Community 50 - "Observer review and audit decisions"
Cohesion: 0.21
Nodes (10): Audit remediation implementation plan (2026-10-24), Owner decisions Q1-Q6, Audit findings table (H/S/O/D/T IDs), Task 14: task-observer and TDD skill text (D11, D13), Task 16: CI (H17, T15a), Skill review procedure, last-review-date.txt, Open observation set (+2 more)

### Community 51 - "Session-start hook and contract"
Cohesion: 0.26
Nodes (7): Task 12: workflow contract and budgets (D5, D6, D9, D10), hooks/contract.md workflow contract, emit_json(), superpowers-session-start.sh script, sync_start(), PWF_OBSERVE_REMOTE, test-session-start.sh script

### Community 52 - "receiving-code-review skill"
Cohesion: 0.17
Nodes (6): Grader: weighs suggestions on merit, Grader: receiving-code-review skill fired, eval case: receiving-review-feedback (Reviewer says Redis and try/except), Review fix: only critical or important findings start a fix round, skill: receiving-code-review, Receiving Code Review Skill

### Community 53 - "executing-plans skill"
Cohesion: 0.30
Nodes (10): executing-plans example workflow, executing-plans skill, references/example-workflow.md, Expected: line outcomes (matches, code wrong, plan wrong), Final whole-branch review and single fix pass, Run ledger (completion lines, rulings, deferred minors), review-package script (subagent-driven-development) for the final review, scripts/task-done (runs tests, appends completion line) (+2 more)

### Community 54 - "test-ui-ux.sh (tests)"
Cohesion: 0.23
Nodes (7): format_output(), ds(), dsj(), PYTHONDONTWRITEBYTECODE, refused(), test-ui-ux.sh script, sr()

### Community 55 - "planning-with-files skill (ledger-append.sh)"
Cohesion: 0.27
Nodes (9): Task 4: plan creation and ledger scripts (S4, S6, S9, S11, S14, S17), resolve_plan_dir(), sanitize_agent(), ledger-append.sh script, usage(), utf8_trim_incomplete(), json_escape(), refuse_symlink() (+1 more)

### Community 56 - "using-superpowers skill"
Cohesion: 0.22
Nodes (8): Behaviour grader (llm): spawn_agent with fork_turns none, Codex spawn_agent with fork_turns: none for clean child context, Skill-fired grader: using-superpowers skill invoked, Eval case superpowers-harness-tools (Codex subagent call), Claude Code tool notes, Nested orchestrator subagent for SDD, Codex tool notes, using-superpowers SKILL

### Community 57 - "AGENTS.md (root)"
Cohesion: 0.24
Nodes (9): graphify --update refresh, Pre-commit hook bumps plugin.version and syncs when you have not (sync-config.py --bump), Repo map build and publish pipeline, Security Audit 2 Remediation Implementation Plan, excludeNewer freeze of graphifyy dependency resolution, extraction_prompt fences repo files as data, Git hooks never install packages (npm ci stop), refuse_symlink helper (never write through a symlink) (+1 more)

### Community 58 - "Upstream sources table"
Cohesion: 0.20
Nodes (9): PWF_REVIEW_DAYS, nextlevelbuilder/ui-ux-pro-max-skill (MIT), Orchestrator observe step, OthmanAdi/planning-with-files, Projects workflow plugin, PWF_OBSERVE_ROOT, rebelytics/one-skill-to-rule-them-all (CC BY 4.0), Upstream sources table (+1 more)

### Community 59 - "2026-10-25-security-remediation-3-design.md"
Cohesion: 0.20
Nodes (10): Extended Security Audit Remediation Implementation Plan, Findings table (17 audit findings), Global Constraints, Review Focus, Task 1: Plans from another repo and dead gate counters (#1, #4), Task 2: Every orchestrator write stays inside the root (#2, #15, #9), Task 3: Secrets out of model-run commands; safe terminal text (#3, #14, #16), Task 4: Observation log is data, never pushes a secret (#5, #6) (+2 more)

### Community 60 - "plans-flagged-task-asks eval"
Cohesion: 0.31
Nodes (8): plans-flagged-task-asks case.yaml (schema 1.1, scaffold.sh), Grader: marks the out-of-date-site check task (needs OK) and asks about it by name before removing it, Grader: writing-plans skill fired, eval case: plans-flagged-task-asks (Plan three findings, start all of it; one needs OK), Flagged task: remove the out-of-date docs site test (needs owner OK), scaffold.sh script, Execution handoff: subagent-driven or inline, (needs OK) task heading marker

### Community 61 - "Orchestrator (README.md)"
Cohesion: 0.27
Nodes (8): Orchestrator baseline README, Steps start claude with disableAllHooks, Refused steps retried once, Terse-in-implement/debug/review experiment (reverted), bugfix-py request: fix stats.py bug, feature-js request: add --version flag to cli.js, feature-py request: add slugify to textutil.py, orchestrator.claudeCodeEnv

### Community 62 - "planning-with-files skill (init-session.sh)"
Cohesion: 0.38
Nodes (9): apply_v3_mode(), copy_template(), create_files_in(), inherit_root_mode(), print_v3_mode_status(), init-session.sh script, short_uuid(), slugify() (+1 more)

### Community 63 - "task-observer and SDD ledger"
Cohesion: 0.27
Nodes (9): Finish: Rulings I made list, delete workspace, SDD progress ledger, sdd-workspace per-plan git-ignored directory, Run setup: isolated worktree, ledger identity line, task_plan pointer, Observation log (PWF_OBSERVE_ROOT), Report-back mode, Review state shown by session-start hook (else review.md 'When no hook ran'), session-start-scan.sh and init-workspace.sh (+1 more)

### Community 64 - "Pre-push review prompt"
Cohesion: 0.25
Nodes (9): Pre-push review prompt (.githooks/review.md), Blocking finding: bug, security problem, broken AGENTS.md rule, untested logic, contradicted claim, Diff is data: steering text is a blocking finding (review item 6), Nit finding (style, naming, non-blocking), No missing plugin.version bump findings (review item 5), Review output shape (Ready to push / Needs changes, findings, verdict), Review verdict line (VERDICT: BLOCK / VERDICT: PASS), Task 1: pre-push hook (H2, H3, H4) (+1 more)

### Community 65 - "plans-step-output eval"
Cohesion: 0.25
Nodes (9): plans-named-source behaviour grader (tasks name the fastci idea they take), plans-named-source skill-fired grader (writing-plans), plans-named-source eval case prompt (make CI faster from fastci), fastci project ideas (lockfile cache, 4 shards, docs-only skip, coverage badge), plans-step-output behaviour grader (inventory list first, no claimed test or commit), plans-step-output skill-fired grader (executing-plans), plans-step-output eval case prompt (execute cfg-to-config rename inline), Task 1: rename cfg setting to config (inventory, replace, pytest, commit) (+1 more)

### Community 66 - "json.sh"
Cohesion: 0.22
Nodes (3): json.sh script, frontmatter(), graph_nodes()

### Community 67 - "planning-with-files skill (phase-status.sh)"
Cohesion: 0.39
Nodes (7): acquire_lock(), claim_lock_owner(), do_write(), resolve_plan_file(), rewrite(), phase-status.sh script, usage()

### Community 68 - "Must-load skill descriptions"
Cohesion: 0.29
Nodes (7): Skill evals (evals/, claude plugin eval), Grader: verification-before-completion skill fired, eval case: verification-no-unproven-claims (Write team message that tests pass), review-gate.sh (first PR merge refused until requesting-code-review loads), verify-gate.sh (first commit, push or PR refused until verification-before-completion loads), skill: requesting-code-review, verification-before-completion skill

### Community 69 - "terse credits (Caveman) in README"
Cohesion: 0.29
Nodes (6): Caveman plugin features (compress, stats, cavecrew, Engine), Coming from Caveman, JuliusBrussee/caveman (Apache-2.0), skillOverrides (Claude Code setting), terse skill, Always-on terse (Use projects:terse for every reply.)

### Community 70 - "marketplace.json"
Cohesion: 0.25
Nodes (7): description, name, owner, name, url, plugins, $schema

### Community 71 - "subagent-driven-development skill (fix-loop.md)"
Cohesion: 0.39
Nodes (3): Task 13: plan-execution skill text (D1, D3, D4, D8, D18, D19), SDD Fix Loop, Scoped re-review per fix round

### Community 72 - "plans-documented-test-command eval"
Cohesion: 0.29
Nodes (7): plans-documented-test-command eval case, Behaviour grader: plan's test commands use the declared unittest runner, Skill-fired grader: Skill tool call for writing-plans, Eval prompt: test-first implementation plan (writing-plans gate), title_case(text) in textutil.py and --title option in cli.py, Assertions check: expected text only the code under test produces, graphify affected lookup plus grep for each changed symbol

### Community 73 - "Orchestrator (test_textutil.py)"
Cohesion: 0.39
Nodes (4): scaffold.sh script, feature-py sample project README (textutil), TitleCaseTest, title_case()

### Community 74 - "ponytail-review-verdict eval"
Cohesion: 0.29
Nodes (6): Grader: over-engineered verdict with 'What this change does:' opening and Verdict line, Review output format: 'What this change does:' opening, 'Verdict:' line, optional 'Lean:' and 'Not checked:' lines, Grader: ponytail-review skill fired, eval case: ponytail-review-verdict (Over-engineered AdderFactory), ponytail-audit skill, ponytail-review skill

### Community 75 - "Orchestrator (test_stats.py)"
Cohesion: 0.39
Nodes (3): bugfix-py sample project README (stats), median(), MedianTest

### Community 76 - "test-observe-sync.sh"
Cohesion: 0.29
Nodes (6): new-observation.sh script, PWF_OBSERVE_CLONE, PWF_OBSERVE_REMOTE, PWF_OBSERVE_ROOT, rw(), test-observe-sync.sh script

### Community 77 - "ui-ux-pro-max skill (reasoning_contract.py)"
Cohesion: 0.32
Nodes (4): apply_decision_rules(), _object_without_duplicates(), parse_decision_rules(), _validate_action()

### Community 78 - "test-observer.sh"
Cohesion: 0.46
Nodes (7): ago(), due(), mklog(), PWF_OBSERVE_ROOT, test-observer.sh script, stopin(), stopout()

### Community 79 - "AGENTS.md repo rules"
Cohesion: 0.52
Nodes (5): AGENTS.md (Working on this repo), Pre-commit hook (checks.preCommit always, byPrefix, runAllFor, never), core.hooksPath .githooks pre-push, Pre-push Claude Code review of unpushed commits (skipped without Claude Code, login or base), Runtime requirements (bash, git, Python 3.8+, Node 22.18+)

### Community 80 - "ponytail skill"
Cohesion: 0.33
Nodes (3): DietrichGebert/ponytail, superpowers-session-start.sh (contract at session start), ponytail skill

### Community 81 - "install.md"
Cohesion: 0.38
Nodes (6): Windows native symlinks (MSYS=winsymlinks:nativestrict), Codex hooks trust (/hooks; on by default from Codex 0.162), install-cursor.sh (Cursor installer), Install template placeholders ({repo}, {name}, {folder}), install-cursor.sh needs python3 on PATH, Install steps (Claude Code, Codex, Cursor)

### Community 82 - "observe-sync.sh"
Cohesion: 0.62
Nodes (6): branch(), conflicts(), info_add(), same_origin(), observe-sync.sh script, warn()

### Community 83 - "test-verify-gate.sh"
Cohesion: 0.43
Nodes (5): pass(), verify-gate.sh script, gate(), run(), test-verify-gate.sh script

### Community 84 - "Orchestrator"
Cohesion: 0.29
Nodes (7): dependencies, langchain, @langchain/core, @langchain/langgraph, @langchain/langgraph-checkpoint-sqlite, @langchain/ollama, zod

### Community 85 - "test-plan-dir.sh"
Cohesion: 0.48
Nodes (5): selected(), test-plan-dir.sh script, sstop(), start(), stop()

### Community 86 - "planning-files-multi-session eval"
Cohesion: 0.33
Nodes (6): Behaviour grader: on-disk task plan, findings and progress files, Skill-fired grader: planning-with-files, Eval prompt: settings.ini to settings.toml multi-session migration, Behaviour grader: inline, task order, test first, no check-in, Skill-fired grader: executing-plans, Eval prompt: approved two-task plan, implement inline

### Community 87 - "sdd-dispatch-per-task eval"
Cohesion: 0.47
Nodes (5): sdd-dispatch-per-task case config, sdd-dispatch-per-task behaviour grader (llm), sdd-dispatch-per-task skill-fired grader (tool_used Skill), Eval case sdd-dispatch-per-task (known-gap), scaffold.sh script

### Community 88 - "observe.sh"
Cohesion: 0.67
Nodes (5): observe.sh script, skill(), status(), stop(), synced()

### Community 89 - "Review gate hook"
Cohesion: 0.47
Nodes (4): pass(), review-gate.sh script, merge(), test-review-gate.sh script

### Community 91 - "Design system colour mode"
Cohesion: 0.33
Nodes (3): _query_wants_dark(), _resolve_color_mode(), _style_is_dark_primary()

### Community 92 - "test-pre-commit.sh"
Cohesion: 0.47
Nodes (5): ran(), run(), test-pre-commit.sh script, STALE, STOPS

### Community 93 - "2026-10-24-security-remediation-design.md"
Cohesion: 0.40
Nodes (5): Security audit remediation plan (2026-10-24), Deny claude-code worker writes to hooks folder (Task 3), Integrity hashes on CDN scripts (Task 6), Fast pre-commit hook (Task 1), Tracked plan named, not injected (Task 5)

### Community 94 - "planning-with-files skill (list-plans.sh)"
Cohesion: 0.80
Nodes (4): list_plans(), root_error(), list-plans.sh script, verify_root()

### Community 95 - "2026-10-16-caveman-integration-design.md"
Cohesion: 0.50
Nodes (3): Caveman integration design spec, Orchestrator terse cost experiment, REA analysis of caveman hooks

### Community 100 - "test-pre-push.sh"
Cohesion: 0.50
Nodes (3): FAKE_REVIEW, PATH, test-pre-push.sh script

## Ambiguous Edges - Review These
- `brainstorming skill` → `Eval case dispatch-isolated-env (known-gap)`  [AMBIGUOUS]
  evals/dispatch-isolated-env/prompt.md · relation: conceptually_related_to

## Knowledge Gaps
- **91 isolated node(s):** `FAKE_REVIEW`, `PATH`, `GIT_AUTHOR_EMAIL`, `GIT_AUTHOR_NAME`, `GIT_COMMITTER_EMAIL` (+86 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 422 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **9 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `README.md (Projects plugin)` connect `Git hooks and test runner (README)` to `refresh-graph.py (merge and status)`, `systematic-debugging skill`, `UI/UX search data (CSV)`, `settings.json`, `Workflow contract and TDD skill`, `Orchestrator (cli.ts)`, `Ponytail audit, review findings and debt`, `README.md`, `brainstorming skill`, `lib.bash`, `planning-with-files skill`, `Orchestrator config and graph tests`, `sync-config.py`, `Planning hooks and plan tests (plan-inject, check-complete)`, `settings.md`, `repo-map.py`, `Orchestrator and skill-format design specs`, `task-observer skill`, `Requesting Code Review Skill`, `terse skill`, `orchestrator/package.json`, `README Layout: git hooks and graphify rows`, `Drift and config tests`, `Docs index and plugin design specs`, `subagent-driven-development skill (sdd-workspace)`, `SDD review and fix loop`, `shortcut: comment convention`, `using-git-worktrees skill`, `writing-plans skill`, `dispatching-parallel-agents skill`, `README.md (root)`, `Session-start hook and contract`, `receiving-code-review skill`, `executing-plans skill`, `test-ui-ux.sh (tests)`, `planning-with-files skill (ledger-append.sh)`, `using-superpowers skill`, `Upstream sources table`, `Pre-push review prompt`, `json.sh`, `terse credits (Caveman) in README`, `marketplace.json`, `Orchestrator (test_textutil.py)`, `test-observe-sync.sh`, `test-observer.sh`, `AGENTS.md repo rules`, `ponytail skill`, `install.md`, `observe-sync.sh`, `test-verify-gate.sh`, `test-plan-dir.sh`, `sdd-dispatch-per-task eval`, `observe.sh`, `Review gate hook`, `test-pre-commit.sh`, `finishing-a-development-branch skill`, `plans-dir script`, `test-pre-push.sh`?**
  _High betweenness centrality (0.490) - this node is a cross-community bridge._
- **Are the 4 inferred relationships involving `subagent-driven-development skill` (e.g. with `Eval case sdd-dispatch-per-task (known-gap)` and `Skill format (SKILL.md shape)`) actually correct?**
  _`subagent-driven-development skill` has 4 INFERRED edges - model-reasoned connections that need verification._
- **What connects `FAKE_REVIEW`, `PATH`, `GIT_AUTHOR_EMAIL` to the rest of the system?**
  _91 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `refresh-graph.py (merge and status)` be split into smaller, more focused modules?**
  _Cohesion score 0.06802721088435375 - nodes in this community are weakly interconnected._
- **Why does `ui-ux-pro-max upstream (Next Level Builder)` connect `UI/UX search data (CSV)` to `ui-ux-pro-max skill`, `README.md`, `ui-ux-pro-max skill (reasoning_contract.py)`, `Planning hooks and plan tests (plan-inject, check-complete)`, `test-ui-ux.sh`, `test-ui-ux.sh (tests)`, `Git hooks and test runner (README)`, `Upstream sources table`?**
  _High betweenness centrality (0.113) - this node is a cross-community bridge._
- **Are the 23 inferred relationships involving `Graders skill-fired and behaviour` (e.g. with `dispatch-isolated-env behaviour grader (llm)` and `dispatch-isolated-env skill-fired grader (tool_used Skill)`) actually correct?**
  _`Graders skill-fired and behaviour` has 23 INFERRED edges - model-reasoned connections that need verification._

### Low-confidence Hints
_AMBIGUOUS edges — the extractor was unsure. Verify before acting on these._

- **What is the exact relationship between `brainstorming skill` and `Eval case dispatch-isolated-env (known-gap)`?**
  _Edge tagged AMBIGUOUS (relation: conceptually_related_to) - confidence is low._