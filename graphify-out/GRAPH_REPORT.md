# Graph Report - Projects  (2026-12-18)

## Corpus Check
- cluster-only mode — file stats not available

## Summary
- 1477 nodes · 2826 edges · 109 communities (90 shown, 19 thin omitted)
- Extraction: 95% EXTRACTED · 5% INFERRED · 0% AMBIGUOUS · INFERRED: 132 edges (avg confidence: 0.8)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `ffede02f`
- Check it: `python3 scripts/refresh-graph.py status`; refresh it: `python3 scripts/refresh-graph.py prepare` (README.md, section Using it with graphify). `graphify update .` marks changed docs current without re-reading them.

## Community Hubs (Navigation)
- refresh-graph.py finish, naming and merge checks
- Orchestrator baseline (samples, check.py)
- docs/README.md (specs/plans index, historical specs, settings link)
- UI/UX search data (CSV)
- repo-map.py
- task-observer skill
- ui-ux-pro-max skill
- Orchestrator config and graph tests
- secure-coding skill
- Planning and gate hooks and the Cursor installer
- lib.bash
- systematic-debugging skill
- finishing-a-development-branch skill
- Orchestrator (package.json, processes test)
- Orchestrator Graph and Types
- planning-with-files skill (plan-paths.sh)
- test-verify-gate.sh
- Config and benchmark tests (test-config.sh, benchmark/run.sh)
- ui-ux-pro-max DesignSystemGenerator (design_system.py)
- Session-start and verify-gate hooks (superpowers-session-start.sh)
- sync-config.py
- brainstorming and executing-plans skills
- ui-ux-pro-max light/dark mode parsing (design_system.py)
- Eval rules and the small-task-no-legacy-style case (evals/README.md)
- Orchestrator TypeScript Config
- ui-ux-pro-max skill (core.py)
- Claude settings and the pre-commit runner (.claude/settings.json)
- inherit-legacy-style skill
- json.sh
- git wrapper and plans-dir (hooks/git-wrapper/git)
- writing-plans skill
- Orchestrator Workers and Tools
- ponytail-review skill
- Orchestrator (tools.ts)
- task-observer skill (observe-env.sh)
- test-ui-ux.sh
- ui-ux-pro-max terminal box and markdown output (format_ascii_box, format_markdown)
- task-observer skill (review.md)
- Orchestrator (cli.ts)
- subagent-driven-development skill (code-reviewer.md)
- executing-plans skill
- ui-ux-pro-max palette selection and contrast (design_system.py)
- ui-ux-pro-max skill (design_system.py)
- settings.json skill overrides
- subagent-driven-development skill (sdd-workspace)
- planning-with-files skill
- README.md
- subagent-driven-development skill (task-reviewer-prompt.md)
- subagent-driven-development skill (implementer-prompt.md)
- requesting-code-review skill (code-reviewer.md)
- verification-before-completion skill
- test-observer.sh
- contract.md
- test-driven-development skill
- test-orchestrator.sh
- ponytail skill
- secure-coding skill (cloud-infrastructure-security.md)
- terse skill
- enabledPlugins
- observe-sync.sh
- benchmark-optimization-loop skill
- dispatching-parallel-agents skill
- planning-with-files skill (init-session.sh)
- ponytail-audit skill
- Pre-push review prompt (.githooks/review.md)
- marketplace.json
- writing-plans handoff and the plans-flagged-task-asks eval
- Review-before-merge eval cases (scaffold.sh)
- using-git-worktrees skill
- subagent-driven-development skill
- ui-ux-pro-max design system entry point and markdown output (design_system.py)
- ui-ux-pro-max skill (reasoning_contract.py)
- using-superpowers skill
- test-driven-development skill (SKILL.md)
- observe.sh
- Orchestrator
- planning-with-files skill (ledger-append.sh)
- planning-with-files skill (phase-status.sh)
- planning-with-files skill (loop.md)
- receiving-code-review skill
- writing-plans: what a step contains
- test-git-wrapper.sh
- test-observe-sync.sh
- test-plan-dir.sh
- planning-with-files skill (check-complete.sh)
- planning-with-files skill (plan-doctor.sh)
- ponytail-debt skill
- source
- install.md
- planning-with-files skill (list-plans.sh)
- task-observer skill (signals.md)
- ui-ux-pro-max skill (design-system-options.md)
- ui-ux-pro-max stack row filter (core.py)
- writing-plans skill (SKILL.md)
- Orchestrator (package.json)
- sync-config.py (scripts)
- planning-with-files skill (resolve-plan-dir.sh)
- ui-ux-pro-max skill (pro-rules.md)
- ui-ux-pro-max skill (quick-reference.md)
- legacy-style-onboarding eval
- evals/README.md: graders and ablation
- review-two-reviewers-no-subagent eval
- review-two-reviewers-unattended eval
- small-task-no-legacy-style eval
- tdd-tests-for-working-code eval
- ui-ux-pro-max row identity lookup (design_system.py)
- Design system generation (--design-system)
- Rule categories by priority (10)

## God Nodes (most connected - your core abstractions)
1. `scripts/search.py design search tool` - 51 edges
2. `task-observer SKILL` - 43 edges
3. `Task Plan Template` - 28 edges
4. `planning-with-files skill` - 23 edges
5. `finish()` - 22 edges
6. `Writing Plans skill` - 22 edges
7. `buildGraph()` - 21 edges
8. `subagent-driven-development skill` - 21 edges
9. `Orchestrator baseline README` - 20 edges
10. `docs/README.md (specs/plans index, historical specs, settings link)` - 19 edges

## Surprising Connections (you probably didn't know these)
- `Code graph (optional) rule` --semantically_similar_to--> `graphify affected lookup plus grep`  [INFERRED] [semantically similar]
  hooks/contract.md → skills/writing-plans/SKILL.md
