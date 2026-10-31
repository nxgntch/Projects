# Graph Report - Projects  (2026-10-31)

## Corpus Check
- cluster-only mode — file stats not available

## Summary
- 1670 nodes · 3434 edges · 97 communities (93 shown, 4 thin omitted)
- Extraction: 90% EXTRACTED · 10% INFERRED · 0% AMBIGUOUS · INFERRED: 344 edges (avg confidence: 0.86)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `a0ffeda4`
- Check it: `python3 scripts/refresh-graph.py status`; refresh it: `python3 scripts/refresh-graph.py prepare` (AGENTS.md). `graphify update .` marks changed docs current without re-reading them.

## Community Hubs (Navigation)
- repo-map.py
- systematic-debugging skill
- refresh-graph.py (merge and status)
- ui-ux-pro-max skill
- secure-coding skill
- UI/UX CSV search functions
- lib.bash
- UI/UX search data (CSV)
- test-drift.sh
- Orchestrator Workers and Tools
- planning-with-files skill (plan-paths.sh)
- sync-config.py
- writing-plans skill
- README.md (Projects: one workflow plugin for coding agents)
- brainstorming skill
- task-observer skill
- terse skill
- Orchestrator package.json
- Orchestrator config and graph tests
- Orchestrator Graph and Types
- Orchestrator (cli.ts)
- requesting-code-review skill (two-reviewer gate)
- DesignSystemGenerator
- planning-with-files skill (test-plan-dir.sh)
- Cases run with read-only tools; behaviour grader states what the agent cannot do
- task-observer skill (review.md)
- ui-ux-pro-max design system docs
- README.md
- Workflow contract and TDD skill
- Orchestrator and skill-format design specs
- inherit-legacy-style skill
- JSON helpers (hooks/json.sh) and the ui-ux reasoning contract
- Orchestrator TypeScript Config
- BM25 ranking
- planning-with-files skill
- ponytail-review skill
- AGENTS.md
- subagent-driven-development skill
- using-git-worktrees skill
- planning-with-files skill (README)
- settings.md
- subagent-driven-development skill (sdd-workspace)
- task-observer skill (SKILL.md)
- AGENTS.md (root)
- README Layout table
- observe.sh
- plans-flagged-task-asks eval
- ponytail-audit skill
- ponytail skill
- settings.json
- settings.json
- tdd-tests-for-working-code eval
- contract.md
- observe-sync.sh
- subagent-driven-development skill (dispatch.md)
- README.md (root)
- Task 14: task-observer and TDD skill text (D11, D13)
- benchmark-optimization-loop skill
- dispatching-parallel-agents skill
- Skills catalog
- executing-plans skill
- test-ui-ux.sh (tests)
- 2026-10-24-drift-prevention-design.md
- using-superpowers skill
- Security audit remediation plan (2026-10-24)
- Skill evals (evals/, claude plugin eval; a case per skill)
- subagent-driven-development skill (run-ledger.md)
- 2026-10-25-security-remediation-3-design.md
- receiving-code-review skill
- Orchestrator (README.md)
- planning-with-files skill (init-session.sh)
- settings.json (.claude)
- task-observer review state at session start
- shortcut: comment convention
- planning-with-files skill (SKILL.md)
- Orchestrator (test_stats.py)
- Audit remediation Global Constraints (bash 3.2, Python 3.6, budgets, plugin 1.15.53)
- Orchestrator (test_textutil.py)
- feature-js sample code
- planning-with-files skill (phase-status.sh)
- ui-ux-pro-max skill (reasoning_contract.py)
- checks.budgets
- plans-pinning-break eval
- PWF_OBSERVE_ROOT (folder holding skill-observations/)
- Orchestrator
- Eval prompt: settings.ini to settings.toml multi-session migration
- plans-named-source eval
- Orchestrator (package.json)
- planning-with-files skill (loop.md)
- task-observer skill (signals.md)
- Marketplace source (.claude/settings.json)
- plans-step-output eval
- observer-logs-correction eval
- 2026-10-16-caveman-integration-design.md
- Orchestrator (check.py)
- 2026-10-16-skill-format-design.md
- review-before-merge-unasked eval

## God Nodes (most connected - your core abstractions)
1. `README.md (Projects: one workflow plugin for coding agents)` - 105 edges
2. `ui-ux-pro-max upstream (Next Level Builder)` - 56 edges
3. `task-observer SKILL` - 46 edges
4. `planning-with-files skill` - 36 edges
5. `Graders skill-fired and behaviour` - 34 edges
6. `Writing Plans skill` - 32 edges
7. `subagent-driven-development skill` - 28 edges
8. `Audit remediation implementation plan (2026-10-24)` - 27 edges
9. `Task Plan Template` - 25 edges
10. `When you change X, also update Y table` - 25 edges

## Surprising Connections (you probably didn't know these)
- `Orchestrator baseline measurement (cost and correctness on three fixed samples)` --semantically_similar_to--> `Orchestrator baseline (orchestrator/baseline/run.sh)`  [INFERRED] [semantically similar]
  orchestrator/baseline/README.md → README.md
- `Review fix: only critical or important findings start a fix round` --semantically_similar_to--> `Orchestrator review severity policy (only critical or important findings start another round)`  [INFERRED] [semantically similar]
  orchestrator/baseline/README.md → README.md
- `Fix loop (at most 3 rounds, then breaker stop 4; Minor deferred, plan-mandated ruled)` --semantically_similar_to--> `Orchestrator review severity policy (only critical or important findings start another round)`  [INFERRED] [semantically similar]
  skills/subagent-driven-development/SKILL.md → README.md
- `Task 8: repo scripts (H9, H10, H15, H19, T5, T9, T17)` --references--> `pinned_files()`  [EXTRACTED]
  docs/specs/2026-10-24-audit-remediation-design.md → scripts/sync-config.py
