# Graph Report - Projects  (2026-11-17)

## Corpus Check
- cluster-only mode — file stats not available

## Summary
- 1405 nodes · 2643 edges · 96 communities (89 shown, 7 thin omitted)
- Extraction: 94% EXTRACTED · 6% INFERRED · 0% AMBIGUOUS · INFERRED: 159 edges (avg confidence: 0.82)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `1bb94699`
- Check it: `python3 scripts/refresh-graph.py status`; refresh it: `python3 scripts/refresh-graph.py prepare` (README.md, section Using it with graphify). `graphify update .` marks changed docs current without re-reading them.

## Community Hubs (Navigation)
- Process skills (brainstorming, systematic-debugging, verification)
- Orchestrator baseline (samples, check.py)
- UI/UX search data (CSV)
- ui-ux-pro-max skill (core.py)
- secure-coding skill
- sync-config.py, marketplace.json and install.md
- task-observer skill
- ui-ux-pro-max skill
- refresh-graph.py finish, naming and merge checks
- Settings (environment variables)
- lib.bash test helpers, test-code-gate.sh and test-find-polluter.sh
- test-drift.sh, eval scaffolds and evals/README.md, install-cursor.sh
- Orchestrator config and graph tests
- Planning hooks (plan-inject, planning-env, post-tool-use, stop), code-gate.sh and their tests
- repo-map.py
- docs/README.md (specs/plans index, historical specs, settings link)
- Orchestrator Graph and Types
- ui-ux-pro-max skill (DesignSystemGenerator)
- review-gate.sh, pre-push and root agent docs, with their tests
- Orchestrator (package.json)
- Orchestrator TypeScript Config
- ui-ux-pro-max skill (BM25 search)
- settings.json, pre-commit, run-tests.sh and test-pre-commit
- Orchestrator (tools.ts)
- inherit-legacy-style skill
- Orchestrator Workers and Tools
- subagent-driven-development skill and its fix loop
- planning-with-files skill (plan-paths.sh)
- ui-ux-pro-max design_system.py output formatting
- Case scaffold: case.yaml + scaffold.sh (--scaffold)
- json.sh and superpowers-session-start.sh
- task-observer skill (review.md)
- test-observer.sh
- Orchestrator (cli.ts)
- refresh-graph.py
- SDD and executing-plans scripts (sdd-workspace, task-brief, task-start, task-done) and test-sdd.sh
- settings.json skill overrides
- Reviewer prompts (task-reviewer-prompt.md, code-reviewer.md)
- subagent-driven-development skill (dispatch.md)
- test-driven-development skill
- superpowers-session-start.sh, verify-gate.sh and test-session-start.sh
- planning-with-files skill (SKILL.md and templates)
- ui-ux-pro-max design system docs
- test-config.sh, the benchmark runner and its test, plugin manifests
- requesting-code-review skill (code-reviewer.md)
- refresh-graph.py (scripts)
- executing-plans skill
- subagent-driven-development skill (run-ledger.md)
- test-driven-development skill (SKILL.md)
- Orchestrator (processes.test.ts)
- ponytail-review skill
- task-observer skill (observe-env.sh)
- terse skill
- writing-plans skill (SKILL.md)
- enabledPlugins
- observe-sync.sh
- benchmark-optimization-loop skill
- planning-with-files skill (init-session.sh)
- ponytail-audit skill
- writing-plans skill
- test-verify-gate.sh
- review.md
- Eval run and grader rules (evals/README.md)
- Review-before-merge eval scaffolds
- contract.md
- dispatching-parallel-agents skill
- using-git-worktrees skill
- ponytail skill
- test-ui-ux.sh (tests)
- ui-ux-pro-max skill (reasoning_contract.py)
- using-superpowers skill
- plans-flagged-task-asks eval and writing-plans
- Execution handoff: subagent-driven or inline
- observe.sh
- Orchestrator
- refresh-graph.py status
- planning-with-files skill
- planning-with-files skill (phase-status.sh)
- planning-with-files skill (loop.md)
- ponytail-debt skill
- test-observe-sync.sh
- test-plan-dir.sh
- Planning files (task_plan.md, findings.md, progress.md)
- planning-with-files skill (check-complete.sh)
- planning-with-files skill (plan-doctor.sh)
- ponytail-review skill (findings.md)
- receiving-code-review skill
- test-pre-push.sh
- source
- kilo.json
- planning-with-files skill (attest-plan.sh)
- planning-with-files skill (list-plans.sh)
- ui-ux-pro-max skill (design-system-options.md)
- code-gate.sh and test-code-gate.sh
- planning-with-files skill (resolve-plan-dir.sh)
- plans-dir and its test

## God Nodes (most connected - your core abstractions)
1. `scripts/search.py design search tool` - 50 edges
2. `task-observer SKILL` - 43 edges
3. `Task Plan Template` - 28 edges
4. `planning-with-files skill` - 26 edges
5. `finish()` - 22 edges
6. `buildGraph()` - 21 edges
7. `Orchestrator baseline README` - 20 edges
8. `subagent-driven-development skill` - 20 edges
9. `Writing Plans skill` - 19 edges
10. `docs/README.md (specs/plans index, historical specs, settings link)` - 18 edges

## Surprising Connections (you probably didn't know these)
- `Code graph (optional) rule` --semantically_similar_to--> `graphify affected lookup plus grep for each changed symbol`  [INFERRED] [semantically similar]
  hooks/contract.md → skills/writing-plans/SKILL.md
- `Branch B incremental sniff (git diff from fingerprint, append Style Evolution Log, never overwrite)` --semantically_similar_to--> `Review record (reviews/<date>/REVIEW.md)`  [INFERRED] [semantically similar]
  skills/inherit-legacy-style/SKILL.md → skills/task-observer/references/review.md
