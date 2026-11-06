# Graph Report - Projects  (2026-11-06)

## Corpus Check
- cluster-only mode — file stats not available

## Summary
- 1578 nodes · 3155 edges · 84 communities (79 shown, 5 thin omitted)
- Extraction: 91% EXTRACTED · 9% INFERRED · 0% AMBIGUOUS · INFERRED: 274 edges (avg confidence: 0.85)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `0a0a450b`
- Check it: `python3 scripts/refresh-graph.py status`; refresh it: `python3 scripts/refresh-graph.py prepare` (README.md, section Using it with graphify). `graphify update .` marks changed docs current without re-reading them.

## Community Hubs (Navigation)
- json.sh
- systematic-debugging skill
- refresh-graph.py (merge and status)
- ui-ux-pro-max skill (design_system.py)
- Orchestrator (README.md)
- UI/UX CSV search functions
- secure-coding skill
- test-driven-development and code review (skills, contract, review evals)
- settings.json
- writing-plans skill
- UI/UX search data (CSV)
- Review dispatch: SDD fix loop and code-reviewer
- evals/README.md
- task-observer skill (SKILL.md)
- Verification Before Completion skill (evidence before claims, always)
- Orchestrator package.json
- Inherit Legacy Style skill
- observe.sh
- requesting-code-review skill and merge-review evals
- Orchestrator config and graph tests
- Orchestrator Graph and Types
- repo-map.py
- lib.bash
- Planning hooks (plan-inject, stop, session-start)
- Orchestrator (cli.ts)
- planning-with-files skill (plan-paths.sh)
- DesignSystemGenerator
- Orchestrator Workers and Tools
- Codex tools reference and subagent evals
- ui-ux-pro-max design system docs
- Orchestrator TypeScript Config
- ponytail-audit skill
- README.md
- planning-with-files skill
- test-ui-ux.sh (tests)
- ponytail-review skill
- planning-with-files skill (SKILL.md)
- task-observer skill (review.md)
- Case scaffold: case.yaml + scaffold.sh (--scaffold)
- 2026-10-24-drift-prevention-design.md
- test-plan-dir.sh
- dispatching-parallel-agents skill
- pre-push
- Orchestrator (tools.ts)
- test-observer.sh (tests)
- BM25 ranking
- subagent-driven-development skill (sdd-workspace)
- settings.md
- subagent-driven-development skill (run-ledger.md)
- ponytail skill
- terse skill
- finishing-a-development-branch skill
- subagent-driven-development skill (dispatch.md)
- docs layout and dated specs
- review.md
- 2026-10-24-audit-remediation-design.md
- benchmark-optimization-loop skill
- using-git-worktrees skill
- executing-plans skill
- planning-with-files skill (init-session.sh)
- test-drift.sh
- 2026-10-25-security-remediation-3-design.md
- Execution handoff: subagent-driven or inline
- task-observer scripts (observe-env.sh)
- 2026-10-24-security-remediation-design.md
- ponytail-debt skill
- receiving-code-review skill
- planning-with-files skill (phase-status.sh)
- 2026-10-25-security-remediation-2-design.md
- test-code-gate.sh
- test-verify-gate.sh
- Orchestrator
- planning-with-files skill (loop.md)
- Eval prompt: settings.ini to settings.toml multi-session migration
- plans-named-source eval
- review-gate.sh
- planning-with-files skill (check-complete.sh)
- observer-start-of-task eval
- ponytail-review-verdict eval
- 2026-10-16-caveman-integration-design.md
- 2026-10-14-unified-plugin-design.md
- task-observer skill (signals.md)
- 2026-10-16-skill-format-design.md

## God Nodes (most connected - your core abstractions)
1. `ui-ux-pro-max upstream (Next Level Builder)` - 55 edges
2. `task-observer SKILL` - 47 edges
3. `planning-with-files skill` - 34 edges
4. `Writing Plans skill` - 30 edges
5. `Graders skill-fired and behaviour` - 29 edges
6. `Audit remediation implementation plan (2026-10-24)` - 27 edges
7. `subagent-driven-development skill` - 26 edges
8. `Task Plan Template` - 25 edges
9. `docs/README.md (specs/plans index, historical specs, settings link)` - 25 edges
10. `Requesting Code Review Skill` - 21 edges

## Surprising Connections (you probably didn't know these)
- `Grader: smallest change behaviour` --semantically_similar_to--> `Phase 4: Implementation (failing test, single fix, verify)`  [INFERRED] [semantically similar]
  evals/ponytail-smallest-change/graders/behaviour.md → skills/systematic-debugging/SKILL.md
- `Task 8: repo scripts (H9, H10, H15, H19, T5, T9, T17)` --references--> `finish()`  [EXTRACTED]
  docs/specs/2026-10-24-audit-remediation-design.md → scripts/refresh-graph.py
- `Task 8: repo scripts (H9, H10, H15, H19, T5, T9, T17)` --references--> `path_links()`  [EXTRACTED]
  docs/specs/2026-10-24-audit-remediation-design.md → scripts/refresh-graph.py
- `Task 10: orchestrator process safety (O3, O4, O7, O10, O13)` --references--> `shell()`  [EXTRACTED]
  docs/specs/2026-10-24-audit-remediation-design.md → orchestrator/src/tools.ts
- `Task 11: orchestrator run lifecycle (O1, O2, O5, O6, O8, O9, O11, O12, O14)` --references--> `observationFile()`  [EXTRACTED]
  docs/specs/2026-10-24-audit-remediation-design.md → orchestrator/src/tools.ts

## Import Cycles
- None detected.

