# Graph Report - Projects  (2026-11-08)

## Corpus Check
- cluster-only mode — file stats not available

## Summary
- 1435 nodes · 2806 edges · 88 communities (76 shown, 12 thin omitted)
- Extraction: 94% EXTRACTED · 6% INFERRED · 0% AMBIGUOUS · INFERRED: 167 edges (avg confidence: 0.82)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `796c1412`
- Check it: `python3 scripts/refresh-graph.py status`; refresh it: `python3 scripts/refresh-graph.py prepare` (README.md, section Using it with graphify). `graphify update .` marks changed docs current without re-reading them.

## Community Hubs (Navigation)
- systematic-debugging skill
- README.md
- refresh-graph.py (merge and status)
- ui-ux-pro-max skill (design_system.py)
- Orchestrator (README.md)
- lib.bash
- secure-coding skill
- UI/UX search data (CSV)
- Planning hooks (plan-inject, stop, session-start)
- planning-with-files skill
- UI/UX CSV search functions
- test-drift.sh
- Settings (environment variables)
- DesignSystemGenerator
- task-observer skill
- repo-map.py
- Orchestrator Graph and Types
- Orchestrator config and graph tests
- ui-ux-pro-max design system docs
- sync-config.py
- planning-with-files skill (plan-paths.sh)
- Orchestrator Workers and Tools
- Orchestrator package.json
- Orchestrator TypeScript Config
- BM25 ranking
- Orchestrator (cli.ts)
- json.sh
- task-observer skill (test-observe-sync.sh)
- Audit remediation implementation plan (2026-10-24)
- planning-with-files skill (attest-plan.sh)
- 2026-10-24-drift-prevention-design.md
- requesting-code-review skill (code-reviewer.md)
- task-observer skill (review.md)
- subagent-driven-development skill
- test-observer.sh
- subagent-driven-development skill (sdd-workspace)
- test-driven-development skill
- inherit-legacy-style skill
- settings.json
- using-superpowers skill
- writing-plans plans and audit remediation
- Orchestrator (tools.ts)
- executing-plans skill
- subagent-driven-development skill (dispatch.md)
- README.md
- writing-plans skill
- test-ui-ux.sh (tests)
- review.md
- subagent-driven-development skill (run-ledger.md)
- 2026-10-25-security-remediation-3-design.md
- subagent-driven-development skill (task-reviewer-prompt.md)
- test-driven-development skill (SKILL.md)
- dispatching-parallel-agents skill
- ponytail-review skill
- terse skill
- 2026-10-24-security-remediation-design.md
- enabledPlugins
- Orchestrator (processes.test.ts)
- benchmark-optimization-loop skill
- ponytail-audit skill
- writing-plans skill (SKILL.md)
- marketplace.json
- Merge-review eval scaffolds
- using-git-worktrees skill
- ponytail skill
- ui-ux-pro-max skill
- observe-sync.sh
- 2026-10-25-security-remediation-2-design.md
- Case scaffold: case.yaml + scaffold.sh (--scaffold)
- contract.md
- observe-sync.sh (hooks)
- Orchestrator
- planning-with-files skill (phase-status.sh)
- planning-with-files skill (loop.md)
- ponytail-debt skill
- ponytail-review skill (findings.md)
- receiving-code-review skill
- task-observer skill (SKILL.md)
- source
- README.md (evals)
- 2026-10-16-caveman-integration-design.md
- review-two-reviewers-no-subagent eval
- review-two-reviewers-unattended eval
- File structure map
- legacy-style-onboarding eval
- sdd-dispatch-per-task eval
- small-task-no-legacy-style eval
- verification-gate-unmodified eval

## God Nodes (most connected - your core abstractions)
1. `ui-ux-pro-max upstream (Next Level Builder)` - 54 edges
2. `task-observer SKILL` - 45 edges
3. `planning-with-files skill` - 29 edges
4. `Audit remediation implementation plan (2026-10-24)` - 27 edges
5. `docs/README.md (specs/plans index, historical specs, settings link)` - 25 edges
6. `Task Plan Template` - 25 edges
7. `subagent-driven-development skill` - 22 edges
8. `finish()` - 20 edges
9. `Writing Plans skill` - 20 edges
10. `search()` - 19 edges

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