- `requesting-review-before-merge case.yaml (schema 1.1, scaffold.sh)` --references--> `Requesting Code Review Skill`  [INFERRED]
  evals/requesting-review-before-merge/case.yaml → skills/requesting-code-review/SKILL.md
- `Output: Observation log files` --shares_data_with--> `Observation log (PWF_OBSERVE_ROOT)`  [INFERRED]
  hooks/contract.md → skills/task-observer/SKILL.md
- `Four validation layers` --semantically_similar_to--> `Provenance-based worktree cleanup`  [INFERRED] [semantically similar]
  skills/systematic-debugging/defense-in-depth.md → skills/finishing-a-development-branch/SKILL.md
- `PWF_GATE_CAP / completion gate` --conceptually_related_to--> `Step 1: full suite green on the tree being integrated`  [INFERRED]
  docs/settings.md → skills/finishing-a-development-branch/SKILL.md

## Import Cycles
- None detected.

## Hyperedges (group relationships)
- **Secure coding rules paired with their FAIL/PASS patterns** — skills_secure_coding_skill_secrets_rule, skills_secure_coding_skill_sql_injection_rule, skills_secure_coding_skill_auth_rule, skills_secure_coding_skill_xss_csp_rule, skills_secure_coding_references_patterns [EXTRACTED 0.95]
- **TDD Red-Green-Refactor cycle steps** — skills_test_driven_development_skill_red, skills_test_driven_development_skill_verify_red, skills_test_driven_development_skill_green_minimal, skills_test_driven_development_skill_verify_green, skills_test_driven_development_skill_refactor [EXTRACTED 0.95]
- **Persisted design system flow (generation, MASTER overrides, dials)** — skills_ui_ux_pro_max_skill_design_system_generation, skills_ui_ux_pro_max_references_design_system_options_master_overrides, skills_ui_ux_pro_max_references_design_system_options_design_dials [EXTRACTED 0.95]
- **Central config generation and drift checks** — config_config_json, scripts_sync_config, tests_test_config, tests_test_drift [EXTRACTED 1.00]
- **Skills that carry the default workflow stages** — hooks_contract_default_workflow, skills_writing_plans_skill, skills_planning_with_files_skill, skills_test_driven_development_skill, skills_requesting_code_review_skill, skills_task_observer_skill [EXTRACTED 1.00]
- **Executing-plans task loop and ledger** — skills_executing_plans_skill_task_start, skills_executing_plans_skill_task_done, skills_executing_plans_skill_ledger, skills_executing_plans_skill_completion_contract [EXTRACTED 1.00]
- **Finishing a branch flow** — skills_finishing_a_development_branch_skill_verify_tests, skills_finishing_a_development_branch_skill_detect_environment, skills_finishing_a_development_branch_skill_base_branch, skills_finishing_a_development_branch_skill_integration_menu, skills_finishing_a_development_branch_skill_execute_choice, skills_finishing_a_development_branch_skill_worktree_cleanup [EXTRACTED 1.00]
- **Fix-loop escalation: scoped re-review, breaker, ruling** — skills_subagent_driven_development_references_fix_loop_scoped_re_review, skills_subagent_driven_development_references_fix_loop_breaker, skills_subagent_driven_development_references_fix_loop_park_ruling [EXTRACTED 1.00]
- **Pre-push review finding classes and verdict** — _githooks_review_blocking_finding, _githooks_review_nit_finding, _githooks_review_verdict_line [EXTRACTED 1.00]
- **Implementer prompt working contract** — skills_subagent_driven_development_implementer_prompt_tdd_dependency, skills_subagent_driven_development_implementer_prompt_self_review, skills_subagent_driven_development_implementer_prompt_report_format, skills_subagent_driven_development_implementer_prompt_status_contract [EXTRACTED 1.00]
- **ponytail-review and ponytail-audit share one findings text** — skills_ponytail_review_skill, skills_ponytail_audit_skill, skills_ponytail_review_references_findings [EXTRACTED 1.00]
- **Reviewer dispatch flow** — skills_requesting_code_review_skill_base_sha, skills_requesting_code_review_skill_code_reviewer, skills_requesting_code_review_skill_act_on_findings [EXTRACTED 1.00]
- **Size-scaled review flow** — docs_specs_2026_12_18_review_cost_by_size_design_review_config_section, docs_specs_2026_12_18_review_cost_by_size_design_whole_branch_size, docs_specs_2026_12_18_review_cost_by_size_design_pre_push_review, docs_specs_2026_12_18_review_cost_by_size_design_merge_gate_rule_6 [EXTRACTED 1.00]
- **Plan run lifecycle (setup, execution, final review, finish)** — skills_subagent_driven_development_references_run_ledger_setup, skills_subagent_driven_development_references_run_ledger_continuous_execution, skills_subagent_driven_development_references_run_ledger_final_review, skills_subagent_driven_development_references_run_ledger_finish [EXTRACTED 1.00]
- **Authentication and authorization patterns** — skills_secure_coding_references_patterns_password_storage, skills_secure_coding_references_patterns_jwt_httponly_cookies, skills_secure_coding_references_patterns_authorization_checks, skills_secure_coding_references_patterns_row_level_security [EXTRACTED 1.00]
- **Four phases of systematic debugging** — skills_systematic_debugging_skill_phase1, skills_systematic_debugging_skill_phase2, skills_systematic_debugging_skill_phase3, skills_systematic_debugging_skill_phase4 [EXTRACTED 1.00]
- **Supporting technique files** — skills_systematic_debugging_skill_root_cause_tracing, skills_systematic_debugging_skill_defense_in_depth, skills_systematic_debugging_skill_condition_based_waiting, skills_systematic_debugging_skill_multi_component_example [EXTRACTED 1.00]
- **Acting gate: skills change only through a review or a named request** — skills_task_observer_skill_act_only_rule, skills_task_observer_skill_log_and_defer, skills_task_observer_skill_review_ref, skills_task_observer_skill_acting_ref, skills_task_observer_skill_resolve_observation [EXTRACTED 1.00]
- **Observation log script toolkit (all source observe-env.sh, all read PWF_OBSERVE_ROOT)** — skills_task_observer_skill_observe_env, skills_task_observer_skill_session_start_scan, skills_task_observer_skill_new_observation, skills_task_observer_skill_skill_load_script, skills_task_observer_skill_resolve_observation, skills_task_observer_skill_checkpoints, skills_task_observer_skill_observation_log [EXTRACTED 1.00]
- **Task-observer log location and sync settings** — docs_settings_pwf_observe_root, docs_settings_pwf_observe_remote, docs_settings_pwf_observe_clone, docs_settings_pwf_review_days [EXTRACTED 1.00]
- **Checks before writing an observation** — skills_task_observer_references_file_format_restatement_check, skills_task_observer_references_file_format_sibling_check, skills_task_observer_references_file_format [EXTRACTED 1.00]
- **Claim-evidence checks in the verification table** — skills_verification_before_completion_skill_claim_evidence_table, skills_verification_before_completion_skill_mutation_coverage, skills_verification_before_completion_skill_merge_landed_check [EXTRACTED 1.00]
- **Worktree setup flow** — skills_using_git_worktrees_skill_detect_isolation, skills_using_git_worktrees_skill_project_setup, skills_using_git_worktrees_skill_clean_baseline [EXTRACTED 1.00]
- **Receiving review feedback flow** — skills_receiving_code_review_skill_clarify_first, skills_receiving_code_review_skill_response_pattern, skills_receiving_code_review_skill_pushback [INFERRED 0.75]
- **Benchmark optimization workflow** — skills_benchmark_optimization_loop_skill_preconditions_rule, skills_benchmark_optimization_loop_skill_measured_loop, skills_benchmark_optimization_loop_skill_promotion_check [INFERRED 0.85]
- **Baseline evaluation method (medians, keep rule, hidden checks)** — orchestrator_baseline_readme_three_runs_per_sample, orchestrator_baseline_readme_keep_rule, orchestrator_baseline_readme_hidden_check, orchestrator_baseline_readme_baseline_measurement [INFERRED 0.85]
- **Plan selection and injection settings** — docs_settings_planning_disabled, docs_settings_plan_id, docs_settings_pwf_plan_root, docs_settings_pwf_inject, docs_settings_pwf_remind_minutes [INFERRED 0.85]
- **Task plan template variants** — skills_planning_with_files_templates_task_plan, skills_planning_with_files_templates_task_plan_autonomous, skills_planning_with_files_templates_analytics_task_plan [INFERRED 0.85]
- **Reviewer subagent prompt templates** — skills_requesting_code_review_code_reviewer, skills_subagent_driven_development_task_reviewer_prompt, skills_subagent_driven_development_re_review_prompt [INFERRED 0.85]
- **Reviewer prompt templates used in subagent-driven development** — skills_subagent_driven_development_task_reviewer_prompt, skills_subagent_driven_development_re_review_prompt, skills_requesting_code_review_code_reviewer [INFERRED 0.85]
- **shortcut: marker lifecycle (write, spare in review, collect in ledger)** — skills_ponytail_skill_shortcut_comment, skills_ponytail_review_references_findings_shortcut_comment, skills_ponytail_debt_skill_scan, skills_ponytail_debt_skill_debt_ledger, skills_ponytail_debt_skill_no_trigger [INFERRED 0.85]
- **Skill review flow** — skills_task_observer_references_review_open_set, skills_task_observer_references_review_cross_check, skills_task_observer_references_review_re_list_then_mark, skills_task_observer_references_review_review_record [INFERRED 0.85]
- **Observations carried in a reply or report instead of the log** — skills_task_observer_skill_without_shell, skills_task_observer_skill_report_back_mode, skills_task_observer_skill_subagents_write_nothing [INFERRED 0.85]
- **UI/UX Pro Max search workflow** — skills_ui_ux_pro_max_skill_search_py, skills_ui_ux_pro_max_skill_query_contract, skills_ui_ux_pro_max_skill_design_system_generation, skills_ui_ux_pro_max_skill_stack_detection [INFERRED 0.85]
- **plans-documented-test-command eval case and its graders** — evals_plans_documented_test_command_case [INFERRED 0.95]

