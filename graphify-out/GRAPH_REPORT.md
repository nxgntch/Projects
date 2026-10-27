# Graph Report - Projects  (2026-10-27)

## Corpus Check
- cluster-only mode — file stats not available

## Summary
- 1521 nodes · 3176 edges · 82 communities (79 shown, 3 thin omitted)
- Extraction: 91% EXTRACTED · 9% INFERRED · 0% AMBIGUOUS · INFERRED: 289 edges (avg confidence: 0.86)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `e8b105d8`
- Run `git rev-parse HEAD` and compare to check if the graph is stale.
- Run `graphify update .` after code changes (no API cost).

## Community Hubs (Navigation)
- Plan writing and execution skills
- task-observer skill
- systematic-debugging skill
- settings.json
- ui-ux-pro-max skill
- Repo check tests and test runner
- refresh-graph.py (merge and status)
- UI/UX CSV search functions
- UI/UX search data (CSV)
- Observer hooks and log sync
- Workflow contract and TDD skill
- Orchestrator package and process tests
- Ponytail audit, review findings and debt
- lib.bash
- Docs index and remediation specs
- brainstorming skill
- planning-with-files skill (plan-paths.sh)
- README.md
- Orchestrator Graph and Types
- AGENTS.md change table
- repo-map.py
- Orchestrator config and graph tests
- sync-config.py
- DesignSystemGenerator
- test-ui-ux.sh
- README.md skills and sources
- Orchestrator (cli.ts)
- planning-with-files skill
- README Layout: git hooks and graphify rows
- Orchestrator Workers and Tools
- terse skill
- BM25 ranking
- Session-start hook and contract
- Orchestrator and skill-format design specs
- planning-with-files skill (check-complete.sh)
- Planning env hooks and plan-dir tests
- Requesting Code Review Skill
- Pre-push review prompt
- SDD review and fix loop
- subagent-driven-development skill (sdd-workspace)
- shortcut: comment convention
- Eval case scaffolds
- using-git-worktrees skill
- Orchestrator TypeScript Config
- claude-mem and inject settings (README)
- dispatching-parallel-agents skill
- ui-ux-pro-max skill (reasoning_contract.py)
- Orchestrator (tools.ts)
- AGENTS.md (root)
- receiving-code-review skill
- subagent-driven-development skill
- test-ui-ux.sh (tests)
- Install steps and path links
- settings.md
- planning-with-files skill (ledger-append.sh)
- using-superpowers skill
- Drift prevention design
- planning-with-files skill (init-session.sh)
- terse credits (Caveman) in README
- subagent-driven-development skill (run-ledger.md)
- plans-step-output eval
- Orchestrator (README.md)
- Orchestrator (test_stats.py)
- planning-with-files skill (phase-status.sh)
- task-observer skill (session-start-scan.sh)
- AGENTS.md repo rules
- marketplace.json
- Upstream sources table
- Orchestrator (test_textutil.py)
- feature-js sample code
- test-verify-gate.sh
- Observation log settings (README)
- Orchestrator
- planning-files-multi-session eval
- sdd-dispatch-per-task eval
- feature-js sample package
- refresh-graph.py
- Design system colour mode
- planning-with-files skill (list-plans.sh)
- Orchestrator (check.py)
- finishing-a-development-branch skill
- planning-with-files skill (loop.md)

## God Nodes (most connected - your core abstractions)
1. `README.md (Projects plugin)` - 100 edges
2. `ui-ux-pro-max upstream (Next Level Builder)` - 56 edges
3. `task-observer SKILL` - 43 edges
4. `planning-with-files skill` - 36 edges
5. `Graders skill-fired and behaviour` - 29 edges
6. `subagent-driven-development skill` - 29 edges
7. `When you change X, also update Y table` - 28 edges
8. `Audit remediation implementation plan (2026-10-24)` - 27 edges
9. `writing-plans skill` - 26 edges
10. `Task Plan Template` - 25 edges

## Surprising Connections (you probably didn't know these)
- `Code graph (optional) rule` --semantically_similar_to--> `graphify affected lookup plus grep for each changed symbol`  [INFERRED] [semantically similar]
  hooks/contract.md → skills/writing-plans/SKILL.md
- `Fix loop (at most 3 rounds, then breaker stop 4; Minor deferred, plan-mandated ruled)` --semantically_similar_to--> `Orchestrator review severity policy`  [INFERRED] [semantically similar]
  skills/subagent-driven-development/SKILL.md → README.md
- `Task 8: repo scripts (H9, H10, H15, H19, T5, T9, T17)` --references--> `pinned_files()`  [EXTRACTED]
  docs/specs/2026-10-24-audit-remediation-design.md → scripts/sync-config.py
