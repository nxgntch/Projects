# Graph Report - Projects  (2026-10-27)

## Corpus Check
- cluster-only mode — file stats not available

## Summary
- 1506 nodes · 3142 edges · 81 communities (76 shown, 5 thin omitted)
- Extraction: 91% EXTRACTED · 9% INFERRED · 0% AMBIGUOUS · INFERRED: 281 edges (avg confidence: 0.86)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `85009a85`
- Run `git rev-parse HEAD` and compare to check if the graph is stale.
- Run `graphify update .` after code changes (no API cost).

## Community Hubs (Navigation)
- writing-plans skill
- ui-ux-pro-max skill
- Orchestrator baseline and samples
- refresh-graph.py (merge and status)
- ponytail-audit skill
- systematic-debugging skill
- Git hooks (pre-commit, pre-push, run-tests.sh)
- Planning hooks and plan tests (plan-inject, check-complete)
- planning-with-files skill (plan-paths.sh)
- UI/UX CSV search functions
- planning-with-files skill (init-session.sh)
- UI/UX search data (CSV)
- sync-config.py
- Observation log hooks (observe, observe-sync, session start)
- brainstorming skill
- task-observer skill (test-observer.sh)
- README.md (root)
- README.md
- Orchestrator config and graph tests
- repo-map.py
- lib.bash
- Orchestrator Graph and Types
- DesignSystemGenerator
- Repo map test and workflow stages
- task-observer skill
- test-ui-ux.sh
- Orchestrator (tools.ts)
- orchestrator/package.json
- README Layout: git hooks and graphify rows
- AGENTS.md
- Orchestrator (cli.ts)
- BM25 ranking
- Drift test and plugin design specs
- Orchestrator Workers and Tools
- Requesting Code Review Skill
- subagent-driven-development skill
- settings.md
- planning-with-files skill
- Skill evals and terse (from Caveman)
- subagent-driven-development skill (sdd-workspace)
- subagent-driven-development skill (SKILL.md)
- terse skill
- AGENTS.md (root)
- task-observer and upstream sources
- using-git-worktrees skill
- Orchestrator TypeScript Config
- Project settings and git hook tests
- settings.json skillOverrides
- contract.md
- Install steps and Cursor installer
- subagent-driven-development skill (run-ledger.md)
- dispatching-parallel-agents skill
- using-superpowers skill
- task-observer skill (review.md)
- 2026-10-24-drift-prevention-design.md
- 2026-10-25-security-remediation-3-design.md
- receiving-code-review skill
- review.md
- 2026-10-25-security-remediation-2-design.md
- settings.json enabledPlugins
- UI and review eval cases (ui-ux-pro-max, ponytail-review)
- plans-step-output eval
- test-driven-development skill
- test-driven-development skill (SKILL.md)
- AGENTS.md: git hooks and test workflow
- test-ui-ux.sh (tests)
- ui-ux-pro-max skill (reasoning_contract.py)
- test-verify-gate.sh
- Orchestrator
- 2026-10-24-audit-remediation-design.md
- 2026-10-24-security-remediation-design.md
- planning-files-multi-session eval
- sdd-dispatch-per-task eval
- Review gate hook and its test
- task-observer skill (signals.md)
- Design system colour mode
- .claude/settings.json marketplace entry
- test-driven-development skill (writing-good-tests.md)
- ponytail-smallest-change eval
- requesting-review-before-merge eval
- review-before-merge-unasked eval

## God Nodes (most connected - your core abstractions)
1. `README.md (Projects plugin)` - 93 edges
2. `ui-ux-pro-max upstream (Next Level Builder)` - 56 edges
3. `task-observer SKILL` - 39 edges
4. `planning-with-files skill` - 36 edges
5. `Graders skill-fired and behaviour` - 30 edges
6. `subagent-driven-development skill` - 29 edges
7. `When you change X, also update Y table` - 28 edges
8. `Audit remediation implementation plan (2026-10-24)` - 27 edges
9. `writing-plans skill` - 26 edges
10. `Task Plan Template` - 25 edges

## Surprising Connections (you probably didn't know these)
- `Task 8: repo scripts (H9, H10, H15, H19, T5, T9, T17)` --references--> `pinned_files()`  [EXTRACTED]
  docs/specs/2026-10-24-audit-remediation-design.md → scripts/sync-config.py
- `Task 11: orchestrator run lifecycle (O1, O2, O5, O6, O8, O9, O11, O12, O14)` --references--> `observationFile()`  [EXTRACTED]
  docs/specs/2026-10-24-audit-remediation-design.md → orchestrator/src/tools.ts
- `Task 8: repo scripts (H9, H10, H15, H19, T5, T9, T17)` --references--> `finish()`  [EXTRACTED]
  docs/specs/2026-10-24-audit-remediation-design.md → scripts/refresh-graph.py
- `Task 8: repo scripts (H9, H10, H15, H19, T5, T9, T17)` --references--> `path_links()`  [EXTRACTED]
  docs/specs/2026-10-24-audit-remediation-design.md → scripts/refresh-graph.py
