# Graph Report - wt  (2026-12-23)

## Corpus Check
- cluster-only mode — file stats not available

## Summary
- 1519 nodes · 2952 edges · 106 communities (91 shown, 15 thin omitted)
- Extraction: 95% EXTRACTED · 5% INFERRED · 0% AMBIGUOUS · INFERRED: 135 edges (avg confidence: 0.8)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `d5d5fbd4`
- Check it: `python3 scripts/refresh-graph.py status`; refresh it: `python3 scripts/refresh-graph.py prepare` (README.md, section Using it with graphify). `graphify update .` marks changed docs current without re-reading them.

## Community Hubs (Navigation)
- refresh-graph.py finish, naming and merge checks
- task-observer skill
- systematic-debugging, finishing a branch and docs/settings.md
- test-driven-development and receiving-code-review skills (contract.md)
- sync-config.py
- UI/UX search data (CSV), search.py and test-ui-ux.sh
- Commit and push gates (verify-gate, pre-commit, pre-push)
- Hook helpers (json.sh, observe.sh, session start)
- ui-ux-pro-max skill
- Config readers and gates (test-config.sh, code-gate, review-gate)
- requesting-code-review, secure-coding and using-superpowers skills
- inherit-legacy-style skill and task-observer review (review.md)
- Orchestrator config and graph tests
- secure-coding skill
- lib.bash
- Repo map sources (kilo.json, test-single-copy.sh)
- Plan tests and completion check (test-plan-dir.sh, check-complete.sh)
- repo-map.py
- Orchestrator Graph and Types
- test-pre-push.sh
- planning-with-files skill (plan-paths.sh, attest-plan.sh)
- ui-ux-pro-max skill (design_system.py)
- Orchestrator (package.json, processes test)
- brainstorming and executing-plans skills
- Reviewer prompts and fix loop (code-reviewer.md, fix-loop.md)
- design_system.py
- Orchestrator TypeScript Config
- ui-ux-pro-max skill (core.py)
- git
- Orchestrator Workers and Tools
- executing-plans skill
- docs/README.md (specs/plans index, historical specs, settings link)
- ponytail-review skill
- test-ui-ux.sh
- ui-ux-pro-max terminal box and markdown output (format_ascii_box, format_markdown)
- subagent-driven-development skill
- SDD Dispatch and Review Rules
- Orchestrator (cli.ts)
- Orchestrator (tools.ts)
- ui-ux-pro-max dark and light palettes (design_system.py)
- design_system.py persistence (persist_design_system)
- settings.json skill overrides
- planning-with-files skill
- ponytail-audit skill
- test-git-wrapper.sh and test-skill-trigger.sh
- Orchestrator (check.py)
- verification-before-completion skill
- evals/README.md
- Orchestrator (processes.test.ts)
- terse skill
- writing-plans self-review checks
- enabledPlugins
- benchmarks.md
- Orchestrator (test_textutil.py)
- observe-sync.sh
- Orchestrator (test_stats.py)
- Session start and benchmark tests (test-session-start.sh, run.sh)
- benchmark-optimization-loop skill
- planning-with-files skill (init-session.sh)
- task-observer skill (session-start-scan.sh)
- Pre-push review prompt (.githooks/review.md)
- Eval scaffolds (two reviewers, changed-format reader)
- Review-before-merge eval cases
- Orchestrator (greet.js)
- dispatching-parallel-agents skill
- using-git-worktrees skill
- ponytail skill
- subagent-driven-development run ledger (run-ledger.md)
- generate_design_system
- ui-ux-pro-max skill (reasoning_contract.py)
- test-code-gate.sh
- test-dated-specs.sh
- settings.json
- Orchestrator
- planning-with-files skill (ledger-append.sh)
- planning-with-files skill (phase-status.sh)
- planning-with-files skill (loop.md)
- test-observe-sync.sh
- Orchestrator (README.md)
- Orchestrator (package.json)
- planning-with-files skill (check-complete.sh)
- planning-with-files skill (plan-doctor.sh)
- ponytail-debt skill
- source
- writing-plans task structure and handoff
- planning-with-files skill (list-plans.sh)
- ui-ux-pro-max skill (design-system-options.md)
- _stack_row_filter
- writing-plans skill
- 2026-10-16-caveman-integration-design.md
- 2026-10-15-langgraph-orchestrator-design.md
- review-two-reviewers-unattended eval
- planning-with-files skill (resolve-plan-dir.sh)
- ui-ux-pro-max skill (pro-rules.md)
- ui-ux-pro-max skill (quick-reference.md)
- legacy-style-onboarding eval
- README.md (evals)
- sdd-dispatch-per-task eval
- small-task-no-legacy-style eval
- tdd-tests-for-working-code eval
- verification-budget-headroom eval
- verification-gate-unmodified eval
- subagent-driven-development skill (SKILL.md)
- _identity_lookup
- Design system generation (--design-system)
- Rule categories by priority (10)

## God Nodes (most connected - your core abstractions)
1. `scripts/search.py design search tool` - 51 edges
2. `task-observer SKILL` - 43 edges
3. `Task Plan Template` - 28 edges
4. `planning-with-files skill` - 24 edges
5. `subagent-driven-development skill` - 23 edges
6. `finish()` - 22 edges
7. `buildGraph()` - 21 edges
8. `docs/README.md (specs/plans index, historical specs, settings link)` - 21 edges
9. `executing-plans skill` - 18 edges
10. `compilerOptions` - 17 edges

## Surprising Connections (you probably didn't know these)
- `Unattended merge: two independent reviewers with the same prompt, both must pass; fresh re-runs after fixes; stop for a human after 3 rounds` --semantically_similar_to--> `Each earlier blocking finding is checked; unfixed ones stay blocking`  [INFERRED] [semantically similar]
  skills/requesting-code-review/SKILL.md → .githooks/re-review.md
