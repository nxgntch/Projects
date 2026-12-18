# Graph Report - Projects  (2026-12-18)

## Corpus Check
- cluster-only mode — file stats not available

## Summary
- 1471 nodes · 2818 edges · 104 communities (88 shown, 16 thin omitted)
- Extraction: 95% EXTRACTED · 5% INFERRED · 0% AMBIGUOUS · INFERRED: 133 edges (avg confidence: 0.8)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `5ff00914`
- Check it: `python3 scripts/refresh-graph.py status`; refresh it: `python3 scripts/refresh-graph.py prepare` (README.md, section Using it with graphify). `graphify update .` marks changed docs current without re-reading them.

## Community Hubs (Navigation)
- Orchestrator baseline (samples, check.py)
- task-observer skill
- systematic-debugging skill and find-polluter.sh
- repo-map.py
- Observation log hooks and tests (observe.sh, observe-sync.sh)
- docs/README.md (specs/plans index, historical specs, settings link)
- UI/UX search data (CSV)
- ui-ux-pro-max skill
- refresh-graph.py finish, naming and merge checks
- Planning and gate hooks and the Cursor installer
- lib.bash
- secure-coding skill
- Orchestrator config and graph tests
- Drift and pre-push tests with the SDD task scripts
- subagent-driven-development skill (dispatch.md)
- Orchestrator Graph and Types
- sync-config.py
- planning-with-files skill (plan-paths.sh)
- test-verify-gate.sh
- brainstorming and executing-plans skills
- ui-ux-pro-max DesignSystemGenerator (design_system.py)
- Orchestrator (package.json, processes test)
- ui-ux-pro-max light/dark mode parsing (design_system.py)
- Orchestrator TypeScript Config
- ui-ux-pro-max skill (core.py)
- Claude settings and the pre-commit runner (.claude/settings.json)
- inherit-legacy-style skill
- json.sh
- Orchestrator (tools.ts)
- Orchestrator Workers and Tools
- Session-start and verify-gate hooks (superpowers-session-start.sh)
- writing-plans skill
- test-ui-ux.sh
- ui-ux-pro-max terminal box and markdown output (format_ascii_box, format_markdown)
- requesting-code-review skill (code-reviewer.md)
- Orchestrator (cli.ts)
- git wrapper and plans-dir (hooks/git-wrapper/git)
- refresh-graph.py
- executing-plans skill
- ui-ux-pro-max palette selection and contrast (design_system.py)
- ui-ux-pro-max skill (design_system.py)
- settings.json skill overrides
- planning-with-files skill
- subagent-driven-development skill (implementer-prompt.md)
- Config and benchmark tests (test-config.sh, benchmark/run.sh)
- refresh-graph.py (scripts)
- verification-before-completion skill
- Eval rules and the small-task-no-legacy-style case (evals/README.md)
- contract.md
- test-driven-development skill
- Orchestrator (processes.test.ts)
- ponytail skill
- secure-coding skill (cloud-infrastructure-security.md)
- terse skill
- enabledPlugins
- benchmark-optimization-loop skill
- dispatching-parallel-agents skill
- planning-with-files skill (init-session.sh)
- ponytail-review skill
- Pre-push review prompt (.githooks/review.md)
- marketplace.json
- writing-plans handoff and the plans-flagged-task-asks eval
- Eval case scaffolds (scaffold.sh, case.yaml)
- Review-before-merge eval cases (scaffold.sh)
- using-git-worktrees skill
- subagent-driven-development skill
- ui-ux-pro-max design system entry point and markdown output (design_system.py)
- ui-ux-pro-max skill (reasoning_contract.py)
- using-superpowers skill
- test-driven-development skill (SKILL.md)
- Orchestrator
- status
- planning-with-files skill (ledger-append.sh)
- planning-with-files skill (phase-status.sh)
- planning-with-files skill (loop.md)
- ponytail-audit skill
- ponytail-review skill (SKILL.md)
- receiving-code-review skill
- writing-plans: what a step contains
- test-git-wrapper.sh
- test-plan-dir.sh
- planning-with-files skill (check-complete.sh)
- planning-with-files skill (plan-doctor.sh)
- ponytail-debt skill
- source
- install.md
- planning-with-files skill (list-plans.sh)
- ui-ux-pro-max skill (design-system-options.md)
- ui-ux-pro-max stack row filter (core.py)
- writing-plans skill (SKILL.md)
- review-two-reviewers-unattended eval
- planning-with-files skill (resolve-plan-dir.sh)
- ui-ux-pro-max skill (pro-rules.md)
- ui-ux-pro-max skill (quick-reference.md)
- legacy-style-onboarding eval
- README.md
- sdd-dispatch-per-task eval
- small-task-no-legacy-style eval
- tdd-tests-for-working-code eval
- verification-budget-headroom eval
- verification-gate-unmodified eval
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
- `Output: Observation log files` --shares_data_with--> `Observation log (PWF_OBSERVE_ROOT)`  [INFERRED]
  hooks/contract.md → skills/task-observer/SKILL.md
