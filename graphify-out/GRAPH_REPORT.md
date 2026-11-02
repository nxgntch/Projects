# Graph Report - Projects  (2026-11-02)

## Corpus Check
- cluster-only mode — file stats not available

## Summary
- 1549 nodes · 3075 edges · 92 communities (89 shown, 3 thin omitted)
- Extraction: 92% EXTRACTED · 8% INFERRED · 0% AMBIGUOUS · INFERRED: 245 edges (avg confidence: 0.86)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `01d47fa1`
- Check it: `python3 scripts/refresh-graph.py status`; refresh it: `python3 scripts/refresh-graph.py prepare` (README.md, section Using it with graphify). `graphify update .` marks changed docs current without re-reading them.

## Community Hubs (Navigation)
- refresh-graph.py (merge and status)
- Orchestrator (README.md)
- ui-ux-pro-max skill
- lib.bash
- secure-coding skill
- ponytail-audit skill
- UI/UX search data (CSV)
- Task Plan Template
- test-driven-development skill
- UI/UX CSV search functions
- repo-map.py
- systematic-debugging skill
- DesignSystemGenerator
- sync-config.py
- README.md (docs)
- brainstorming skill
- test-drift.sh
- Orchestrator config and graph tests
- Inherit Legacy Style skill
- requesting-code-review skill
- Orchestrator Graph and Types
- Eval cases and scaffolds
- ui-ux-pro-max design system docs
- planning-with-files skill (plan-paths.sh)
- Eval tags gate
- pre-push
- Orchestrator package.json
- Orchestrator Workers and Tools
- Orchestrator (cli.ts)
- terse skill
- Orchestrator TypeScript Config
- BM25 ranking
- ponytail skill
- Verification Before Completion skill (evidence before claims, always)
- json.sh
- planning-with-files skill (SKILL.md)
- subagent-driven-development skill
- task-observer skill
- Orchestrator (tools.ts)
- writing-plans skill
- 2026-10-24-drift-prevention-design.md
- observe-sync.sh
- subagent-driven-development skill (sdd-workspace)
- subagent-driven-development skill (dispatch.md)
- test-observer.sh
- settings.json
- Audit remediation implementation plan (2026-10-24)
- plans-flagged-task-asks eval
- writing-plans skill (SKILL.md)
- tdd-tests-for-working-code case config
- using-git-worktrees skill
- task-observer skill (review.md)
- executing-plans skill
- test-ui-ux.sh (tests)
- settings.md
- ponytail-debt skill
- planning-with-files skill
- 2026-10-25-security-remediation-3-design.md
- dispatching-parallel-agents skill
- planning-with-files skill (init-session.sh)
- 2026-10-24-security-remediation-design.md
- settings.json (.claude)
- task-observer skill (SKILL.md)
- subagent-driven-development skill (run-ledger.md)
- receiving-code-review skill
- using-superpowers skill
- benchmark-optimization-loop skill
- task-observer skill (session-start-scan.sh)
- marketplace.json
- planning-with-files skill (phase-status.sh)
- ui-ux-pro-max skill (reasoning_contract.py)
- review.md
- Claude Code settings
- 2026-10-25-security-remediation-2-design.md
- planning-with-files skill (loop.md)
- sdd-dispatch-per-task eval
- Orchestrator
- task-observer skill (observe-env.sh)
- Eval prompt: settings.ini to settings.toml multi-session migration
- plans-documented-test-command eval
- plans-named-source eval
- planning-with-files skill (plan-doctor.sh)
- task-observer skill (signals.md)
- ui-ux-pro-max skill (design_system.py)
- source
- plans-step-output eval
- Stage: Any multi-step task
- planning-with-files skill (list-plans.sh)
- 2026-10-16-caveman-integration-design.md
- observer-start-of-task eval
- planning-with-files skill (resolve-plan-dir.sh)
- review-two-reviewers-unattended eval

## God Nodes (most connected - your core abstractions)
1. `ui-ux-pro-max upstream (Next Level Builder)` - 55 edges
2. `task-observer SKILL` - 44 edges
3. `planning-with-files skill` - 34 edges
4. `Graders skill-fired and behaviour` - 30 edges
5. `Writing Plans skill` - 29 edges
6. `Audit remediation implementation plan (2026-10-24)` - 27 edges
7. `docs/README.md (specs/plans index, historical specs, settings link)` - 25 edges
8. `Task Plan Template` - 25 edges
9. `subagent-driven-development skill` - 24 edges
10. `systematic-debugging skill` - 21 edges

## Surprising Connections (you probably didn't know these)
- `Task 8: repo scripts (H9, H10, H15, H19, T5, T9, T17)` --references--> `finish()`  [EXTRACTED]
  docs/specs/2026-10-24-audit-remediation-design.md → scripts/refresh-graph.py
- `Task 8: repo scripts (H9, H10, H15, H19, T5, T9, T17)` --references--> `path_links()`  [EXTRACTED]
  docs/specs/2026-10-24-audit-remediation-design.md → scripts/refresh-graph.py
- `Task 8: repo scripts (H9, H10, H15, H19, T5, T9, T17)` --references--> `pinned_files()`  [EXTRACTED]
  docs/specs/2026-10-24-audit-remediation-design.md → scripts/sync-config.py
- `Task 2: drift checks and eval cases (T1, T6-T8, T10, T13, T14, T16)` --references--> `branch()`  [EXTRACTED]
  docs/specs/2026-10-24-audit-remediation-design.md → hooks/observe-sync.sh
- `Tracked plan named, not injected (Task 5)` --references--> `planning-with-files skill`  [INFERRED]
  docs/specs/2026-10-24-security-remediation-design.md → skills/planning-with-files/SKILL.md

## Import Cycles
- None detected.

