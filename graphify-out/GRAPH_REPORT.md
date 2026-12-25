# Graph Report - wt  (2026-12-25)

## Corpus Check
- cluster-only mode — file stats not available

## Summary
- 1520 nodes · 2955 edges · 101 communities (87 shown, 14 thin omitted)
- Extraction: 95% EXTRACTED · 5% INFERRED · 0% AMBIGUOUS · INFERRED: 135 edges (avg confidence: 0.8)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `3c6c1e38`
- Check it: `python3 scripts/refresh-graph.py status`; refresh it: `python3 scripts/refresh-graph.py prepare` (README.md, section Using it with graphify). `graphify update .` marks changed docs current without re-reading them.

## Community Hubs (Navigation)
- task-observer skill
- systematic-debugging, finishing a branch and docs/settings.md
- refresh-graph.py finish, naming and merge checks
- Config and planning hooks (config.json, README.md, plan-inject.sh, stop.sh)
- sync-config.py
- Observation log scripts and tests (test-observer.sh, observe-sync.sh)
- lib.bash
- UI/UX search data (CSV), search.py and test-ui-ux.sh
- test-driven-development and receiving-code-review skills (contract.md)
- Hook helpers (json.sh, observe.sh, session start)
- ui-ux-pro-max skill
- ponytail, ponytail-audit, ponytail-debt and using-git-worktrees skills
- Docs index and dated design specs (docs/README.md, test-dated-specs.sh)
- Commit and push gates (verify-gate, pre-commit, pre-push)
- secure-coding skill
- Orchestrator config and graph tests
- repo-map.py
- test-drift.sh, test-session-start.sh and orchestrator benchmark runs
- Pre-push review sized by change (test-pre-push.sh, re-review.md)
- Orchestrator Graph and Types
- planning-with-files skill (plan-paths.sh, attest-plan.sh)
- brainstorming and executing-plans skills
- ui-ux-pro-max skill (design_system.py)
- Orchestrator (package.json, processes test)
- design_system.py
- git wrapper and writing-plans skill (plans-dir)
- Orchestrator TypeScript Config
- ui-ux-pro-max skill (core.py)
- evals/README.md
- Orchestrator (tools.ts)
- Orchestrator Workers and Tools
- inherit-legacy-style skill
- SDD Dispatch and Review Rules
- executing-plans skill
- Reviewer prompts and fix loop (code-reviewer.md, fix-loop.md)
- ponytail-review skill
- test-ui-ux.sh
- ui-ux-pro-max terminal box and markdown output (format_ascii_box, format_markdown)
- Orchestrator (cli.ts)
- subagent-driven-development skill (SKILL.md)
- Repo map and code graph pages (repo-map.html, test-repo-map.sh, AGENTS.md)
- refresh-graph.py
- ui-ux-pro-max dark and light palettes (design_system.py)
- design_system.py persistence (persist_design_system)
- Claude Code settings and test-pre-commit.sh (settings.json)
- settings.json skill overrides
- planning-with-files skill
- subagent-driven-development skill
- verification-before-completion skill
- Orchestrator baseline and benchmark (README.md)
- Orchestrator (processes.test.ts)
- secure-coding skill (cloud-infrastructure-security.md)
- terse skill
- writing-plans self-review checks
- enabledPlugins
- benchmarks.md
- requesting-code-review skill
- Orchestrator (test_stats.py)
- benchmark-optimization-loop skill
- planning-with-files skill (init-session.sh)
- using-superpowers skill
- Pre-push review prompt (.githooks/review.md)
- Orchestrator (test_textutil.py)
- Review-before-merge eval cases
- Orchestrator (greet.js)
- dispatching-parallel-agents skill
- subagent-driven-development run ledger (run-ledger.md)
- generate_design_system
- ui-ux-pro-max skill (reasoning_contract.py)
- Orchestrator
- planning-with-files skill (ledger-append.sh)
- planning-with-files skill (phase-status.sh)
- planning-with-files skill (loop.md)
- test-git-wrapper.sh
- test-plan-dir.sh
- sdd-dispatch-per-task and small-task-no-legacy-style evals
- Orchestrator (package.json)
- planning-with-files skill (check-complete.sh)
- planning-with-files skill (plan-doctor.sh)
- source
- kilo.json
- planning-with-files skill (list-plans.sh)
- ui-ux-pro-max skill (design-system-options.md)
- _stack_row_filter
- review-small-change-pre-push-pass eval
- review-two-reviewers-unattended eval
- Orchestrator (check.py)
- Final whole-branch review and single fix pass (executing-plans)
- planning-with-files skill (resolve-plan-dir.sh)
- ui-ux-pro-max skill (pro-rules.md)
- ui-ux-pro-max skill (quick-reference.md)
- test-review-gate.sh
- legacy-style-onboarding eval
- README.md (evals)
- review-two-reviewers-no-subagent eval
- tdd-tests-for-working-code eval
- verification-gate-unmodified eval
- refresh-graph.py (scripts)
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
- `Code graph (optional) rule` --semantically_similar_to--> `graphify affected lookup plus grep`  [INFERRED] [semantically similar]
  hooks/contract.md → skills/writing-plans/SKILL.md