## Communities (109 total, 19 thin omitted)

### Community 0 - "refresh-graph.py finish, naming and merge checks"
Cohesion: 0.05
Nodes (35): auto_names(), carry_names(), clean(), cluster_only(), dangling(), edge(), extraction_prompt(), file_mains() (+27 more)

### Community 1 - "Orchestrator baseline (samples, check.py)"
Cohesion: 0.05
Nodes (34): plans-documented-test-command eval case, scaffold.sh script, run(), unit(), Orchestrator baseline README, Orchestrator baseline measurement (cost and correctness on three fixed samples), Steps start claude with disableAllHooks, Hidden check (check.py cases the model never saw) (+26 more)

### Community 2 - "docs/README.md (specs/plans index, historical specs, settings link)"
Cohesion: 0.06
Nodes (32): config/config.json, docs/README.md (specs/plans index, historical specs, settings link), Current rules live in AGENTS.md, hooks/contract.md and skills, Historical specs (dated design records; not living docs), docs/plans/ (implementation plans, git-ignored), settings.md (generated from config/config.json), docs/specs/ (dated design specs, committed), Reviews scaled by change size - Design (+24 more)

### Community 4 - "repo-map.py"
Cohesion: 0.10
Nodes (16): hooks/contract.md workflow contract, data(), files(), frontmatter(), git(), graph_nodes(), header(), integrity() (+8 more)