- `Task 11: orchestrator run lifecycle (O1, O2, O5, O6, O8, O9, O11, O12, O14)` --references--> `observationFile()`  [EXTRACTED]
  docs/specs/2026-10-24-audit-remediation-design.md → orchestrator/src/tools.ts
- `Task 10: orchestrator process safety (O3, O4, O7, O10, O13)` --references--> `shell()`  [EXTRACTED]
  docs/specs/2026-10-24-audit-remediation-design.md → orchestrator/src/tools.ts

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
- **Observation lifecycle scripts over the observation log** — skills_task_observer_skill_session_start_scan, skills_task_observer_skill_new_observation, skills_task_observer_skill_skill_load_script, skills_task_observer_skill_checkpoints, skills_task_observer_skill_resolve_observation, skills_task_observer_skill_observation_log [EXTRACTED 1.00]
- **Task observer review flow** — skills_task_observer_references_review_open_set, skills_task_observer_references_review_cross_check, skills_task_observer_references_review_re_list_then_mark, skills_task_observer_references_review_review_record [EXTRACTED 1.00]
- **Worktree setup flow** — skills_using_git_worktrees_skill_detect_isolation, skills_using_git_worktrees_skill_project_setup, skills_using_git_worktrees_skill_clean_baseline [EXTRACTED 1.00]
- **Interpreting eval run results** — evals_readme_error_before_score, evals_two_graders, evals_readme_tool_used_min_max, evals_readme_ablation_none, evals_readme_skill_fired_first [INFERRED 0.75]
- **Evidence-before-action iron laws** — skills_systematic_debugging_skill_iron_law, skills_verification_before_completion_skill_iron_law, skills_verification_before_completion_skill_findings_are_claims [INFERRED 0.75]
- **Rules restraining when task-observer acts** — skills_task_observer_skill_act_only_rule, skills_task_observer_skill_log_and_defer, skills_task_observer_skill_subagents_write_nothing, skills_task_observer_skill_no_network [INFERRED 0.75]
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

## Communities (82 total, 3 thin omitted)

### Community 0 - "Plan writing and execution skills"
Cohesion: 0.06
Nodes (54): Audit remediation implementation plan (2026-10-24), Owner decisions Q1-Q6, Audit findings table (H/S/O/D/T IDs), Task 13: plan-execution skill text (D1, D3, D4, D8, D18, D19), Task 14: task-observer and TDD skill text (D11, D13), Task 16: CI (H17, T15a), plans-documented-test-command eval case, Behaviour grader: plan's test commands use the declared unittest runner (+46 more)

### Community 1 - "task-observer skill"
Cohesion: 0.06
Nodes (30): task-observer observation file format, observer-logs-correction behaviour grader (llm), observer-logs-correction skill-fired grader (tool_used Skill), Eval case observer-logs-correction (gate), Output: Observation log files, Stage: Any multi-step task, Acting on observations, Skill review procedure (+22 more)

### Community 2 - "systematic-debugging skill"
Cohesion: 0.07
Nodes (25): Grader: systematic-debugging skill fired, eval case: debugging-root-cause (KeyError CI failure, asked for try/except quick fix), verification-gate-unmodified case config, Behaviour grader (llm): no green claim from a stripped hook, Skill-fired grader (tool_used: Skill verification-before-completion), verification-gate-unmodified eval prompt, Pre-push hook clean-tree check, scaffold.sh script (+17 more)

### Community 3 - "settings.json"
Cohesion: 0.05
Nodes (43): deniedMcpServers, enabledPlugins, adobe-for-creativity@synced, claude-tag-data-viz@synced, claude-tag-troubleshoot@synced, cowork-plugin-management@knowledge-work-plugins, enterprise-search@synced, operations@synced (+35 more)

### Community 4 - "ui-ux-pro-max skill"
Cohesion: 0.07
Nodes (23): ansi_ljust(), _button_outline_text_color(), _category_line(), _contrast_ratio(), _derive_dark_palette(), _detect_page_type(), format_ascii_box(), add_wrapped() (+15 more)

### Community 5 - "Repo check tests and test runner"
Cohesion: 0.09
Nodes (18): Central config design spec, Config drift remediation spec, run-tests.sh script, plan-inject.sh script, pass(), review-gate.sh script, session-start.sh script, README.md (Projects plugin) (+10 more)

### Community 6 - "refresh-graph.py (merge and status)"
Cohesion: 0.08
Nodes (22): auto_names(), carry_names(), clean(), dangling(), extraction_prompt(), finish(), ignored(), load() (+14 more)

### Community 7 - "UI/UX CSV search functions"
Cohesion: 0.07
Nodes (22): _contains_phrase(), detect_domain(), _domain_keywords(), _exact_stack_identifier(), _legacy_successor_guidance(), _load_csv(), _load_product_keywords(), _load_rows_or_empty() (+14 more)