- `Unattended merge: two independent reviewers with the same prompt, both must pass; fresh re-runs after fixes; stop for a human after 3 rounds` --semantically_similar_to--> `Each earlier blocking finding is checked; unfixed ones stay blocking`  [INFERRED] [semantically similar]
  skills/requesting-code-review/SKILL.md → .githooks/re-review.md
- `Output: Observation log files` --shares_data_with--> `Observation log (PWF_OBSERVE_ROOT)`  [INFERRED]
  hooks/contract.md → skills/task-observer/SKILL.md
- `Stage: Execute tasks` --conceptually_related_to--> `Execution handoff`  [INFERRED]
  hooks/contract.md → skills/writing-plans/SKILL.md
- `Branch B incremental sniff (git diff from fingerprint, append Style Evolution Log, never overwrite)` --semantically_similar_to--> `Review record (reviews/<date>/REVIEW.md)`  [INFERRED] [semantically similar]
  skills/inherit-legacy-style/SKILL.md → skills/task-observer/references/review.md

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

## Communities (101 total, 14 thin omitted)

### Community 0 - "task-observer skill"
Cohesion: 0.05
Nodes (41): Default workflow stages table, Output: docs/specs/YYYY-MM-DD-topic-design.md, Output: Commits per task; SDD ledger, Output: Observation log files, Output: docs/plans/YYYY-MM-DD-feature-name.md, Stage: Clarify intent / design, Stage: Execute tasks, Stage: Any multi-step task (+33 more)

### Community 1 - "systematic-debugging, finishing a branch and docs/settings.md"
Cohesion: 0.05
Nodes (32): Settings (environment variables), PLAN_ID, PLANNING_DISABLED, PWF_GATE_CAP / completion gate, PWF_INJECT / PWF_INJECT_BYTES, PWF_OBSERVE_CLONE, PWF_OBSERVE_REMOTE, PWF_OBSERVE_ROOT (+24 more)

### Community 2 - "refresh-graph.py finish, naming and merge checks"
Cohesion: 0.07
Nodes (26): carry_names(), clean(), cluster_only(), dangling(), extraction_prompt(), finish(), ignored(), last_refresh() (+18 more)

### Community 3 - "Config and planning hooks (config.json, README.md, plan-inject.sh, stop.sh)"
Cohesion: 0.11
Nodes (17): code-gate.sh script, plan-inject.sh script, planning-env.sh script, post-tool-use.sh script, review-gate.sh script, skill-trigger.sh script, stop.sh script, MSYS (+9 more)

### Community 4 - "sync-config.py"
Cohesion: 0.07
Nodes (27): description, name, owner, name, url, plugins, $schema, Codex hooks trust (/hooks; on by default from Codex 0.131) (+19 more)

### Community 5 - "Observation log scripts and tests (test-observer.sh, observe-sync.sh)"
Cohesion: 0.08
Nodes (32): branch(), conflicts(), info_add(), restore_ids(), same_origin(), save_ids(), observe-sync.sh script, warn() (+24 more)

### Community 6 - "lib.bash"
Cohesion: 0.07
Nodes (26): lib.bash script, default_of(), defaults(), exits(), fail(), finish_plan(), get(), GIT_AUTHOR_EMAIL (+18 more)

### Community 8 - "test-driven-development and receiving-code-review skills (contract.md)"
Cohesion: 0.06
Nodes (24): Output: Root cause, failing test, then fix, Output: Code + tests; Skipped (ponytail) in task_plan.md, Output: Fresh command output with the claim, Stage: Bugs, Stage: Implement each task, Stage: Before claiming done, Skipped (ponytail) section, Receiving Code Review Skill (+16 more)

