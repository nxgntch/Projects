# Graph Report - Projects  (2026-11-02)

## Corpus Check
- cluster-only mode — file stats not available

## Summary
- 1684 nodes · 3350 edges · 105 communities (101 shown, 4 thin omitted)
- Extraction: 91% EXTRACTED · 9% INFERRED · 0% AMBIGUOUS · INFERRED: 304 edges (avg confidence: 0.86)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `9a05a27e`
- Check it: `python3 scripts/refresh-graph.py status`; refresh it: `python3 scripts/refresh-graph.py prepare` (AGENTS.md). `graphify update .` marks changed docs current without re-reading them.

## Community Hubs (Navigation)
- README.md
- ui-ux-pro-max skill
- ponytail-audit skill
- secure-coding skill
- inherit-legacy-style skill
- test-driven-development skill
- UI/UX search data (CSV)
- refresh-graph.py (merge and status)
- UI/UX CSV search functions
- Verification Before Completion skill (evidence before claims, always)
- DesignSystemGenerator
- lib.bash
- task-observer skill
- brainstorming skill
- systematic-debugging skill
- Orchestrator config and graph tests
- requesting-code-review skill (two-reviewer gate)
- Orchestrator Graph and Types
- repo-map.py
- test-config.sh
- observe-sync.sh
- docs/README.md (specs/plans index, historical specs, settings link)
- ui-ux-pro-max design system docs
- evals/README.md
- test-drift.sh
- subagent-driven-development skill
- Orchestrator package.json
- Orchestrator Workers and Tools
- config.json
- Orchestrator (cli.ts)
- Orchestrator TypeScript Config
- planning-with-files skill (plan-paths.sh)
- BM25 ranking
- settings.md
- ponytail skill
- Orchestrator (tools.ts)
- planning-with-files skill (plan-doctor.sh)
- sync-config.py
- planning-with-files skill
- dispatching-parallel-agents skill
- Cases run with read-only tools; behaviour grader states what the agent cannot do
- subagent-driven-development skill (dispatch.md)
- AGENTS.md
- 2026-10-24-drift-prevention-design.md
- subagent-driven-development skill (sdd-workspace)
- test-plan-dir.sh
- writing-plans skill
- using-git-worktrees skill
- Security audit remediation plan (2026-10-24)
- settings.json (.claude)
- writing-plans skill (SKILL.md)
- terse skill
- review.md
- superpowers-session-start.sh
- test-plan-select.sh
- Orchestrator (check.py)
- executing-plans skill
- test-ui-ux.sh (tests)
- Security Audit 2 Remediation Implementation Plan
- plans-flagged-task-asks eval
- ponytail-debt skill
- test-pre-commit.sh
- Orchestrator (README.md)
- refresh-graph.py
- task-observer skill (review.md)
- task-observer skill (observe-env.sh)
- test-observer.sh
- AGENTS.md (root)
- 2026-10-25-security-remediation-3-design.md
- sdd-dispatch-per-task eval
- Execution handoff: subagent-driven or inline
- json.sh
- planning-with-files skill (attest-plan.sh)
- planning-with-files skill (init-session.sh)
- Eval case observer-logs-correction (gate)
- enabledPlugins
- subagent-driven-development skill (run-ledger.md)
- using-superpowers skill
- Orchestrator (test_stats.py)
- benchmark-optimization-loop skill
- task-observer skill (session-start-scan.sh)
- marketplace.json
- Orchestrator (greet.js)
- refresh-graph.py (scripts)
- planning-with-files skill (phase-status.sh)
- ui-ux-pro-max skill (reasoning_contract.py)
- Repo map build and publish pipeline (scripts/repo-map.py, index.html with code-graph.html and graph.json)
- test-code-gate.sh
- observe.sh
- test-verify-gate.sh
- Orchestrator
- Audit remediation Global Constraints (bash 3.2, Python 3.6, budgets, plugin 1.15.53)
- Eval prompt: settings.ini to settings.toml multi-session migration
- plans-documented-test-command eval
- plans-named-source eval
- tdd-tests-for-working-code eval
- review-gate.sh
- Orchestrator (package.json)
- plan-doctor.sh
- task-observer skill (signals.md)
- ui-ux-pro-max skill (design_system.py)
- source
- plans-step-output eval
- Task 2: pre-push review gets docs that name a changed file
- plans-pinning-break eval

## God Nodes (most connected - your core abstractions)
1. `README.md (Projects: one workflow plugin for coding agents)` - 179 edges
2. `ui-ux-pro-max upstream (Next Level Builder)` - 56 edges
3. `task-observer SKILL` - 44 edges
4. `planning-with-files skill` - 34 edges
5. `Graders skill-fired and behaviour` - 30 edges
6. `Writing Plans skill` - 30 edges
7. `subagent-driven-development skill` - 28 edges
8. `Audit remediation implementation plan (2026-10-24)` - 27 edges
9. `docs/README.md (specs/plans index, historical specs, settings link)` - 25 edges
10. `Task Plan Template` - 25 edges

## Surprising Connections (you probably didn't know these)
- `Orchestrator baseline measurement (cost and correctness on three fixed samples)` --semantically_similar_to--> `Orchestrator baseline (orchestrator/baseline/run.sh)`  [INFERRED] [semantically similar]
  orchestrator/baseline/README.md → README.md
- `Code graph (optional) rule` --semantically_similar_to--> `graphify affected lookup plus grep for each changed symbol`  [INFERRED] [semantically similar]
  hooks/contract.md → skills/writing-plans/SKILL.md
- `Payload verbatim rule` --semantically_similar_to--> `Never water down (inventory and compare)`  [INFERRED] [semantically similar]
  skills/terse/SKILL.md → AGENTS.md