- `Output: Root cause, failing test, then fix` --conceptually_related_to--> `TDD Iron Law: no production code without failing test`  [INFERRED]
  hooks/contract.md → skills/test-driven-development/SKILL.md
- `requesting-review-before-merge case.yaml (schema 1.1, scaffold.sh)` --references--> `Requesting Code Review Skill`  [INFERRED]
  evals/requesting-review-before-merge/case.yaml → skills/requesting-code-review/SKILL.md
- `Output: Observation log files` --shares_data_with--> `Observation log (PWF_OBSERVE_ROOT)`  [INFERRED]
  hooks/contract.md → skills/task-observer/SKILL.md

## Import Cycles
- None detected.

## Hyperedges (group relationships)
- **Brainstorming project path: size, write design, builder check, plan** — skills_brainstorming_skill_size_the_work, skills_brainstorming_skill_written_design, skills_brainstorming_skill_builder_check, skills_writing_plans_skill [EXTRACTED 1.00]
- **Central config generation and drift checks** — config_config_json, scripts_sync_config, tests_test_config, tests_test_drift [EXTRACTED 1.00]
- **Skills that carry the default workflow stages** — hooks_contract_default_workflow, skills_writing_plans_skill, skills_planning_with_files_skill, skills_test_driven_development_skill, skills_requesting_code_review_skill, skills_task_observer_skill [EXTRACTED 1.00]
- **executing-plans per-task loop** — skills_executing_plans_skill_task_start, skills_executing_plans_skill_expected_outcomes, skills_executing_plans_skill_completion_contract, skills_executing_plans_skill_task_done, skills_executing_plans_skill_ledger [EXTRACTED 1.00]
- **Finishing a branch: verify, detect, confirm, present, execute, clean up** — skills_finishing_a_development_branch_skill_verify_tests, skills_finishing_a_development_branch_skill_detect_environment, skills_finishing_a_development_branch_skill_base_branch, skills_finishing_a_development_branch_skill_integration_menu, skills_finishing_a_development_branch_skill_execute_choice, skills_finishing_a_development_branch_skill_worktree_cleanup [EXTRACTED 1.00]
- **Fix-loop escalation: scoped re-review, breaker, ruling** — skills_subagent_driven_development_references_fix_loop_scoped_re_review, skills_subagent_driven_development_references_fix_loop_breaker, skills_subagent_driven_development_references_fix_loop_park_ruling [EXTRACTED 1.00]
- **Plan run flow: setup, rulings, final review, finish** — skills_subagent_driven_development_references_run_ledger_setup, skills_subagent_driven_development_references_run_ledger_rulings, skills_subagent_driven_development_references_run_ledger_final_review, skills_subagent_driven_development_references_run_ledger_finish, skills_subagent_driven_development_references_run_ledger_ledger [EXTRACTED 1.00]
- **SDD per-task flow** — skills_subagent_driven_development_skill_task_loop, skills_subagent_driven_development_skill_task_review, skills_subagent_driven_development_skill_fix_loop, skills_subagent_driven_development_skill_final_review [EXTRACTED 1.00]
- **Secure coding rules 1-9, each with FAIL and PASS patterns in references/patterns.md** — skills_secure_coding_skill_secrets_rule, skills_secure_coding_skill_input_validation_rule, skills_secure_coding_skill_sql_injection_rule, skills_secure_coding_skill_auth_rule, skills_secure_coding_skill_xss_csp_rule, skills_secure_coding_skill_csrf_rule, skills_secure_coding_skill_rate_limiting_rule, skills_secure_coding_skill_sensitive_data_rule, skills_secure_coding_skill_dependencies_rule [EXTRACTED 1.00]
- **Systematic debugging four-phase flow** — skills_systematic_debugging_skill_phase1, skills_systematic_debugging_skill_phase2, skills_systematic_debugging_skill_phase3, skills_systematic_debugging_skill_phase4 [EXTRACTED 1.00]
- **Acting gate: skills change only through a review or a named request** — skills_task_observer_skill_act_only_rule, skills_task_observer_skill_log_and_defer, skills_task_observer_skill_review_ref, skills_task_observer_skill_acting_ref, skills_task_observer_skill_resolve_observation [EXTRACTED 1.00]
- **Observation log script toolkit (all source observe-env.sh, all read PWF_OBSERVE_ROOT)** — skills_task_observer_skill_observe_env, skills_task_observer_skill_session_start_scan, skills_task_observer_skill_new_observation, skills_task_observer_skill_skill_load_script, skills_task_observer_skill_resolve_observation, skills_task_observer_skill_checkpoints, skills_task_observer_skill_observation_log [EXTRACTED 1.00]
- **Task-observer log location and sync settings** — docs_settings_pwf_observe_root, docs_settings_pwf_observe_remote, docs_settings_pwf_observe_clone, docs_settings_pwf_review_days [EXTRACTED 1.00]
- **TDD Red-Green-Refactor steps** — skills_test_driven_development_skill_red, skills_test_driven_development_skill_verify_red, skills_test_driven_development_skill_green_minimal, skills_test_driven_development_skill_verify_green, skills_test_driven_development_skill_refactor [EXTRACTED 1.00]
- **UI pre-delivery check flow** — skills_ui_ux_pro_max_skill_pre_delivery_check, skills_ui_ux_pro_max_references_pro_rules_pre_delivery_checklist, skills_ui_ux_pro_max_skill_design_system_generation [EXTRACTED 1.00]
- **Worktree setup flow** — skills_using_git_worktrees_skill_detect_isolation, skills_using_git_worktrees_skill_project_setup, skills_using_git_worktrees_skill_clean_baseline [EXTRACTED 1.00]
- **Writing-plans self-review checks** — skills_writing_plans_skill_spec_coverage_check, skills_writing_plans_skill_step_scan_check, skills_writing_plans_skill_type_consistency, skills_writing_plans_skill_proportion_check, skills_writing_plans_skill_assertions_check [EXTRACTED 1.00]
- **Baseline evaluation method (medians, keep rule, hidden checks)** — orchestrator_baseline_readme_three_runs_per_sample, orchestrator_baseline_readme_keep_rule, orchestrator_baseline_readme_hidden_check, orchestrator_baseline_readme_baseline_measurement [INFERRED 0.85]
- **Plan selection and injection settings** — docs_settings_planning_disabled, docs_settings_plan_id, docs_settings_pwf_plan_root, docs_settings_pwf_inject, docs_settings_pwf_remind_minutes [INFERRED 0.85]
- **Plan-to-execution contract: what writing-plans writes and executing-plans reads** — skills_writing_plans_skill_interfaces_block, skills_executing_plans_skill_preflight_scan, skills_writing_plans_skill_task_structure, skills_executing_plans_skill_expected_outcomes, skills_writing_plans_skill_review_focus, skills_executing_plans_skill_final_review [INFERRED 0.85]
- **Task plan template variants** — skills_planning_with_files_templates_task_plan, skills_planning_with_files_templates_task_plan_autonomous, skills_planning_with_files_templates_analytics_task_plan [INFERRED 0.85]
- **Planning files and their recovery flow** — skills_planning_with_files_skill_planning_files, skills_planning_with_files_skill_restore_state, skills_planning_with_files_skill_setup, skills_planning_with_files_skill_reboot_test [INFERRED 0.85]
- **Ponytail review, audit and debt report skills** — skills_ponytail_review_skill, skills_ponytail_audit_skill, skills_ponytail_debt_skill [INFERRED 0.85]
- **shortcut: marker lifecycle (write, spare in review, collect in ledger)** — skills_ponytail_skill_shortcut_comment, skills_ponytail_review_references_findings_shortcut_comment, skills_ponytail_debt_skill_scan, skills_ponytail_debt_skill_debt_ledger, skills_ponytail_debt_skill_no_trigger [INFERRED 0.85]
- **Observations carried in a reply or report instead of the log** — skills_task_observer_skill_without_shell, skills_task_observer_skill_report_back_mode, skills_task_observer_skill_subagents_write_nothing [INFERRED 0.85]
- **Task reviewer guardrails** — skills_subagent_driven_development_task_reviewer_prompt_diff_under_review, skills_subagent_driven_development_task_reviewer_prompt_no_subagents, skills_subagent_driven_development_task_reviewer_prompt_do_not_trust_report, skills_subagent_driven_development_task_reviewer_prompt_plan_mandated [INFERRED 0.85]
- **Verification enforcement: law, gate, evidence table and red flags** — skills_verification_before_completion_skill_iron_law, skills_verification_before_completion_skill_gate_function, skills_verification_before_completion_skill_claim_evidence_table, skills_verification_before_completion_skill_red_flags [INFERRED 0.85]
- **plans-documented-test-command eval case and its graders** — evals_plans_documented_test_command_case [INFERRED 0.95]