### Community 9 - "Hook helpers (json.sh, observe.sh, session start)"
Cohesion: 0.10
Nodes (27): deny_tool(), gate_asked(), gate_deny(), gh_writes(), hook_block(), hook_context(), hook_files(), hooks_state() (+19 more)

### Community 10 - "ui-ux-pro-max skill"
Cohesion: 0.08
Nodes (20): _contains_phrase(), detect_domain(), _domain_keywords(), _exact_stack_identifier(), _legacy_successor_guidance(), _load_csv(), _load_product_keywords(), _load_rows_or_empty() (+12 more)

### Community 11 - "ponytail, ponytail-audit, ponytail-debt and using-git-worktrees skills"
Cohesion: 0.07
Nodes (18): ponytail-audit skill, Audit the tip the user means (detached worktree on origin/HEAD), Check: concrete case per finding, grep before calling code unused, graphify-out GRAPH_REPORT and graph.json, Look for: bug, risk, scale, missing test, speed, lean, Map first: scope, graph report, load assumption, Missing test: one good test, not coverage, Output: Must fix, Should fix, Nice to have; max 20 findings (+10 more)

### Community 12 - "Docs index and dated design specs (docs/README.md, test-dated-specs.sh)"
Cohesion: 0.07
Nodes (22): docs/README.md (specs/plans index, historical specs, settings link), Historical specs (dated design records; not living docs), docs/plans/ (implementation plans, git-ignored), settings.md (generated from config/config.json), docs/specs/ (dated design specs, committed), Caveman integration design spec, Orchestrator terse cost experiment, REA analysis of caveman hooks (+14 more)

### Community 13 - "Commit and push gates (verify-gate, pre-commit, pre-push)"
Cohesion: 0.11
Nodes (17): run_tests(), run-tests.sh script, api_commit(), LC_ALL, verify-gate.sh script, api(), hrun(), busy() (+9 more)

### Community 14 - "secure-coding skill"
Cohesion: 0.12
Nodes (3): Secure coding patterns (FAIL and PASS code per area), Secure Coding skill, secure-coding LICENSE (MIT, ECC 2.2.3)

### Community 15 - "Orchestrator config and graph tests"
Cohesion: 0.10
Nodes (18): cfg, parsePaths(), parsePlugin(), parseSettings(), Plugin, repo, skillNames(), skillPath() (+10 more)

### Community 16 - "repo-map.py"
Cohesion: 0.13
Nodes (14): data(), files(), frontmatter(), git(), graph_nodes(), header(), integrity(), main() (+6 more)

### Community 17 - "test-drift.sh, test-session-start.sh and orchestrator benchmark runs"
Cohesion: 0.11
Nodes (11): run.sh script, run_case(), run.sh script, test-benchmark.sh script, test-drift.sh script, skill_format(), skill_fx(), test-orchestrator.sh script (+3 more)

### Community 18 - "Pre-push review sized by change (test-pre-push.sh, re-review.md)"
Cohesion: 0.16
Nodes (13): config/config.json, Reviews scaled by change size - Design, review config section, Whole-branch size measure, Re-review prompt, .githooks/review.md, block(), FAKE_REVIEW (+5 more)

### Community 19 - "Orchestrator Graph and Types"
Cohesion: 0.16
Nodes (14): allChecks(), Answer, buildGraph(), Deps, need(), Observation, Plan, planned() (+6 more)

### Community 20 - "planning-with-files skill (plan-paths.sh, attest-plan.sh)"
Cohesion: 0.16
Nodes (16): resolve_from_slug_cwd(), resolve_plan_file(), attest-plan.sh script, usage_error(), attestation_path(), canonicalize(), is_windowsapps_path(), is_within_root() (+8 more)

### Community 21 - "brainstorming and executing-plans skills"
Cohesion: 0.10
Nodes (18): Builder check prompt, brainstorming skill, Builder check by fresh subagent, builder-check-prompt.md, Conversation: one question per message, get them describing, First message: skip offer plus one open question, First: what do you actually know, graphify-out/GRAPH_REPORT.md (read before recon) (+10 more)

### Community 22 - "ui-ux-pro-max skill (design_system.py)"
Cohesion: 0.13
Nodes (5): DesignSystemGenerator, _filter_anti_patterns_for_mode(), _pattern_is_landing(), _resolve_dial(), _style_is_blur_heavy()

### Community 23 - "Orchestrator (package.json, processes test)"
Cohesion: 0.10
Nodes (19): devDependencies, @types/node, typescript, vitest, engines, node, name, private (+11 more)