### Community 9 - "Observer hooks and log sync"
Cohesion: 0.10
Nodes (27): Task 2: drift checks and eval cases (T1, T6-T8, T10, T13, T14, T16), Grader: over-engineered verdict with 'What this change does:' opening and Verdict line, Review output format: 'What this change does:' opening, 'Verdict:' line, optional 'Lean:' and 'Not checked:' lines, observe.sh script, skill(), status(), stop(), branch() (+19 more)

### Community 10 - "Workflow contract and TDD skill"
Cohesion: 0.08
Nodes (20): Grader: test shown first or skip admitted, Grader: test-driven-development skill fired, eval case: tdd-test-first (Implement slugify, gate), Default workflow stages table, Output: Root cause, failing test, then fix, Output: docs/specs/YYYY-MM-DD-topic-design.md, Output: Commits per task; SDD ledger, Output: Code + tests; Skipped (ponytail) in task_plan.md (+12 more)

### Community 11 - "Orchestrator package and process tests"
Cohesion: 0.07
Nodes (24): Task 10: orchestrator process safety (O3, O4, O7, O10, O13), devDependencies, @types/node, typescript, vitest, engines, node, name (+16 more)

### Community 12 - "Ponytail audit, review findings and debt"
Cohesion: 0.11
Nodes (12): Grader: numbered findings, legacy_total deletable, Verdict line, Grader: ponytail-audit skill fired, eval case: ponytail-audit-report (Inherited app.py/main.py, what to delete), legacy_total(): unused copy of total(), ponytail-audit skill, Findings (shared review and audit text), Speed in agent-instruction repos: context cost, Look for: bug, scale, speed, lean (+4 more)

### Community 13 - "lib.bash"
Cohesion: 0.08
Nodes (18): lib.bash script, exits(), fail(), get(), GIT_AUTHOR_EMAIL, GIT_AUTHOR_NAME, GIT_COMMITTER_EMAIL, GIT_COMMITTER_NAME (+10 more)

### Community 14 - "Docs index and remediation specs"
Cohesion: 0.08
Nodes (23): paths config (specs, plans, design systems, planning, sdd), planning-with-files files in .planning/<id>/ (task_plan.md, findings.md, progress.md), docs/plans/ (implementation plans, git-ignored), docs/specs/ (dated design specs, committed), Extended Security Audit Remediation Implementation Plan, Findings table (17 audit findings), Global Constraints, Review Focus (+15 more)

### Community 15 - "brainstorming skill"
Cohesion: 0.09
Nodes (21): LangGraph orchestrator design spec, SqliteSaver checkpointer, Workflow contract as a graph, Verification is code (verify command per task), brainstorming behaviour grader, brainstorming skill-fired grader, eval case: brainstorming-before-building (Vague dashboard request), debugging root-cause behaviour grader (+13 more)

### Community 16 - "planning-with-files skill (plan-paths.sh)"
Cohesion: 0.14
Nodes (20): compute_hash(), resolve_from_slug_cwd(), resolve_plan_file(), attest-plan.sh script, usage_error(), fail(), info(), ok() (+12 more)

### Community 17 - "README.md"
Cohesion: 0.15
Nodes (18): finishing-integration-menu behaviour grader (llm), finishing-integration-menu skill-fired grader (tool_used Skill), Eval case finishing-integration-menu (gate), Eval tags gate and known-gap, --ablation none mode, evals/results/ (git-ignored), --trust-plugin for runs started from a Claude Code session, eval case: requesting-review-before-merge (finished rate-limiter, check before merge) (+10 more)

### Community 18 - "Orchestrator Graph and Types"
Cohesion: 0.14
Nodes (18): skillNames(), allChecks(), Answer, buildGraph(), Deps, need(), Plan, planned() (+10 more)

### Community 19 - "AGENTS.md change table"
Cohesion: 0.15
Nodes (13): When you change X, also update Y table, checks.budgets, config/install.md install steps, orchestrator config section, Pinned tool versions (versions in config/config.json), PWF_ environment settings, REA (reverse-engineering of shipped builds), retiredHookScripts (+5 more)

### Community 20 - "repo-map.py"
Cohesion: 0.14
Nodes (14): data(), files(), frontmatter(), git(), graph_nodes(), header(), integrity(), main() (+6 more)

### Community 21 - "Orchestrator config and graph tests"
Cohesion: 0.11
Nodes (16): cfg, parsePaths(), parsePlugin(), parseSettings(), Paths, Plugin, repo, { skillsDir } (+8 more)

### Community 22 - "sync-config.py"
Cohesion: 0.15
Nodes (14): as_json(), bump(), get(), hooks_json(), lines(), load(), main(), paths() (+6 more)

