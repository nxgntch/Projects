# Graph Report - Projects  (2026-11-08)

## Corpus Check
- cluster-only mode — file stats not available

## Summary
- 1436 nodes · 2810 edges · 85 communities (76 shown, 9 thin omitted)
- Extraction: 94% EXTRACTED · 6% INFERRED · 0% AMBIGUOUS · INFERRED: 167 edges (avg confidence: 0.82)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `40e8058d`
- Check it: `python3 scripts/refresh-graph.py status`; refresh it: `python3 scripts/refresh-graph.py prepare` (README.md, section Using it with graphify). `graphify update .` marks changed docs current without re-reading them.

## Community Hubs (Navigation)
- task-observer skill
- json.sh
- systematic-debugging skill
- refresh-graph.py (merge and status)
- ui-ux-pro-max skill (design_system.py)
- Orchestrator (README.md)
- repo-map.py
- secure-coding skill
- UI/UX search data (CSV)
- test-drift.sh
- UI/UX CSV search functions
- ponytail skill
- Settings (environment variables)
- DesignSystemGenerator
- lib.bash
- observe.sh
- Orchestrator config and graph tests
- Orchestrator Graph and Types
- ponytail-review skill
- Orchestrator Workers and Tools
- ui-ux-pro-max design system docs
- Planning hooks (plan-inject, stop, session-start)
- Orchestrator package.json
- Orchestrator TypeScript Config
- BM25 ranking
- Orchestrator (cli.ts)
- subagent-driven-development skill
- Audit remediation implementation plan (2026-10-24)
- planning-with-files skill (plan-paths.sh)
- 2026-10-24-drift-prevention-design.md
- requesting-code-review skill (code-reviewer.md)
- Orchestrator (tools.ts)
- planning-with-files skill (SKILL.md)
- subagent-driven-development skill (sdd-workspace)
- writing-plans skill
- test-driven-development skill
- observe-sync.sh
- settings.json
- using-superpowers skill
- executing-plans skill
- inherit-legacy-style skill
- subagent-driven-development skill (dispatch.md)
- README.md
- test-ui-ux.sh (tests)
- test-pre-commit.sh
- contract.md
- planning-with-files skill (ledger-append.sh)
- 2026-10-25-security-remediation-3-design.md
- subagent-driven-development skill (task-reviewer-prompt.md)
- writing-plans plans and audit remediation
- planning-with-files skill (init-session.sh)
- terse skill
- 2026-10-24-security-remediation-design.md
- enabledPlugins
- planning-with-files skill (loop.md)
- Orchestrator (processes.test.ts)
- benchmark-optimization-loop skill
- writing-plans skill (SKILL.md)
- Merge-review eval scaffolds
- test-driven-development skill (SKILL.md)
- review.md
- 2026-10-25-security-remediation-2-design.md
- Case scaffold: case.yaml + scaffold.sh (--scaffold)
- test-code-gate.sh
- test-verify-gate.sh
- Orchestrator
- dispatching-parallel-agents skill
- planning-with-files skill (phase-status.sh)
- test-plan-dir.sh
- review-gate.sh
- planning-with-files skill (attest-plan.sh)
- planning-with-files skill
- planning-with-files skill (plan-doctor.sh)
- receiving-code-review skill
- source
- README.md (evals)
- planning-with-files skill (list-plans.sh)
- 2026-10-16-caveman-integration-design.md
- review-two-reviewers-no-subagent eval
- review-two-reviewers-unattended eval
- planning-with-files skill (resolve-plan-dir.sh)
- legacy-style-onboarding eval
- sdd-dispatch-per-task eval
- small-task-no-legacy-style eval
- verification-gate-unmodified eval

## God Nodes (most connected - your core abstractions)
1. `ui-ux-pro-max upstream (Next Level Builder)` - 54 edges
2. `task-observer SKILL` - 45 edges
3. `planning-with-files skill` - 29 edges
4. `Audit remediation implementation plan (2026-10-24)` - 27 edges
5. `Task Plan Template` - 25 edges
6. `docs/README.md (specs/plans index, historical specs, settings link)` - 25 edges
7. `subagent-driven-development skill` - 22 edges
8. `buildGraph()` - 20 edges
9. `finish()` - 20 edges
10. `Writing Plans skill` - 20 edges

## Surprising Connections (you probably didn't know these)
- `Task 8: repo scripts (H9, H10, H15, H19, T5, T9, T17)` --references--> `pinned_files()`  [EXTRACTED]
  docs/specs/2026-10-24-audit-remediation-design.md → scripts/sync-config.py
- `Task 8: repo scripts (H9, H10, H15, H19, T5, T9, T17)` --references--> `finish()`  [EXTRACTED]
  docs/specs/2026-10-24-audit-remediation-design.md → scripts/refresh-graph.py
- `Task 8: repo scripts (H9, H10, H15, H19, T5, T9, T17)` --references--> `path_links()`  [EXTRACTED]
  docs/specs/2026-10-24-audit-remediation-design.md → scripts/refresh-graph.py
- `Task 11: orchestrator run lifecycle (O1, O2, O5, O6, O8, O9, O11, O12, O14)` --references--> `observationFile()`  [EXTRACTED]
  docs/specs/2026-10-24-audit-remediation-design.md → orchestrator/src/tools.ts