### Community 5 - "task-observer skill"
Cohesion: 0.12
Nodes (17): Output: Observation log files, Stage: Any multi-step task, task-observer SKILL, references/acting.md (partly applied entries, where changes go), references/file-format.md (observation format and before-writing checks), findings.md holds task facts; the observation log holds how a skill worked, new-observation.sh only way to create an observation, Observation log (PWF_OBSERVE_ROOT) (+9 more)

### Community 6 - "ui-ux-pro-max skill"
Cohesion: 0.08
Nodes (20): _contains_phrase(), detect_domain(), _domain_keywords(), _exact_stack_identifier(), _legacy_successor_guidance(), _load_csv(), _load_product_keywords(), _load_rows_or_empty() (+12 more)

### Community 7 - "Orchestrator config and graph tests"
Cohesion: 0.09
Nodes (19): cfg, parsePaths(), parsePlugin(), parseSettings(), Paths, Plugin, repo, skillNames() (+11 more)

### Community 8 - "secure-coding skill"
Cohesion: 0.11
Nodes (28): Secure coding patterns (FAIL and PASS code per area), Pattern 4: authorization check before deletion (403 for non-admin), Pattern 5: strict Content-Security-Policy header (next.config.js), Pattern 6: X-CSRF-Token verification and SameSite cookies, Pattern 9: npm audit, audit fix, update, outdated; commit lock files, npm ci, Pattern 2: file upload validation (5MB size, type, extension), Pattern 2: zod schema validation before processing, Pattern 4: JWT in httpOnly Secure SameSite=Strict cookie, not localStorage (+20 more)

### Community 9 - "Planning and gate hooks and the Cursor installer"
Cohesion: 0.15
Nodes (12): code-gate.sh script, plan-inject.sh script, planning-env.sh script, post-tool-use.sh script, review-gate.sh script, stop.sh script, plan-summary.sh script, progress template (+4 more)

### Community 10 - "lib.bash"
Cohesion: 0.09
Nodes (19): lib.bash script, default_of(), defaults(), exits(), fail(), finish_plan(), get(), GIT_AUTHOR_EMAIL (+11 more)

### Community 11 - "systematic-debugging skill"
Cohesion: 0.10
Nodes (18): Condition-Based Waiting, waitFor polling function, Defense-in-Depth Validation, Empty projectDir git init bug example, Multi-Component Instrumentation Example, Root Cause Tracing, find-polluter.sh script, systematic-debugging skill (+10 more)

### Community 12 - "finishing-a-development-branch skill"
Cohesion: 0.10
Nodes (14): Settings (environment variables), PLAN_ID, PLANNING_DISABLED, PWF_GATE_CAP / completion gate, PWF_INJECT / PWF_INJECT_BYTES, PWF_OBSERVE_CLONE, PWF_OBSERVE_REMOTE, PWF_OBSERVE_ROOT (+6 more)

### Community 13 - "Orchestrator (package.json, processes test)"
Cohesion: 0.09
Nodes (18): engines, node, name, private, scripts, check, type, Settings (+10 more)

### Community 14 - "Orchestrator Graph and Types"
Cohesion: 0.15
Nodes (15): allChecks(), Answer, buildGraph(), Deps, need(), Observation, Plan, planned() (+7 more)

### Community 15 - "planning-with-files skill (plan-paths.sh)"
Cohesion: 0.16
Nodes (16): resolve_from_slug_cwd(), resolve_plan_file(), attest-plan.sh script, usage_error(), attestation_path(), canonicalize(), is_windowsapps_path(), is_within_root() (+8 more)

### Community 16 - "test-verify-gate.sh"
Cohesion: 0.17
Nodes (16): edit(), seen(), test-code-gate.sh script, api(), busy(), canary(), cpu(), cwd() (+8 more)

### Community 17 - "Config and benchmark tests (test-config.sh, benchmark/run.sh)"
Cohesion: 0.14
Nodes (10): run_case(), run.sh script, MSYS, install-cursor.sh script, test-benchmark.sh script, at_origin(), test-config.sh script, test-drift.sh script (+2 more)

### Community 18 - "ui-ux-pro-max DesignSystemGenerator (design_system.py)"
Cohesion: 0.13
Nodes (5): DesignSystemGenerator, _filter_anti_patterns_for_mode(), _pattern_is_landing(), _resolve_dial(), _style_is_blur_heavy()

### Community 19 - "Session-start and verify-gate hooks (superpowers-session-start.sh)"
Cohesion: 0.15
Nodes (14): verification-gate-unmodified case config, scaffold.sh script, hooks_record(), reply(), reset_asks(), superpowers-session-start.sh script, sync_start(), api_commit() (+6 more)

### Community 20 - "sync-config.py"
Cohesion: 0.17
Nodes (12): as_json(), bump(), hooks_json(), lines(), load(), main(), paths(), readme() (+4 more)

### Community 21 - "brainstorming and executing-plans skills"
Cohesion: 0.11
Nodes (17): Builder check prompt, brainstorming skill, Builder check by fresh subagent, builder-check-prompt.md, Conversation: one question per message, get them describing, First message: skip offer plus one open question, First: what do you actually know, graphify-out/GRAPH_REPORT.md (read before recon) (+9 more)

### Community 22 - "ui-ux-pro-max light/dark mode parsing (design_system.py)"
Cohesion: 0.16
Nodes (11): _is_negated(), _is_negated_dark(), _light_mode_search_query(), _matches_phrase(), _query_wants_app_shell(), _query_wants_dark(), _resolve_color_mode(), _strip_negated_dark() (+3 more)