- `Code graph (optional) rule` --semantically_similar_to--> `graphify affected lookup plus grep`  [INFERRED] [semantically similar]
  hooks/contract.md → skills/writing-plans/SKILL.md
- `Output: Observation log files` --shares_data_with--> `Observation log (PWF_OBSERVE_ROOT)`  [INFERRED]
  hooks/contract.md → skills/task-observer/SKILL.md
- `requesting-review-before-merge case.yaml (schema 1.1, scaffold.sh)` --references--> `Requesting Code Review Skill`  [INFERRED]
  evals/requesting-review-before-merge/case.yaml → skills/requesting-code-review/SKILL.md
- `Stage: Execute tasks` --conceptually_related_to--> `Execution handoff`  [INFERRED]
  hooks/contract.md → skills/writing-plans/SKILL.md

## Import Cycles
- None detected.

## Hyperedges (group relationships)
- **TDD Red-Green-Refactor cycle steps** — skills_test_driven_development_skill_red, skills_test_driven_development_skill_verify_red, skills_test_driven_development_skill_green_minimal, skills_test_driven_development_skill_verify_green, skills_test_driven_development_skill_refactor [EXTRACTED 0.95]
- **Persisted design system flow (generation, MASTER overrides, dials)** — skills_ui_ux_pro_max_skill_design_system_generation, skills_ui_ux_pro_max_references_design_system_options_master_overrides, skills_ui_ux_pro_max_references_design_system_options_design_dials [EXTRACTED 0.95]
- **Benchmark record slots rotated by the update procedure** — docs_specs_benchmarks_initial_run, docs_specs_benchmarks_previous_run, docs_specs_benchmarks_current_run, docs_specs_benchmarks_earlier_runs [EXTRACTED 1.00]
- **Central config generation and drift checks** — config_config_json, scripts_sync_config, tests_test_config, tests_test_drift [EXTRACTED 1.00]
- **Skills that carry the default workflow stages** — hooks_contract_default_workflow, skills_writing_plans_skill, skills_planning_with_files_skill, skills_test_driven_development_skill, skills_requesting_code_review_skill, skills_task_observer_skill [EXTRACTED 1.00]
- **Finishing a branch flow** — skills_finishing_a_development_branch_skill_verify_tests, skills_finishing_a_development_branch_skill_detect_environment, skills_finishing_a_development_branch_skill_base_branch, skills_finishing_a_development_branch_skill_integration_menu, skills_finishing_a_development_branch_skill_execute_choice, skills_finishing_a_development_branch_skill_worktree_cleanup [EXTRACTED 1.00]
- **Fix-loop escalation: scoped re-review, breaker, ruling** — skills_subagent_driven_development_references_fix_loop_scoped_re_review, skills_subagent_driven_development_references_fix_loop_breaker, skills_subagent_driven_development_references_fix_loop_park_ruling [EXTRACTED 1.00]
- **Pre-push review finding classes and verdict** — _githooks_review_blocking_finding, _githooks_review_nit_finding, _githooks_review_verdict_line [EXTRACTED 1.00]
- **Implementer prompt working contract** — skills_subagent_driven_development_implementer_prompt_tdd_dependency, skills_subagent_driven_development_implementer_prompt_self_review, skills_subagent_driven_development_implementer_prompt_report_format, skills_subagent_driven_development_implementer_prompt_status_contract [EXTRACTED 1.00]
- **Inline task completion flow** — skills_executing_plans_skill_task_start, skills_executing_plans_skill_expected_outcomes, skills_executing_plans_skill_completion_contract, skills_executing_plans_skill_task_done, skills_executing_plans_skill_ledger [EXTRACTED 1.00]
- **Rules combined in the login endpoint** — skills_secure_coding_references_patterns_secrets_management, skills_secure_coding_references_patterns_input_validation, skills_secure_coding_references_patterns_sql_injection_prevention, skills_secure_coding_references_patterns_password_storage, skills_secure_coding_references_patterns_csrf_tokens, skills_secure_coding_references_patterns_rate_limiting, skills_secure_coding_references_patterns_sensitive_data_exposure [EXTRACTED 1.00]
- **Ponytail audit method: map, look for, output, check** — skills_ponytail_audit_skill_map_first, skills_ponytail_audit_skill_look_for, skills_ponytail_audit_skill_output, skills_ponytail_audit_skill_check [EXTRACTED 1.00]
- **ponytail-review and ponytail-audit share one findings text** — skills_ponytail_review_skill, skills_ponytail_audit_skill, skills_ponytail_review_references_findings [EXTRACTED 1.00]
- **Size-based review tiering** — docs_specs_2026_12_18_review_cost_by_size_design_review_config_section, docs_specs_2026_12_18_review_cost_by_size_design_whole_branch_size, docs_specs_2026_12_18_review_cost_by_size_design_largepaths_override, docs_specs_2026_12_18_review_cost_by_size_design_pre_push_review, docs_specs_2026_12_18_review_cost_by_size_design_merge_gate_rule_6 [EXTRACTED 1.00]
- **Plan run lifecycle (setup, execution, final review, finish)** — skills_subagent_driven_development_references_run_ledger_setup, skills_subagent_driven_development_references_run_ledger_continuous_execution, skills_subagent_driven_development_references_run_ledger_final_review, skills_subagent_driven_development_references_run_ledger_finish [EXTRACTED 1.00]
- **SDD per-task review cycle** — skills_subagent_driven_development_skill_task_loop, skills_subagent_driven_development_skill_task_review, skills_subagent_driven_development_skill_fix_loop [EXTRACTED 1.00]
- **Four phases of systematic debugging** — skills_systematic_debugging_skill_phase1, skills_systematic_debugging_skill_phase2, skills_systematic_debugging_skill_phase3, skills_systematic_debugging_skill_phase4 [EXTRACTED 1.00]
- **Supporting technique files** — skills_systematic_debugging_skill_root_cause_tracing, skills_systematic_debugging_skill_defense_in_depth, skills_systematic_debugging_skill_condition_based_waiting, skills_systematic_debugging_skill_multi_component_example [EXTRACTED 1.00]
- **Acting gate: skills change only through a review or a named request** — skills_task_observer_skill_act_only_rule, skills_task_observer_skill_log_and_defer, skills_task_observer_skill_review_ref, skills_task_observer_skill_acting_ref, skills_task_observer_skill_resolve_observation [EXTRACTED 1.00]
- **Observation log script toolkit (all source observe-env.sh, all read PWF_OBSERVE_ROOT)** — skills_task_observer_skill_observe_env, skills_task_observer_skill_session_start_scan, skills_task_observer_skill_new_observation, skills_task_observer_skill_skill_load_script, skills_task_observer_skill_resolve_observation, skills_task_observer_skill_checkpoints, skills_task_observer_skill_observation_log [EXTRACTED 1.00]
- **Task-observer log location and sync settings** — docs_settings_pwf_observe_root, docs_settings_pwf_observe_remote, docs_settings_pwf_observe_clone, docs_settings_pwf_review_days [EXTRACTED 1.00]
- **Checks before writing an observation** — skills_task_observer_references_file_format_restatement_check, skills_task_observer_references_file_format_sibling_check, skills_task_observer_references_file_format [EXTRACTED 1.00]
- **Claim-evidence checks in the verification table** — skills_verification_before_completion_skill_claim_evidence_table, skills_verification_before_completion_skill_mutation_coverage, skills_verification_before_completion_skill_merge_landed_check [EXTRACTED 1.00]
- **Worktree setup flow** — skills_using_git_worktrees_skill_detect_isolation, skills_using_git_worktrees_skill_project_setup, skills_using_git_worktrees_skill_clean_baseline [EXTRACTED 1.00]
- **Writing-plans self-review checks** — skills_writing_plans_skill_spec_coverage_check, skills_writing_plans_skill_step_scan_check, skills_writing_plans_skill_type_consistency, skills_writing_plans_skill_review_focus, skills_writing_plans_skill_proportion_check, skills_writing_plans_skill_assertions_check [EXTRACTED 1.00]
- **Receiving review feedback flow** — skills_receiving_code_review_skill_clarify_first, skills_receiving_code_review_skill_response_pattern, skills_receiving_code_review_skill_pushback [INFERRED 0.75]
- **Terse core rules applied every reply** — skills_terse_skill_answer_first, skills_terse_skill_ste100_floor, skills_terse_skill_payload_verbatim, skills_terse_skill_pre_send_check [INFERRED 0.75]
- **Benchmark optimization core workflow** — skills_benchmark_optimization_loop_skill_preconditions_rule, skills_benchmark_optimization_loop_skill_measured_loop, skills_benchmark_optimization_loop_skill_promotion_check [INFERRED 0.85]
- **Plan selection and injection settings** — docs_settings_planning_disabled, docs_settings_plan_id, docs_settings_pwf_plan_root, docs_settings_pwf_inject, docs_settings_pwf_remind_minutes [INFERRED 0.85]
- **Task plan template variants** — skills_planning_with_files_templates_task_plan, skills_planning_with_files_templates_task_plan_autonomous, skills_planning_with_files_templates_analytics_task_plan [INFERRED 0.85]
- **Reviewer subagent prompt templates** — skills_requesting_code_review_code_reviewer, skills_subagent_driven_development_task_reviewer_prompt, skills_subagent_driven_development_re_review_prompt [INFERRED 0.85]
- **shortcut: marker lifecycle (write, spare in review, collect in ledger)** — skills_ponytail_skill_shortcut_comment, skills_ponytail_review_references_findings_shortcut_comment, skills_ponytail_debt_skill_scan, skills_ponytail_debt_skill_debt_ledger, skills_ponytail_debt_skill_no_trigger [INFERRED 0.85]
- **Skill review flow** — skills_task_observer_references_review_open_set, skills_task_observer_references_review_cross_check, skills_task_observer_references_review_re_list_then_mark, skills_task_observer_references_review_review_record [INFERRED 0.85]
- **Observations carried in a reply or report instead of the log** — skills_task_observer_skill_without_shell, skills_task_observer_skill_report_back_mode, skills_task_observer_skill_subagents_write_nothing [INFERRED 0.85]
- **UI/UX Pro Max search workflow** — skills_ui_ux_pro_max_skill_search_py, skills_ui_ux_pro_max_skill_query_contract, skills_ui_ux_pro_max_skill_design_system_generation, skills_ui_ux_pro_max_skill_stack_detection [INFERRED 0.85]
- **plans-documented-test-command eval case and its graders** — evals_plans_documented_test_command_case [INFERRED 0.95]