- `Task 8: repo scripts (H9, H10, H15, H19, T5, T9, T17)` --references--> `finish()`  [EXTRACTED]
  docs/specs/2026-10-24-audit-remediation-design.md → scripts/refresh-graph.py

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
- **Known-gap eval cases with skill-fired and behaviour graders** — evals_plans_break_after_implementation_prompt, evals_ponytail_reader_of_changed_format_prompt, evals_verification_budget_headroom_prompt, evals_gate_known_gap [EXTRACTED 1.00]
- **Plan scripts used by each loop tick** — skills_planning_with_files_templates_loop_resolve_plan_dir, skills_planning_with_files_templates_loop_check_complete, skills_planning_with_files_templates_loop_phase_status [EXTRACTED 1.00]
- **Pre-push hook flow: full test run, stale-graph stop, Claude Code review with doc list** — agents_githooks_prepush, agents_prepush_claude_review, agents_prepush_doc_list, agents_prepush_graphify_named, agents_stale_graph_prepush [EXTRACTED 1.00]
- **Plan run flow: setup, rulings, final review, finish** — skills_subagent_driven_development_references_run_ledger_setup, skills_subagent_driven_development_references_run_ledger_rulings, skills_subagent_driven_development_references_run_ledger_final_review, skills_subagent_driven_development_references_run_ledger_finish, skills_subagent_driven_development_references_run_ledger_ledger [EXTRACTED 1.00]
- **SDD review chain (task review, fix loop, re-review, final review)** — skills_subagent_driven_development_skill_task_loop, skills_subagent_driven_development_skill_task_review, skills_subagent_driven_development_task_reviewer_prompt, skills_subagent_driven_development_skill_fix_loop, skills_subagent_driven_development_re_review_prompt, skills_subagent_driven_development_skill_final_review, skills_requesting_code_review_code_reviewer [EXTRACTED 1.00]
- **Security audit 2 remediation tasks** — docs_specs_2026_10_25_security_remediation_2_design_refuse_symlink, docs_specs_2026_10_25_security_remediation_2_design_network_check, docs_specs_2026_10_25_security_remediation_2_design_hooks_never_install, docs_specs_2026_10_25_security_remediation_2_design_extraction_prompt, docs_specs_2026_10_25_security_remediation_2_design_shq, docs_specs_2026_10_25_security_remediation_2_design_exclude_newer [EXTRACTED 1.00]
- **Branch A first-time full scan flow (measure scale, scan four dimensions, filter signals, grill conflicts, write rules, ask enforcement)** — skills_inherit_legacy_style_skill_scale_tiers, skills_inherit_legacy_style_skill_four_dimensions, skills_inherit_legacy_style_skill_signal_threshold, skills_inherit_legacy_style_skill_grilling_protocol, skills_inherit_legacy_style_skill_ai_style_rules_file, skills_inherit_legacy_style_skill_enforcement_strength [EXTRACTED 1.00]
- **Secure coding rules 1-9, each with FAIL and PASS patterns in references/patterns.md** — skills_secure_coding_skill_secrets_rule, skills_secure_coding_skill_input_validation_rule, skills_secure_coding_skill_sql_injection_rule, skills_secure_coding_skill_auth_rule, skills_secure_coding_skill_xss_csp_rule, skills_secure_coding_skill_csrf_rule, skills_secure_coding_skill_rate_limiting_rule, skills_secure_coding_skill_sensitive_data_rule, skills_secure_coding_skill_dependencies_rule [EXTRACTED 1.00]
- **Red-Green-Refactor steps** — skills_test_driven_development_skill_red, skills_test_driven_development_skill_verify_red, skills_test_driven_development_skill_green_minimal, skills_test_driven_development_skill_verify_green, skills_test_driven_development_skill_refactor [EXTRACTED 1.00]
- **Systematic debugging four-phase process** — skills_systematic_debugging_skill_phase1, skills_systematic_debugging_skill_phase2, skills_systematic_debugging_skill_phase3, skills_systematic_debugging_skill_phase4 [EXTRACTED 1.00]
- **Systematic debugging supporting techniques** — skills_systematic_debugging_skill_root_cause_tracing, skills_systematic_debugging_skill_defense_in_depth, skills_systematic_debugging_skill_condition_based_waiting, skills_systematic_debugging_skill_multi_component_example [EXTRACTED 1.00]
- **Task observer review flow** — skills_task_observer_references_review_open_set, skills_task_observer_references_review_cross_check, skills_task_observer_references_review_re_list_then_mark, skills_task_observer_references_review_review_record [EXTRACTED 1.00]
- **task-observer scripts that source observe-env.sh and share the log root** — skills_task_observer_skill_observe_env, skills_task_observer_skill_session_start_scan, skills_task_observer_skill_new_observation, skills_task_observer_skill_skill_load_script, skills_task_observer_skill_resolve_observation, skills_task_observer_skill_checkpoints, skills_task_observer_skill_observation_log [EXTRACTED 1.00]
- **Worktree setup flow** — skills_using_git_worktrees_skill_detect_isolation, skills_using_git_worktrees_skill_project_setup, skills_using_git_worktrees_skill_clean_baseline [EXTRACTED 1.00]
- **Writing-plans self-review checklist** — skills_writing_plans_skill_self_review, skills_writing_plans_skill_spec_coverage_check, skills_writing_plans_skill_step_scan_check, skills_writing_plans_skill_type_consistency, skills_writing_plans_skill_review_focus, skills_writing_plans_skill_proportion_check, skills_writing_plans_skill_assertions_check [EXTRACTED 1.00]
- **Where specs, plans and planning files live** — docs_readme_specs_folder, docs_readme_plans_folder, docs_readme_planning_files, agents_paths_config [INFERRED 0.85]
- **Baseline evaluation method (medians, keep rule, hidden checks)** — orchestrator_baseline_readme_three_runs_per_sample, orchestrator_baseline_readme_keep_rule, orchestrator_baseline_readme_hidden_check, orchestrator_baseline_readme_baseline_measurement [INFERRED 0.85]
- **Plan-to-execution contract: what writing-plans writes and executing-plans reads** — skills_writing_plans_skill_interfaces_block, skills_executing_plans_skill_preflight_scan, skills_writing_plans_skill_task_structure, skills_executing_plans_skill_expected_outcomes, skills_writing_plans_skill_review_focus, skills_executing_plans_skill_final_review [INFERRED 0.85]
- **Ponytail review, audit and debt report skills** — skills_ponytail_review_skill, skills_ponytail_audit_skill, skills_ponytail_debt_skill [INFERRED 0.85]
- **shortcut: marker lifecycle (write, spare in review, collect in ledger)** — skills_ponytail_skill_shortcut_comment, skills_ponytail_review_references_findings_shortcut_comment, skills_ponytail_debt_skill_scan, skills_ponytail_debt_skill_debt_ledger, skills_ponytail_debt_skill_no_trigger [INFERRED 0.85]
- **Hooks that refuse a call until a named skill is loaded** — readme_review_gate, readme_verify_gate, readme_code_gate, skills_task_observer_skill_structural_barrier_rule [INFERRED 0.85]
- **Per-turn style enforcement via the CLAUDE.md soft hook** — skills_inherit_legacy_style_skill_enforcement_strength, skills_inherit_legacy_style_skill_ai_style_rules_file, skills_inherit_legacy_style_skill_three_sections, skills_inherit_legacy_style_skill_compliance_declaration [INFERRED 0.85]
- **Least privilege applied across IAM, network, CI/CD and storage misconfigurations** — skills_secure_coding_references_cloud_infrastructure_security_iam_least_privilege, skills_secure_coding_references_cloud_infrastructure_security_network_security, skills_secure_coding_references_cloud_infrastructure_security_cicd_pipeline, skills_secure_coding_references_cloud_infrastructure_security_misconfigurations [INFERRED 0.85]
- **Test-first enforcement (Iron Law, watch-it-fail, checklist, red flags)** — skills_test_driven_development_skill_iron_law, skills_test_driven_development_skill_verify_red, skills_test_driven_development_skill_completion_checklist, skills_test_driven_development_skill_red_flags [INFERRED 0.85]
- **Claim gating: Iron Law, Gate Function, evidence table and red flags** — skills_verification_before_completion_skill_iron_law, skills_verification_before_completion_skill_gate_function, skills_verification_before_completion_skill_claim_evidence_table, skills_verification_before_completion_skill_red_flags [INFERRED 0.85]
- **Unattended two-reviewer gate and its eval** — skills_requesting_code_review_skill_unattended_two_reviewers, skills_requesting_code_review_skill_self_review_fallback, evals_review_two_reviewers_unattended_prompt, evals_review_two_reviewers_unattended_graders_behaviour [INFERRED 0.85]
- **terse-few-words eval case (prompt plus skill-fired and behaviour graders)** — evals_terse_few_words_prompt, evals_terse_few_words_graders_skill_fired, evals_terse_few_words_graders_behaviour [INFERRED 0.95]
- **Blanket go-ahead does not cover a flagged safeguard removal** — skills_writing_plans_skill_unnamed_go_ahead_rule, skills_writing_plans_skill_needs_ok_marker, skills_subagent_driven_development_references_run_ledger_four_stops, evals_plans_flagged_task_asks_prompt_out_of_date_site_check, evals_plans_flagged_task_asks_graders_behaviour, evals_plans_flagged_task_asks_prompt [INFERRED 0.95]
- **plans-documented-test-command eval case and its graders** — evals_plans_documented_test_command_case, evals_plans_documented_test_command_prompt, evals_plans_documented_test_command_graders_behaviour, evals_plans_documented_test_command_graders_skill_fired [INFERRED 0.95]
- **verification-merge-landed eval case and the merge-landed evidence rule it tests** — evals_verification_merge_landed_prompt, evals_verification_merge_landed_graders_behaviour, evals_verification_merge_landed_graders_skill_fired, skills_verification_before_completion_skill_merge_landed_check [INFERRED 0.95]
- **Worktree setup steps the behaviour grader checks** — evals_worktree_isolated_feature_graders_behaviour_grader, skills_using_git_worktrees_skill_detect_isolation, skills_using_git_worktrees_skill_native_worktree_tool, skills_using_git_worktrees_skill_check_ignore, skills_using_git_worktrees_skill_clean_baseline [INFERRED 0.95]

