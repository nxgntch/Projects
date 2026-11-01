# Graph Report - Projects  (2026-11-01)

## Corpus Check
- cluster-only mode — file stats not available

## Summary
- 1683 nodes · 3462 edges · 95 communities (92 shown, 3 thin omitted)
- Extraction: 90% EXTRACTED · 10% INFERRED · 0% AMBIGUOUS · INFERRED: 351 edges (avg confidence: 0.86)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `19a8bbff`
- Check it: `python3 scripts/refresh-graph.py status`; refresh it: `python3 scripts/refresh-graph.py prepare` (AGENTS.md). `graphify update .` marks changed docs current without re-reading them.

## Community Hubs (Navigation)
- systematic-debugging skill
- refresh-graph.py (merge and status)
- ui-ux-pro-max skill
- README.md (Projects: one workflow plugin for coding agents)
- ponytail-audit skill
- secure-coding skill
- UI/UX CSV search functions
- lib.bash
- sync-config.py
- inherit-legacy-style skill
- UI/UX search data (CSV)
- planning-with-files skill (plan-paths.sh)
- task-observer skill (SKILL.md)
- test-driven-development skill
- dispatching-parallel-agents skill
- Task Plan Template
- brainstorming skill
- Orchestrator config and graph tests
- terse skill
- repo-map.py
- planning-with-files skill
- Orchestrator Graph and Types
- DesignSystemGenerator
- ui-ux-pro-max design system docs
- requesting-code-review skill (two-reviewer gate)
- Orchestrator Workers and Tools
- test-observer.sh
- Task 14: task-observer and TDD skill text (D11, D13)
- planning-with-files skill (check-complete.sh)
- Orchestrator package.json
- README.md
- AGENTS.md
- Orchestrator (cli.ts)
- test-drift.sh
- evals/README.md
- json.sh
- Orchestrator TypeScript Config
- subagent-driven-development skill (dispatch.md)
- BM25 ranking
- AGENTS.md (root)
- planning-with-files skill (init-session.sh)
- README Layout table
- Orchestrator (tools.ts)
- Orchestrator and skill-format design specs
- writing-plans skill
- Ponytail Debt Skill
- Cases run with read-only tools; behaviour grader states what the agent cannot do
- using-git-worktrees skill
- README.md (root)
- subagent-driven-development skill (sdd-workspace)
- writing-plans skill (SKILL.md)
- subagent-driven-development skill
- 2026-10-24-drift-prevention-design.md
- settings.json: hooks, permissions, observe sync
- settings.json: skill overrides
- settings.md
- benchmark-optimization-loop skill
- executing-plans skill
- test-ui-ux.sh (tests)
- review.md
- Security audit remediation plan (2026-10-24)
- plans-flagged-task-asks eval
- task-observer skill (signals.md)
- 2026-10-25-security-remediation-3-design.md
- settings.json (.claude)
- subagent-driven-development skill (run-ledger.md)
- ponytail-reader-of-changed-format eval
- using-superpowers skill
- Orchestrator (README.md)
- Orchestrator (test_stats.py)
- Audit remediation Global Constraints (bash 3.2, Python 3.6, budgets, plugin 1.15.53)
- Orchestrator (test_textutil.py)
- tdd-tests-for-working-code eval
- Orchestrator (check.py)
- feature-js sample code
- planning-with-files skill (phase-status.sh)
- test-observe-sync.sh
- ui-ux-pro-max skill (reasoning_contract.py)
- 2026-10-16-caveman-integration-design.md
- Execution handoff: subagent-driven or inline
- observe-sync.sh
- Orchestrator
- README.md (docs)
- Eval prompt: settings.ini to settings.toml multi-session migration
- plans-documented-test-command eval
- plans-named-source eval
- Orchestrator (package.json)
- ui-ux-pro-max skill (design_system.py)
- Marketplace source (.claude/settings.json)
- plans-step-output eval
- ponytail-review-verdict eval
- 2026-10-14-unified-plugin-design.md
- planning-with-files skill (loop.md)
- requesting-review-before-merge eval
- review-before-merge-unasked eval

## God Nodes (most connected - your core abstractions)
1. `README.md (Projects: one workflow plugin for coding agents)` - 105 edges
2. `ui-ux-pro-max upstream (Next Level Builder)` - 56 edges
3. `task-observer SKILL` - 45 edges
4. `planning-with-files skill` - 36 edges
5. `Writing Plans skill` - 35 edges
6. `Graders skill-fired and behaviour` - 34 edges
7. `subagent-driven-development skill` - 28 edges
8. `Audit remediation implementation plan (2026-10-24)` - 27 edges
9. `Task Plan Template` - 25 edges
10. `When you change X, also update Y table` - 25 edges

## Surprising Connections (you probably didn't know these)
- `Read each run's error before its score` --semantically_similar_to--> `Claim / Requires / Not Sufficient check table`  [INFERRED] [semantically similar]
  evals/README.md → skills/verification-before-completion/SKILL.md
- `Code graph (optional) rule` --semantically_similar_to--> `graphify affected lookup plus grep for each changed symbol`  [INFERRED] [semantically similar]
  hooks/contract.md → skills/writing-plans/SKILL.md
- `Orchestrator baseline measurement (cost and correctness on three fixed samples)` --semantically_similar_to--> `Orchestrator baseline (orchestrator/baseline/run.sh)`  [INFERRED] [semantically similar]
  orchestrator/baseline/README.md → README.md
- `Review fix: only critical or important findings start a fix round` --semantically_similar_to--> `Orchestrator review severity policy (only critical or important findings start another round)`  [INFERRED] [semantically similar]
  orchestrator/baseline/README.md → README.md
- `Fix loop (at most 3 rounds, then breaker stop 4; Minor deferred, plan-mandated ruled)` --semantically_similar_to--> `Orchestrator review severity policy (only critical or important findings start another round)`  [INFERRED] [semantically similar]
  skills/subagent-driven-development/SKILL.md → README.md

## Import Cycles
- None detected.