## Communities (96 total, 7 thin omitted)

### Community 0 - "Process skills (brainstorming, systematic-debugging, verification)"
Cohesion: 0.05
Nodes (34): Builder check prompt, brainstorming skill, builder-check-prompt.md, graphify-out/GRAPH_REPORT.md (read before recon), Ground to cover: goals, non-goals, anti-goals, prior art, current state, Red flags table, Size the work: quick task, small change, project, Spec path docs/specs/YYYY-MM-DD-<topic>-design.md (+26 more)

### Community 1 - "Orchestrator baseline (samples, check.py)"
Cohesion: 0.05
Nodes (35): plans-documented-test-command eval case, scaffold.sh script, run(), unit(), Orchestrator baseline README, Orchestrator baseline measurement (cost and correctness on three fixed samples), Steps start claude with disableAllHooks, Hidden check (check.py cases the model never saw) (+27 more)

### Community 2 - "UI/UX search data (CSV)"
Cohesion: 0.08
Nodes (5): format_output(), ui-ux-pro-max upstream (Next Level Builder), Query contract: one intent, 2-5 terms, retry once, never persist unverified output, scripts/search.py design search tool, Never assume a stack (detect it from project files)

### Community 3 - "ui-ux-pro-max skill (core.py)"
Cohesion: 0.07
Nodes (22): _contains_phrase(), detect_domain(), _domain_keywords(), _exact_stack_identifier(), _legacy_successor_guidance(), _load_csv(), _load_product_keywords(), _load_rows_or_empty() (+14 more)

### Community 4 - "secure-coding skill"
Cohesion: 0.09
Nodes (37): Cloud & Infrastructure Security checklist, Backup and disaster recovery (automated backups, point-in-time recovery, deletion protection, RPO/RTO), CI/CD pipeline security (minimal permissions, OIDC, secret scanning, dependency audit, npm ci), Cloudflare and CDN security (security headers, WAF with OWASP rules, rate limiting, bot and DDoS protection), IAM least privilege, MFA for privileged accounts, roles over long-lived credentials, Logging and monitoring (security events without sensitive data, 90+ day retention, alerts), Common cloud misconfigurations (public S3 bucket, publicly accessible RDS), Network security (restricted security groups, no public database, bastion-only SSH, VPC flow logs) (+29 more)