## Communities (106 total, 15 thin omitted)

### Community 0 - "refresh-graph.py finish, naming and merge checks"
Cohesion: 0.05
Nodes (35): auto_names(), carry_names(), clean(), cluster_only(), dangling(), edge(), extraction_prompt(), file_mains() (+27 more)

### Community 1 - "task-observer skill"
Cohesion: 0.06
Nodes (34): Output: Observation log files, Stage: Any multi-step task, Signals catalogue, checkpoint.sh script, observe_root(), observe_root_or_exit(), observe-env.sh script, resolve-observation.sh script (+26 more)

### Community 2 - "systematic-debugging, finishing a branch and docs/settings.md"
Cohesion: 0.05
Nodes (32): Settings (environment variables), PLAN_ID, PLANNING_DISABLED, PWF_GATE_CAP / completion gate, PWF_INJECT / PWF_INJECT_BYTES, PWF_OBSERVE_CLONE, PWF_OBSERVE_REMOTE, PWF_OBSERVE_ROOT (+24 more)

### Community 3 - "test-driven-development and receiving-code-review skills (contract.md)"
Cohesion: 0.05
Nodes (33): Default workflow stages table, Output: Root cause, failing test, then fix, Output: docs/specs/YYYY-MM-DD-topic-design.md, Output: Commits per task; SDD ledger, Output: Code + tests; Skipped (ponytail) in task_plan.md, Output: docs/plans/YYYY-MM-DD-feature-name.md, Output: Fresh command output with the claim, Stage: Bugs (+25 more)