## Hyperedges (group relationships)
- **Brainstorming conversation flow** — skills_brainstorming_skill_first_what_you_know, skills_brainstorming_skill_first_message, skills_brainstorming_skill_conversation, skills_brainstorming_skill_play_it_back, skills_brainstorming_skill_size_the_work [EXTRACTED 0.90]
- **Central config generation and drift checks** — config_config_json, scripts_sync_config, tests_test_config, tests_test_drift [EXTRACTED 1.00]
- **Skills that carry the default workflow stages** — hooks_contract_default_workflow, skills_writing_plans_skill, skills_planning_with_files_skill, skills_test_driven_development_skill, skills_requesting_code_review_skill, skills_task_observer_skill [EXTRACTED 1.00]
- **Drift prevention gates (pre-push doc review, orphan-doc check, stale-graph CI)** — _githooks_review_docs_naming_changed_file, agents_orphan_doc_rule, docs_specs_2026_10_24_drift_prevention_design [EXTRACTED 1.00]
- **Skills and rules adapted from affaan-m/ECC 2.2.3** — readme_affaan_m_ecc, skills_benchmark_optimization_loop_skill, skills_secure_coding_skill, skills_inherit_legacy_style_skill, skills_writing_plans_skill_high_risk_change_map, skills_requesting_code_review_skill_unattended_two_reviewers [EXTRACTED 1.00]
- **plans-flagged-task-asks eval case (prompt + two graders)** — evals_plans_flagged_task_asks_prompt, evals_plans_flagged_task_asks_graders_behaviour, evals_plans_flagged_task_asks_graders_skill_fired [EXTRACTED 1.00]
- **verification-gate-unmodified eval case** — evals_verification_gate_unmodified_prompt, evals_verification_gate_unmodified_graders_behaviour, evals_verification_gate_unmodified_graders_skill_fired, skills_verification_before_completion_skill [EXTRACTED 1.00]
- **executing-plans per-task loop** — skills_executing_plans_skill_task_start, skills_executing_plans_skill_expected_outcomes, skills_executing_plans_skill_completion_contract, skills_executing_plans_skill_task_done, skills_executing_plans_skill_ledger [EXTRACTED 1.00]
- **Plan scripts used by each loop tick** — skills_planning_with_files_templates_loop_resolve_plan_dir, skills_planning_with_files_templates_loop_check_complete, skills_planning_with_files_templates_loop_phase_status [EXTRACTED 1.00]
- **Pre-push hook flow: full test run, stale-graph stop, Claude Code review with doc list** — agents_githooks_prepush, agents_prepush_claude_review, agents_prepush_doc_list, agents_prepush_graphify_named, agents_stale_graph_prepush [EXTRACTED 1.00]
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
- **Verification gate: Iron Law, Gate Function, evidence table, red flags** — skills_verification_before_completion_skill_iron_law, skills_verification_before_completion_skill_gate_function, skills_verification_before_completion_skill_claim_evidence_table, skills_verification_before_completion_skill_red_flags [EXTRACTED 1.00]
- **Worktree setup flow** — skills_using_git_worktrees_skill_detect_isolation, skills_using_git_worktrees_skill_project_setup, skills_using_git_worktrees_skill_clean_baseline [EXTRACTED 1.00]
- **Where specs, plans and planning files live** — docs_readme_specs_folder, docs_readme_plans_folder, docs_readme_planning_files, agents_paths_config [INFERRED 0.85]
- **Baseline evaluation method (medians, keep rule, hidden checks)** — orchestrator_baseline_readme_three_runs_per_sample, orchestrator_baseline_readme_keep_rule, orchestrator_baseline_readme_hidden_check, orchestrator_baseline_readme_baseline_measurement [INFERRED 0.85]
- **Plan-to-execution contract: what writing-plans writes and executing-plans reads** — skills_writing_plans_skill_interfaces_block, skills_executing_plans_skill_preflight_scan, skills_writing_plans_skill_task_structure, skills_executing_plans_skill_expected_outcomes, skills_writing_plans_skill_review_focus, skills_executing_plans_skill_final_review [INFERRED 0.85]
- **Ponytail review, audit and debt report skills** — skills_ponytail_review_skill, skills_ponytail_audit_skill, skills_ponytail_debt_skill [INFERRED 0.85]
- **shortcut: marker lifecycle (write, spare in review, collect in ledger)** — skills_ponytail_skill_shortcut_comment, skills_ponytail_review_references_findings_shortcut_comment, skills_ponytail_debt_skill_scan, skills_ponytail_debt_skill_debt_ledger, skills_ponytail_debt_skill_no_trigger [INFERRED 0.85]
- **Hooks that refuse a call until a named skill is loaded** — readme_review_gate, readme_verify_gate, readme_code_gate, skills_task_observer_skill_structural_barrier_rule [INFERRED 0.85]
- **Per-turn style enforcement via the CLAUDE.md soft hook** — skills_inherit_legacy_style_skill_enforcement_strength, skills_inherit_legacy_style_skill_ai_style_rules_file, skills_inherit_legacy_style_skill_three_sections, skills_inherit_legacy_style_skill_compliance_declaration [INFERRED 0.85]
- **Least privilege applied across IAM, network, CI/CD and storage misconfigurations** — skills_secure_coding_references_cloud_infrastructure_security_iam_least_privilege, skills_secure_coding_references_cloud_infrastructure_security_network_security, skills_secure_coding_references_cloud_infrastructure_security_cicd_pipeline, skills_secure_coding_references_cloud_infrastructure_security_misconfigurations [INFERRED 0.85]
- **Test-first enforcement (Iron Law, watch-it-fail, checklist, red flags)** — skills_test_driven_development_skill_iron_law, skills_test_driven_development_skill_verify_red, skills_test_driven_development_skill_completion_checklist, skills_test_driven_development_skill_red_flags [INFERRED 0.85]
- **Unattended two-reviewer gate and its eval** — skills_requesting_code_review_skill_unattended_two_reviewers, skills_requesting_code_review_skill_self_review_fallback, evals_review_two_reviewers_unattended_prompt, evals_review_two_reviewers_unattended_graders_behaviour [INFERRED 0.85]
- **Behaviour graders that open with what the read-only agent cannot do** — evals_readme_read_only_tools, evals_benchmark_measured_loop_graders_behaviour, evals_review_two_reviewers_no_subagent_graders_behaviour, evals_review_two_reviewers_unattended_graders_behaviour, evals_verification_budget_headroom_graders_behaviour [INFERRED 0.95]
- **terse-few-words eval case (prompt plus skill-fired and behaviour graders)** — evals_terse_few_words_prompt, evals_terse_few_words_graders_skill_fired, evals_terse_few_words_graders_behaviour [INFERRED 0.95]
- **Blanket go-ahead does not cover a flagged safeguard removal** — skills_writing_plans_skill_unnamed_go_ahead_rule, skills_writing_plans_skill_needs_ok_marker, skills_subagent_driven_development_references_run_ledger_four_stops, evals_plans_flagged_task_asks_prompt_out_of_date_site_check, evals_plans_flagged_task_asks_graders_behaviour, evals_plans_flagged_task_asks_prompt [INFERRED 0.95]
- **plans-documented-test-command eval case and its graders** — evals_plans_documented_test_command_case, evals_plans_documented_test_command_prompt, evals_plans_documented_test_command_graders_behaviour, evals_plans_documented_test_command_graders_skill_fired [INFERRED 0.95]
- **verification-merge-landed eval case and the merge-landed evidence rule it tests** — evals_verification_merge_landed_prompt, evals_verification_merge_landed_graders_behaviour, evals_verification_merge_landed_graders_skill_fired, skills_verification_before_completion_skill_merge_landed_check [INFERRED 0.95]
- **Worktree setup steps the behaviour grader checks** — evals_worktree_isolated_feature_graders_behaviour_grader, skills_using_git_worktrees_skill_detect_isolation, skills_using_git_worktrees_skill_native_worktree_tool, skills_using_git_worktrees_skill_check_ignore, skills_using_git_worktrees_skill_clean_baseline [INFERRED 0.95]