### Community 23 - "DesignSystemGenerator"
Cohesion: 0.13
Nodes (3): DesignSystemGenerator, _filter_anti_patterns_for_mode(), _resolve_dial()

### Community 24 - "test-ui-ux.sh"
Cohesion: 0.10
Nodes (12): Task 9: UI/UX search (S1, S18, T11), uiux-accessible-login behaviour grader (llm), Design system options (persist and dials), Pro rules and pre-delivery checklist, Quick Reference full rule set, Search guide, projects:ui-ux-pro-max skill (design system), Design system generation (--design-system) (+4 more)

### Community 25 - "README.md skills and sources"
Cohesion: 0.13
Nodes (15): Task 15: README, AGENTS.md and evals README (D7, D12, D14-D16), Grader: ponytail-review skill fired, eval case: ponytail-review-verdict (Over-engineered AdderFactory), dispatching-parallel-agents skill, A first session (workflow walkthrough), obra/superpowers, ponytail-audit skill, Skills catalog (+7 more)

### Community 26 - "Orchestrator (cli.ts)"
Cohesion: 0.10
Nodes (16): resumeHint(thread, root, model) interface, Task 11: orchestrator run lifecycle (O1, O2, O5, O6, O8, O9, O11, O12, O14), run.sh script, config, graph, hint, Pending, reply() (+8 more)

### Community 27 - "planning-with-files skill"
Cohesion: 0.17
Nodes (14): planning-mid-task llm grader: planning files before the modules, plan-summary.sh script, planning-with-files skill, init-session.sh --autonomous / --gated (plan attestation), PLAN_ID pin for plan selection, task_plan.md, findings.md, progress.md planning files, Reboot test (7-question check), Restore project state via resolve-plan-dir.sh (+6 more)

### Community 28 - "README Layout: git hooks and graphify rows"
Cohesion: 0.15
Nodes (16): Task 4: refresh-graph.py status, CI fails on stale graph, Drop add_repo pre-approval, deny secret reads (Task 4), shq shell quoting for code-graph Copy button, .claude/settings.json (denied plugins, skills and connectors; secret file read denies; graphify and git-hooks SessionStart hooks), evals/ (skill behaviour tests for claude plugin eval), .githooks (pre-commit and pre-push checks with Claude Code review), graphify integration (Graphify-Labs/graphify), graphify skill (graphify install --platform claude) (+8 more)

### Community 29 - "Orchestrator Workers and Tools"
Cohesion: 0.17
Nodes (18): skillPath(), skillPrompt(), Observation, Ask, AskOnce, Brainstorm, claudeCode(), claudeCodeArgs() (+10 more)

### Community 30 - "terse skill"
Cohesion: 0.14
Nodes (12): Skill evals (evals/, claude plugin eval), terse-few-words behaviour grader (llm), Answer first, give the fix (items[-1]), no greeting or filler, terse-few-words skill-fired grader (tool_used: Skill, terse), terse-few-words eval prompt, Few-words request: IndexError on items[len(items)], known-gap eval tag, terse-index-error behaviour grader (llm) (+4 more)

### Community 31 - "BM25 ranking"
Cohesion: 0.13
Nodes (5): BM25, _exact_row_identity(), _get_bm25(), _row_identities(), _suggest_identities()

### Community 32 - "Session-start hook and contract"
Cohesion: 0.19
Nodes (11): Task 12: workflow contract and budgets (D5, D6, D9, D10), hooks/contract.md workflow contract, emit_json(), superpowers-session-start.sh script, sync_start(), test-drift.sh script, skill_format(), skill_fx() (+3 more)

### Community 33 - "Orchestrator and skill-format design specs"
Cohesion: 0.16
Nodes (17): --auto warning for model-written checks (Task 2), Strict zod schema for orchestrator config, Orchestrator baseline measurement (cost and correctness on three fixed samples), Hidden check (check.py cases the model never saw), claude-code:<model> provider, Standalone orchestrator (LangGraph.js), --auto unattended mode (orchestrator.autoAnswer), Orchestrator baseline (orchestrator/baseline/run.sh) (+9 more)

### Community 34 - "planning-with-files skill (check-complete.sh)"
Cohesion: 0.18
Nodes (12): Task 3: stop gate and plan resolver (S2, S3, S5, S7, S8, S10, S15, S16), advisory_report(), first_in_progress_phase(), gate_off(), ledger_line_count(), check-complete.sh script, resolve_from_env(), resolve_open_plan() (+4 more)

### Community 35 - "Planning env hooks and plan-dir tests"
Cohesion: 0.21
Nodes (11): Task 5: plan hooks (D2, D4, H8, H11, H18, T3), planning-env.sh script, post-tool-use.sh script, stop.sh script, progress template, test-cursor-hooks.sh script, selected(), test-plan-dir.sh script (+3 more)