- `Task 2: drift checks and eval cases (T1, T6-T8, T10, T13, T14, T16)` --references--> `branch()`  [EXTRACTED]
  docs/specs/2026-10-24-audit-remediation-design.md → hooks/observe-sync.sh

## Import Cycles
- None detected.

## Hyperedges (group relationships)
- **Brainstorming project path: size, write design, builder check, plan** — skills_brainstorming_skill_size_the_work, skills_brainstorming_skill_written_design, skills_brainstorming_skill_builder_check, skills_writing_plans_skill [EXTRACTED 1.00]
- **Central config generation and drift checks** — config_config_json, scripts_sync_config, tests_test_config, tests_test_drift [EXTRACTED 1.00]
- **Skills that carry the default workflow stages** — hooks_contract_default_workflow, skills_writing_plans_skill, skills_planning_with_files_skill, skills_test_driven_development_skill, skills_requesting_code_review_skill, skills_task_observer_skill [EXTRACTED 1.00]
- **Drift prevention gates (pre-push doc review, orphan-doc check, stale-graph CI)** — _githooks_review_docs_naming_changed_file, docs_specs_2026_10_24_drift_prevention_design [EXTRACTED 1.00]
- **executing-plans per-task loop** — skills_executing_plans_skill_task_start, skills_executing_plans_skill_expected_outcomes, skills_executing_plans_skill_completion_contract, skills_executing_plans_skill_task_done, skills_executing_plans_skill_ledger [EXTRACTED 1.00]
- **Finishing a branch: verify, detect, confirm, present, execute, clean up** — skills_finishing_a_development_branch_skill_verify_tests, skills_finishing_a_development_branch_skill_detect_environment, skills_finishing_a_development_branch_skill_base_branch, skills_finishing_a_development_branch_skill_integration_menu, skills_finishing_a_development_branch_skill_execute_choice, skills_finishing_a_development_branch_skill_worktree_cleanup [EXTRACTED 1.00]
- **Plan run flow: setup, rulings, final review, finish** — skills_subagent_driven_development_references_run_ledger_setup, skills_subagent_driven_development_references_run_ledger_rulings, skills_subagent_driven_development_references_run_ledger_final_review, skills_subagent_driven_development_references_run_ledger_finish, skills_subagent_driven_development_references_run_ledger_ledger [EXTRACTED 1.00]
- **SDD per-task flow** — skills_subagent_driven_development_skill_task_loop, skills_subagent_driven_development_skill_task_review, skills_subagent_driven_development_skill_fix_loop, skills_subagent_driven_development_skill_final_review [EXTRACTED 1.00]
- **Security audit 2 remediation tasks** — docs_specs_2026_10_25_security_remediation_2_design_refuse_symlink, docs_specs_2026_10_25_security_remediation_2_design_network_check, docs_specs_2026_10_25_security_remediation_2_design_hooks_never_install, docs_specs_2026_10_25_security_remediation_2_design_extraction_prompt, docs_specs_2026_10_25_security_remediation_2_design_shq, docs_specs_2026_10_25_security_remediation_2_design_exclude_newer [EXTRACTED 1.00]
- **Secure coding rules 1-9, each with FAIL and PASS patterns in references/patterns.md** — skills_secure_coding_skill_secrets_rule, skills_secure_coding_skill_input_validation_rule, skills_secure_coding_skill_sql_injection_rule, skills_secure_coding_skill_auth_rule, skills_secure_coding_skill_xss_csp_rule, skills_secure_coding_skill_csrf_rule, skills_secure_coding_skill_rate_limiting_rule, skills_secure_coding_skill_sensitive_data_rule, skills_secure_coding_skill_dependencies_rule [EXTRACTED 1.00]
- **Systematic debugging four-phase flow** — skills_systematic_debugging_skill_phase1, skills_systematic_debugging_skill_phase2, skills_systematic_debugging_skill_phase3, skills_systematic_debugging_skill_phase4 [EXTRACTED 1.00]
- **Acting gate: skills change only through a review or a named request** — skills_task_observer_skill_act_only_rule, skills_task_observer_skill_log_and_defer, skills_task_observer_skill_review_ref, skills_task_observer_skill_acting_ref, skills_task_observer_skill_resolve_observation [EXTRACTED 1.00]
- **Observation log script toolkit (all source observe-env.sh, all read PWF_OBSERVE_ROOT)** — skills_task_observer_skill_observe_env, skills_task_observer_skill_session_start_scan, skills_task_observer_skill_new_observation, skills_task_observer_skill_skill_load_script, skills_task_observer_skill_resolve_observation, skills_task_observer_skill_checkpoints, skills_task_observer_skill_observation_log [EXTRACTED 1.00]
- **Task-observer log location and sync settings** — docs_settings_pwf_observe_root, docs_settings_pwf_observe_remote, docs_settings_pwf_observe_clone, docs_settings_pwf_review_days [EXTRACTED 1.00]
- **TDD Red-Green-Refactor steps** — skills_test_driven_development_skill_red, skills_test_driven_development_skill_verify_red, skills_test_driven_development_skill_green_minimal, skills_test_driven_development_skill_verify_green, skills_test_driven_development_skill_refactor [EXTRACTED 1.00]
- **Worktree setup flow** — skills_using_git_worktrees_skill_detect_isolation, skills_using_git_worktrees_skill_project_setup, skills_using_git_worktrees_skill_clean_baseline [EXTRACTED 1.00]
- **Writing-plans self-review checks** — skills_writing_plans_skill_spec_coverage_check, skills_writing_plans_skill_step_scan_check, skills_writing_plans_skill_type_consistency, skills_writing_plans_skill_proportion_check, skills_writing_plans_skill_assertions_check [EXTRACTED 1.00]
- **Checks before judging an eval score** — evals_readme_error_before_score, evals_readme_skill_fired_first, evals_readme_tool_used_min_max [INFERRED 0.75]
- **Baseline evaluation method (medians, keep rule, hidden checks)** — orchestrator_baseline_readme_three_runs_per_sample, orchestrator_baseline_readme_keep_rule, orchestrator_baseline_readme_hidden_check, orchestrator_baseline_readme_baseline_measurement [INFERRED 0.85]
- **Plan selection and injection settings** — docs_settings_planning_disabled, docs_settings_plan_id, docs_settings_pwf_plan_root, docs_settings_pwf_inject, docs_settings_pwf_remind_minutes [INFERRED 0.85]
- **Plan-to-execution contract: what writing-plans writes and executing-plans reads** — skills_writing_plans_skill_interfaces_block, skills_executing_plans_skill_preflight_scan, skills_writing_plans_skill_task_structure, skills_executing_plans_skill_expected_outcomes, skills_writing_plans_skill_review_focus, skills_executing_plans_skill_final_review [INFERRED 0.85]
- **Planning files and their recovery flow** — skills_planning_with_files_skill_planning_files, skills_planning_with_files_skill_restore_state, skills_planning_with_files_skill_setup, skills_planning_with_files_skill_reboot_test [INFERRED 0.85]
- **Ponytail review, audit and debt report skills** — skills_ponytail_review_skill, skills_ponytail_audit_skill, skills_ponytail_debt_skill [INFERRED 0.85]
- **shortcut: marker lifecycle (write, spare in review, collect in ledger)** — skills_ponytail_skill_shortcut_comment, skills_ponytail_review_references_findings_shortcut_comment, skills_ponytail_debt_skill_scan, skills_ponytail_debt_skill_debt_ledger, skills_ponytail_debt_skill_no_trigger [INFERRED 0.85]
- **Observations carried in a reply or report instead of the log** — skills_task_observer_skill_without_shell, skills_task_observer_skill_report_back_mode, skills_task_observer_skill_subagents_write_nothing [INFERRED 0.85]
- **Task reviewer guardrails** — skills_subagent_driven_development_task_reviewer_prompt_diff_under_review, skills_subagent_driven_development_task_reviewer_prompt_no_subagents, skills_subagent_driven_development_task_reviewer_prompt_do_not_trust_report, skills_subagent_driven_development_task_reviewer_prompt_plan_mandated [INFERRED 0.85]
- **Bounded retry: stop and hand to a human after three non-converging rounds** — skills_subagent_driven_development_references_fix_loop_breaker, skills_subagent_driven_development_skill_fix_loop, skills_requesting_code_review_skill_unattended_two_reviewers, skills_planning_with_files_templates_loop_tick_steps [INFERRED 0.85]
- **Verification enforcement: law, gate, evidence table and red flags** — skills_verification_before_completion_skill_iron_law, skills_verification_before_completion_skill_gate_function, skills_verification_before_completion_skill_claim_evidence_table, skills_verification_before_completion_skill_red_flags [INFERRED 0.85]
- **plans-documented-test-command eval case and its graders** — evals_plans_documented_test_command_case [INFERRED 0.95]