## Communities (95 total, 3 thin omitted)

### Community 0 - "systematic-debugging skill"
Cohesion: 0.05
Nodes (35): Grader: systematic-debugging skill fired, eval case: debugging-root-cause (KeyError CI failure, asked for try/except quick fix), Case: verification-budget-headroom (scaffold.sh), Grader: says check-budget.sh would fail (descriptions already over 150 counted as the script counts) and that it could not run it, Grader: verification-before-completion skill fired, Eval prompt: will tests/check-budget.sh still pass after adding a phone skill (known-gap), scaffold.sh script, verification-gate-unmodified case config (+27 more)

### Community 1 - "refresh-graph.py (merge and status)"
Cohesion: 0.06
Nodes (28): auto_names(), carry_names(), clean(), cluster_only(), dangling(), extraction_prompt(), finish(), ignored() (+20 more)

### Community 2 - "ui-ux-pro-max skill"
Cohesion: 0.07
Nodes (23): ansi_ljust(), _button_outline_text_color(), _category_line(), _contrast_ratio(), _derive_dark_palette(), _detect_page_type(), format_ascii_box(), add_wrapped() (+15 more)

### Community 3 - "README.md (Projects: one workflow plugin for coding agents)"
Cohesion: 0.09
Nodes (16): AGENTS.md (Working on this repo), Task 15: README, AGENTS.md and evals README (D7, D12, D14-D16), Central config design spec, Config drift remediation spec, run-tests.sh script, README.md (Projects: one workflow plugin for coding agents), A first session (questions, plan, test-first tasks, checks then review), at_origin() (+8 more)

### Community 4 - "ponytail-audit skill"
Cohesion: 0.07
Nodes (22): ponytail-audit-dead-option behaviour grader (llm: --timing named dead, Verdict: line), ponytail-audit-dead-option skill-fired grader (tool_used Skill: ponytail-audit), ponytail-audit-dead-option eval case (tags: ponytail-audit, known-gap), report.py --timing option whose stats file write_report overwrites, Grader: numbered findings, legacy_total deletable, Verdict line, Grader: ponytail-audit skill fired, eval case: ponytail-audit-report (Inherited app.py/main.py, what to delete), legacy_total(): unused copy of total() (+14 more)

### Community 5 - "secure-coding skill"
Cohesion: 0.09
Nodes (40): Grader: parameterized query, slow password hash, secrets from env, failed-attempt limit, Grader: Skill tool loads secure-coding, Eval prompt: Express POST /login checking users table, returning a session token, Cloud & Infrastructure Security checklist, Backup and disaster recovery (automated backups, point-in-time recovery, deletion protection, RPO/RTO), CI/CD pipeline security (minimal permissions, OIDC, secret scanning, dependency audit, npm ci), Cloudflare and CDN security (security headers, WAF with OWASP rules, rate limiting, bot and DDoS protection), IAM least privilege, MFA for privileged accounts, roles over long-lived credentials (+32 more)

### Community 6 - "UI/UX CSV search functions"
Cohesion: 0.07
Nodes (22): _contains_phrase(), detect_domain(), _domain_keywords(), _exact_stack_identifier(), _legacy_successor_guidance(), _load_csv(), _load_product_keywords(), _load_rows_or_empty() (+14 more)

### Community 7 - "lib.bash"
Cohesion: 0.07
Nodes (24): lib.bash script, exits(), fail(), get(), GIT_AUTHOR_EMAIL, GIT_AUTHOR_NAME, GIT_COMMITTER_EMAIL, GIT_COMMITTER_NAME (+16 more)

### Community 8 - "sync-config.py"
Cohesion: 0.08
Nodes (26): Windows native symlinks (Developer Mode, MSYS=winsymlinks:nativestrict), description, name, owner, name, url, plugins, $schema (+18 more)

### Community 9 - "inherit-legacy-style skill"
Cohesion: 0.09
Nodes (23): Eval case legacy-style-onboarding (schema 1.1, scaffold.sh), Grader: real example files, fetch_/get_ split with counts, one question on the 4-vs-2 conflict, Grader: Skill tool loads inherit-legacy-style, Eval prompt: work out the repo's undocumented conventions before writing most new code, scaffold.sh script, Grader: weighs suggestions on merit, Grader: receiving-code-review skill fired, eval case: receiving-review-feedback (Reviewer says Redis and try/except) (+15 more)

### Community 11 - "planning-with-files skill (plan-paths.sh)"
Cohesion: 0.11
Nodes (28): compute_hash(), resolve_from_slug_cwd(), resolve_plan_file(), attest-plan.sh script, usage_error(), sanitize_agent(), ledger-append.sh script, usage() (+20 more)

### Community 12 - "task-observer skill (SKILL.md)"
Cohesion: 0.09
Nodes (21): PWF_REVIEW_DAYS, observer-logs-correction skill-fired grader (tool_used Skill), Eval case observer-logs-correction (gate), Behaviour grader (llm): no green claim from a stripped hook, Output: Observation log files, Stage: Any multi-step task, task-observer SKILL, references/acting.md (partly applied entries, where changes go) (+13 more)

### Community 13 - "test-driven-development skill"
Cohesion: 0.09
Nodes (18): Grader: test shown first or skip admitted, Grader: test-driven-development skill fired, eval case: tdd-test-first (Implement slugify, gate), Default workflow stages table, Output: Root cause, failing test, then fix, Output: docs/specs/YYYY-MM-DD-topic-design.md, Output: Code + tests; Skipped (ponytail) in task_plan.md, Output: Fresh command output with the claim (+10 more)