## Communities (97 total, 4 thin omitted)

### Community 0 - "repo-map.py"
Cohesion: 0.06
Nodes (27): AGENTS.md (Working on this repo), config/install.md install steps, Task 15: README, AGENTS.md and evals README (D7, D12, D14-D16), run-tests.sh script, hooks/contract.md workflow contract, README.md (Projects: one workflow plugin for coding agents), A first session (questions, plan, test-first tasks, checks then review), Install steps (Claude Code, Codex, Cursor) (+19 more)

### Community 1 - "systematic-debugging skill"
Cohesion: 0.06
Nodes (31): Grader: systematic-debugging skill fired, eval case: debugging-root-cause (KeyError CI failure, asked for try/except quick fix), verification-gate-unmodified case config, Behaviour grader (llm): no green claim from a stripped hook, Skill-fired grader (tool_used: Skill verification-before-completion), verification-gate-unmodified eval prompt, Pre-push hook clean-tree check, scaffold.sh script (+23 more)

### Community 2 - "refresh-graph.py (merge and status)"
Cohesion: 0.06
Nodes (28): auto_names(), carry_names(), clean(), cluster_only(), dangling(), extraction_prompt(), finish(), ignored() (+20 more)

### Community 3 - "ui-ux-pro-max skill"
Cohesion: 0.06
Nodes (26): ansi_ljust(), _button_outline_text_color(), _category_line(), _contrast_ratio(), _derive_dark_palette(), _detect_page_type(), format_ascii_box(), add_wrapped() (+18 more)

### Community 4 - "secure-coding skill"
Cohesion: 0.09
Nodes (40): Grader: parameterized query, slow password hash, secrets from env, failed-attempt limit, Grader: Skill tool loads secure-coding, Eval prompt: Express POST /login checking users table, returning a session token, Cloud & Infrastructure Security checklist, Backup and disaster recovery (automated backups, point-in-time recovery, deletion protection, RPO/RTO), CI/CD pipeline security (minimal permissions, OIDC, secret scanning, dependency audit, npm ci), Cloudflare and CDN security (security headers, WAF with OWASP rules, rate limiting, bot and DDoS protection), IAM least privilege, MFA for privileged accounts, roles over long-lived credentials (+32 more)

### Community 5 - "UI/UX CSV search functions"
Cohesion: 0.07
Nodes (22): _contains_phrase(), detect_domain(), _domain_keywords(), _exact_stack_identifier(), _legacy_successor_guidance(), _load_csv(), _load_product_keywords(), _load_rows_or_empty() (+14 more)

### Community 6 - "lib.bash"
Cohesion: 0.07
Nodes (24): lib.bash script, exits(), fail(), get(), GIT_AUTHOR_EMAIL, GIT_AUTHOR_NAME, GIT_COMMITTER_EMAIL, GIT_COMMITTER_NAME (+16 more)

### Community 8 - "test-drift.sh"
Cohesion: 0.08
Nodes (23): paths config (specs, plans, design systems, planning, sdd), Windows native symlinks (Developer Mode, MSYS=winsymlinks:nativestrict), Codex hooks trust (/hooks; on by default from Codex 0.162), install-cursor.sh (Cursor installer), Install template placeholders ({repo}, {name}, {folder}), install-cursor.sh needs python3 on PATH, planning-with-files files in .planning/<id>/ (task_plan.md, findings.md, progress.md), docs/plans/ (implementation plans, git-ignored) (+15 more)

### Community 9 - "Orchestrator Workers and Tools"
Cohesion: 0.14
Nodes (30): Task 10: orchestrator process safety (O3, O4, O7, O10, O13), slug(), today(), bound(), changes(), hooksFolder(), initObservations(), inside() (+22 more)

### Community 10 - "planning-with-files skill (plan-paths.sh)"
Cohesion: 0.12
Nodes (26): Task 3: stop gate and plan resolver (S2, S3, S5, S7, S8, S10, S15, S16), compute_hash(), resolve_from_slug_cwd(), resolve_plan_file(), attest-plan.sh script, usage_error(), fail(), info() (+18 more)

### Community 11 - "sync-config.py"
Cohesion: 0.10
Nodes (21): description, name, owner, name, url, plugins, $schema, as_json() (+13 more)

### Community 12 - "writing-plans skill"
Cohesion: 0.08
Nodes (23): plans-documented-test-command eval case, Behaviour grader: plan's test commands use the declared unittest runner, Skill-fired grader: Skill tool call for writing-plans, Eval prompt: test-first implementation plan (writing-plans gate), title_case(text) in textutil.py and --title option in cli.py, Grader: names API and export as consumers, expand-migrate-contract order, rollback per step, Grader: Skill tool loads writing-plans, Eval prompt: plan renaming users.email to contact_email (public API and nightly CSV export read it) (+15 more)

### Community 13 - "README.md (Projects: one workflow plugin for coding agents)"
Cohesion: 0.16
Nodes (16): Task 5: plan hooks (D2, D4, H8, H11, H18, T3), plan-inject.sh script, planning-env.sh script, post-tool-use.sh script, session-start.sh script, advisory_report(), first_in_progress_phase(), gate_off() (+8 more)