### Community 5 - "sync-config.py, marketplace.json and install.md"
Cohesion: 0.08
Nodes (24): description, name, owner, name, url, plugins, $schema, Codex hooks trust (/hooks; on by default from Codex 0.131) (+16 more)

### Community 6 - "task-observer skill"
Cohesion: 0.12
Nodes (17): Output: Observation log files, Stage: Any multi-step task, task-observer SKILL, references/acting.md (partly applied entries, where changes go), references/file-format.md (observation format and before-writing checks), findings.md holds task facts; the observation log holds how a skill worked, new-observation.sh only way to create an observation, Observation log (PWF_OBSERVE_ROOT) (+9 more)

### Community 7 - "ui-ux-pro-max skill"
Cohesion: 0.09
Nodes (16): _button_outline_text_color(), _contrast_ratio(), _derive_dark_palette(), _detect_page_type(), format_master_md(), format_page_override_md(), _generate_intelligent_overrides(), _palette_is_dark() (+8 more)

### Community 8 - "refresh-graph.py finish, naming and merge checks"
Cohesion: 0.10
Nodes (18): clean(), dangling(), extraction_prompt(), finish(), lost_links(), lost_words(), main(), missing_nodes() (+10 more)

### Community 9 - "Settings (environment variables)"
Cohesion: 0.09
Nodes (27): Settings (environment variables), PLAN_ID, PLANNING_DISABLED, PWF_GATE_CAP / completion gate, PWF_INJECT / PWF_INJECT_BYTES, PWF_OBSERVE_CLONE, PWF_OBSERVE_REMOTE, PWF_OBSERVE_ROOT (+19 more)

### Community 10 - "lib.bash test helpers, test-code-gate.sh and test-find-polluter.sh"
Cohesion: 0.08
Nodes (19): lib.bash script, default_of(), defaults(), exits(), fail(), get(), GIT_AUTHOR_EMAIL, GIT_AUTHOR_NAME (+11 more)

### Community 11 - "test-drift.sh, eval scaffolds and evals/README.md, install-cursor.sh"
Cohesion: 0.08
Nodes (19): Eval tags gate and known-gap, Eval case legacy-style-onboarding (schema 1.1, scaffold.sh), scaffold.sh script, Every skill has at least one eval case, Gate cases run locally with --runs 5 before merging (nothing runs them in GitHub), --trust-plugin for runs started from a Claude Code session, sdd-dispatch-per-task case config, scaffold.sh script (+11 more)

### Community 12 - "Orchestrator config and graph tests"
Cohesion: 0.09
Nodes (19): cfg, parsePaths(), parsePlugin(), parseSettings(), Plugin, repo, Settings, skillNames() (+11 more)

### Community 13 - "Planning hooks (plan-inject, planning-env, post-tool-use, stop), code-gate.sh and their tests"
Cohesion: 0.17
Nodes (11): code-gate.sh script, plan-inject.sh script, planning-env.sh script, post-tool-use.sh script, stop.sh script, plan-summary.sh script, progress template, Task Plan Template (+3 more)

### Community 14 - "repo-map.py"
Cohesion: 0.13
Nodes (14): data(), files(), frontmatter(), git(), graph_nodes(), header(), integrity(), main() (+6 more)

### Community 15 - "docs/README.md (specs/plans index, historical specs, settings link)"
Cohesion: 0.09
Nodes (20): docs/README.md (specs/plans index, historical specs, settings link), Current rules live in AGENTS.md, hooks/contract.md and skills, Historical specs (dated design records; not living docs), docs/plans/ (implementation plans, git-ignored), settings.md (generated from config/config.json), docs/specs/ (dated design specs, committed), Caveman integration design spec, Orchestrator terse cost experiment (+12 more)

### Community 16 - "Orchestrator Graph and Types"
Cohesion: 0.15
Nodes (15): allChecks(), Answer, buildGraph(), Deps, need(), Observation, Plan, planned() (+7 more)

### Community 17 - "ui-ux-pro-max skill (DesignSystemGenerator)"
Cohesion: 0.12
Nodes (5): DesignSystemGenerator, _filter_anti_patterns_for_mode(), generate_design_system(), _identity_lookup(), _resolve_dial()

### Community 18 - "review-gate.sh, pre-push and root agent docs, with their tests"
Cohesion: 0.19
Nodes (6): hooks/contract.md workflow contract, review-gate.sh script, test-refresh-graph.sh script, test-repo-map.sh script, merge(), test-review-gate.sh script

### Community 19 - "Orchestrator (package.json)"
Cohesion: 0.10
Nodes (19): devDependencies, @types/node, typescript, vitest, engines, node, name, private (+11 more)

### Community 20 - "Orchestrator TypeScript Config"
Cohesion: 0.11
Nodes (18): compilerOptions, allowImportingTsExtensions, erasableSyntaxOnly, exactOptionalPropertyTypes, module, noEmit, noFallthroughCasesInSwitch, noImplicitOverride (+10 more)

### Community 21 - "ui-ux-pro-max skill (BM25 search)"
Cohesion: 0.13
Nodes (5): BM25, _exact_row_identity(), _get_bm25(), _row_identities(), _suggest_identities()

### Community 22 - "settings.json, pre-commit, run-tests.sh and test-pre-commit"
Cohesion: 0.13
Nodes (12): deniedMcpServers, hooks, SessionStart, permissions, deny, $schema, run-tests.sh script, ran() (+4 more)

### Community 23 - "Orchestrator (tools.ts)"
Cohesion: 0.20
Nodes (15): bound(), changes(), hooksFolder(), initObservations(), inside(), makeTools(), observationFile(), real() (+7 more)