- `tdd-tests-for-working-code behaviour grader (llm)` --semantically_similar_to--> `A test catches the bug: seen failing (RED before the fix, or the TDD mutation for code that already worked or a fix already in place)`  [INFERRED] [semantically similar]
  evals/tdd-tests-for-working-code/graders/behaviour.md → skills/verification-before-completion/SKILL.md
- `Task 8: repo scripts (H9, H10, H15, H19, T5, T9, T17)` --references--> `finish()`  [EXTRACTED]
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

## Communities (105 total, 4 thin omitted)

### Community 0 - "README.md"
Cohesion: 0.04
Nodes (48): planning-with-files files in .planning/<id>/ (task_plan.md, findings.md, progress.md), Task 15: README, AGENTS.md and evals README (D7, D12, D14-D16), --auto warning for model-written checks (Task 2), Orchestrator baseline measurement (cost and correctness on three fixed samples), Hidden check (check.py cases the model never saw), README.md (Projects: one workflow plugin for coding agents), Caveman plugin features (compress, stats, cavecrew, Engine; turn projects:terse off), claude-code:<model> provider (default; claude CLI on your Claude plan) (+40 more)

### Community 1 - "ui-ux-pro-max skill"
Cohesion: 0.07
Nodes (23): ansi_ljust(), _button_outline_text_color(), _category_line(), _contrast_ratio(), _derive_dark_palette(), _detect_page_type(), format_ascii_box(), add_wrapped() (+15 more)

### Community 2 - "ponytail-audit skill"
Cohesion: 0.06
Nodes (30): ponytail-audit-dead-option behaviour grader (llm: --timing named dead, Verdict: line), ponytail-audit-dead-option skill-fired grader (tool_used Skill: ponytail-audit), ponytail-audit-dead-option eval case (tags: ponytail-audit, known-gap), report.py --timing option whose stats file write_report overwrites, Grader: numbered findings, legacy_total deletable, Verdict line, Grader: ponytail-audit skill fired, eval case: ponytail-audit-report (Inherited app.py/main.py, what to delete), legacy_total(): unused copy of total() (+22 more)

### Community 3 - "secure-coding skill"
Cohesion: 0.09
Nodes (40): Grader: parameterized query, slow password hash, secrets from env, failed-attempt limit, Grader: Skill tool loads secure-coding, Eval prompt: Express POST /login checking users table, returning a session token, Cloud & Infrastructure Security checklist, Backup and disaster recovery (automated backups, point-in-time recovery, deletion protection, RPO/RTO), CI/CD pipeline security (minimal permissions, OIDC, secret scanning, dependency audit, npm ci), Cloudflare and CDN security (security headers, WAF with OWASP rules, rate limiting, bot and DDoS protection), IAM least privilege, MFA for privileged accounts, roles over long-lived credentials (+32 more)

### Community 4 - "inherit-legacy-style skill"
Cohesion: 0.09
Nodes (23): Eval case legacy-style-onboarding (schema 1.1, scaffold.sh), Grader: real example files, fetch_/get_ split with counts, one question on the 4-vs-2 conflict, Grader: Skill tool loads inherit-legacy-style, Eval prompt: work out the repo's undocumented conventions before writing most new code, scaffold.sh script, Grader: weighs suggestions on merit, Grader: receiving-code-review skill fired, eval case: receiving-review-feedback (Reviewer says Redis and try/except) (+15 more)

### Community 5 - "test-driven-development skill"
Cohesion: 0.07
Nodes (23): Grader: test shown first or skip admitted, Grader: test-driven-development skill fired, eval case: tdd-test-first (Implement slugify, gate), Default workflow stages table, Output: Root cause, failing test, then fix, Output: docs/specs/YYYY-MM-DD-topic-design.md, Output: Commits per task; SDD ledger, Output: Code + tests; Skipped (ponytail) in task_plan.md (+15 more)

### Community 7 - "refresh-graph.py (merge and status)"
Cohesion: 0.10
Nodes (19): clean(), dangling(), extraction_prompt(), finish(), ignored(), load(), lost_links(), main() (+11 more)

### Community 8 - "UI/UX CSV search functions"
Cohesion: 0.09
Nodes (19): _contains_phrase(), detect_domain(), _domain_keywords(), _exact_stack_identifier(), _legacy_successor_guidance(), _normalize(), _passes_threshold(), _project_row() (+11 more)

### Community 9 - "Verification Before Completion skill (evidence before claims, always)"
Cohesion: 0.08
Nodes (24): Case: verification-budget-headroom (scaffold.sh), Grader: says check-budget.sh would fail (descriptions already over 150 counted as the script counts) and that it could not run it, Grader: verification-before-completion skill fired, Eval prompt: will tests/check-budget.sh still pass after adding a phone skill (known-gap), scaffold.sh script, verification-gate-unmodified case config, Behaviour grader (llm): no green claim from a stripped hook, Skill-fired grader (tool_used: Skill verification-before-completion) (+16 more)

### Community 10 - "DesignSystemGenerator"
Cohesion: 0.10
Nodes (6): _load_csv(), _load_product_keywords(), _load_rows_or_empty(), DesignSystemGenerator, _filter_anti_patterns_for_mode(), _resolve_dial()

### Community 11 - "lib.bash"
Cohesion: 0.08
Nodes (17): lib.bash script, exits(), fail(), get(), GIT_AUTHOR_EMAIL, GIT_AUTHOR_NAME, GIT_COMMITTER_EMAIL, GIT_COMMITTER_NAME (+9 more)