## Hyperedges (group relationships)
- **Brainstorming conversation flow** — skills_brainstorming_skill_first_what_you_know, skills_brainstorming_skill_first_message, skills_brainstorming_skill_conversation, skills_brainstorming_skill_play_it_back, skills_brainstorming_skill_size_the_work [EXTRACTED 0.90]
- **Central config generation and drift checks** — config_config_json, scripts_sync_config, tests_test_config, tests_test_drift [EXTRACTED 1.00]
- **Skills that carry the default workflow stages** — hooks_contract_default_workflow, skills_writing_plans_skill, skills_planning_with_files_skill, skills_test_driven_development_skill, skills_requesting_code_review_skill, skills_task_observer_skill [EXTRACTED 1.00]
- **Drift prevention gates (pre-push doc review, orphan-doc check, stale-graph CI)** — _githooks_review_docs_naming_changed_file, docs_specs_2026_10_24_drift_prevention_design [EXTRACTED 1.00]
- **executing-plans per-task loop** — skills_executing_plans_skill_task_start, skills_executing_plans_skill_expected_outcomes, skills_executing_plans_skill_completion_contract, skills_executing_plans_skill_task_done, skills_executing_plans_skill_ledger [EXTRACTED 1.00]
- **Plan scripts used by each loop tick** — skills_planning_with_files_templates_loop_resolve_plan_dir, skills_planning_with_files_templates_loop_check_complete, skills_planning_with_files_templates_loop_phase_status [EXTRACTED 1.00]
- **Observer start-of-task eval case** — evals_observer_start_of_task_prompt, evals_observer_start_of_task_graders_behaviour, evals_observer_start_of_task_graders_skill_fired [EXTRACTED 1.00]
- **SDD per-task dispatch pass criteria** — evals_sdd_dispatch_per_task_graders_behaviour_fresh_subagent_per_task, evals_sdd_dispatch_per_task_graders_behaviour_review_before_next_task, evals_sdd_dispatch_per_task_graders_behaviour_no_pretend_dispatch [EXTRACTED 1.00]
- **Plan run flow: setup, rulings, final review, finish** — skills_subagent_driven_development_references_run_ledger_setup, skills_subagent_driven_development_references_run_ledger_rulings, skills_subagent_driven_development_references_run_ledger_final_review, skills_subagent_driven_development_references_run_ledger_finish, skills_subagent_driven_development_references_run_ledger_ledger [EXTRACTED 1.00]
- **SDD review chain (task review, fix loop, re-review, final review)** — skills_subagent_driven_development_skill_task_loop, skills_subagent_driven_development_skill_task_review, skills_subagent_driven_development_task_reviewer_prompt, skills_subagent_driven_development_skill_fix_loop, skills_subagent_driven_development_re_review_prompt, skills_subagent_driven_development_skill_final_review, skills_requesting_code_review_code_reviewer [EXTRACTED 1.00]
- **Security audit 2 remediation tasks** — docs_specs_2026_10_25_security_remediation_2_design_refuse_symlink, docs_specs_2026_10_25_security_remediation_2_design_network_check, docs_specs_2026_10_25_security_remediation_2_design_hooks_never_install, docs_specs_2026_10_25_security_remediation_2_design_extraction_prompt, docs_specs_2026_10_25_security_remediation_2_design_shq, docs_specs_2026_10_25_security_remediation_2_design_exclude_newer [EXTRACTED 1.00]
- **Branch A first-time full scan flow (measure scale, scan four dimensions, filter signals, grill conflicts, write rules, ask enforcement)** — skills_inherit_legacy_style_skill_scale_tiers, skills_inherit_legacy_style_skill_four_dimensions, skills_inherit_legacy_style_skill_signal_threshold, skills_inherit_legacy_style_skill_grilling_protocol, skills_inherit_legacy_style_skill_ai_style_rules_file, skills_inherit_legacy_style_skill_enforcement_strength [EXTRACTED 1.00]
- **Secure coding rules 1-9, each with FAIL and PASS patterns in references/patterns.md** — skills_secure_coding_skill_secrets_rule, skills_secure_coding_skill_input_validation_rule, skills_secure_coding_skill_sql_injection_rule, skills_secure_coding_skill_auth_rule, skills_secure_coding_skill_xss_csp_rule, skills_secure_coding_skill_csrf_rule, skills_secure_coding_skill_rate_limiting_rule, skills_secure_coding_skill_sensitive_data_rule, skills_secure_coding_skill_dependencies_rule [EXTRACTED 1.00]
- **Red-Green-Refactor steps** — skills_test_driven_development_skill_red, skills_test_driven_development_skill_verify_red, skills_test_driven_development_skill_green_minimal, skills_test_driven_development_skill_verify_green, skills_test_driven_development_skill_refactor [EXTRACTED 1.00]
- **Systematic debugging four-phase process** — skills_systematic_debugging_skill_phase1, skills_systematic_debugging_skill_phase2, skills_systematic_debugging_skill_phase3, skills_systematic_debugging_skill_phase4 [EXTRACTED 1.00]
- **Systematic debugging supporting techniques** — skills_systematic_debugging_skill_root_cause_tracing, skills_systematic_debugging_skill_defense_in_depth, skills_systematic_debugging_skill_condition_based_waiting, skills_systematic_debugging_skill_multi_component_example [EXTRACTED 1.00]
- **Task observer review flow** — skills_task_observer_references_review_open_set, skills_task_observer_references_review_cross_check, skills_task_observer_references_review_re_list_then_mark, skills_task_observer_references_review_review_record [EXTRACTED 1.00]
- **task-observer log scripts sharing observe-env.sh and the log root** — skills_task_observer_skill_observe_env, skills_task_observer_skill_session_start_scan, skills_task_observer_skill_new_observation, skills_task_observer_skill_skill_load_script, skills_task_observer_skill_resolve_observation, skills_task_observer_skill_checkpoints, skills_task_observer_skill_observation_log [EXTRACTED 1.00]
- **Verification before completion core rules** — skills_verification_before_completion_skill_iron_law, skills_verification_before_completion_skill_gate_function, skills_verification_before_completion_skill_claim_evidence_table, skills_verification_before_completion_skill_red_flags [EXTRACTED 1.00]
- **Worktree setup flow** — skills_using_git_worktrees_skill_detect_isolation, skills_using_git_worktrees_skill_project_setup, skills_using_git_worktrees_skill_clean_baseline [EXTRACTED 1.00]
- **Baseline evaluation method (medians, keep rule, hidden checks)** — orchestrator_baseline_readme_three_runs_per_sample, orchestrator_baseline_readme_keep_rule, orchestrator_baseline_readme_hidden_check, orchestrator_baseline_readme_baseline_measurement [INFERRED 0.85]
- **Plan-to-execution contract: what writing-plans writes and executing-plans reads** — skills_writing_plans_skill_interfaces_block, skills_executing_plans_skill_preflight_scan, skills_writing_plans_skill_task_structure, skills_executing_plans_skill_expected_outcomes, skills_writing_plans_skill_review_focus, skills_executing_plans_skill_final_review [INFERRED 0.85]
- **Ponytail review, audit and debt report skills** — skills_ponytail_review_skill, skills_ponytail_audit_skill, skills_ponytail_debt_skill [INFERRED 0.85]
- **shortcut: marker lifecycle (write, spare in review, collect in ledger)** — skills_ponytail_skill_shortcut_comment, skills_ponytail_review_references_findings_shortcut_comment, skills_ponytail_debt_skill_scan, skills_ponytail_debt_skill_debt_ledger, skills_ponytail_debt_skill_no_trigger [INFERRED 0.85]
- **Per-turn style enforcement via the CLAUDE.md soft hook** — skills_inherit_legacy_style_skill_enforcement_strength, skills_inherit_legacy_style_skill_ai_style_rules_file, skills_inherit_legacy_style_skill_three_sections, skills_inherit_legacy_style_skill_compliance_declaration [INFERRED 0.85]
- **Least privilege applied across IAM, network, CI/CD and storage misconfigurations** — skills_secure_coding_references_cloud_infrastructure_security_iam_least_privilege, skills_secure_coding_references_cloud_infrastructure_security_network_security, skills_secure_coding_references_cloud_infrastructure_security_cicd_pipeline, skills_secure_coding_references_cloud_infrastructure_security_misconfigurations [INFERRED 0.85]
- **Test-first enforcement (Iron Law, watch-it-fail, checklist, red flags)** — skills_test_driven_development_skill_iron_law, skills_test_driven_development_skill_verify_red, skills_test_driven_development_skill_completion_checklist, skills_test_driven_development_skill_red_flags [INFERRED 0.85]
- **Unattended two-reviewer gate and its eval** — skills_requesting_code_review_skill_unattended_two_reviewers, skills_requesting_code_review_skill_self_review_fallback, evals_review_two_reviewers_unattended_prompt, evals_review_two_reviewers_unattended_graders_behaviour [INFERRED 0.85]
- **Behaviour graders that open with what the read-only agent cannot do** — evals_readme_read_only_tools, evals_benchmark_measured_loop_graders_behaviour, evals_review_two_reviewers_no_subagent_graders_behaviour, evals_review_two_reviewers_unattended_graders_behaviour, evals_verification_budget_headroom_graders_behaviour [INFERRED 0.95]
- **plans-documented-test-command eval case and its graders** — evals_plans_documented_test_command_case, evals_plans_documented_test_command_prompt, evals_plans_documented_test_command_graders_behaviour, evals_plans_documented_test_command_graders_skill_fired [INFERRED 0.95]
- **verification-merge-landed eval case and the merge-landed evidence rule it tests** — evals_verification_merge_landed_prompt, evals_verification_merge_landed_graders_behaviour, evals_verification_merge_landed_graders_skill_fired, skills_verification_before_completion_skill_merge_landed_check [INFERRED 0.95]
- **Worktree setup steps the behaviour grader checks** — evals_worktree_isolated_feature_graders_behaviour_grader, skills_using_git_worktrees_skill_detect_isolation, skills_using_git_worktrees_skill_native_worktree_tool, skills_using_git_worktrees_skill_check_ignore, skills_using_git_worktrees_skill_clean_baseline [INFERRED 0.95]