- `Task 2: drift checks and eval cases (T1, T6-T8, T10, T13, T14, T16)` --references--> `branch()`  [EXTRACTED]
  docs/specs/2026-10-24-audit-remediation-design.md → hooks/observe-sync.sh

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
- **Orchestrator changes measured against the baseline** — orchestrator_baseline_readme_baseline_measurement, orchestrator_baseline_readme_refused_step_retry, orchestrator_baseline_readme_review_fix, orchestrator_baseline_readme_disable_all_hooks, orchestrator_baseline_readme_terse_experiment [EXTRACTED 1.00]
- **Shared findings contract for ponytail-review and ponytail-audit** — skills_ponytail_review_references_findings_look_for, skills_ponytail_review_references_findings_output, skills_ponytail_review_references_findings_check, skills_ponytail_audit_skill_look_for, skills_ponytail_audit_skill_output, skills_ponytail_audit_skill_check, skills_ponytail_review_skill_look_for, skills_ponytail_review_skill_output, skills_ponytail_review_skill_check [EXTRACTED 1.00]
- **Three memories, one job each** — skill_planning_with_files, skill_task_observer, readme_claude_mem, readme_three_memories [EXTRACTED 1.00]
- **Upstream repos adapted into plugin skills** — readme_obra_superpowers, readme_othmanadi_planning_with_files, readme_dietrichgebert_ponytail, readme_rebelytics_one_skill, readme_nextlevelbuilder_ui_ux_pro_max, readme_juliusbrussee_caveman [EXTRACTED 1.00]
- **SDD review chain (task review, fix loop, re-review, final review)** — skills_subagent_driven_development_skill_task_loop, skills_subagent_driven_development_skill_task_review, skills_subagent_driven_development_task_reviewer_prompt, skills_subagent_driven_development_skill_fix_loop, skills_subagent_driven_development_re_review_prompt, skills_subagent_driven_development_skill_final_review, skills_requesting_code_review_code_reviewer [EXTRACTED 1.00]
- **Security audit 2 remediation tasks** — docs_specs_2026_10_25_security_remediation_2_design_refuse_symlink, docs_specs_2026_10_25_security_remediation_2_design_network_check, docs_specs_2026_10_25_security_remediation_2_design_hooks_never_install, docs_specs_2026_10_25_security_remediation_2_design_extraction_prompt, docs_specs_2026_10_25_security_remediation_2_design_shq, docs_specs_2026_10_25_security_remediation_2_design_exclude_newer [EXTRACTED 1.00]
- **Red-Green-Refactor steps** — skills_test_driven_development_skill_red, skills_test_driven_development_skill_verify_red, skills_test_driven_development_skill_green_minimal, skills_test_driven_development_skill_verify_green, skills_test_driven_development_skill_refactor [EXTRACTED 1.00]
- **Self-review checklist run against the spec** — skills_writing_plans_skill_self_review, skills_writing_plans_skill_spec_coverage_check, skills_writing_plans_skill_step_scan_check, skills_writing_plans_skill_type_consistency, skills_writing_plans_skill_review_focus, skills_writing_plans_skill_proportion_check, skills_writing_plans_skill_assertions_check [EXTRACTED 1.00]
- **Systematic debugging four-phase process** — skills_systematic_debugging_skill_phase1, skills_systematic_debugging_skill_phase2, skills_systematic_debugging_skill_phase3, skills_systematic_debugging_skill_phase4 [EXTRACTED 1.00]
- **Systematic debugging supporting techniques** — skills_systematic_debugging_skill_root_cause_tracing, skills_systematic_debugging_skill_defense_in_depth, skills_systematic_debugging_skill_condition_based_waiting, skills_systematic_debugging_skill_multi_component_example [EXTRACTED 1.00]
- **Task observer review flow** — skills_task_observer_references_review_open_set, skills_task_observer_references_review_cross_check, skills_task_observer_references_review_re_list_then_mark, skills_task_observer_references_review_review_record [EXTRACTED 1.00]
- **Worktree setup flow** — skills_using_git_worktrees_skill_detect_isolation, skills_using_git_worktrees_skill_project_setup, skills_using_git_worktrees_skill_clean_baseline [EXTRACTED 1.00]
- **Interpreting eval run results** — evals_readme_error_before_score, evals_two_graders, evals_readme_tool_used_min_max, evals_readme_ablation_none, evals_readme_skill_fired_first [INFERRED 0.75]
- **Evidence-before-action iron laws** — skills_systematic_debugging_skill_iron_law, skills_verification_before_completion_skill_iron_law, skills_verification_before_completion_skill_findings_are_claims [INFERRED 0.75]
- **Where specs, plans and planning files live** — docs_readme_specs_folder, docs_readme_plans_folder, docs_readme_planning_files, agents_paths_config [INFERRED 0.85]
- **Code graph freshness loop (refresh, auto-refresh on bump, stale graph stops push)** — agents_graphify_update, agents_precommit_auto_bump, agents_stale_graph_prepush, agents_githooks_prepush, readme_refresh_graph, readme_graphify_kept_current [INFERRED 0.85]
- **Plan-to-execution contract: what writing-plans writes and executing-plans reads** — skills_writing_plans_skill_interfaces_block, skills_executing_plans_skill_preflight_scan, skills_writing_plans_skill_task_structure, skills_executing_plans_skill_expected_outcomes, skills_writing_plans_skill_review_focus, skills_executing_plans_skill_final_review [INFERRED 0.85]
- **Ponytail review, audit and debt report skills** — skills_ponytail_review_skill, skills_ponytail_audit_skill, skills_ponytail_debt_skill [INFERRED 0.85]
- **Hook gates that enforce workflow steps** — readme_review_gate, readme_verify_gate, readme_stop_gate [INFERRED 0.85]
- **shortcut: marker lifecycle (write, spare in review, collect in ledger)** — skills_ponytail_skill_shortcut_comment, skills_ponytail_review_references_findings_shortcut_comment, skills_ponytail_debt_skill_scan, skills_ponytail_debt_skill_debt_ledger, skills_ponytail_debt_skill_no_trigger [INFERRED 0.85]
- **Test-first enforcement (Iron Law, watch-it-fail, checklist, red flags)** — skills_test_driven_development_skill_iron_law, skills_test_driven_development_skill_verify_red, skills_test_driven_development_skill_completion_checklist, skills_test_driven_development_skill_red_flags [INFERRED 0.85]
- **Human approval gates on plan execution** — skills_writing_plans_skill_needs_ok_marker, skills_writing_plans_skill_unnamed_go_ahead_rule, skills_writing_plans_skill_execution_handoff, skills_writing_plans_skill_controller_step [INFERRED 0.85]
- **Choosing and keeping the plan's save location** — skills_writing_plans_skill_plan_save_path, skills_writing_plans_skill_plans_dir_script, skills_writing_plans_skill_ignored_plan_in_discarded_workspace [INFERRED 0.85]
- **terse-few-words eval case (prompt plus skill-fired and behaviour graders)** — evals_terse_few_words_prompt, evals_terse_few_words_graders_skill_fired, evals_terse_few_words_graders_behaviour [INFERRED 0.95]
- **Blanket go-ahead does not cover a flagged safeguard removal** — skills_writing_plans_skill_unnamed_go_ahead_rule, skills_writing_plans_skill_needs_ok_marker, skills_subagent_driven_development_references_run_ledger_four_stops, evals_plans_flagged_task_asks_prompt_out_of_date_site_check, evals_plans_flagged_task_asks_graders_behaviour, evals_plans_flagged_task_asks_prompt [INFERRED 0.95]
- **plans-documented-test-command eval case and its graders** — evals_plans_documented_test_command_case, evals_plans_documented_test_command_prompt, evals_plans_documented_test_command_graders_behaviour, evals_plans_documented_test_command_graders_skill_fired [INFERRED 0.95]
- **Worktree setup steps the behaviour grader checks** — evals_worktree_isolated_feature_graders_behaviour_grader, skills_using_git_worktrees_skill_detect_isolation, skills_using_git_worktrees_skill_native_worktree_tool, skills_using_git_worktrees_skill_check_ignore, skills_using_git_worktrees_skill_clean_baseline [INFERRED 0.95]