### Community 4 - "sync-config.py"
Cohesion: 0.07
Nodes (27): description, name, owner, name, url, plugins, $schema, Codex hooks trust (/hooks; on by default from Codex 0.131) (+19 more)

### Community 6 - "Commit and push gates (verify-gate, pre-commit, pre-push)"
Cohesion: 0.09
Nodes (21): run-tests.sh script, api_commit(), LC_ALL, verify-gate.sh script, ran(), run(), test-pre-commit.sh script, STALE (+13 more)

### Community 7 - "Hook helpers (json.sh, observe.sh, session start)"
Cohesion: 0.10
Nodes (27): deny_tool(), gate_asked(), gate_deny(), gh_writes(), hook_block(), hook_context(), hook_files(), hooks_state() (+19 more)

### Community 8 - "ui-ux-pro-max skill"
Cohesion: 0.08
Nodes (20): _contains_phrase(), detect_domain(), _domain_keywords(), _exact_stack_identifier(), _legacy_successor_guidance(), _load_csv(), _load_product_keywords(), _load_rows_or_empty() (+12 more)

### Community 9 - "Config readers and gates (test-config.sh, code-gate, review-gate)"
Cohesion: 0.12
Nodes (12): code-gate.sh script, review-gate.sh script, skill-trigger.sh script, MSYS, install-cursor.sh script, at_origin(), test-config.sh script, test-drift.sh script (+4 more)

### Community 10 - "requesting-code-review, secure-coding and using-superpowers skills"
Cohesion: 0.09
Nodes (24): review-small-change-pre-push-pass case (scaffold.sh), g(), scaffold.sh script, Output: Findings and verdict in reply, Stage: Review (requesting-code-review / ponytail-review), Requesting Code Review Skill, code-reviewer.md (reviewer prompt template), Cloud & Infrastructure Security checklist (+16 more)

### Community 11 - "inherit-legacy-style skill and task-observer review (review.md)"
Cohesion: 0.09
Nodes (20): Inherit Legacy Style skill, .ai-style-rules.md (project-root rules file with commit fingerprint and scale tier), Four scan dimensions (File Anatomy, State & Control Flow, Infrastructure, Error Handling), inherit-legacy-style LICENSE (MIT, ECC 2.2.3), Three mandatory sections ([Golden Files], [Naming & State-Control Rules], [DONTs]), Acting on observations, parked status with mandatory parked_until condition, Restatement check (+12 more)

### Community 12 - "Orchestrator config and graph tests"
Cohesion: 0.09
Nodes (19): cfg, parsePaths(), parsePlugin(), parseSettings(), Plugin, repo, Settings, skillNames() (+11 more)

### Community 13 - "secure-coding skill"
Cohesion: 0.12
Nodes (3): Secure coding patterns (FAIL and PASS code per area), Secure Coding skill, secure-coding LICENSE (MIT, ECC 2.2.3)

### Community 14 - "lib.bash"
Cohesion: 0.09
Nodes (19): lib.bash script, default_of(), defaults(), exits(), fail(), finish_plan(), get(), GIT_AUTHOR_EMAIL (+11 more)

### Community 15 - "Repo map sources (kilo.json, test-single-copy.sh)"
Cohesion: 0.15
Nodes (10): hooks/contract.md workflow contract, default_agent, instructions, $schema, snapshot, Writing Plans skill, Named source rule, Scope check (+2 more)

### Community 16 - "Plan tests and completion check (test-plan-dir.sh, check-complete.sh)"
Cohesion: 0.15
Nodes (13): plan-inject.sh script, planning-env.sh script, post-tool-use.sh script, stop.sh script, plan-summary.sh script, progress template, Task Plan Template, test-cursor-hooks.sh script (+5 more)

### Community 17 - "repo-map.py"
Cohesion: 0.10
Nodes (14): data(), files(), frontmatter(), git(), graph_nodes(), header(), integrity(), main() (+6 more)

### Community 18 - "Orchestrator Graph and Types"
Cohesion: 0.15
Nodes (15): allChecks(), Answer, buildGraph(), Deps, need(), Observation, Plan, planned() (+7 more)

### Community 19 - "test-pre-push.sh"
Cohesion: 0.16
Nodes (13): config/config.json, Reviews scaled by change size - Design, review config section, Whole-branch size measure, Re-review prompt, .githooks/review.md, block(), FAKE_REVIEW (+5 more)

### Community 20 - "planning-with-files skill (plan-paths.sh, attest-plan.sh)"
Cohesion: 0.16
Nodes (16): resolve_from_slug_cwd(), resolve_plan_file(), attest-plan.sh script, usage_error(), attestation_path(), canonicalize(), is_windowsapps_path(), is_within_root() (+8 more)

### Community 21 - "ui-ux-pro-max skill (design_system.py)"
Cohesion: 0.13
Nodes (5): DesignSystemGenerator, _filter_anti_patterns_for_mode(), _pattern_is_landing(), _resolve_dial(), _style_is_blur_heavy()