## Communities (85 total, 9 thin omitted)

### Community 0 - "task-observer skill"
Cohesion: 0.05
Nodes (46): Task 14: task-observer and TDD skill text (D11, D13), Output: Observation log files, Stage: Any multi-step task, Acting on observations, Observation file format, parked status with mandatory parked_until condition, Restatement check, Sibling check (siblings_checked) (+38 more)

### Community 1 - "json.sh"
Cohesion: 0.05
Nodes (40): description, name, owner, name, url, plugins, $schema, deny_tool() (+32 more)

### Community 2 - "systematic-debugging skill"
Cohesion: 0.05
Nodes (32): Builder check prompt, brainstorming skill, builder-check-prompt.md, graphify-out/GRAPH_REPORT.md (read before recon), Ground to cover: goals, non-goals, anti-goals, prior art, current state, Red flags table, Size the work: quick task, small change, project, Spec path docs/specs/YYYY-MM-DD-<topic>-design.md (+24 more)

### Community 3 - "refresh-graph.py (merge and status)"
Cohesion: 0.06
Nodes (28): auto_names(), carry_names(), clean(), cluster_only(), dangling(), extraction_prompt(), finish(), ignored() (+20 more)

### Community 4 - "ui-ux-pro-max skill (design_system.py)"
Cohesion: 0.06
Nodes (26): ansi_ljust(), _button_outline_text_color(), _category_line(), _contrast_ratio(), _derive_dark_palette(), _detect_page_type(), format_ascii_box(), add_wrapped() (+18 more)