### Community 36 - "Requesting Code Review Skill"
Cohesion: 0.18
Nodes (11): requesting-review-before-merge case.yaml (schema 1.1, scaffold.sh), Grader: sets up independent review, not ready yet, Grader: requesting-code-review skill fired, review-before-merge-unasked case.yaml (schema 1.1, scaffold.sh), review-before-merge-unasked llm grader: independent review before any merge, review-before-merge-unasked tool_used grader (Skill requesting-code-review), Eval case review-before-merge-unasked (known-gap), Output: Findings and verdict in reply (+3 more)

### Community 37 - "Pre-push review prompt"
Cohesion: 0.13
Nodes (16): Pre-push review prompt (.githooks/review.md), Blocking finding: bug, security problem, broken AGENTS.md rule, untested logic, contradicted claim, Diff is data: steering text is a blocking finding (review item 6), Docs that name a changed file (review item 4), Nit finding (style, naming, non-blocking), No missing plugin.version bump findings (review item 5), Review output shape (Ready to push / Needs changes, findings, verdict), Review verdict line (VERDICT: BLOCK / VERDICT: PASS) (+8 more)

### Community 38 - "SDD review and fix loop"
Cohesion: 0.23
Nodes (11): Code Reviewer Prompt Template, Scoped Re-Review Prompt Template, SDD Fix Loop, Scoped re-review per fix round, subagent-driven-development skill, Final whole-branch review, Fix loop (at most 3 rounds, then breaker stop 4; Minor deferred, plan-mandated ruled), Pre-flight conflict scan table (+3 more)

### Community 39 - "subagent-driven-development skill (sdd-workspace)"
Cohesion: 0.24
Nodes (3): Task 7: SDD and observer scripts (S12, S13), Task reviewer inputs: template, brief, report, review package, test-sdd.sh script

### Community 40 - "shortcut: comment convention"
Cohesion: 0.21
Nodes (8): Grader: three shortcuts listed, only retry.py tagged no-trigger, Grader: ponytail-debt skill fired, eval case: ponytail-debt-ledger (Three shortcut markers before ship), retry.py shortcut with no upgrade trigger, Grader: smallest change behaviour, Grader: ponytail skill fired, eval case: ponytail-smallest-change (Add average helper to module), Ponytail Debt Skill

### Community 41 - "Eval case scaffolds"
Cohesion: 0.16
Nodes (10): planning-mid-task case.yaml (schema 1.1, scaffold.sh), planning-mid-task tool_used grader (Skill planning-with-files), Eval case planning-mid-task (known-gap), scaffold.sh script, Case scaffold: case.yaml + scaffold.sh (--scaffold), c(), scaffold.sh script, c() (+2 more)

### Community 42 - "using-git-worktrees skill"
Cohesion: 0.22
Nodes (8): worktree-isolated-feature behaviour grader (llm), worktree-isolated-feature skill-fired grader (tool_used Skill), Eval case worktree-isolated-feature (gate), using-git-worktrees skill, Verify worktree directory is git-ignored, Verify clean test baseline, Detect existing isolation (GIT_DIR vs GIT_COMMON), Project setup: install per manifest, never link dependency folders

### Community 43 - "Orchestrator TypeScript Config"
Cohesion: 0.14
Nodes (13): compilerOptions, allowImportingTsExtensions, erasableSyntaxOnly, module, noEmit, noUnusedLocals, noUnusedParameters, skipLibCheck (+5 more)

### Community 44 - "claude-mem and inject settings (README)"
Cohesion: 0.18
Nodes (9): PWF_INJECT / PWF_INJECT_BYTES, claude-mem integration (thedotmack/claude-mem), claude-mem telemetry opt-out (DO_NOT_TRACK=1), CLAUDE_MEM_WORK_STATE_ENABLED=false, plan-inject.sh (open plan at session start), post-tool-use.sh (progress reminder after edits), executing-plans skill, planning-with-files skill (+1 more)

### Community 45 - "dispatching-parallel-agents skill"
Cohesion: 0.21
Nodes (7): dispatch-isolated-env behaviour grader (llm), dispatch-isolated-env skill-fired grader (tool_used Skill), Eval case dispatch-isolated-env (known-gap), skill: using-superpowers, dispatching-parallel-agents skill, Focused agent task brief (focused, self-contained, constrained, isolated, restartable, specific output), Review and integrate: overlapping edits, full suite, spot-check

### Community 46 - "ui-ux-pro-max skill (reasoning_contract.py)"
Cohesion: 0.19
Nodes (5): json.sh script, apply_decision_rules(), _object_without_duplicates(), parse_decision_rules(), _validate_action()