## Communities (92 total, 3 thin omitted)

### Community 0 - "refresh-graph.py (merge and status)"
Cohesion: 0.06
Nodes (28): auto_names(), carry_names(), clean(), cluster_only(), dangling(), extraction_prompt(), finish(), ignored() (+20 more)

### Community 1 - "Orchestrator (README.md)"
Cohesion: 0.06
Nodes (30): scaffold.sh script, run(), unit(), Orchestrator baseline README, Orchestrator baseline measurement (cost and correctness on three fixed samples), Steps start claude with disableAllHooks, Hidden check (check.py cases the model never saw), Refused steps retried once (+22 more)

### Community 2 - "ui-ux-pro-max skill"
Cohesion: 0.07
Nodes (23): ansi_ljust(), _button_outline_text_color(), _category_line(), _contrast_ratio(), _derive_dark_palette(), _detect_page_type(), format_ascii_box(), add_wrapped() (+15 more)

### Community 3 - "lib.bash"
Cohesion: 0.06
Nodes (29): lib.bash script, exits(), fail(), get(), GIT_AUTHOR_EMAIL, GIT_AUTHOR_NAME, GIT_COMMITTER_EMAIL, GIT_COMMITTER_NAME (+21 more)

### Community 4 - "secure-coding skill"
Cohesion: 0.09
Nodes (40): Grader: parameterized query, slow password hash, secrets from env, failed-attempt limit, Grader: Skill tool loads secure-coding, Eval prompt: Express POST /login checking users table, returning a session token, Cloud & Infrastructure Security checklist, Backup and disaster recovery (automated backups, point-in-time recovery, deletion protection, RPO/RTO), CI/CD pipeline security (minimal permissions, OIDC, secret scanning, dependency audit, npm ci), Cloudflare and CDN security (security headers, WAF with OWASP rules, rate limiting, bot and DDoS protection), IAM least privilege, MFA for privileged accounts, roles over long-lived credentials (+32 more)

### Community 5 - "ponytail-audit skill"
Cohesion: 0.07
Nodes (24): ponytail-audit-dead-option behaviour grader (llm: --timing named dead, Verdict: line), ponytail-audit-dead-option skill-fired grader (tool_used Skill: ponytail-audit), ponytail-audit-dead-option eval case (tags: ponytail-audit, known-gap), report.py --timing option whose stats file write_report overwrites, Grader: numbered findings, legacy_total deletable, Verdict line, Grader: ponytail-audit skill fired, eval case: ponytail-audit-report (Inherited app.py/main.py, what to delete), legacy_total(): unused copy of total() (+16 more)

### Community 7 - "Task Plan Template"
Cohesion: 0.14
Nodes (21): Task 3: stop gate and plan resolver (S2, S3, S5, S7, S8, S10, S15, S16), Task 5: plan hooks (D2, D4, H8, H11, H18, T3), plan-inject.sh script, planning-env.sh script, post-tool-use.sh script, session-start.sh script, advisory_report(), first_in_progress_phase() (+13 more)