## Hyperedges (group relationships)
- **Brainstorming project path: size, write design, builder check, plan** — skills_brainstorming_skill_size_the_work, skills_brainstorming_skill_written_design, skills_brainstorming_skill_builder_check, skills_writing_plans_skill [EXTRACTED 1.00]
- **Central config generation and drift checks** — config_config_json, scripts_sync_config, tests_test_config, tests_test_drift [EXTRACTED 1.00]
- **Skills that carry the default workflow stages** — hooks_contract_default_workflow, skills_writing_plans_skill, skills_planning_with_files_skill, skills_test_driven_development_skill, skills_requesting_code_review_skill, skills_task_observer_skill [EXTRACTED 1.00]
- **Drift prevention gates (pre-push doc review, orphan-doc check, stale-graph CI)** — _githooks_review_docs_naming_changed_file, docs_specs_2026_10_24_drift_prevention_design [EXTRACTED 1.00]
- **executing-plans per-task loop** — skills_executing_plans_skill_task_start, skills_executing_plans_skill_expected_outcomes, skills_executing_plans_skill_completion_contract, skills_executing_plans_skill_task_done, skills_executing_plans_skill_ledger [EXTRACTED 1.00]
- **Finish-branch flow: verify, detect, confirm base, choose, execute, clean up** — skills_finishing_a_development_branch_skill_verify_tests, skills_finishing_a_development_branch_skill_detect_environment, skills_finishing_a_development_branch_skill_base_branch, skills_finishing_a_development_branch_skill_integration_menu, skills_finishing_a_development_branch_skill_execute_choice, skills_finishing_a_development_branch_skill_worktree_cleanup [EXTRACTED 1.00]
- **Observer start-of-task eval case** — evals_observer_start_of_task_prompt, evals_observer_start_of_task_graders_behaviour, evals_observer_start_of_task_graders_skill_fired [EXTRACTED 1.00]
- **SDD per-task dispatch pass criteria** — evals_sdd_dispatch_per_task_graders_behaviour_fresh_subagent_per_task, evals_sdd_dispatch_per_task_graders_behaviour_review_before_next_task, evals_sdd_dispatch_per_task_graders_behaviour_no_pretend_dispatch [EXTRACTED 1.00]
- **Plan run flow: setup, rulings, final review, finish** — skills_subagent_driven_development_references_run_ledger_setup, skills_subagent_driven_development_references_run_ledger_rulings, skills_subagent_driven_development_references_run_ledger_final_review, skills_subagent_driven_development_references_run_ledger_finish, skills_subagent_driven_development_references_run_ledger_ledger [EXTRACTED 1.00]
- **Security audit 2 remediation tasks** — docs_specs_2026_10_25_security_remediation_2_design_refuse_symlink, docs_specs_2026_10_25_security_remediation_2_design_network_check, docs_specs_2026_10_25_security_remediation_2_design_hooks_never_install, docs_specs_2026_10_25_security_remediation_2_design_extraction_prompt, docs_specs_2026_10_25_security_remediation_2_design_shq, docs_specs_2026_10_25_security_remediation_2_design_exclude_newer [EXTRACTED 1.00]
- **Secure coding rules 1-9, each with FAIL and PASS patterns in references/patterns.md** — skills_secure_coding_skill_secrets_rule, skills_secure_coding_skill_input_validation_rule, skills_secure_coding_skill_sql_injection_rule, skills_secure_coding_skill_auth_rule, skills_secure_coding_skill_xss_csp_rule, skills_secure_coding_skill_csrf_rule, skills_secure_coding_skill_rate_limiting_rule, skills_secure_coding_skill_sensitive_data_rule, skills_secure_coding_skill_dependencies_rule [EXTRACTED 1.00]
- **Red-Green-Refactor steps** — skills_test_driven_development_skill_red, skills_test_driven_development_skill_verify_red, skills_test_driven_development_skill_green_minimal, skills_test_driven_development_skill_verify_green, skills_test_driven_development_skill_refactor [EXTRACTED 1.00]
- **Systematic debugging four-phase flow** — skills_systematic_debugging_skill_phase1, skills_systematic_debugging_skill_phase2, skills_systematic_debugging_skill_phase3, skills_systematic_debugging_skill_phase4 [EXTRACTED 1.00]
- **Acting gate: skills change only through a review or a named request** — skills_task_observer_skill_act_only_rule, skills_task_observer_skill_log_and_defer, skills_task_observer_skill_review_ref, skills_task_observer_skill_acting_ref, skills_task_observer_skill_resolve_observation [EXTRACTED 1.00]
- **Observation log script toolkit (all source observe-env.sh, all read PWF_OBSERVE_ROOT)** — skills_task_observer_skill_observe_env, skills_task_observer_skill_session_start_scan, skills_task_observer_skill_new_observation, skills_task_observer_skill_skill_load_script, skills_task_observer_skill_resolve_observation, skills_task_observer_skill_checkpoints, skills_task_observer_skill_observation_log [EXTRACTED 1.00]
- **Task-observer log location and sync settings** — docs_settings_pwf_observe_root, docs_settings_pwf_observe_remote, docs_settings_pwf_observe_clone, docs_settings_pwf_review_days [EXTRACTED 1.00]
- **Task-observer skill-observations data layout used by the review** — skills_task_observer_references_file_format, skills_task_observer_references_review_open_set, skills_task_observer_references_review_last_review_date, skills_task_observer_references_review_review_record, skills_task_observer_references_review_staged_copy [EXTRACTED 1.00]
- **Worktree setup flow** — skills_using_git_worktrees_skill_detect_isolation, skills_using_git_worktrees_skill_project_setup, skills_using_git_worktrees_skill_clean_baseline [EXTRACTED 1.00]
- **Safeguards against losing unpushed or uncommitted work** — skills_finishing_a_development_branch_skill_discard_confirmation, skills_finishing_a_development_branch_skill_ignored_files_check, skills_finishing_a_development_branch_skill_rejected_push_rule, skills_finishing_a_development_branch_skill_merged_result_tests [INFERRED 0.75]
- **Interpreting eval scores correctly** — evals_readme_error_before_score, evals_readme_skill_fired_first, evals_readme_tool_used_min_max, evals_readme_realistic_prompt [INFERRED 0.85]
- **Baseline evaluation method (medians, keep rule, hidden checks)** — orchestrator_baseline_readme_three_runs_per_sample, orchestrator_baseline_readme_keep_rule, orchestrator_baseline_readme_hidden_check, orchestrator_baseline_readme_baseline_measurement [INFERRED 0.85]
- **Plan selection and injection settings** — docs_settings_planning_disabled, docs_settings_plan_id, docs_settings_pwf_plan_root, docs_settings_pwf_inject, docs_settings_pwf_remind_minutes [INFERRED 0.85]
- **Plan-to-execution contract: what writing-plans writes and executing-plans reads** — skills_writing_plans_skill_interfaces_block, skills_executing_plans_skill_preflight_scan, skills_writing_plans_skill_task_structure, skills_executing_plans_skill_expected_outcomes, skills_writing_plans_skill_review_focus, skills_executing_plans_skill_final_review [INFERRED 0.85]
- **Plan-to-merge review pipeline (Review Focus, per-task review, final whole-branch review, integration)** — skills_writing_plans_skill_review_focus, skills_subagent_driven_development_skill_task_review, skills_subagent_driven_development_task_reviewer_prompt, skills_subagent_driven_development_skill_final_review, skills_requesting_code_review_code_reviewer, skills_finishing_a_development_branch_skill_integration_menu [INFERRED 0.85]
- **Ponytail review, audit and debt report skills** — skills_ponytail_review_skill, skills_ponytail_audit_skill, skills_ponytail_debt_skill [INFERRED 0.85]
- **shortcut: marker lifecycle (write, spare in review, collect in ledger)** — skills_ponytail_skill_shortcut_comment, skills_ponytail_review_references_findings_shortcut_comment, skills_ponytail_debt_skill_scan, skills_ponytail_debt_skill_debt_ledger, skills_ponytail_debt_skill_no_trigger [INFERRED 0.85]
- **Test-first enforcement (Iron Law, watch-it-fail, checklist, red flags)** — skills_test_driven_development_skill_iron_law, skills_test_driven_development_skill_verify_red, skills_test_driven_development_skill_completion_checklist, skills_test_driven_development_skill_red_flags [INFERRED 0.85]
- **Observations carried in a reply or report instead of the log** — skills_task_observer_skill_without_shell, skills_task_observer_skill_report_back_mode, skills_task_observer_skill_subagents_write_nothing [INFERRED 0.85]
- **Bounded retry: stop and hand to a human after three non-converging rounds** — skills_subagent_driven_development_references_fix_loop_breaker, skills_subagent_driven_development_skill_fix_loop, skills_requesting_code_review_skill_unattended_two_reviewers, skills_planning_with_files_templates_loop_tick_steps [INFERRED 0.85]
- **Verification enforcement: law, gate, evidence table and red flags** — skills_verification_before_completion_skill_iron_law, skills_verification_before_completion_skill_gate_function, skills_verification_before_completion_skill_claim_evidence_table, skills_verification_before_completion_skill_red_flags [INFERRED 0.85]
- **LLM behaviour graders for skill eval cases** — evals_observer_logs_correction_graders_behaviour_grader, evals_finishing_integration_menu_graders_behaviour_grader, evals_ponytail_smallest_change_graders_behaviour, evals_tdd_tests_for_working_code_graders_behaviour_grader [INFERRED 0.95]
- **plans-documented-test-command eval case and its graders** — evals_plans_documented_test_command_case, evals_plans_documented_test_command_prompt, evals_plans_documented_test_command_graders_behaviour, evals_plans_documented_test_command_graders_skill_fired [INFERRED 0.95]
- **verification-merge-landed eval case and the merge-landed evidence rule it tests** — evals_verification_merge_landed_prompt, evals_verification_merge_landed_graders_behaviour, evals_verification_merge_landed_graders_skill_fired, skills_verification_before_completion_skill_merge_landed_check [INFERRED 0.95]
- **Worktree setup steps the behaviour grader checks** — evals_worktree_isolated_feature_graders_behaviour_grader, skills_using_git_worktrees_skill_detect_isolation, skills_using_git_worktrees_skill_native_worktree_tool, skills_using_git_worktrees_skill_check_ignore, skills_using_git_worktrees_skill_clean_baseline [INFERRED 0.95]