## Communities (88 total, 12 thin omitted)

### Community 0 - "systematic-debugging skill"
Cohesion: 0.05
Nodes (33): Builder check prompt, brainstorming skill, builder-check-prompt.md, graphify-out/GRAPH_REPORT.md (read before recon), Ground to cover: goals, non-goals, anti-goals, prior art, current state, Red flags table, Size the work: quick task, small change, project, Spec path docs/specs/YYYY-MM-DD-<topic>-design.md (+25 more)

### Community 1 - "README.md"
Cohesion: 0.09
Nodes (23): Task 6: observation log sync and session start (H1, H5-H7, H12, H14, H16, T4), Task 8: repo scripts (H9, H10, H15, H19, T5, T9, T17), run_tests(), run-tests.sh script, pass(), code-gate.sh script, hooks/contract.md workflow contract, pass() (+15 more)

### Community 2 - "refresh-graph.py (merge and status)"
Cohesion: 0.06
Nodes (28): auto_names(), carry_names(), clean(), cluster_only(), dangling(), extraction_prompt(), finish(), ignored() (+20 more)

### Community 3 - "ui-ux-pro-max skill (design_system.py)"
Cohesion: 0.06
Nodes (26): ansi_ljust(), _button_outline_text_color(), _category_line(), _contrast_ratio(), _derive_dark_palette(), _detect_page_type(), format_ascii_box(), add_wrapped() (+18 more)

### Community 4 - "Orchestrator (README.md)"
Cohesion: 0.06
Nodes (31): plans-documented-test-command eval case, scaffold.sh script, run(), unit(), Orchestrator baseline README, Orchestrator baseline measurement (cost and correctness on three fixed samples), Steps start claude with disableAllHooks, Hidden check (check.py cases the model never saw) (+23 more)

### Community 5 - "lib.bash"
Cohesion: 0.07
Nodes (28): lib.bash script, exits(), fail(), get(), GIT_AUTHOR_EMAIL, GIT_AUTHOR_NAME, GIT_COMMITTER_EMAIL, GIT_COMMITTER_NAME (+20 more)

### Community 6 - "secure-coding skill"
Cohesion: 0.09
Nodes (37): Cloud & Infrastructure Security checklist, Backup and disaster recovery (automated backups, point-in-time recovery, deletion protection, RPO/RTO), CI/CD pipeline security (minimal permissions, OIDC, secret scanning, dependency audit, npm ci), Cloudflare and CDN security (security headers, WAF with OWASP rules, rate limiting, bot and DDoS protection), IAM least privilege, MFA for privileged accounts, roles over long-lived credentials, Logging and monitoring (security events without sensitive data, 90+ day retention, alerts), Common cloud misconfigurations (public S3 bucket, publicly accessible RDS), Network security (restricted security groups, no public database, bastion-only SSH, VPC flow logs) (+29 more)

### Community 8 - "Planning hooks (plan-inject, stop, session-start)"
Cohesion: 0.12
Nodes (20): Task 2: drift checks and eval cases (T1, T6-T8, T10, T13, T14, T16), Task 3: stop gate and plan resolver (S2, S3, S5, S7, S8, S10, S15, S16), Task 5: plan hooks (D2, D4, H8, H11, H18, T3), plan-inject.sh script, planning-env.sh script, post-tool-use.sh script, stop.sh script, advisory_report() (+12 more)

### Community 9 - "planning-with-files skill"
Cohesion: 0.11
Nodes (28): Task 4: plan creation and ledger scripts (S4, S6, S9, S11, S14, S17), apply_v3_mode(), copy_template(), create_files_in(), inherit_root_mode(), print_v3_mode_status(), init-session.sh script, short_uuid() (+20 more)