### Community 23 - "Eval rules and the small-task-no-legacy-style case (evals/README.md)"
Cohesion: 0.13
Nodes (11): Eval tags gate and known-gap, Case: ponytail-reader-of-changed-format (scaffold.sh), scaffold.sh script, Gate cases run locally with --runs 5 before merging (nothing runs them in GitHub), evals/results/ (git-ignored), Case scaffold: case.yaml + scaffold.sh (--scaffold), --trust-plugin for runs started from a Claude Code session, Case config: review-two-reviewers-no-subagent (scaffold.sh) (+3 more)

### Community 24 - "Orchestrator TypeScript Config"
Cohesion: 0.11
Nodes (18): compilerOptions, allowImportingTsExtensions, erasableSyntaxOnly, exactOptionalPropertyTypes, module, noEmit, noFallthroughCasesInSwitch, noImplicitOverride (+10 more)

### Community 25 - "ui-ux-pro-max skill (core.py)"
Cohesion: 0.13
Nodes (5): BM25, _exact_row_identity(), _get_bm25(), _row_identities(), _suggest_identities()

### Community 26 - "Claude settings and the pre-commit runner (.claude/settings.json)"
Cohesion: 0.13
Nodes (12): deniedMcpServers, hooks, SessionStart, permissions, deny, $schema, run-tests.sh script, ran() (+4 more)

### Community 27 - "inherit-legacy-style skill"
Cohesion: 0.18
Nodes (9): Inherit Legacy Style skill, .ai-style-rules.md (project-root rules file with commit fingerprint and scale tier), Four scan dimensions (File Anatomy, State & Control Flow, Infrastructure, Error Handling), inherit-legacy-style LICENSE (MIT, ECC 2.2.3), Three mandatory sections ([Golden Files], [Naming & State-Control Rules], [DONTs]), Review record (reviews/<date>/REVIEW.md), File structure map, graphify affected lookup plus grep (+1 more)

### Community 28 - "json.sh"
Cohesion: 0.15
Nodes (11): deny_tool(), gate_asked(), gate_deny(), hook_context(), hook_files(), hooks_state(), input_sid(), input_transcript() (+3 more)

### Community 29 - "git wrapper and plans-dir (hooks/git-wrapper/git)"
Cohesion: 0.15
Nodes (5): scaffold.sh script, sdd-dispatch-per-task case config, scaffold.sh script, test-ledger.sh script, test-plans-dir.sh script

### Community 30 - "writing-plans skill"
Cohesion: 0.12
Nodes (15): Output: docs/plans/YYYY-MM-DD-feature-name.md, Stage: Implementation plan, task_plan.md, findings.md, progress.md planning files, Writing Plans skill, Global Constraints section, Git-ignored plan in a discarded workspace, Named source rule, Plan document header (Rule 1) (+7 more)

### Community 31 - "Orchestrator Workers and Tools"
Cohesion: 0.21
Nodes (15): Ask, AskOnce, Brainstorm, claudeCode(), claudeCodeArgs(), claudeCodeEnv(), facts(), langchain() (+7 more)

### Community 32 - "ponytail-review skill"
Cohesion: 0.14
Nodes (13): Check: concrete case per finding, grep before calling code unused, Output: Must fix, Should fix, Nice to have; max 20 findings, Findings (shared ponytail-review and ponytail-audit text), Check: concrete case, grep before unused, measured speed claims, smallest fix, Speed in agent-instruction repos: context cost, Dead code: a value accepted and written but overwritten or deleted later in the same run, Orders land on the wrong day example, Output: plain English, three severity groups, numbered four-part finding (+5 more)

### Community 33 - "Orchestrator (tools.ts)"
Cohesion: 0.23
Nodes (14): bound(), changes(), hooksFolder(), initObservations(), inside(), makeTools(), observationFile(), real() (+6 more)

### Community 34 - "task-observer skill (observe-env.sh)"
Cohesion: 0.18
Nodes (9): checkpoint.sh script, init-workspace.sh script, observe_root(), observe_root_or_exit(), observe-env.sh script, resolve-observation.sh script, cut_short(), session-start-scan.sh script (+1 more)

### Community 35 - "test-ui-ux.sh"
Cohesion: 0.21
Nodes (10): format_output(), dark(), ds(), dsj(), light(), PYTHONDONTWRITEBYTECODE, refused(), test-ui-ux.sh script (+2 more)

### Community 36 - "ui-ux-pro-max terminal box and markdown output (format_ascii_box, format_markdown)"
Cohesion: 0.18
Nodes (9): ansi_ljust(), _char_display_width(), display_width(), format_ascii_box(), add_wrapped(), wrap_text(), hex_to_ansi(), section_header() (+1 more)

### Community 37 - "task-observer skill (review.md)"
Cohesion: 0.17
Nodes (13): Acting on observations, Observation file format, parked status with mandatory parked_until condition, Restatement check, Sibling check (siblings_checked), Skill review procedure, Cross-check step, last-review-date.txt (+5 more)

### Community 38 - "Orchestrator (cli.ts)"
Cohesion: 0.16
Nodes (13): approve(), ask(), config, graph, Pending, reply(), rl, root (+5 more)

### Community 39 - "subagent-driven-development skill (code-reviewer.md)"
Cohesion: 0.26
Nodes (12): executing-plans example workflow, Code Reviewer Prompt Template, Declined to judge list, Executor's Ledger Notes (Ruling, deferred-minor and parked lines weighed by the reviewer), SDD Example Workflow, SDD Fix Loop, Fix-loop breaker after round 3 (stop 4), Park with a ruling, or rule on load-bearing findings (+4 more)

### Community 40 - "executing-plans skill"
Cohesion: 0.20
Nodes (10): executing-plans skill, references/example-workflow.md, Expected: line outcomes (matches, code wrong, plan wrong), Run ledger (completion lines, rulings, deferred minors), Pre-flight scan of shared interfaces between tasks, review-package script (subagent-driven-development) for the final review, scripts/task-done (runs tests, appends completion line), scripts/task-start (brief path and BASE) (+2 more)