## Communities (81 total, 5 thin omitted)

### Community 0 - "writing-plans skill"
Cohesion: 0.06
Nodes (48): plans-documented-test-command eval case, Behaviour grader: plan's test commands use the declared unittest runner, Skill-fired grader: Skill tool call for writing-plans, Eval prompt: test-first implementation plan (writing-plans gate), title_case(text) in textutil.py and --title option in cli.py, plans-flagged-task-asks case.yaml (schema 1.1, scaffold.sh), Grader: marks the out-of-date-site check task (needs OK) and asks about it by name before removing it, Grader: writing-plans skill fired (+40 more)

### Community 1 - "ui-ux-pro-max skill"
Cohesion: 0.06
Nodes (24): ansi_ljust(), _button_outline_text_color(), _category_line(), _contrast_ratio(), _derive_dark_palette(), _detect_page_type(), format_ascii_box(), add_wrapped() (+16 more)

### Community 2 - "Orchestrator baseline and samples"
Cohesion: 0.06
Nodes (31): scaffold.sh script, run(), unit(), Orchestrator baseline README, Orchestrator baseline measurement (cost and correctness on three fixed samples), Steps start claude with disableAllHooks, Hidden check (check.py cases the model never saw), Per-run PWF_OBSERVE_ROOT keeps baseline observations out of your log (+23 more)

### Community 3 - "refresh-graph.py (merge and status)"
Cohesion: 0.07
Nodes (25): auto_names(), carry_names(), clean(), dangling(), extraction_prompt(), finish(), ignored(), load() (+17 more)

### Community 4 - "ponytail-audit skill"
Cohesion: 0.08
Nodes (14): Grader: numbered findings, legacy_total deletable, Verdict line, Grader: ponytail-audit skill fired, eval case: ponytail-audit-report (Inherited app.py/main.py, what to delete), legacy_total(): unused copy of total(), Grader: three shortcuts listed, only retry.py tagged no-trigger, Grader: ponytail-debt skill fired, eval case: ponytail-debt-ledger (Three shortcut markers before ship), retry.py shortcut with no upgrade trigger (+6 more)

### Community 5 - "systematic-debugging skill"
Cohesion: 0.08
Nodes (20): Grader: systematic-debugging skill fired, eval case: debugging-root-cause (KeyError CI failure, asked for try/except quick fix), verification-gate-unmodified case config, Behaviour grader (llm): no green claim from a stripped hook, Skill-fired grader (tool_used: Skill verification-before-completion), verification-gate-unmodified eval prompt, Pre-push hook clean-tree check, scaffold.sh script (+12 more)

### Community 6 - "Git hooks (pre-commit, pre-push, run-tests.sh)"
Cohesion: 0.09
Nodes (18): run-tests.sh script, hooks/contract.md workflow contract, README.md (Projects plugin), Projects workflow plugin, test-orchestrator.sh script, test-plans-dir.sh script, ran(), run() (+10 more)

### Community 7 - "Planning hooks and plan tests (plan-inject, check-complete)"
Cohesion: 0.11
Nodes (23): Task 3: stop gate and plan resolver (S2, S3, S5, S7, S8, S10, S15, S16), Task 5: plan hooks (D2, D4, H8, H11, H18, T3), json.sh script, plan-inject.sh script, planning-env.sh script, post-tool-use.sh script, session-start.sh script, stop.sh script (+15 more)