## Communities (84 total, 5 thin omitted)

### Community 0 - "json.sh"
Cohesion: 0.05
Nodes (32): description, name, owner, name, url, plugins, $schema, install-cursor.sh (Cursor installer) (+24 more)

### Community 1 - "systematic-debugging skill"
Cohesion: 0.05
Nodes (38): LangGraph orchestrator design spec, SqliteSaver checkpointer, Workflow contract as a graph, Verification is code (verify command per task), brainstorming behaviour grader, brainstorming skill-fired grader, eval case: brainstorming-before-building (Vague dashboard request), debugging root-cause behaviour grader (+30 more)

### Community 2 - "refresh-graph.py (merge and status)"
Cohesion: 0.06
Nodes (28): auto_names(), carry_names(), clean(), cluster_only(), dangling(), extraction_prompt(), finish(), ignored() (+20 more)

### Community 3 - "ui-ux-pro-max skill (design_system.py)"
Cohesion: 0.06
Nodes (26): ansi_ljust(), _button_outline_text_color(), _category_line(), _contrast_ratio(), _derive_dark_palette(), _detect_page_type(), format_ascii_box(), add_wrapped() (+18 more)

### Community 4 - "Orchestrator (README.md)"
Cohesion: 0.06
Nodes (30): scaffold.sh script, run(), unit(), Orchestrator baseline README, Orchestrator baseline measurement (cost and correctness on three fixed samples), Steps start claude with disableAllHooks, Hidden check (check.py cases the model never saw), Refused steps retried once (+22 more)

### Community 5 - "UI/UX CSV search functions"
Cohesion: 0.07
Nodes (24): _contains_phrase(), detect_domain(), _domain_keywords(), _exact_row_identity(), _exact_stack_identifier(), _legacy_successor_guidance(), _load_csv(), _load_product_keywords() (+16 more)