- `requesting-review-before-merge case.yaml (schema 1.1, scaffold.sh)` --references--> `Requesting Code Review Skill`  [INFERRED]
  evals/requesting-review-before-merge/case.yaml → skills/requesting-code-review/SKILL.md
- `Stage: Any multi-step task` --conceptually_related_to--> `Act only in a review, on a named request, or on wrong output`  [INFERRED]
  hooks/contract.md → skills/task-observer/SKILL.md
- `executing-plans example workflow` --conceptually_related_to--> `Park with a ruling, or rule on load-bearing findings`  [INFERRED]
  skills/executing-plans/references/example-workflow.md → skills/subagent-driven-development/references/fix-loop.md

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

## Communities (104 total, 16 thin omitted)

### Community 0 - "Orchestrator baseline (samples, check.py)"
Cohesion: 0.05
Nodes (35): plans-documented-test-command eval case, scaffold.sh script, run(), unit(), Orchestrator baseline README, Orchestrator baseline measurement (cost and correctness on three fixed samples), Steps start claude with disableAllHooks, Hidden check (check.py cases the model never saw) (+27 more)

### Community 1 - "task-observer skill"
Cohesion: 0.07
Nodes (31): Output: Observation log files, Stage: Any multi-step task, Acting on observations, Observation file format, parked status with mandatory parked_until condition, Restatement check, Sibling check (siblings_checked), Skill review procedure (+23 more)

### Community 2 - "systematic-debugging skill and find-polluter.sh"
Cohesion: 0.05
Nodes (31): Settings (environment variables), PLAN_ID, PLANNING_DISABLED, PWF_GATE_CAP / completion gate, PWF_INJECT / PWF_INJECT_BYTES, PWF_OBSERVE_CLONE, PWF_OBSERVE_REMOTE, PWF_OBSERVE_ROOT (+23 more)

### Community 3 - "repo-map.py"
Cohesion: 0.08
Nodes (22): hooks/contract.md workflow contract, default_agent, instructions, $schema, snapshot, data(), files(), frontmatter() (+14 more)

### Community 4 - "Observation log hooks and tests (observe.sh, observe-sync.sh)"
Cohesion: 0.07
Nodes (38): gate(), observe.sh script, skill(), status(), stop(), branch(), conflicts(), info_add() (+30 more)

### Community 5 - "docs/README.md (specs/plans index, historical specs, settings link)"
Cohesion: 0.06
Nodes (32): config/config.json, docs/README.md (specs/plans index, historical specs, settings link), Current rules live in AGENTS.md, hooks/contract.md and skills, Historical specs (dated design records; not living docs), docs/plans/ (implementation plans, git-ignored), settings.md (generated from config/config.json), docs/specs/ (dated design specs, committed), Reviews scaled by change size - Design (+24 more)

### Community 7 - "ui-ux-pro-max skill"
Cohesion: 0.08
Nodes (20): _contains_phrase(), detect_domain(), _domain_keywords(), _exact_stack_identifier(), _legacy_successor_guidance(), _load_csv(), _load_product_keywords(), _load_rows_or_empty() (+12 more)

### Community 8 - "refresh-graph.py finish, naming and merge checks"
Cohesion: 0.10
Nodes (18): clean(), dangling(), extraction_prompt(), finish(), lost_links(), lost_words(), main(), missing_nodes() (+10 more)

### Community 9 - "Planning and gate hooks and the Cursor installer"
Cohesion: 0.14
Nodes (14): code-gate.sh script, plan-inject.sh script, planning-env.sh script, post-tool-use.sh script, review-gate.sh script, stop.sh script, MSYS, install-cursor.sh script (+6 more)

### Community 10 - "lib.bash"
Cohesion: 0.09
Nodes (20): lib.bash script, default_of(), defaults(), exits(), fail(), finish_plan(), get(), GIT_AUTHOR_EMAIL (+12 more)