### Community 10 - "UI/UX CSV search functions"
Cohesion: 0.09
Nodes (19): _contains_phrase(), detect_domain(), _domain_keywords(), _exact_stack_identifier(), _legacy_successor_guidance(), _normalize(), _passes_threshold(), _project_row() (+11 more)

### Community 11 - "test-drift.sh"
Cohesion: 0.08
Nodes (22): docs/README.md (specs/plans index, historical specs, settings link), Current rules live in AGENTS.md, hooks/contract.md and skills, Historical specs (dated design records; not living docs), planning-with-files files in .planning/<id>/ (task_plan.md, findings.md, progress.md), docs/plans/ (implementation plans, git-ignored), settings.md (generated from config/config.json), docs/specs/ (dated design specs, committed), Central config design spec (+14 more)

### Community 12 - "Settings (environment variables)"
Cohesion: 0.09
Nodes (27): Settings (environment variables), PLAN_ID, PLANNING_DISABLED, PWF_GATE_CAP / completion gate, PWF_INJECT / PWF_INJECT_BYTES, PWF_OBSERVE_CLONE, PWF_OBSERVE_REMOTE, PWF_OBSERVE_ROOT (+19 more)

### Community 13 - "DesignSystemGenerator"
Cohesion: 0.10
Nodes (6): _load_csv(), _load_product_keywords(), _load_rows_or_empty(), DesignSystemGenerator, _filter_anti_patterns_for_mode(), _resolve_dial()

### Community 14 - "task-observer skill"
Cohesion: 0.15
Nodes (16): Output: Observation log files, Stage: Any multi-step task, task-observer SKILL, references/acting.md (partly applied entries, where changes go), references/file-format.md (observation format and before-writing checks), findings.md holds task facts; the observation log holds how a skill worked, new-observation.sh only way to create an observation, Observation log (PWF_OBSERVE_ROOT) (+8 more)

### Community 15 - "repo-map.py"
Cohesion: 0.13
Nodes (14): data(), files(), frontmatter(), git(), graph_nodes(), header(), integrity(), main() (+6 more)

### Community 16 - "Orchestrator Graph and Types"
Cohesion: 0.13
Nodes (16): allChecks(), Answer, buildGraph(), Deps, need(), Observation, Plan, planned() (+8 more)

### Community 17 - "Orchestrator config and graph tests"
Cohesion: 0.11
Nodes (16): cfg, parsePaths(), parsePlugin(), parseSettings(), Plugin, repo, skillNames(), skillPath() (+8 more)

### Community 18 - "ui-ux-pro-max design system docs"
Cohesion: 0.12
Nodes (15): Task 9: UI/UX search (S1, S18, T11), Design system options (persist and dials), Pro rules and pre-delivery checklist, Light/Dark mode contrast rules, Pre-Delivery Checklist (app UI), Touch target minimum (44pt iOS / 48dp Android), Quick Reference full rule set, Search guide (+7 more)

### Community 19 - "sync-config.py"
Cohesion: 0.15
Nodes (14): as_json(), bump(), get(), hooks_json(), lines(), load(), main(), paths() (+6 more)

### Community 20 - "planning-with-files skill (plan-paths.sh)"
Cohesion: 0.13
Nodes (14): sanitize_agent(), ledger-append.sh script, usage(), utf8_trim_incomplete(), canonicalize(), is_windowsapps_path(), is_within_root(), json_escape() (+6 more)

### Community 21 - "Orchestrator Workers and Tools"
Cohesion: 0.17
Nodes (20): Task 10: orchestrator process safety (O3, O4, O7, O10, O13), bound(), changes(), oneLine(), shell(), Ask, AskOnce, Brainstorm (+12 more)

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
Nodes (16): resumeHint(thread, root, model) interface, Task 11: orchestrator run lifecycle (O1, O2, O5, O6, O8, O9, O11, O12, O14), run.sh script, approve(), ask(), config, graph, Pending (+8 more)