### Community 22 - "Orchestrator (package.json, processes test)"
Cohesion: 0.10
Nodes (19): devDependencies, @types/node, typescript, vitest, engines, node, name, private (+11 more)

### Community 23 - "brainstorming and executing-plans skills"
Cohesion: 0.11
Nodes (17): Builder check prompt, brainstorming skill, Builder check by fresh subagent, builder-check-prompt.md, Conversation: one question per message, get them describing, First message: skip offer plus one open question, First: what do you actually know, graphify-out/GRAPH_REPORT.md (read before recon) (+9 more)

### Community 24 - "Reviewer prompts and fix loop (code-reviewer.md, fix-loop.md)"
Cohesion: 0.14
Nodes (11): executing-plans example workflow, Code Reviewer Prompt Template, Declined to judge list, Executor's Ledger Notes (Ruling, deferred-minor and parked lines weighed by the reviewer), Scoped Re-Review Prompt Template, SDD Example Workflow, SDD Fix Loop, Fix-loop breaker after round 3 (stop 4) (+3 more)

### Community 25 - "design_system.py"
Cohesion: 0.16
Nodes (11): _is_negated(), _is_negated_dark(), _light_mode_search_query(), _matches_phrase(), _query_wants_app_shell(), _query_wants_dark(), _resolve_color_mode(), _strip_negated_dark() (+3 more)

### Community 26 - "Orchestrator TypeScript Config"
Cohesion: 0.11
Nodes (18): compilerOptions, allowImportingTsExtensions, erasableSyntaxOnly, exactOptionalPropertyTypes, module, noEmit, noFallthroughCasesInSwitch, noImplicitOverride (+10 more)

### Community 27 - "ui-ux-pro-max skill (core.py)"
Cohesion: 0.13
Nodes (5): BM25, _exact_row_identity(), _get_bm25(), _row_identities(), _suggest_identities()

### Community 28 - "git"
Cohesion: 0.16
Nodes (6): scaffold.sh script, test-ledger.sh script, test-plans-dir.sh script, bashcall(), merge(), test-review-gate.sh script

### Community 29 - "Orchestrator Workers and Tools"
Cohesion: 0.21
Nodes (15): Ask, AskOnce, Brainstorm, claudeCode(), claudeCodeArgs(), claudeCodeEnv(), facts(), langchain() (+7 more)

### Community 30 - "executing-plans skill"
Cohesion: 0.18
Nodes (16): executing-plans skill, Choosing inline vs subagent-driven execution, Task completion contract, references/example-workflow.md, Expected: line outcomes (matches, code wrong, plan wrong), Run ledger (completion lines, rulings, deferred minors), Pre-flight scan of shared interfaces between tasks, scripts/task-done (runs tests, appends completion line) (+8 more)

### Community 31 - "docs/README.md (specs/plans index, historical specs, settings link)"
Cohesion: 0.13
Nodes (12): docs/README.md (specs/plans index, historical specs, settings link), Historical specs (dated design records; not living docs), docs/plans/ (implementation plans, git-ignored), settings.md (generated from config/config.json), docs/specs/ (dated design specs, committed), Central config design spec, Skill format standard design spec, Inventory, map, compare method (+4 more)

### Community 32 - "ponytail-review skill"
Cohesion: 0.15
Nodes (12): Findings (shared ponytail-review and ponytail-audit text), Check: concrete case, grep before unused, measured speed claims, smallest fix, Speed in agent-instruction repos: context cost, Dead code: a value accepted and written but overwritten or deleted later in the same run, Orders land on the wrong day example, Output: plain English, three severity groups, numbered four-part finding, ponytail-review skill, Check: concrete case, re-read lines, smallest fix (+4 more)

### Community 33 - "test-ui-ux.sh"
Cohesion: 0.21
Nodes (10): format_output(), dark(), ds(), dsj(), light(), PYTHONDONTWRITEBYTECODE, refused(), test-ui-ux.sh script (+2 more)

### Community 34 - "ui-ux-pro-max terminal box and markdown output (format_ascii_box, format_markdown)"
Cohesion: 0.18
Nodes (9): ansi_ljust(), _char_display_width(), display_width(), format_ascii_box(), add_wrapped(), wrap_text(), hex_to_ansi(), section_header() (+1 more)

### Community 35 - "subagent-driven-development skill"
Cohesion: 0.20
Nodes (3): Task reviewer inputs: template, brief, report, review package, Task brief and report files handoff, test-sdd.sh script

### Community 36 - "SDD Dispatch and Review Rules"
Cohesion: 0.17
Nodes (10): Final whole-branch review and single fix pass, review-package script (subagent-driven-development) for the final review, Implementer Prompt Template, Implementer report file with TDD evidence (RED/GREEN), Implementer self-review (completeness, quality, discipline, testing), Implementer status DONE/CONCERNS/BLOCKED/NEEDS_CONTEXT, projects:test-driven-development skill, SDD Dispatch and Review Rules (+2 more)

### Community 37 - "Orchestrator (cli.ts)"
Cohesion: 0.16
Nodes (13): approve(), ask(), config, graph, Pending, reply(), rl, root (+5 more)

### Community 38 - "Orchestrator (tools.ts)"
Cohesion: 0.29
Nodes (13): bound(), changes(), hooksFolder(), initObservations(), inside(), makeTools(), observationFile(), real() (+5 more)

### Community 39 - "ui-ux-pro-max dark and light palettes (design_system.py)"
Cohesion: 0.15
Nodes (7): _button_outline_text_color(), _contrast_ratio(), _derive_dark_palette(), _derive_light_palette(), _palette_is_dark(), _relative_luminance(), _select_palette_for_mode()