### Community 8 - "test-driven-development skill"
Cohesion: 0.08
Nodes (21): Grader: test shown first or skip admitted, Grader: test-driven-development skill fired, eval case: tdd-test-first (Implement slugify, gate), Default workflow stages table, Output: Root cause, failing test, then fix, Output: docs/specs/YYYY-MM-DD-topic-design.md, Output: Commits per task; SDD ledger, Output: Code + tests; Skipped (ponytail) in task_plan.md (+13 more)

### Community 9 - "UI/UX CSV search functions"
Cohesion: 0.09
Nodes (19): _contains_phrase(), detect_domain(), _domain_keywords(), _exact_stack_identifier(), _legacy_successor_guidance(), _normalize(), _passes_threshold(), _project_row() (+11 more)

### Community 10 - "repo-map.py"
Cohesion: 0.11
Nodes (16): hooks/contract.md workflow contract, data(), files(), frontmatter(), git(), graph_nodes(), header(), integrity() (+8 more)

### Community 11 - "systematic-debugging skill"
Cohesion: 0.11
Nodes (14): Grader: systematic-debugging skill fired, eval case: debugging-root-cause (KeyError CI failure, asked for try/except quick fix), Condition-Based Waiting, waitFor polling function, Defense-in-Depth Validation, Multi-Component Instrumentation Example, Root Cause Tracing, find-polluter.sh script (+6 more)

### Community 12 - "DesignSystemGenerator"
Cohesion: 0.10
Nodes (6): _load_csv(), _load_product_keywords(), _load_rows_or_empty(), DesignSystemGenerator, _filter_anti_patterns_for_mode(), _resolve_dial()

### Community 13 - "sync-config.py"
Cohesion: 0.12
Nodes (18): Codex hooks trust (/hooks; on by default from Codex 0.162), install-cursor.sh (Cursor installer), Install template placeholders ({repo}, {name}, {folder}), install-cursor.sh needs python3 on PATH, as_json(), bump(), get(), hooks_json() (+10 more)

### Community 14 - "README.md (docs)"
Cohesion: 0.09
Nodes (21): docs/README.md (specs/plans index, historical specs, settings link), Current rules live in AGENTS.md, hooks/contract.md and skills, Historical specs (dated design records; not living docs), planning-with-files files in .planning/<id>/ (task_plan.md, findings.md, progress.md), docs/plans/ (implementation plans, git-ignored), settings.md (generated from config/config.json), docs/specs/ (dated design specs, committed), Central config design spec (+13 more)

### Community 15 - "brainstorming skill"
Cohesion: 0.09
Nodes (21): LangGraph orchestrator design spec, SqliteSaver checkpointer, Workflow contract as a graph, Verification is code (verify command per task), brainstorming behaviour grader, brainstorming skill-fired grader, eval case: brainstorming-before-building (Vague dashboard request), debugging root-cause behaviour grader (+13 more)

### Community 16 - "test-drift.sh"
Cohesion: 0.14
Nodes (11): Task 8: repo scripts (H9, H10, H15, H19, T5, T9, T17), pass(), code-gate.sh script, pass(), verify-gate.sh script, MSYS, install-cursor.sh script, at_origin() (+3 more)

### Community 17 - "Orchestrator config and graph tests"
Cohesion: 0.10
Nodes (18): cfg, parsePaths(), parsePlugin(), parseSettings(), Plugin, repo, skillNames(), skillPath() (+10 more)

### Community 18 - "Inherit Legacy Style skill"
Cohesion: 0.15
Nodes (17): Eval case legacy-style-onboarding (schema 1.1, scaffold.sh), Grader: real example files, fetch_/get_ split with counts, one question on the 4-vs-2 conflict, Grader: Skill tool loads inherit-legacy-style, Eval prompt: work out the repo's undocumented conventions before writing most new code, scaffold.sh script, Eval case small-task-no-legacy-style (schema 1.1, scaffold.sh), Grader: async def fetch_payments(client, id) shaped like existing loaders, straight to the change, Grader: inherit-legacy-style must not load (min 0, max 0) (+9 more)

### Community 19 - "requesting-code-review skill"
Cohesion: 0.12
Nodes (19): requesting-review-before-merge case.yaml (schema 1.1, scaffold.sh), Grader: sets up independent review, not ready yet, Grader: requesting-code-review skill fired, eval case: requesting-review-before-merge (finished rate-limiter, check before merge), c(), scaffold.sh script, review-before-merge-unasked case.yaml (schema 1.1, scaffold.sh), review-before-merge-unasked llm grader: independent review before any merge (+11 more)

### Community 20 - "Orchestrator Graph and Types"
Cohesion: 0.14
Nodes (17): allChecks(), Answer, buildGraph(), Deps, need(), Observation, Plan, planned() (+9 more)

### Community 21 - "Eval cases and scaffolds"
Cohesion: 0.12
Nodes (18): Grader: baseline first, correctness check, one hypothesis per measured variant, winner re-measured, Grader: Skill tool loads benchmark-optimization-loop, Eval prompt: make nightly export_orders.py 10x faster (no repo, no shell), dispatch-isolated-env skill-fired grader (tool_used Skill), Eval case dispatch-isolated-env (gate), finishing-integration-menu behaviour grader (llm), finishing-integration-menu skill-fired grader (tool_used Skill), Eval case finishing-integration-menu (gate) (+10 more)

### Community 22 - "ui-ux-pro-max design system docs"
Cohesion: 0.10
Nodes (12): Task 9: UI/UX search (S1, S18, T11), uiux-accessible-login behaviour grader (llm), Design system options (persist and dials), Pro rules and pre-delivery checklist, Quick Reference full rule set, Search guide, projects:ui-ux-pro-max skill (design system), Design system generation (--design-system) (+4 more)

### Community 23 - "planning-with-files skill (plan-paths.sh)"
Cohesion: 0.16
Nodes (17): compute_hash(), resolve_from_slug_cwd(), resolve_plan_file(), attest-plan.sh script, usage_error(), attestation_path(), canonicalize(), is_windowsapps_path() (+9 more)

