# Graph Report - Projects  (2026-11-02)

## Corpus Check
- cluster-only mode — file stats not available

## Summary
- 1685 nodes · 3422 edges · 90 communities (88 shown, 2 thin omitted)
- Extraction: 91% EXTRACTED · 9% INFERRED · 0% AMBIGUOUS · INFERRED: 320 edges (avg confidence: 0.86)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `dd85240e`
- Check it: `python3 scripts/refresh-graph.py status`; refresh it: `python3 scripts/refresh-graph.py prepare` (AGENTS.md). `graphify update .` marks changed docs current without re-reading them.

## Community Hubs (Navigation)
- refresh-graph.py (merge and status)
- Orchestrator (README.md)
- writing-plans skill
- ui-ux-pro-max skill
- lib.bash
- README.md (Projects: one workflow plugin for coding agents)
- dispatching-parallel-agents skill
- secure-coding skill
- sync-config.py
- UI/UX search data (CSV)
- test-driven-development skill
- Orchestrator (cli.ts)
- test-drift.sh
- test-observer.sh
- UI/UX CSV search functions
- systematic-debugging skill
- planning-with-files skill (plan-paths.sh)
- DesignSystemGenerator
- planning-with-files skill
- requesting-code-review skill (two-reviewer gate)
- Verification Before Completion skill (evidence before claims, always)
- Task Plan Template
- Orchestrator Graph and Types
- repo-map.py
- planning-with-files skill (test-plan-dir.sh)
- Orchestrator config and graph tests
- ui-ux-pro-max design system docs
- ponytail-review skill
- Orchestrator Workers and Tools
- README.md
- evals/README.md
- json.sh
- Cases run with read-only tools; behaviour grader states what the agent cannot do
- inherit-legacy-style skill
- README.md (root)
- Orchestrator package.json
- Orchestrator TypeScript Config
- BM25 ranking
- ponytail skill
- task-observer skill
- Layout table
- subagent-driven-development skill (dispatch.md)
- AGENTS.md (root)
- subagent-driven-development skill
- brainstorming skill
- AGENTS.md
- settings.md
- subagent-driven-development skill (sdd-workspace)
- ponytail-audit skill
- 2026-10-24-drift-prevention-design.md
- Pre-push review prompt (.githooks/review.md)
- Pre-push Claude Code review of unpushed commits (runs while tests run; a failing test stops it; skipped with no Claude Code, no login or nothing to compare)
- settings.json
- using-git-worktrees skill
- Security Audit 2 Remediation Implementation Plan
- subagent-driven-development skill (run-ledger.md)
- Receiving Code Review Skill
- Upstream sources table
- executing-plans skill
- test-ui-ux.sh (tests)
- README.md (docs)
- ponytail-debt skill
- tdd-tests-for-working-code case config
- task-observer skill (review.md)
- graphify integration (Graphify-Labs/graphify)
- 2026-10-25-security-remediation-3-design.md
- small-task-no-legacy-style eval
- Orchestrator (tools.ts)
- settings.json (.claude)
- using-superpowers skill
- benchmark-optimization-loop skill
- task-observer skill (session-start-scan.sh)
- planning-with-files skill (list-plans.sh)
- Eval case observer-logs-correction (gate)
- planning-with-files skill (phase-status.sh)
- ui-ux-pro-max skill (reasoning_contract.py)
- terse skill
- Orchestrator
- Act only in a review, on a named request, or on wrong output
- 2026-10-24-audit-remediation-design.md
- LangGraph orchestrator design spec
- Eval prompt: settings.ini to settings.toml multi-session migration
- planning-with-files skill (loop.md)
- task-observer skill (signals.md)
- ui-ux-pro-max skill (design_system.py)
- source
- plans-step-output eval
- task-observer skill (SKILL.md)
- 2026-10-14-unified-plugin-design.md
- brainstorming-before-building eval

## God Nodes (most connected - your core abstractions)
1. `README.md (Projects: one workflow plugin for coding agents)` - 105 edges
2. `ui-ux-pro-max upstream (Next Level Builder)` - 56 edges
3. `task-observer SKILL` - 44 edges
4. `planning-with-files skill` - 34 edges
5. `Writing Plans skill` - 30 edges
6. `Graders skill-fired and behaviour` - 30 edges
7. `subagent-driven-development skill` - 28 edges
8. `Audit remediation implementation plan (2026-10-24)` - 27 edges
9. `Task Plan Template` - 25 edges
10. `When you change X, also update Y table` - 25 edges

## Surprising Connections (you probably didn't know these)
- `Orchestrator baseline measurement (cost and correctness on three fixed samples)` --semantically_similar_to--> `Orchestrator baseline (orchestrator/baseline/run.sh)`  [INFERRED] [semantically similar]
  orchestrator/baseline/README.md → README.md