### Community 26 - "json.sh"
Cohesion: 0.16
Nodes (15): deny_tool(), gate_asked(), gate_deny(), hook_block(), hook_context(), json_true(), json.sh script, skill_gate_open() (+7 more)

### Community 27 - "task-observer skill (test-observe-sync.sh)"
Cohesion: 0.14
Nodes (12): init-workspace.sh script, observe_root(), observe_root_or_exit(), observe-env.sh script, resolve-observation.sh script, cut_short(), session-start-scan.sh script, PWF_OBSERVE_CLONE (+4 more)

### Community 28 - "Audit remediation implementation plan (2026-10-24)"
Cohesion: 0.16
Nodes (13): Audit remediation implementation plan (2026-10-24), Owner decisions Q1-Q6, Audit findings table (H/S/O/D/T IDs), Task 12: workflow contract and budgets (D5, D6, D9, D10), Task 13: plan-execution skill text (D1, D3, D4, D8, D18, D19), Task 16: CI (H17, T15a), LangGraph orchestrator design spec, SqliteSaver checkpointer (+5 more)

### Community 29 - "planning-with-files skill (attest-plan.sh)"
Cohesion: 0.22
Nodes (13): compute_hash(), resolve_from_slug_cwd(), resolve_plan_file(), attest-plan.sh script, usage_error(), fail(), info(), ok() (+5 more)

### Community 30 - "2026-10-24-drift-prevention-design.md"
Cohesion: 0.17
Nodes (12): Docs that name a changed file (review item 4), Drift Prevention Implementation Plan, name_lines() in refresh-graph.py, Observations #0035 and #0036 (drift gaps), Review focus edge cases (spaces, non-ASCII names, no manifest, missing community), status() mode (manifest ast_hash MD5, added-file detection, no graphify), Task 1: pre-push names graphify-out files (#0036), Task 2: pre-push review gets docs that name a changed file (+4 more)

### Community 31 - "requesting-code-review skill (code-reviewer.md)"
Cohesion: 0.21
Nodes (6): Output: Findings and verdict in reply, Stage: Review (requesting-code-review / ponytail-review), Code Reviewer Prompt Template, Requesting Code Review Skill, code-reviewer.md (reviewer prompt template), Review Focus section (top five uncovered input classes, each with a pinning test)

### Community 32 - "task-observer skill (review.md)"
Cohesion: 0.21
Nodes (10): Task 14: task-observer and TDD skill text (D11, D13), Acting on observations, Observation file format, parked status with mandatory parked_until condition, Restatement check, Sibling check (siblings_checked), Skill review procedure, last-review-date.txt (+2 more)

### Community 33 - "subagent-driven-development skill"
Cohesion: 0.24
Nodes (11): executing-plans example workflow, Executor's Ledger Notes (Ruling, deferred-minor and parked lines weighed by the reviewer), SDD Example Workflow, SDD Fix Loop, subagent-driven-development skill, Final whole-branch review, Fix loop (at most 3 rounds, then breaker stop 4; Minor deferred, plan-mandated ruled), Pre-flight conflict scan table (+3 more)

### Community 34 - "test-observer.sh"
Cohesion: 0.22
Nodes (12): checkpoint.sh script, skill-load.sh script, ago(), due(), loaded(), mklog(), PWF_OBSERVE_ROOT, test-observer.sh script (+4 more)

### Community 36 - "test-driven-development skill"
Cohesion: 0.16
Nodes (13): Output: Root cause, failing test, then fix, Stage: Bugs, test-driven-development skill, TDD completion checklist (cannot check all boxes: start over), TDD exceptions only with partner's OK (throwaway prototypes, generated code, config), TDD red flags table (rationalizations: delete code, start over), When stuck table (hard to test means design too complicated), writing-good-tests.md (+5 more)