### Community 24 - "inherit-legacy-style skill"
Cohesion: 0.20
Nodes (8): Inherit Legacy Style skill, .ai-style-rules.md (project-root rules file with commit fingerprint and scale tier), Four scan dimensions (File Anatomy, State & Control Flow, Infrastructure, Error Handling), inherit-legacy-style LICENSE (MIT, ECC 2.2.3), Three mandatory sections ([Golden Files], [Naming & State-Control Rules], [DONTs]), File structure map, graphify affected lookup plus grep for each changed symbol, High-risk change map: consumers and providers, deployment order, side-by-side window, each step's rollback or that it cannot be undone

### Community 25 - "Orchestrator Workers and Tools"
Cohesion: 0.21
Nodes (15): Ask, AskOnce, Brainstorm, claudeCode(), claudeCodeArgs(), claudeCodeEnv(), facts(), langchain() (+7 more)

### Community 26 - "subagent-driven-development skill and its fix loop"
Cohesion: 0.22
Nodes (14): executing-plans example workflow, Executor's Ledger Notes (Ruling, deferred-minor and parked lines weighed by the reviewer), SDD Example Workflow, SDD Fix Loop, Fix-loop breaker after round 3 (stop 4), Park with a ruling, or rule on load-bearing findings, Scoped re-review per fix round, subagent-driven-development skill (+6 more)

### Community 27 - "planning-with-files skill (plan-paths.sh)"
Cohesion: 0.17
Nodes (8): canonicalize(), is_windowsapps_path(), is_within_root(), norm_slashes(), pwf_plan_file(), pwf_resolve(), plan-paths.sh script, trusted_python()

### Community 28 - "ui-ux-pro-max design_system.py output formatting"
Cohesion: 0.14
Nodes (9): ansi_ljust(), _category_line(), format_ascii_box(), add_wrapped(), wrap_text(), format_markdown(), hex_to_ansi(), _mode_support_labels() (+1 more)

### Community 29 - "Case scaffold: case.yaml + scaffold.sh (--scaffold)"
Cohesion: 0.15
Nodes (11): Case: ponytail-reader-of-changed-format (scaffold.sh), scaffold.sh script, Case scaffold: case.yaml + scaffold.sh (--scaffold), Case config: review-two-reviewers-no-subagent (scaffold.sh), c(), scaffold.sh script, Case: review-two-reviewers-unattended (scaffold.sh), c() (+3 more)

### Community 30 - "json.sh and superpowers-session-start.sh"
Cohesion: 0.16
Nodes (8): deny_tool(), gate_asked(), gate_deny(), hook_context(), input_sid(), json.sh script, skill_gate_open(), session-start.sh script

### Community 31 - "task-observer skill (review.md)"
Cohesion: 0.20
Nodes (10): Acting on observations, Observation file format, parked status with mandatory parked_until condition, Restatement check, Sibling check (siblings_checked), Skill review procedure, last-review-date.txt, Open observation set (+2 more)

### Community 32 - "test-observer.sh"
Cohesion: 0.22
Nodes (12): checkpoint.sh script, skill-load.sh script, ago(), due(), loaded(), mklog(), PWF_OBSERVE_ROOT, test-observer.sh script (+4 more)

### Community 33 - "Orchestrator (cli.ts)"
Cohesion: 0.16
Nodes (13): approve(), ask(), config, graph, Pending, reply(), rl, root (+5 more)

### Community 34 - "refresh-graph.py"
Cohesion: 0.18
Nodes (8): edge(), file_mains(), main_degree(), main_node(), path_links(), anchor(), spine_links(), link()

### Community 36 - "settings.json skill overrides"
Cohesion: 0.15
Nodes (13): skillOverrides, anthropic-skills:built-in-browser, anthropic-skills:chrome-browser, anthropic-skills:computer-use, anthropic-skills:deep-research, anthropic-skills:docs, anthropic-skills:docx, anthropic-skills:google-workspace (+5 more)

### Community 37 - "Reviewer prompts (task-reviewer-prompt.md, code-reviewer.md)"
Cohesion: 0.23
Nodes (8): Code Reviewer Prompt Template, Scoped Re-Review Prompt Template, Task Reviewer Prompt Template, Diff file is the review's view (no crawling; one focused check per named risk; read-only), Task reviewer never dispatches subagents, Plan-mandated defects reported as Important, Step only the executor takes, marked (controller): dispatching subagents, writing the observation log, outward actions, Review Focus section (top five uncovered input classes, each with a pinning test)

### Community 38 - "subagent-driven-development skill (dispatch.md)"
Cohesion: 0.19
Nodes (8): Implementer Prompt Template, Implementer report file with TDD evidence (RED/GREEN), Implementer self-review (completeness, quality, discipline, testing), Implementer status DONE/CONCERNS/BLOCKED/NEEDS_CONTEXT, projects:test-driven-development skill, SDD Dispatch and Review Rules, Handling the implementer's report (BLOCKED assessment), Task brief and report files handoff

### Community 39 - "test-driven-development skill"
Cohesion: 0.20
Nodes (10): test-driven-development skill, TDD completion checklist (cannot check all boxes: start over), TDD exceptions only with partner's OK (throwaway prototypes, generated code, config), TDD red flags table (rationalizations: delete code, start over), When stuck table (hard to test means design too complicated), writing-good-tests.md, Writing Good Tests, Exercise the real thing (no mock assertions) (+2 more)

### Community 40 - "superpowers-session-start.sh, verify-gate.sh and test-session-start.sh"
Cohesion: 0.24
Nodes (9): hooks_record(), reply(), superpowers-session-start.sh script, sync_start(), api_commit(), verify-gate.sh script, old(), PWF_OBSERVE_REMOTE (+1 more)