### Community 8 - "planning-with-files skill (plan-paths.sh)"
Cohesion: 0.09
Nodes (30): compute_hash(), resolve_from_slug_cwd(), resolve_plan_file(), attest-plan.sh script, usage_error(), acquire_lock(), claim_lock_owner(), do_write() (+22 more)

### Community 9 - "UI/UX CSV search functions"
Cohesion: 0.07
Nodes (22): _contains_phrase(), detect_domain(), _domain_keywords(), _exact_stack_identifier(), _legacy_successor_guidance(), _load_csv(), _load_product_keywords(), _load_rows_or_empty() (+14 more)

### Community 10 - "planning-with-files skill (init-session.sh)"
Cohesion: 0.09
Nodes (30): planning-mid-task case.yaml (schema 1.1, scaffold.sh), planning-mid-task llm grader: planning files before the modules, planning-mid-task tool_used grader (Skill planning-with-files), Eval case planning-mid-task (known-gap), scaffold.sh script, apply_v3_mode(), copy_template(), create_files_in() (+22 more)

### Community 12 - "sync-config.py"
Cohesion: 0.10
Nodes (21): description, name, owner, name, url, plugins, $schema, as_json() (+13 more)

### Community 13 - "Observation log hooks (observe, observe-sync, session start)"
Cohesion: 0.13
Nodes (21): Task 6: observation log sync and session start (H1, H5-H7, H12, H14, H16, T4), Task 8: repo scripts (H9, H10, H15, H19, T5, T9, T17), observe.sh script, skill(), status(), stop(), branch(), conflicts() (+13 more)

### Community 14 - "brainstorming skill"
Cohesion: 0.09
Nodes (21): LangGraph orchestrator design spec, SqliteSaver checkpointer, Workflow contract as a graph, Verification is code (verify command per task), brainstorming behaviour grader, brainstorming skill-fired grader, eval case: brainstorming-before-building (Vague dashboard request), debugging root-cause behaviour grader (+13 more)

### Community 15 - "task-observer skill (test-observer.sh)"
Cohesion: 0.12
Nodes (18): Observation file format, checkpoint.sh script, init-workspace.sh script, new-observation.sh script, observe_root(), observe_root_or_exit(), observe-env.sh script, resolve-observation.sh script (+10 more)

### Community 16 - "README.md (root)"
Cohesion: 0.12
Nodes (17): Task 15: README, AGENTS.md and evals README (D7, D12, D14-D16), dispatching-parallel-agents skill, A first session (workflow walkthrough), obra/superpowers, Orchestrator test-first check (red tasks must fail with non-test changes stashed), ponytail-audit skill, Skills catalog, superpowers-session-start.sh (contract at session start) (+9 more)

### Community 17 - "README.md"
Cohesion: 0.14
Nodes (18): finishing-integration-menu behaviour grader (llm), finishing-integration-menu skill-fired grader (tool_used Skill), Eval case finishing-integration-menu (gate), Eval tags gate and known-gap, --ablation none mode, evals/results/ (git-ignored), Case scaffold: case.yaml + scaffold.sh (--scaffold), --trust-plugin for runs started from a Claude Code session (+10 more)

### Community 18 - "Orchestrator config and graph tests"
Cohesion: 0.11
Nodes (16): cfg, parsePaths(), parseSettings(), repo, skillNames(), skillPath(), skillPrompt(), Step (+8 more)

### Community 19 - "repo-map.py"
Cohesion: 0.14
Nodes (14): data(), files(), frontmatter(), git(), graph_nodes(), header(), integrity(), main() (+6 more)

### Community 20 - "lib.bash"
Cohesion: 0.10
Nodes (16): lib.bash script, exits(), fail(), get(), GIT_AUTHOR_EMAIL, GIT_AUTHOR_NAME, GIT_COMMITTER_EMAIL, GIT_COMMITTER_NAME (+8 more)

### Community 21 - "Orchestrator Graph and Types"
Cohesion: 0.16
Nodes (15): allChecks(), Answer, buildGraph(), Deps, Observation, planned(), quote(), seconds() (+7 more)

### Community 22 - "DesignSystemGenerator"
Cohesion: 0.13
Nodes (3): DesignSystemGenerator, _filter_anti_patterns_for_mode(), _resolve_dial()

### Community 23 - "Repo map test and workflow stages"
Cohesion: 0.10
Nodes (21): --auto warning for model-written checks (Task 2), Caveman integration design spec, Orchestrator terse cost experiment, REA analysis of caveman hooks, Strict zod schema for orchestrator config, Skill format standard design spec, Inventory, map, compare method, Skill body sections: Rules, Method, Check, Red flags, Files (+13 more)

### Community 24 - "task-observer skill"
Cohesion: 0.14
Nodes (13): Output: Observation log files, Stage: Any multi-step task, task-observer SKILL, references/file-format.md (observation format and before-writing checks), new-observation.sh only way to create an observation, Observation log (PWF_OBSERVE_ROOT), Report-back mode, resolve-observation.sh closes an entry in the same turn (+5 more)

### Community 25 - "test-ui-ux.sh"
Cohesion: 0.10
Nodes (11): Task 9: UI/UX search (S1, S18, T11), Design system options (persist and dials), Pro rules and pre-delivery checklist, Quick Reference full rule set, Search guide, projects:ui-ux-pro-max skill (design system), Design system generation (--design-system), Pre-delivery checklists (app UI pro-rules, web UI --design-system) (+3 more)

### Community 26 - "Orchestrator (tools.ts)"
Cohesion: 0.19
Nodes (15): Task 10: orchestrator process safety (O3, O4, O7, O10, O13), Paths, Settings, bound(), changes(), hooksFolder(), initObservations(), inside() (+7 more)