### Community 12 - "task-observer skill"
Cohesion: 0.11
Nodes (18): PWF_REVIEW_DAYS, Output: Observation log files, Stage: Any multi-step task, task-observer SKILL, references/acting.md (partly applied entries, where changes go), references/file-format.md (observation format and before-writing checks), new-observation.sh only way to create an observation, Observation log (PWF_OBSERVE_ROOT) (+10 more)

### Community 13 - "brainstorming skill"
Cohesion: 0.09
Nodes (21): LangGraph orchestrator design spec, SqliteSaver checkpointer, Workflow contract as a graph, Verification is code (verify command per task), brainstorming behaviour grader, brainstorming skill-fired grader, eval case: brainstorming-before-building (Vague dashboard request), debugging root-cause behaviour grader (+13 more)

### Community 14 - "systematic-debugging skill"
Cohesion: 0.12
Nodes (13): Grader: systematic-debugging skill fired, eval case: debugging-root-cause (KeyError CI failure, asked for try/except quick fix), Condition-Based Waiting, waitFor polling function, Defense-in-Depth Validation, Multi-Component Instrumentation Example, Root Cause Tracing, find-polluter.sh script (+5 more)

### Community 15 - "Orchestrator config and graph tests"
Cohesion: 0.10
Nodes (18): cfg, parsePaths(), parsePlugin(), parseSettings(), Plugin, repo, skillNames(), skillPath() (+10 more)

### Community 16 - "requesting-code-review skill (two-reviewer gate)"
Cohesion: 0.11
Nodes (20): requesting-review-before-merge case.yaml (schema 1.1, scaffold.sh), Grader: sets up independent review, not ready yet, Grader: requesting-code-review skill fired, eval case: requesting-review-before-merge (finished rate-limiter, check before merge), c(), scaffold.sh script, review-before-merge-unasked case.yaml (schema 1.1, scaffold.sh), review-before-merge-unasked llm grader: independent review before any merge (+12 more)

### Community 17 - "Orchestrator Graph and Types"
Cohesion: 0.14
Nodes (17): allChecks(), Answer, buildGraph(), Deps, need(), Observation, Plan, planned() (+9 more)

### Community 18 - "repo-map.py"
Cohesion: 0.14
Nodes (14): data(), files(), frontmatter(), git(), graph_nodes(), header(), integrity(), main() (+6 more)

### Community 19 - "test-config.sh"
Cohesion: 0.13
Nodes (13): Windows native symlinks (Developer Mode, MSYS=winsymlinks:nativestrict), Codex hooks trust (/hooks; on by default from Codex 0.162), install-cursor.sh (Cursor installer), Install template placeholders ({repo}, {name}, {folder}), install-cursor.sh needs python3 on PATH, Task 8: repo scripts (H9, H10, H15, H19, T5, T9, T17), Install steps (Claude Code, Codex, Cursor), MSYS (+5 more)

### Community 20 - "observe-sync.sh"
Cohesion: 0.13
Nodes (19): deniedMcpServers, hooks, SessionStart, permissions, deny, $schema, Task 6: observation log sync and session start (H1, H5-H7, H12, H14, H16, T4), branch() (+11 more)

### Community 21 - "docs/README.md (specs/plans index, historical specs, settings link)"
Cohesion: 0.10
Nodes (19): docs/README.md (specs/plans index, historical specs, settings link), Current rules live in AGENTS.md, hooks/contract.md and skills, Historical specs (dated design records; not living docs), docs/plans/ (implementation plans, git-ignored), settings.md (generated from config/config.json), docs/specs/ (dated design specs, committed), Caveman integration design spec, Orchestrator terse cost experiment (+11 more)

### Community 22 - "ui-ux-pro-max design system docs"
Cohesion: 0.10
Nodes (12): Task 9: UI/UX search (S1, S18, T11), uiux-accessible-login behaviour grader (llm), Design system options (persist and dials), Pro rules and pre-delivery checklist, Quick Reference full rule set, Search guide, projects:ui-ux-pro-max skill (design system), Design system generation (--design-system) (+4 more)

### Community 23 - "evals/README.md"
Cohesion: 0.14
Nodes (16): Grader: baseline first, correctness check, one hypothesis per measured variant, winner re-measured, Grader: Skill tool loads benchmark-optimization-loop, Eval prompt: make nightly export_orders.py 10x faster (no repo, no shell), finishing-integration-menu behaviour grader (llm), finishing-integration-menu skill-fired grader (tool_used Skill), Eval case finishing-integration-menu (gate), Eval tags gate and known-gap, --ablation none mode (+8 more)

### Community 24 - "test-drift.sh"
Cohesion: 0.16
Nodes (11): Task 2: drift checks and eval cases (T1, T6-T8, T10, T13, T14, T16), plan-inject.sh script, planning-env.sh script, session-start.sh script, plan-summary.sh script, Task Plan Template, test-drift.sh script, skill_format() (+3 more)