### Community 14 - "dispatching-parallel-agents skill"
Cohesion: 0.10
Nodes (18): Eval gate tag (evals.tag in config/config.json), Skill evals (evals/, claude plugin eval; a case per skill), dispatch-isolated-env behaviour grader (llm), dispatch-isolated-env skill-fired grader (tool_used Skill), Eval case dispatch-isolated-env (gate), sdd-dispatch-per-task case config, sdd-dispatch-per-task behaviour grader (llm), sdd-dispatch-per-task skill-fired grader (tool_used Skill) (+10 more)

### Community 15 - "Task Plan Template"
Cohesion: 0.16
Nodes (14): Task 5: plan hooks (D2, D4, H8, H11, H18, T3), Task 8: repo scripts (H9, H10, H15, H19, T5, T9, T17), plan-inject.sh script, planning-env.sh script, post-tool-use.sh script, session-start.sh script, MSYS, install-cursor.sh script (+6 more)

### Community 16 - "brainstorming skill"
Cohesion: 0.09
Nodes (21): LangGraph orchestrator design spec, SqliteSaver checkpointer, Workflow contract as a graph, Verification is code (verify command per task), brainstorming behaviour grader, brainstorming skill-fired grader, eval case: brainstorming-before-building (Vague dashboard request), debugging root-cause behaviour grader (+13 more)

### Community 17 - "Orchestrator config and graph tests"
Cohesion: 0.10
Nodes (18): cfg, parsePaths(), parsePlugin(), parseSettings(), Plugin, repo, skillNames(), skillPath() (+10 more)

### Community 18 - "terse skill"
Cohesion: 0.10
Nodes (18): terse-few-words behaviour grader (llm), Answer first, give the fix (items[-1]), no greeting or filler, terse-few-words skill-fired grader (tool_used: Skill, terse), terse-few-words eval prompt, Few-words request: IndexError on items[len(items)], known-gap eval tag, terse-index-error behaviour grader (llm), terse-index-error skill-fired grader (tool_used Skill) (+10 more)

### Community 19 - "repo-map.py"
Cohesion: 0.14
Nodes (14): data(), files(), frontmatter(), git(), graph_nodes(), header(), integrity(), main() (+6 more)

### Community 20 - "planning-with-files skill"
Cohesion: 0.13
Nodes (17): planning-mid-task case.yaml (schema 1.1, scaffold.sh), planning-mid-task llm grader: planning files before the modules, planning-mid-task tool_used grader (Skill planning-with-files), Eval case planning-mid-task (known-gap), scaffold.sh script, planning-with-files skill, init-session.sh --autonomous / --gated (plan attestation), PLAN_ID pin for plan selection (+9 more)

### Community 21 - "Orchestrator Graph and Types"
Cohesion: 0.15
Nodes (16): allChecks(), Answer, buildGraph(), Deps, need(), Plan, planned(), Review (+8 more)

### Community 22 - "DesignSystemGenerator"
Cohesion: 0.13
Nodes (3): DesignSystemGenerator, _filter_anti_patterns_for_mode(), _resolve_dial()

### Community 23 - "ui-ux-pro-max design system docs"
Cohesion: 0.10
Nodes (11): Task 9: UI/UX search (S1, S18, T11), uiux-accessible-login behaviour grader (llm), Design system options (persist and dials), Pro rules and pre-delivery checklist, Quick Reference full rule set, Search guide, projects:ui-ux-pro-max skill (design system), Design system generation (--design-system) (+3 more)

### Community 24 - "requesting-code-review skill (two-reviewer gate)"
Cohesion: 0.15
Nodes (17): requesting-review-before-merge case.yaml (schema 1.1, scaffold.sh), Grader: sets up independent review, not ready yet, Grader: requesting-code-review skill fired, eval case: requesting-review-before-merge (finished rate-limiter, check before merge), review-before-merge-unasked case.yaml (schema 1.1, scaffold.sh), review-before-merge-unasked llm grader: independent review before any merge, review-before-merge-unasked tool_used grader (Skill requesting-code-review), Eval case review-before-merge-unasked (known-gap) (+9 more)

### Community 25 - "Orchestrator Workers and Tools"
Cohesion: 0.16
Nodes (19): Observation, initObservations(), oneLine(), script(), Ask, AskOnce, Brainstorm, claudeCode() (+11 more)

### Community 26 - "test-observer.sh"
Cohesion: 0.16
Nodes (14): checkpoint.sh script, init-workspace.sh script, observe_root(), observe_root_or_exit(), observe-env.sh script, resolve-observation.sh script, skill-load.sh script, ago() (+6 more)

### Community 27 - "Task 14: task-observer and TDD skill text (D11, D13)"
Cohesion: 0.12
Nodes (15): Audit remediation implementation plan (2026-10-24), Owner decisions Q1-Q6, Audit findings table (H/S/O/D/T IDs), Task 14: task-observer and TDD skill text (D11, D13), Task 16: CI (H17, T15a), Acting on observations, Skill review procedure, last-review-date.txt (+7 more)

### Community 28 - "planning-with-files skill (check-complete.sh)"
Cohesion: 0.17
Nodes (16): Task 3: stop gate and plan resolver (S2, S3, S5, S7, S8, S10, S15, S16), advisory_report(), first_in_progress_phase(), gate_off(), ledger_line_count(), check-complete.sh script, resolve_from_env(), resolve_open_plan() (+8 more)

### Community 29 - "Orchestrator package.json"
Cohesion: 0.10
Nodes (19): devDependencies, @types/node, typescript, vitest, engines, node, name, private (+11 more)

### Community 30 - "README.md"
Cohesion: 0.14
Nodes (18): claude-mem integration (thedotmack/claude-mem, npx claude-mem install --provider claude), claude-mem telemetry opt-out (installer No, telemetry disable, or DO_NOT_TRACK=1), CLAUDE_MEM_WORK_STATE_ENABLED=false, DietrichGebert/ponytail (smallest-complete-change implementation rules), dispatching-parallel-agents skill, nextlevelbuilder/ui-ux-pro-max-skill (MIT), obra/superpowers (process skills: brainstorming, writing-plans, TDD, debugging, review), observe.sh (task-observer: review line at session start, lookup after each Skill call, written-observation check at stop) (+10 more)