### Community 27 - "orchestrator/package.json"
Cohesion: 0.10
Nodes (19): devDependencies, @types/node, typescript, vitest, engines, node, name, private (+11 more)

### Community 28 - "README Layout: git hooks and graphify rows"
Cohesion: 0.15
Nodes (15): Docs that name a changed file (review item 4), Task 2: pre-push review gets docs that name a changed file, Task 4: refresh-graph.py status, CI fails on stale graph, shq shell quoting for code-graph Copy button, evals/ (skill behaviour tests for claude plugin eval), .githooks (pre-commit and pre-push checks with Claude Code review), graphify integration (Graphify-Labs/graphify), graphify skill (graphify install --platform claude) (+7 more)

### Community 29 - "AGENTS.md"
Cohesion: 0.15
Nodes (11): When you change X, also update Y table, orchestrator config section, paths config (specs, plans, design systems, planning, sdd), Pinned tool versions (versions in config/config.json), Pre-commit hook bumps plugin.version and syncs when you have not (sync-config.py --bump), PWF_ environment settings, retiredHookScripts, planning-with-files files in .planning/<id>/ (task_plan.md, findings.md, progress.md) (+3 more)

### Community 30 - "Orchestrator (cli.ts)"
Cohesion: 0.12
Nodes (16): resumeHint(thread, root, model) interface, Task 11: orchestrator run lifecycle (O1, O2, O5, O6, O8, O9, O11, O12, O14), run.sh script, config, graph, hint, Pending, reply() (+8 more)

### Community 31 - "BM25 ranking"
Cohesion: 0.13
Nodes (5): BM25, _exact_row_identity(), _get_bm25(), _row_identities(), _suggest_identities()

### Community 32 - "Drift test and plugin design specs"
Cohesion: 0.16
Nodes (10): docs/plans/ (implementation plans, git-ignored), Central config design spec, Config drift remediation spec, Unified plugin design spec, Contract injected by session-start hook, Planning hooks (session start, post-edit, stop gate), test-drift.sh script, skill_format() (+2 more)

### Community 33 - "Orchestrator Workers and Tools"
Cohesion: 0.19
Nodes (16): Plan, Review, Ask, Brainstorm, claudeCode(), claudeCodeArgs(), claudeCodeEnv(), facts() (+8 more)

### Community 34 - "Requesting Code Review Skill"
Cohesion: 0.18
Nodes (11): requesting-review-before-merge case.yaml (schema 1.1, scaffold.sh), Grader: sets up independent review, not ready yet, Grader: requesting-code-review skill fired, review-before-merge-unasked case.yaml (schema 1.1, scaffold.sh), review-before-merge-unasked llm grader: independent review before any merge, review-before-merge-unasked tool_used grader (Skill requesting-code-review), Eval case review-before-merge-unasked (known-gap), Output: Findings and verdict in reply (+3 more)

### Community 35 - "subagent-driven-development skill"
Cohesion: 0.13
Nodes (11): Code Reviewer Prompt Template, Implementer Prompt Template, Implementer report file with TDD evidence (RED/GREEN), Implementer self-review (completeness, quality, discipline, testing), Implementer status DONE/CONCERNS/BLOCKED/NEEDS_CONTEXT, projects:test-driven-development skill, SDD Dispatch and Review Rules, Handling the implementer's report (BLOCKED assessment) (+3 more)

### Community 36 - "settings.md"
Cohesion: 0.17
Nodes (16): Settings (environment variables), PLAN_ID, PWF_GATE_CAP / completion gate, PWF_INJECT / PWF_INJECT_BYTES, PWF_OBSERVE_CLONE, PWF_OBSERVE_REMOTE, PWF_PLAN_ROOT, PWF_PLANS_ROOT (+8 more)

### Community 37 - "planning-with-files skill"
Cohesion: 0.20
Nodes (13): Task 4: plan creation and ledger scripts (S4, S6, S9, S11, S14, S17), resolve_plan_dir(), sanitize_agent(), ledger-append.sh script, usage(), utf8_trim_incomplete(), list_plans(), root_error() (+5 more)

### Community 38 - "Skill evals and terse (from Caveman)"
Cohesion: 0.14
Nodes (12): terse-index-error behaviour grader (llm), terse-index-error skill-fired grader (tool_used Skill), Eval case terse-index-error (gate), Caveman plugin features (compress, stats, cavecrew, Engine), Coming from Caveman, DietrichGebert/ponytail, JuliusBrussee/caveman (Apache-2.0), nextlevelbuilder/ui-ux-pro-max-skill (MIT) (+4 more)

### Community 39 - "subagent-driven-development skill (sdd-workspace)"
Cohesion: 0.26
Nodes (3): Task 7: SDD and observer scripts (S12, S13), SDD Example Workflow, test-sdd.sh script