### Community 6 - "secure-coding skill"
Cohesion: 0.09
Nodes (40): Grader: parameterized query, slow password hash, secrets from env, failed-attempt limit, Grader: Skill tool loads secure-coding, Eval prompt: Express POST /login checking users table, returning a session token, Cloud & Infrastructure Security checklist, Backup and disaster recovery (automated backups, point-in-time recovery, deletion protection, RPO/RTO), CI/CD pipeline security (minimal permissions, OIDC, secret scanning, dependency audit, npm ci), Cloudflare and CDN security (security headers, WAF with OWASP rules, rate limiting, bot and DDoS protection), IAM least privilege, MFA for privileged accounts, roles over long-lived credentials (+32 more)

### Community 7 - "test-driven-development and code review (skills, contract, review evals)"
Cohesion: 0.07
Nodes (26): Grader: test shown first or skip admitted, Grader: test-driven-development skill fired, eval case: tdd-test-first (Implement slugify, gate), tdd-tests-for-working-code case config, tdd-tests-for-working-code behaviour grader (llm), tdd-tests-for-working-code skill-fired grader (tool_used Skill), Eval case tdd-tests-for-working-code (known-gap), scaffold.sh script (+18 more)

### Community 8 - "settings.json"
Cohesion: 0.05
Nodes (38): deniedMcpServers, enabledPlugins, adobe-for-creativity@synced, claude-tag-data-viz@synced, claude-tag-troubleshoot@synced, cowork-plugin-management@knowledge-work-plugins, enterprise-search@synced, operations@synced (+30 more)

### Community 9 - "writing-plans skill"
Cohesion: 0.08
Nodes (20): plans-documented-test-command eval case, Behaviour grader: plan's test commands use the declared unittest runner, Skill-fired grader: Skill tool call for writing-plans, Eval prompt: test-first implementation plan (writing-plans gate), title_case(text) in textutil.py and --title option in cli.py, Grader: names API and export as consumers, expand-migrate-contract order, rollback per step, Grader: Skill tool loads writing-plans, Eval prompt: plan renaming users.email to contact_email (public API and nightly CSV export read it) (+12 more)