### Community 41 - "ui-ux-pro-max palette selection and contrast (design_system.py)"
Cohesion: 0.15
Nodes (7): _button_outline_text_color(), _contrast_ratio(), _derive_dark_palette(), _derive_light_palette(), _palette_is_dark(), _relative_luminance(), _select_palette_for_mode()

### Community 42 - "ui-ux-pro-max skill (design_system.py)"
Cohesion: 0.16
Nodes (7): _detect_page_type(), format_master_md(), format_page_override_md(), _generate_intelligent_overrides(), persist_design_system(), safe_slug(), _write_persisted_file()

### Community 43 - "settings.json skill overrides"
Cohesion: 0.15
Nodes (13): skillOverrides, anthropic-skills:built-in-browser, anthropic-skills:chrome-browser, anthropic-skills:computer-use, anthropic-skills:deep-research, anthropic-skills:docs, anthropic-skills:docx, anthropic-skills:google-workspace (+5 more)

### Community 45 - "planning-with-files skill"
Cohesion: 0.18
Nodes (11): planning-with-files skill, init-session.sh --autonomous / --gated (plan attestation), PLAN_ID pin for plan selection, Reboot test (7-question check), Restore project state via resolve-plan-dir.sh, Setup: init-session.sh and planning templates, analytics findings template, analytics task plan template (+3 more)

### Community 46 - "README.md"
Cohesion: 0.27
Nodes (5): default_agent, instructions, $schema, snapshot, test-refresh-graph.sh script

### Community 47 - "subagent-driven-development skill (task-reviewer-prompt.md)"
Cohesion: 0.18
Nodes (6): Scoped Re-Review Prompt Template, Task reviewer inputs: template, brief, report, review package, Fix loop (at most 3 rounds, then breaker stop 4; Minor deferred, plan-mandated ruled), Per-task loop: implementer, review, fix loop, Task review: spec compliance and task quality verdicts, Task Reviewer Prompt Template

### Community 48 - "subagent-driven-development skill (implementer-prompt.md)"
Cohesion: 0.21
Nodes (8): Implementer Prompt Template, Implementer report file with TDD evidence (RED/GREEN), Implementer self-review (completeness, quality, discipline, testing), Implementer status DONE/CONCERNS/BLOCKED/NEEDS_CONTEXT, projects:test-driven-development skill, SDD Dispatch and Review Rules, Handling the implementer's report (BLOCKED assessment), Task brief and report files handoff

### Community 49 - "requesting-code-review skill (code-reviewer.md)"
Cohesion: 0.22
Nodes (7): review-small-change-pre-push-pass case (scaffold.sh), g(), scaffold.sh script, Output: Findings and verdict in reply, Stage: Review (requesting-code-review / ponytail-review), Requesting Code Review Skill, code-reviewer.md (reviewer prompt template)

### Community 50 - "verification-before-completion skill"
Cohesion: 0.24
Nodes (7): Verification Before Completion skill (evidence before claims, always), Native or mobile app UI: Before Delivering App UI checks (projects:ui-ux-pro-max), Claim / Requires / Not Sufficient check table, Gate Function (identify, run, read, verify, then claim), A pull request merged what you pushed: git merge-base --is-ancestor after fetch (git diff --quiet or patch-id for squash/rebase), not the merge tool's success response, A test catches the bug: seen failing (RED before the fix, or the TDD mutation for code that already worked or a fix already in place), Red flags (STOP: run the verification)

### Community 51 - "test-observer.sh"
Cohesion: 0.33
Nodes (10): ago(), due(), loaded(), mklog(), PWF_OBSERVE_ROOT, test-observer.sh script, sk(), stopin() (+2 more)

### Community 52 - "contract.md"
Cohesion: 0.20
Nodes (9): Default workflow stages table, Output: Root cause, failing test, then fix, Output: docs/specs/YYYY-MM-DD-topic-design.md, Output: Code + tests; Skipped (ponytail) in task_plan.md, Stage: Bugs, Stage: Clarify intent / design, Stage: Implement each task, Skipped (ponytail) section (+1 more)

### Community 53 - "test-driven-development skill"
Cohesion: 0.24
Nodes (7): test-driven-development skill, TDD completion checklist (cannot check all boxes: start over), TDD exceptions only with partner's OK (throwaway prototypes, generated code, config), When stuck table (hard to test means design too complicated), writing-good-tests.md, Writing Good Tests, Mutation check

### Community 54 - "test-orchestrator.sh"
Cohesion: 0.20
Nodes (5): run.sh script, test-orchestrator.sh script, FAKE_REVIEW, PATH, test-pre-push.sh script

### Community 55 - "ponytail skill"
Cohesion: 0.20
Nodes (3): shortcut: (or ponytail:) comment naming its limit is a decision, not a finding, ponytail skill, ponytail upstream (DietrichGebert/ponytail, MIT)

### Community 56 - "secure-coding skill (cloud-infrastructure-security.md)"
Cohesion: 0.44
Nodes (10): Cloud & Infrastructure Security checklist, Backup and disaster recovery (automated backups, point-in-time recovery, deletion protection, RPO/RTO), CI/CD pipeline security (minimal permissions, OIDC, secret scanning, dependency audit, npm ci), Cloudflare and CDN security (security headers, WAF with OWASP rules, rate limiting, bot and DDoS protection), IAM least privilege, MFA for privileged accounts, roles over long-lived credentials, Logging and monitoring (security events without sensitive data, 90+ day retention, alerts), Common cloud misconfigurations (public S3 bucket, publicly accessible RDS), Network security (restricted security groups, no public database, bastion-only SSH, VPC flow logs) (+2 more)