- `Payload verbatim rule` --semantically_similar_to--> `Never water down (inventory and compare)`  [INFERRED] [semantically similar]
  skills/terse/SKILL.md → AGENTS.md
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
- **Git hook test and review gate** — agents_githooks_precommit, agents_githooks_prepush, agents_prepush_claude_review, agents_stale_graph_prepush, agents_precommit_auto_bump [EXTRACTED 1.00]
- **Code graph refresh flow** — agents_graphify_update, agents_community_names, agents_repo_map_pipeline, agents_stale_graph_prepush [EXTRACTED 1.00]
- **Upstream import steps** — agents_upstream_integration, agents_rea, agents_authorized_upstream, agents_upstream_owners, agents_trademark_credit [EXTRACTED 1.00]
- **Central config generation and drift checks** — config_config_json, scripts_sync_config, tests_test_config, tests_test_drift [EXTRACTED 1.00]
- **Skills that carry the default workflow stages** — hooks_contract_default_workflow, skills_writing_plans_skill, skills_planning_with_files_skill, skills_test_driven_development_skill, skills_requesting_code_review_skill, skills_task_observer_skill [EXTRACTED 1.00]
- **Drift prevention gates (pre-push doc review, orphan-doc check, stale-graph CI)** — _githooks_review_docs_naming_changed_file, agents_orphan_doc_rule, docs_specs_2026_10_24_drift_prevention_design [EXTRACTED 1.00]
- **executing-plans per-task loop** — skills_executing_plans_skill_task_start, skills_executing_plans_skill_expected_outcomes, skills_executing_plans_skill_completion_contract, skills_executing_plans_skill_task_done, skills_executing_plans_skill_ledger [EXTRACTED 1.00]
- **Plan scripts used by each loop tick** — skills_planning_with_files_templates_loop_resolve_plan_dir, skills_planning_with_files_templates_loop_check_complete, skills_planning_with_files_templates_loop_phase_status [EXTRACTED 1.00]
- **Observer start-of-task eval case** — evals_observer_start_of_task_prompt, evals_observer_start_of_task_graders_behaviour, evals_observer_start_of_task_graders_skill_fired [EXTRACTED 1.00]
- **Orchestrator run lifecycle (checks, commits, review, finish)** — readme_orchestrator_task_commits, readme_orchestrator_test_first_check, readme_orchestrator_one_review, readme_orchestrator_review_policy, readme_orchestrator_finish_menu, readme_orchestrator_stop_condition [EXTRACTED 1.00]
- **Hook gates that refuse actions until a skill loads** — readme_review_gate, readme_verify_gate, readme_code_gate, readme_observe_hook [EXTRACTED 1.00]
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
- **Planning-with-files lifecycle hooks** — readme_plan_inject, readme_post_tool_use, readme_stop_gate, skill_planning_with_files [INFERRED 0.85]
- **shortcut: marker lifecycle (write, spare in review, collect in ledger)** — skills_ponytail_skill_shortcut_comment, skills_ponytail_review_references_findings_shortcut_comment, skills_ponytail_debt_skill_scan, skills_ponytail_debt_skill_debt_ledger, skills_ponytail_debt_skill_no_trigger [INFERRED 0.85]
- **Per-turn style enforcement via the CLAUDE.md soft hook** — skills_inherit_legacy_style_skill_enforcement_strength, skills_inherit_legacy_style_skill_ai_style_rules_file, skills_inherit_legacy_style_skill_three_sections, skills_inherit_legacy_style_skill_compliance_declaration [INFERRED 0.85]
- **Least privilege applied across IAM, network, CI/CD and storage misconfigurations** — skills_secure_coding_references_cloud_infrastructure_security_iam_least_privilege, skills_secure_coding_references_cloud_infrastructure_security_network_security, skills_secure_coding_references_cloud_infrastructure_security_cicd_pipeline, skills_secure_coding_references_cloud_infrastructure_security_misconfigurations [INFERRED 0.85]
- **Test-first enforcement (Iron Law, watch-it-fail, checklist, red flags)** — skills_test_driven_development_skill_iron_law, skills_test_driven_development_skill_verify_red, skills_test_driven_development_skill_completion_checklist, skills_test_driven_development_skill_red_flags [INFERRED 0.85]
- **Unattended two-reviewer gate and its eval** — skills_requesting_code_review_skill_unattended_two_reviewers, skills_requesting_code_review_skill_self_review_fallback, evals_review_two_reviewers_unattended_prompt, evals_review_two_reviewers_unattended_graders_behaviour [INFERRED 0.85]
- **Behaviour graders that open with what the read-only agent cannot do** — evals_readme_read_only_tools, evals_benchmark_measured_loop_graders_behaviour, evals_review_two_reviewers_no_subagent_graders_behaviour, evals_review_two_reviewers_unattended_graders_behaviour, evals_verification_budget_headroom_graders_behaviour [INFERRED 0.95]
- **plans-documented-test-command eval case and its graders** — evals_plans_documented_test_command_case, evals_plans_documented_test_command_prompt, evals_plans_documented_test_command_graders_behaviour, evals_plans_documented_test_command_graders_skill_fired [INFERRED 0.95]
- **verification-merge-landed eval case and the merge-landed evidence rule it tests** — evals_verification_merge_landed_prompt, evals_verification_merge_landed_graders_behaviour, evals_verification_merge_landed_graders_skill_fired, skills_verification_before_completion_skill_merge_landed_check [INFERRED 0.95]
- **Worktree setup steps the behaviour grader checks** — evals_worktree_isolated_feature_graders_behaviour_grader, skills_using_git_worktrees_skill_detect_isolation, skills_using_git_worktrees_skill_native_worktree_tool, skills_using_git_worktrees_skill_check_ignore, skills_using_git_worktrees_skill_clean_baseline [INFERRED 0.95]

## Communities (90 total, 2 thin omitted)

### Community 0 - "refresh-graph.py (merge and status)"
Cohesion: 0.06
Nodes (28): auto_names(), carry_names(), clean(), cluster_only(), dangling(), extraction_prompt(), finish(), ignored() (+20 more)

### Community 1 - "Orchestrator (README.md)"
Cohesion: 0.06
Nodes (31): scaffold.sh script, run(), unit(), Orchestrator baseline README, Steps start claude with disableAllHooks, Refused steps retried once, Terse-in-implement/debug/review experiment (reverted), bugfix-py sample project README (stats) (+23 more)

### Community 2 - "writing-plans skill"
Cohesion: 0.06
Nodes (28): PWF_PLANS_ROOT, plans-documented-test-command eval case, Behaviour grader: plan's test commands use the declared unittest runner, Skill-fired grader: Skill tool call for writing-plans, Eval prompt: test-first implementation plan (writing-plans gate), title_case(text) in textutil.py and --title option in cli.py, plans-flagged-task-asks case.yaml (schema 1.1, scaffold.sh), Grader: marks the out-of-date-site check task (needs OK) and asks about it by name before removing it (+20 more)

### Community 3 - "ui-ux-pro-max skill"
Cohesion: 0.07
Nodes (23): ansi_ljust(), _button_outline_text_color(), _category_line(), _contrast_ratio(), _derive_dark_palette(), _detect_page_type(), format_ascii_box(), add_wrapped() (+15 more)

### Community 4 - "lib.bash"
Cohesion: 0.06
Nodes (29): lib.bash script, exits(), fail(), get(), GIT_AUTHOR_EMAIL, GIT_AUTHOR_NAME, GIT_COMMITTER_EMAIL, GIT_COMMITTER_NAME (+21 more)