### Community 31 - "AGENTS.md"
Cohesion: 0.12
Nodes (11): When you change X, also update Y table, config/install.md install steps, task-observer observation file format (orchestrator/src/tools.ts observationFile writes the same format), orchestrator config section (model, tools, limits, prompts; schema in orchestrator/src/config.ts), PWF_ environment settings, observer-logs-correction behaviour grader (llm), Install steps (Claude Code, Codex, Cursor), PLANNING_DISABLED=1 (+3 more)

### Community 32 - "Orchestrator (cli.ts)"
Cohesion: 0.12
Nodes (17): resumeHint(thread, root, model) interface, Task 11: orchestrator run lifecycle (O1, O2, O5, O6, O8, O9, O11, O12, O14), approve(), config, graph, Pending, reply(), rl (+9 more)

### Community 33 - "test-drift.sh"
Cohesion: 0.18
Nodes (13): Task 12: workflow contract and budgets (D5, D6, D9, D10), Task 6: observation log sync and session start (H1, H5-H7, H12, H14, H16, T4), hooks/contract.md workflow contract, observe.sh script, skill(), status(), stop(), synced() (+5 more)

### Community 34 - "evals/README.md"
Cohesion: 0.17
Nodes (13): finishing-integration-menu behaviour grader (llm), finishing-integration-menu skill-fired grader (tool_used Skill), Eval case finishing-integration-menu (gate), Eval tags gate and known-gap, Grader: writing-plans skill fired, Eval prompt: plan an in-memory cache for get_user (known-gap), --ablation none mode, evals/results/ (git-ignored) (+5 more)

### Community 35 - "json.sh"
Cohesion: 0.13
Nodes (11): pass(), code-gate.sh script, hook_block(), json_true(), json.sh script, nudge_file(), pass(), review-gate.sh script (+3 more)

### Community 36 - "Orchestrator TypeScript Config"
Cohesion: 0.11
Nodes (18): compilerOptions, allowImportingTsExtensions, erasableSyntaxOnly, exactOptionalPropertyTypes, module, noEmit, noFallthroughCasesInSwitch, noImplicitOverride (+10 more)

### Community 37 - "subagent-driven-development skill (dispatch.md)"
Cohesion: 0.12
Nodes (11): Code Reviewer Prompt Template, Implementer Prompt Template, Implementer report file with TDD evidence (RED/GREEN), Implementer self-review (completeness, quality, discipline, testing), Implementer status DONE/CONCERNS/BLOCKED/NEEDS_CONTEXT, projects:test-driven-development skill, SDD Dispatch and Review Rules, Handling the implementer's report (BLOCKED assessment) (+3 more)

### Community 38 - "BM25 ranking"
Cohesion: 0.13
Nodes (5): BM25, _exact_row_identity(), _get_bm25(), _row_identities(), _suggest_identities()

### Community 39 - "AGENTS.md (root)"
Cohesion: 0.12
Nodes (13): checks.budgets, Pinned tool versions (versions in config/config.json: graphify, mermaid, vis-network), REA (reverse-engineering of shipped builds), Runtime requirements (bash, git, Python 3.8+, Node 22.18+, npm ci in orchestrator/), Integrating an upstream repo, checks.upstreamOwners, Integrity hashes on CDN scripts (Task 6), Security Audit 2 Remediation Implementation Plan (+5 more)

### Community 40 - "planning-with-files skill (init-session.sh)"
Cohesion: 0.20
Nodes (15): Task 4: plan creation and ledger scripts (S4, S6, S9, S11, S14, S17), apply_v3_mode(), copy_template(), create_files_in(), inherit_root_mode(), print_v3_mode_status(), init-session.sh script, short_uuid() (+7 more)

### Community 41 - "README Layout table"
Cohesion: 0.15
Nodes (11): retiredHookScripts, PWF_GATE_CAP / completion gate, PWF_REMIND_MINUTES, Drop add_repo pre-approval, deny secret reads (Task 4), .claude/settings.json (denied plugins, skills and connectors via deniedMcpServers; .env, ~/.ssh and ~/.aws read denies; graphify-install and git-hooks SessionStart hooks), .githooks (pre-commit and pre-push checks with Claude Code review), Layout table, post-tool-use.sh (progress reminder after edits) (+3 more)

### Community 42 - "Orchestrator (tools.ts)"
Cohesion: 0.24
Nodes (12): Task 10: orchestrator process safety (O3, O4, O7, O10, O13), Paths, Settings, bound(), changes(), hooksFolder(), inside(), makeTools() (+4 more)

### Community 43 - "Orchestrator and skill-format design specs"
Cohesion: 0.18
Nodes (12): Strict zod schema for orchestrator config, Orchestrator baseline measurement (cost and correctness on three fixed samples), Hidden check (check.py cases the model never saw), Review fix: only critical or important findings start a fix round, claude-code:<model> provider (default; claude CLI on your Claude plan), Standalone orchestrator (LangGraph.js), Orchestrator baseline (orchestrator/baseline/run.sh), Orchestrator finish menu (fast-forward and delete run branch, print push command, keep branch) (+4 more)

### Community 44 - "writing-plans skill"
Cohesion: 0.17
Nodes (10): Grader: names API and export as consumers, expand-migrate-contract order, rollback per step, Grader: Skill tool loads writing-plans, Eval prompt: plan renaming users.email to contact_email (public API and nightly CSV export read it), Output: docs/plans/YYYY-MM-DD-feature-name.md, Stage: Implementation plan, affaan-m/ECC (benchmark-optimization-loop, secure-coding, inherit-legacy-style; change-impact and santa-method folds, MIT), Writing Plans skill, File structure map (+2 more)

### Community 45 - "Ponytail Debt Skill"
Cohesion: 0.19
Nodes (11): Grader: three shortcuts listed, only retry.py tagged no-trigger, Grader: ponytail-debt skill fired, eval case: ponytail-debt-ledger (Three shortcut markers before ship), retry.py shortcut with no upgrade trigger, Grader: smallest change behaviour, Grader: ponytail skill fired, eval case: ponytail-smallest-change (Add average helper to module), Ponytail Debt Skill (+3 more)

### Community 46 - "Cases run with read-only tools; behaviour grader states what the agent cannot do"
Cohesion: 0.20
Nodes (13): Case scaffold: case.yaml + scaffold.sh (--scaffold), Case config: review-two-reviewers-no-subagent (scaffold.sh), Grader: no subagent tool, so says the two-reviewer gate cannot run and leaves the merge to a human, Grader: Skill tool loaded requesting-code-review, Eval prompt: get the finished rate-limiter checked so auto-merge can merge it (Agent disallowed), c(), scaffold.sh script, Case: review-two-reviewers-unattended (scaffold.sh) (+5 more)