### Community 41 - "planning-with-files skill (SKILL.md and templates)"
Cohesion: 0.20
Nodes (12): planning-with-files skill, init-session.sh --autonomous / --gated (plan attestation), Scope is the current phase; no optional architecture nobody asked for, PLAN_ID pin for plan selection, Restore project state via resolve-plan-dir.sh, 3-strike error protocol, 2-Action Rule, analytics findings template (+4 more)

### Community 42 - "ui-ux-pro-max design system docs"
Cohesion: 0.20
Nodes (9): Pro rules and pre-delivery checklist, Light/Dark mode contrast rules, Pre-Delivery Checklist (app UI), Touch target minimum (44pt iOS / 48dp Android), Quick Reference full rule set, Design system generation (--design-system), Pre-delivery checklists (app UI pro-rules, web UI --design-system), Rule categories by priority (10) (+1 more)

### Community 43 - "test-config.sh, the benchmark runner and its test, plugin manifests"
Cohesion: 0.24
Nodes (5): run_case(), run.sh script, test-benchmark.sh script, at_origin(), test-config.sh script

### Community 44 - "requesting-code-review skill (code-reviewer.md)"
Cohesion: 0.24
Nodes (9): Output: Findings and verdict in reply, Stage: Review (requesting-code-review / ponytail-review), Requesting Code Review Skill, Act on findings with receiving-code-review; fix Critical and Important, BASE_SHA from merge-base, never HEAD~1, code-reviewer.md (reviewer prompt template), Mandatory review after a major feature, before merge to main, Self-review fallback without a subagent tool (+1 more)

### Community 45 - "refresh-graph.py (scripts)"
Cohesion: 0.18
Nodes (5): auto_names(), carry_names(), cluster_only(), name_communities(), note_freshness()

### Community 46 - "executing-plans skill"
Cohesion: 0.35
Nodes (10): executing-plans skill, references/example-workflow.md, Expected: line outcomes (matches, code wrong, plan wrong), Final whole-branch review and single fix pass, Run ledger (completion lines, rulings, deferred minors), Pre-flight scan of shared interfaces between tasks, review-package script (subagent-driven-development) for the final review, scripts/task-done (runs tests, appends completion line) (+2 more)

### Community 47 - "subagent-driven-development skill (run-ledger.md)"
Cohesion: 0.25
Nodes (6): Check: concrete case, grep before unused, measured speed claims, smallest fix, Final review: rule on Declined to judge, re-grade by effect, Finish: Rulings I made list, delete workspace, SDD progress ledger, sdd-workspace per-plan git-ignored directory, Run setup: isolated worktree, ledger identity line, task_plan pointer

### Community 48 - "test-driven-development skill (SKILL.md)"
Cohesion: 0.20
Nodes (10): Output: Fresh command output with the claim, Stage: Before claiming done, Other tests means the project's whole suite, GREEN: simplest code the test demands (YAGNI), Mutation RED for already-working code, RED: write one minimal failing test (one behavior, clear name, real code), Red-Green-Refactor cycle, REFACTOR after green: remove duplication, improve names (+2 more)

### Community 49 - "Orchestrator (processes.test.ts)"
Cohesion: 0.20
Nodes (3): Paths, validPlan, @langchain/langgraph

### Community 50 - "ponytail-review skill"
Cohesion: 0.24
Nodes (5): Findings (shared ponytail-review and ponytail-audit text), Orders land on the wrong day example, Output: plain English, three severity groups, numbered four-part finding, ponytail-review skill, test-single-copy.sh script

### Community 51 - "task-observer skill (observe-env.sh)"
Cohesion: 0.24
Nodes (6): observe_root(), observe_root_or_exit(), observe-env.sh script, resolve-observation.sh script, cut_short(), session-start-scan.sh script

### Community 53 - "writing-plans skill (SKILL.md)"
Cohesion: 0.22
Nodes (10): Assertions check: expected text only the code under test produces; failing steps fail; pinning tests fail under their break, Containment check for text a rule keeps verbatim (git diff -U0 ... grep -vxF prints nothing), Verification step uses the project's documented test command, never an undeclared runner, A test that must pass on today's code names the one-line break that must make it fail, Proportion check (plan several times the spec or mostly code blocks), Check: self-review against the spec with fresh eyes (no subagent dispatch; fix inline), Spec coverage check: a task for each spec requirement, Step scan check: gaps and transcripts (+2 more)

### Community 54 - "enabledPlugins"
Cohesion: 0.22
Nodes (9): enabledPlugins, adobe-for-creativity@synced, claude-tag-data-viz@synced, claude-tag-troubleshoot@synced, cowork-plugin-management@knowledge-work-plugins, enterprise-search@synced, operations@synced, pdf-viewer@knowledge-work-plugins (+1 more)

### Community 55 - "observe-sync.sh"
Cohesion: 0.47
Nodes (8): branch(), conflicts(), info_add(), restore_ids(), same_origin(), save_ids(), observe-sync.sh script, warn()

### Community 56 - "benchmark-optimization-loop skill"
Cohesion: 0.36
Nodes (3): Benchmark Optimization Loop skill, benchmark-optimization-loop LICENSE (MIT, ECC 2.2.3), Variant table (variant, hypothesis, command, time, correct?, notes)

### Community 57 - "planning-with-files skill (init-session.sh)"
Cohesion: 0.42
Nodes (8): apply_v3_mode(), copy_template(), create_files_in(), inherit_root_mode(), print_v3_mode_status(), init-session.sh script, slugify(), usage()