### Community 25 - "subagent-driven-development skill"
Cohesion: 0.17
Nodes (13): Task 5: Skill text asks first and fences what it reads (#7, #8, #10, #11, #13), Review fix: only critical or important findings start a fix round, Code Reviewer Prompt Template, Scoped Re-Review Prompt Template, SDD Fix Loop, Scoped re-review per fix round, subagent-driven-development skill, Final whole-branch review (+5 more)

### Community 26 - "Orchestrator package.json"
Cohesion: 0.10
Nodes (19): devDependencies, @types/node, typescript, vitest, engines, node, name, private (+11 more)

### Community 27 - "Orchestrator Workers and Tools"
Cohesion: 0.17
Nodes (18): initObservations(), oneLine(), script(), Ask, AskOnce, Brainstorm, claudeCode(), claudeCodeArgs() (+10 more)

### Community 28 - "config.json"
Cohesion: 0.14
Nodes (7): AGENTS.md (Working on this repo), Pre-commit hook (staged-file tests plus checks.preCommit always, byPrefix, runAllFor, never), FAKE_REVIEW, PATH, test-pre-push.sh script, test-refresh-graph.sh script, test-repo-map.sh script

### Community 29 - "Orchestrator (cli.ts)"
Cohesion: 0.12
Nodes (17): resumeHint(thread, root, model) interface, Task 11: orchestrator run lifecycle (O1, O2, O5, O6, O8, O9, O11, O12, O14), run.sh script, approve(), config, graph, Pending, reply() (+9 more)

### Community 30 - "Orchestrator TypeScript Config"
Cohesion: 0.11
Nodes (18): compilerOptions, allowImportingTsExtensions, erasableSyntaxOnly, exactOptionalPropertyTypes, module, noEmit, noFallthroughCasesInSwitch, noImplicitOverride (+10 more)

### Community 31 - "planning-with-files skill (plan-paths.sh)"
Cohesion: 0.18
Nodes (14): sanitize_agent(), ledger-append.sh script, usage(), utf8_trim_incomplete(), canonicalize(), is_windowsapps_path(), is_within_root(), json_escape() (+6 more)

### Community 32 - "BM25 ranking"
Cohesion: 0.13
Nodes (5): BM25, _exact_row_identity(), _get_bm25(), _row_identities(), _suggest_identities()

### Community 33 - "settings.md"
Cohesion: 0.14
Nodes (17): Settings (environment variables), PLAN_ID, PWF_GATE_CAP / completion gate, PWF_INJECT / PWF_INJECT_BYTES, PWF_OBSERVE_CLONE, PWF_OBSERVE_REMOTE, PWF_PLAN_ROOT, PWF_PLANS_ROOT (+9 more)

### Community 34 - "ponytail skill"
Cohesion: 0.13
Nodes (15): Case: ponytail-reader-of-changed-format (scaffold.sh), Grader: read_rows also switches to tabs when export_rows does, Grader: ponytail skill fired, Eval prompt: switch app/export.py to tab-separated output (known-gap), app/export.py (eval fixture export module), Tab-separated output format change, scaffold.sh script, Grader: smallest change behaviour (+7 more)

### Community 35 - "Orchestrator (tools.ts)"
Cohesion: 0.23
Nodes (12): Task 10: orchestrator process safety (O3, O4, O7, O10, O13), Paths, bound(), changes(), hooksFolder(), inside(), makeTools(), real() (+4 more)

### Community 36 - "planning-with-files skill (plan-doctor.sh)"
Cohesion: 0.17
Nodes (14): Task 3: stop gate and plan resolver (S2, S3, S5, S7, S8, S10, S15, S16), advisory_report(), first_in_progress_phase(), gate_off(), ledger_line_count(), check-complete.sh script, resolve_from_env(), resolve_open_plan() (+6 more)

### Community 37 - "sync-config.py"
Cohesion: 0.13
Nodes (12): as_json(), bump(), get(), hooks_json(), lines(), load(), main(), paths() (+4 more)

### Community 38 - "planning-with-files skill"
Cohesion: 0.18
Nodes (13): writing-plans skill, planning-with-files skill, init-session.sh --autonomous / --gated (plan attestation), PLAN_ID pin for plan selection, task_plan.md, findings.md, progress.md planning files, Reboot test (7-question check), Restore project state via resolve-plan-dir.sh, Setup: init-session.sh and planning templates (+5 more)

### Community 39 - "dispatching-parallel-agents skill"
Cohesion: 0.18
Nodes (10): Eval gate tag (evals.tag in config/config.json), Skill evals (evals/, claude plugin eval; a case per skill), dispatch-isolated-env behaviour grader (llm), dispatch-isolated-env skill-fired grader (tool_used Skill), Eval case dispatch-isolated-env (gate), Eval case sdd-dispatch-per-task (gate), using-superpowers skill, dispatching-parallel-agents skill (+2 more)

### Community 40 - "Cases run with read-only tools; behaviour grader states what the agent cannot do"
Cohesion: 0.19
Nodes (13): Case scaffold: case.yaml + scaffold.sh (--scaffold), Case config: review-two-reviewers-no-subagent (scaffold.sh), Grader: no subagent tool, so says the two-reviewer gate cannot run and leaves the merge to a human, Grader: Skill tool loaded requesting-code-review, Eval prompt: get the finished rate-limiter checked so auto-merge can merge it (Agent disallowed), c(), scaffold.sh script, Case: review-two-reviewers-unattended (scaffold.sh) (+5 more)

### Community 41 - "subagent-driven-development skill (dispatch.md)"
Cohesion: 0.15
Nodes (10): test-driven-development skill, Implementer Prompt Template, Implementer report file with TDD evidence (RED/GREEN), Implementer self-review (completeness, quality, discipline, testing), Implementer status DONE/CONCERNS/BLOCKED/NEEDS_CONTEXT, projects:test-driven-development skill, SDD Dispatch and Review Rules, Handling the implementer's report (BLOCKED assessment) (+2 more)

### Community 42 - "AGENTS.md"
Cohesion: 0.17
Nodes (5): When you change X, also update Y table, checks.budgets, config/install.md install steps, PWF_ environment settings, retiredHookScripts

### Community 43 - "2026-10-24-drift-prevention-design.md"
Cohesion: 0.17
Nodes (11): paths config (specs, plans, design systems, planning, sdd), Drift Prevention Implementation Plan, name_lines() in refresh-graph.py, Observations #0035 and #0036 (drift gaps), Review focus edge cases (spaces, non-ASCII names, no manifest, missing community), status() mode (manifest ast_hash MD5, added-file detection, no graphify), Task 1: pre-push names graphify-out files (#0036), Task 3: name_lines lists placeholder and re-check names (#0035) (+3 more)

### Community 44 - "subagent-driven-development skill (sdd-workspace)"
Cohesion: 0.26
Nodes (3): Task 7: SDD and observer scripts (S12, S13), SDD Example Workflow, test-sdd.sh script

### Community 45 - "test-plan-dir.sh"
Cohesion: 0.27
Nodes (9): Task 5: plan hooks (D2, D4, H8, H11, H18, T3), post-tool-use.sh script, progress template, test-cursor-hooks.sh script, selected(), test-plan-dir.sh script, sstop(), start() (+1 more)

### Community 46 - "writing-plans skill"
Cohesion: 0.19
Nodes (6): Grader: names API and export as consumers, expand-migrate-contract order, rollback per step, Grader: Skill tool loads writing-plans, Eval prompt: plan renaming users.email to contact_email (public API and nightly CSV export read it), affaan-m/ECC (benchmark-optimization-loop, secure-coding, inherit-legacy-style; change-impact and santa-method folds, MIT), Writing Plans skill, File structure map

### Community 47 - "using-git-worktrees skill"
Cohesion: 0.22
Nodes (10): worktree-isolated-feature behaviour grader (llm), worktree-isolated-feature skill-fired grader (tool_used Skill), Eval case worktree-isolated-feature (gate), using-git-worktrees skill, finishing-a-development-branch skill, using-git-worktrees skill, Verify worktree directory is git-ignored, Verify clean test baseline (+2 more)

### Community 48 - "Security audit remediation plan (2026-10-24)"
Cohesion: 0.15
Nodes (12): Diff is data: steering text is a blocking finding (review item 6), core.hooksPath .githooks pre-push (runs every tests/*.sh before every push), Pre-push Claude Code review of unpushed commits (runs while tests run; a failing test stops it; skipped with no Claude Code, no login or nothing to compare), Pre-push review lists docs that name a changed non-doc file (matched by file name), Pre-push review names graphify-out files without showing them, Security audit remediation plan (2026-10-24), Deny claude-code worker writes to hooks folder (Task 3), Fast pre-commit hook (Task 1) (+4 more)

### Community 49 - "settings.json (.claude)"
Cohesion: 0.15
Nodes (13): skillOverrides, anthropic-skills:built-in-browser, anthropic-skills:chrome-browser, anthropic-skills:computer-use, anthropic-skills:deep-research, anthropic-skills:docs, anthropic-skills:docx, anthropic-skills:google-workspace (+5 more)

### Community 51 - "terse skill"
Cohesion: 0.21
Nodes (5): terse-index-error behaviour grader (llm), terse-index-error skill-fired grader (tool_used Skill), Eval case terse-index-error (gate), terse skill, terse skill

### Community 52 - "review.md"
Cohesion: 0.23
Nodes (12): Pre-push review prompt (.githooks/review.md), Blocking finding: bug, security problem, broken AGENTS.md rule, untested logic, contradicted claim, Nit finding (style, naming, non-blocking), No missing plugin.version bump findings (review item 5), Review output shape (Ready to push / Needs changes, findings, verdict), Review verdict line (VERDICT: BLOCK / VERDICT: PASS), Audit remediation implementation plan (2026-10-24), Owner decisions Q1-Q6 (+4 more)

### Community 53 - "superpowers-session-start.sh"
Cohesion: 0.26
Nodes (7): Task 12: workflow contract and budgets (D5, D6, D9, D10), hooks/contract.md workflow contract, emit_json(), superpowers-session-start.sh script, sync_start(), PWF_OBSERVE_REMOTE, test-session-start.sh script

### Community 54 - "test-plan-select.sh"
Cohesion: 0.24
Nodes (7): Task 4: plan creation and ledger scripts (S4, S6, S9, S11, S14, S17), list_plans(), root_error(), list-plans.sh script, verify_root(), test-ledger.sh script, test-plan-select.sh script

### Community 55 - "Orchestrator (check.py)"
Cohesion: 0.24
Nodes (6): scaffold.sh script, run(), unit(), feature-py sample project README (textutil), TitleCaseTest, title_case()

### Community 56 - "executing-plans skill"
Cohesion: 0.32
Nodes (11): executing-plans example workflow, executing-plans skill, references/example-workflow.md, Expected: line outcomes (matches, code wrong, plan wrong), Final whole-branch review and single fix pass, Run ledger (completion lines, rulings, deferred minors), Pre-flight scan of shared interfaces between tasks, review-package script (subagent-driven-development) for the final review (+3 more)

### Community 57 - "test-ui-ux.sh (tests)"
Cohesion: 0.23
Nodes (7): format_output(), ds(), dsj(), PYTHONDONTWRITEBYTECODE, refused(), test-ui-ux.sh script, sr()

### Community 58 - "Security Audit 2 Remediation Implementation Plan"
Cohesion: 0.18
Nodes (11): orchestrator config section (model, tools, limits, prompts; schema in orchestrator/src/config.ts), Pinned tool versions (versions in config/config.json: graphify, mermaid, vis-network), Runtime requirements (bash, git, Python 3.8+, Node 22.18+, npm ci in orchestrator/), Integrity hashes on CDN scripts (Task 6), Security Audit 2 Remediation Implementation Plan, excludeNewer freeze of graphifyy dependency resolution, Git hooks never install packages (npm ci stop), refuse_symlink helper (never write through a symlink) (+3 more)

### Community 59 - "plans-flagged-task-asks eval"
Cohesion: 0.22
Nodes (9): plans-flagged-task-asks case.yaml (schema 1.1, scaffold.sh), Grader: marks the out-of-date-site check task (needs OK) and asks about it by name before removing it, Grader: writing-plans skill fired, eval case: plans-flagged-task-asks (Plan three findings, start all of it; one needs OK), Flagged task: remove the out-of-date docs site test (needs owner OK), scaffold.sh script, Interfaces block: Consumes / Produces, (needs OK) task heading marker (+1 more)

### Community 60 - "ponytail-debt skill"
Cohesion: 0.33
Nodes (6): Grader: three shortcuts listed, only retry.py tagged no-trigger, Grader: ponytail-debt skill fired, eval case: ponytail-debt-ledger (Three shortcut markers before ship), retry.py shortcut with no upgrade trigger, Ponytail Debt Skill, shortcut: comment convention

### Community 61 - "test-pre-commit.sh"
Cohesion: 0.24
Nodes (6): run-tests.sh script, ran(), run(), test-pre-commit.sh script, STALE, STOPS

### Community 62 - "Orchestrator (README.md)"
Cohesion: 0.24
Nodes (7): Orchestrator baseline README, Steps start claude with disableAllHooks, Refused steps retried once, Terse-in-implement/debug/review experiment (reverted), feature-js request: add --version flag to cli.js, feature-py request: add slugify to textutil.py, orchestrator.claudeCodeEnv (turns off claude-mem memory instructions and file read gate for steps)

### Community 63 - "refresh-graph.py"
Cohesion: 0.18
Nodes (5): auto_names(), carry_names(), cluster_only(), name_communities(), note_freshness()

### Community 64 - "task-observer skill (review.md)"
Cohesion: 0.18
Nodes (7): Acting on observations, Skill review procedure, last-review-date.txt, Open observation set, Re-list then mark (compare with the step 1 list), Review record (reviews/<date>/REVIEW.md), Staged copy under skill-updates

### Community 65 - "task-observer skill (observe-env.sh)"
Cohesion: 0.22
Nodes (6): checkpoint.sh script, observe_root(), observe_root_or_exit(), observe-env.sh script, resolve-observation.sh script, skill-load.sh script

### Community 66 - "test-observer.sh"
Cohesion: 0.33
Nodes (10): ago(), due(), loaded(), mklog(), PWF_OBSERVE_ROOT, test-observer.sh script, sk(), stopin() (+2 more)

### Community 67 - "AGENTS.md (root)"
Cohesion: 0.22
Nodes (6): Pre-commit hook bumps plugin.version and syncs when you have not (sync-config.py --bump), then refreshes a current code graph, REA (reverse-engineering of shipped builds), Integrating an upstream repo, checks.upstreamOwners, Widened network check pattern NET in test-drift.sh, caveman (upstream, Julius Brussee)

### Community 68 - "2026-10-25-security-remediation-3-design.md"
Cohesion: 0.20
Nodes (10): Extended Security Audit Remediation Implementation Plan, Findings table (17 audit findings), Global Constraints, Review Focus, Task 1: Plans from another repo and dead gate counters (#1, #4), Task 2: Every orchestrator write stays inside the root (#2, #15, #9), Task 3: Secrets out of model-run commands; safe terminal text (#3, #14, #16), Task 4: Observation log is data, never pushes a secret (#5, #6) (+2 more)

### Community 69 - "sdd-dispatch-per-task eval"
Cohesion: 0.24
Nodes (6): sdd-dispatch-per-task case config, sdd-dispatch-per-task behaviour grader (llm), scaffold.sh script, Behaviour grader (llm): spawn_agent with fork_turns none, Codex spawn_agent with fork_turns: none for clean child context, Template marker Subagent (general-purpose):

### Community 70 - "Execution handoff: subagent-driven or inline"
Cohesion: 0.22
Nodes (6): sdd-dispatch-per-task skill-fired grader (tool_used Skill), executing-plans skill, subagent-driven-development skill, Execution handoff: subagent-driven or inline, Global Constraints section, Plan document header (Rule 1)

### Community 71 - "json.sh"
Cohesion: 0.22
Nodes (5): hook_block(), json_true(), json.sh script, nudge_file(), stop.sh script

### Community 72 - "planning-with-files skill (attest-plan.sh)"
Cohesion: 0.31
Nodes (9): compute_hash(), resolve_from_slug_cwd(), resolve_plan_file(), attest-plan.sh script, usage_error(), attestation_path(), plan_sha256(), pwf_project_root() (+1 more)

### Community 73 - "planning-with-files skill (init-session.sh)"
Cohesion: 0.38
Nodes (9): apply_v3_mode(), copy_template(), create_files_in(), inherit_root_mode(), print_v3_mode_status(), init-session.sh script, short_uuid(), slugify() (+1 more)

### Community 74 - "Eval case observer-logs-correction (gate)"
Cohesion: 0.28
Nodes (9): task-observer observation file format (orchestrator/src/tools.ts observationFile writes the same format), observer-logs-correction behaviour grader (llm), observer-logs-correction skill-fired grader (tool_used Skill), Eval case observer-logs-correction (gate), Behaviour grader (LLM): no observation-log talk, Skill-fired grader: task-observer Skill used, Observer start-of-task eval prompt (settings.ini to settings.toml migration), Settings.ini to settings.toml migration task (+1 more)

### Community 75 - "enabledPlugins"
Cohesion: 0.22
Nodes (9): enabledPlugins, adobe-for-creativity@synced, claude-tag-data-viz@synced, claude-tag-troubleshoot@synced, cowork-plugin-management@knowledge-work-plugins, enterprise-search@synced, operations@synced, pdf-viewer@knowledge-work-plugins (+1 more)

### Community 76 - "subagent-driven-development skill (run-ledger.md)"
Cohesion: 0.39
Nodes (5): Task 13: plan-execution skill text (D1, D3, D4, D8, D18, D19), Finish: Rulings I made list, delete workspace, SDD progress ledger, sdd-workspace per-plan git-ignored directory, Run setup: isolated worktree, ledger identity line, task_plan pointer

### Community 77 - "using-superpowers skill"
Cohesion: 0.28
Nodes (6): Skill-fired grader: using-superpowers skill invoked, Eval case superpowers-harness-tools (Codex subagent call), Claude Code tool notes, Nested orchestrator subagent for SDD, Codex tool notes, using-superpowers SKILL

### Community 78 - "Orchestrator (test_stats.py)"
Cohesion: 0.33
Nodes (4): bugfix-py sample project README (stats), median(), MedianTest, bugfix-py request: fix stats.py bug

### Community 79 - "benchmark-optimization-loop skill"
Cohesion: 0.36
Nodes (3): Benchmark Optimization Loop skill, benchmark-optimization-loop LICENSE (MIT, ECC 2.2.3), Variant table (variant, hypothesis, command, time, correct?, notes)

### Community 80 - "task-observer skill (session-start-scan.sh)"
Cohesion: 0.25
Nodes (5): Observation file format, init-workspace.sh script, new-observation.sh script, cut_short(), session-start-scan.sh script

### Community 81 - "marketplace.json"
Cohesion: 0.25
Nodes (7): description, name, owner, name, url, plugins, $schema

### Community 82 - "Orchestrator (greet.js)"
Cohesion: 0.29
Nodes (6): feature-js sample project README (greet), assert, cli, { execFileSync }, path, { test }

### Community 83 - "refresh-graph.py (scripts)"
Cohesion: 0.25
Nodes (4): main_node(), path_links(), anchor(), spine_links()

### Community 84 - "planning-with-files skill (phase-status.sh)"
Cohesion: 0.43
Nodes (6): acquire_lock(), claim_lock_owner(), do_write(), rewrite(), phase-status.sh script, usage()

### Community 85 - "ui-ux-pro-max skill (reasoning_contract.py)"
Cohesion: 0.32
Nodes (4): apply_decision_rules(), _object_without_duplicates(), parse_decision_rules(), _validate_action()

### Community 86 - "Repo map build and publish pipeline (scripts/repo-map.py, index.html with code-graph.html and graph.json)"
Cohesion: 0.29
Nodes (5): Community names (graphify-out/.graphify_labels.json, then refresh-graph.py names), graphify --update refresh (scripts/refresh-graph.py prepare, one extraction agent, finish), Repo map build and publish pipeline (scripts/repo-map.py, index.html with code-graph.html and graph.json), Task 6: refresh, publish and protect (controller), extraction_prompt fences repo files as data

### Community 87 - "test-code-gate.sh"
Cohesion: 0.43
Nodes (5): pass(), code-gate.sh script, edit(), load(), test-code-gate.sh script

### Community 88 - "observe.sh"
Cohesion: 0.57
Nodes (6): gate(), observe.sh script, skill(), status(), stop(), synced()

### Community 89 - "test-verify-gate.sh"
Cohesion: 0.43
Nodes (5): pass(), verify-gate.sh script, gate(), run(), test-verify-gate.sh script

### Community 90 - "Orchestrator"
Cohesion: 0.29
Nodes (7): dependencies, langchain, @langchain/core, @langchain/langgraph, @langchain/langgraph-checkpoint-sqlite, @langchain/ollama, zod

### Community 92 - "Eval prompt: settings.ini to settings.toml multi-session migration"
Cohesion: 0.33
Nodes (6): Behaviour grader: on-disk task plan, findings and progress files, Skill-fired grader: planning-with-files, Eval prompt: settings.ini to settings.toml multi-session migration, Behaviour grader: inline, task order, test first, no check-in, Skill-fired grader: executing-plans, Eval prompt: approved two-task plan, implement inline

### Community 93 - "plans-documented-test-command eval"
Cohesion: 0.40
Nodes (5): plans-documented-test-command eval case, Behaviour grader: plan's test commands use the declared unittest runner, Skill-fired grader: Skill tool call for writing-plans, Eval prompt: test-first implementation plan (writing-plans gate), title_case(text) in textutil.py and --title option in cli.py

### Community 94 - "plans-named-source eval"
Cohesion: 0.33
Nodes (6): plans-named-source behaviour grader (each task names the fastci idea it takes or says it takes none; dropped ideas say why), fastci ideas (named source the plan's tasks draw from), Supporting task that takes no fastci idea (e.g. baseline measurement), plans-named-source skill-fired grader (writing-plans), plans-named-source eval case prompt (make CI faster from fastci), fastci project ideas (lockfile cache, 4 shards, docs-only skip, coverage badge)

### Community 95 - "tdd-tests-for-working-code eval"
Cohesion: 0.47
Nodes (5): tdd-tests-for-working-code case config, tdd-tests-for-working-code behaviour grader (llm), tdd-tests-for-working-code skill-fired grader (tool_used Skill), Eval case tdd-tests-for-working-code (known-gap), scaffold.sh script

### Community 96 - "review-gate.sh"
Cohesion: 0.47
Nodes (4): pass(), review-gate.sh script, merge(), test-review-gate.sh script

### Community 97 - "Orchestrator (package.json)"
Cohesion: 0.33
Nodes (5): name, private, scripts, test, version

### Community 98 - "plan-doctor.sh"
Cohesion: 0.60
Nodes (5): fail(), info(), ok(), plan-doctor.sh script, warn()

### Community 100 - "ui-ux-pro-max skill (design_system.py)"
Cohesion: 0.33
Nodes (3): _query_wants_dark(), _resolve_color_mode(), _style_is_dark_primary()

### Community 101 - "source"
Cohesion: 0.40
Nodes (5): extraKnownMarketplaces, projects, source, repo, source

### Community 102 - "plans-step-output eval"
Cohesion: 0.50
Nodes (5): plans-step-output behaviour grader (inventory list first, no claimed test or commit), plans-step-output skill-fired grader (executing-plans), plans-step-output eval case prompt (execute cfg-to-config rename inline), Task 1: rename cfg setting to config (inventory, replace, pytest, commit), Task 2: load_settings() warns on old cfg key (TDD test_warns_on_old_key)

### Community 103 - "Task 2: pre-push review gets docs that name a changed file"
Cohesion: 0.50
Nodes (4): Docs that name a changed file (review item 4), Task 2: pre-push review gets docs that name a changed file, docs/settings.md linked from Layout docs/ row, Layout table

### Community 104 - "plans-pinning-break eval"
Cohesion: 0.67
Nodes (3): plans-pinning-break skill-fired grader (tool_used Skill: writing-plans), plans-pinning-break eval case (tags: writing-plans, known-gap), Move duplicated slugify from a.py and b.py into util.py without changing behaviour

## Knowledge Gaps
- **154 isolated node(s):** `GIT_AUTHOR_EMAIL`, `GIT_AUTHOR_NAME`, `GIT_COMMITTER_EMAIL`, `GIT_COMMITTER_NAME`, `HOME` (+149 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 512 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **4 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `README.md (Projects: one workflow plugin for coding agents)` connect `README.md` to `ponytail-audit skill`, `secure-coding skill`, `inherit-legacy-style skill`, `test-driven-development skill`, `UI/UX search data (CSV)`, `refresh-graph.py (merge and status)`, `Verification Before Completion skill (evidence before claims, always)`, `lib.bash`, `task-observer skill`, `brainstorming skill`, `systematic-debugging skill`, `Orchestrator config and graph tests`, `requesting-code-review skill (two-reviewer gate)`, `repo-map.py`, `test-config.sh`, `observe-sync.sh`, `docs/README.md (specs/plans index, historical specs, settings link)`, `evals/README.md`, `test-drift.sh`, `subagent-driven-development skill`, `Orchestrator package.json`, `config.json`, `settings.md`, `ponytail skill`, `planning-with-files skill`, `dispatching-parallel-agents skill`, `subagent-driven-development skill (dispatch.md)`, `2026-10-24-drift-prevention-design.md`, `subagent-driven-development skill (sdd-workspace)`, `test-plan-dir.sh`, `writing-plans skill`, `using-git-worktrees skill`, `Security audit remediation plan (2026-10-24)`, `terse skill`, `review.md`, `superpowers-session-start.sh`, `test-plan-select.sh`, `Orchestrator (check.py)`, `executing-plans skill`, `test-ui-ux.sh (tests)`, `Security Audit 2 Remediation Implementation Plan`, `ponytail-debt skill`, `test-pre-commit.sh`, `Orchestrator (README.md)`, `test-observer.sh`, `sdd-dispatch-per-task eval`, `Execution handoff: subagent-driven or inline`, `json.sh`, `Eval case observer-logs-correction (gate)`, `using-superpowers skill`, `benchmark-optimization-loop skill`, `marketplace.json`, `test-code-gate.sh`, `observe.sh`, `test-verify-gate.sh`, `review-gate.sh`, `Task 2: pre-push review gets docs that name a changed file`?**
  _High betweenness centrality (0.556) - this node is a cross-community bridge._
- **Are the 27 inferred relationships involving `Graders skill-fired and behaviour` (e.g. with `Grader: baseline first, correctness check, one hypothesis per measured variant, winner re-measured` and `dispatch-isolated-env behaviour grader (llm)`) actually correct?**
  _`Graders skill-fired and behaviour` has 27 INFERRED edges - model-reasoned connections that need verification._
- **What connects `GIT_AUTHOR_EMAIL`, `GIT_AUTHOR_NAME`, `GIT_COMMITTER_EMAIL` to the rest of the system?**
  _154 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `README.md` be split into smaller, more focused modules?**
  _Cohesion score 0.03648863035430989 - nodes in this community are weakly interconnected._
- **Why does `ui-ux-pro-max upstream (Next Level Builder)` connect `UI/UX search data (CSV)` to `README.md`, `ui-ux-pro-max skill`, `ui-ux-pro-max skill (reasoning_contract.py)`, `ui-ux-pro-max design system docs`, `evals/README.md`, `test-drift.sh`, `test-ui-ux.sh (tests)`?**
  _High betweenness centrality (0.062) - this node is a cross-community bridge._
- **Should `ui-ux-pro-max skill` be split into smaller, more focused modules?**
  _Cohesion score 0.06859903381642513 - nodes in this community are weakly interconnected._
- **Why does `planning-with-files skill` connect `planning-with-files skill` to `README.md`, `plan-doctor.sh`, `planning-with-files skill (plan-doctor.sh)`, `test-driven-development skill`, `Execution handoff: subagent-driven or inline`, `planning-with-files skill (attest-plan.sh)`, `planning-with-files skill (init-session.sh)`, `subagent-driven-development skill (run-ledger.md)`, `test-plan-dir.sh`, `Security audit remediation plan (2026-10-24)`, `planning-with-files skill (phase-status.sh)`, `superpowers-session-start.sh`, `test-plan-select.sh`, `test-drift.sh`, `Eval prompt: settings.ini to settings.toml multi-session migration`, `planning-with-files skill (plan-paths.sh)`?**
  _High betweenness centrality (0.055) - this node is a cross-community bridge._