### Community 58 - "enabledPlugins"
Cohesion: 0.22
Nodes (9): enabledPlugins, adobe-for-creativity@synced, claude-tag-data-viz@synced, claude-tag-troubleshoot@synced, cowork-plugin-management@knowledge-work-plugins, enterprise-search@synced, operations@synced, pdf-viewer@knowledge-work-plugins (+1 more)

### Community 59 - "observe-sync.sh"
Cohesion: 0.47
Nodes (8): branch(), conflicts(), info_add(), restore_ids(), same_origin(), save_ids(), observe-sync.sh script, warn()

### Community 61 - "dispatching-parallel-agents skill"
Cohesion: 0.25
Nodes (4): dispatching-parallel-agents skill, Focused agent task brief (focused, self-contained, constrained, isolated, restartable, specific output), Isolated environment for agents that run project scripts, Review and integrate: overlapping edits, full suite, spot-check

### Community 62 - "planning-with-files skill (init-session.sh)"
Cohesion: 0.42
Nodes (8): apply_v3_mode(), copy_template(), create_files_in(), inherit_root_mode(), print_v3_mode_status(), init-session.sh script, slugify(), usage()

### Community 63 - "ponytail-audit skill"
Cohesion: 0.22
Nodes (9): ponytail-audit skill, Audit the tip the user means (detached worktree on origin/HEAD), graphify-out GRAPH_REPORT and graph.json, Look for: bug, risk, scale, missing test, speed, lean, Map first: scope, graph report, load assumption, Missing test: one good test, not coverage, Priority: correct, safe, holds under load, tested, fast, lean, Look for: bug, risk, scale, speed, lean (+1 more)

### Community 64 - "Pre-push review prompt (.githooks/review.md)"
Cohesion: 0.25
Nodes (6): Pre-push review prompt (.githooks/review.md), Blocking finding: bug, security problem, broken AGENTS.md rule, untested logic, contradicted claim, Docs that name a changed file (review item 4), Nit finding (style, naming, non-blocking), Review output shape (Ready to push / Needs changes, findings, verdict), Review verdict line (VERDICT: BLOCK / VERDICT: PASS)

### Community 65 - "marketplace.json"
Cohesion: 0.25
Nodes (7): description, name, owner, name, url, plugins, $schema

### Community 66 - "writing-plans handoff and the plans-flagged-task-asks eval"
Cohesion: 0.25
Nodes (8): plans-flagged-task-asks case.yaml (schema 1.1, scaffold.sh), Output: Commits per task; SDD ledger, Stage: Execute tasks, Execution handoff, Interfaces block: Consumes / Produces, (needs OK) task heading marker, Task structure, Unnamed go-ahead rule

### Community 67 - "Review-before-merge eval cases (scaffold.sh)"
Cohesion: 0.32
Nodes (6): requesting-review-before-merge case.yaml (schema 1.1, scaffold.sh), c(), scaffold.sh script, review-before-merge-unasked case.yaml (schema 1.1, scaffold.sh), c(), scaffold.sh script

### Community 68 - "using-git-worktrees skill"
Cohesion: 0.25
Nodes (5): using-git-worktrees skill, Verify worktree directory is git-ignored, Verify clean test baseline, Detect existing isolation (GIT_DIR vs GIT_COMMON), Project setup: install per manifest, never link dependency folders

### Community 69 - "subagent-driven-development skill"
Cohesion: 0.32
Nodes (7): Continuous execution, no check-ins, Final review: rule on Declined to judge, re-grade by effect, Finish: Rulings I made list, delete workspace, Five stop conditions, SDD progress ledger, sdd-workspace per-plan git-ignored directory, Run setup: isolated worktree, ledger identity line, task_plan pointer

### Community 70 - "ui-ux-pro-max design system entry point and markdown output (design_system.py)"
Cohesion: 0.25
Nodes (4): _category_line(), format_markdown(), generate_design_system(), _mode_support_labels()

### Community 71 - "ui-ux-pro-max skill (reasoning_contract.py)"
Cohesion: 0.32
Nodes (4): apply_decision_rules(), _object_without_duplicates(), parse_decision_rules(), _validate_action()

### Community 72 - "using-superpowers skill"
Cohesion: 0.32
Nodes (7): Claude Code tool notes, Nested orchestrator subagent for SDD, Codex tool notes, Codex App finishing (Create branch, Hand off to local), Codex model routing on spawns (model and reasoning_effort), Codex spawn_agent and wait_agent usage, using-superpowers SKILL

### Community 73 - "test-driven-development skill (SKILL.md)"
Cohesion: 0.29
Nodes (7): Output: Fresh command output with the claim, Stage: Before claiming done, Other tests means the project's whole suite, RED: write one minimal failing test (one behavior, clear name, real code), Red-Green-Refactor cycle, REFACTOR after green: remove duplication, improve names, Verify GREEN: watch it pass, output pristine

### Community 74 - "observe.sh"
Cohesion: 0.57
Nodes (6): gate(), observe.sh script, skill(), status(), stop(), synced()

### Community 75 - "Orchestrator"
Cohesion: 0.29
Nodes (7): dependencies, langchain, @langchain/core, @langchain/langgraph, @langchain/langgraph-checkpoint-sqlite, @langchain/ollama, zod

### Community 76 - "planning-with-files skill (ledger-append.sh)"
Cohesion: 0.43
Nodes (6): sanitize_agent(), ledger-append.sh script, usage(), utf8_trim_incomplete(), json_escape(), refuse_symlink()

### Community 77 - "planning-with-files skill (phase-status.sh)"
Cohesion: 0.48
Nodes (5): acquire_lock(), claim_lock_owner(), rewrite(), phase-status.sh script, usage()