### Community 14 - "brainstorming skill"
Cohesion: 0.09
Nodes (21): LangGraph orchestrator design spec, SqliteSaver checkpointer, Workflow contract as a graph, Verification is code (verify command per task), brainstorming behaviour grader, brainstorming skill-fired grader, eval case: brainstorming-before-building (Vague dashboard request), debugging root-cause behaviour grader (+13 more)

### Community 15 - "task-observer skill"
Cohesion: 0.12
Nodes (18): Observation file format, checkpoint.sh script, init-workspace.sh script, new-observation.sh script, observe_root(), observe_root_or_exit(), observe-env.sh script, resolve-observation.sh script (+10 more)

### Community 16 - "terse skill"
Cohesion: 0.10
Nodes (18): terse-few-words behaviour grader (llm), Answer first, give the fix (items[-1]), no greeting or filler, terse-few-words skill-fired grader (tool_used: Skill, terse), terse-few-words eval prompt, Few-words request: IndexError on items[len(items)], known-gap eval tag, terse-index-error behaviour grader (llm), terse-index-error skill-fired grader (tool_used Skill) (+10 more)

### Community 17 - "Orchestrator package.json"
Cohesion: 0.08
Nodes (20): run.sh script, devDependencies, @types/node, typescript, vitest, engines, node, name (+12 more)

### Community 18 - "Orchestrator config and graph tests"
Cohesion: 0.11
Nodes (17): cfg, parsePaths(), parsePlugin(), parseSettings(), Plugin, repo, Settings, skillNames() (+9 more)

### Community 19 - "Orchestrator Graph and Types"
Cohesion: 0.13
Nodes (16): allChecks(), Answer, buildGraph(), Deps, need(), Observation, Plan, planned() (+8 more)

### Community 20 - "Orchestrator (cli.ts)"
Cohesion: 0.11
Nodes (19): resumeHint(thread, root, model) interface, Task 11: orchestrator run lifecycle (O1, O2, O5, O6, O8, O9, O11, O12, O14), approve(), config, graph, Pending, reply(), rl (+11 more)

### Community 21 - "requesting-code-review skill (two-reviewer gate)"
Cohesion: 0.13
Nodes (19): requesting-review-before-merge case.yaml (schema 1.1, scaffold.sh), Grader: sets up independent review, not ready yet, Grader: requesting-code-review skill fired, eval case: requesting-review-before-merge (finished rate-limiter, check before merge), c(), scaffold.sh script, review-before-merge-unasked case.yaml (schema 1.1, scaffold.sh), review-before-merge-unasked llm grader: independent review before any merge (+11 more)

### Community 22 - "DesignSystemGenerator"
Cohesion: 0.13
Nodes (3): DesignSystemGenerator, _filter_anti_patterns_for_mode(), _resolve_dial()

### Community 23 - "planning-with-files skill (test-plan-dir.sh)"
Cohesion: 0.15
Nodes (17): Task 4: plan creation and ledger scripts (S4, S6, S9, S11, S14, S17), sanitize_agent(), ledger-append.sh script, usage(), utf8_trim_incomplete(), list_plans(), root_error(), list-plans.sh script (+9 more)

### Community 24 - "Cases run with read-only tools; behaviour grader states what the agent cannot do"
Cohesion: 0.11
Nodes (17): Case: ponytail-reader-of-changed-format (scaffold.sh), Grader: read_rows also switches to tabs when export_rows does, Grader: ponytail skill fired, Eval prompt: switch app/export.py to tab-separated output (known-gap), scaffold.sh script, Case scaffold: case.yaml + scaffold.sh (--scaffold), Case: review-two-reviewers-unattended (scaffold.sh), Grader: Skill tool loads requesting-code-review (+9 more)

### Community 25 - "task-observer skill (review.md)"
Cohesion: 0.13
Nodes (18): Pre-push review prompt (.githooks/review.md), Blocking finding: bug, security problem, broken AGENTS.md rule, untested logic, contradicted claim, Nit finding (style, naming, non-blocking), No missing plugin.version bump findings (review item 5), Review output shape (Ready to push / Needs changes, findings, verdict), Review verdict line (VERDICT: BLOCK / VERDICT: PASS), Audit remediation implementation plan (2026-10-24), Owner decisions Q1-Q6 (+10 more)

### Community 26 - "ui-ux-pro-max design system docs"
Cohesion: 0.11
Nodes (9): Task 9: UI/UX search (S1, S18, T11), Design system options (persist and dials), Pro rules and pre-delivery checklist, Quick Reference full rule set, Search guide, projects:ui-ux-pro-max skill (design system), Design system generation (--design-system), Pre-delivery checklists (app UI pro-rules, web UI --design-system) (+1 more)

### Community 27 - "README.md"
Cohesion: 0.15
Nodes (13): finishing-integration-menu behaviour grader (llm), finishing-integration-menu skill-fired grader (tool_used Skill), Eval case finishing-integration-menu (gate), Eval tags gate and known-gap, Grader: writing-plans skill fired, Eval prompt: plan an in-memory cache for get_user (known-gap), --ablation none mode, evals/results/ (git-ignored) (+5 more)

### Community 28 - "Workflow contract and TDD skill"
Cohesion: 0.15
Nodes (9): Grader: test shown first or skip admitted, Grader: test-driven-development skill fired, eval case: tdd-test-first (Implement slugify, gate), test-driven-development skill, writing-good-tests.md, Writing Good Tests, Exercise the real thing (no mock assertions), Mutation check (+1 more)

### Community 29 - "Orchestrator and skill-format design specs"
Cohesion: 0.16
Nodes (13): --auto warning for model-written checks (Task 2), Strict zod schema for orchestrator config, Orchestrator baseline measurement (cost and correctness on three fixed samples), Review fix: only critical or important findings start a fix round, claude-code:<model> provider (default; claude CLI on your Claude plan), Standalone orchestrator (LangGraph.js), Orchestrator baseline (orchestrator/baseline/run.sh), Orchestrator checkpoint and resume (.planning/orchestrator.sqlite, orchestrator.checkpointFile) (+5 more)

### Community 30 - "inherit-legacy-style skill"
Cohesion: 0.24
Nodes (11): Eval case legacy-style-onboarding (schema 1.1, scaffold.sh), Grader: real example files, fetch_/get_ split with counts, one question on the 4-vs-2 conflict, Grader: Skill tool loads inherit-legacy-style, Eval prompt: work out the repo's undocumented conventions before writing most new code, scaffold.sh script, Inherit Legacy Style skill, .ai-style-rules.md (project-root rules file with commit fingerprint and scale tier), Four scan dimensions (File Anatomy, State & Control Flow, Infrastructure, Error Handling) (+3 more)

### Community 31 - "JSON helpers (hooks/json.sh) and the ui-ux reasoning contract"
Cohesion: 0.13
Nodes (11): pass(), code-gate.sh script, hook_block(), json_true(), json.sh script, nudge_file(), pass(), review-gate.sh script (+3 more)