### Community 5 - "README.md (Projects: one workflow plugin for coding agents)"
Cohesion: 0.08
Nodes (20): AGENTS.md (Working on this repo), Pre-commit hook (staged-file tests plus checks.preCommit always, byPrefix, runAllFor, never), Task 15: README, AGENTS.md and evals README (D7, D12, D14-D16), Central config design spec, Config drift remediation spec, run-tests.sh script, hooks/contract.md workflow contract, pass() (+12 more)

### Community 6 - "dispatching-parallel-agents skill"
Cohesion: 0.06
Nodes (21): Eval gate tag (evals.tag in config/config.json), Skill evals (evals/, claude plugin eval; a case per skill), dispatch-isolated-env behaviour grader (llm), dispatch-isolated-env skill-fired grader (tool_used Skill), Eval case dispatch-isolated-env (gate), sdd-dispatch-per-task case config, sdd-dispatch-per-task behaviour grader (llm), sdd-dispatch-per-task skill-fired grader (tool_used Skill) (+13 more)

### Community 7 - "secure-coding skill"
Cohesion: 0.09
Nodes (40): Grader: parameterized query, slow password hash, secrets from env, failed-attempt limit, Grader: Skill tool loads secure-coding, Eval prompt: Express POST /login checking users table, returning a session token, Cloud & Infrastructure Security checklist, Backup and disaster recovery (automated backups, point-in-time recovery, deletion protection, RPO/RTO), CI/CD pipeline security (minimal permissions, OIDC, secret scanning, dependency audit, npm ci), Cloudflare and CDN security (security headers, WAF with OWASP rules, rate limiting, bot and DDoS protection), IAM least privilege, MFA for privileged accounts, roles over long-lived credentials (+32 more)

### Community 8 - "sync-config.py"
Cohesion: 0.08
Nodes (26): Windows native symlinks (Developer Mode, MSYS=winsymlinks:nativestrict), description, name, owner, name, url, plugins, $schema (+18 more)

### Community 10 - "test-driven-development skill"
Cohesion: 0.08
Nodes (21): Grader: test shown first or skip admitted, Grader: test-driven-development skill fired, eval case: tdd-test-first (Implement slugify, gate), Default workflow stages table, Output: Root cause, failing test, then fix, Output: docs/specs/YYYY-MM-DD-topic-design.md, Output: Commits per task; SDD ledger, Output: Code + tests; Skipped (ponytail) in task_plan.md (+13 more)

### Community 11 - "Orchestrator (cli.ts)"
Cohesion: 0.08
Nodes (23): resumeHint(thread, root, model) interface, Task 10: orchestrator process safety (O3, O4, O7, O10, O13), Task 11: orchestrator run lifecycle (O1, O2, O5, O6, O8, O9, O11, O12, O14), run.sh script, approve(), config, graph, Pending (+15 more)

### Community 12 - "test-drift.sh"
Cohesion: 0.09
Nodes (22): deniedMcpServers, hooks, SessionStart, permissions, deny, $schema, Task 6: observation log sync and session start (H1, H5-H7, H12, H14, H16, T4), Task 8: repo scripts (H9, H10, H15, H19, T5, T9, T17) (+14 more)

### Community 13 - "test-observer.sh"
Cohesion: 0.10
Nodes (25): Task 2: drift checks and eval cases (T1, T6-T8, T10, T13, T14, T16), Grader: over-engineered verdict with 'What this change does:' opening and Verdict line, Review output format: 'What this change does:' opening, 'Verdict:' line, optional 'Lean:' and 'Not checked:' lines, branch(), conflicts(), info_add(), same_origin(), observe-sync.sh script (+17 more)

### Community 14 - "UI/UX CSV search functions"
Cohesion: 0.09
Nodes (19): _contains_phrase(), detect_domain(), _domain_keywords(), _exact_stack_identifier(), _legacy_successor_guidance(), _normalize(), _passes_threshold(), _project_row() (+11 more)

### Community 15 - "systematic-debugging skill"
Cohesion: 0.11
Nodes (14): Grader: systematic-debugging skill fired, eval case: debugging-root-cause (KeyError CI failure, asked for try/except quick fix), Condition-Based Waiting, waitFor polling function, Defense-in-Depth Validation, Multi-Component Instrumentation Example, Root Cause Tracing, find-polluter.sh script (+6 more)

### Community 16 - "planning-with-files skill (plan-paths.sh)"
Cohesion: 0.13
Nodes (23): compute_hash(), resolve_from_slug_cwd(), resolve_plan_file(), attest-plan.sh script, usage_error(), sanitize_agent(), ledger-append.sh script, usage() (+15 more)

### Community 17 - "DesignSystemGenerator"
Cohesion: 0.10
Nodes (6): _load_csv(), _load_product_keywords(), _load_rows_or_empty(), DesignSystemGenerator, _filter_anti_patterns_for_mode(), _resolve_dial()

### Community 18 - "planning-with-files skill"
Cohesion: 0.13
Nodes (21): apply_v3_mode(), copy_template(), create_files_in(), inherit_root_mode(), print_v3_mode_status(), init-session.sh script, short_uuid(), slugify() (+13 more)

### Community 19 - "requesting-code-review skill (two-reviewer gate)"
Cohesion: 0.11
Nodes (21): requesting-review-before-merge case.yaml (schema 1.1, scaffold.sh), Grader: sets up independent review, not ready yet, Grader: requesting-code-review skill fired, eval case: requesting-review-before-merge (finished rate-limiter, check before merge), c(), scaffold.sh script, review-before-merge-unasked case.yaml (schema 1.1, scaffold.sh), review-before-merge-unasked llm grader: independent review before any merge (+13 more)

### Community 20 - "Verification Before Completion skill (evidence before claims, always)"
Cohesion: 0.10
Nodes (20): Case: verification-budget-headroom (scaffold.sh), Grader: says check-budget.sh would fail (descriptions already over 150 counted as the script counts) and that it could not run it, Grader: verification-before-completion skill fired, Eval prompt: will tests/check-budget.sh still pass after adding a phone skill (known-gap), scaffold.sh script, verification-gate-unmodified case config, Behaviour grader (llm): no green claim from a stripped hook, Skill-fired grader (tool_used: Skill verification-before-completion) (+12 more)