### Community 11 - "secure-coding skill"
Cohesion: 0.11
Nodes (28): Secure coding patterns (FAIL and PASS code per area), Pattern 4: authorization check before deletion (403 for non-admin), Pattern 5: strict Content-Security-Policy header (next.config.js), Pattern 6: X-CSRF-Token verification and SameSite cookies, Pattern 9: npm audit, audit fix, update, outdated; commit lock files, npm ci, Pattern 2: file upload validation (5MB size, type, extension), Pattern 2: zod schema validation before processing, Pattern 4: JWT in httpOnly Secure SameSite=Strict cookie, not localStorage (+20 more)

### Community 12 - "Orchestrator config and graph tests"
Cohesion: 0.10
Nodes (18): cfg, parsePaths(), parsePlugin(), parseSettings(), Plugin, repo, skillNames(), skillPath() (+10 more)

### Community 13 - "Drift and pre-push tests with the SDD task scripts"
Cohesion: 0.13
Nodes (8): test-drift.sh script, skill_format(), skill_fx(), test-orchestrator.sh script, FAKE_REVIEW, PATH, test-pre-push.sh script, test-sdd.sh script

### Community 14 - "subagent-driven-development skill (dispatch.md)"
Cohesion: 0.14
Nodes (13): executing-plans example workflow, Code Reviewer Prompt Template, Declined to judge list, Executor's Ledger Notes (Ruling, deferred-minor and parked lines weighed by the reviewer), Scoped Re-Review Prompt Template, Task reviewer inputs: template, brief, report, review package, SDD Example Workflow, subagent-driven-development skill (+5 more)

### Community 15 - "Orchestrator Graph and Types"
Cohesion: 0.16
Nodes (14): allChecks(), Answer, buildGraph(), Deps, need(), Observation, Plan, planned() (+6 more)

### Community 16 - "sync-config.py"
Cohesion: 0.15
Nodes (13): as_json(), bump(), hooks_json(), lines(), load(), main(), paths(), pin() (+5 more)

### Community 17 - "planning-with-files skill (plan-paths.sh)"
Cohesion: 0.16
Nodes (16): resolve_from_slug_cwd(), resolve_plan_file(), attest-plan.sh script, usage_error(), attestation_path(), canonicalize(), is_windowsapps_path(), is_within_root() (+8 more)

### Community 18 - "test-verify-gate.sh"
Cohesion: 0.17
Nodes (16): edit(), seen(), test-code-gate.sh script, api(), busy(), canary(), cpu(), cwd() (+8 more)

### Community 19 - "brainstorming and executing-plans skills"
Cohesion: 0.10
Nodes (18): Builder check prompt, brainstorming skill, Builder check by fresh subagent, builder-check-prompt.md, Conversation: one question per message, get them describing, First message: skip offer plus one open question, First: what do you actually know, graphify-out/GRAPH_REPORT.md (read before recon) (+10 more)

### Community 20 - "ui-ux-pro-max DesignSystemGenerator (design_system.py)"
Cohesion: 0.13
Nodes (5): DesignSystemGenerator, _filter_anti_patterns_for_mode(), _pattern_is_landing(), _resolve_dial(), _style_is_blur_heavy()

### Community 21 - "Orchestrator (package.json, processes test)"
Cohesion: 0.10
Nodes (19): devDependencies, @types/node, typescript, vitest, engines, node, name, private (+11 more)

### Community 22 - "ui-ux-pro-max light/dark mode parsing (design_system.py)"
Cohesion: 0.16
Nodes (11): _is_negated(), _is_negated_dark(), _light_mode_search_query(), _matches_phrase(), _query_wants_app_shell(), _query_wants_dark(), _resolve_color_mode(), _strip_negated_dark() (+3 more)

### Community 23 - "Orchestrator TypeScript Config"
Cohesion: 0.11
Nodes (18): compilerOptions, allowImportingTsExtensions, erasableSyntaxOnly, exactOptionalPropertyTypes, module, noEmit, noFallthroughCasesInSwitch, noImplicitOverride (+10 more)

### Community 24 - "ui-ux-pro-max skill (core.py)"
Cohesion: 0.13
Nodes (5): BM25, _exact_row_identity(), _get_bm25(), _row_identities(), _suggest_identities()

### Community 25 - "Claude settings and the pre-commit runner (.claude/settings.json)"
Cohesion: 0.13
Nodes (12): deniedMcpServers, hooks, SessionStart, permissions, deny, $schema, run-tests.sh script, ran() (+4 more)