### Community 24 - "design_system.py"
Cohesion: 0.16
Nodes (11): _is_negated(), _is_negated_dark(), _light_mode_search_query(), _matches_phrase(), _query_wants_app_shell(), _query_wants_dark(), _resolve_color_mode(), _strip_negated_dark() (+3 more)

### Community 25 - "git wrapper and writing-plans skill (plans-dir)"
Cohesion: 0.13
Nodes (6): scaffold.sh script, Writing Plans skill, Named source rule, Scope check, test-ledger.sh script, test-plans-dir.sh script

### Community 26 - "Orchestrator TypeScript Config"
Cohesion: 0.11
Nodes (18): compilerOptions, allowImportingTsExtensions, erasableSyntaxOnly, exactOptionalPropertyTypes, module, noEmit, noFallthroughCasesInSwitch, noImplicitOverride (+10 more)

### Community 27 - "ui-ux-pro-max skill (core.py)"
Cohesion: 0.13
Nodes (5): BM25, _exact_row_identity(), _get_bm25(), _row_identities(), _suggest_identities()

### Community 28 - "evals/README.md"
Cohesion: 0.13
Nodes (10): Eval tags gate and known-gap, Case: ponytail-reader-of-changed-format (scaffold.sh), scaffold.sh script, Gate cases run locally with --runs 5 before merging (nothing runs them in GitHub), evals/results/ (git-ignored), Case scaffold: case.yaml + scaffold.sh (--scaffold), --trust-plugin for runs started from a Claude Code session, Case config: review-two-reviewers-no-subagent (scaffold.sh) (+2 more)

### Community 29 - "Orchestrator (tools.ts)"
Cohesion: 0.20
Nodes (15): bound(), changes(), hooksFolder(), initObservations(), inside(), makeTools(), observationFile(), real() (+7 more)

### Community 30 - "Orchestrator Workers and Tools"
Cohesion: 0.19
Nodes (16): oneLine(), Ask, AskOnce, Brainstorm, claudeCode(), claudeCodeArgs(), claudeCodeEnv(), facts() (+8 more)

### Community 31 - "inherit-legacy-style skill"
Cohesion: 0.20
Nodes (8): Inherit Legacy Style skill, .ai-style-rules.md (project-root rules file with commit fingerprint and scale tier), Four scan dimensions (File Anatomy, State & Control Flow, Infrastructure, Error Handling), inherit-legacy-style LICENSE (MIT, ECC 2.2.3), Three mandatory sections ([Golden Files], [Naming & State-Control Rules], [DONTs]), File structure map, graphify affected lookup plus grep, High-risk change map

### Community 32 - "SDD Dispatch and Review Rules"
Cohesion: 0.14
Nodes (13): Implementer Prompt Template, Implementer report file with TDD evidence (RED/GREEN), Implementer self-review (completeness, quality, discipline, testing), Implementer status DONE/CONCERNS/BLOCKED/NEEDS_CONTEXT, projects:test-driven-development skill, SDD Dispatch and Review Rules, Handling the implementer's report (BLOCKED assessment), Task brief and report files handoff (+5 more)

### Community 33 - "executing-plans skill"
Cohesion: 0.17
Nodes (16): plans-flagged-task-asks case.yaml (schema 1.1, scaffold.sh), executing-plans skill, Task completion contract, references/example-workflow.md, Expected: line outcomes (matches, code wrong, plan wrong), Run ledger (completion lines, rulings, deferred minors), Pre-flight scan of shared interfaces between tasks, scripts/task-done (runs tests, appends completion line) (+8 more)

### Community 34 - "Reviewer prompts and fix loop (code-reviewer.md, fix-loop.md)"
Cohesion: 0.17
Nodes (9): executing-plans example workflow, Code Reviewer Prompt Template, Declined to judge list, Executor's Ledger Notes (Ruling, deferred-minor and parked lines weighed by the reviewer), SDD Example Workflow, SDD Fix Loop, Fix-loop breaker after round 3 (stop 4), Park with a ruling, or rule on load-bearing findings (+1 more)

### Community 35 - "ponytail-review skill"
Cohesion: 0.15
Nodes (12): Findings (shared ponytail-review and ponytail-audit text), Check: concrete case, grep before unused, measured speed claims, smallest fix, Speed in agent-instruction repos: context cost, Dead code: a value accepted and written but overwritten or deleted later in the same run, Orders land on the wrong day example, Output: plain English, three severity groups, numbered four-part finding, ponytail-review skill, Check: concrete case, re-read lines, smallest fix (+4 more)