### Community 5 - "Orchestrator (README.md)"
Cohesion: 0.06
Nodes (31): plans-documented-test-command eval case, scaffold.sh script, run(), unit(), Orchestrator baseline README, Orchestrator baseline measurement (cost and correctness on three fixed samples), Steps start claude with disableAllHooks, Hidden check (check.py cases the model never saw) (+23 more)

### Community 6 - "repo-map.py"
Cohesion: 0.08
Nodes (20): hooks/contract.md workflow contract, data(), files(), frontmatter(), git(), graph_nodes(), header(), integrity() (+12 more)

### Community 7 - "secure-coding skill"
Cohesion: 0.09
Nodes (37): Cloud & Infrastructure Security checklist, Backup and disaster recovery (automated backups, point-in-time recovery, deletion protection, RPO/RTO), CI/CD pipeline security (minimal permissions, OIDC, secret scanning, dependency audit, npm ci), Cloudflare and CDN security (security headers, WAF with OWASP rules, rate limiting, bot and DDoS protection), IAM least privilege, MFA for privileged accounts, roles over long-lived credentials, Logging and monitoring (security events without sensitive data, 90+ day retention, alerts), Common cloud misconfigurations (public S3 bucket, publicly accessible RDS), Network security (restricted security groups, no public database, bastion-only SSH, VPC flow logs) (+29 more)

### Community 9 - "test-drift.sh"
Cohesion: 0.07
Nodes (23): docs/README.md (specs/plans index, historical specs, settings link), Current rules live in AGENTS.md, hooks/contract.md and skills, Historical specs (dated design records; not living docs), planning-with-files files in .planning/<id>/ (task_plan.md, findings.md, progress.md), docs/plans/ (implementation plans, git-ignored), settings.md (generated from config/config.json), docs/specs/ (dated design specs, committed), Task 2: drift checks and eval cases (T1, T6-T8, T10, T13, T14, T16) (+15 more)

### Community 10 - "UI/UX CSV search functions"
Cohesion: 0.09
Nodes (19): _contains_phrase(), detect_domain(), _domain_keywords(), _exact_stack_identifier(), _legacy_successor_guidance(), _normalize(), _passes_threshold(), _project_row() (+11 more)

### Community 11 - "ponytail skill"
Cohesion: 0.07
Nodes (21): ponytail-audit skill, Audit the tip the user means (detached worktree on origin/HEAD), Check: concrete case per finding, grep before calling code unused, graphify-out GRAPH_REPORT and graph.json, Look for: bug, risk, scale, missing test, speed, lean, Map first: scope, graph report, load assumption, Missing test: one good test, not coverage, Output: Must fix, Should fix, Nice to have; max 20 findings (+13 more)

### Community 12 - "Settings (environment variables)"
Cohesion: 0.09
Nodes (27): Settings (environment variables), PLAN_ID, PLANNING_DISABLED, PWF_GATE_CAP / completion gate, PWF_INJECT / PWF_INJECT_BYTES, PWF_OBSERVE_CLONE, PWF_OBSERVE_REMOTE, PWF_OBSERVE_ROOT (+19 more)

### Community 13 - "DesignSystemGenerator"
Cohesion: 0.10
Nodes (6): _load_csv(), _load_product_keywords(), _load_rows_or_empty(), DesignSystemGenerator, _filter_anti_patterns_for_mode(), _resolve_dial()

### Community 14 - "lib.bash"
Cohesion: 0.08
Nodes (19): lib.bash script, exits(), fail(), get(), GIT_AUTHOR_EMAIL, GIT_AUTHOR_NAME, GIT_COMMITTER_EMAIL, GIT_COMMITTER_NAME (+11 more)

### Community 15 - "observe.sh"
Cohesion: 0.15
Nodes (16): Task 6: observation log sync and session start (H1, H5-H7, H12, H14, H16, T4), Task 8: repo scripts (H9, H10, H15, H19, T5, T9, T17), branch(), conflicts(), info_add(), same_origin(), observe-sync.sh script, warn() (+8 more)

### Community 16 - "Orchestrator config and graph tests"
Cohesion: 0.11
Nodes (17): cfg, parsePaths(), parsePlugin(), parseSettings(), Paths, Plugin, repo, skillNames() (+9 more)

### Community 17 - "Orchestrator Graph and Types"
Cohesion: 0.14
Nodes (16): allChecks(), Answer, buildGraph(), Deps, need(), Observation, planned(), Review (+8 more)

### Community 18 - "ponytail-review skill"
Cohesion: 0.11
Nodes (11): Findings (shared ponytail-review and ponytail-audit text), Check: concrete case, grep before unused, measured speed claims, smallest fix, Look for: bug, risk, scale, speed, lean, Orders land on the wrong day example, Output: plain English, three severity groups, numbered four-part finding, ponytail-review skill, Final review: rule on Declined to judge, re-grade by effect, Finish: Rulings I made list, delete workspace (+3 more)

### Community 19 - "Orchestrator Workers and Tools"
Cohesion: 0.16
Nodes (21): Task 10: orchestrator process safety (O3, O4, O7, O10, O13), Plan, bound(), changes(), oneLine(), shell(), Ask, AskOnce (+13 more)

### Community 20 - "ui-ux-pro-max design system docs"
Cohesion: 0.12
Nodes (15): Task 9: UI/UX search (S1, S18, T11), Design system options (persist and dials), Pro rules and pre-delivery checklist, Light/Dark mode contrast rules, Pre-Delivery Checklist (app UI), Touch target minimum (44pt iOS / 48dp Android), Quick Reference full rule set, Search guide (+7 more)