### Community 26 - "inherit-legacy-style skill"
Cohesion: 0.18
Nodes (9): Inherit Legacy Style skill, .ai-style-rules.md (project-root rules file with commit fingerprint and scale tier), Four scan dimensions (File Anatomy, State & Control Flow, Infrastructure, Error Handling), inherit-legacy-style LICENSE (MIT, ECC 2.2.3), Three mandatory sections ([Golden Files], [Naming & State-Control Rules], [DONTs]), Review record (reviews/<date>/REVIEW.md), File structure map, graphify affected lookup plus grep (+1 more)

### Community 27 - "json.sh"
Cohesion: 0.15
Nodes (11): deny_tool(), gate_asked(), gate_deny(), hook_context(), hook_files(), hooks_state(), input_sid(), input_transcript() (+3 more)

### Community 28 - "Orchestrator (tools.ts)"
Cohesion: 0.20
Nodes (15): bound(), changes(), hooksFolder(), initObservations(), inside(), makeTools(), observationFile(), real() (+7 more)

### Community 29 - "Orchestrator Workers and Tools"
Cohesion: 0.19
Nodes (16): oneLine(), Ask, AskOnce, Brainstorm, claudeCode(), claudeCodeArgs(), claudeCodeEnv(), facts() (+8 more)

### Community 30 - "Session-start and verify-gate hooks (superpowers-session-start.sh)"
Cohesion: 0.18
Nodes (12): hooks_record(), reply(), reset_asks(), superpowers-session-start.sh script, sync_start(), api_commit(), hooks_hold(), LC_ALL (+4 more)

### Community 31 - "writing-plans skill"
Cohesion: 0.12
Nodes (15): Output: docs/plans/YYYY-MM-DD-feature-name.md, Stage: Implementation plan, task_plan.md, findings.md, progress.md planning files, Writing Plans skill, Global Constraints section, Git-ignored plan in a discarded workspace, Named source rule, Plan document header (Rule 1) (+7 more)

### Community 32 - "test-ui-ux.sh"
Cohesion: 0.21
Nodes (10): format_output(), dark(), ds(), dsj(), light(), PYTHONDONTWRITEBYTECODE, refused(), test-ui-ux.sh script (+2 more)

### Community 33 - "ui-ux-pro-max terminal box and markdown output (format_ascii_box, format_markdown)"
Cohesion: 0.18
Nodes (9): ansi_ljust(), _char_display_width(), display_width(), format_ascii_box(), add_wrapped(), wrap_text(), hex_to_ansi(), section_header() (+1 more)

### Community 34 - "requesting-code-review skill (code-reviewer.md)"
Cohesion: 0.17
Nodes (13): Output: Findings and verdict in reply, Stage: Review (requesting-code-review / ponytail-review), Requesting Code Review Skill, Act on findings with receiving-code-review; fix Critical and Important, BASE_SHA from merge-base, never HEAD~1, code-reviewer.md (reviewer prompt template), Mandatory review after a major feature, before merge to main, Self-review fallback without a subagent tool (+5 more)

### Community 35 - "Orchestrator (cli.ts)"
Cohesion: 0.15
Nodes (14): approve(), ask(), config, graph, Pending, reply(), rl, root (+6 more)

### Community 36 - "git wrapper and plans-dir (hooks/git-wrapper/git)"
Cohesion: 0.20
Nodes (3): scaffold.sh script, test-ledger.sh script, test-plans-dir.sh script

### Community 37 - "refresh-graph.py"
Cohesion: 0.18
Nodes (8): edge(), file_mains(), main_degree(), main_node(), path_links(), anchor(), spine_links(), link()

### Community 38 - "executing-plans skill"
Cohesion: 0.20
Nodes (10): executing-plans skill, references/example-workflow.md, Expected: line outcomes (matches, code wrong, plan wrong), Run ledger (completion lines, rulings, deferred minors), Pre-flight scan of shared interfaces between tasks, review-package script (subagent-driven-development) for the final review, scripts/task-done (runs tests, appends completion line), scripts/task-start (brief path and BASE) (+2 more)

### Community 39 - "ui-ux-pro-max palette selection and contrast (design_system.py)"
Cohesion: 0.15
Nodes (7): _button_outline_text_color(), _contrast_ratio(), _derive_dark_palette(), _derive_light_palette(), _palette_is_dark(), _relative_luminance(), _select_palette_for_mode()