### Community 37 - "inherit-legacy-style skill"
Cohesion: 0.26
Nodes (6): Inherit Legacy Style skill, .ai-style-rules.md (project-root rules file with commit fingerprint and scale tier), Four scan dimensions (File Anatomy, State & Control Flow, Infrastructure, Error Handling), inherit-legacy-style LICENSE (MIT, ECC 2.2.3), Three mandatory sections ([Golden Files], [Naming & State-Control Rules], [DONTs]), Review record (reviews/<date>/REVIEW.md)

### Community 38 - "settings.json"
Cohesion: 0.15
Nodes (13): skillOverrides, anthropic-skills:built-in-browser, anthropic-skills:chrome-browser, anthropic-skills:computer-use, anthropic-skills:deep-research, anthropic-skills:docs, anthropic-skills:docx, anthropic-skills:google-workspace (+5 more)

### Community 39 - "using-superpowers skill"
Cohesion: 0.19
Nodes (11): Codex hooks trust (/hooks; on by default from Codex 0.131), install-cursor.sh (Cursor installer), Install template placeholders ({repo}, {name}, {folder}), install-cursor.sh needs python3 on PATH, Claude Code tool notes, Nested orchestrator subagent for SDD, Codex tool notes, Codex App finishing (Create branch, Hand off to local) (+3 more)

### Community 40 - "writing-plans plans and audit remediation"
Cohesion: 0.15
Nodes (11): plans-flagged-task-asks case.yaml (schema 1.1, scaffold.sh), scaffold.sh script, Output: Commits per task; SDD ledger, Stage: Execute tasks, Git-ignored planning files vanish with a cloud container, Setup: init-session.sh and planning templates, Execution handoff: subagent-driven or inline, Git-ignored plan in a discarded workspace (offer it in full in the reply; commit with git add -f only second) (+3 more)

### Community 41 - "Orchestrator (tools.ts)"
Cohesion: 0.28
Nodes (11): slug(), today(), hooksFolder(), initObservations(), inside(), makeTools(), observationFile(), real() (+3 more)

### Community 42 - "executing-plans skill"
Cohesion: 0.27
Nodes (11): executing-plans skill, references/example-workflow.md, Expected: line outcomes (matches, code wrong, plan wrong), Final whole-branch review and single fix pass, Run ledger (completion lines, rulings, deferred minors), Pre-flight scan of shared interfaces between tasks, review-package script (subagent-driven-development) for the final review, scripts/task-done (runs tests, appends completion line) (+3 more)

### Community 43 - "subagent-driven-development skill (dispatch.md)"
Cohesion: 0.18
Nodes (9): Implementer Prompt Template, Implementer report file with TDD evidence (RED/GREEN), Implementer self-review (completeness, quality, discipline, testing), Implementer status DONE/CONCERNS/BLOCKED/NEEDS_CONTEXT, projects:test-driven-development skill, SDD Dispatch and Review Rules, Handling the implementer's report (BLOCKED assessment), Task reviewer inputs: template, brief, report, review package (+1 more)

### Community 44 - "README.md"
Cohesion: 0.18
Nodes (6): Task 15: README, AGENTS.md and evals README (D7, D12, D14-D16), Eval tags gate and known-gap, evals/results/ (git-ignored), --trust-plugin for runs started from a Claude Code session, tdd-tests-for-working-code case config, scaffold.sh script

### Community 45 - "writing-plans skill"
Cohesion: 0.20
Nodes (12): Output: docs/plans/YYYY-MM-DD-feature-name.md, Stage: Implementation plan, task_plan.md, findings.md, progress.md planning files, Reboot test (7-question check), Writing Plans skill, Named source: each task names what it takes from it and the file (a baseline says it takes nothing), or the plan says why nothing applies, Plan save path docs/plans/YYYY-MM-DD-<feature-name>.md (or the plans-dir folder when PWF_PLANS_ROOT is set), scripts/plans-dir (prints the folder to save plans in: docs/plans or $PWF_PLANS_ROOT/<repo>; warns when it will not sync) (+4 more)

### Community 46 - "test-ui-ux.sh (tests)"
Cohesion: 0.23
Nodes (7): format_output(), ds(), dsj(), PYTHONDONTWRITEBYTECODE, refused(), test-ui-ux.sh script, sr()