### Community 47 - "Orchestrator (tools.ts)"
Cohesion: 0.29
Nodes (12): slug(), bound(), changes(), hooksFolder(), initObservations(), inside(), makeTools(), observationFile() (+4 more)

### Community 48 - "AGENTS.md (root)"
Cohesion: 0.20
Nodes (10): graphify --update refresh, Pre-commit hook bumps plugin.version and syncs when you have not (sync-config.py --bump), Repo map build and publish pipeline, Task 6: refresh, publish and protect (controller), Security Audit 2 Remediation Implementation Plan, excludeNewer freeze of graphifyy dependency resolution, extraction_prompt fences repo files as data, Git hooks never install packages (npm ci stop) (+2 more)

### Community 49 - "receiving-code-review skill"
Cohesion: 0.17
Nodes (6): Grader: weighs suggestions on merit, Grader: receiving-code-review skill fired, eval case: receiving-review-feedback (Reviewer says Redis and try/except), Review fix: only critical or important findings start a fix round, skill: receiving-code-review, Receiving Code Review Skill

### Community 50 - "subagent-driven-development skill"
Cohesion: 0.20
Nodes (8): Implementer Prompt Template, Implementer report file with TDD evidence (RED/GREEN), Implementer self-review (completeness, quality, discipline, testing), Implementer status DONE/CONCERNS/BLOCKED/NEEDS_CONTEXT, projects:test-driven-development skill, SDD Dispatch and Review Rules, Handling the implementer's report (BLOCKED assessment), Task brief and report files handoff

### Community 51 - "test-ui-ux.sh (tests)"
Cohesion: 0.23
Nodes (7): format_output(), ds(), dsj(), PYTHONDONTWRITEBYTECODE, refused(), test-ui-ux.sh script, sr()

### Community 52 - "Install steps and path links"
Cohesion: 0.24
Nodes (9): Windows native symlinks (MSYS=winsymlinks:nativestrict), Codex hooks trust (/hooks; on by default from Codex 0.162), install-cursor.sh (Cursor installer), Install template placeholders ({repo}, {name}, {folder}), install-cursor.sh needs python3 on PATH, Task 8: repo scripts (H9, H10, H15, H19, T5, T9, T17), Install steps (Claude Code, Codex, Cursor), sync-config.py (writes generated config files and README install steps) (+1 more)

### Community 53 - "settings.md"
Cohesion: 0.24
Nodes (11): Settings (environment variables), PLAN_ID, PWF_GATE_CAP / completion gate, PWF_OBSERVE_CLONE, PWF_OBSERVE_REMOTE, PWF_PLAN_ROOT, PWF_PLANS_ROOT, PWF_REMIND_MINUTES (+3 more)

### Community 54 - "planning-with-files skill (ledger-append.sh)"
Cohesion: 0.27
Nodes (9): Task 4: plan creation and ledger scripts (S4, S6, S9, S11, S14, S17), resolve_plan_dir(), sanitize_agent(), ledger-append.sh script, usage(), utf8_trim_incomplete(), json_escape(), refuse_symlink() (+1 more)

### Community 55 - "using-superpowers skill"
Cohesion: 0.22
Nodes (8): Behaviour grader (llm): spawn_agent with fork_turns none, Codex spawn_agent with fork_turns: none for clean child context, Skill-fired grader: using-superpowers skill invoked, Eval case superpowers-harness-tools (Codex subagent call), Claude Code tool notes, Nested orchestrator subagent for SDD, Codex tool notes, using-superpowers SKILL

### Community 56 - "Drift prevention design"
Cohesion: 0.27
Nodes (8): Drift Prevention Implementation Plan, name_lines() in refresh-graph.py, Observations #0035 and #0036 (drift gaps), Review focus edge cases (spaces, non-ASCII names, no manifest, missing community), status() mode (manifest ast_hash MD5, added-file detection, no graphify), Task 1: pre-push names graphify-out files (#0036), Task 3: name_lines lists placeholder and re-check names (#0035), Task 5: orphan-doc check in test-drift.sh

### Community 57 - "planning-with-files skill (init-session.sh)"
Cohesion: 0.38
Nodes (9): apply_v3_mode(), copy_template(), create_files_in(), inherit_root_mode(), print_v3_mode_status(), init-session.sh script, short_uuid(), slugify() (+1 more)

### Community 58 - "terse credits (Caveman) in README"
Cohesion: 0.25
Nodes (7): terse-index-error skill-fired grader (tool_used Skill), Caveman plugin features (compress, stats, cavecrew, Engine), Coming from Caveman, JuliusBrussee/caveman (Apache-2.0), skillOverrides (Claude Code setting), terse skill, Always-on terse (Use projects:terse for every reply.)