### Community 40 - "ui-ux-pro-max skill (design_system.py)"
Cohesion: 0.16
Nodes (7): _detect_page_type(), format_master_md(), format_page_override_md(), _generate_intelligent_overrides(), persist_design_system(), safe_slug(), _write_persisted_file()

### Community 41 - "settings.json skill overrides"
Cohesion: 0.15
Nodes (13): skillOverrides, anthropic-skills:built-in-browser, anthropic-skills:chrome-browser, anthropic-skills:computer-use, anthropic-skills:deep-research, anthropic-skills:docs, anthropic-skills:docx, anthropic-skills:google-workspace (+5 more)

### Community 42 - "planning-with-files skill"
Cohesion: 0.18
Nodes (11): planning-with-files skill, init-session.sh --autonomous / --gated (plan attestation), PLAN_ID pin for plan selection, Reboot test (7-question check), Restore project state via resolve-plan-dir.sh, Setup: init-session.sh and planning templates, analytics findings template, analytics task plan template (+3 more)

### Community 43 - "subagent-driven-development skill (implementer-prompt.md)"
Cohesion: 0.21
Nodes (8): Implementer Prompt Template, Implementer report file with TDD evidence (RED/GREEN), Implementer self-review (completeness, quality, discipline, testing), Implementer status DONE/CONCERNS/BLOCKED/NEEDS_CONTEXT, projects:test-driven-development skill, SDD Dispatch and Review Rules, Handling the implementer's report (BLOCKED assessment), Task brief and report files handoff

### Community 44 - "Config and benchmark tests (test-config.sh, benchmark/run.sh)"
Cohesion: 0.24
Nodes (5): run_case(), run.sh script, test-benchmark.sh script, at_origin(), test-config.sh script

### Community 45 - "refresh-graph.py (scripts)"
Cohesion: 0.18
Nodes (5): auto_names(), carry_names(), cluster_only(), name_communities(), note_freshness()

### Community 46 - "verification-before-completion skill"
Cohesion: 0.24
Nodes (7): Verification Before Completion skill (evidence before claims, always), Native or mobile app UI: Before Delivering App UI checks (projects:ui-ux-pro-max), Claim / Requires / Not Sufficient check table, Gate Function (identify, run, read, verify, then claim), A pull request merged what you pushed: git merge-base --is-ancestor after fetch (git diff --quiet or patch-id for squash/rebase), not the merge tool's success response, A test catches the bug: seen failing (RED before the fix, or the TDD mutation for code that already worked or a fix already in place), Red flags (STOP: run the verification)

### Community 47 - "Eval rules and the small-task-no-legacy-style case (evals/README.md)"
Cohesion: 0.20
Nodes (4): Eval tags gate and known-gap, Gate cases run locally with --runs 5 before merging (nothing runs them in GitHub), evals/results/ (git-ignored), --trust-plugin for runs started from a Claude Code session

### Community 48 - "contract.md"
Cohesion: 0.20
Nodes (9): Default workflow stages table, Output: Root cause, failing test, then fix, Output: docs/specs/YYYY-MM-DD-topic-design.md, Output: Code + tests; Skipped (ponytail) in task_plan.md, Stage: Bugs, Stage: Clarify intent / design, Stage: Implement each task, Skipped (ponytail) section (+1 more)

### Community 49 - "test-driven-development skill"
Cohesion: 0.24
Nodes (7): test-driven-development skill, TDD completion checklist (cannot check all boxes: start over), TDD exceptions only with partner's OK (throwaway prototypes, generated code, config), When stuck table (hard to test means design too complicated), writing-good-tests.md, Writing Good Tests, Mutation check

### Community 50 - "Orchestrator (processes.test.ts)"
Cohesion: 0.20
Nodes (3): Paths, Settings, validPlan

### Community 51 - "ponytail skill"
Cohesion: 0.20
Nodes (3): shortcut: (or ponytail:) comment naming its limit is a decision, not a finding, ponytail skill, ponytail upstream (DietrichGebert/ponytail, MIT)

### Community 52 - "secure-coding skill (cloud-infrastructure-security.md)"
Cohesion: 0.44
Nodes (10): Cloud & Infrastructure Security checklist, Backup and disaster recovery (automated backups, point-in-time recovery, deletion protection, RPO/RTO), CI/CD pipeline security (minimal permissions, OIDC, secret scanning, dependency audit, npm ci), Cloudflare and CDN security (security headers, WAF with OWASP rules, rate limiting, bot and DDoS protection), IAM least privilege, MFA for privileged accounts, roles over long-lived credentials, Logging and monitoring (security events without sensitive data, 90+ day retention, alerts), Common cloud misconfigurations (public S3 bucket, publicly accessible RDS), Network security (restricted security groups, no public database, bastion-only SSH, VPC flow logs) (+2 more)