### Community 21 - "Planning hooks (plan-inject, stop, session-start)"
Cohesion: 0.20
Nodes (10): Task 5: plan hooks (D2, D4, H8, H11, H18, T3), plan-inject.sh script, planning-env.sh script, post-tool-use.sh script, stop.sh script, plan-summary.sh script, progress template, Task Plan Template (+2 more)

### Community 22 - "Orchestrator package.json"
Cohesion: 0.10
Nodes (19): devDependencies, @types/node, typescript, vitest, engines, node, name, private (+11 more)

### Community 23 - "Orchestrator TypeScript Config"
Cohesion: 0.11
Nodes (18): compilerOptions, allowImportingTsExtensions, erasableSyntaxOnly, exactOptionalPropertyTypes, module, noEmit, noFallthroughCasesInSwitch, noImplicitOverride (+10 more)

### Community 24 - "BM25 ranking"
Cohesion: 0.13
Nodes (5): BM25, _exact_row_identity(), _get_bm25(), _row_identities(), _suggest_identities()

### Community 25 - "Orchestrator (cli.ts)"
Cohesion: 0.13
Nodes (16): resumeHint(thread, root, model) interface, Task 11: orchestrator run lifecycle (O1, O2, O5, O6, O8, O9, O11, O12, O14), run.sh script, approve(), ask(), config, graph, lines (+8 more)

### Community 26 - "subagent-driven-development skill"
Cohesion: 0.20
Nodes (11): executing-plans example workflow, Executor's Ledger Notes (Ruling, deferred-minor and parked lines weighed by the reviewer), SDD Example Workflow, SDD Fix Loop, subagent-driven-development skill, Final whole-branch review, Fix loop (at most 3 rounds, then breaker stop 4; Minor deferred, plan-mandated ruled), Pre-flight conflict scan table (+3 more)

### Community 27 - "Audit remediation implementation plan (2026-10-24)"
Cohesion: 0.16
Nodes (13): Audit remediation implementation plan (2026-10-24), Owner decisions Q1-Q6, Audit findings table (H/S/O/D/T IDs), Task 12: workflow contract and budgets (D5, D6, D9, D10), Task 13: plan-execution skill text (D1, D3, D4, D8, D18, D19), Task 16: CI (H17, T15a), LangGraph orchestrator design spec, SqliteSaver checkpointer (+5 more)

### Community 28 - "planning-with-files skill (plan-paths.sh)"
Cohesion: 0.17
Nodes (8): canonicalize(), is_windowsapps_path(), is_within_root(), norm_slashes(), pwf_plan_file(), pwf_resolve(), plan-paths.sh script, trusted_python()

### Community 29 - "2026-10-24-drift-prevention-design.md"
Cohesion: 0.17
Nodes (12): Docs that name a changed file (review item 4), Drift Prevention Implementation Plan, name_lines() in refresh-graph.py, Observations #0035 and #0036 (drift gaps), Review focus edge cases (spaces, non-ASCII names, no manifest, missing community), status() mode (manifest ast_hash MD5, added-file detection, no graphify), Task 1: pre-push names graphify-out files (#0036), Task 2: pre-push review gets docs that name a changed file (+4 more)

### Community 30 - "requesting-code-review skill (code-reviewer.md)"
Cohesion: 0.21
Nodes (6): Output: Findings and verdict in reply, Stage: Review (requesting-code-review / ponytail-review), Code Reviewer Prompt Template, Requesting Code Review Skill, code-reviewer.md (reviewer prompt template), Review Focus section (top five uncovered input classes, each with a pinning test)

### Community 31 - "Orchestrator (tools.ts)"
Cohesion: 0.24
Nodes (12): slug(), today(), hooksFolder(), initObservations(), inside(), makeTools(), observationFile(), real() (+4 more)

### Community 32 - "planning-with-files skill (SKILL.md)"
Cohesion: 0.16
Nodes (14): planning-with-files skill, init-session.sh --autonomous / --gated (plan attestation), Scope is the current phase; no optional architecture nobody asked for, PLAN_ID pin for plan selection, task_plan.md, findings.md, progress.md planning files, Reboot test (7-question check), Restore project state via resolve-plan-dir.sh, Setup: init-session.sh and planning templates (+6 more)

### Community 34 - "writing-plans skill"
Cohesion: 0.15
Nodes (13): Output: docs/plans/YYYY-MM-DD-feature-name.md, Stage: Implementation plan, Writing Plans skill, File structure map, graphify affected lookup plus grep for each changed symbol, High-risk change map: consumers and providers, deployment order, side-by-side window, each step's rollback or that it cannot be undone, Named source: each task names what it takes from it and the file (a baseline says it takes nothing), or the plan says why nothing applies, Plan save path docs/plans/YYYY-MM-DD-<feature-name>.md (or the plans-dir folder when PWF_PLANS_ROOT is set) (+5 more)

### Community 35 - "test-driven-development skill"
Cohesion: 0.16
Nodes (13): Output: Root cause, failing test, then fix, Stage: Bugs, test-driven-development skill, TDD completion checklist (cannot check all boxes: start over), TDD exceptions only with partner's OK (throwaway prototypes, generated code, config), TDD red flags table (rationalizations: delete code, start over), When stuck table (hard to test means design too complicated), writing-good-tests.md (+5 more)