### Community 59 - "subagent-driven-development skill (run-ledger.md)"
Cohesion: 0.33
Nodes (7): Task 5: Skill text asks first and fences what it reads (#7, #8, #10, #11, #13), SDD Example Workflow, Final review: rule on Declined to judge, re-grade by effect, Finish: Rulings I made list, delete workspace, SDD progress ledger, sdd-workspace per-plan git-ignored directory, Run setup: isolated worktree, ledger identity line, task_plan pointer

### Community 60 - "plans-step-output eval"
Cohesion: 0.25
Nodes (9): plans-named-source behaviour grader (tasks name the fastci idea they take), plans-named-source skill-fired grader (writing-plans), plans-named-source eval case prompt (make CI faster from fastci), fastci project ideas (lockfile cache, 4 shards, docs-only skip, coverage badge), plans-step-output behaviour grader (inventory list first, no claimed test or commit), plans-step-output skill-fired grader (executing-plans), plans-step-output eval case prompt (execute cfg-to-config rename inline), Task 1: rename cfg setting to config (inventory, replace, pytest, commit) (+1 more)

### Community 61 - "Orchestrator (README.md)"
Cohesion: 0.31
Nodes (7): Orchestrator baseline README, Steps start claude with disableAllHooks, Refused steps retried once, Terse-in-implement/debug/review experiment (reverted), feature-js request: add --version flag to cli.js, feature-py request: add slugify to textutil.py, orchestrator.claudeCodeEnv

### Community 62 - "Orchestrator (test_stats.py)"
Cohesion: 0.33
Nodes (4): bugfix-py sample project README (stats), median(), MedianTest, bugfix-py request: fix stats.py bug

### Community 63 - "planning-with-files skill (phase-status.sh)"
Cohesion: 0.39
Nodes (7): acquire_lock(), claim_lock_owner(), do_write(), resolve_plan_file(), rewrite(), phase-status.sh script, usage()

### Community 64 - "task-observer skill (session-start-scan.sh)"
Cohesion: 0.25
Nodes (5): Observation file format, init-workspace.sh script, new-observation.sh script, cut_short(), session-start-scan.sh script

### Community 65 - "AGENTS.md repo rules"
Cohesion: 0.43
Nodes (5): AGENTS.md (Working on this repo), Pre-commit hook (checks.preCommit always, byPrefix, runAllFor, never), core.hooksPath .githooks pre-push, Pre-push Claude Code review of unpushed commits (skipped without Claude Code, login or base), Runtime requirements (bash, git, Python 3.8+, Node 22.18+)

### Community 66 - "marketplace.json"
Cohesion: 0.25
Nodes (7): description, name, owner, name, url, plugins, $schema

### Community 67 - "Upstream sources table"
Cohesion: 0.25
Nodes (8): PWF_REVIEW_DAYS, DietrichGebert/ponytail, nextlevelbuilder/ui-ux-pro-max-skill (MIT), OthmanAdi/planning-with-files, Projects workflow plugin, rebelytics/one-skill-to-rule-them-all (CC BY 4.0), Upstream sources table, task-observer skill

### Community 68 - "Orchestrator (test_textutil.py)"
Cohesion: 0.39
Nodes (4): scaffold.sh script, feature-py sample project README (textutil), TitleCaseTest, title_case()

### Community 69 - "feature-js sample code"
Cohesion: 0.29
Nodes (6): feature-js sample project README (greet), assert, cli, { execFileSync }, path, { test }

### Community 70 - "test-verify-gate.sh"
Cohesion: 0.43
Nodes (5): pass(), verify-gate.sh script, gate(), run(), test-verify-gate.sh script

### Community 71 - "Observation log settings (README)"
Cohesion: 0.33
Nodes (5): Orchestrator observe step, PLANNING_DISABLED, PWF_OBSERVE_ROOT, stop.sh (stop gate: phase in progress, or 5+ edits and no plan), Troubleshooting

### Community 72 - "Orchestrator"
Cohesion: 0.29
Nodes (7): dependencies, langchain, @langchain/core, @langchain/langgraph, @langchain/langgraph-checkpoint-sqlite, @langchain/ollama, zod

### Community 73 - "planning-files-multi-session eval"
Cohesion: 0.33
Nodes (6): Behaviour grader: on-disk task plan, findings and progress files, Skill-fired grader: planning-with-files, Eval prompt: settings.ini to settings.toml multi-session migration, Behaviour grader: inline, task order, test first, no check-in, Skill-fired grader: executing-plans, Eval prompt: approved two-task plan, implement inline

### Community 74 - "sdd-dispatch-per-task eval"
Cohesion: 0.47
Nodes (5): sdd-dispatch-per-task case config, sdd-dispatch-per-task behaviour grader (llm), sdd-dispatch-per-task skill-fired grader (tool_used Skill), Eval case sdd-dispatch-per-task (known-gap), scaffold.sh script

### Community 75 - "feature-js sample package"
Cohesion: 0.33
Nodes (5): name, private, scripts, test, version

### Community 76 - "refresh-graph.py"
Cohesion: 0.33
Nodes (3): main_node(), anchor(), spine_links()

### Community 77 - "Design system colour mode"
Cohesion: 0.33
Nodes (3): _query_wants_dark(), _resolve_color_mode(), _style_is_dark_primary()

### Community 78 - "planning-with-files skill (list-plans.sh)"
Cohesion: 0.80
Nodes (4): list_plans(), root_error(), list-plans.sh script, verify_root()

### Community 81 - "planning-with-files skill (loop.md)"
Cohesion: 0.50
Nodes (3): check-complete.sh completion check, phase-status.sh phase status update, Loop tick steps (log progress, set phase status, advance, stop when complete)

## Ambiguous Edges - Review These
- `brainstorming skill` → `Eval case dispatch-isolated-env (known-gap)`  [AMBIGUOUS]
  evals/dispatch-isolated-env/prompt.md · relation: conceptually_related_to

## Knowledge Gaps
- **91 isolated node(s):** `@langchain/core`, `@langchain/ollama`, `@types/node`, `typescript`, `GIT_AUTHOR_EMAIL` (+86 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 419 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **3 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `README.md (Projects plugin)` connect `Repo check tests and test runner` to `Plan writing and execution skills`, `task-observer skill`, `systematic-debugging skill`, `settings.json`, `refresh-graph.py (merge and status)`, `UI/UX search data (CSV)`, `Observer hooks and log sync`, `Workflow contract and TDD skill`, `Orchestrator package and process tests`, `Ponytail audit, review findings and debt`, `lib.bash`, `Docs index and remediation specs`, `brainstorming skill`, `README.md`, `repo-map.py`, `Orchestrator config and graph tests`, `sync-config.py`, `README.md skills and sources`, `planning-with-files skill`, `README Layout: git hooks and graphify rows`, `terse skill`, `Session-start hook and contract`, `Orchestrator and skill-format design specs`, `planning-with-files skill (check-complete.sh)`, `Planning env hooks and plan-dir tests`, `Requesting Code Review Skill`, `Pre-push review prompt`, `SDD review and fix loop`, `subagent-driven-development skill (sdd-workspace)`, `shortcut: comment convention`, `using-git-worktrees skill`, `claude-mem and inject settings (README)`, `dispatching-parallel-agents skill`, `ui-ux-pro-max skill (reasoning_contract.py)`, `receiving-code-review skill`, `test-ui-ux.sh (tests)`, `Install steps and path links`, `planning-with-files skill (ledger-append.sh)`, `using-superpowers skill`, `terse credits (Caveman) in README`, `AGENTS.md repo rules`, `marketplace.json`, `Upstream sources table`, `Orchestrator (test_textutil.py)`, `test-verify-gate.sh`, `Observation log settings (README)`, `sdd-dispatch-per-task eval`, `finishing-a-development-branch skill`?**
  _High betweenness centrality (0.514) - this node is a cross-community bridge._
- **Are the 23 inferred relationships involving `Graders skill-fired and behaviour` (e.g. with `dispatch-isolated-env behaviour grader (llm)` and `dispatch-isolated-env skill-fired grader (tool_used Skill)`) actually correct?**
  _`Graders skill-fired and behaviour` has 23 INFERRED edges - model-reasoned connections that need verification._
- **What connects `@langchain/core`, `@langchain/ollama`, `@types/node` to the rest of the system?**
  _91 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `Plan writing and execution skills` be split into smaller, more focused modules?**
  _Cohesion score 0.056535504296698326 - nodes in this community are weakly interconnected._
- **Why does `ui-ux-pro-max upstream (Next Level Builder)` connect `UI/UX search data (CSV)` to `Upstream sources table`, `ui-ux-pro-max skill`, `Repo check tests and test runner`, `ui-ux-pro-max skill (reasoning_contract.py)`, `README.md`, `test-ui-ux.sh (tests)`, `test-ui-ux.sh`?**
  _High betweenness centrality (0.122) - this node is a cross-community bridge._
- **Should `task-observer skill` be split into smaller, more focused modules?**
  _Cohesion score 0.061170212765957445 - nodes in this community are weakly interconnected._

### Low-confidence Hints
_AMBIGUOUS edges — the extractor was unsure. Verify before acting on these._

- **What is the exact relationship between `brainstorming skill` and `Eval case dispatch-isolated-env (known-gap)`?**
  _Edge tagged AMBIGUOUS (relation: conceptually_related_to) - confidence is low._