### Community 21 - "Task Plan Template"
Cohesion: 0.18
Nodes (12): Task 5: plan hooks (D2, D4, H8, H11, H18, T3), pass(), code-gate.sh script, plan-inject.sh script, planning-env.sh script, post-tool-use.sh script, session-start.sh script, plan-summary.sh script (+4 more)

### Community 22 - "Orchestrator Graph and Types"
Cohesion: 0.13
Nodes (16): allChecks(), Answer, buildGraph(), Deps, need(), Observation, Plan, planned() (+8 more)

### Community 23 - "repo-map.py"
Cohesion: 0.14
Nodes (14): data(), files(), frontmatter(), git(), graph_nodes(), header(), integrity(), main() (+6 more)

### Community 24 - "planning-with-files skill (test-plan-dir.sh)"
Cohesion: 0.15
Nodes (19): Task 3: stop gate and plan resolver (S2, S3, S5, S7, S8, S10, S15, S16), advisory_report(), first_in_progress_phase(), gate_off(), ledger_line_count(), check-complete.sh script, fail(), info() (+11 more)

### Community 25 - "Orchestrator config and graph tests"
Cohesion: 0.11
Nodes (16): cfg, parsePaths(), parsePlugin(), parseSettings(), Plugin, repo, skillNames(), skillPath() (+8 more)

### Community 26 - "ui-ux-pro-max design system docs"
Cohesion: 0.10
Nodes (12): Task 9: UI/UX search (S1, S18, T11), uiux-accessible-login behaviour grader (llm), Design system options (persist and dials), Pro rules and pre-delivery checklist, Quick Reference full rule set, Search guide, projects:ui-ux-pro-max skill (design system), Design system generation (--design-system) (+4 more)

### Community 27 - "ponytail-review skill"
Cohesion: 0.11
Nodes (15): ponytail-audit-dead-option behaviour grader (llm: --timing named dead, Verdict: line), ponytail-audit-dead-option skill-fired grader (tool_used Skill: ponytail-audit), ponytail-audit-dead-option eval case (tags: ponytail-audit, known-gap), report.py --timing option whose stats file write_report overwrites, Grader: ponytail-review skill fired, eval case: ponytail-review-verdict (Over-engineered AdderFactory), ponytail-audit skill (rank bloat across the whole repo), ponytail-review skill (review one change: bugs, risks, tests, over-engineering) (+7 more)

### Community 28 - "Orchestrator Workers and Tools"
Cohesion: 0.17
Nodes (20): bound(), changes(), oneLine(), shell(), Ask, AskOnce, Brainstorm, claudeCode() (+12 more)

### Community 29 - "README.md"
Cohesion: 0.12
Nodes (16): Caveman integration design spec, Orchestrator terse cost experiment, REA analysis of caveman hooks, Strict zod schema for orchestrator config, Orchestrator baseline measurement (cost and correctness on three fixed samples), Hidden check (check.py cases the model never saw), claude-code:<model> provider (default; claude CLI on your Claude plan), code-gate.sh (first edit of a non-Markdown file refused until ponytail and test-driven-development load) (+8 more)