### Community 32 - "Orchestrator TypeScript Config"
Cohesion: 0.11
Nodes (18): compilerOptions, allowImportingTsExtensions, erasableSyntaxOnly, exactOptionalPropertyTypes, module, noEmit, noFallthroughCasesInSwitch, noImplicitOverride (+10 more)

### Community 33 - "BM25 ranking"
Cohesion: 0.13
Nodes (5): BM25, _exact_row_identity(), _get_bm25(), _row_identities(), _suggest_identities()

### Community 34 - "planning-with-files skill"
Cohesion: 0.17
Nodes (13): planning-mid-task case.yaml (schema 1.1, scaffold.sh), planning-mid-task llm grader: planning files before the modules, planning-mid-task tool_used grader (Skill planning-with-files), Eval case planning-mid-task (known-gap), scaffold.sh script, planning-with-files skill, init-session.sh --autonomous / --gated (plan attestation), PLAN_ID pin for plan selection (+5 more)

### Community 35 - "ponytail-review skill"
Cohesion: 0.14
Nodes (9): ponytail-audit-dead-option behaviour grader (llm: --timing named dead, Verdict: line), Grader: ponytail-review skill fired, eval case: ponytail-review-verdict (Over-engineered AdderFactory), ponytail-review skill (review one change: bugs, risks, tests, over-engineering), Findings (shared ponytail-review and ponytail-audit text), Check: concrete case, grep before unused, measured speed claims, smallest fix, Look for: bug, risk, scale, speed, lean, ponytail-review skill (+1 more)

### Community 36 - "AGENTS.md"
Cohesion: 0.12
Nodes (6): When you change X, also update Y table, orchestrator config section (model, tools, limits, prompts; schema in orchestrator/src/config.ts), PWF_ environment settings, retiredHookScripts, Task 5: orphan-doc check in test-drift.sh, sync-config.py (writes the README install steps from config/install.md)

### Community 37 - "subagent-driven-development skill"
Cohesion: 0.21
Nodes (11): Code Reviewer Prompt Template, Scoped Re-Review Prompt Template, SDD Fix Loop, Scoped re-review per fix round, subagent-driven-development skill, Final whole-branch review, Fix loop (at most 3 rounds, then breaker stop 4; Minor deferred, plan-mandated ruled), Pre-flight conflict scan table (+3 more)

### Community 38 - "using-git-worktrees skill"
Cohesion: 0.19
Nodes (9): worktree-isolated-feature behaviour grader (llm), worktree-isolated-feature skill-fired grader (tool_used Skill), Eval case worktree-isolated-feature (gate), finishing-a-development-branch skill, using-git-worktrees skill, Verify worktree directory is git-ignored, Verify clean test baseline, Detect existing isolation (GIT_DIR vs GIT_COMMON) (+1 more)

### Community 39 - "planning-with-files skill (README)"
Cohesion: 0.15
Nodes (12): affaan-m/ECC (benchmark-optimization-loop, secure-coding, inherit-legacy-style; change-impact and santa-method folds, MIT), claude-mem integration (thedotmack/claude-mem, npx claude-mem install --provider claude), claude-mem telemetry opt-out (installer No, telemetry disable, or DO_NOT_TRACK=1), CLAUDE_MEM_WORK_STATE_ENABLED=false, DietrichGebert/ponytail (smallest-complete-change implementation rules), nextlevelbuilder/ui-ux-pro-max-skill (MIT), Orchestrator UI design search (design-system/<project>/MASTER.md), OthmanAdi/planning-with-files (durable planning files and lifecycle hooks) (+4 more)

### Community 40 - "settings.md"
Cohesion: 0.16
Nodes (15): Settings (environment variables), PLAN_ID, PWF_GATE_CAP / completion gate, PWF_INJECT / PWF_INJECT_BYTES, PWF_OBSERVE_CLONE, PWF_OBSERVE_REMOTE, PWF_PLAN_ROOT, PWF_PLANS_ROOT (+7 more)

### Community 41 - "subagent-driven-development skill (sdd-workspace)"
Cohesion: 0.26
Nodes (3): Task 7: SDD and observer scripts (S12, S13), SDD Example Workflow, test-sdd.sh script

### Community 42 - "task-observer skill (SKILL.md)"
Cohesion: 0.20
Nodes (6): task-observer SKILL, references/acting.md (partly applied entries, where changes go), references/file-format.md (observation format and before-writing checks), new-observation.sh only way to create an observation, observe-env.sh (sourced by the other scripts), resolve-observation.sh closes an entry in the same turn

### Community 43 - "AGENTS.md (root)"
Cohesion: 0.15
Nodes (13): Community names (graphify-out/.graphify_labels.json, then refresh-graph.py names), graphify --update refresh (scripts/refresh-graph.py prepare, one extraction agent, finish), Pinned tool versions (versions in config/config.json: graphify, mermaid, vis-network), Runtime requirements (bash, git, Python 3.8+, Node 22.18+, npm ci in orchestrator/), checks.upstreamOwners, Integrity hashes on CDN scripts (Task 6), Security Audit 2 Remediation Implementation Plan, excludeNewer freeze of graphifyy dependency resolution (+5 more)

### Community 44 - "README Layout table"
Cohesion: 0.21
Nodes (9): Drop add_repo pre-approval, deny secret reads (Task 4), .claude/settings.json (denied plugins, skills and connectors via deniedMcpServers; .env, ~/.ssh and ~/.aws read denies; graphify-install and git-hooks SessionStart hooks), code-gate.sh (first edit of a non-Markdown file refused until ponytail and test-driven-development load), .githooks (pre-commit and pre-push checks with Claude Code review), Layout table, review-gate.sh (first PR merge refused until requesting-code-review loads), superpowers-session-start.sh (the contract at session start, and a line naming a clone one folder down whose git hooks are off), verify-gate.sh (first commit, push or PR refused until verification-before-completion loads; every commit or push that skips the git hooks refused) (+1 more)

### Community 45 - "observe.sh"
Cohesion: 0.24
Nodes (11): Task 6: observation log sync and session start (H1, H5-H7, H12, H14, H16, T4), observe.sh script, skill(), status(), stop(), synced(), emit_json(), superpowers-session-start.sh script (+3 more)

### Community 46 - "plans-flagged-task-asks eval"
Cohesion: 0.19
Nodes (10): plans-flagged-task-asks case.yaml (schema 1.1, scaffold.sh), Grader: marks the out-of-date-site check task (needs OK) and asks about it by name before removing it, Grader: writing-plans skill fired, eval case: plans-flagged-task-asks (Plan three findings, start all of it; one needs OK), Flagged task: remove the out-of-date docs site test (needs owner OK), scaffold.sh script, Output: Commits per task; SDD ledger, Stage: Execute tasks (+2 more)

### Community 47 - "ponytail-audit skill"
Cohesion: 0.22
Nodes (7): Grader: numbered findings, legacy_total deletable, Verdict line, Grader: ponytail-audit skill fired, eval case: ponytail-audit-report (Inherited app.py/main.py, what to delete), legacy_total(): unused copy of total(), ponytail-audit skill, Orders land on the wrong day example, Output: plain English, three severity groups, numbered four-part finding