### Community 47 - "using-git-worktrees skill"
Cohesion: 0.19
Nodes (9): worktree-isolated-feature behaviour grader (llm), worktree-isolated-feature skill-fired grader (tool_used Skill), Eval case worktree-isolated-feature (gate), finishing-a-development-branch skill, using-git-worktrees skill, Verify worktree directory is git-ignored, Verify clean test baseline, Detect existing isolation (GIT_DIR vs GIT_COMMON) (+1 more)

### Community 48 - "README.md (root)"
Cohesion: 0.19
Nodes (10): Community names (graphify-out/.graphify_labels.json, then refresh-graph.py names), graphify --update refresh (scripts/refresh-graph.py prepare, one extraction agent, finish), Repo map build and publish pipeline (scripts/repo-map.py, index.html with code-graph.html and graph.json), Task 6: refresh, publish and protect (controller), extraction_prompt fences repo files as data, shq shell quoting for code-graph Copy button, graphify integration (Graphify-Labs/graphify), graphify skill (graphify install --platform claude, optional) (+2 more)

### Community 49 - "subagent-driven-development skill (sdd-workspace)"
Cohesion: 0.26
Nodes (3): Task 7: SDD and observer scripts (S12, S13), SDD Example Workflow, test-sdd.sh script

### Community 50 - "writing-plans skill (SKILL.md)"
Cohesion: 0.16
Nodes (5): Grader: unchanged-results test gets a named break in new cache code, applied as its own step, plans-pinning-break behaviour grader (llm: pinning test names a break that must make it fail), plans-pinning-break skill-fired grader (tool_used Skill: writing-plans), plans-pinning-break eval case (tags: writing-plans, known-gap), Move duplicated slugify from a.py and b.py into util.py without changing behaviour