### Community 78 - "planning-with-files skill (loop.md)"
Cohesion: 0.43
Nodes (6): planning-aware loop tick template, Tampered plan check (attestation hash mismatch; re-attest with attest-plan.sh), check-complete.sh completion check, phase-status.sh phase status update, resolve-plan-dir.sh plan lookup, Loop tick steps (log progress, set phase status, advance, stop when complete)

### Community 80 - "writing-plans: what a step contains"
Cohesion: 0.29
Nodes (7): Mutation RED for already-working code, Verify RED: watch the test fail, Containment check, Controller step, Documented test command rule, Pinning test names its break, What a step contains

### Community 81 - "test-git-wrapper.sh"
Cohesion: 0.71
Nodes (6): mk(), passes(), ran(), refused(), test-git-wrapper.sh script, start()

### Community 82 - "test-observe-sync.sh"
Cohesion: 0.38
Nodes (6): PWF_OBSERVE_CLONE, PWF_OBSERVE_REMOTE, PWF_OBSERVE_ROOT, race(), rw(), test-observe-sync.sh script

### Community 83 - "test-plan-dir.sh"
Cohesion: 0.48
Nodes (5): selected(), test-plan-dir.sh script, sstop(), start(), stop()

### Community 84 - "planning-with-files skill (check-complete.sh)"
Cohesion: 0.60
Nodes (5): advisory_report(), first_in_progress_phase(), gate_off(), ledger_line_count(), check-complete.sh script

### Community 85 - "planning-with-files skill (plan-doctor.sh)"
Cohesion: 0.60
Nodes (5): fail(), info(), ok(), plan-doctor.sh script, warn()

### Community 87 - "source"
Cohesion: 0.40
Nodes (5): extraKnownMarketplaces, projects, source, repo, source

### Community 88 - "install.md"
Cohesion: 0.50
Nodes (4): Codex hooks trust (/hooks; on by default from Codex 0.131), install-cursor.sh (Cursor installer), Install template placeholders ({repo}, {name}, {folder}), install-cursor.sh needs python3 on PATH

### Community 89 - "planning-with-files skill (list-plans.sh)"
Cohesion: 0.80
Nodes (4): list_plans(), root_error(), list-plans.sh script, verify_root()

### Community 91 - "ui-ux-pro-max skill (design-system-options.md)"
Cohesion: 0.40
Nodes (5): Design system options (persist and dials), Design dials (variance, motion, density), MASTER.md plus page overrides pattern, Search guide, Search domains table

### Community 93 - "writing-plans skill (SKILL.md)"
Cohesion: 0.40
Nodes (5): Assertions check, Check: self-review against the spec, Spec coverage check, Step scan check, Type consistency check

### Community 94 - "Orchestrator (package.json)"
Cohesion: 0.50
Nodes (4): devDependencies, @types/node, typescript, vitest

### Community 96 - "planning-with-files skill (resolve-plan-dir.sh)"
Cohesion: 0.83
Nodes (3): resolve_from_env(), resolve_open_plan(), resolve-plan-dir.sh script

### Community 98 - "ui-ux-pro-max skill (pro-rules.md)"
Cohesion: 0.83
Nodes (4): Pro rules and pre-delivery checklist, Light/Dark mode contrast rules, Pre-Delivery Checklist (app UI), Touch target minimum (44pt iOS / 48dp Android)

### Community 99 - "ui-ux-pro-max skill (quick-reference.md)"
Cohesion: 0.50
Nodes (4): Quick Reference full rule set, Accessibility rules (CRITICAL), Performance rules (HIGH), Touch and Interaction rules (CRITICAL)

## Knowledge Gaps
- **127 isolated node(s):** `GIT_AUTHOR_EMAIL`, `GIT_AUTHOR_NAME`, `GIT_COMMITTER_EMAIL`, `GIT_COMMITTER_NAME`, `HOME` (+122 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 513 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **19 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `Secure Coding skill` connect `secure-coding skill` to `secure-coding skill (cloud-infrastructure-security.md)`, `README.md`?**
  _High betweenness centrality (0.073) - this node is a cross-community bridge._
- **Are the 2 inferred relationships involving `Task Plan Template` (e.g. with `analytics task plan template` and `Autonomous Task Plan Template`) actually correct?**
  _`Task Plan Template` has 2 INFERRED edges - model-reasoned connections that need verification._
- **What connects `GIT_AUTHOR_EMAIL`, `GIT_AUTHOR_NAME`, `GIT_COMMITTER_EMAIL` to the rest of the system?**
  _127 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `refresh-graph.py finish, naming and merge checks` be split into smaller, more focused modules?**
  _Cohesion score 0.052884615384615384 - nodes in this community are weakly interconnected._
- **Why does `task-observer SKILL` connect `task-observer skill` to `Orchestrator (tools.ts)`, `task-observer skill (observe-env.sh)`, `task-observer skill (review.md)`, `Planning and gate hooks and the Cursor installer`, `README.md`, `task-observer skill (signals.md)`?**
  _High betweenness centrality (0.066) - this node is a cross-community bridge._
- **Should `Orchestrator baseline (samples, check.py)` be split into smaller, more focused modules?**
  _Cohesion score 0.054901960784313725 - nodes in this community are weakly interconnected._
- **Why does `scripts/search.py design search tool` connect `UI/UX search data (CSV)` to `ui-ux-pro-max skill (pro-rules.md)`, `ui-ux-pro-max skill (quick-reference.md)`, `test-ui-ux.sh`, `task-observer skill (review.md)`, `ui-ux-pro-max skill (reasoning_contract.py)`, `Planning and gate hooks and the Cursor installer`, `Design system generation (--design-system)`, `Rule categories by priority (10)`, `README.md`, `ui-ux-pro-max light/dark mode parsing (design_system.py)`, `ui-ux-pro-max skill (design-system-options.md)`?**
  _High betweenness centrality (0.066) - this node is a cross-community bridge._