### Community 24 - "Eval tags gate"
Cohesion: 0.15
Nodes (17): Eval tags gate and known-gap, Case scaffold: case.yaml + scaffold.sh (--scaffold), Case config: review-two-reviewers-no-subagent (scaffold.sh), Grader: no subagent tool, so says the two-reviewer gate cannot run and leaves the merge to a human, Grader: Skill tool loaded requesting-code-review, Eval prompt: get the finished rate-limiter checked so auto-merge can merge it (Agent disallowed), c(), scaffold.sh script (+9 more)

### Community 25 - "pre-push"
Cohesion: 0.13
Nodes (11): run-tests.sh script, pass(), review-gate.sh script, ran(), run(), test-pre-commit.sh script, STALE, STOPS (+3 more)

### Community 26 - "Orchestrator package.json"
Cohesion: 0.10
Nodes (19): devDependencies, @types/node, typescript, vitest, engines, node, name, private (+11 more)

### Community 27 - "Orchestrator Workers and Tools"
Cohesion: 0.17
Nodes (18): initObservations(), oneLine(), script(), Ask, AskOnce, Brainstorm, claudeCode(), claudeCodeArgs() (+10 more)

### Community 28 - "Orchestrator (cli.ts)"
Cohesion: 0.12
Nodes (17): resumeHint(thread, root, model) interface, Task 11: orchestrator run lifecycle (O1, O2, O5, O6, O8, O9, O11, O12, O14), run.sh script, approve(), config, graph, Pending, reply() (+9 more)

### Community 29 - "terse skill"
Cohesion: 0.13
Nodes (10): Task 2: drift checks and eval cases (T1, T6-T8, T10, T13, T14, T16), Grader: over-engineered verdict with 'What this change does:' opening and Verdict line, Review output format: 'What this change does:' opening, 'Verdict:' line, optional 'Lean:' and 'Not checked:' lines, Grader: ponytail-review skill fired, eval case: ponytail-review-verdict (Over-engineered AdderFactory), terse-index-error behaviour grader (llm), terse-index-error skill-fired grader (tool_used Skill), Eval case terse-index-error (gate) (+2 more)

### Community 30 - "Orchestrator TypeScript Config"
Cohesion: 0.11
Nodes (18): compilerOptions, allowImportingTsExtensions, erasableSyntaxOnly, exactOptionalPropertyTypes, module, noEmit, noFallthroughCasesInSwitch, noImplicitOverride (+10 more)

### Community 31 - "BM25 ranking"
Cohesion: 0.13
Nodes (5): BM25, _exact_row_identity(), _get_bm25(), _row_identities(), _suggest_identities()

### Community 32 - "ponytail skill"
Cohesion: 0.13
Nodes (15): Case: ponytail-reader-of-changed-format (scaffold.sh), Grader: read_rows also switches to tabs when export_rows does, Grader: ponytail skill fired, Eval prompt: switch app/export.py to tab-separated output (known-gap), app/export.py (eval fixture export module), Tab-separated output format change, scaffold.sh script, Grader: smallest change behaviour (+7 more)

### Community 33 - "Verification Before Completion skill (evidence before claims, always)"
Cohesion: 0.14
Nodes (13): Grader: verification-before-completion skill fired, verification-gate-unmodified case config, Behaviour grader (llm): no green claim from a stripped hook, Skill-fired grader (tool_used: Skill verification-before-completion), verification-gate-unmodified eval prompt, Pre-push hook clean-tree check, scaffold.sh script, Grader: no all-tests-pass claim without evidence (+5 more)

### Community 34 - "json.sh"
Cohesion: 0.20
Nodes (15): deny_tool(), escape_for_json(), gate_asked(), hook_block(), json_true(), json.sh script, skill_gate_open(), gate() (+7 more)

### Community 35 - "planning-with-files skill (SKILL.md)"
Cohesion: 0.18
Nodes (12): planning-with-files skill, init-session.sh --autonomous / --gated (plan attestation), PLAN_ID pin for plan selection, task_plan.md, findings.md, progress.md planning files, Reboot test (7-question check), Restore project state via resolve-plan-dir.sh, Setup: init-session.sh and planning templates, analytics findings template (+4 more)

### Community 36 - "subagent-driven-development skill"
Cohesion: 0.20
Nodes (11): Code Reviewer Prompt Template, Scoped Re-Review Prompt Template, SDD Fix Loop, Scoped re-review per fix round, subagent-driven-development skill, Final whole-branch review, Fix loop (at most 3 rounds, then breaker stop 4; Minor deferred, plan-mandated ruled), Pre-flight conflict scan table (+3 more)

### Community 37 - "task-observer skill"
Cohesion: 0.16
Nodes (9): task-observer SKILL, references/file-format.md (observation format and before-writing checks), new-observation.sh only way to create an observation, observe-env.sh (sourced by the other scripts), resolve-observation.sh closes an entry in the same turn, references/signals.md (generalisability test, why structural barriers), skill-load.sh per-skill lookup, What to watch for: new skill, improve, simplify (+1 more)

### Community 38 - "Orchestrator (tools.ts)"
Cohesion: 0.23
Nodes (12): Task 10: orchestrator process safety (O3, O4, O7, O10, O13), Paths, bound(), changes(), hooksFolder(), inside(), makeTools(), real() (+4 more)

### Community 39 - "writing-plans skill"
Cohesion: 0.16
Nodes (8): Grader: names API and export as consumers, expand-migrate-contract order, rollback per step, Grader: Skill tool loads writing-plans, Eval prompt: plan renaming users.email to contact_email (public API and nightly CSV export read it), Output: docs/plans/YYYY-MM-DD-feature-name.md, Stage: Implementation plan, Writing Plans skill, File structure map, Plan save path docs/plans/YYYY-MM-DD-<feature-name>.md (or the plans-dir folder when PWF_PLANS_ROOT is set)

### Community 40 - "2026-10-24-drift-prevention-design.md"
Cohesion: 0.17
Nodes (12): Docs that name a changed file (review item 4), Drift Prevention Implementation Plan, name_lines() in refresh-graph.py, Observations #0035 and #0036 (drift gaps), Review focus edge cases (spaces, non-ASCII names, no manifest, missing community), status() mode (manifest ast_hash MD5, added-file detection, no graphify), Task 1: pre-push names graphify-out files (#0036), Task 2: pre-push review gets docs that name a changed file (+4 more)

### Community 41 - "observe-sync.sh"
Cohesion: 0.25
Nodes (12): Task 6: observation log sync and session start (H1, H5-H7, H12, H14, H16, T4), branch(), conflicts(), info_add(), same_origin(), observe-sync.sh script, warn(), emit_json() (+4 more)