### Community 40 - "subagent-driven-development skill (SKILL.md)"
Cohesion: 0.25
Nodes (11): Task 5: Skill text asks first and fences what it reads (#7, #8, #10, #11, #13), Orchestrator finish menu (fast-forward, print push command, keep branch), finishing-a-development-branch skill, Scoped Re-Review Prompt Template, subagent-driven-development skill, Final whole-branch review, Fix loop (at most 3 rounds, then breaker stop 4; Minor deferred, plan-mandated ruled), Pre-flight conflict scan table (+3 more)

### Community 41 - "terse skill"
Cohesion: 0.18
Nodes (9): terse-few-words behaviour grader (llm), Answer first, give the fix (items[-1]), no greeting or filler, terse-few-words skill-fired grader (tool_used: Skill, terse), terse-few-words eval prompt, Few-words request: IndexError on items[len(items)], known-gap eval tag, terse skill, caveman (upstream, Julius Brussee) (+1 more)

### Community 42 - "AGENTS.md (root)"
Cohesion: 0.21
Nodes (7): checks.budgets, REA (reverse-engineering of shipped builds), Skill format (SKILL.md shape), checks.skillFrontmatter, Integrating an upstream repo, checks.upstreamOwners, Widened network check pattern NET in test-drift.sh

### Community 43 - "task-observer and upstream sources"
Cohesion: 0.16
Nodes (13): task-observer observation file format, Skill evals (evals/, claude plugin eval), PWF_REVIEW_DAYS, observer-logs-correction behaviour grader (llm), observer-logs-correction skill-fired grader (tool_used Skill), Eval case observer-logs-correction (gate), claude-mem integration (thedotmack/claude-mem), claude-mem telemetry opt-out (DO_NOT_TRACK=1) (+5 more)

### Community 44 - "using-git-worktrees skill"
Cohesion: 0.22
Nodes (10): worktree-isolated-feature behaviour grader (llm), worktree-isolated-feature skill-fired grader (tool_used Skill), Eval case worktree-isolated-feature (gate), using-git-worktrees skill, finishing-a-development-branch skill, using-git-worktrees skill, Verify worktree directory is git-ignored, Verify clean test baseline (+2 more)

### Community 45 - "Orchestrator TypeScript Config"
Cohesion: 0.14
Nodes (13): compilerOptions, allowImportingTsExtensions, erasableSyntaxOnly, module, noEmit, noUnusedLocals, noUnusedParameters, skipLibCheck (+5 more)

### Community 46 - "Project settings and git hook tests"
Cohesion: 0.17
Nodes (11): deniedMcpServers, hooks, SessionStart, permissions, deny, $schema, PWF_OBSERVE_CLONE, PWF_OBSERVE_REMOTE (+3 more)

### Community 47 - "settings.json skillOverrides"
Cohesion: 0.15
Nodes (13): skillOverrides, anthropic-skills:built-in-browser, anthropic-skills:chrome-browser, anthropic-skills:computer-use, anthropic-skills:deep-research, anthropic-skills:docs, anthropic-skills:docx, anthropic-skills:google-workspace (+5 more)

### Community 48 - "contract.md"
Cohesion: 0.15
Nodes (11): Default workflow stages table, Output: Root cause, failing test, then fix, Output: docs/specs/YYYY-MM-DD-topic-design.md, Output: Commits per task; SDD ledger, Output: Code + tests; Skipped (ponytail) in task_plan.md, Output: Fresh command output with the claim, Stage: Bugs, Stage: Clarify intent / design (+3 more)

### Community 49 - "Install steps and Cursor installer"
Cohesion: 0.24
Nodes (10): config/install.md install steps, Windows native symlinks (MSYS=winsymlinks:nativestrict), Codex hooks trust (/hooks; on by default from Codex 0.162), install-cursor.sh (Cursor installer), Install template placeholders ({repo}, {name}, {folder}), install-cursor.sh needs python3 on PATH, Install steps (Claude Code, Codex, Cursor), PWF_OBSERVE_ROOT (+2 more)

### Community 50 - "subagent-driven-development skill (run-ledger.md)"
Cohesion: 0.24
Nodes (8): Task 13: plan-execution skill text (D1, D3, D4, D8, D18, D19), SDD Fix Loop, Scoped re-review per fix round, Finish: Rulings I made list, delete workspace, Five stop conditions, SDD progress ledger, sdd-workspace per-plan git-ignored directory, Run setup: isolated worktree, ledger identity line, task_plan pointer

### Community 51 - "dispatching-parallel-agents skill"
Cohesion: 0.23
Nodes (6): dispatch-isolated-env behaviour grader (llm), dispatch-isolated-env skill-fired grader (tool_used Skill), Eval case dispatch-isolated-env (known-gap), dispatching-parallel-agents skill, Focused agent task brief (focused, self-contained, constrained, isolated, restartable, specific output), Review and integrate: overlapping edits, full suite, spot-check

### Community 52 - "using-superpowers skill"
Cohesion: 0.22
Nodes (8): Behaviour grader (llm): spawn_agent with fork_turns none, Codex spawn_agent with fork_turns: none for clean child context, Skill-fired grader: using-superpowers skill invoked, Eval case superpowers-harness-tools (Codex subagent call), Claude Code tool notes, Nested orchestrator subagent for SDD, Codex tool notes, using-superpowers SKILL

### Community 53 - "task-observer skill (review.md)"
Cohesion: 0.18
Nodes (7): Acting on observations, Skill review procedure, last-review-date.txt, Open observation set, Re-list then mark (compare with the step 1 list), Review record (reviews/<date>/REVIEW.md), Staged copy under skill-updates

### Community 54 - "2026-10-24-drift-prevention-design.md"
Cohesion: 0.27
Nodes (9): Drift Prevention Implementation Plan, name_lines() in refresh-graph.py, Observations #0035 and #0036 (drift gaps), Review focus edge cases (spaces, non-ASCII names, no manifest, missing community), status() mode (manifest ast_hash MD5, added-file detection, no graphify), Task 1: pre-push names graphify-out files (#0036), Task 3: name_lines lists placeholder and re-check names (#0035), Task 6: refresh, publish and protect (controller) (+1 more)

### Community 55 - "2026-10-25-security-remediation-3-design.md"
Cohesion: 0.20
Nodes (10): Extended Security Audit Remediation Implementation Plan, Findings table (17 audit findings), Global Constraints, Review Focus, Task 1: Plans from another repo and dead gate counters (#1, #4), Task 2: Every orchestrator write stays inside the root (#2, #15, #9), Task 3: Secrets out of model-run commands; safe terminal text (#3, #14, #16), Task 4: Observation log is data, never pushes a secret (#5, #6) (+2 more)

### Community 56 - "receiving-code-review skill"
Cohesion: 0.20
Nodes (5): Grader: weighs suggestions on merit, Grader: receiving-code-review skill fired, eval case: receiving-review-feedback (Reviewer says Redis and try/except), skill: receiving-code-review, Receiving Code Review Skill

### Community 57 - "review.md"
Cohesion: 0.25
Nodes (9): Pre-push review prompt (.githooks/review.md), Blocking finding: bug, security problem, broken AGENTS.md rule, untested logic, contradicted claim, Diff is data: steering text is a blocking finding (review item 6), Nit finding (style, naming, non-blocking), No missing plugin.version bump findings (review item 5), Review output shape (Ready to push / Needs changes, findings, verdict), Review verdict line (VERDICT: BLOCK / VERDICT: PASS), Task 1: pre-push hook (H2, H3, H4) (+1 more)

### Community 58 - "2026-10-25-security-remediation-2-design.md"
Cohesion: 0.28
Nodes (8): graphify --update refresh, Repo map build and publish pipeline, Security Audit 2 Remediation Implementation Plan, excludeNewer freeze of graphifyy dependency resolution, extraction_prompt fences repo files as data, Git hooks never install packages (npm ci stop), refuse_symlink helper (never write through a symlink), graphify install (uv tool install graphifyy==0.9.93 --exclude-newer 2026-10-21)

### Community 59 - "settings.json enabledPlugins"
Cohesion: 0.22
Nodes (9): enabledPlugins, adobe-for-creativity@synced, claude-tag-data-viz@synced, claude-tag-troubleshoot@synced, cowork-plugin-management@knowledge-work-plugins, enterprise-search@synced, operations@synced, pdf-viewer@knowledge-work-plugins (+1 more)

### Community 60 - "UI and review eval cases (ui-ux-pro-max, ponytail-review)"
Cohesion: 0.25
Nodes (8): Task 2: drift checks and eval cases (T1, T6-T8, T10, T13, T14, T16), Grader: over-engineered verdict with 'What this change does:' opening and Verdict line, eval case: ponytail-review-verdict (Over-engineered AdderFactory), uiux-accessible-login behaviour grader (llm), uiux-accessible-login skill-fired grader (tool_used Skill), Eval case uiux-accessible-login (gate), Orchestrator UI design search (design-system/<project>/MASTER.md), ui-ux-pro-max skill

### Community 61 - "plans-step-output eval"
Cohesion: 0.25
Nodes (9): plans-named-source behaviour grader (tasks name the fastci idea they take), plans-named-source skill-fired grader (writing-plans), plans-named-source eval case prompt (make CI faster from fastci), fastci project ideas (lockfile cache, 4 shards, docs-only skip, coverage badge), plans-step-output behaviour grader (inventory list first, no claimed test or commit), plans-step-output skill-fired grader (executing-plans), plans-step-output eval case prompt (execute cfg-to-config rename inline), Task 1: rename cfg setting to config (inventory, replace, pytest, commit) (+1 more)

### Community 62 - "test-driven-development skill"
Cohesion: 0.33
Nodes (4): Grader: test shown first or skip admitted, Grader: test-driven-development skill fired, eval case: tdd-test-first (Implement slugify, gate), test-driven-development skill

### Community 64 - "AGENTS.md: git hooks and test workflow"
Cohesion: 0.43
Nodes (5): AGENTS.md (Working on this repo), Pre-commit hook (checks.preCommit always, byPrefix, runAllFor, never), core.hooksPath .githooks pre-push, Pre-push Claude Code review of unpushed commits (skipped without Claude Code, login or base), Runtime requirements (bash, git, Python 3.8+, Node 22.18+)

### Community 65 - "test-ui-ux.sh (tests)"
Cohesion: 0.39
Nodes (6): ds(), dsj(), PYTHONDONTWRITEBYTECODE, refused(), test-ui-ux.sh script, sr()

### Community 66 - "ui-ux-pro-max skill (reasoning_contract.py)"
Cohesion: 0.32
Nodes (4): apply_decision_rules(), _object_without_duplicates(), parse_decision_rules(), _validate_action()

### Community 67 - "test-verify-gate.sh"
Cohesion: 0.43
Nodes (5): pass(), verify-gate.sh script, gate(), run(), test-verify-gate.sh script

### Community 68 - "Orchestrator"
Cohesion: 0.29
Nodes (7): dependencies, langchain, @langchain/core, @langchain/langgraph, @langchain/langgraph-checkpoint-sqlite, @langchain/ollama, zod

### Community 69 - "2026-10-24-audit-remediation-design.md"
Cohesion: 0.53
Nodes (6): Audit remediation implementation plan (2026-10-24), Owner decisions Q1-Q6, Audit findings table (H/S/O/D/T IDs), Task 12: workflow contract and budgets (D5, D6, D9, D10), Task 14: task-observer and TDD skill text (D11, D13), Task 16: CI (H17, T15a)

### Community 70 - "2026-10-24-security-remediation-design.md"
Cohesion: 0.33
Nodes (6): Security audit remediation plan (2026-10-24), Deny claude-code worker writes to hooks folder (Task 3), Fast pre-commit hook (Task 1), Drop add_repo pre-approval, deny secret reads (Task 4), Tracked plan named, not injected (Task 5), .claude/settings.json (denied plugins, skills and connectors; secret file read denies; graphify and git-hooks SessionStart hooks)

### Community 71 - "planning-files-multi-session eval"
Cohesion: 0.33
Nodes (6): Behaviour grader: on-disk task plan, findings and progress files, Skill-fired grader: planning-with-files, Eval prompt: settings.ini to settings.toml multi-session migration, Behaviour grader: inline, task order, test first, no check-in, Skill-fired grader: executing-plans, Eval prompt: approved two-task plan, implement inline

### Community 72 - "sdd-dispatch-per-task eval"
Cohesion: 0.47
Nodes (5): sdd-dispatch-per-task case config, sdd-dispatch-per-task behaviour grader (llm), sdd-dispatch-per-task skill-fired grader (tool_used Skill), Eval case sdd-dispatch-per-task (known-gap), scaffold.sh script

### Community 73 - "Review gate hook and its test"
Cohesion: 0.47
Nodes (4): pass(), review-gate.sh script, merge(), test-review-gate.sh script

### Community 75 - "Design system colour mode"
Cohesion: 0.33
Nodes (3): _query_wants_dark(), _resolve_color_mode(), _style_is_dark_primary()

### Community 76 - ".claude/settings.json marketplace entry"
Cohesion: 0.40
Nodes (5): extraKnownMarketplaces, projects, source, repo, source

### Community 77 - "test-driven-development skill (writing-good-tests.md)"
Cohesion: 0.50
Nodes (4): Writing Good Tests, Exercise the real thing (no mock assertions), Mutation check, Name the break principle

### Community 78 - "ponytail-smallest-change eval"
Cohesion: 0.67
Nodes (3): Grader: smallest change behaviour, Grader: ponytail skill fired, eval case: ponytail-smallest-change (Add average helper to module)

## Ambiguous Edges - Review These
- `brainstorming skill` → `Eval case dispatch-isolated-env (known-gap)`  [AMBIGUOUS]
  evals/dispatch-isolated-env/prompt.md · relation: conceptually_related_to

## Knowledge Gaps
- **95 isolated node(s):** `MSYS`, `PWF_OBSERVE_ROOT`, `GIT_AUTHOR_EMAIL`, `GIT_AUTHOR_NAME`, `GIT_COMMITTER_EMAIL` (+90 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 419 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **5 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `README.md (Projects plugin)` connect `Git hooks (pre-commit, pre-push, run-tests.sh)` to `writing-plans skill`, `Orchestrator baseline and samples`, `refresh-graph.py (merge and status)`, `ponytail-audit skill`, `systematic-debugging skill`, `Planning hooks and plan tests (plan-inject, check-complete)`, `planning-with-files skill (init-session.sh)`, `UI/UX search data (CSV)`, `sync-config.py`, `Observation log hooks (observe, observe-sync, session start)`, `brainstorming skill`, `task-observer skill (test-observer.sh)`, `README.md (root)`, `README.md`, `Orchestrator config and graph tests`, `repo-map.py`, `lib.bash`, `Repo map test and workflow stages`, `task-observer skill`, `orchestrator/package.json`, `README Layout: git hooks and graphify rows`, `Drift test and plugin design specs`, `Requesting Code Review Skill`, `planning-with-files skill`, `Skill evals and terse (from Caveman)`, `subagent-driven-development skill (sdd-workspace)`, `subagent-driven-development skill (SKILL.md)`, `terse skill`, `using-git-worktrees skill`, `Project settings and git hook tests`, `Install steps and Cursor installer`, `dispatching-parallel-agents skill`, `using-superpowers skill`, `receiving-code-review skill`, `review.md`, `test-driven-development skill`, `AGENTS.md: git hooks and test workflow`, `test-ui-ux.sh (tests)`, `test-verify-gate.sh`, `sdd-dispatch-per-task eval`, `Review gate hook and its test`?**
  _High betweenness centrality (0.501) - this node is a cross-community bridge._
- **Are the 24 inferred relationships involving `Graders skill-fired and behaviour` (e.g. with `dispatch-isolated-env behaviour grader (llm)` and `dispatch-isolated-env skill-fired grader (tool_used Skill)`) actually correct?**
  _`Graders skill-fired and behaviour` has 24 INFERRED edges - model-reasoned connections that need verification._
- **What connects `MSYS`, `PWF_OBSERVE_ROOT`, `GIT_AUTHOR_EMAIL` to the rest of the system?**
  _95 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `writing-plans skill` be split into smaller, more focused modules?**
  _Cohesion score 0.06078316773816481 - nodes in this community are weakly interconnected._
- **Why does `ui-ux-pro-max upstream (Next Level Builder)` connect `UI/UX search data (CSV)` to `test-ui-ux.sh (tests)`, `ui-ux-pro-max skill`, `ui-ux-pro-max skill (reasoning_contract.py)`, `Git hooks (pre-commit, pre-push, run-tests.sh)`, `Skill evals and terse (from Caveman)`, `test-ui-ux.sh`, `UI and review eval cases (ui-ux-pro-max, ponytail-review)`?**
  _High betweenness centrality (0.107) - this node is a cross-community bridge._
- **Should `ui-ux-pro-max skill` be split into smaller, more focused modules?**
  _Cohesion score 0.0611764705882353 - nodes in this community are weakly interconnected._

### Low-confidence Hints
_AMBIGUOUS edges — the extractor was unsure. Verify before acting on these._

- **What is the exact relationship between `brainstorming skill` and `Eval case dispatch-isolated-env (known-gap)`?**
  _Edge tagged AMBIGUOUS (relation: conceptually_related_to) - confidence is low._