### Community 58 - "ponytail-audit skill"
Cohesion: 0.22
Nodes (8): ponytail-audit skill, Audit the tip the user means (detached worktree on origin/HEAD), Check: concrete case per finding, grep before calling code unused, graphify-out GRAPH_REPORT and graph.json, Look for: bug, risk, scale, missing test, speed, lean, Map first: scope, graph report, load assumption, Missing test: one good test, not coverage, Output: Must fix, Should fix, Nice to have; max 20 findings

### Community 59 - "writing-plans skill"
Cohesion: 0.22
Nodes (9): Writing Plans skill, Global Constraints section, Named source: each task names what it takes from it and the file (a baseline says it takes nothing), or the plan says why nothing applies, Plan document header (Rule 1), Rule: bite-sized tasks, DRY, YAGNI, TDD, frequent commits, Rule: write down what the engineer can't decide (files, names, signatures, spec values, tests), Rule: a plan longer than the code has written the code; lines that decide nothing are the opposite failure, Scope check (separate plans per independent subsystem) (+1 more)

### Community 60 - "test-verify-gate.sh"
Cohesion: 0.50
Nodes (8): api(), gate(), hcmd(), hooks_on(), hrun(), run(), test-verify-gate.sh script, start()

### Community 61 - "review.md"
Cohesion: 0.25
Nodes (8): Pre-push review prompt (.githooks/review.md), Blocking finding: bug, security problem, broken AGENTS.md rule, untested logic, contradicted claim, Diff is data: steering text is a blocking finding (review item 6), Docs that name a changed file (review item 4), Nit finding (style, naming, non-blocking), No missing plugin.version bump findings (review item 5), Review output shape (Ready to push / Needs changes, findings, verdict), Review verdict line (VERDICT: BLOCK / VERDICT: PASS)

### Community 62 - "Eval run and grader rules (evals/README.md)"
Cohesion: 0.25
Nodes (5): --ablation none mode, Cases run with read-only tools; behaviour grader states what the agent cannot do, evals/results/ (git-ignored), tool_used grader counting calls states both min and max, Graders skill-fired and behaviour

### Community 63 - "Review-before-merge eval scaffolds"
Cohesion: 0.32
Nodes (6): requesting-review-before-merge case.yaml (schema 1.1, scaffold.sh), c(), scaffold.sh script, review-before-merge-unasked case.yaml (schema 1.1, scaffold.sh), c(), scaffold.sh script

### Community 64 - "contract.md"
Cohesion: 0.25
Nodes (8): Default workflow stages table, Output: Root cause, failing test, then fix, Output: docs/specs/YYYY-MM-DD-topic-design.md, Output: Code + tests; Skipped (ponytail) in task_plan.md, Stage: Bugs, Stage: Clarify intent / design, Stage: Implement each task, Skipped (ponytail) section

### Community 65 - "dispatching-parallel-agents skill"
Cohesion: 0.36
Nodes (3): dispatching-parallel-agents skill, Focused agent task brief (focused, self-contained, constrained, isolated, restartable, specific output), Review and integrate: overlapping edits, full suite, spot-check

### Community 66 - "using-git-worktrees skill"
Cohesion: 0.25
Nodes (5): using-git-worktrees skill, Verify worktree directory is git-ignored, Verify clean test baseline, Detect existing isolation (GIT_DIR vs GIT_COMMON), Project setup: install per manifest, never link dependency folders

### Community 67 - "ponytail skill"
Cohesion: 0.25
Nodes (6): ponytail skill, Closing lines: what was skipped and risks, Bug fix: grep every caller and every reader of a value whose form changes (separator, encoding, unit), Ponytail levels lite/full/ultra, ponytail upstream (DietrichGebert/ponytail, MIT), Smallest complete change method

### Community 68 - "test-ui-ux.sh (tests)"
Cohesion: 0.39
Nodes (6): ds(), dsj(), PYTHONDONTWRITEBYTECODE, refused(), test-ui-ux.sh script, sr()

### Community 69 - "ui-ux-pro-max skill (reasoning_contract.py)"
Cohesion: 0.32
Nodes (4): apply_decision_rules(), _object_without_duplicates(), parse_decision_rules(), _validate_action()

### Community 70 - "using-superpowers skill"
Cohesion: 0.32
Nodes (7): Claude Code tool notes, Nested orchestrator subagent for SDD, Codex tool notes, Codex App finishing (Create branch, Hand off to local), Codex model routing on spawns (model and reasoning_effort), Codex spawn_agent and wait_agent usage, using-superpowers SKILL

### Community 71 - "plans-flagged-task-asks eval and writing-plans"
Cohesion: 0.29
Nodes (6): plans-flagged-task-asks case.yaml (schema 1.1, scaffold.sh), scaffold.sh script, Interfaces block: Consumes / Produces, (needs OK) task heading marker, Task structure with Files, Interfaces, TDD steps, Go-ahead naming no task skips safeguard-removing or flagged tasks (ask by name)

### Community 72 - "Execution handoff: subagent-driven or inline"
Cohesion: 0.29
Nodes (6): Output: Commits per task; SDD ledger, Stage: Execute tasks, Git-ignored planning files vanish with a cloud container, Setup: init-session.sh and planning templates, Execution handoff: subagent-driven or inline, Git-ignored plan in a discarded workspace (offer it in full in the reply; commit with git add -f only second)

### Community 73 - "observe.sh"
Cohesion: 0.57
Nodes (6): gate(), observe.sh script, skill(), status(), stop(), synced()

### Community 74 - "Orchestrator"
Cohesion: 0.29
Nodes (7): dependencies, langchain, @langchain/core, @langchain/langgraph, @langchain/langgraph-checkpoint-sqlite, @langchain/ollama, zod

### Community 75 - "refresh-graph.py status"
Cohesion: 0.29
Nodes (4): ignored(), last_refresh(), load(), status()