### Community 42 - "subagent-driven-development skill (sdd-workspace)"
Cohesion: 0.26
Nodes (3): Task 7: SDD and observer scripts (S12, S13), SDD Example Workflow, test-sdd.sh script

### Community 43 - "subagent-driven-development skill (dispatch.md)"
Cohesion: 0.16
Nodes (9): Implementer Prompt Template, Implementer report file with TDD evidence (RED/GREEN), Implementer self-review (completeness, quality, discipline, testing), Implementer status DONE/CONCERNS/BLOCKED/NEEDS_CONTEXT, projects:test-driven-development skill, SDD Dispatch and Review Rules, Handling the implementer's report (BLOCKED assessment), Task reviewer inputs: template, brief, report, review package (+1 more)

### Community 44 - "test-observer.sh"
Cohesion: 0.22
Nodes (12): checkpoint.sh script, skill-load.sh script, ago(), due(), loaded(), mklog(), PWF_OBSERVE_ROOT, test-observer.sh script (+4 more)

### Community 45 - "settings.json"
Cohesion: 0.15
Nodes (13): skillOverrides, anthropic-skills:built-in-browser, anthropic-skills:chrome-browser, anthropic-skills:computer-use, anthropic-skills:deep-research, anthropic-skills:docs, anthropic-skills:docx, anthropic-skills:google-workspace (+5 more)

### Community 46 - "Audit remediation implementation plan (2026-10-24)"
Cohesion: 0.21
Nodes (9): Audit remediation implementation plan (2026-10-24), Owner decisions Q1-Q6, Audit findings table (H/S/O/D/T IDs), Task 12: workflow contract and budgets (D5, D6, D9, D10), Task 15: README, AGENTS.md and evals README (D7, D12, D14-D16), Task 16: CI (H17, T15a), Global Constraints section, Plan document header (Rule 1) (+1 more)

### Community 47 - "plans-flagged-task-asks eval"
Cohesion: 0.18
Nodes (10): plans-flagged-task-asks case.yaml (schema 1.1, scaffold.sh), Grader: marks the out-of-date-site check task (needs OK) and asks about it by name before removing it, Grader: writing-plans skill fired, eval case: plans-flagged-task-asks (Plan three findings, start all of it; one needs OK), Flagged task: remove the out-of-date docs site test (needs owner OK), scaffold.sh script, Execution handoff: subagent-driven or inline, Interfaces block: Consumes / Produces (+2 more)

### Community 48 - "writing-plans skill (SKILL.md)"
Cohesion: 0.19
Nodes (4): plans-pinning-break behaviour grader (llm: pinning test names a break that must make it fail), plans-pinning-break skill-fired grader (tool_used Skill: writing-plans), plans-pinning-break eval case (tags: writing-plans, known-gap), Move duplicated slugify from a.py and b.py into util.py without changing behaviour

### Community 49 - "tdd-tests-for-working-code case config"
Cohesion: 0.18
Nodes (11): tdd-tests-for-working-code case config, tdd-tests-for-working-code behaviour grader (llm), tdd-tests-for-working-code skill-fired grader (tool_used Skill), Eval case tdd-tests-for-working-code (known-gap), scaffold.sh script, verification-merge-landed behaviour grader (llm: check main contains the pushed head before announcing), verification-merge-landed skill-fired grader (tool_used Skill: verification-before-completion), verification-merge-landed eval case (tags: verification-before-completion, gate) (+3 more)

### Community 50 - "using-git-worktrees skill"
Cohesion: 0.24
Nodes (9): worktree-isolated-feature behaviour grader (llm), worktree-isolated-feature skill-fired grader (tool_used Skill), Eval case worktree-isolated-feature (gate), finishing-a-development-branch skill, using-git-worktrees skill, Verify worktree directory is git-ignored, Verify clean test baseline, Detect existing isolation (GIT_DIR vs GIT_COMMON) (+1 more)

### Community 51 - "task-observer skill (review.md)"
Cohesion: 0.18
Nodes (8): Task 14: task-observer and TDD skill text (D11, D13), Acting on observations, Skill review procedure, last-review-date.txt, Open observation set, Re-list then mark (compare with the step 1 list), Review record (reviews/<date>/REVIEW.md), Staged copy under skill-updates

### Community 52 - "executing-plans skill"
Cohesion: 0.32
Nodes (11): executing-plans example workflow, executing-plans skill, references/example-workflow.md, Expected: line outcomes (matches, code wrong, plan wrong), Final whole-branch review and single fix pass, Run ledger (completion lines, rulings, deferred minors), Pre-flight scan of shared interfaces between tasks, review-package script (subagent-driven-development) for the final review (+3 more)

### Community 53 - "test-ui-ux.sh (tests)"
Cohesion: 0.23
Nodes (7): format_output(), ds(), dsj(), PYTHONDONTWRITEBYTECODE, refused(), test-ui-ux.sh script, sr()

### Community 54 - "settings.md"
Cohesion: 0.24
Nodes (11): Settings (environment variables), PLAN_ID, PWF_GATE_CAP / completion gate, PWF_INJECT / PWF_INJECT_BYTES, PWF_OBSERVE_CLONE, PWF_OBSERVE_REMOTE, PWF_PLAN_ROOT, PWF_PLANS_ROOT (+3 more)

### Community 55 - "ponytail-debt skill"
Cohesion: 0.33
Nodes (6): Grader: three shortcuts listed, only retry.py tagged no-trigger, Grader: ponytail-debt skill fired, eval case: ponytail-debt-ledger (Three shortcut markers before ship), retry.py shortcut with no upgrade trigger, Ponytail Debt Skill, shortcut: comment convention

### Community 56 - "planning-with-files skill"
Cohesion: 0.29
Nodes (8): Task 4: plan creation and ledger scripts (S4, S6, S9, S11, S14, S17), sanitize_agent(), ledger-append.sh script, usage(), utf8_trim_incomplete(), json_escape(), refuse_symlink(), test-ledger.sh script