### Community 40 - "design_system.py persistence (persist_design_system)"
Cohesion: 0.16
Nodes (7): _detect_page_type(), format_master_md(), format_page_override_md(), _generate_intelligent_overrides(), persist_design_system(), safe_slug(), _write_persisted_file()

### Community 41 - "settings.json skill overrides"
Cohesion: 0.15
Nodes (13): skillOverrides, anthropic-skills:built-in-browser, anthropic-skills:chrome-browser, anthropic-skills:computer-use, anthropic-skills:deep-research, anthropic-skills:docs, anthropic-skills:docx, anthropic-skills:google-workspace (+5 more)

### Community 42 - "planning-with-files skill"
Cohesion: 0.18
Nodes (11): planning-with-files skill, init-session.sh --autonomous / --gated (plan attestation), PLAN_ID pin for plan selection, Reboot test (7-question check), Restore project state via resolve-plan-dir.sh, Setup: init-session.sh and planning templates, analytics findings template, analytics task plan template (+3 more)

### Community 43 - "ponytail-audit skill"
Cohesion: 0.20
Nodes (9): ponytail-audit skill, Audit the tip the user means (detached worktree on origin/HEAD), Check: concrete case per finding, grep before calling code unused, graphify-out GRAPH_REPORT and graph.json, Look for: bug, risk, scale, missing test, speed, lean, Map first: scope, graph report, load assumption, Missing test: one good test, not coverage, Output: Must fix, Should fix, Nice to have; max 20 findings (+1 more)

### Community 44 - "test-git-wrapper.sh and test-skill-trigger.sh"
Cohesion: 0.36
Nodes (10): mk(), passes(), ran(), refused(), test-git-wrapper.sh script, start(), expect(), quiet() (+2 more)

### Community 45 - "Orchestrator (check.py)"
Cohesion: 0.25
Nodes (6): run(), unit(), Orchestrator baseline README, run.sh script, feature-js request: add --version flag to cli.js, feature-py request: add slugify to textutil.py

### Community 46 - "verification-before-completion skill"
Cohesion: 0.24
Nodes (7): Verification Before Completion skill (evidence before claims, always), Native or mobile app UI: Before Delivering App UI checks (projects:ui-ux-pro-max), Claim / Requires / Not Sufficient check table, Gate Function (identify, run, read, verify, then claim), A pull request merged what you pushed: git merge-base --is-ancestor after fetch (git diff --quiet or patch-id for squash/rebase), not the merge tool's success response, A test catches the bug: seen failing (RED before the fix, or the TDD mutation for code that already worked or a fix already in place), Red flags (STOP: run the verification)

### Community 47 - "evals/README.md"
Cohesion: 0.20
Nodes (4): Eval tags gate and known-gap, Gate cases run locally with --runs 5 before merging (nothing runs them in GitHub), evals/results/ (git-ignored), --trust-plugin for runs started from a Claude Code session

### Community 48 - "Orchestrator (processes.test.ts)"
Cohesion: 0.20
Nodes (3): Paths, validPlan, @langchain/langgraph

### Community 50 - "writing-plans self-review checks"
Cohesion: 0.20
Nodes (9): Assertions check, Global Constraints section, Plan document header (Rule 1), Proportion check, Review Focus section, Check: self-review against the spec, Spec coverage check, Step scan check (+1 more)

### Community 51 - "enabledPlugins"
Cohesion: 0.22
Nodes (9): enabledPlugins, adobe-for-creativity@synced, claude-tag-data-viz@synced, claude-tag-troubleshoot@synced, cowork-plugin-management@knowledge-work-plugins, enterprise-search@synced, operations@synced, pdf-viewer@knowledge-work-plugins (+1 more)

### Community 52 - "benchmarks.md"
Cohesion: 0.25
Nodes (8): Benchmarks (living orchestrator baseline record), Current run 2026-10-27, with the workflow-gap checks, Earlier runs (terse experiment, review fix, refused-step retry), Initial run 2026-10-16, before refused steps were retried, Previous run 2026-10-16, with every hook off in steps, Refused steps are retried once, Review fix: only critical or important findings start a fix round, Terse in implement, debug and review prompts (reverted)

### Community 53 - "Orchestrator (test_textutil.py)"
Cohesion: 0.33
Nodes (5): plans-documented-test-command eval case, scaffold.sh script, feature-py sample project README (textutil), TitleCaseTest, title_case()

### Community 54 - "observe-sync.sh"
Cohesion: 0.47
Nodes (8): branch(), conflicts(), info_add(), restore_ids(), same_origin(), save_ids(), observe-sync.sh script, warn()

### Community 55 - "Orchestrator (test_stats.py)"
Cohesion: 0.33
Nodes (4): bugfix-py sample project README (stats), median(), MedianTest, bugfix-py request: fix stats.py bug

### Community 56 - "Session start and benchmark tests (test-session-start.sh, run.sh)"
Cohesion: 0.28
Nodes (6): run_case(), run.sh script, test-benchmark.sh script, old(), PWF_OBSERVE_REMOTE, test-session-start.sh script

### Community 57 - "benchmark-optimization-loop skill"
Cohesion: 0.36
Nodes (6): Benchmark Optimization Loop skill, benchmark-optimization-loop LICENSE (MIT, ECC 2.2.3), Measured loop (baseline, evidence bottlenecks, one-hypothesis variants, same input, reject unsafe, promote best measured safe, codify, rerun), Check: a variant becomes default only with passing correctness tests, a repeated or explained delta, obvious rollback, durable encoding, exact commands and measurements, Recursive search (run ledger, compare with prior accepted winner, holdout or replay check, stop conditions), Variant tables (speed: variant, hypothesis, command, time, correct?, notes; correctness: critical mismatches, all periods processed?, decision)