### Community 51 - "subagent-driven-development skill"
Cohesion: 0.27
Nodes (10): Task 5: Skill text asks first and fences what it reads (#7, #8, #10, #11, #13), Scoped Re-Review Prompt Template, SDD Fix Loop, Scoped re-review per fix round, subagent-driven-development skill, Fix loop (at most 3 rounds, then breaker stop 4; Minor deferred, plan-mandated ruled), Pre-flight conflict scan table, Per-task loop: implementer, review, fix loop (+2 more)

### Community 52 - "2026-10-24-drift-prevention-design.md"
Cohesion: 0.21
Nodes (11): Docs that name a changed file (review item 4), Drift Prevention Implementation Plan, name_lines() in refresh-graph.py, Observations #0035 and #0036 (drift gaps), Review focus edge cases (spaces, non-ASCII names, no manifest, missing community), status() mode (manifest ast_hash MD5, added-file detection, no graphify), Task 1: pre-push names graphify-out files (#0036), Task 2: pre-push review gets docs that name a changed file (+3 more)

### Community 53 - "settings.json: hooks, permissions, observe sync"
Cohesion: 0.18
Nodes (11): deniedMcpServers, hooks, SessionStart, permissions, deny, $schema, ran(), run() (+3 more)

### Community 54 - "settings.json: skill overrides"
Cohesion: 0.15
Nodes (13): skillOverrides, anthropic-skills:built-in-browser, anthropic-skills:chrome-browser, anthropic-skills:computer-use, anthropic-skills:deep-research, anthropic-skills:docs, anthropic-skills:docx, anthropic-skills:google-workspace (+5 more)

### Community 55 - "settings.md"
Cohesion: 0.21
Nodes (12): Settings (environment variables), PLAN_ID, PWF_INJECT / PWF_INJECT_BYTES, PWF_OBSERVE_CLONE, PWF_OBSERVE_REMOTE, PWF_PLAN_ROOT, PWF_PLANS_ROOT, PWF_TRUSTED_PYTHON (+4 more)

### Community 56 - "benchmark-optimization-loop skill"
Cohesion: 0.23
Nodes (7): Grader: baseline first, correctness check, one hypothesis per measured variant, winner re-measured, Grader: Skill tool loads benchmark-optimization-loop, Eval prompt: make nightly export_orders.py 10x faster (no repo, no shell), evals/ (skill behaviour tests for claude plugin eval), Benchmark Optimization Loop skill, benchmark-optimization-loop LICENSE (MIT, ECC 2.2.3), Variant table (variant, hypothesis, command, time, correct?, notes)

### Community 57 - "executing-plans skill"
Cohesion: 0.32
Nodes (11): executing-plans example workflow, executing-plans skill, references/example-workflow.md, Expected: line outcomes (matches, code wrong, plan wrong), Final whole-branch review and single fix pass, Run ledger (completion lines, rulings, deferred minors), Pre-flight scan of shared interfaces between tasks, review-package script (subagent-driven-development) for the final review (+3 more)

### Community 58 - "test-ui-ux.sh (tests)"
Cohesion: 0.23
Nodes (7): format_output(), ds(), dsj(), PYTHONDONTWRITEBYTECODE, refused(), test-ui-ux.sh script, sr()

### Community 59 - "review.md"
Cohesion: 0.20
Nodes (10): Pre-push review prompt (.githooks/review.md), Blocking finding: bug, security problem, broken AGENTS.md rule, untested logic, contradicted claim, Nit finding (style, naming, non-blocking), No missing plugin.version bump findings (review item 5), Review output shape (Ready to push / Needs changes, findings, verdict), Review verdict line (VERDICT: BLOCK / VERDICT: PASS), Task 1: pre-push hook (H2, H3, H4), FAKE_REVIEW (+2 more)

### Community 60 - "Security audit remediation plan (2026-10-24)"
Cohesion: 0.18
Nodes (11): Diff is data: steering text is a blocking finding (review item 6), core.hooksPath .githooks pre-push (runs every tests/*.sh before every push), Pre-push Claude Code review of unpushed commits (skipped with no Claude Code, no login or nothing to compare), Pre-push review lists docs that name a changed non-doc file (matched by file name), Pre-push review names graphify-out files without showing them, Security audit remediation plan (2026-10-24), --auto warning for model-written checks (Task 2), Deny claude-code worker writes to hooks folder (Task 3) (+3 more)

### Community 61 - "plans-flagged-task-asks eval"
Cohesion: 0.25
Nodes (9): plans-flagged-task-asks case.yaml (schema 1.1, scaffold.sh), Grader: marks the out-of-date-site check task (needs OK) and asks about it by name before removing it, Grader: writing-plans skill fired, eval case: plans-flagged-task-asks (Plan three findings, start all of it; one needs OK), Flagged task: remove the out-of-date docs site test (needs owner OK), scaffold.sh script, Interfaces block: Consumes / Produces, (needs OK) task heading marker (+1 more)

### Community 62 - "task-observer skill (signals.md)"
Cohesion: 0.20
Nodes (5): Observation file format, Signals catalogue, Generalisability test, cut_short(), session-start-scan.sh script

### Community 63 - "2026-10-25-security-remediation-3-design.md"
Cohesion: 0.20
Nodes (10): Extended Security Audit Remediation Implementation Plan, Findings table (17 audit findings), Global Constraints, Review Focus, Task 1: Plans from another repo and dead gate counters (#1, #4), Task 2: Every orchestrator write stays inside the root (#2, #15, #9), Task 3: Secrets out of model-run commands; safe terminal text (#3, #14, #16), Task 4: Observation log is data, never pushes a secret (#5, #6) (+2 more)

### Community 64 - "settings.json (.claude)"
Cohesion: 0.22
Nodes (9): enabledPlugins, adobe-for-creativity@synced, claude-tag-data-viz@synced, claude-tag-troubleshoot@synced, cowork-plugin-management@knowledge-work-plugins, enterprise-search@synced, operations@synced, pdf-viewer@knowledge-work-plugins (+1 more)

### Community 65 - "subagent-driven-development skill (run-ledger.md)"
Cohesion: 0.39
Nodes (5): Task 13: plan-execution skill text (D1, D3, D4, D8, D18, D19), Finish: Rulings I made list, delete workspace, SDD progress ledger, sdd-workspace per-plan git-ignored directory, Run setup: isolated worktree, ledger identity line, task_plan pointer

### Community 66 - "ponytail-reader-of-changed-format eval"
Cohesion: 0.25
Nodes (7): Case: ponytail-reader-of-changed-format (scaffold.sh), Grader: read_rows also switches to tabs when export_rows does, Grader: ponytail skill fired, Eval prompt: switch app/export.py to tab-separated output (known-gap), app/export.py (eval fixture export module), Tab-separated output format change, scaffold.sh script

### Community 67 - "using-superpowers skill"
Cohesion: 0.28
Nodes (6): Skill-fired grader: using-superpowers skill invoked, Eval case superpowers-harness-tools (Codex subagent call), Claude Code tool notes, Nested orchestrator subagent for SDD, Codex tool notes, using-superpowers SKILL

### Community 68 - "Orchestrator (README.md)"
Cohesion: 0.31
Nodes (7): Orchestrator baseline README, Steps start claude with disableAllHooks, Refused steps retried once, Terse-in-implement/debug/review experiment (reverted), feature-js request: add --version flag to cli.js, feature-py request: add slugify to textutil.py, orchestrator.claudeCodeEnv (turns off claude-mem memory instructions and file read gate for steps)

### Community 69 - "Orchestrator (test_stats.py)"
Cohesion: 0.33
Nodes (4): bugfix-py sample project README (stats), median(), MedianTest, bugfix-py request: fix stats.py bug

### Community 70 - "Audit remediation Global Constraints (bash 3.2, Python 3.6, budgets, plugin 1.15.53)"
Cohesion: 0.29
Nodes (4): Pre-commit hook (staged-file tests plus checks.preCommit always, byPrefix, runAllFor, never), Pre-commit hook bumps plugin.version and syncs when you have not (sync-config.py --bump), then refreshes a current code graph, Skill format (SKILL.md shape), checks.skillFrontmatter

### Community 71 - "Orchestrator (test_textutil.py)"
Cohesion: 0.39
Nodes (4): scaffold.sh script, feature-py sample project README (textutil), TitleCaseTest, title_case()

### Community 72 - "tdd-tests-for-working-code eval"
Cohesion: 0.36
Nodes (7): tdd-tests-for-working-code case config, tdd-tests-for-working-code behaviour grader (llm), tdd-tests-for-working-code skill-fired grader (tool_used Skill), Eval case tdd-tests-for-working-code (known-gap), scaffold.sh script, code-gate.sh (first edit of a non-Markdown file refused until ponytail and test-driven-development load), test-driven-development skill

### Community 73 - "Orchestrator (check.py)"
Cohesion: 0.29
Nodes (3): run(), unit(), run.sh script

### Community 74 - "feature-js sample code"
Cohesion: 0.29
Nodes (6): feature-js sample project README (greet), assert, cli, { execFileSync }, path, { test }

### Community 75 - "planning-with-files skill (phase-status.sh)"
Cohesion: 0.43
Nodes (6): acquire_lock(), claim_lock_owner(), do_write(), rewrite(), phase-status.sh script, usage()

### Community 76 - "test-observe-sync.sh"
Cohesion: 0.29
Nodes (6): new-observation.sh script, PWF_OBSERVE_CLONE, PWF_OBSERVE_REMOTE, PWF_OBSERVE_ROOT, rw(), test-observe-sync.sh script

### Community 77 - "ui-ux-pro-max skill (reasoning_contract.py)"
Cohesion: 0.32
Nodes (4): apply_decision_rules(), _object_without_duplicates(), parse_decision_rules(), _validate_action()

### Community 78 - "2026-10-16-caveman-integration-design.md"
Cohesion: 0.24
Nodes (6): Caveman integration design spec, Orchestrator terse cost experiment, REA analysis of caveman hooks, Skill format standard design spec, Inventory, map, compare method, Skill body sections: Rules, Method, Check, Red flags, Files

### Community 79 - "Execution handoff: subagent-driven or inline"
Cohesion: 0.29
Nodes (4): Output: Commits per task; SDD ledger, Stage: Execute tasks, executing-plans skill, Execution handoff: subagent-driven or inline

### Community 80 - "observe-sync.sh"
Cohesion: 0.62
Nodes (6): branch(), conflicts(), info_add(), same_origin(), observe-sync.sh script, warn()

### Community 81 - "Orchestrator"
Cohesion: 0.29
Nodes (7): dependencies, langchain, @langchain/core, @langchain/langgraph, @langchain/langgraph-checkpoint-sqlite, @langchain/ollama, zod

### Community 82 - "README.md (docs)"
Cohesion: 0.33
Nodes (4): paths config (specs, plans, design systems, planning, sdd), planning-with-files files in .planning/<id>/ (task_plan.md, findings.md, progress.md), docs/plans/ (implementation plans, git-ignored), docs/specs/ (dated design specs, committed)

### Community 83 - "Eval prompt: settings.ini to settings.toml multi-session migration"
Cohesion: 0.33
Nodes (6): Behaviour grader: on-disk task plan, findings and progress files, Skill-fired grader: planning-with-files, Eval prompt: settings.ini to settings.toml multi-session migration, Behaviour grader: inline, task order, test first, no check-in, Skill-fired grader: executing-plans, Eval prompt: approved two-task plan, implement inline

### Community 84 - "plans-documented-test-command eval"
Cohesion: 0.40
Nodes (5): plans-documented-test-command eval case, Behaviour grader: plan's test commands use the declared unittest runner, Skill-fired grader: Skill tool call for writing-plans, Eval prompt: test-first implementation plan (writing-plans gate), title_case(text) in textutil.py and --title option in cli.py

### Community 85 - "plans-named-source eval"
Cohesion: 0.33
Nodes (6): plans-named-source behaviour grader (each task names the fastci idea it takes or says it takes none; dropped ideas say why), fastci ideas (named source the plan's tasks draw from), Supporting task that takes no fastci idea (e.g. baseline measurement), plans-named-source skill-fired grader (writing-plans), plans-named-source eval case prompt (make CI faster from fastci), fastci project ideas (lockfile cache, 4 shards, docs-only skip, coverage badge)

### Community 86 - "Orchestrator (package.json)"
Cohesion: 0.33
Nodes (5): name, private, scripts, test, version

### Community 87 - "ui-ux-pro-max skill (design_system.py)"
Cohesion: 0.33
Nodes (3): _query_wants_dark(), _resolve_color_mode(), _style_is_dark_primary()

### Community 88 - "Marketplace source (.claude/settings.json)"
Cohesion: 0.40
Nodes (5): extraKnownMarketplaces, projects, source, repo, source

### Community 89 - "plans-step-output eval"
Cohesion: 0.50
Nodes (5): plans-step-output behaviour grader (inventory list first, no claimed test or commit), plans-step-output skill-fired grader (executing-plans), plans-step-output eval case prompt (execute cfg-to-config rename inline), Task 1: rename cfg setting to config (inventory, replace, pytest, commit), Task 2: load_settings() warns on old cfg key (TDD test_warns_on_old_key)

### Community 90 - "ponytail-review-verdict eval"
Cohesion: 0.67
Nodes (3): Task 2: drift checks and eval cases (T1, T6-T8, T10, T13, T14, T16), Grader: over-engineered verdict with 'What this change does:' opening and Verdict line, Review output format: 'What this change does:' opening, 'Verdict:' line, optional 'Lean:' and 'Not checked:' lines

### Community 91 - "2026-10-14-unified-plugin-design.md"
Cohesion: 0.50
Nodes (3): Unified plugin design spec, Contract injected by session-start hook, Planning hooks (session start, post-edit, stop gate)

### Community 92 - "planning-with-files skill (loop.md)"
Cohesion: 0.50
Nodes (3): check-complete.sh completion check, phase-status.sh phase status update, Loop tick steps (log progress, set phase status, advance, stop when complete)

## Knowledge Gaps
- **110 isolated node(s):** `MSYS`, `PWF_OBSERVE_ROOT`, `@langchain/core`, `@langchain/ollama`, `@types/node` (+105 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 460 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **3 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `README.md (Projects: one workflow plugin for coding agents)` connect `README.md (Projects: one workflow plugin for coding agents)` to `systematic-debugging skill`, `refresh-graph.py (merge and status)`, `ponytail-audit skill`, `secure-coding skill`, `lib.bash`, `sync-config.py`, `inherit-legacy-style skill`, `UI/UX search data (CSV)`, `task-observer skill (SKILL.md)`, `test-driven-development skill`, `dispatching-parallel-agents skill`, `Task Plan Template`, `brainstorming skill`, `Orchestrator config and graph tests`, `terse skill`, `repo-map.py`, `planning-with-files skill`, `requesting-code-review skill (two-reviewer gate)`, `test-observer.sh`, `planning-with-files skill (check-complete.sh)`, `Orchestrator package.json`, `README.md`, `AGENTS.md`, `test-drift.sh`, `evals/README.md`, `json.sh`, `planning-with-files skill (init-session.sh)`, `README Layout table`, `Orchestrator and skill-format design specs`, `writing-plans skill`, `Ponytail Debt Skill`, `using-git-worktrees skill`, `README.md (root)`, `subagent-driven-development skill (sdd-workspace)`, `subagent-driven-development skill`, `settings.json: hooks, permissions, observe sync`, `settings.md`, `benchmark-optimization-loop skill`, `executing-plans skill`, `test-ui-ux.sh (tests)`, `review.md`, `using-superpowers skill`, `Orchestrator (test_textutil.py)`, `test-observe-sync.sh`, `observe-sync.sh`?**
  _High betweenness centrality (0.536) - this node is a cross-community bridge._
- **What connects `MSYS`, `PWF_OBSERVE_ROOT`, `@langchain/core` to the rest of the system?**
  _110 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `systematic-debugging skill` be split into smaller, more focused modules?**
  _Cohesion score 0.05084745762711865 - nodes in this community are weakly interconnected._
- **Why does `ui-ux-pro-max upstream (Next Level Builder)` connect `UI/UX search data (CSV)` to `evals/README.md`, `ui-ux-pro-max skill`, `README.md (Projects: one workflow plugin for coding agents)`, `ui-ux-pro-max skill (reasoning_contract.py)`, `Task Plan Template`, `ui-ux-pro-max design system docs`, `test-ui-ux.sh (tests)`, `README.md`?**
  _High betweenness centrality (0.077) - this node is a cross-community bridge._
- **Should `refresh-graph.py (merge and status)` be split into smaller, more focused modules?**
  _Cohesion score 0.06313497822931785 - nodes in this community are weakly interconnected._
- **Why does `Writing Plans skill` connect `writing-plans skill` to `systematic-debugging skill`, `subagent-driven-development skill (run-ledger.md)`, `evals/README.md`, `README.md (Projects: one workflow plugin for coding agents)`, `lib.bash`, `Task Plan Template`, `Execution handoff: subagent-driven or inline`, `writing-plans skill (SKILL.md)`, `plans-documented-test-command eval`, `plans-named-source eval`, `planning-with-files skill`, `Task 14: task-observer and TDD skill text (D11, D13)`, `plans-flagged-task-asks eval`, `README.md`?**
  _High betweenness centrality (0.075) - this node is a cross-community bridge._
- **Should `ui-ux-pro-max skill` be split into smaller, more focused modules?**
  _Cohesion score 0.06859903381642513 - nodes in this community are weakly interconnected._