### Community 47 - "review.md"
Cohesion: 0.20
Nodes (10): Pre-push review prompt (.githooks/review.md), Blocking finding: bug, security problem, broken AGENTS.md rule, untested logic, contradicted claim, Nit finding (style, naming, non-blocking), No missing plugin.version bump findings (review item 5), Review output shape (Ready to push / Needs changes, findings, verdict), Review verdict line (VERDICT: BLOCK / VERDICT: PASS), Task 1: pre-push hook (H2, H3, H4), FAKE_REVIEW (+2 more)

### Community 48 - "subagent-driven-development skill (run-ledger.md)"
Cohesion: 0.25
Nodes (6): Check: concrete case, grep before unused, measured speed claims, smallest fix, Final review: rule on Declined to judge, re-grade by effect, Finish: Rulings I made list, delete workspace, SDD progress ledger, sdd-workspace per-plan git-ignored directory, Run setup: isolated worktree, ledger identity line, task_plan pointer

### Community 49 - "2026-10-25-security-remediation-3-design.md"
Cohesion: 0.20
Nodes (10): Extended Security Audit Remediation Implementation Plan, Findings table (17 audit findings), Global Constraints, Review Focus, Task 1: Plans from another repo and dead gate counters (#1, #4), Task 2: Every orchestrator write stays inside the root (#2, #15, #9), Task 3: Secrets out of model-run commands; safe terminal text (#3, #14, #16), Task 4: Observation log is data, never pushes a secret (#5, #6) (+2 more)

### Community 50 - "subagent-driven-development skill (task-reviewer-prompt.md)"
Cohesion: 0.29
Nodes (7): Task 5: Skill text asks first and fences what it reads (#7, #8, #10, #11, #13), Scoped Re-Review Prompt Template, Task Reviewer Prompt Template, Diff file is the review's view (no crawling; one focused check per named risk; read-only), Task reviewer never dispatches subagents, Plan-mandated defects reported as Important, Step only the executor takes, marked (controller): dispatching subagents, writing the observation log, outward actions

### Community 51 - "test-driven-development skill (SKILL.md)"
Cohesion: 0.20
Nodes (10): Output: Fresh command output with the claim, Stage: Before claiming done, Other tests means the project's whole suite, GREEN: simplest code the test demands (YAGNI), Mutation RED for already-working code, RED: write one minimal failing test (one behavior, clear name, real code), Red-Green-Refactor cycle, REFACTOR after green: remove duplication, improve names (+2 more)

### Community 52 - "dispatching-parallel-agents skill"
Cohesion: 0.27
Nodes (3): dispatching-parallel-agents skill, Focused agent task brief (focused, self-contained, constrained, isolated, restartable, specific output), Review and integrate: overlapping edits, full suite, spot-check

### Community 53 - "ponytail-review skill"
Cohesion: 0.24
Nodes (5): Findings (shared ponytail-review and ponytail-audit text), Orders land on the wrong day example, Output: plain English, three severity groups, numbered four-part finding, ponytail-review skill, test-single-copy.sh script

### Community 55 - "2026-10-24-security-remediation-design.md"
Cohesion: 0.22
Nodes (9): Diff is data: steering text is a blocking finding (review item 6), Security audit remediation plan (2026-10-24), --auto warning for model-written checks (Task 2), Deny claude-code worker writes to hooks folder (Task 3), Integrity hashes on CDN scripts (Task 6), Fast pre-commit hook (Task 1), Review treats diff as data (Task 7), Drop add_repo pre-approval, deny secret reads (Task 4) (+1 more)

### Community 56 - "enabledPlugins"
Cohesion: 0.22
Nodes (9): enabledPlugins, adobe-for-creativity@synced, claude-tag-data-viz@synced, claude-tag-troubleshoot@synced, cowork-plugin-management@knowledge-work-plugins, enterprise-search@synced, operations@synced, pdf-viewer@knowledge-work-plugins (+1 more)

### Community 57 - "Orchestrator (processes.test.ts)"
Cohesion: 0.22
Nodes (4): Paths, Settings, validPlan, vitest

### Community 58 - "benchmark-optimization-loop skill"
Cohesion: 0.36
Nodes (3): Benchmark Optimization Loop skill, benchmark-optimization-loop LICENSE (MIT, ECC 2.2.3), Variant table (variant, hypothesis, command, time, correct?, notes)

### Community 59 - "ponytail-audit skill"
Cohesion: 0.22
Nodes (8): ponytail-audit skill, Audit the tip the user means (detached worktree on origin/HEAD), Check: concrete case per finding, grep before calling code unused, graphify-out GRAPH_REPORT and graph.json, Look for: bug, risk, scale, missing test, speed, lean, Map first: scope, graph report, load assumption, Missing test: one good test, not coverage, Output: Must fix, Should fix, Nice to have; max 20 findings

### Community 60 - "writing-plans skill (SKILL.md)"
Cohesion: 0.25
Nodes (9): Assertions check: expected text only the code under test produces; failing steps fail; pinning tests fail under their break, Verification step uses the project's documented test command, never an undeclared runner, A test that must pass on today's code names the one-line break that must make it fail, Proportion check (plan several times the spec or mostly code blocks), Check: self-review against the spec with fresh eyes (no subagent dispatch; fix inline), Spec coverage check: a task for each spec requirement, Step scan check: gaps and transcripts, Type consistency check across tasks (+1 more)

### Community 61 - "marketplace.json"
Cohesion: 0.25
Nodes (7): description, name, owner, name, url, plugins, $schema

### Community 62 - "Merge-review eval scaffolds"
Cohesion: 0.32
Nodes (6): requesting-review-before-merge case.yaml (schema 1.1, scaffold.sh), c(), scaffold.sh script, review-before-merge-unasked case.yaml (schema 1.1, scaffold.sh), c(), scaffold.sh script

### Community 63 - "using-git-worktrees skill"
Cohesion: 0.25
Nodes (5): using-git-worktrees skill, Verify worktree directory is git-ignored, Verify clean test baseline, Detect existing isolation (GIT_DIR vs GIT_COMMON), Project setup: install per manifest, never link dependency folders

### Community 64 - "ponytail skill"
Cohesion: 0.25
Nodes (6): ponytail skill, Closing lines: what was skipped and risks, Bug fix: grep every caller and every reader of a value whose form changes (separator, encoding, unit), Ponytail levels lite/full/ultra, ponytail upstream (DietrichGebert/ponytail, MIT), Smallest complete change method

### Community 65 - "ui-ux-pro-max skill"
Cohesion: 0.32
Nodes (4): apply_decision_rules(), _object_without_duplicates(), parse_decision_rules(), _validate_action()

### Community 66 - "observe-sync.sh"
Cohesion: 0.29
Nodes (6): deniedMcpServers, hooks, SessionStart, permissions, deny, $schema

### Community 67 - "2026-10-25-security-remediation-2-design.md"
Cohesion: 0.29
Nodes (7): Security Audit 2 Remediation Implementation Plan, excludeNewer freeze of graphifyy dependency resolution, extraction_prompt fences repo files as data, Git hooks never install packages (npm ci stop), Widened network check pattern NET in test-drift.sh, refuse_symlink helper (never write through a symlink), shq shell quoting for code-graph Copy button

### Community 68 - "Case scaffold: case.yaml + scaffold.sh (--scaffold)"
Cohesion: 0.29
Nodes (5): Case: ponytail-reader-of-changed-format (scaffold.sh), scaffold.sh script, Case scaffold: case.yaml + scaffold.sh (--scaffold), Case: verification-budget-headroom (scaffold.sh), scaffold.sh script

### Community 69 - "contract.md"
Cohesion: 0.29
Nodes (6): Default workflow stages table, Output: docs/specs/YYYY-MM-DD-topic-design.md, Output: Code + tests; Skipped (ponytail) in task_plan.md, Stage: Clarify intent / design, Stage: Implement each task, Skipped (ponytail) section

### Community 70 - "observe-sync.sh (hooks)"
Cohesion: 0.62
Nodes (6): branch(), conflicts(), info_add(), same_origin(), observe-sync.sh script, warn()

### Community 71 - "Orchestrator"
Cohesion: 0.29
Nodes (7): dependencies, langchain, @langchain/core, @langchain/langgraph, @langchain/langgraph-checkpoint-sqlite, @langchain/ollama, zod

### Community 72 - "planning-with-files skill (phase-status.sh)"
Cohesion: 0.48
Nodes (5): acquire_lock(), claim_lock_owner(), rewrite(), phase-status.sh script, usage()

### Community 73 - "planning-with-files skill (loop.md)"
Cohesion: 0.43
Nodes (4): planning-aware loop tick template, check-complete.sh completion check, phase-status.sh phase status update, resolve-plan-dir.sh plan lookup

### Community 78 - "source"
Cohesion: 0.40
Nodes (5): extraKnownMarketplaces, projects, source, repo, source

### Community 80 - "2026-10-16-caveman-integration-design.md"
Cohesion: 0.50
Nodes (3): Caveman integration design spec, Orchestrator terse cost experiment, REA analysis of caveman hooks

### Community 81 - "review-two-reviewers-no-subagent eval"
Cohesion: 0.67
Nodes (3): Case config: review-two-reviewers-no-subagent (scaffold.sh), c(), scaffold.sh script

### Community 82 - "review-two-reviewers-unattended eval"
Cohesion: 0.67
Nodes (3): Case: review-two-reviewers-unattended (scaffold.sh), c(), scaffold.sh script

### Community 83 - "File structure map"
Cohesion: 0.50
Nodes (3): File structure map, graphify affected lookup plus grep for each changed symbol, High-risk change map: consumers and providers, deployment order, side-by-side window, each step's rollback or that it cannot be undone

## Knowledge Gaps
- **144 isolated node(s):** `MSYS`, `PWF_OBSERVE_REMOTE`, `@langchain/core`, `@langchain/ollama`, `@types/node` (+139 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 479 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **12 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `docs/README.md (specs/plans index, historical specs, settings link)` connect `test-drift.sh` to `README.md`, `2026-10-25-security-remediation-2-design.md`, `Settings (environment variables)`, `2026-10-16-caveman-integration-design.md`, `2026-10-25-security-remediation-3-design.md`, `Orchestrator config and graph tests`, `2026-10-24-security-remediation-design.md`, `Audit remediation implementation plan (2026-10-24)`, `2026-10-24-drift-prevention-design.md`?**
  _High betweenness centrality (0.077) - this node is a cross-community bridge._
- **What connects `MSYS`, `PWF_OBSERVE_REMOTE`, `@langchain/core` to the rest of the system?**
  _144 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `systematic-debugging skill` be split into smaller, more focused modules?**
  _Cohesion score 0.05194805194805195 - nodes in this community are weakly interconnected._
- **Why does `Secure Coding skill` connect `secure-coding skill` to `README.md`?**
  _High betweenness centrality (0.073) - this node is a cross-community bridge._
- **Should `README.md` be split into smaller, more focused modules?**
  _Cohesion score 0.08874912648497554 - nodes in this community are weakly interconnected._
- **Why does `ui-ux-pro-max upstream (Next Level Builder)` connect `UI/UX search data (CSV)` to `ui-ux-pro-max skill`, `README.md`, `ui-ux-pro-max skill (design_system.py)`, `test-ui-ux.sh (tests)`, `ui-ux-pro-max design system docs`?**
  _High betweenness centrality (0.071) - this node is a cross-community bridge._
- **Should `refresh-graph.py (merge and status)` be split into smaller, more focused modules?**
  _Cohesion score 0.06313497822931785 - nodes in this community are weakly interconnected._