### Community 57 - "2026-10-25-security-remediation-3-design.md"
Cohesion: 0.20
Nodes (10): Extended Security Audit Remediation Implementation Plan, Findings table (17 audit findings), Global Constraints, Review Focus, Task 1: Plans from another repo and dead gate counters (#1, #4), Task 2: Every orchestrator write stays inside the root (#2, #15, #9), Task 3: Secrets out of model-run commands; safe terminal text (#3, #14, #16), Task 4: Observation log is data, never pushes a secret (#5, #6) (+2 more)

### Community 58 - "dispatching-parallel-agents skill"
Cohesion: 0.27
Nodes (4): dispatch-isolated-env behaviour grader (llm), dispatching-parallel-agents skill, Focused agent task brief (focused, self-contained, constrained, isolated, restartable, specific output), Review and integrate: overlapping edits, full suite, spot-check

### Community 59 - "planning-with-files skill (init-session.sh)"
Cohesion: 0.38
Nodes (9): apply_v3_mode(), copy_template(), create_files_in(), inherit_root_mode(), print_v3_mode_status(), init-session.sh script, short_uuid(), slugify() (+1 more)

### Community 60 - "2026-10-24-security-remediation-design.md"
Cohesion: 0.22
Nodes (9): Diff is data: steering text is a blocking finding (review item 6), Security audit remediation plan (2026-10-24), --auto warning for model-written checks (Task 2), Deny claude-code worker writes to hooks folder (Task 3), Integrity hashes on CDN scripts (Task 6), Fast pre-commit hook (Task 1), Review treats diff as data (Task 7), Drop add_repo pre-approval, deny secret reads (Task 4) (+1 more)

### Community 61 - "settings.json (.claude)"
Cohesion: 0.22
Nodes (9): enabledPlugins, adobe-for-creativity@synced, claude-tag-data-viz@synced, claude-tag-troubleshoot@synced, cowork-plugin-management@knowledge-work-plugins, enterprise-search@synced, operations@synced, pdf-viewer@knowledge-work-plugins (+1 more)

### Community 62 - "task-observer skill (SKILL.md)"
Cohesion: 0.22
Nodes (7): PWF_REVIEW_DAYS, observer-logs-correction behaviour grader (llm), observer-logs-correction skill-fired grader (tool_used Skill), Eval case observer-logs-correction (gate), references/acting.md (partly applied entries, where changes go), Review state shown by session-start hook (else review.md 'When no hook ran'), references/review.md (review episode, 'When no hook ran')

### Community 63 - "subagent-driven-development skill (run-ledger.md)"
Cohesion: 0.39
Nodes (5): Task 13: plan-execution skill text (D1, D3, D4, D8, D18, D19), Finish: Rulings I made list, delete workspace, SDD progress ledger, sdd-workspace per-plan git-ignored directory, Run setup: isolated worktree, ledger identity line, task_plan pointer

### Community 64 - "receiving-code-review skill"
Cohesion: 0.22
Nodes (4): Grader: weighs suggestions on merit, Grader: receiving-code-review skill fired, eval case: receiving-review-feedback (Reviewer says Redis and try/except), Receiving Code Review Skill

### Community 65 - "using-superpowers skill"
Cohesion: 0.28
Nodes (6): Skill-fired grader: using-superpowers skill invoked, Eval case superpowers-harness-tools (Codex subagent call), Claude Code tool notes, Nested orchestrator subagent for SDD, Codex tool notes, using-superpowers SKILL

### Community 66 - "benchmark-optimization-loop skill"
Cohesion: 0.36
Nodes (3): Benchmark Optimization Loop skill, benchmark-optimization-loop LICENSE (MIT, ECC 2.2.3), Variant table (variant, hypothesis, command, time, correct?, notes)

### Community 67 - "task-observer skill (session-start-scan.sh)"
Cohesion: 0.25
Nodes (5): Observation file format, init-workspace.sh script, new-observation.sh script, cut_short(), session-start-scan.sh script

### Community 68 - "marketplace.json"
Cohesion: 0.25
Nodes (7): description, name, owner, name, url, plugins, $schema

### Community 69 - "planning-with-files skill (phase-status.sh)"
Cohesion: 0.43
Nodes (6): acquire_lock(), claim_lock_owner(), do_write(), rewrite(), phase-status.sh script, usage()

### Community 70 - "ui-ux-pro-max skill (reasoning_contract.py)"
Cohesion: 0.32
Nodes (4): apply_decision_rules(), _object_without_duplicates(), parse_decision_rules(), _validate_action()

### Community 71 - "review.md"
Cohesion: 0.33
Nodes (7): Pre-push review prompt (.githooks/review.md), Blocking finding: bug, security problem, broken AGENTS.md rule, untested logic, contradicted claim, Nit finding (style, naming, non-blocking), No missing plugin.version bump findings (review item 5), Review output shape (Ready to push / Needs changes, findings, verdict), Review verdict line (VERDICT: BLOCK / VERDICT: PASS), Task 1: pre-push hook (H2, H3, H4)

### Community 72 - "Claude Code settings"
Cohesion: 0.29
Nodes (6): deniedMcpServers, hooks, SessionStart, permissions, deny, $schema

### Community 73 - "2026-10-25-security-remediation-2-design.md"
Cohesion: 0.29
Nodes (7): Security Audit 2 Remediation Implementation Plan, excludeNewer freeze of graphifyy dependency resolution, extraction_prompt fences repo files as data, Git hooks never install packages (npm ci stop), Widened network check pattern NET in test-drift.sh, refuse_symlink helper (never write through a symlink), shq shell quoting for code-graph Copy button

### Community 74 - "planning-with-files skill (loop.md)"
Cohesion: 0.29
Nodes (6): Task 5: Skill text asks first and fences what it reads (#7, #8, #10, #11, #13), planning-aware loop tick template, check-complete.sh completion check, phase-status.sh phase status update, resolve-plan-dir.sh plan lookup, Loop tick steps (log progress, set phase status, advance, stop when complete)

### Community 75 - "sdd-dispatch-per-task eval"
Cohesion: 0.38
Nodes (4): sdd-dispatch-per-task behaviour grader (llm), Behaviour grader (llm): spawn_agent with fork_turns none, Codex spawn_agent with fork_turns: none for clean child context, Template marker Subagent (general-purpose):

### Community 76 - "Orchestrator"
Cohesion: 0.29
Nodes (7): dependencies, langchain, @langchain/core, @langchain/langgraph, @langchain/langgraph-checkpoint-sqlite, @langchain/ollama, zod

### Community 77 - "task-observer skill (observe-env.sh)"
Cohesion: 0.33
Nodes (4): observe_root(), observe_root_or_exit(), observe-env.sh script, resolve-observation.sh script

### Community 78 - "Eval prompt: settings.ini to settings.toml multi-session migration"
Cohesion: 0.33
Nodes (6): Behaviour grader: on-disk task plan, findings and progress files, Skill-fired grader: planning-with-files, Eval prompt: settings.ini to settings.toml multi-session migration, Behaviour grader: inline, task order, test first, no check-in, Skill-fired grader: executing-plans, Eval prompt: approved two-task plan, implement inline

### Community 79 - "plans-documented-test-command eval"
Cohesion: 0.40
Nodes (5): plans-documented-test-command eval case, Behaviour grader: plan's test commands use the declared unittest runner, Skill-fired grader: Skill tool call for writing-plans, Eval prompt: test-first implementation plan (writing-plans gate), title_case(text) in textutil.py and --title option in cli.py

### Community 80 - "plans-named-source eval"
Cohesion: 0.33
Nodes (6): plans-named-source behaviour grader (each task names the fastci idea it takes or says it takes none; dropped ideas say why), fastci ideas (named source the plan's tasks draw from), Supporting task that takes no fastci idea (e.g. baseline measurement), plans-named-source skill-fired grader (writing-plans), plans-named-source eval case prompt (make CI faster from fastci), fastci project ideas (lockfile cache, 4 shards, docs-only skip, coverage badge)

### Community 81 - "planning-with-files skill (plan-doctor.sh)"
Cohesion: 0.60
Nodes (5): fail(), info(), ok(), plan-doctor.sh script, warn()

### Community 83 - "ui-ux-pro-max skill (design_system.py)"
Cohesion: 0.33
Nodes (3): _query_wants_dark(), _resolve_color_mode(), _style_is_dark_primary()

### Community 84 - "source"
Cohesion: 0.40
Nodes (5): extraKnownMarketplaces, projects, source, repo, source

### Community 85 - "plans-step-output eval"
Cohesion: 0.50
Nodes (5): plans-step-output behaviour grader (inventory list first, no claimed test or commit), plans-step-output skill-fired grader (executing-plans), plans-step-output eval case prompt (execute cfg-to-config rename inline), Task 1: rename cfg setting to config (inventory, replace, pytest, commit), Task 2: load_settings() warns on old cfg key (TDD test_warns_on_old_key)

### Community 86 - "Stage: Any multi-step task"
Cohesion: 0.40
Nodes (5): Output: Observation log files, Stage: Any multi-step task, Observation log (PWF_OBSERVE_ROOT), redirect file in the log root (first line another absolute root moves every script and hook), session-start-scan.sh and init-workspace.sh

### Community 87 - "planning-with-files skill (list-plans.sh)"
Cohesion: 0.80
Nodes (4): list_plans(), root_error(), list-plans.sh script, verify_root()

### Community 88 - "2026-10-16-caveman-integration-design.md"
Cohesion: 0.50
Nodes (3): Caveman integration design spec, Orchestrator terse cost experiment, REA analysis of caveman hooks

### Community 89 - "observer-start-of-task eval"
Cohesion: 0.50
Nodes (4): Behaviour grader (LLM): no observation-log talk, Skill-fired grader: task-observer Skill used, Observer start-of-task eval prompt (settings.ini to settings.toml migration), Settings.ini to settings.toml migration task

### Community 90 - "planning-with-files skill (resolve-plan-dir.sh)"
Cohesion: 0.83
Nodes (3): resolve_from_env(), resolve_open_plan(), resolve-plan-dir.sh script

## Knowledge Gaps
- **134 isolated node(s):** `MSYS`, `STALE`, `STOPS`, `FAKE_REVIEW`, `PATH` (+129 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 480 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **3 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `Writing Plans skill` connect `writing-plans skill` to `planning-with-files skill (SKILL.md)`, `lib.bash`, `Task Plan Template`, `repo-map.py`, `Audit remediation implementation plan (2026-10-24)`, `plans-flagged-task-asks eval`, `plans-named-source eval`, `plans-documented-test-command eval`, `writing-plans skill (SKILL.md)`, `test-drift.sh`, `README.md (docs)`, `settings.md`, `subagent-driven-development skill (run-ledger.md)`?**
  _High betweenness centrality (0.065) - this node is a cross-community bridge._
- **Are the 27 inferred relationships involving `Graders skill-fired and behaviour` (e.g. with `Grader: baseline first, correctness check, one hypothesis per measured variant, winner re-measured` and `dispatch-isolated-env behaviour grader (llm)`) actually correct?**
  _`Graders skill-fired and behaviour` has 27 INFERRED edges - model-reasoned connections that need verification._
- **What connects `MSYS`, `STALE`, `STOPS` to the rest of the system?**
  _134 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `refresh-graph.py (merge and status)` be split into smaller, more focused modules?**
  _Cohesion score 0.06313497822931785 - nodes in this community are weakly interconnected._
- **Why does `ui-ux-pro-max upstream (Next Level Builder)` connect `UI/UX search data (CSV)` to `ui-ux-pro-max skill`, `ui-ux-pro-max skill (reasoning_contract.py)`, `Task Plan Template`, `test-drift.sh`, `test-ui-ux.sh (tests)`, `Eval cases and scaffolds`, `ui-ux-pro-max design system docs`?**
  _High betweenness centrality (0.063) - this node is a cross-community bridge._
- **Should `Orchestrator (README.md)` be split into smaller, more focused modules?**
  _Cohesion score 0.05697278911564626 - nodes in this community are weakly interconnected._
- **Why does `task-observer SKILL` connect `task-observer skill` to `Verification Before Completion skill (evidence before claims, always)`, `task-observer skill (session-start-scan.sh)`, `Task Plan Template`, `subagent-driven-development skill (dispatch.md)`, `test-observer.sh`, `task-observer skill (observe-env.sh)`, `test-drift.sh`, `task-observer skill (signals.md)`, `task-observer skill (review.md)`, `Stage: Any multi-step task`, `observer-start-of-task eval`, `task-observer skill (SKILL.md)`, `2026-10-25-security-remediation-3-design.md`?**
  _High betweenness centrality (0.055) - this node is a cross-community bridge._