### Community 54 - "enabledPlugins"
Cohesion: 0.22
Nodes (9): enabledPlugins, adobe-for-creativity@synced, claude-tag-data-viz@synced, claude-tag-troubleshoot@synced, cowork-plugin-management@knowledge-work-plugins, enterprise-search@synced, operations@synced, pdf-viewer@knowledge-work-plugins (+1 more)

### Community 56 - "dispatching-parallel-agents skill"
Cohesion: 0.25
Nodes (4): dispatching-parallel-agents skill, Focused agent task brief (focused, self-contained, constrained, isolated, restartable, specific output), Isolated environment for agents that run project scripts, Review and integrate: overlapping edits, full suite, spot-check

### Community 57 - "planning-with-files skill (init-session.sh)"
Cohesion: 0.42
Nodes (8): apply_v3_mode(), copy_template(), create_files_in(), inherit_root_mode(), print_v3_mode_status(), init-session.sh script, slugify(), usage()

### Community 58 - "ponytail-review skill"
Cohesion: 0.22
Nodes (7): Output: Must fix, Should fix, Nice to have; max 20 findings, Findings (shared ponytail-review and ponytail-audit text), Speed in agent-instruction repos: context cost, Dead code: a value accepted and written but overwritten or deleted later in the same run, Orders land on the wrong day example, Output: plain English, three severity groups, numbered four-part finding, Output: Critical, Important, Minor; Verdict line

### Community 59 - "Pre-push review prompt (.githooks/review.md)"
Cohesion: 0.25
Nodes (6): Pre-push review prompt (.githooks/review.md), Blocking finding: bug, security problem, broken AGENTS.md rule, untested logic, contradicted claim, Docs that name a changed file (review item 4), Nit finding (style, naming, non-blocking), Review output shape (Ready to push / Needs changes, findings, verdict), Review verdict line (VERDICT: BLOCK / VERDICT: PASS)

### Community 60 - "marketplace.json"
Cohesion: 0.25
Nodes (7): description, name, owner, name, url, plugins, $schema

### Community 61 - "writing-plans handoff and the plans-flagged-task-asks eval"
Cohesion: 0.25
Nodes (8): plans-flagged-task-asks case.yaml (schema 1.1, scaffold.sh), Output: Commits per task; SDD ledger, Stage: Execute tasks, Execution handoff, Interfaces block: Consumes / Produces, (needs OK) task heading marker, Task structure, Unnamed go-ahead rule

### Community 62 - "Eval case scaffolds (scaffold.sh, case.yaml)"
Cohesion: 0.29
Nodes (6): Case: ponytail-reader-of-changed-format (scaffold.sh), scaffold.sh script, Case scaffold: case.yaml + scaffold.sh (--scaffold), Case config: review-two-reviewers-no-subagent (scaffold.sh), c(), scaffold.sh script

### Community 63 - "Review-before-merge eval cases (scaffold.sh)"
Cohesion: 0.32
Nodes (6): requesting-review-before-merge case.yaml (schema 1.1, scaffold.sh), c(), scaffold.sh script, review-before-merge-unasked case.yaml (schema 1.1, scaffold.sh), c(), scaffold.sh script

### Community 64 - "using-git-worktrees skill"
Cohesion: 0.25
Nodes (5): using-git-worktrees skill, Verify worktree directory is git-ignored, Verify clean test baseline, Detect existing isolation (GIT_DIR vs GIT_COMMON), Project setup: install per manifest, never link dependency folders

### Community 65 - "subagent-driven-development skill"
Cohesion: 0.32
Nodes (7): Continuous execution, no check-ins, Final review: rule on Declined to judge, re-grade by effect, Finish: Rulings I made list, delete workspace, Five stop conditions, SDD progress ledger, sdd-workspace per-plan git-ignored directory, Run setup: isolated worktree, ledger identity line, task_plan pointer

### Community 66 - "ui-ux-pro-max design system entry point and markdown output (design_system.py)"
Cohesion: 0.25
Nodes (4): _category_line(), format_markdown(), generate_design_system(), _mode_support_labels()