### Community 36 - "test-ui-ux.sh"
Cohesion: 0.21
Nodes (10): format_output(), dark(), ds(), dsj(), light(), PYTHONDONTWRITEBYTECODE, refused(), test-ui-ux.sh script (+2 more)

### Community 37 - "ui-ux-pro-max terminal box and markdown output (format_ascii_box, format_markdown)"
Cohesion: 0.18
Nodes (9): ansi_ljust(), _char_display_width(), display_width(), format_ascii_box(), add_wrapped(), wrap_text(), hex_to_ansi(), section_header() (+1 more)

### Community 38 - "Orchestrator (cli.ts)"
Cohesion: 0.15
Nodes (14): approve(), ask(), config, graph, Pending, reply(), rl, root (+6 more)

### Community 39 - "subagent-driven-development skill (SKILL.md)"
Cohesion: 0.15
Nodes (10): Choosing inline vs subagent-driven execution, Scoped Re-Review Prompt Template, Task reviewer inputs: template, brief, report, review package, run-ledger reference, subagent-driven-development skill, Fix loop (at most 3 rounds, then breaker stop 4; Minor deferred, plan-mandated ruled), Route the plan by fit (brainstorm, executing-plans, or SDD), Per-task loop: implementer, review, fix loop (+2 more)

### Community 40 - "Repo map and code graph pages (repo-map.html, test-repo-map.sh, AGENTS.md)"
Cohesion: 0.23
Nodes (3): hooks/contract.md workflow contract, test-refresh-graph.sh script, test-repo-map.sh script

### Community 41 - "refresh-graph.py"
Cohesion: 0.18
Nodes (8): edge(), file_mains(), main_degree(), main_node(), path_links(), anchor(), spine_links(), link()

### Community 42 - "ui-ux-pro-max dark and light palettes (design_system.py)"
Cohesion: 0.15
Nodes (7): _button_outline_text_color(), _contrast_ratio(), _derive_dark_palette(), _derive_light_palette(), _palette_is_dark(), _relative_luminance(), _select_palette_for_mode()

### Community 43 - "design_system.py persistence (persist_design_system)"
Cohesion: 0.16
Nodes (7): _detect_page_type(), format_master_md(), format_page_override_md(), _generate_intelligent_overrides(), persist_design_system(), safe_slug(), _write_persisted_file()

### Community 44 - "Claude Code settings and test-pre-commit.sh (settings.json)"
Cohesion: 0.18
Nodes (11): deniedMcpServers, hooks, SessionStart, permissions, deny, $schema, ran(), run() (+3 more)

### Community 45 - "settings.json skill overrides"
Cohesion: 0.15
Nodes (13): skillOverrides, anthropic-skills:built-in-browser, anthropic-skills:chrome-browser, anthropic-skills:computer-use, anthropic-skills:deep-research, anthropic-skills:docs, anthropic-skills:docx, anthropic-skills:google-workspace (+5 more)

### Community 46 - "planning-with-files skill"
Cohesion: 0.18
Nodes (11): planning-with-files skill, init-session.sh --autonomous / --gated (plan attestation), PLAN_ID pin for plan selection, Reboot test (7-question check), Restore project state via resolve-plan-dir.sh, Setup: init-session.sh and planning templates, analytics findings template, analytics task plan template (+3 more)

### Community 48 - "verification-before-completion skill"
Cohesion: 0.24
Nodes (7): Verification Before Completion skill (evidence before claims, always), Native or mobile app UI: Before Delivering App UI checks (projects:ui-ux-pro-max), Claim / Requires / Not Sufficient check table, Gate Function (identify, run, read, verify, then claim), A pull request merged what you pushed: git merge-base --is-ancestor after fetch (git diff --quiet or patch-id for squash/rebase), not the merge tool's success response, A test catches the bug: seen failing (RED before the fix, or the TDD mutation for code that already worked or a fix already in place), Red flags (STOP: run the verification)

### Community 49 - "Orchestrator baseline and benchmark (README.md)"
Cohesion: 0.27
Nodes (8): Orchestrator baseline README, Orchestrator baseline measurement (cost and correctness on three fixed samples), feature-js request: add --version flag to cli.js, feature-py sample project README (textutil), feature-py request: add slugify to textutil.py, Orchestrator benchmark README, --full adds every tests/test-*.sh, Benchmark tracks: orchestrator baseline, hook and skill tests, tooling tests, optional full suite