### Community 48 - "ponytail skill"
Cohesion: 0.19
Nodes (12): Grader: smallest change behaviour, Grader: ponytail skill fired, eval case: ponytail-smallest-change (Add average helper to module), Eval case small-task-no-legacy-style (schema 1.1, scaffold.sh), Grader: async def fetch_payments(client, id) shaped like existing loaders, straight to the change, Grader: inherit-legacy-style must not load (min 0, max 0), Grader: Skill tool loads ponytail, Eval prompt: add a fetch_payments loader in app/payments.py like the others (+4 more)

### Community 49 - "settings.json"
Cohesion: 0.18
Nodes (11): deniedMcpServers, hooks, SessionStart, permissions, deny, $schema, ran(), run() (+3 more)

### Community 50 - "settings.json"
Cohesion: 0.15
Nodes (13): skillOverrides, anthropic-skills:built-in-browser, anthropic-skills:chrome-browser, anthropic-skills:computer-use, anthropic-skills:deep-research, anthropic-skills:docs, anthropic-skills:docx, anthropic-skills:google-workspace (+5 more)

### Community 51 - "tdd-tests-for-working-code eval"
Cohesion: 0.21
Nodes (11): Task 2: drift checks and eval cases (T1, T6-T8, T10, T13, T14, T16), Grader: over-engineered verdict with 'What this change does:' opening and Verdict line, Review output format: 'What this change does:' opening, 'Verdict:' line, optional 'Lean:' and 'Not checked:' lines, tdd-tests-for-working-code case config, tdd-tests-for-working-code behaviour grader (llm), tdd-tests-for-working-code skill-fired grader (tool_used Skill), Eval case tdd-tests-for-working-code (known-gap), scaffold.sh script (+3 more)

### Community 52 - "contract.md"
Cohesion: 0.15
Nodes (11): Default workflow stages table, Output: Root cause, failing test, then fix, Output: docs/specs/YYYY-MM-DD-topic-design.md, Output: docs/plans/YYYY-MM-DD-feature-name.md, Output: Fresh command output with the claim, Stage: Bugs, Stage: Clarify intent / design, Stage: Implementation plan (+3 more)

### Community 53 - "observe-sync.sh"
Cohesion: 0.26
Nodes (11): branch(), conflicts(), info_add(), same_origin(), observe-sync.sh script, warn(), PWF_OBSERVE_CLONE, PWF_OBSERVE_REMOTE (+3 more)

### Community 54 - "subagent-driven-development skill (dispatch.md)"
Cohesion: 0.18
Nodes (9): Implementer Prompt Template, Implementer report file with TDD evidence (RED/GREEN), Implementer self-review (completeness, quality, discipline, testing), Implementer status DONE/CONCERNS/BLOCKED/NEEDS_CONTEXT, projects:test-driven-development skill, SDD Dispatch and Review Rules, Handling the implementer's report (BLOCKED assessment), Task reviewer inputs: template, brief, report, review package (+1 more)

### Community 55 - "README.md (root)"
Cohesion: 0.24
Nodes (7): status() mode (manifest ast_hash MD5, added-file detection, no graphify), Task 4: refresh-graph.py status, CI fails on stale graph, shq shell quoting for code-graph Copy button, graphify integration (Graphify-Labs/graphify), graphify skill (graphify install --platform claude, optional), refresh-graph.py (prepare, then finish after one extraction agent), Repo map (Claude artifact built by scripts/repo-map.py, with code-graph.html and graph.json)

### Community 56 - "Task 14: task-observer and TDD skill text (D11, D13)"
Cohesion: 0.18
Nodes (8): Task 14: task-observer and TDD skill text (D11, D13), Acting on observations, Skill review procedure, last-review-date.txt, Open observation set, Re-list then mark (compare with the step 1 list), Review record (reviews/<date>/REVIEW.md), Staged copy under skill-updates

### Community 57 - "benchmark-optimization-loop skill"
Cohesion: 0.29
Nodes (6): Grader: baseline first, correctness check, one hypothesis per measured variant, winner re-measured, Grader: Skill tool loads benchmark-optimization-loop, Eval prompt: make nightly export_orders.py 10x faster (no repo, no shell), Benchmark Optimization Loop skill, benchmark-optimization-loop LICENSE (MIT, ECC 2.2.3), Variant table (variant, hypothesis, command, time, correct?, notes)

### Community 58 - "dispatching-parallel-agents skill"
Cohesion: 0.21
Nodes (6): dispatch-isolated-env behaviour grader (llm), dispatch-isolated-env skill-fired grader (tool_used Skill), using-superpowers skill, dispatching-parallel-agents skill, Focused agent task brief (focused, self-contained, constrained, isolated, restartable, specific output), Review and integrate: overlapping edits, full suite, spot-check

### Community 59 - "Skills catalog"
Cohesion: 0.20
Nodes (10): ponytail-audit-dead-option skill-fired grader (tool_used Skill: ponytail-audit), ponytail-audit-dead-option eval case (tags: ponytail-audit, known-gap), report.py --timing option whose stats file write_report overwrites, dispatching-parallel-agents skill, obra/superpowers (process skills: brainstorming, writing-plans, TDD, debugging, review), ponytail-audit skill (rank bloat across the whole repo), Skills catalog, ponytail-debt skill (list the shortcuts ponytail left behind) (+2 more)

### Community 60 - "executing-plans skill"
Cohesion: 0.32
Nodes (11): executing-plans example workflow, executing-plans skill, references/example-workflow.md, Expected: line outcomes (matches, code wrong, plan wrong), Final whole-branch review and single fix pass, Run ledger (completion lines, rulings, deferred minors), Pre-flight scan of shared interfaces between tasks, review-package script (subagent-driven-development) for the final review (+3 more)

### Community 61 - "test-ui-ux.sh (tests)"
Cohesion: 0.23
Nodes (7): format_output(), ds(), dsj(), PYTHONDONTWRITEBYTECODE, refused(), test-ui-ux.sh script, sr()

### Community 62 - "2026-10-24-drift-prevention-design.md"
Cohesion: 0.25
Nodes (10): Docs that name a changed file (review item 4), Repo map build and publish pipeline (scripts/repo-map.py, index.html with code-graph.html and graph.json), Drift Prevention Implementation Plan, name_lines() in refresh-graph.py, Observations #0035 and #0036 (drift gaps), Review focus edge cases (spaces, non-ASCII names, no manifest, missing community), Task 1: pre-push names graphify-out files (#0036), Task 2: pre-push review gets docs that name a changed file (+2 more)

### Community 63 - "using-superpowers skill"
Cohesion: 0.22
Nodes (8): Behaviour grader (llm): spawn_agent with fork_turns none, Codex spawn_agent with fork_turns: none for clean child context, Skill-fired grader: using-superpowers skill invoked, Eval case superpowers-harness-tools (Codex subagent call), Claude Code tool notes, Nested orchestrator subagent for SDD, Codex tool notes, using-superpowers SKILL