### Community 58 - "planning-with-files skill (init-session.sh)"
Cohesion: 0.42
Nodes (8): apply_v3_mode(), copy_template(), create_files_in(), inherit_root_mode(), print_v3_mode_status(), init-session.sh script, slugify(), usage()

### Community 59 - "task-observer skill (session-start-scan.sh)"
Cohesion: 0.25
Nodes (6): Observation file format, Sibling check (siblings_checked), init-workspace.sh script, new-observation.sh script, cut_short(), session-start-scan.sh script

### Community 60 - "Pre-push review prompt (.githooks/review.md)"
Cohesion: 0.25
Nodes (6): Pre-push review prompt (.githooks/review.md), Blocking finding: bug, security problem, broken AGENTS.md rule, untested logic, contradicted claim, Docs that name a changed file (review item 4), Nit finding (style, naming, non-blocking), Review output shape (Ready to push / Needs changes, findings, verdict), Review verdict line (VERDICT: BLOCK / VERDICT: PASS)

### Community 61 - "Eval scaffolds (two reviewers, changed-format reader)"
Cohesion: 0.29
Nodes (6): Case: ponytail-reader-of-changed-format (scaffold.sh), scaffold.sh script, Case scaffold: case.yaml + scaffold.sh (--scaffold), Case config: review-two-reviewers-no-subagent (scaffold.sh), c(), scaffold.sh script

### Community 62 - "Review-before-merge eval cases"
Cohesion: 0.32
Nodes (6): requesting-review-before-merge case.yaml (schema 1.1, scaffold.sh), c(), scaffold.sh script, review-before-merge-unasked case.yaml (schema 1.1, scaffold.sh), c(), scaffold.sh script

### Community 63 - "Orchestrator (greet.js)"
Cohesion: 0.29
Nodes (6): feature-js sample project README (greet), assert, cli, { execFileSync }, path, { test }

### Community 64 - "dispatching-parallel-agents skill"
Cohesion: 0.29
Nodes (4): dispatching-parallel-agents skill, Focused agent task brief (focused, self-contained, constrained, isolated, restartable, specific output), Isolated environment for agents that run project scripts, Review and integrate: overlapping edits, full suite, spot-check

### Community 65 - "using-git-worktrees skill"
Cohesion: 0.25
Nodes (5): using-git-worktrees skill, Verify worktree directory is git-ignored, Verify clean test baseline, Detect existing isolation (GIT_DIR vs GIT_COMMON), Project setup: install per manifest, never link dependency folders

### Community 67 - "subagent-driven-development run ledger (run-ledger.md)"
Cohesion: 0.32
Nodes (7): Continuous execution, no check-ins, Final review: rule on Declined to judge, re-grade by effect, Finish: Rulings I made list, delete workspace, Five stop conditions, SDD progress ledger, sdd-workspace per-plan git-ignored directory, Run setup: isolated worktree, ledger identity line, task_plan pointer

### Community 68 - "generate_design_system"
Cohesion: 0.25
Nodes (4): _category_line(), format_markdown(), generate_design_system(), _mode_support_labels()

### Community 69 - "ui-ux-pro-max skill (reasoning_contract.py)"
Cohesion: 0.32
Nodes (4): apply_decision_rules(), _object_without_duplicates(), parse_decision_rules(), _validate_action()

### Community 70 - "test-code-gate.sh"
Cohesion: 0.32
Nodes (3): edit(), seen(), test-code-gate.sh script

### Community 71 - "test-dated-specs.sh"
Cohesion: 0.32
Nodes (3): links(), run(), test-dated-specs.sh script

### Community 72 - "settings.json"
Cohesion: 0.29
Nodes (6): deniedMcpServers, hooks, SessionStart, permissions, deny, $schema

### Community 73 - "Orchestrator"
Cohesion: 0.29
Nodes (7): dependencies, langchain, @langchain/core, @langchain/langgraph, @langchain/langgraph-checkpoint-sqlite, @langchain/ollama, zod

### Community 74 - "planning-with-files skill (ledger-append.sh)"
Cohesion: 0.43
Nodes (6): sanitize_agent(), ledger-append.sh script, usage(), utf8_trim_incomplete(), json_escape(), refuse_symlink()

### Community 75 - "planning-with-files skill (phase-status.sh)"
Cohesion: 0.48
Nodes (5): acquire_lock(), claim_lock_owner(), rewrite(), phase-status.sh script, usage()

### Community 76 - "planning-with-files skill (loop.md)"
Cohesion: 0.43
Nodes (6): planning-aware loop tick template, Tampered plan check (attestation hash mismatch; re-attest with attest-plan.sh), check-complete.sh completion check, phase-status.sh phase status update, resolve-plan-dir.sh plan lookup, Loop tick steps (log progress, set phase status, advance, stop when complete)

### Community 77 - "test-observe-sync.sh"
Cohesion: 0.38
Nodes (6): PWF_OBSERVE_CLONE, PWF_OBSERVE_REMOTE, PWF_OBSERVE_ROOT, race(), rw(), test-observe-sync.sh script

### Community 78 - "Orchestrator (README.md)"
Cohesion: 0.33
Nodes (4): Orchestrator baseline measurement (cost and correctness on three fixed samples), Orchestrator benchmark README, --full adds every tests/test-*.sh, Benchmark tracks: orchestrator baseline, hook and skill tests, tooling tests, optional full suite

### Community 79 - "Orchestrator (package.json)"
Cohesion: 0.33
Nodes (5): name, private, scripts, test, version

### Community 80 - "planning-with-files skill (check-complete.sh)"
Cohesion: 0.60
Nodes (5): advisory_report(), first_in_progress_phase(), gate_off(), ledger_line_count(), check-complete.sh script

### Community 81 - "planning-with-files skill (plan-doctor.sh)"
Cohesion: 0.60
Nodes (5): fail(), info(), ok(), plan-doctor.sh script, warn()