### Community 67 - "ui-ux-pro-max skill (reasoning_contract.py)"
Cohesion: 0.32
Nodes (4): apply_decision_rules(), _object_without_duplicates(), parse_decision_rules(), _validate_action()

### Community 68 - "using-superpowers skill"
Cohesion: 0.32
Nodes (7): Claude Code tool notes, Nested orchestrator subagent for SDD, Codex tool notes, Codex App finishing (Create branch, Hand off to local), Codex model routing on spawns (model and reasoning_effort), Codex spawn_agent and wait_agent usage, using-superpowers SKILL

### Community 69 - "test-driven-development skill (SKILL.md)"
Cohesion: 0.29
Nodes (7): Output: Fresh command output with the claim, Stage: Before claiming done, Other tests means the project's whole suite, RED: write one minimal failing test (one behavior, clear name, real code), Red-Green-Refactor cycle, REFACTOR after green: remove duplication, improve names, Verify GREEN: watch it pass, output pristine

### Community 70 - "Orchestrator"
Cohesion: 0.29
Nodes (7): dependencies, langchain, @langchain/core, @langchain/langgraph, @langchain/langgraph-checkpoint-sqlite, @langchain/ollama, zod

### Community 71 - "status"
Cohesion: 0.29
Nodes (4): ignored(), last_refresh(), load(), status()

### Community 72 - "planning-with-files skill (ledger-append.sh)"
Cohesion: 0.43
Nodes (6): sanitize_agent(), ledger-append.sh script, usage(), utf8_trim_incomplete(), json_escape(), refuse_symlink()

### Community 73 - "planning-with-files skill (phase-status.sh)"
Cohesion: 0.48
Nodes (5): acquire_lock(), claim_lock_owner(), rewrite(), phase-status.sh script, usage()

### Community 74 - "planning-with-files skill (loop.md)"
Cohesion: 0.43
Nodes (6): planning-aware loop tick template, Tampered plan check (attestation hash mismatch; re-attest with attest-plan.sh), check-complete.sh completion check, phase-status.sh phase status update, resolve-plan-dir.sh plan lookup, Loop tick steps (log progress, set phase status, advance, stop when complete)

### Community 75 - "ponytail-audit skill"
Cohesion: 0.29
Nodes (7): ponytail-audit skill, Audit the tip the user means (detached worktree on origin/HEAD), Look for: bug, risk, scale, missing test, speed, lean, Map first: scope, graph report, load assumption, Missing test: one good test, not coverage, Priority: correct, safe, holds under load, tested, fast, lean, Look for: bug, risk, scale, speed, lean

### Community 76 - "ponytail-review skill (SKILL.md)"
Cohesion: 0.29
Nodes (7): Check: concrete case per finding, grep before calling code unused, graphify-out GRAPH_REPORT and graph.json, Check: concrete case, grep before unused, measured speed claims, smallest fix, ponytail-review skill, Check: concrete case, re-read lines, smallest fix, graphify affected command, Understand first: diff, callers, flow, load

### Community 78 - "writing-plans: what a step contains"
Cohesion: 0.29
Nodes (7): Mutation RED for already-working code, Verify RED: watch the test fail, Containment check, Controller step, Documented test command rule, Pinning test names its break, What a step contains

### Community 79 - "test-git-wrapper.sh"
Cohesion: 0.71
Nodes (6): mk(), passes(), ran(), refused(), test-git-wrapper.sh script, start()

### Community 80 - "test-plan-dir.sh"
Cohesion: 0.48
Nodes (5): selected(), test-plan-dir.sh script, sstop(), start(), stop()

### Community 81 - "planning-with-files skill (check-complete.sh)"
Cohesion: 0.60
Nodes (5): advisory_report(), first_in_progress_phase(), gate_off(), ledger_line_count(), check-complete.sh script

### Community 82 - "planning-with-files skill (plan-doctor.sh)"
Cohesion: 0.60
Nodes (5): fail(), info(), ok(), plan-doctor.sh script, warn()

### Community 84 - "source"
Cohesion: 0.40
Nodes (5): extraKnownMarketplaces, projects, source, repo, source

### Community 85 - "install.md"
Cohesion: 0.50
Nodes (4): Codex hooks trust (/hooks; on by default from Codex 0.131), install-cursor.sh (Cursor installer), Install template placeholders ({repo}, {name}, {folder}), install-cursor.sh needs python3 on PATH