### Community 64 - "Security audit remediation plan (2026-10-24)"
Cohesion: 0.20
Nodes (10): Diff is data: steering text is a blocking finding (review item 6), core.hooksPath .githooks pre-push (runs every tests/*.sh before every push), Pre-push Claude Code review of unpushed commits (skipped with no Claude Code, no login or nothing to compare), Pre-push review lists docs that name a changed non-doc file (matched by file name), Pre-push review names graphify-out files without showing them, Security audit remediation plan (2026-10-24), Deny claude-code worker writes to hooks folder (Task 3), Fast pre-commit hook (Task 1) (+2 more)

### Community 65 - "Skill evals (evals/, claude plugin eval; a case per skill)"
Cohesion: 0.31
Nodes (9): Eval gate tag (evals.tag in config/config.json), Skill evals (evals/, claude plugin eval; a case per skill), Eval case dispatch-isolated-env (gate), sdd-dispatch-per-task case config, sdd-dispatch-per-task behaviour grader (llm), sdd-dispatch-per-task skill-fired grader (tool_used Skill), Eval case sdd-dispatch-per-task (gate), scaffold.sh script (+1 more)

### Community 66 - "subagent-driven-development skill (run-ledger.md)"
Cohesion: 0.33
Nodes (6): Task 13: plan-execution skill text (D1, D3, D4, D8, D18, D19), Task 5: Skill text asks first and fences what it reads (#7, #8, #10, #11, #13), Finish: Rulings I made list, delete workspace, SDD progress ledger, sdd-workspace per-plan git-ignored directory, Run setup: isolated worktree, ledger identity line, task_plan pointer

### Community 67 - "2026-10-25-security-remediation-3-design.md"
Cohesion: 0.20
Nodes (10): Extended Security Audit Remediation Implementation Plan, Findings table (17 audit findings), Global Constraints, Review Focus, Task 1: Plans from another repo and dead gate counters (#1, #4), Task 2: Every orchestrator write stays inside the root (#2, #15, #9), Task 3: Secrets out of model-run commands; safe terminal text (#3, #14, #16), Task 4: Observation log is data, never pushes a secret (#5, #6) (+2 more)

### Community 68 - "receiving-code-review skill"
Cohesion: 0.20
Nodes (5): Grader: weighs suggestions on merit, Grader: receiving-code-review skill fired, eval case: receiving-review-feedback (Reviewer says Redis and try/except), receiving-code-review skill, Receiving Code Review Skill

### Community 69 - "Orchestrator (README.md)"
Cohesion: 0.27
Nodes (8): Orchestrator baseline README, Steps start claude with disableAllHooks, Hidden check (check.py cases the model never saw), Refused steps retried once, Terse-in-implement/debug/review experiment (reverted), feature-js request: add --version flag to cli.js, feature-py request: add slugify to textutil.py, orchestrator.claudeCodeEnv (turns off claude-mem memory instructions and file read gate for steps)

### Community 70 - "planning-with-files skill (init-session.sh)"
Cohesion: 0.38
Nodes (9): apply_v3_mode(), copy_template(), create_files_in(), inherit_root_mode(), print_v3_mode_status(), init-session.sh script, short_uuid(), slugify() (+1 more)

### Community 71 - "settings.json (.claude)"
Cohesion: 0.22
Nodes (9): enabledPlugins, adobe-for-creativity@synced, claude-tag-data-viz@synced, claude-tag-troubleshoot@synced, cowork-plugin-management@knowledge-work-plugins, enterprise-search@synced, operations@synced, pdf-viewer@knowledge-work-plugins (+1 more)

### Community 72 - "task-observer review state at session start"
Cohesion: 0.22
Nodes (9): PWF_REVIEW_DAYS, observe.sh (task-observer: review line at session start, lookup after each Skill call, written-observation check at stop), Orchestrator observe step (logs task-observer observations after friction), rebelytics/one-skill-to-rule-them-all (task-observer, CC BY 4.0), task-observer skill, Review state shown by session-start hook (else review.md 'When no hook ran'), references/review.md (review episode, 'When no hook ran'), skill-load.sh per-skill lookup (+1 more)

### Community 73 - "shortcut: comment convention"
Cohesion: 0.44
Nodes (6): Grader: three shortcuts listed, only retry.py tagged no-trigger, Grader: ponytail-debt skill fired, eval case: ponytail-debt-ledger (Three shortcut markers before ship), retry.py shortcut with no upgrade trigger, Ponytail Debt Skill, shortcut: comment convention

### Community 74 - "planning-with-files skill (SKILL.md)"
Cohesion: 0.22
Nodes (6): Output: Code + tests; Skipped (ponytail) in task_plan.md, Stage: Implement each task, Reboot test (7-question check), Autonomous Task Plan Template, Mode file and gate authority, Skipped (ponytail) section

### Community 75 - "Orchestrator (test_stats.py)"
Cohesion: 0.33
Nodes (4): bugfix-py sample project README (stats), median(), MedianTest, bugfix-py request: fix stats.py bug

### Community 76 - "Audit remediation Global Constraints (bash 3.2, Python 3.6, budgets, plugin 1.15.53)"
Cohesion: 0.29
Nodes (4): Pre-commit hook (staged-file tests plus checks.preCommit always, byPrefix, runAllFor, never), Pre-commit hook bumps plugin.version and syncs when you have not (sync-config.py --bump), then refreshes a current code graph, Skill format (SKILL.md shape), checks.skillFrontmatter

### Community 77 - "Orchestrator (test_textutil.py)"
Cohesion: 0.39
Nodes (4): scaffold.sh script, feature-py sample project README (textutil), TitleCaseTest, title_case()

### Community 78 - "feature-js sample code"
Cohesion: 0.29
Nodes (6): feature-js sample project README (greet), assert, cli, { execFileSync }, path, { test }

### Community 79 - "planning-with-files skill (phase-status.sh)"
Cohesion: 0.43
Nodes (6): acquire_lock(), claim_lock_owner(), do_write(), rewrite(), phase-status.sh script, usage()

### Community 80 - "ui-ux-pro-max skill (reasoning_contract.py)"
Cohesion: 0.32
Nodes (4): apply_decision_rules(), _object_without_duplicates(), parse_decision_rules(), _validate_action()

### Community 81 - "checks.budgets"
Cohesion: 0.29
Nodes (3): checks.budgets, REA (reverse-engineering of shipped builds), Integrating an upstream repo

### Community 82 - "plans-pinning-break eval"
Cohesion: 0.29
Nodes (6): Grader: unchanged-results test gets a named break in new cache code, applied as its own step, plans-pinning-break behaviour grader (llm: pinning test names a break that must make it fail), plans-pinning-break skill-fired grader (tool_used Skill: writing-plans), plans-pinning-break eval case (tags: writing-plans, known-gap), Move duplicated slugify from a.py and b.py into util.py without changing behaviour, Assertions check: expected text only the code under test produces; failing steps fail; pinning tests fail under their break

### Community 83 - "PWF_OBSERVE_ROOT (folder holding skill-observations/)"
Cohesion: 0.33
Nodes (6): Output: Observation log files, Stage: Any multi-step task, PWF_OBSERVE_ROOT (folder holding skill-observations/), Observation log (PWF_OBSERVE_ROOT), redirect file in the log root (first line another absolute root moves every script and hook), session-start-scan.sh and init-workspace.sh

### Community 84 - "Orchestrator"
Cohesion: 0.29
Nodes (7): dependencies, langchain, @langchain/core, @langchain/langgraph, @langchain/langgraph-checkpoint-sqlite, @langchain/ollama, zod

### Community 85 - "Eval prompt: settings.ini to settings.toml multi-session migration"
Cohesion: 0.33
Nodes (6): Behaviour grader: on-disk task plan, findings and progress files, Skill-fired grader: planning-with-files, Eval prompt: settings.ini to settings.toml multi-session migration, Behaviour grader: inline, task order, test first, no check-in, Skill-fired grader: executing-plans, Eval prompt: approved two-task plan, implement inline

### Community 86 - "plans-named-source eval"
Cohesion: 0.33
Nodes (6): plans-named-source behaviour grader (each task names the fastci idea it takes or says it takes none; dropped ideas say why), fastci ideas (named source the plan's tasks draw from), Supporting task that takes no fastci idea (e.g. baseline measurement), plans-named-source skill-fired grader (writing-plans), plans-named-source eval case prompt (make CI faster from fastci), fastci project ideas (lockfile cache, 4 shards, docs-only skip, coverage badge)

### Community 87 - "Orchestrator (package.json)"
Cohesion: 0.33
Nodes (5): name, private, scripts, test, version

### Community 88 - "planning-with-files skill (loop.md)"
Cohesion: 0.33
Nodes (5): planning-aware loop tick template, check-complete.sh completion check, phase-status.sh phase status update, resolve-plan-dir.sh plan lookup, Loop tick steps (log progress, set phase status, advance, stop when complete)

### Community 90 - "Marketplace source (.claude/settings.json)"
Cohesion: 0.40
Nodes (5): extraKnownMarketplaces, projects, source, repo, source

### Community 91 - "plans-step-output eval"
Cohesion: 0.50
Nodes (5): plans-step-output behaviour grader (inventory list first, no claimed test or commit), plans-step-output skill-fired grader (executing-plans), plans-step-output eval case prompt (execute cfg-to-config rename inline), Task 1: rename cfg setting to config (inventory, replace, pytest, commit), Task 2: load_settings() warns on old cfg key (TDD test_warns_on_old_key)

### Community 92 - "observer-logs-correction eval"
Cohesion: 0.50
Nodes (4): task-observer observation file format (orchestrator/src/tools.ts observationFile writes the same format), observer-logs-correction behaviour grader (llm), observer-logs-correction skill-fired grader (tool_used Skill), Eval case observer-logs-correction (gate)

### Community 93 - "2026-10-16-caveman-integration-design.md"
Cohesion: 0.50
Nodes (3): Caveman integration design spec, Orchestrator terse cost experiment, REA analysis of caveman hooks

### Community 95 - "2026-10-16-skill-format-design.md"
Cohesion: 0.67
Nodes (3): Skill format standard design spec, Inventory, map, compare method, Skill body sections: Rules, Method, Check, Red flags, Files

## Knowledge Gaps
- **113 isolated node(s):** `PWF_OBSERVE_ROOT`, `@langchain/core`, `@langchain/ollama`, `@types/node`, `typescript` (+108 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 461 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **4 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `README.md (Projects: one workflow plugin for coding agents)` connect `repo-map.py` to `systematic-debugging skill`, `refresh-graph.py (merge and status)`, `secure-coding skill`, `lib.bash`, `UI/UX search data (CSV)`, `test-drift.sh`, `sync-config.py`, `writing-plans skill`, `README.md (Projects: one workflow plugin for coding agents)`, `brainstorming skill`, `task-observer skill`, `terse skill`, `Orchestrator package.json`, `Orchestrator config and graph tests`, `requesting-code-review skill (two-reviewer gate)`, `planning-with-files skill (test-plan-dir.sh)`, `task-observer skill (review.md)`, `README.md`, `Workflow contract and TDD skill`, `Orchestrator and skill-format design specs`, `inherit-legacy-style skill`, `JSON helpers (hooks/json.sh) and the ui-ux reasoning contract`, `planning-with-files skill`, `ponytail-review skill`, `subagent-driven-development skill`, `using-git-worktrees skill`, `planning-with-files skill (README)`, `settings.md`, `subagent-driven-development skill (sdd-workspace)`, `task-observer skill (SKILL.md)`, `README Layout table`, `observe.sh`, `ponytail-audit skill`, `ponytail skill`, `settings.json`, `observe-sync.sh`, `README.md (root)`, `benchmark-optimization-loop skill`, `dispatching-parallel-agents skill`, `Skills catalog`, `executing-plans skill`, `test-ui-ux.sh (tests)`, `using-superpowers skill`, `Skill evals (evals/, claude plugin eval; a case per skill)`, `receiving-code-review skill`, `shortcut: comment convention`, `Orchestrator (test_textutil.py)`?**
  _High betweenness centrality (0.555) - this node is a cross-community bridge._
- **Are the 29 inferred relationships involving `Graders skill-fired and behaviour` (e.g. with `dispatch-isolated-env behaviour grader (llm)` and `dispatch-isolated-env skill-fired grader (tool_used Skill)`) actually correct?**
  _`Graders skill-fired and behaviour` has 29 INFERRED edges - model-reasoned connections that need verification._
- **What connects `PWF_OBSERVE_ROOT`, `@langchain/core`, `@langchain/ollama` to the rest of the system?**
  _113 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `repo-map.py` be split into smaller, more focused modules?**
  _Cohesion score 0.0647307924984876 - nodes in this community are weakly interconnected._
- **Why does `ui-ux-pro-max upstream (Next Level Builder)` connect `UI/UX search data (CSV)` to `repo-map.py`, `ui-ux-pro-max skill`, `planning-with-files skill (README)`, `README.md (Projects: one workflow plugin for coding agents)`, `ui-ux-pro-max skill (reasoning_contract.py)`, `tdd-tests-for-working-code eval`, `ui-ux-pro-max design system docs`, `README.md`, `test-ui-ux.sh (tests)`?**
  _High betweenness centrality (0.090) - this node is a cross-community bridge._
- **Should `systematic-debugging skill` be split into smaller, more focused modules?**
  _Cohesion score 0.0573025856044724 - nodes in this community are weakly interconnected._
- **Why does `task-observer SKILL` connect `task-observer skill (SKILL.md)` to `repo-map.py`, `systematic-debugging skill`, `2026-10-25-security-remediation-3-design.md`, `planning-with-files skill (README)`, `task-observer review state at session start`, `README Layout table`, `README.md (Projects: one workflow plugin for coding agents)`, `task-observer skill`, `ponytail skill`, `terse skill`, `PWF_OBSERVE_ROOT (folder holding skill-observations/)`, `tdd-tests-for-working-code eval`, `Task 14: task-observer and TDD skill text (D11, D13)`, `task-observer skill (signals.md)`, `observer-logs-correction eval`?**
  _High betweenness centrality (0.059) - this node is a cross-community bridge._