### Community 36 - "observe-sync.sh"
Cohesion: 0.17
Nodes (11): deniedMcpServers, hooks, SessionStart, permissions, deny, $schema, PWF_OBSERVE_CLONE, PWF_OBSERVE_REMOTE (+3 more)

### Community 37 - "settings.json"
Cohesion: 0.15
Nodes (13): skillOverrides, anthropic-skills:built-in-browser, anthropic-skills:chrome-browser, anthropic-skills:computer-use, anthropic-skills:deep-research, anthropic-skills:docs, anthropic-skills:docx, anthropic-skills:google-workspace (+5 more)

### Community 38 - "using-superpowers skill"
Cohesion: 0.19
Nodes (11): Codex hooks trust (/hooks; on by default from Codex 0.131), install-cursor.sh (Cursor installer), Install template placeholders ({repo}, {name}, {folder}), install-cursor.sh needs python3 on PATH, Claude Code tool notes, Nested orchestrator subagent for SDD, Codex tool notes, Codex App finishing (Create branch, Hand off to local) (+3 more)

### Community 39 - "executing-plans skill"
Cohesion: 0.27
Nodes (11): executing-plans skill, references/example-workflow.md, Expected: line outcomes (matches, code wrong, plan wrong), Final whole-branch review and single fix pass, Run ledger (completion lines, rulings, deferred minors), Pre-flight scan of shared interfaces between tasks, review-package script (subagent-driven-development) for the final review, scripts/task-done (runs tests, appends completion line) (+3 more)

### Community 40 - "inherit-legacy-style skill"
Cohesion: 0.29
Nodes (5): Inherit Legacy Style skill, .ai-style-rules.md (project-root rules file with commit fingerprint and scale tier), Four scan dimensions (File Anatomy, State & Control Flow, Infrastructure, Error Handling), inherit-legacy-style LICENSE (MIT, ECC 2.2.3), Three mandatory sections ([Golden Files], [Naming & State-Control Rules], [DONTs])

### Community 41 - "subagent-driven-development skill (dispatch.md)"
Cohesion: 0.18
Nodes (9): Implementer Prompt Template, Implementer report file with TDD evidence (RED/GREEN), Implementer self-review (completeness, quality, discipline, testing), Implementer status DONE/CONCERNS/BLOCKED/NEEDS_CONTEXT, projects:test-driven-development skill, SDD Dispatch and Review Rules, Handling the implementer's report (BLOCKED assessment), Task reviewer inputs: template, brief, report, review package (+1 more)

### Community 42 - "README.md"
Cohesion: 0.18
Nodes (6): Task 15: README, AGENTS.md and evals README (D7, D12, D14-D16), Eval tags gate and known-gap, evals/results/ (git-ignored), --trust-plugin for runs started from a Claude Code session, tdd-tests-for-working-code case config, scaffold.sh script

### Community 43 - "test-ui-ux.sh (tests)"
Cohesion: 0.23
Nodes (7): format_output(), ds(), dsj(), PYTHONDONTWRITEBYTECODE, refused(), test-ui-ux.sh script, sr()

### Community 44 - "test-pre-commit.sh"
Cohesion: 0.25
Nodes (7): run_tests(), run-tests.sh script, ran(), run(), test-pre-commit.sh script, STALE, STOPS

### Community 45 - "contract.md"
Cohesion: 0.18
Nodes (10): Default workflow stages table, Output: docs/specs/YYYY-MM-DD-topic-design.md, Output: Commits per task; SDD ledger, Output: Code + tests; Skipped (ponytail) in task_plan.md, Output: Fresh command output with the claim, Stage: Clarify intent / design, Stage: Execute tasks, Stage: Implement each task (+2 more)

### Community 46 - "planning-with-files skill (ledger-append.sh)"
Cohesion: 0.29
Nodes (8): Task 4: plan creation and ledger scripts (S4, S6, S9, S11, S14, S17), sanitize_agent(), ledger-append.sh script, usage(), utf8_trim_incomplete(), json_escape(), refuse_symlink(), test-ledger.sh script