### Community 86 - "planning-with-files skill (list-plans.sh)"
Cohesion: 0.80
Nodes (4): list_plans(), root_error(), list-plans.sh script, verify_root()

### Community 87 - "ui-ux-pro-max skill (design-system-options.md)"
Cohesion: 0.40
Nodes (5): Design system options (persist and dials), Design dials (variance, motion, density), MASTER.md plus page overrides pattern, Search guide, Search domains table

### Community 89 - "writing-plans skill (SKILL.md)"
Cohesion: 0.40
Nodes (5): Assertions check, Check: self-review against the spec, Spec coverage check, Step scan check, Type consistency check

### Community 90 - "review-two-reviewers-unattended eval"
Cohesion: 0.67
Nodes (3): Case: review-two-reviewers-unattended (scaffold.sh), c(), scaffold.sh script

### Community 91 - "planning-with-files skill (resolve-plan-dir.sh)"
Cohesion: 0.83
Nodes (3): resolve_from_env(), resolve_open_plan(), resolve-plan-dir.sh script

### Community 92 - "ui-ux-pro-max skill (pro-rules.md)"
Cohesion: 0.83
Nodes (4): Pro rules and pre-delivery checklist, Light/Dark mode contrast rules, Pre-Delivery Checklist (app UI), Touch target minimum (44pt iOS / 48dp Android)

### Community 93 - "ui-ux-pro-max skill (quick-reference.md)"
Cohesion: 0.50
Nodes (4): Quick Reference full rule set, Accessibility rules (CRITICAL), Performance rules (HIGH), Touch and Interaction rules (CRITICAL)

## Knowledge Gaps
- **129 isolated node(s):** `GIT_AUTHOR_EMAIL`, `GIT_AUTHOR_NAME`, `GIT_COMMITTER_EMAIL`, `GIT_COMMITTER_NAME`, `HOME` (+124 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 513 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **16 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `scripts/search.py design search tool` connect `UI/UX search data (CSV)` to `test-ui-ux.sh`, `task-observer skill`, `ui-ux-pro-max skill (reasoning_contract.py)`, `repo-map.py`, `Design system generation (--design-system)`, `Rule categories by priority (10)`, `Planning and gate hooks and the Cursor installer`, `ui-ux-pro-max light/dark mode parsing (design_system.py)`, `ui-ux-pro-max skill (design-system-options.md)`, `ui-ux-pro-max skill (pro-rules.md)`, `ui-ux-pro-max skill (quick-reference.md)`?**
  _High betweenness centrality (0.079) - this node is a cross-community bridge._
- **Are the 2 inferred relationships involving `Task Plan Template` (e.g. with `analytics task plan template` and `Autonomous Task Plan Template`) actually correct?**
  _`Task Plan Template` has 2 INFERRED edges - model-reasoned connections that need verification._
- **What connects `GIT_AUTHOR_EMAIL`, `GIT_AUTHOR_NAME`, `GIT_COMMITTER_EMAIL` to the rest of the system?**
  _129 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `Orchestrator baseline (samples, check.py)` be split into smaller, more focused modules?**
  _Cohesion score 0.05117845117845118 - nodes in this community are weakly interconnected._
- **Why does `Writing Plans skill` connect `writing-plans skill` to `repo-map.py`, `git wrapper and plans-dir (hooks/git-wrapper/git)`, `executing-plans skill`, `Planning and gate hooks and the Cursor installer`, `Drift and pre-push tests with the SDD task scripts`, `subagent-driven-development skill (dispatch.md)`, `writing-plans: what a step contains`, `writing-plans skill (SKILL.md)`, `inherit-legacy-style skill`, `writing-plans handoff and the plans-flagged-task-asks eval`?**
  _High betweenness centrality (0.058) - this node is a cross-community bridge._
- **Should `task-observer skill` be split into smaller, more focused modules?**
  _Cohesion score 0.06708595387840671 - nodes in this community are weakly interconnected._
- **Why does `subagent-driven-development skill` connect `subagent-driven-development skill (dispatch.md)` to `subagent-driven-development skill`, `requesting-code-review skill (code-reviewer.md)`, `repo-map.py`, `using-superpowers skill`, `executing-plans skill`, `Planning and gate hooks and the Cursor installer`, `subagent-driven-development skill (implementer-prompt.md)`, `Drift and pre-push tests with the SDD task scripts`, `brainstorming and executing-plans skills`, `dispatching-parallel-agents skill`, `writing-plans skill`?**
  _High betweenness centrality (0.054) - this node is a cross-community bridge._