### Community 83 - "source"
Cohesion: 0.40
Nodes (5): extraKnownMarketplaces, projects, source, repo, source

### Community 84 - "writing-plans task structure and handoff"
Cohesion: 0.40
Nodes (5): plans-flagged-task-asks case.yaml (schema 1.1, scaffold.sh), Interfaces block: Consumes / Produces, (needs OK) task heading marker, Task structure, Unnamed go-ahead rule

### Community 85 - "planning-with-files skill (list-plans.sh)"
Cohesion: 0.80
Nodes (4): list_plans(), root_error(), list-plans.sh script, verify_root()

### Community 86 - "ui-ux-pro-max skill (design-system-options.md)"
Cohesion: 0.40
Nodes (5): Design system options (persist and dials), Design dials (variance, motion, density), MASTER.md plus page overrides pattern, Search guide, Search domains table

### Community 88 - "writing-plans skill"
Cohesion: 0.40
Nodes (5): Containment check, Controller step, Documented test command rule, Pinning test names its break, What a step contains

### Community 89 - "2026-10-16-caveman-integration-design.md"
Cohesion: 0.50
Nodes (3): Caveman integration design spec, Orchestrator terse cost experiment, REA analysis of caveman hooks

### Community 90 - "2026-10-15-langgraph-orchestrator-design.md"
Cohesion: 0.50
Nodes (4): LangGraph orchestrator design spec, SqliteSaver checkpointer, Workflow contract as a graph, Verification is code (verify command per task)

### Community 91 - "review-two-reviewers-unattended eval"
Cohesion: 0.67
Nodes (3): Case: review-two-reviewers-unattended (scaffold.sh), c(), scaffold.sh script

### Community 92 - "planning-with-files skill (resolve-plan-dir.sh)"
Cohesion: 0.83
Nodes (3): resolve_from_env(), resolve_open_plan(), resolve-plan-dir.sh script

### Community 93 - "ui-ux-pro-max skill (pro-rules.md)"
Cohesion: 0.83
Nodes (4): Pro rules and pre-delivery checklist, Light/Dark mode contrast rules, Pre-Delivery Checklist (app UI), Touch target minimum (44pt iOS / 48dp Android)

### Community 94 - "ui-ux-pro-max skill (quick-reference.md)"
Cohesion: 0.50
Nodes (4): Quick Reference full rule set, Accessibility rules (CRITICAL), Performance rules (HIGH), Touch and Interaction rules (CRITICAL)

### Community 102 - "subagent-driven-development skill (SKILL.md)"
Cohesion: 0.67
Nodes (3): Fix loop (at most 3 rounds, then breaker stop 4; Minor deferred, plan-mandated ruled), Per-task loop: implementer, review, fix loop, Task review: spec compliance and task quality verdicts

## Knowledge Gaps
- **126 isolated node(s):** `PWF_OBSERVE_ROOT`, `XDG_CACHE_HOME`, `GIT_AUTHOR_EMAIL`, `GIT_AUTHOR_NAME`, `GIT_COMMITTER_EMAIL` (+121 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 531 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **15 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `scripts/search.py design search tool` connect `UI/UX search data (CSV), search.py and test-ui-ux.sh` to `test-ui-ux.sh`, `ui-ux-pro-max skill (reasoning_contract.py)`, `Design system generation (--design-system)`, `Config readers and gates (test-config.sh, code-gate, review-gate)`, `Rule categories by priority (10)`, `inherit-legacy-style skill and task-observer review (review.md)`, `Repo map sources (kilo.json, test-single-copy.sh)`, `ui-ux-pro-max skill (design-system-options.md)`, `design_system.py`, `ui-ux-pro-max skill (pro-rules.md)`, `ui-ux-pro-max skill (quick-reference.md)`?**
  _High betweenness centrality (0.094) - this node is a cross-community bridge._
- **Are the 2 inferred relationships involving `Task Plan Template` (e.g. with `analytics task plan template` and `Autonomous Task Plan Template`) actually correct?**
  _`Task Plan Template` has 2 INFERRED edges - model-reasoned connections that need verification._
- **What connects `PWF_OBSERVE_ROOT`, `XDG_CACHE_HOME`, `GIT_AUTHOR_EMAIL` to the rest of the system?**
  _126 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `refresh-graph.py finish, naming and merge checks` be split into smaller, more focused modules?**
  _Cohesion score 0.052884615384615384 - nodes in this community are weakly interconnected._
- **Why does `Writing Plans skill` connect `Repo map sources (kilo.json, test-single-copy.sh)` to `test-driven-development and receiving-code-review skills (contract.md)`, `Config readers and gates (test-config.sh, code-gate, review-gate)`, `inherit-legacy-style skill and task-observer review (review.md)`, `writing-plans self-review checks`, `writing-plans task structure and handoff`, `writing-plans skill`, `git`, `executing-plans skill`?**
  _High betweenness centrality (0.063) - this node is a cross-community bridge._
- **Should `task-observer skill` be split into smaller, more focused modules?**
  _Cohesion score 0.06120218579234973 - nodes in this community are weakly interconnected._
- **Why does `subagent-driven-development skill` connect `executing-plans skill` to `subagent-driven-development run ledger (run-ledger.md)`, `SDD Dispatch and Review Rules`, `subagent-driven-development skill`, `subagent-driven-development skill (SKILL.md)`, `Config readers and gates (test-config.sh, code-gate, review-gate)`, `requesting-code-review, secure-coding and using-superpowers skills`, `Repo map sources (kilo.json, test-single-copy.sh)`, `writing-plans self-review checks`, `Reviewer prompts and fix loop (code-reviewer.md, fix-loop.md)`?**
  _High betweenness centrality (0.059) - this node is a cross-community bridge._