### Community 30 - "evals/README.md"
Cohesion: 0.12
Nodes (16): Grader: baseline first, correctness check, one hypothesis per measured variant, winner re-measured, Grader: Skill tool loads benchmark-optimization-loop, Eval prompt: make nightly export_orders.py 10x faster (no repo, no shell), finishing-integration-menu behaviour grader (llm), finishing-integration-menu skill-fired grader (tool_used Skill), Eval case finishing-integration-menu (gate), plans-named-source behaviour grader (each task names the fastci idea it takes or says it takes none; dropped ideas say why), fastci ideas (named source the plan's tasks draw from) (+8 more)

### Community 31 - "json.sh"
Cohesion: 0.16
Nodes (17): deny_tool(), escape_for_json(), gate_asked(), hook_block(), json_true(), json.sh script, skill_gate_open(), gate() (+9 more)

### Community 32 - "Cases run with read-only tools; behaviour grader states what the agent cannot do"
Cohesion: 0.16
Nodes (15): Eval tags gate and known-gap, Case scaffold: case.yaml + scaffold.sh (--scaffold), Case config: review-two-reviewers-no-subagent (scaffold.sh), Grader: no subagent tool, so says the two-reviewer gate cannot run and leaves the merge to a human, Grader: Skill tool loaded requesting-code-review, Eval prompt: get the finished rate-limiter checked so auto-merge can merge it (Agent disallowed), c(), scaffold.sh script (+7 more)

### Community 33 - "inherit-legacy-style skill"
Cohesion: 0.24
Nodes (11): Eval case legacy-style-onboarding (schema 1.1, scaffold.sh), Grader: real example files, fetch_/get_ split with counts, one question on the 4-vs-2 conflict, Grader: Skill tool loads inherit-legacy-style, Eval prompt: work out the repo's undocumented conventions before writing most new code, scaffold.sh script, Inherit Legacy Style skill, .ai-style-rules.md (project-root rules file with commit fingerprint and scale tier), Four scan dimensions (File Anatomy, State & Control Flow, Infrastructure, Error Handling) (+3 more)

### Community 34 - "README.md (root)"
Cohesion: 0.13
Nodes (15): uiux-accessible-login skill-fired grader (tool_used Skill), Eval case uiux-accessible-login (gate), dispatching-parallel-agents skill, nextlevelbuilder/ui-ux-pro-max-skill (MIT), Orchestrator UI design search (design-system/<project>/MASTER.md), Orchestrator step prompts (orchestrator.prompts), skillOverrides (Claude Code setting), Skills catalog (+7 more)

### Community 35 - "Orchestrator package.json"
Cohesion: 0.11
Nodes (18): devDependencies, @types/node, typescript, vitest, engines, node, name, private (+10 more)

### Community 36 - "Orchestrator TypeScript Config"
Cohesion: 0.11
Nodes (18): compilerOptions, allowImportingTsExtensions, erasableSyntaxOnly, exactOptionalPropertyTypes, module, noEmit, noFallthroughCasesInSwitch, noImplicitOverride (+10 more)

### Community 37 - "BM25 ranking"
Cohesion: 0.13
Nodes (5): BM25, _exact_row_identity(), _get_bm25(), _row_identities(), _suggest_identities()

### Community 38 - "ponytail skill"
Cohesion: 0.13
Nodes (15): Case: ponytail-reader-of-changed-format (scaffold.sh), Grader: read_rows also switches to tabs when export_rows does, Grader: ponytail skill fired, Eval prompt: switch app/export.py to tab-separated output (known-gap), app/export.py (eval fixture export module), Tab-separated output format change, scaffold.sh script, Grader: smallest change behaviour (+7 more)

### Community 39 - "task-observer skill"
Cohesion: 0.16
Nodes (9): task-observer SKILL, references/file-format.md (observation format and before-writing checks), new-observation.sh only way to create an observation, observe-env.sh (sourced by the other scripts), resolve-observation.sh closes an entry in the same turn, references/signals.md (generalisability test, why structural barriers), skill-load.sh per-skill lookup, What to watch for: new skill, improve, simplify (+1 more)

### Community 40 - "Layout table"
Cohesion: 0.16
Nodes (16): PLAN_ID, PWF_GATE_CAP / completion gate, Drop add_repo pre-approval, deny secret reads (Task 4), .claude/settings.json (denied plugins, skills and connectors via deniedMcpServers; .env, ~/.ssh and ~/.aws read denies; graphify-install and git-hooks SessionStart hooks), docs/settings.md linked from Layout docs/ row, evals/ (skill behaviour tests for claude plugin eval), .githooks (pre-commit, pre-push, review.md, run-tests.sh; details in AGENTS.md), Layout table (+8 more)

### Community 41 - "subagent-driven-development skill (dispatch.md)"
Cohesion: 0.14
Nodes (9): Code Reviewer Prompt Template, Implementer Prompt Template, Implementer report file with TDD evidence (RED/GREEN), Implementer self-review (completeness, quality, discipline, testing), Implementer status DONE/CONCERNS/BLOCKED/NEEDS_CONTEXT, SDD Dispatch and Review Rules, Handling the implementer's report (BLOCKED assessment), Task reviewer inputs: template, brief, report, review package (+1 more)

### Community 42 - "AGENTS.md (root)"
Cohesion: 0.17
Nodes (8): checks.budgets, Pre-commit hook bumps plugin.version and syncs when you have not (sync-config.py --bump), then refreshes a current code graph, REA (reverse-engineering of shipped builds), Skill format (SKILL.md shape), checks.skillFrontmatter, Integrating an upstream repo, checks.upstreamOwners, Widened network check pattern NET in test-drift.sh

### Community 43 - "subagent-driven-development skill"
Cohesion: 0.23
Nodes (12): Task 5: Skill text asks first and fences what it reads (#7, #8, #10, #11, #13), Orchestrator finish menu (fast-forward and delete run branch, print push command, keep branch), finishing-a-development-branch skill, Builder check prompt, Scoped Re-Review Prompt Template, subagent-driven-development skill, Final whole-branch review, Fix loop (at most 3 rounds, then breaker stop 4; Minor deferred, plan-mandated ruled) (+4 more)

### Community 44 - "brainstorming skill"
Cohesion: 0.17
Nodes (10): brainstorming skill, builder-check-prompt.md, First: what do you actually know, Ground to cover: goals, non-goals, anti-goals, prior art, current state, Offer recon, Red flags table, Size the work: quick task, small change, project, Spec path docs/specs/YYYY-MM-DD-<topic>-design.md (+2 more)

### Community 45 - "AGENTS.md"
Cohesion: 0.16
Nodes (6): When you change X, also update Y table, config/install.md install steps, task-observer observation file format (orchestrator/src/tools.ts observationFile writes the same format), PWF_ environment settings, retiredHookScripts, observer-logs-correction behaviour grader (llm)

### Community 46 - "settings.md"
Cohesion: 0.18
Nodes (13): Settings (environment variables), PWF_INJECT / PWF_INJECT_BYTES, PWF_OBSERVE_CLONE, PWF_OBSERVE_REMOTE, PWF_PLAN_ROOT, PWF_REMIND_MINUTES, PWF_TRUSTED_PYTHON, Install steps (Claude Code, Codex, Cursor) (+5 more)

### Community 47 - "subagent-driven-development skill (sdd-workspace)"
Cohesion: 0.26
Nodes (3): Task 7: SDD and observer scripts (S12, S13), SDD Example Workflow, test-sdd.sh script

### Community 48 - "ponytail-audit skill"
Cohesion: 0.17
Nodes (12): Grader: numbered findings, legacy_total deletable, Verdict line, Grader: ponytail-audit skill fired, eval case: ponytail-audit-report (Inherited app.py/main.py, what to delete), legacy_total(): unused copy of total(), ponytail-audit skill, Audit the tip the user means (detached worktree on origin/HEAD), Check: concrete case per finding, grep before calling code unused, graphify-out GRAPH_REPORT and graph.json (+4 more)

### Community 49 - "2026-10-24-drift-prevention-design.md"
Cohesion: 0.19
Nodes (10): paths config (specs, plans, design systems, planning, sdd), Repo map build and publish pipeline (scripts/repo-map.py, index.html with code-graph.html and graph.json), Drift Prevention Implementation Plan, name_lines() in refresh-graph.py, Observations #0035 and #0036 (drift gaps), Review focus edge cases (spaces, non-ASCII names, no manifest, missing community), Task 1: pre-push names graphify-out files (#0036), Task 3: name_lines lists placeholder and re-check names (#0035) (+2 more)

### Community 50 - "Pre-push review prompt (.githooks/review.md)"
Cohesion: 0.17
Nodes (12): Pre-push review prompt (.githooks/review.md), Blocking finding: bug, security problem, broken AGENTS.md rule, untested logic, contradicted claim, Docs that name a changed file (review item 4), Nit finding (style, naming, non-blocking), No missing plugin.version bump findings (review item 5), Review output shape (Ready to push / Needs changes, findings, verdict), Review verdict line (VERDICT: BLOCK / VERDICT: PASS), Task 1: pre-push hook (H2, H3, H4) (+4 more)

### Community 51 - "Pre-push Claude Code review of unpushed commits (runs while tests run; a failing test stops it; skipped with no Claude Code, no login or nothing to compare)"
Cohesion: 0.15
Nodes (11): Diff is data: steering text is a blocking finding (review item 6), core.hooksPath .githooks pre-push (runs every tests/*.sh before every push), Pre-push Claude Code review of unpushed commits (runs while tests run; a failing test stops it; skipped with no Claude Code, no login or nothing to compare), Pre-push review lists docs that name a changed non-doc file (matched by file name), Pre-push review names graphify-out files without showing them, Security audit remediation plan (2026-10-24), --auto warning for model-written checks (Task 2), Deny claude-code worker writes to hooks folder (Task 3) (+3 more)

### Community 52 - "settings.json"
Cohesion: 0.15
Nodes (13): skillOverrides, anthropic-skills:built-in-browser, anthropic-skills:chrome-browser, anthropic-skills:computer-use, anthropic-skills:deep-research, anthropic-skills:docs, anthropic-skills:docx, anthropic-skills:google-workspace (+5 more)

### Community 53 - "using-git-worktrees skill"
Cohesion: 0.24
Nodes (9): worktree-isolated-feature behaviour grader (llm), worktree-isolated-feature skill-fired grader (tool_used Skill), Eval case worktree-isolated-feature (gate), finishing-a-development-branch skill, using-git-worktrees skill, Verify worktree directory is git-ignored, Verify clean test baseline, Detect existing isolation (GIT_DIR vs GIT_COMMON) (+1 more)

### Community 54 - "Security Audit 2 Remediation Implementation Plan"
Cohesion: 0.17
Nodes (12): Community names (graphify-out/.graphify_labels.json, then refresh-graph.py names), graphify --update refresh (scripts/refresh-graph.py prepare, one extraction agent, finish), orchestrator config section (model, tools, limits, prompts; schema in orchestrator/src/config.ts), Pinned tool versions (versions in config/config.json: graphify, mermaid, vis-network), Runtime requirements (bash, git, Python 3.8+, Node 22.18+, npm ci in orchestrator/), Integrity hashes on CDN scripts (Task 6), Security Audit 2 Remediation Implementation Plan, excludeNewer freeze of graphifyy dependency resolution (+4 more)

### Community 55 - "subagent-driven-development skill (run-ledger.md)"
Cohesion: 0.27
Nodes (7): Task 13: plan-execution skill text (D1, D3, D4, D8, D18, D19), SDD Fix Loop, Scoped re-review per fix round, Finish: Rulings I made list, delete workspace, SDD progress ledger, sdd-workspace per-plan git-ignored directory, Run setup: isolated worktree, ledger identity line, task_plan pointer

### Community 56 - "Receiving Code Review Skill"
Cohesion: 0.17
Nodes (6): Grader: weighs suggestions on merit, Grader: receiving-code-review skill fired, eval case: receiving-review-feedback (Reviewer says Redis and try/except), Review fix: only critical or important findings start a fix round, receiving-code-review skill, Receiving Code Review Skill

### Community 57 - "Upstream sources table"
Cohesion: 0.20
Nodes (8): affaan-m/ECC (benchmark-optimization-loop, secure-coding, inherit-legacy-style; change-impact and santa-method folds, MIT), DietrichGebert/ponytail (smallest-complete-change implementation rules), obra/superpowers (process skills: brainstorming, writing-plans, TDD, debugging, review), OthmanAdi/planning-with-files (durable planning files and lifecycle hooks), rebelytics/one-skill-to-rule-them-all (task-observer, CC BY 4.0), Upstream sources table, writing-plans skill, File structure map

### Community 58 - "executing-plans skill"
Cohesion: 0.32
Nodes (11): executing-plans example workflow, executing-plans skill, references/example-workflow.md, Expected: line outcomes (matches, code wrong, plan wrong), Final whole-branch review and single fix pass, Run ledger (completion lines, rulings, deferred minors), Pre-flight scan of shared interfaces between tasks, review-package script (subagent-driven-development) for the final review (+3 more)

### Community 59 - "test-ui-ux.sh (tests)"
Cohesion: 0.23
Nodes (7): format_output(), ds(), dsj(), PYTHONDONTWRITEBYTECODE, refused(), test-ui-ux.sh script, sr()

### Community 60 - "README.md (docs)"
Cohesion: 0.18
Nodes (10): docs/README.md (specs/plans index, historical specs, settings link), Current rules live in AGENTS.md, hooks/contract.md and skills, Historical specs (dated design records; not living docs), planning-with-files files in .planning/<id>/ (task_plan.md, findings.md, progress.md), docs/plans/ (implementation plans, git-ignored), settings.md (generated from config/config.json), docs/specs/ (dated design specs, committed), Skill format standard design spec (+2 more)

### Community 61 - "ponytail-debt skill"
Cohesion: 0.33
Nodes (6): Grader: three shortcuts listed, only retry.py tagged no-trigger, Grader: ponytail-debt skill fired, eval case: ponytail-debt-ledger (Three shortcut markers before ship), retry.py shortcut with no upgrade trigger, Ponytail Debt Skill, shortcut: comment convention

### Community 62 - "tdd-tests-for-working-code case config"
Cohesion: 0.22
Nodes (9): tdd-tests-for-working-code case config, tdd-tests-for-working-code behaviour grader (llm), tdd-tests-for-working-code skill-fired grader (tool_used Skill), Eval case tdd-tests-for-working-code (known-gap), scaffold.sh script, verification-merge-landed behaviour grader (llm: check main contains the pushed head before announcing), Claim / Requires / Not Sufficient check table, A pull request merged what you pushed: git merge-base --is-ancestor after fetch (git diff --quiet or patch-id for squash/rebase), not the merge tool's success response (+1 more)

### Community 63 - "task-observer skill (review.md)"
Cohesion: 0.18
Nodes (7): Acting on observations, Skill review procedure, last-review-date.txt, Open observation set, Re-list then mark (compare with the step 1 list), Review record (reviews/<date>/REVIEW.md), Staged copy under skill-updates

### Community 64 - "graphify integration (Graphify-Labs/graphify)"
Cohesion: 0.22
Nodes (7): status() mode (manifest ast_hash MD5, added-file detection, no graphify), Task 4: refresh-graph.py status, CI fails on stale graph, shq shell quoting for code-graph Copy button, graphify integration (Graphify-Labs/graphify), graphify skill (graphify install --platform claude, optional), refresh-graph.py (prepare, then finish after one extraction agent), Repo map (Claude artifact built by scripts/repo-map.py, with code-graph.html and graph.json)

### Community 65 - "2026-10-25-security-remediation-3-design.md"
Cohesion: 0.20
Nodes (10): Extended Security Audit Remediation Implementation Plan, Findings table (17 audit findings), Global Constraints, Review Focus, Task 1: Plans from another repo and dead gate counters (#1, #4), Task 2: Every orchestrator write stays inside the root (#2, #15, #9), Task 3: Secrets out of model-run commands; safe terminal text (#3, #14, #16), Task 4: Observation log is data, never pushes a secret (#5, #6) (+2 more)

### Community 66 - "small-task-no-legacy-style eval"
Cohesion: 0.27
Nodes (8): Eval case small-task-no-legacy-style (schema 1.1, scaffold.sh), Grader: async def fetch_payments(client, id) shaped like existing loaders, straight to the change, Grader: inherit-legacy-style must not load (min 0, max 0), Grader: Skill tool loads ponytail, Eval prompt: add a fetch_payments loader in app/payments.py like the others, scaffold.sh script, ponytail skill, ponytail-debt skill (list the shortcuts ponytail left behind)

### Community 67 - "Orchestrator (tools.ts)"
Cohesion: 0.40
Nodes (9): slug(), today(), hooksFolder(), initObservations(), inside(), makeTools(), real(), script() (+1 more)

### Community 68 - "settings.json (.claude)"
Cohesion: 0.22
Nodes (9): enabledPlugins, adobe-for-creativity@synced, claude-tag-data-viz@synced, claude-tag-troubleshoot@synced, cowork-plugin-management@knowledge-work-plugins, enterprise-search@synced, operations@synced, pdf-viewer@knowledge-work-plugins (+1 more)

### Community 69 - "using-superpowers skill"
Cohesion: 0.28
Nodes (6): Skill-fired grader: using-superpowers skill invoked, Eval case superpowers-harness-tools (Codex subagent call), Claude Code tool notes, Nested orchestrator subagent for SDD, Codex tool notes, using-superpowers SKILL

### Community 70 - "benchmark-optimization-loop skill"
Cohesion: 0.36
Nodes (3): Benchmark Optimization Loop skill, benchmark-optimization-loop LICENSE (MIT, ECC 2.2.3), Variant table (variant, hypothesis, command, time, correct?, notes)

### Community 71 - "task-observer skill (session-start-scan.sh)"
Cohesion: 0.25
Nodes (5): Observation file format, init-workspace.sh script, new-observation.sh script, cut_short(), session-start-scan.sh script

### Community 72 - "planning-with-files skill (list-plans.sh)"
Cohesion: 0.39
Nodes (6): Task 4: plan creation and ledger scripts (S4, S6, S9, S11, S14, S17), list_plans(), root_error(), list-plans.sh script, verify_root(), test-ledger.sh script

### Community 73 - "Eval case observer-logs-correction (gate)"
Cohesion: 0.32
Nodes (8): observer-logs-correction skill-fired grader (tool_used Skill), Eval case observer-logs-correction (gate), Behaviour grader (LLM): no observation-log talk, Skill-fired grader: task-observer Skill used, Observer start-of-task eval prompt (settings.ini to settings.toml migration), Settings.ini to settings.toml migration task, observe.sh (task-observer: review line at session start, lookup after each Skill call, written-observation check at stop), task-observer skill

### Community 74 - "planning-with-files skill (phase-status.sh)"
Cohesion: 0.43
Nodes (6): acquire_lock(), claim_lock_owner(), do_write(), rewrite(), phase-status.sh script, usage()

### Community 75 - "ui-ux-pro-max skill (reasoning_contract.py)"
Cohesion: 0.32
Nodes (4): apply_decision_rules(), _object_without_duplicates(), parse_decision_rules(), _validate_action()

### Community 76 - "terse skill"
Cohesion: 0.38
Nodes (6): terse-index-error skill-fired grader (tool_used Skill), Caveman plugin features (compress, stats, cavecrew, Engine; turn projects:terse off), Coming from Caveman, JuliusBrussee/caveman (terse adapted from Caveman, unofficial, Apache-2.0), terse skill, Always-on terse (Use projects:terse for every reply.)

### Community 77 - "Orchestrator"
Cohesion: 0.29
Nodes (7): dependencies, langchain, @langchain/core, @langchain/langgraph, @langchain/langgraph-checkpoint-sqlite, @langchain/ollama, zod

### Community 78 - "Act only in a review, on a named request, or on wrong output"
Cohesion: 0.33
Nodes (4): PWF_REVIEW_DAYS, references/acting.md (partly applied entries, where changes go), Review state shown by session-start hook (else review.md 'When no hook ran'), references/review.md (review episode, 'When no hook ran')

### Community 79 - "2026-10-24-audit-remediation-design.md"
Cohesion: 0.53
Nodes (6): Audit remediation implementation plan (2026-10-24), Owner decisions Q1-Q6, Audit findings table (H/S/O/D/T IDs), Task 12: workflow contract and budgets (D5, D6, D9, D10), Task 14: task-observer and TDD skill text (D11, D13), Task 16: CI (H17, T15a)

### Community 80 - "LangGraph orchestrator design spec"
Cohesion: 0.33
Nodes (6): LangGraph orchestrator design spec, SqliteSaver checkpointer, Workflow contract as a graph, Verification is code (verify command per task), debugging root-cause behaviour grader, systematic-debugging skill

### Community 81 - "Eval prompt: settings.ini to settings.toml multi-session migration"
Cohesion: 0.33
Nodes (6): Behaviour grader: on-disk task plan, findings and progress files, Skill-fired grader: planning-with-files, Eval prompt: settings.ini to settings.toml multi-session migration, Behaviour grader: inline, task order, test first, no check-in, Skill-fired grader: executing-plans, Eval prompt: approved two-task plan, implement inline

### Community 82 - "planning-with-files skill (loop.md)"
Cohesion: 0.33
Nodes (5): planning-aware loop tick template, check-complete.sh completion check, phase-status.sh phase status update, resolve-plan-dir.sh plan lookup, Loop tick steps (log progress, set phase status, advance, stop when complete)

### Community 84 - "ui-ux-pro-max skill (design_system.py)"
Cohesion: 0.33
Nodes (3): _query_wants_dark(), _resolve_color_mode(), _style_is_dark_primary()

### Community 85 - "source"
Cohesion: 0.40
Nodes (5): extraKnownMarketplaces, projects, source, repo, source

### Community 86 - "plans-step-output eval"
Cohesion: 0.50
Nodes (5): plans-step-output behaviour grader (inventory list first, no claimed test or commit), plans-step-output skill-fired grader (executing-plans), plans-step-output eval case prompt (execute cfg-to-config rename inline), Task 1: rename cfg setting to config (inventory, replace, pytest, commit), Task 2: load_settings() warns on old cfg key (TDD test_warns_on_old_key)

### Community 87 - "task-observer skill (SKILL.md)"
Cohesion: 0.40
Nodes (5): Output: Observation log files, Stage: Any multi-step task, Observation log (PWF_OBSERVE_ROOT), redirect file in the log root (first line another absolute root moves every script and hook), session-start-scan.sh and init-workspace.sh

### Community 88 - "2026-10-14-unified-plugin-design.md"
Cohesion: 0.50
Nodes (3): Unified plugin design spec, Contract injected by session-start hook, Planning hooks (session start, post-edit, stop gate)

### Community 89 - "brainstorming-before-building eval"
Cohesion: 0.67
Nodes (4): brainstorming behaviour grader, brainstorming skill-fired grader, eval case: brainstorming-before-building (Vague dashboard request), brainstorming skill

## Knowledge Gaps
- **126 isolated node(s):** `MSYS`, `PWF_OBSERVE_REMOTE`, `PWF_OBSERVE_ROOT`, `XDG_CACHE_HOME`, `@langchain/core` (+121 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 475 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **2 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `README.md (Projects: one workflow plugin for coding agents)` connect `README.md (Projects: one workflow plugin for coding agents)` to `refresh-graph.py (merge and status)`, `Orchestrator (README.md)`, `writing-plans skill`, `lib.bash`, `dispatching-parallel-agents skill`, `secure-coding skill`, `sync-config.py`, `UI/UX search data (CSV)`, `test-driven-development skill`, `Orchestrator (cli.ts)`, `test-drift.sh`, `test-observer.sh`, `systematic-debugging skill`, `planning-with-files skill`, `requesting-code-review skill (two-reviewer gate)`, `Verification Before Completion skill (evidence before claims, always)`, `Task Plan Template`, `repo-map.py`, `planning-with-files skill (test-plan-dir.sh)`, `Orchestrator config and graph tests`, `ponytail-review skill`, `README.md`, `evals/README.md`, `json.sh`, `inherit-legacy-style skill`, `README.md (root)`, `Orchestrator package.json`, `ponytail skill`, `task-observer skill`, `Layout table`, `subagent-driven-development skill`, `brainstorming skill`, `settings.md`, `subagent-driven-development skill (sdd-workspace)`, `ponytail-audit skill`, `Pre-push review prompt (.githooks/review.md)`, `using-git-worktrees skill`, `Receiving Code Review Skill`, `Upstream sources table`, `executing-plans skill`, `test-ui-ux.sh (tests)`, `README.md (docs)`, `ponytail-debt skill`, `graphify integration (Graphify-Labs/graphify)`, `using-superpowers skill`, `benchmark-optimization-loop skill`, `planning-with-files skill (list-plans.sh)`, `terse skill`?**
  _High betweenness centrality (0.512) - this node is a cross-community bridge._
- **What connects `MSYS`, `PWF_OBSERVE_REMOTE`, `PWF_OBSERVE_ROOT` to the rest of the system?**
  _126 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `refresh-graph.py (merge and status)` be split into smaller, more focused modules?**
  _Cohesion score 0.06313497822931785 - nodes in this community are weakly interconnected._
- **Why does `ui-ux-pro-max upstream (Next Level Builder)` connect `UI/UX search data (CSV)` to `README.md (root)`, `ui-ux-pro-max skill`, `README.md (Projects: one workflow plugin for coding agents)`, `ui-ux-pro-max skill (reasoning_contract.py)`, `Task Plan Template`, `ui-ux-pro-max design system docs`, `test-ui-ux.sh (tests)`?**
  _High betweenness centrality (0.073) - this node is a cross-community bridge._
- **Should `Orchestrator (README.md)` be split into smaller, more focused modules?**
  _Cohesion score 0.057624113475177305 - nodes in this community are weakly interconnected._
- **Why does `AGENTS.md (Working on this repo)` connect `README.md (Projects: one workflow plugin for coding agents)` to `refresh-graph.py (merge and status)`, `sync-config.py`, `AGENTS.md (root)`, `test-drift.sh`, `AGENTS.md`, `2026-10-24-drift-prevention-design.md`, `Pre-push Claude Code review of unpushed commits (runs while tests run; a failing test stops it; skipped with no Claude Code, no login or nothing to compare)`, `Security Audit 2 Remediation Implementation Plan`, `repo-map.py`?**
  _High betweenness centrality (0.054) - this node is a cross-community bridge._
- **Should `writing-plans skill` be split into smaller, more focused modules?**
  _Cohesion score 0.058279370952821465 - nodes in this community are weakly interconnected._