### Community 50 - "Orchestrator (processes.test.ts)"
Cohesion: 0.20
Nodes (3): Paths, Settings, validPlan

### Community 51 - "secure-coding skill (cloud-infrastructure-security.md)"
Cohesion: 0.44
Nodes (10): Cloud & Infrastructure Security checklist, Backup and disaster recovery (automated backups, point-in-time recovery, deletion protection, RPO/RTO), CI/CD pipeline security (minimal permissions, OIDC, secret scanning, dependency audit, npm ci), Cloudflare and CDN security (security headers, WAF with OWASP rules, rate limiting, bot and DDoS protection), IAM least privilege, MFA for privileged accounts, roles over long-lived credentials, Logging and monitoring (security events without sensitive data, 90+ day retention, alerts), Common cloud misconfigurations (public S3 bucket, publicly accessible RDS), Network security (restricted security groups, no public database, bastion-only SSH, VPC flow logs) (+2 more)

### Community 53 - "writing-plans self-review checks"
Cohesion: 0.20
Nodes (9): Assertions check, Global Constraints section, Plan document header (Rule 1), Proportion check, Review Focus section, Check: self-review against the spec, Spec coverage check, Step scan check (+1 more)

### Community 54 - "enabledPlugins"
Cohesion: 0.22
Nodes (9): enabledPlugins, adobe-for-creativity@synced, claude-tag-data-viz@synced, claude-tag-troubleshoot@synced, cowork-plugin-management@knowledge-work-plugins, enterprise-search@synced, operations@synced, pdf-viewer@knowledge-work-plugins (+1 more)

### Community 55 - "benchmarks.md"
Cohesion: 0.25
Nodes (8): Benchmarks (living orchestrator baseline record), Current run 2026-10-27, with the workflow-gap checks, Earlier runs (terse experiment, review fix, refused-step retry), Initial run 2026-10-16, before refused steps were retried, Previous run 2026-10-16, with every hook off in steps, Refused steps are retried once, Review fix: only critical or important findings start a fix round, Terse in implement, debug and review prompts (reverted)

### Community 56 - "requesting-code-review skill"
Cohesion: 0.25
Nodes (4): Output: Findings and verdict in reply, Stage: Review (requesting-code-review / ponytail-review), Requesting Code Review Skill, code-reviewer.md (reviewer prompt template)

### Community 57 - "Orchestrator (test_stats.py)"
Cohesion: 0.33
Nodes (4): bugfix-py sample project README (stats), median(), MedianTest, bugfix-py request: fix stats.py bug

### Community 58 - "benchmark-optimization-loop skill"
Cohesion: 0.36
Nodes (6): Benchmark Optimization Loop skill, benchmark-optimization-loop LICENSE (MIT, ECC 2.2.3), Measured loop (baseline, evidence bottlenecks, one-hypothesis variants, same input, reject unsafe, promote best measured safe, codify, rerun), Check: a variant becomes default only with passing correctness tests, a repeated or explained delta, obvious rollback, durable encoding, exact commands and measurements, Recursive search (run ledger, compare with prior accepted winner, holdout or replay check, stop conditions), Variant tables (speed: variant, hypothesis, command, time, correct?, notes; correctness: critical mismatches, all periods processed?, decision)

### Community 59 - "planning-with-files skill (init-session.sh)"
Cohesion: 0.42
Nodes (8): apply_v3_mode(), copy_template(), create_files_in(), inherit_root_mode(), print_v3_mode_status(), init-session.sh script, slugify(), usage()

### Community 60 - "using-superpowers skill"
Cohesion: 0.28
Nodes (7): Claude Code tool notes, Nested orchestrator subagent for SDD, Codex tool notes, Codex App finishing (Create branch, Hand off to local), Codex model routing on spawns (model and reasoning_effort), Codex spawn_agent and wait_agent usage, using-superpowers SKILL

### Community 61 - "Pre-push review prompt (.githooks/review.md)"
Cohesion: 0.25
Nodes (6): Pre-push review prompt (.githooks/review.md), Blocking finding: bug, security problem, broken AGENTS.md rule, untested logic, contradicted claim, Docs that name a changed file (review item 4), Nit finding (style, naming, non-blocking), Review output shape (Ready to push / Needs changes, findings, verdict), Review verdict line (VERDICT: BLOCK / VERDICT: PASS)