### Community 47 - "2026-10-25-security-remediation-3-design.md"
Cohesion: 0.20
Nodes (10): Extended Security Audit Remediation Implementation Plan, Findings table (17 audit findings), Global Constraints, Review Focus, Task 1: Plans from another repo and dead gate counters (#1, #4), Task 2: Every orchestrator write stays inside the root (#2, #15, #9), Task 3: Secrets out of model-run commands; safe terminal text (#3, #14, #16), Task 4: Observation log is data, never pushes a secret (#5, #6) (+2 more)

### Community 48 - "subagent-driven-development skill (task-reviewer-prompt.md)"
Cohesion: 0.29
Nodes (7): Task 5: Skill text asks first and fences what it reads (#7, #8, #10, #11, #13), Scoped Re-Review Prompt Template, Task Reviewer Prompt Template, Diff file is the review's view (no crawling; one focused check per named risk; read-only), Task reviewer never dispatches subagents, Plan-mandated defects reported as Important, Step only the executor takes, marked (controller): dispatching subagents, writing the observation log, outward actions

### Community 49 - "writing-plans plans and audit remediation"
Cohesion: 0.20
Nodes (8): plans-flagged-task-asks case.yaml (schema 1.1, scaffold.sh), scaffold.sh script, Git-ignored planning files vanish with a cloud container, Execution handoff: subagent-driven or inline, Git-ignored plan in a discarded workspace (offer it in full in the reply; commit with git add -f only second), (needs OK) task heading marker, Task structure with Files, Interfaces, TDD steps, Go-ahead naming no task skips safeguard-removing or flagged tasks (ask by name)

### Community 50 - "planning-with-files skill (init-session.sh)"
Cohesion: 0.38
Nodes (9): apply_v3_mode(), copy_template(), create_files_in(), inherit_root_mode(), print_v3_mode_status(), init-session.sh script, short_uuid(), slugify() (+1 more)

### Community 52 - "2026-10-24-security-remediation-design.md"
Cohesion: 0.22
Nodes (9): Diff is data: steering text is a blocking finding (review item 6), Security audit remediation plan (2026-10-24), --auto warning for model-written checks (Task 2), Deny claude-code worker writes to hooks folder (Task 3), Integrity hashes on CDN scripts (Task 6), Fast pre-commit hook (Task 1), Review treats diff as data (Task 7), Drop add_repo pre-approval, deny secret reads (Task 4) (+1 more)

### Community 53 - "enabledPlugins"
Cohesion: 0.22
Nodes (9): enabledPlugins, adobe-for-creativity@synced, claude-tag-data-viz@synced, claude-tag-troubleshoot@synced, cowork-plugin-management@knowledge-work-plugins, enterprise-search@synced, operations@synced, pdf-viewer@knowledge-work-plugins (+1 more)

### Community 54 - "planning-with-files skill (loop.md)"
Cohesion: 0.31
Nodes (5): Task 3: stop gate and plan resolver (S2, S3, S5, S7, S8, S10, S15, S16), planning-aware loop tick template, check-complete.sh completion check, phase-status.sh phase status update, resolve-plan-dir.sh plan lookup

### Community 55 - "Orchestrator (processes.test.ts)"
Cohesion: 0.25
Nodes (4): Settings, testFirstRun(), validPlan, @langchain/langgraph

### Community 56 - "benchmark-optimization-loop skill"
Cohesion: 0.36
Nodes (3): Benchmark Optimization Loop skill, benchmark-optimization-loop LICENSE (MIT, ECC 2.2.3), Variant table (variant, hypothesis, command, time, correct?, notes)

### Community 57 - "writing-plans skill (SKILL.md)"
Cohesion: 0.25
Nodes (9): Assertions check: expected text only the code under test produces; failing steps fail; pinning tests fail under their break, Verification step uses the project's documented test command, never an undeclared runner, A test that must pass on today's code names the one-line break that must make it fail, Proportion check (plan several times the spec or mostly code blocks), Check: self-review against the spec with fresh eyes (no subagent dispatch; fix inline), Spec coverage check: a task for each spec requirement, Step scan check: gaps and transcripts, Type consistency check across tasks (+1 more)

### Community 58 - "Merge-review eval scaffolds"
Cohesion: 0.32
Nodes (6): requesting-review-before-merge case.yaml (schema 1.1, scaffold.sh), c(), scaffold.sh script, review-before-merge-unasked case.yaml (schema 1.1, scaffold.sh), c(), scaffold.sh script

### Community 59 - "test-driven-development skill (SKILL.md)"
Cohesion: 0.25
Nodes (8): Other tests means the project's whole suite, GREEN: simplest code the test demands (YAGNI), Mutation RED for already-working code, RED: write one minimal failing test (one behavior, clear name, real code), Red-Green-Refactor cycle, REFACTOR after green: remove duplication, improve names, Verify GREEN: watch it pass, output pristine, Verify RED: watch the test fail

### Community 60 - "review.md"
Cohesion: 0.33
Nodes (7): Pre-push review prompt (.githooks/review.md), Blocking finding: bug, security problem, broken AGENTS.md rule, untested logic, contradicted claim, Nit finding (style, naming, non-blocking), No missing plugin.version bump findings (review item 5), Review output shape (Ready to push / Needs changes, findings, verdict), Review verdict line (VERDICT: BLOCK / VERDICT: PASS), Task 1: pre-push hook (H2, H3, H4)

### Community 61 - "2026-10-25-security-remediation-2-design.md"
Cohesion: 0.29
Nodes (7): Security Audit 2 Remediation Implementation Plan, excludeNewer freeze of graphifyy dependency resolution, extraction_prompt fences repo files as data, Git hooks never install packages (npm ci stop), Widened network check pattern NET in test-drift.sh, refuse_symlink helper (never write through a symlink), shq shell quoting for code-graph Copy button

### Community 62 - "Case scaffold: case.yaml + scaffold.sh (--scaffold)"
Cohesion: 0.29
Nodes (5): Case: ponytail-reader-of-changed-format (scaffold.sh), scaffold.sh script, Case scaffold: case.yaml + scaffold.sh (--scaffold), Case: verification-budget-headroom (scaffold.sh), scaffold.sh script

### Community 63 - "test-code-gate.sh"
Cohesion: 0.43
Nodes (5): pass(), code-gate.sh script, edit(), load(), test-code-gate.sh script

### Community 64 - "test-verify-gate.sh"
Cohesion: 0.43
Nodes (5): pass(), verify-gate.sh script, gate(), run(), test-verify-gate.sh script

### Community 65 - "Orchestrator"
Cohesion: 0.29
Nodes (7): dependencies, langchain, @langchain/core, @langchain/langgraph, @langchain/langgraph-checkpoint-sqlite, @langchain/ollama, zod

### Community 66 - "dispatching-parallel-agents skill"
Cohesion: 0.43
Nodes (3): dispatching-parallel-agents skill, Focused agent task brief (focused, self-contained, constrained, isolated, restartable, specific output), Review and integrate: overlapping edits, full suite, spot-check

### Community 67 - "planning-with-files skill (phase-status.sh)"
Cohesion: 0.48
Nodes (5): acquire_lock(), claim_lock_owner(), rewrite(), phase-status.sh script, usage()

### Community 68 - "test-plan-dir.sh"
Cohesion: 0.48
Nodes (5): selected(), test-plan-dir.sh script, sstop(), start(), stop()

### Community 69 - "review-gate.sh"
Cohesion: 0.47
Nodes (4): pass(), review-gate.sh script, merge(), test-review-gate.sh script

### Community 70 - "planning-with-files skill (attest-plan.sh)"
Cohesion: 0.60
Nodes (5): compute_hash(), resolve_from_slug_cwd(), resolve_plan_file(), attest-plan.sh script, usage_error()

### Community 71 - "planning-with-files skill"
Cohesion: 0.60
Nodes (5): advisory_report(), first_in_progress_phase(), gate_off(), ledger_line_count(), check-complete.sh script

### Community 72 - "planning-with-files skill (plan-doctor.sh)"
Cohesion: 0.60
Nodes (5): fail(), info(), ok(), plan-doctor.sh script, warn()

### Community 74 - "source"
Cohesion: 0.40
Nodes (5): extraKnownMarketplaces, projects, source, repo, source

### Community 76 - "planning-with-files skill (list-plans.sh)"
Cohesion: 0.80
Nodes (4): list_plans(), root_error(), list-plans.sh script, verify_root()

### Community 77 - "2026-10-16-caveman-integration-design.md"
Cohesion: 0.50
Nodes (3): Caveman integration design spec, Orchestrator terse cost experiment, REA analysis of caveman hooks

### Community 78 - "review-two-reviewers-no-subagent eval"
Cohesion: 0.67
Nodes (3): Case config: review-two-reviewers-no-subagent (scaffold.sh), c(), scaffold.sh script

### Community 79 - "review-two-reviewers-unattended eval"
Cohesion: 0.67
Nodes (3): Case: review-two-reviewers-unattended (scaffold.sh), c(), scaffold.sh script

### Community 80 - "planning-with-files skill (resolve-plan-dir.sh)"
Cohesion: 0.83
Nodes (3): resolve_from_env(), resolve_open_plan(), resolve-plan-dir.sh script

## Knowledge Gaps
- **144 isolated node(s):** `PWF_OBSERVE_ROOT`, `XDG_CACHE_HOME`, `GIT_AUTHOR_EMAIL`, `GIT_AUTHOR_NAME`, `GIT_COMMITTER_EMAIL` (+139 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 479 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **9 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `ui-ux-pro-max upstream (Next Level Builder)` connect `UI/UX search data (CSV)` to `json.sh`, `ui-ux-pro-max skill (design_system.py)`, `repo-map.py`, `test-ui-ux.sh (tests)`, `ui-ux-pro-max design system docs`, `Planning hooks (plan-inject, stop, session-start)`?**
  _High betweenness centrality (0.084) - this node is a cross-community bridge._
- **Are the 2 inferred relationships involving `Task Plan Template` (e.g. with `analytics task plan template` and `Autonomous Task Plan Template`) actually correct?**
  _`Task Plan Template` has 2 INFERRED edges - model-reasoned connections that need verification._
- **What connects `PWF_OBSERVE_ROOT`, `XDG_CACHE_HOME`, `GIT_AUTHOR_EMAIL` to the rest of the system?**
  _144 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `task-observer skill` be split into smaller, more focused modules?**
  _Cohesion score 0.05117117117117117 - nodes in this community are weakly interconnected._
- **Why does `docs/README.md (specs/plans index, historical specs, settings link)` connect `test-drift.sh` to `repo-map.py`, `Settings (environment variables)`, `2026-10-16-caveman-integration-design.md`, `2026-10-25-security-remediation-3-design.md`, `Orchestrator config and graph tests`, `observe.sh`, `2026-10-25-security-remediation-2-design.md`, `2026-10-24-security-remediation-design.md`, `Audit remediation implementation plan (2026-10-24)`, `2026-10-24-drift-prevention-design.md`?**
  _High betweenness centrality (0.072) - this node is a cross-community bridge._
- **Should `json.sh` be split into smaller, more focused modules?**
  _Cohesion score 0.05325814536340852 - nodes in this community are weakly interconnected._
- **Why does `task-observer SKILL` connect `task-observer skill` to `repo-map.py`, `Settings (environment variables)`, `2026-10-25-security-remediation-3-design.md`, `Planning hooks (plan-inject, stop, session-start)`, `Orchestrator (tools.ts)`?**
  _High betweenness centrality (0.060) - this node is a cross-community bridge._