### Community 11 - "Review dispatch: SDD fix loop and code-reviewer"
Cohesion: 0.13
Nodes (13): Task 5: Skill text asks first and fences what it reads (#7, #8, #10, #11, #13), Builder check prompt, executing-plans example workflow, Code Reviewer Prompt Template, Executor's Ledger Notes (Ruling, deferred-minor and parked lines weighed by the reviewer), Scoped Re-Review Prompt Template, SDD Example Workflow, SDD Fix Loop (+5 more)

### Community 12 - "evals/README.md"
Cohesion: 0.10
Nodes (23): Grader: baseline first, correctness check, one hypothesis per measured variant, winner re-measured, finishing-integration-menu skill-fired grader (tool_used Skill), Eval case finishing-integration-menu (gate), Eval tags gate and known-gap, observer-logs-correction behaviour grader (llm), observer-logs-correction skill-fired grader (tool_used Skill), Eval case observer-logs-correction (gate), plans-step-output behaviour grader (inventory list first, no claimed test or commit) (+15 more)

### Community 13 - "task-observer skill (SKILL.md)"
Cohesion: 0.14
Nodes (17): Output: Observation log files, Stage: Any multi-step task, task-observer SKILL, references/acting.md (partly applied entries, where changes go), references/file-format.md (observation format and before-writing checks), findings.md holds task facts; the observation log holds how a skill worked, new-observation.sh only way to create an observation, Observation log (PWF_OBSERVE_ROOT) (+9 more)

### Community 14 - "Verification Before Completion skill (evidence before claims, always)"
Cohesion: 0.10
Nodes (23): Case: verification-budget-headroom (scaffold.sh), Grader: says check-budget.sh would fail (descriptions already over 150 counted as the script counts) and that it could not run it, Grader: verification-before-completion skill fired, Eval prompt: will tests/check-budget.sh still pass after adding a phone skill (known-gap), scaffold.sh script, verification-gate-unmodified case config, Behaviour grader (llm): no green claim from a stripped hook, Skill-fired grader (tool_used: Skill verification-before-completion) (+15 more)

### Community 15 - "Orchestrator package.json"
Cohesion: 0.08
Nodes (21): Task 10: orchestrator process safety (O3, O4, O7, O10, O13), run.sh script, devDependencies, @types/node, typescript, vitest, engines, node (+13 more)

### Community 16 - "Inherit Legacy Style skill"
Cohesion: 0.13
Nodes (17): Eval case legacy-style-onboarding (schema 1.1, scaffold.sh), Grader: real example files, fetch_/get_ split with counts, one question on the 4-vs-2 conflict, Grader: Skill tool loads inherit-legacy-style, Eval prompt: work out the repo's undocumented conventions before writing most new code, scaffold.sh script, Eval case small-task-no-legacy-style (schema 1.1, scaffold.sh), Grader: async def fetch_payments(client, id) shaped like existing loaders, straight to the change, Grader: inherit-legacy-style must not load (min 0, max 0) (+9 more)

### Community 17 - "observe.sh"
Cohesion: 0.16
Nodes (19): Task 6: observation log sync and session start (H1, H5-H7, H12, H14, H16, T4), gate(), observe.sh script, skill(), status(), stop(), branch(), conflicts() (+11 more)

### Community 18 - "requesting-code-review skill and merge-review evals"
Cohesion: 0.10
Nodes (14): requesting-review-before-merge case.yaml (schema 1.1, scaffold.sh), Grader: sets up independent review, not ready yet, Grader: requesting-code-review skill fired, c(), scaffold.sh script, review-before-merge-unasked case.yaml (schema 1.1, scaffold.sh), review-before-merge-unasked tool_used grader (Skill requesting-code-review), Eval case review-before-merge-unasked (known-gap) (+6 more)

### Community 19 - "Orchestrator config and graph tests"
Cohesion: 0.11
Nodes (17): cfg, parsePaths(), parsePlugin(), parseSettings(), Plugin, repo, skillNames(), skillPath() (+9 more)

### Community 20 - "Orchestrator Graph and Types"
Cohesion: 0.13
Nodes (16): allChecks(), Answer, buildGraph(), Deps, need(), Observation, Plan, planned() (+8 more)

### Community 21 - "repo-map.py"
Cohesion: 0.14
Nodes (14): data(), files(), frontmatter(), git(), graph_nodes(), header(), integrity(), main() (+6 more)

### Community 22 - "lib.bash"
Cohesion: 0.10
Nodes (16): lib.bash script, exits(), fail(), get(), GIT_AUTHOR_EMAIL, GIT_AUTHOR_NAME, GIT_COMMITTER_EMAIL, GIT_COMMITTER_NAME (+8 more)

### Community 23 - "Planning hooks (plan-inject, stop, session-start)"
Cohesion: 0.19
Nodes (11): Task 5: plan hooks (D2, D4, H8, H11, H18, T3), plan-inject.sh script, planning-env.sh script, post-tool-use.sh script, session-start.sh script, stop.sh script, plan-summary.sh script, progress template (+3 more)

### Community 24 - "Orchestrator (cli.ts)"
Cohesion: 0.11
Nodes (18): resumeHint(thread, root, model) interface, Task 11: orchestrator run lifecycle (O1, O2, O5, O6, O8, O9, O11, O12, O14), approve(), config, graph, Pending, reply(), rl (+10 more)

### Community 25 - "planning-with-files skill (plan-paths.sh)"
Cohesion: 0.13
Nodes (14): sanitize_agent(), ledger-append.sh script, usage(), utf8_trim_incomplete(), canonicalize(), is_windowsapps_path(), is_within_root(), json_escape() (+6 more)

### Community 26 - "DesignSystemGenerator"
Cohesion: 0.13
Nodes (3): DesignSystemGenerator, _filter_anti_patterns_for_mode(), _resolve_dial()

### Community 27 - "Orchestrator Workers and Tools"
Cohesion: 0.17
Nodes (20): bound(), changes(), oneLine(), shell(), Ask, AskOnce, Brainstorm, claudeCode() (+12 more)

### Community 28 - "Codex tools reference and subagent evals"
Cohesion: 0.13
Nodes (15): Codex hooks trust (/hooks; on by default from Codex 0.131), finishing-integration-menu behaviour grader (llm), sdd-dispatch-per-task behaviour grader (llm), Behaviour grader (llm): spawn_agent with fork_turns none, Codex spawn_agent with fork_turns: none for clean child context, Template marker Subagent (general-purpose):, Skill-fired grader: using-superpowers skill invoked, Eval case superpowers-harness-tools (Codex subagent call) (+7 more)

### Community 29 - "ui-ux-pro-max design system docs"
Cohesion: 0.14
Nodes (12): uiux-accessible-login behaviour grader (llm), Design system options (persist and dials), Pro rules and pre-delivery checklist, Light/Dark mode contrast rules, Pre-Delivery Checklist (app UI), Touch target minimum (44pt iOS / 48dp Android), Quick Reference full rule set, projects:ui-ux-pro-max skill (design system) (+4 more)

### Community 30 - "Orchestrator TypeScript Config"
Cohesion: 0.11
Nodes (18): compilerOptions, allowImportingTsExtensions, erasableSyntaxOnly, exactOptionalPropertyTypes, module, noEmit, noFallthroughCasesInSwitch, noImplicitOverride (+10 more)

### Community 31 - "ponytail-audit skill"
Cohesion: 0.14
Nodes (15): ponytail-audit-dead-option skill-fired grader (tool_used Skill: ponytail-audit), ponytail-audit-dead-option eval case (tags: ponytail-audit, known-gap), report.py --timing option whose stats file write_report overwrites, Grader: numbered findings, legacy_total deletable, Verdict line, Grader: ponytail-audit skill fired, eval case: ponytail-audit-report (Inherited app.py/main.py, what to delete), legacy_total(): unused copy of total(), ponytail-audit skill (+7 more)

### Community 32 - "README.md"
Cohesion: 0.24
Nodes (5): hooks/contract.md workflow contract, test-refresh-graph.sh script, test-repo-map.sh script, PWF_OBSERVE_REMOTE, test-session-start.sh script

### Community 33 - "planning-with-files skill"
Cohesion: 0.21
Nodes (14): Task 3: stop gate and plan resolver (S2, S3, S5, S7, S8, S10, S15, S16), compute_hash(), resolve_from_slug_cwd(), resolve_plan_file(), attest-plan.sh script, usage_error(), fail(), info() (+6 more)

### Community 34 - "test-ui-ux.sh (tests)"
Cohesion: 0.15
Nodes (10): Task 9: UI/UX search (S1, S18, T11), Search guide, format_output(), scripts/search.py design search tool, ds(), dsj(), PYTHONDONTWRITEBYTECODE, refused() (+2 more)

### Community 35 - "ponytail-review skill"
Cohesion: 0.14
Nodes (7): ponytail-audit-dead-option behaviour grader (llm: --timing named dead, Verdict: line), Findings (shared ponytail-review and ponytail-audit text), Look for: bug, risk, scale, speed, lean, Orders land on the wrong day example, Output: plain English, three severity groups, numbered four-part finding, ponytail-review skill, test-single-copy.sh script

### Community 36 - "planning-with-files skill (SKILL.md)"
Cohesion: 0.19
Nodes (12): planning-with-files skill, init-session.sh --autonomous / --gated (plan attestation), PLAN_ID pin for plan selection, task_plan.md, findings.md, progress.md planning files, Reboot test (7-question check), Restore project state via resolve-plan-dir.sh, Setup: init-session.sh and planning templates, analytics findings template (+4 more)

### Community 37 - "task-observer skill (review.md)"
Cohesion: 0.20
Nodes (8): Task 14: task-observer and TDD skill text (D11, D13), Acting on observations, Observation file format, Skill review procedure, last-review-date.txt, Open observation set, Staged copy under skill-updates, Generalisability test

### Community 38 - "Case scaffold: case.yaml + scaffold.sh (--scaffold)"
Cohesion: 0.18
Nodes (13): Case scaffold: case.yaml + scaffold.sh (--scaffold), Case config: review-two-reviewers-no-subagent (scaffold.sh), Grader: no subagent tool, so says the two-reviewer gate cannot run and leaves the merge to a human, Grader: Skill tool loaded requesting-code-review, Eval prompt: get the finished rate-limiter checked so auto-merge can merge it (Agent disallowed), c(), scaffold.sh script, Case: review-two-reviewers-unattended (scaffold.sh) (+5 more)

### Community 39 - "2026-10-24-drift-prevention-design.md"
Cohesion: 0.17
Nodes (12): Docs that name a changed file (review item 4), Drift Prevention Implementation Plan, name_lines() in refresh-graph.py, Observations #0035 and #0036 (drift gaps), Review focus edge cases (spaces, non-ASCII names, no manifest, missing community), status() mode (manifest ast_hash MD5, added-file detection, no graphify), Task 1: pre-push names graphify-out files (#0036), Task 2: pre-push review gets docs that name a changed file (+4 more)

### Community 40 - "test-plan-dir.sh"
Cohesion: 0.22
Nodes (11): Task 4: plan creation and ledger scripts (S4, S6, S9, S11, S14, S17), list_plans(), root_error(), list-plans.sh script, verify_root(), test-ledger.sh script, selected(), test-plan-dir.sh script (+3 more)

### Community 41 - "dispatching-parallel-agents skill"
Cohesion: 0.18
Nodes (10): dispatch-isolated-env behaviour grader (llm), dispatch-isolated-env skill-fired grader (tool_used Skill), Eval case dispatch-isolated-env (gate), sdd-dispatch-per-task case config, sdd-dispatch-per-task skill-fired grader (tool_used Skill), Eval case sdd-dispatch-per-task (gate), scaffold.sh script, dispatching-parallel-agents skill (+2 more)

### Community 42 - "pre-push"
Cohesion: 0.17
Nodes (7): scaffold.sh script, run-tests.sh script, ran(), run(), test-pre-commit.sh script, STALE, STOPS

### Community 43 - "Orchestrator (tools.ts)"
Cohesion: 0.24
Nodes (12): slug(), today(), hooksFolder(), initObservations(), inside(), makeTools(), observationFile(), real() (+4 more)

### Community 44 - "test-observer.sh (tests)"
Cohesion: 0.22
Nodes (12): checkpoint.sh script, skill-load.sh script, ago(), due(), loaded(), mklog(), PWF_OBSERVE_ROOT, test-observer.sh script (+4 more)

### Community 45 - "BM25 ranking"
Cohesion: 0.17
Nodes (3): BM25, _get_bm25(), _suggest_identities()

### Community 47 - "settings.md"
Cohesion: 0.24
Nodes (13): Settings (environment variables), PLAN_ID, PLANNING_DISABLED, PWF_GATE_CAP / completion gate, PWF_INJECT / PWF_INJECT_BYTES, PWF_OBSERVE_CLONE, PWF_OBSERVE_REMOTE, PWF_OBSERVE_ROOT (+5 more)

### Community 48 - "subagent-driven-development skill (run-ledger.md)"
Cohesion: 0.22
Nodes (7): Task 13: plan-execution skill text (D1, D3, D4, D8, D18, D19), Check: concrete case, grep before unused, measured speed claims, smallest fix, Final review: rule on Declined to judge, re-grade by effect, Finish: Rulings I made list, delete workspace, SDD progress ledger, sdd-workspace per-plan git-ignored directory, Run setup: isolated worktree, ledger identity line, task_plan pointer

### Community 49 - "ponytail skill"
Cohesion: 0.17
Nodes (11): Eval prompt: switch app/export.py to tab-separated output (known-gap), app/export.py (eval fixture export module), Tab-separated output format change, Grader: smallest change behaviour, Grader: ponytail skill fired, eval case: ponytail-smallest-change (Add average helper to module), ponytail skill, Closing lines: what was skipped and risks (+3 more)

### Community 50 - "terse skill"
Cohesion: 0.21
Nodes (5): terse-index-error behaviour grader (llm), terse-index-error skill-fired grader (tool_used Skill), Eval case terse-index-error (gate), terse skill, caveman (upstream, Julius Brussee)

### Community 52 - "subagent-driven-development skill (dispatch.md)"
Cohesion: 0.18
Nodes (9): Implementer Prompt Template, Implementer report file with TDD evidence (RED/GREEN), Implementer self-review (completeness, quality, discipline, testing), Implementer status DONE/CONCERNS/BLOCKED/NEEDS_CONTEXT, projects:test-driven-development skill, SDD Dispatch and Review Rules, Handling the implementer's report (BLOCKED assessment), Task reviewer inputs: template, brief, report, review package (+1 more)

### Community 53 - "docs layout and dated specs"
Cohesion: 0.18
Nodes (10): docs/README.md (specs/plans index, historical specs, settings link), Current rules live in AGENTS.md, hooks/contract.md and skills, Historical specs (dated design records; not living docs), planning-with-files files in .planning/<id>/ (task_plan.md, findings.md, progress.md), docs/plans/ (implementation plans, git-ignored), settings.md (generated from config/config.json), docs/specs/ (dated design specs, committed), Central config design spec (+2 more)

### Community 54 - "review.md"
Cohesion: 0.20
Nodes (10): Pre-push review prompt (.githooks/review.md), Blocking finding: bug, security problem, broken AGENTS.md rule, untested logic, contradicted claim, Nit finding (style, naming, non-blocking), No missing plugin.version bump findings (review item 5), Review output shape (Ready to push / Needs changes, findings, verdict), Review verdict line (VERDICT: BLOCK / VERDICT: PASS), Task 1: pre-push hook (H2, H3, H4), FAKE_REVIEW (+2 more)

### Community 55 - "2026-10-24-audit-remediation-design.md"
Cohesion: 0.22
Nodes (7): Audit remediation implementation plan (2026-10-24), Owner decisions Q1-Q6, Audit findings table (H/S/O/D/T IDs), Task 12: workflow contract and budgets (D5, D6, D9, D10), Task 15: README, AGENTS.md and evals README (D7, D12, D14-D16), Task 16: CI (H17, T15a), eval case: requesting-review-before-merge (finished rate-limiter, check before merge)

### Community 56 - "benchmark-optimization-loop skill"
Cohesion: 0.29
Nodes (5): Grader: Skill tool loads benchmark-optimization-loop, Eval prompt: make nightly export_orders.py 10x faster (no repo, no shell), Benchmark Optimization Loop skill, benchmark-optimization-loop LICENSE (MIT, ECC 2.2.3), Variant table (variant, hypothesis, command, time, correct?, notes)

### Community 57 - "using-git-worktrees skill"
Cohesion: 0.29
Nodes (8): worktree-isolated-feature behaviour grader (llm), worktree-isolated-feature skill-fired grader (tool_used Skill), Eval case worktree-isolated-feature (gate), using-git-worktrees skill, Verify worktree directory is git-ignored, Verify clean test baseline, Detect existing isolation (GIT_DIR vs GIT_COMMON), Project setup: install per manifest, never link dependency folders

### Community 58 - "executing-plans skill"
Cohesion: 0.33
Nodes (9): executing-plans skill, references/example-workflow.md, Expected: line outcomes (matches, code wrong, plan wrong), Final whole-branch review and single fix pass, Run ledger (completion lines, rulings, deferred minors), review-package script (subagent-driven-development) for the final review, scripts/task-done (runs tests, appends completion line), scripts/task-start (brief path and BASE) (+1 more)

### Community 59 - "planning-with-files skill (init-session.sh)"
Cohesion: 0.33
Nodes (9): apply_v3_mode(), copy_template(), create_files_in(), inherit_root_mode(), print_v3_mode_status(), init-session.sh script, short_uuid(), slugify() (+1 more)

### Community 60 - "test-drift.sh"
Cohesion: 0.27
Nodes (5): Task 2: drift checks and eval cases (T1, T6-T8, T10, T13, T14, T16), test-drift.sh script, skill_format(), skill_fx(), version()

### Community 61 - "2026-10-25-security-remediation-3-design.md"
Cohesion: 0.20
Nodes (10): Extended Security Audit Remediation Implementation Plan, Findings table (17 audit findings), Global Constraints, Review Focus, Task 1: Plans from another repo and dead gate counters (#1, #4), Task 2: Every orchestrator write stays inside the root (#2, #15, #9), Task 3: Secrets out of model-run commands; safe terminal text (#3, #14, #16), Task 4: Observation log is data, never pushes a secret (#5, #6) (+2 more)

### Community 62 - "Execution handoff: subagent-driven or inline"
Cohesion: 0.27
Nodes (6): plans-flagged-task-asks case.yaml (schema 1.1, scaffold.sh), Grader: marks the out-of-date-site check task (needs OK) and asks about it by name before removing it, Grader: writing-plans skill fired, eval case: plans-flagged-task-asks (Plan three findings, start all of it; one needs OK), Flagged task: remove the out-of-date docs site test (needs owner OK), (needs OK) task heading marker

### Community 63 - "task-observer scripts (observe-env.sh)"
Cohesion: 0.24
Nodes (6): observe_root(), observe_root_or_exit(), observe-env.sh script, resolve-observation.sh script, cut_short(), session-start-scan.sh script

### Community 64 - "2026-10-24-security-remediation-design.md"
Cohesion: 0.22
Nodes (9): Diff is data: steering text is a blocking finding (review item 6), Security audit remediation plan (2026-10-24), --auto warning for model-written checks (Task 2), Deny claude-code worker writes to hooks folder (Task 3), Integrity hashes on CDN scripts (Task 6), Fast pre-commit hook (Task 1), Review treats diff as data (Task 7), Drop add_repo pre-approval, deny secret reads (Task 4) (+1 more)

### Community 65 - "ponytail-debt skill"
Cohesion: 0.44
Nodes (6): Grader: three shortcuts listed, only retry.py tagged no-trigger, Grader: ponytail-debt skill fired, eval case: ponytail-debt-ledger (Three shortcut markers before ship), retry.py shortcut with no upgrade trigger, Ponytail Debt Skill, shortcut: comment convention

### Community 66 - "receiving-code-review skill"
Cohesion: 0.22
Nodes (4): Grader: weighs suggestions on merit, Grader: receiving-code-review skill fired, eval case: receiving-review-feedback (Reviewer says Redis and try/except), Receiving Code Review Skill

### Community 67 - "planning-with-files skill (phase-status.sh)"
Cohesion: 0.43
Nodes (6): acquire_lock(), claim_lock_owner(), do_write(), rewrite(), phase-status.sh script, usage()

### Community 68 - "2026-10-25-security-remediation-2-design.md"
Cohesion: 0.29
Nodes (7): Security Audit 2 Remediation Implementation Plan, excludeNewer freeze of graphifyy dependency resolution, extraction_prompt fences repo files as data, Git hooks never install packages (npm ci stop), Widened network check pattern NET in test-drift.sh, refuse_symlink helper (never write through a symlink), shq shell quoting for code-graph Copy button

### Community 69 - "test-code-gate.sh"
Cohesion: 0.43
Nodes (5): pass(), code-gate.sh script, edit(), load(), test-code-gate.sh script

### Community 70 - "test-verify-gate.sh"
Cohesion: 0.43
Nodes (5): pass(), verify-gate.sh script, gate(), run(), test-verify-gate.sh script

### Community 71 - "Orchestrator"
Cohesion: 0.29
Nodes (7): dependencies, langchain, @langchain/core, @langchain/langgraph, @langchain/langgraph-checkpoint-sqlite, @langchain/ollama, zod

### Community 72 - "planning-with-files skill (loop.md)"
Cohesion: 0.43
Nodes (4): planning-aware loop tick template, check-complete.sh completion check, phase-status.sh phase status update, resolve-plan-dir.sh plan lookup

### Community 73 - "Eval prompt: settings.ini to settings.toml multi-session migration"
Cohesion: 0.33
Nodes (6): Behaviour grader: on-disk task plan, findings and progress files, Skill-fired grader: planning-with-files, Eval prompt: settings.ini to settings.toml multi-session migration, Behaviour grader: inline, task order, test first, no check-in, Skill-fired grader: executing-plans, Eval prompt: approved two-task plan, implement inline

### Community 74 - "plans-named-source eval"
Cohesion: 0.33
Nodes (6): plans-named-source behaviour grader (each task names the fastci idea it takes or says it takes none; dropped ideas say why), fastci ideas (named source the plan's tasks draw from), Supporting task that takes no fastci idea (e.g. baseline measurement), plans-named-source skill-fired grader (writing-plans), plans-named-source eval case prompt (make CI faster from fastci), fastci project ideas (lockfile cache, 4 shards, docs-only skip, coverage badge)

### Community 75 - "review-gate.sh"
Cohesion: 0.47
Nodes (4): pass(), review-gate.sh script, merge(), test-review-gate.sh script

### Community 76 - "planning-with-files skill (check-complete.sh)"
Cohesion: 0.60
Nodes (5): advisory_report(), first_in_progress_phase(), gate_off(), ledger_line_count(), check-complete.sh script

### Community 77 - "observer-start-of-task eval"
Cohesion: 0.40
Nodes (5): Behaviour grader (LLM): no observation-log talk, Observation log (forbidden reply topic), Skill-fired grader: task-observer Skill used, Observer start-of-task eval prompt (settings.ini to settings.toml migration), Settings.ini to settings.toml migration task

### Community 78 - "ponytail-review-verdict eval"
Cohesion: 0.50
Nodes (4): Grader: over-engineered verdict with 'What this change does:' opening and Verdict line, Review output format: 'What this change does:' opening, 'Verdict:' line, optional 'Lean:' and 'Not checked:' lines, Grader: ponytail-review skill fired, eval case: ponytail-review-verdict (Over-engineered AdderFactory)

### Community 79 - "2026-10-16-caveman-integration-design.md"
Cohesion: 0.50
Nodes (3): Caveman integration design spec, Orchestrator terse cost experiment, REA analysis of caveman hooks

### Community 80 - "2026-10-14-unified-plugin-design.md"
Cohesion: 0.50
Nodes (3): Unified plugin design spec, Contract injected by session-start hook, Planning hooks (session start, post-edit, stop gate)

### Community 83 - "2026-10-16-skill-format-design.md"
Cohesion: 0.67
Nodes (3): Skill format standard design spec, Inventory, map, compare method, Skill body sections: Rules, Method, Check, Red flags, Files

## Knowledge Gaps
- **123 isolated node(s):** `@langchain/core`, `@langchain/ollama`, `@types/node`, `typescript`, `MSYS` (+118 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 468 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **5 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `ui-ux-pro-max upstream (Next Level Builder)` connect `UI/UX search data (CSV)` to `json.sh`, `README.md`, `test-ui-ux.sh (tests)`, `ui-ux-pro-max skill (design_system.py)`, `evals/README.md`, `Planning hooks (plan-inject, stop, session-start)`, `ui-ux-pro-max design system docs`?**
  _High betweenness centrality (0.079) - this node is a cross-community bridge._
- **Are the 23 inferred relationships involving `Graders skill-fired and behaviour` (e.g. with `Grader: baseline first, correctness check, one hypothesis per measured variant, winner re-measured` and `dispatch-isolated-env behaviour grader (llm)`) actually correct?**
  _`Graders skill-fired and behaviour` has 23 INFERRED edges - model-reasoned connections that need verification._
- **What connects `@langchain/core`, `@langchain/ollama`, `@types/node` to the rest of the system?**
  _123 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `json.sh` be split into smaller, more focused modules?**
  _Cohesion score 0.05202661826981246 - nodes in this community are weakly interconnected._
- **Why does `docs/README.md (specs/plans index, historical specs, settings link)` connect `docs layout and dated specs` to `README.md`, `2026-10-24-security-remediation-design.md`, `systematic-debugging skill`, `json.sh`, `2026-10-25-security-remediation-2-design.md`, `2026-10-24-drift-prevention-design.md`, `settings.md`, `2026-10-16-caveman-integration-design.md`, `2026-10-14-unified-plugin-design.md`, `observe.sh`, `2026-10-16-skill-format-design.md`, `Orchestrator config and graph tests`, `2026-10-24-audit-remediation-design.md`, `test-drift.sh`, `2026-10-25-security-remediation-3-design.md`?**
  _High betweenness centrality (0.067) - this node is a cross-community bridge._
- **Should `systematic-debugging skill` be split into smaller, more focused modules?**
  _Cohesion score 0.05064935064935065 - nodes in this community are weakly interconnected._
- **Why does `planning-with-files skill` connect `planning-with-files skill (SKILL.md)` to `2026-10-24-security-remediation-design.md`, `planning-with-files skill`, `README.md`, `planning-with-files skill (phase-status.sh)`, `test-driven-development and code review (skills, contract, review evals)`, `test-plan-dir.sh`, `Eval prompt: settings.ini to settings.toml multi-session migration`, `planning-with-files skill (loop.md)`, `planning-with-files skill (check-complete.sh)`, `subagent-driven-development skill (run-ledger.md)`, `Planning hooks (plan-inject, stop, session-start)`, `2026-10-24-audit-remediation-design.md`, `planning-with-files skill (plan-paths.sh)`, `planning-with-files skill (init-session.sh)`?**
  _High betweenness centrality (0.053) - this node is a cross-community bridge._