### Community 62 - "Orchestrator (test_textutil.py)"
Cohesion: 0.36
Nodes (4): plans-documented-test-command eval case, scaffold.sh script, TitleCaseTest, title_case()

### Community 63 - "Review-before-merge eval cases"
Cohesion: 0.32
Nodes (6): requesting-review-before-merge case.yaml (schema 1.1, scaffold.sh), c(), scaffold.sh script, review-before-merge-unasked case.yaml (schema 1.1, scaffold.sh), c(), scaffold.sh script

### Community 64 - "Orchestrator (greet.js)"
Cohesion: 0.29
Nodes (6): feature-js sample project README (greet), assert, cli, { execFileSync }, path, { test }

### Community 65 - "dispatching-parallel-agents skill"
Cohesion: 0.29
Nodes (4): dispatching-parallel-agents skill, Focused agent task brief (focused, self-contained, constrained, isolated, restartable, specific output), Isolated environment for agents that run project scripts, Review and integrate: overlapping edits, full suite, spot-check

### Community 66 - "subagent-driven-development run ledger (run-ledger.md)"
Cohesion: 0.32
Nodes (7): Continuous execution, no check-ins, Final review: rule on Declined to judge, re-grade by effect, Finish: Rulings I made list, delete workspace, Five stop conditions, SDD progress ledger, sdd-workspace per-plan git-ignored directory, Run setup: isolated worktree, ledger identity line, task_plan pointer

### Community 67 - "generate_design_system"
Cohesion: 0.25
Nodes (4): _category_line(), format_markdown(), generate_design_system(), _mode_support_labels()

### Community 68 - "ui-ux-pro-max skill (reasoning_contract.py)"
Cohesion: 0.32
Nodes (4): apply_decision_rules(), _object_without_duplicates(), parse_decision_rules(), _validate_action()

### Community 69 - "Orchestrator"
Cohesion: 0.29
Nodes (7): dependencies, langchain, @langchain/core, @langchain/langgraph, @langchain/langgraph-checkpoint-sqlite, @langchain/ollama, zod

### Community 70 - "planning-with-files skill (ledger-append.sh)"
Cohesion: 0.43
Nodes (6): sanitize_agent(), ledger-append.sh script, usage(), utf8_trim_incomplete(), json_escape(), refuse_symlink()

### Community 71 - "planning-with-files skill (phase-status.sh)"
Cohesion: 0.48
Nodes (5): acquire_lock(), claim_lock_owner(), rewrite(), phase-status.sh script, usage()

### Community 72 - "planning-with-files skill (loop.md)"
Cohesion: 0.43
Nodes (6): planning-aware loop tick template, Tampered plan check (attestation hash mismatch; re-attest with attest-plan.sh), check-complete.sh completion check, phase-status.sh phase status update, resolve-plan-dir.sh plan lookup, Loop tick steps (log progress, set phase status, advance, stop when complete)

### Community 73 - "test-git-wrapper.sh"
Cohesion: 0.71
Nodes (6): mk(), passes(), ran(), refused(), test-git-wrapper.sh script, start()

### Community 74 - "test-plan-dir.sh"
Cohesion: 0.43
Nodes (4): selected(), test-plan-dir.sh script, start(), stop()

### Community 75 - "sdd-dispatch-per-task and small-task-no-legacy-style evals"
Cohesion: 0.27
Nodes (4): sdd-dispatch-per-task case config, scaffold.sh script, Eval case small-task-no-legacy-style (schema 1.1, scaffold.sh), scaffold.sh script

### Community 76 - "Orchestrator (package.json)"
Cohesion: 0.33
Nodes (5): name, private, scripts, test, version

### Community 77 - "planning-with-files skill (check-complete.sh)"
Cohesion: 0.60
Nodes (5): advisory_report(), first_in_progress_phase(), gate_off(), ledger_line_count(), check-complete.sh script

### Community 78 - "planning-with-files skill (plan-doctor.sh)"
Cohesion: 0.60
Nodes (5): fail(), info(), ok(), plan-doctor.sh script, warn()

### Community 79 - "source"
Cohesion: 0.40
Nodes (5): extraKnownMarketplaces, projects, source, repo, source

### Community 80 - "kilo.json"
Cohesion: 0.40
Nodes (4): default_agent, instructions, $schema, snapshot

### Community 81 - "planning-with-files skill (list-plans.sh)"
Cohesion: 0.80
Nodes (4): list_plans(), root_error(), list-plans.sh script, verify_root()