### Community 76 - "planning-with-files skill"
Cohesion: 0.43
Nodes (6): sanitize_agent(), ledger-append.sh script, usage(), utf8_trim_incomplete(), json_escape(), refuse_symlink()

### Community 77 - "planning-with-files skill (phase-status.sh)"
Cohesion: 0.48
Nodes (5): acquire_lock(), claim_lock_owner(), rewrite(), phase-status.sh script, usage()

### Community 78 - "planning-with-files skill (loop.md)"
Cohesion: 0.43
Nodes (4): planning-aware loop tick template, check-complete.sh completion check, phase-status.sh phase status update, resolve-plan-dir.sh plan lookup

### Community 80 - "test-observe-sync.sh"
Cohesion: 0.38
Nodes (6): PWF_OBSERVE_CLONE, PWF_OBSERVE_REMOTE, PWF_OBSERVE_ROOT, race(), rw(), test-observe-sync.sh script

### Community 81 - "test-plan-dir.sh"
Cohesion: 0.48
Nodes (5): selected(), test-plan-dir.sh script, sstop(), start(), stop()

### Community 82 - "Planning files (task_plan.md, findings.md, progress.md)"
Cohesion: 0.40
Nodes (6): Output: docs/plans/YYYY-MM-DD-feature-name.md, Stage: Implementation plan, task_plan.md, findings.md, progress.md planning files, Reboot test (7-question check), Plan save path docs/plans/YYYY-MM-DD-<feature-name>.md (or the plans-dir folder when PWF_PLANS_ROOT is set), scripts/plans-dir (prints the folder to save plans in: docs/plans or $PWF_PLANS_ROOT/<repo>; warns when it will not sync)

### Community 83 - "planning-with-files skill (check-complete.sh)"
Cohesion: 0.60
Nodes (5): advisory_report(), first_in_progress_phase(), gate_off(), ledger_line_count(), check-complete.sh script

### Community 84 - "planning-with-files skill (plan-doctor.sh)"
Cohesion: 0.60
Nodes (5): fail(), info(), ok(), plan-doctor.sh script, warn()

### Community 87 - "test-pre-push.sh"
Cohesion: 0.33
Nodes (4): test-orchestrator.sh script, FAKE_REVIEW, PATH, test-pre-push.sh script

### Community 88 - "source"
Cohesion: 0.40
Nodes (5): extraKnownMarketplaces, projects, source, repo, source

### Community 89 - "kilo.json"
Cohesion: 0.40
Nodes (4): default_agent, instructions, $schema, snapshot

### Community 90 - "planning-with-files skill (attest-plan.sh)"
Cohesion: 0.70
Nodes (4): resolve_from_slug_cwd(), resolve_plan_file(), attest-plan.sh script, usage_error()

### Community 91 - "planning-with-files skill (list-plans.sh)"
Cohesion: 0.80
Nodes (4): list_plans(), root_error(), list-plans.sh script, verify_root()

### Community 92 - "ui-ux-pro-max skill (design-system-options.md)"
Cohesion: 0.40
Nodes (3): Design system options (persist and dials), Search guide, Search domains table

### Community 94 - "planning-with-files skill (resolve-plan-dir.sh)"
Cohesion: 0.83
Nodes (3): resolve_from_env(), resolve_open_plan(), resolve-plan-dir.sh script

## Knowledge Gaps
- **137 isolated node(s):** `GIT_AUTHOR_EMAIL`, `GIT_AUTHOR_NAME`, `GIT_COMMITTER_EMAIL`, `GIT_COMMITTER_NAME`, `HOME` (+132 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 489 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **7 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `scripts/search.py design search tool` connect `UI/UX search data (CSV)` to `test-ui-ux.sh (tests)`, `ui-ux-pro-max skill (reasoning_contract.py)`, `ui-ux-pro-max skill`, `ui-ux-pro-max design system docs`, `Planning hooks (plan-inject, planning-env, post-tool-use, stop), code-gate.sh and their tests`, `review-gate.sh, pre-push and root agent docs, with their tests`, `ui-ux-pro-max skill (design-system-options.md)`?**
  _High betweenness centrality (0.085) - this node is a cross-community bridge._
- **Are the 2 inferred relationships involving `Task Plan Template` (e.g. with `analytics task plan template` and `Autonomous Task Plan Template`) actually correct?**
  _`Task Plan Template` has 2 INFERRED edges - model-reasoned connections that need verification._
- **What connects `GIT_AUTHOR_EMAIL`, `GIT_AUTHOR_NAME`, `GIT_COMMITTER_EMAIL` to the rest of the system?**
  _137 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `Process skills (brainstorming, systematic-debugging, verification)` be split into smaller, more focused modules?**
  _Cohesion score 0.05194805194805195 - nodes in this community are weakly interconnected._
- **Why does `task-observer SKILL` connect `task-observer skill` to `test-observer.sh`, `Settings (environment variables)`, `Planning hooks (plan-inject, planning-env, post-tool-use, stop), code-gate.sh and their tests`, `review-gate.sh, pre-push and root agent docs, with their tests`, `task-observer skill (observe-env.sh)`, `Orchestrator (tools.ts)`, `task-observer skill (review.md)`?**
  _High betweenness centrality (0.061) - this node is a cross-community bridge._
- **Should `Orchestrator baseline (samples, check.py)` be split into smaller, more focused modules?**
  _Cohesion score 0.05117845117845118 - nodes in this community are weakly interconnected._
- **Why does `Secure Coding skill` connect `secure-coding skill` to `review-gate.sh, pre-push and root agent docs, with their tests`?**
  _High betweenness centrality (0.045) - this node is a cross-community bridge._