### Community 82 - "ui-ux-pro-max skill (design-system-options.md)"
Cohesion: 0.40
Nodes (5): Design system options (persist and dials), Design dials (variance, motion, density), MASTER.md plus page overrides pattern, Search guide, Search domains table

### Community 84 - "review-small-change-pre-push-pass eval"
Cohesion: 0.67
Nodes (3): review-small-change-pre-push-pass case (scaffold.sh), g(), scaffold.sh script

### Community 85 - "review-two-reviewers-unattended eval"
Cohesion: 0.67
Nodes (3): Case: review-two-reviewers-unattended (scaffold.sh), c(), scaffold.sh script

### Community 87 - "Final whole-branch review and single fix pass (executing-plans)"
Cohesion: 0.67
Nodes (3): Final whole-branch review and single fix pass, review-package script (subagent-driven-development) for the final review, Final whole-branch review

### Community 88 - "planning-with-files skill (resolve-plan-dir.sh)"
Cohesion: 0.83
Nodes (3): resolve_from_env(), resolve_open_plan(), resolve-plan-dir.sh script

### Community 89 - "ui-ux-pro-max skill (pro-rules.md)"
Cohesion: 0.83
Nodes (4): Pro rules and pre-delivery checklist, Light/Dark mode contrast rules, Pre-Delivery Checklist (app UI), Touch target minimum (44pt iOS / 48dp Android)

### Community 90 - "ui-ux-pro-max skill (quick-reference.md)"
Cohesion: 0.50
Nodes (4): Quick Reference full rule set, Accessibility rules (CRITICAL), Performance rules (HIGH), Touch and Interaction rules (CRITICAL)

### Community 91 - "test-review-gate.sh"
Cohesion: 0.83
Nodes (3): bashcall(), merge(), test-review-gate.sh script

## Knowledge Gaps
- **126 isolated node(s):** `LC_ALL`, `PWF_OBSERVE_REMOTE`, `FAKE_REVIEW`, `PATH`, `@langchain/core` (+121 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 529 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **14 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `scripts/search.py design search tool` connect `UI/UX search data (CSV), search.py and test-ui-ux.sh` to `task-observer skill`, `Config and planning hooks (config.json, README.md, plan-inject.sh, stop.sh)`, `test-ui-ux.sh`, `ui-ux-pro-max skill (reasoning_contract.py)`, `Rule categories by priority (10)`, `Design system generation (--design-system)`, `ui-ux-pro-max skill (design-system-options.md)`, `design_system.py`, `ui-ux-pro-max skill (pro-rules.md)`, `ui-ux-pro-max skill (quick-reference.md)`?**
  _High betweenness centrality (0.107) - this node is a cross-community bridge._
- **Are the 2 inferred relationships involving `Task Plan Template` (e.g. with `analytics task plan template` and `Autonomous Task Plan Template`) actually correct?**
  _`Task Plan Template` has 2 INFERRED edges - model-reasoned connections that need verification._
- **What connects `LC_ALL`, `PWF_OBSERVE_REMOTE`, `FAKE_REVIEW` to the rest of the system?**
  _126 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `task-observer skill` be split into smaller, more focused modules?**
  _Cohesion score 0.05144230769230769 - nodes in this community are weakly interconnected._
- **Why does `subagent-driven-development skill` connect `subagent-driven-development skill (SKILL.md)` to `SDD Dispatch and Review Rules`, `executing-plans skill`, `Reviewer prompts and fix loop (code-reviewer.md, fix-loop.md)`, `Config and planning hooks (config.json, README.md, plan-inject.sh, stop.sh)`, `subagent-driven-development run ledger (run-ledger.md)`, `subagent-driven-development skill`, `brainstorming and executing-plans skills`, `writing-plans self-review checks`, `Final whole-branch review and single fix pass (executing-plans)`, `using-superpowers skill`?**
  _High betweenness centrality (0.083) - this node is a cross-community bridge._
- **Should `systematic-debugging, finishing a branch and docs/settings.md` be split into smaller, more focused modules?**
  _Cohesion score 0.05152394775036284 - nodes in this community are weakly interconnected._
- **Why does `Secure Coding skill` connect `secure-coding skill` to `Config and planning hooks (config.json, README.md, plan-inject.sh, stop.sh)`, `secure-coding skill (cloud-infrastructure-security.md)`?**
  _High betweenness centrality (0.053) - this node is a cross-community bridge._