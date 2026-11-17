# Graph Report - Projects  (2026-11-17)

## Corpus Check
- cluster-only mode — file stats not available

## Summary
- 1407 nodes · 2647 edges · 95 communities (86 shown, 9 thin omitted)
- Extraction: 94% EXTRACTED · 6% INFERRED · 0% AMBIGUOUS · INFERRED: 159 edges (avg confidence: 0.82)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `a43118b5`
- Check it: `python3 scripts/refresh-graph.py status`; refresh it: `python3 scripts/refresh-graph.py prepare` (README.md, section Using it with graphify). `graphify update .` marks changed docs current without re-reading them.

## Community Hubs (Navigation)
- refresh-graph.py finish, naming and merge checks
- Process skills (brainstorming, systematic-debugging, verification)
- Orchestrator baseline (samples, check.py)
- task-observer skill
- task-observer hooks and scripts (observe.sh, observe-sync.sh) and their tests
- UI/UX search data (CSV)
- ui-ux-pro-max skill (core.py)
- secure-coding skill
- ui-ux-pro-max skill
- lib.bash test helpers, test-code-gate.sh and test-find-polluter.sh
- Planning hooks (plan-inject, planning-env, post-tool-use, stop), code-gate.sh and their tests
- Orchestrator config and graph tests
- repo-map.py
- Eval scaffolds, evals/README.md and the repo-map and refresh-graph tests
- Orchestrator Graph and Types
- sync-config.py, marketplace.json and install.md
- ui-ux-pro-max skill (DesignSystemGenerator)
- Orchestrator (package.json)
- Orchestrator TypeScript Config
- ui-ux-pro-max skill (BM25 search)
- settings.json, pre-commit, run-tests.sh and test-pre-commit
- Orchestrator (tools.ts)
- Orchestrator Workers and Tools
- inherit-legacy-style skill
- json.sh
- test-drift.sh, pre-push tests and plans-dir
- subagent-driven-development skill and its fix loop
- planning-with-files skill (plan-paths.sh)
- subagent-driven-development skill (dispatch.md)
- ui-ux-pro-max design_system.py output formatting
- Case scaffold: case.yaml + scaffold.sh (--scaffold)
- Orchestrator (cli.ts)
- planning-with-files skill (SKILL.md and templates)
- superpowers-session-start.sh, pre-push and test-session-start.sh
- SDD and executing-plans scripts (sdd-workspace, task-brief, task-start, task-done) and test-sdd.sh
- settings.json skill overrides
- docs/README.md (specs/plans index, historical specs, settings link)
- finishing-a-development-branch skill
- writing-plans skill
- Code reviewer prompt and the final-review flow
- settings.md
- test-driven-development skill
- ui-ux-pro-max design system docs
- test-config.sh, the benchmark runner and its test, plugin manifests
- requesting-code-review skill (code-reviewer.md)
- executing-plans skill
- planning-with-files skill (init-session.sh)
- subagent-driven-development skill (run-ledger.md)
- test-driven-development skill (SKILL.md)
- Orchestrator (processes.test.ts)
- ponytail-review skill
- terse skill
- writing-plans skill (SKILL.md)
- enabledPlugins
- plans-flagged-task-asks eval and writing-plans
- benchmark-optimization-loop skill
- planning-with-files skill (attest-plan.sh, resolve-plan-dir.sh)
- ponytail-audit skill
- test-verify-gate.sh
- review.md
- marketplace.json
- Eval run and grader rules (evals/README.md)
- Review-before-merge eval scaffolds
- contract.md
- using-git-worktrees skill
- ponytail skill
- test-ui-ux.sh (tests)
- ui-ux-pro-max skill (reasoning_contract.py)
- using-superpowers skill
- Orchestrator
- dispatching-parallel-agents skill
- planning-with-files skill
- planning-with-files skill (phase-status.sh)
- planning-with-files skill (loop.md)
- ponytail-debt skill
- test-plan-dir.sh
- task-observer skill (signals.md)
- planning-with-files skill (check-complete.sh)
- planning-with-files skill (plan-doctor.sh)
- ponytail-review skill (findings.md)
- receiving-code-review skill
- source
- install.md
- test-review-gate.sh
- kilo.json
- planning-with-files skill (list-plans.sh)
- ui-ux-pro-max skill (design-system-options.md)
- code-gate.sh and test-code-gate.sh
- 2026-10-16-caveman-integration-design.md
- 2026-10-14-unified-plugin-design.md
- verify-gate.sh
- 2026-10-16-skill-format-design.md
- README.md
- legacy-style-onboarding eval
- small-task-no-legacy-style eval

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
- `Output: Observation log files` --shares_data_with--> `Observation log (PWF_OBSERVE_ROOT)`  [INFERRED]
  hooks/contract.md → skills/task-observer/SKILL.md
- `Output: Root cause, failing test, then fix` --conceptually_related_to--> `TDD Iron Law: no production code without failing test`  [INFERRED]
  hooks/contract.md → skills/test-driven-development/SKILL.md
- `requesting-review-before-merge case.yaml (schema 1.1, scaffold.sh)` --references--> `Requesting Code Review Skill`  [INFERRED]
  evals/requesting-review-before-merge/case.yaml → skills/requesting-code-review/SKILL.md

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

## Communities (95 total, 9 thin omitted)

### Community 0 - "refresh-graph.py finish, naming and merge checks"
Cohesion: 0.05
Nodes (35): auto_names(), carry_names(), clean(), cluster_only(), dangling(), edge(), extraction_prompt(), file_mains() (+27 more)

### Community 1 - "Process skills (brainstorming, systematic-debugging, verification)"
Cohesion: 0.05
Nodes (34): Builder check prompt, brainstorming skill, builder-check-prompt.md, graphify-out/GRAPH_REPORT.md (read before recon), Ground to cover: goals, non-goals, anti-goals, prior art, current state, Red flags table, Size the work: quick task, small change, project, Spec path docs/specs/YYYY-MM-DD-<topic>-design.md (+26 more)

### Community 2 - "Orchestrator baseline (samples, check.py)"
Cohesion: 0.05
Nodes (35): plans-documented-test-command eval case, scaffold.sh script, run(), unit(), Orchestrator baseline README, Orchestrator baseline measurement (cost and correctness on three fixed samples), Steps start claude with disableAllHooks, Hidden check (check.py cases the model never saw) (+27 more)

### Community 3 - "task-observer skill"
Cohesion: 0.08
Nodes (27): Output: Observation log files, Stage: Any multi-step task, Acting on observations, Observation file format, parked status with mandatory parked_until condition, Restatement check, Sibling check (siblings_checked), Skill review procedure (+19 more)

### Community 4 - "task-observer hooks and scripts (observe.sh, observe-sync.sh) and their tests"
Cohesion: 0.07
Nodes (38): gate(), observe.sh script, skill(), status(), stop(), branch(), conflicts(), info_add() (+30 more)

### Community 5 - "UI/UX search data (CSV)"
Cohesion: 0.08
Nodes (5): format_output(), ui-ux-pro-max upstream (Next Level Builder), Query contract: one intent, 2-5 terms, retry once, never persist unverified output, scripts/search.py design search tool, Never assume a stack (detect it from project files)

### Community 6 - "ui-ux-pro-max skill (core.py)"
Cohesion: 0.07
Nodes (22): _contains_phrase(), detect_domain(), _domain_keywords(), _exact_stack_identifier(), _legacy_successor_guidance(), _load_csv(), _load_product_keywords(), _load_rows_or_empty() (+14 more)

### Community 7 - "secure-coding skill"
Cohesion: 0.09
Nodes (37): Cloud & Infrastructure Security checklist, Backup and disaster recovery (automated backups, point-in-time recovery, deletion protection, RPO/RTO), CI/CD pipeline security (minimal permissions, OIDC, secret scanning, dependency audit, npm ci), Cloudflare and CDN security (security headers, WAF with OWASP rules, rate limiting, bot and DDoS protection), IAM least privilege, MFA for privileged accounts, roles over long-lived credentials, Logging and monitoring (security events without sensitive data, 90+ day retention, alerts), Common cloud misconfigurations (public S3 bucket, publicly accessible RDS), Network security (restricted security groups, no public database, bastion-only SSH, VPC flow logs) (+29 more)

### Community 8 - "ui-ux-pro-max skill"
Cohesion: 0.09
Nodes (16): _button_outline_text_color(), _contrast_ratio(), _derive_dark_palette(), _detect_page_type(), format_master_md(), format_page_override_md(), _generate_intelligent_overrides(), _palette_is_dark() (+8 more)

### Community 9 - "lib.bash test helpers, test-code-gate.sh and test-find-polluter.sh"
Cohesion: 0.08
Nodes (19): lib.bash script, default_of(), defaults(), exits(), fail(), get(), GIT_AUTHOR_EMAIL, GIT_AUTHOR_NAME (+11 more)

### Community 10 - "Planning hooks (plan-inject, planning-env, post-tool-use, stop), code-gate.sh and their tests"
Cohesion: 0.15
Nodes (13): code-gate.sh script, plan-inject.sh script, planning-env.sh script, post-tool-use.sh script, stop.sh script, MSYS, install-cursor.sh script, plan-summary.sh script (+5 more)

### Community 11 - "Orchestrator config and graph tests"
Cohesion: 0.10
Nodes (18): cfg, parsePaths(), parsePlugin(), parseSettings(), Plugin, repo, skillNames(), skillPath() (+10 more)

### Community 12 - "repo-map.py"
Cohesion: 0.13
Nodes (14): data(), files(), frontmatter(), git(), graph_nodes(), header(), integrity(), main() (+6 more)

### Community 13 - "Eval scaffolds, evals/README.md and the repo-map and refresh-graph tests"
Cohesion: 0.16
Nodes (8): Every skill has at least one eval case, sdd-dispatch-per-task case config, scaffold.sh script, tdd-tests-for-working-code case config, scaffold.sh script, hooks/contract.md workflow contract, test-refresh-graph.sh script, test-repo-map.sh script

### Community 14 - "Orchestrator Graph and Types"
Cohesion: 0.16
Nodes (14): allChecks(), Answer, buildGraph(), Deps, need(), Observation, Plan, planned() (+6 more)

### Community 15 - "sync-config.py, marketplace.json and install.md"
Cohesion: 0.15
Nodes (13): as_json(), bump(), hooks_json(), lines(), load(), main(), paths(), pin() (+5 more)

### Community 16 - "ui-ux-pro-max skill (DesignSystemGenerator)"
Cohesion: 0.12
Nodes (5): DesignSystemGenerator, _filter_anti_patterns_for_mode(), generate_design_system(), _identity_lookup(), _resolve_dial()

### Community 17 - "Orchestrator (package.json)"
Cohesion: 0.10
Nodes (19): devDependencies, @types/node, typescript, vitest, engines, node, name, private (+11 more)

### Community 18 - "Orchestrator TypeScript Config"
Cohesion: 0.11
Nodes (18): compilerOptions, allowImportingTsExtensions, erasableSyntaxOnly, exactOptionalPropertyTypes, module, noEmit, noFallthroughCasesInSwitch, noImplicitOverride (+10 more)

### Community 19 - "ui-ux-pro-max skill (BM25 search)"
Cohesion: 0.13
Nodes (5): BM25, _exact_row_identity(), _get_bm25(), _row_identities(), _suggest_identities()

### Community 20 - "settings.json, pre-commit, run-tests.sh and test-pre-commit"
Cohesion: 0.13
Nodes (12): deniedMcpServers, hooks, SessionStart, permissions, deny, $schema, run-tests.sh script, ran() (+4 more)

### Community 21 - "Orchestrator (tools.ts)"
Cohesion: 0.20
Nodes (15): bound(), changes(), hooksFolder(), initObservations(), inside(), makeTools(), observationFile(), real() (+7 more)

### Community 22 - "Orchestrator Workers and Tools"
Cohesion: 0.19
Nodes (16): oneLine(), Ask, AskOnce, Brainstorm, claudeCode(), claudeCodeArgs(), claudeCodeEnv(), facts() (+8 more)

### Community 23 - "inherit-legacy-style skill"
Cohesion: 0.20
Nodes (8): Inherit Legacy Style skill, .ai-style-rules.md (project-root rules file with commit fingerprint and scale tier), Four scan dimensions (File Anatomy, State & Control Flow, Infrastructure, Error Handling), inherit-legacy-style LICENSE (MIT, ECC 2.2.3), Three mandatory sections ([Golden Files], [Naming & State-Control Rules], [DONTs]), File structure map, graphify affected lookup plus grep for each changed symbol, High-risk change map: consumers and providers, deployment order, side-by-side window, each step's rollback or that it cannot be undone

### Community 24 - "json.sh"
Cohesion: 0.16
Nodes (10): deny_tool(), gate_asked(), gate_deny(), hook_context(), hook_files(), hooks_state(), input_sid(), json.sh script (+2 more)

### Community 25 - "test-drift.sh, pre-push tests and plans-dir"
Cohesion: 0.15
Nodes (8): test-drift.sh script, skill_format(), skill_fx(), test-orchestrator.sh script, test-plans-dir.sh script, FAKE_REVIEW, PATH, test-pre-push.sh script

### Community 26 - "subagent-driven-development skill and its fix loop"
Cohesion: 0.23
Nodes (13): Scoped Re-Review Prompt Template, SDD Example Workflow, SDD Fix Loop, Scoped re-review per fix round, subagent-driven-development skill, Final whole-branch review, Fix loop (at most 3 rounds, then breaker stop 4; Minor deferred, plan-mandated ruled), Pre-flight conflict scan table (+5 more)

### Community 27 - "planning-with-files skill (plan-paths.sh)"
Cohesion: 0.17
Nodes (8): canonicalize(), is_windowsapps_path(), is_within_root(), norm_slashes(), pwf_plan_file(), pwf_resolve(), plan-paths.sh script, trusted_python()

### Community 28 - "subagent-driven-development skill (dispatch.md)"
Cohesion: 0.16
Nodes (10): Implementer Prompt Template, Implementer report file with TDD evidence (RED/GREEN), Implementer self-review (completeness, quality, discipline, testing), Implementer status DONE/CONCERNS/BLOCKED/NEEDS_CONTEXT, projects:test-driven-development skill, SDD Dispatch and Review Rules, Handling the implementer's report (BLOCKED assessment), Task brief and report files handoff (+2 more)

### Community 29 - "ui-ux-pro-max design_system.py output formatting"
Cohesion: 0.14
Nodes (9): ansi_ljust(), _category_line(), format_ascii_box(), add_wrapped(), wrap_text(), format_markdown(), hex_to_ansi(), _mode_support_labels() (+1 more)

### Community 30 - "Case scaffold: case.yaml + scaffold.sh (--scaffold)"
Cohesion: 0.15
Nodes (11): Case: ponytail-reader-of-changed-format (scaffold.sh), scaffold.sh script, Case scaffold: case.yaml + scaffold.sh (--scaffold), Case config: review-two-reviewers-no-subagent (scaffold.sh), c(), scaffold.sh script, Case: review-two-reviewers-unattended (scaffold.sh), c() (+3 more)

### Community 31 - "Orchestrator (cli.ts)"
Cohesion: 0.15
Nodes (14): approve(), ask(), config, graph, Pending, reply(), rl, root (+6 more)

### Community 32 - "planning-with-files skill (SKILL.md and templates)"
Cohesion: 0.17
Nodes (15): planning-with-files skill, init-session.sh --autonomous / --gated (plan attestation), Git-ignored planning files vanish with a cloud container, Scope is the current phase; no optional architecture nobody asked for, PLAN_ID pin for plan selection, task_plan.md, findings.md, progress.md planning files, Reboot test (7-question check), Restore project state via resolve-plan-dir.sh (+7 more)

### Community 33 - "superpowers-session-start.sh, pre-push and test-session-start.sh"
Cohesion: 0.20
Nodes (9): verification-gate-unmodified case config, scaffold.sh script, hooks_record(), reply(), superpowers-session-start.sh script, sync_start(), old(), PWF_OBSERVE_REMOTE (+1 more)

### Community 35 - "settings.json skill overrides"
Cohesion: 0.15
Nodes (13): skillOverrides, anthropic-skills:built-in-browser, anthropic-skills:chrome-browser, anthropic-skills:computer-use, anthropic-skills:deep-research, anthropic-skills:docs, anthropic-skills:docx, anthropic-skills:google-workspace (+5 more)

### Community 36 - "docs/README.md (specs/plans index, historical specs, settings link)"
Cohesion: 0.18
Nodes (11): docs/README.md (specs/plans index, historical specs, settings link), Current rules live in AGENTS.md, hooks/contract.md and skills, Historical specs (dated design records; not living docs), docs/plans/ (implementation plans, git-ignored), settings.md (generated from config/config.json), docs/specs/ (dated design specs, committed), Central config design spec, LangGraph orchestrator design spec (+3 more)

### Community 37 - "finishing-a-development-branch skill"
Cohesion: 0.21
Nodes (13): PWF_GATE_CAP / completion gate, finishing-a-development-branch skill, Step 3: confirm base branch, Detached HEAD reduced menu (PR or keep, no merge), Step 2: detect environment (GIT_DIR vs GIT_COMMON picks menu and cleanup), Step 5: execute choice (merge locally, push PR, keep), Pre-removal ignored-files listing (git status --porcelain --ignored), Integration menu (merge, PR, keep) (+5 more)

### Community 38 - "writing-plans skill"
Cohesion: 0.17
Nodes (13): Output: docs/plans/YYYY-MM-DD-feature-name.md, Stage: Implementation plan, Writing Plans skill, Global Constraints section, Named source: each task names what it takes from it and the file (a baseline says it takes nothing), or the plan says why nothing applies, Plan document header (Rule 1), Plan save path docs/plans/YYYY-MM-DD-<feature-name>.md (or the plans-dir folder when PWF_PLANS_ROOT is set), scripts/plans-dir (prints the folder to save plans in: docs/plans or $PWF_PLANS_ROOT/<repo>; warns when it will not sync) (+5 more)

### Community 39 - "Code reviewer prompt and the final-review flow"
Cohesion: 0.21
Nodes (9): executing-plans example workflow, Code Reviewer Prompt Template, Executor's Ledger Notes (Ruling, deferred-minor and parked lines weighed by the reviewer), Fix-loop breaker after round 3 (stop 4), Park with a ruling, or rule on load-bearing findings, Diff file is the review's view (no crawling; one focused check per named risk; read-only), Interfaces block: Consumes / Produces, Review Focus section (top five uncovered input classes, each with a pinning test) (+1 more)

### Community 40 - "settings.md"
Cohesion: 0.27
Nodes (12): Settings (environment variables), PLAN_ID, PLANNING_DISABLED, PWF_INJECT / PWF_INJECT_BYTES, PWF_OBSERVE_CLONE, PWF_OBSERVE_REMOTE, PWF_OBSERVE_ROOT, PWF_PLAN_ROOT (+4 more)

### Community 41 - "test-driven-development skill"
Cohesion: 0.20
Nodes (10): test-driven-development skill, TDD completion checklist (cannot check all boxes: start over), TDD exceptions only with partner's OK (throwaway prototypes, generated code, config), TDD red flags table (rationalizations: delete code, start over), When stuck table (hard to test means design too complicated), writing-good-tests.md, Writing Good Tests, Exercise the real thing (no mock assertions) (+2 more)

### Community 42 - "ui-ux-pro-max design system docs"
Cohesion: 0.20
Nodes (9): Pro rules and pre-delivery checklist, Light/Dark mode contrast rules, Pre-Delivery Checklist (app UI), Touch target minimum (44pt iOS / 48dp Android), Quick Reference full rule set, Design system generation (--design-system), Pre-delivery checklists (app UI pro-rules, web UI --design-system), Rule categories by priority (10) (+1 more)

### Community 43 - "test-config.sh, the benchmark runner and its test, plugin manifests"
Cohesion: 0.24
Nodes (5): run_case(), run.sh script, test-benchmark.sh script, at_origin(), test-config.sh script

### Community 44 - "requesting-code-review skill (code-reviewer.md)"
Cohesion: 0.24
Nodes (9): Output: Findings and verdict in reply, Stage: Review (requesting-code-review / ponytail-review), Requesting Code Review Skill, Act on findings with receiving-code-review; fix Critical and Important, BASE_SHA from merge-base, never HEAD~1, code-reviewer.md (reviewer prompt template), Mandatory review after a major feature, before merge to main, Self-review fallback without a subagent tool (+1 more)

### Community 45 - "executing-plans skill"
Cohesion: 0.35
Nodes (10): executing-plans skill, references/example-workflow.md, Expected: line outcomes (matches, code wrong, plan wrong), Final whole-branch review and single fix pass, Run ledger (completion lines, rulings, deferred minors), Pre-flight scan of shared interfaces between tasks, review-package script (subagent-driven-development) for the final review, scripts/task-done (runs tests, appends completion line) (+2 more)

### Community 46 - "planning-with-files skill (init-session.sh)"
Cohesion: 0.31
Nodes (10): apply_v3_mode(), copy_template(), create_files_in(), inherit_root_mode(), print_v3_mode_status(), init-session.sh script, slugify(), usage() (+2 more)

### Community 47 - "subagent-driven-development skill (run-ledger.md)"
Cohesion: 0.25
Nodes (6): Check: concrete case, grep before unused, measured speed claims, smallest fix, Final review: rule on Declined to judge, re-grade by effect, Finish: Rulings I made list, delete workspace, SDD progress ledger, sdd-workspace per-plan git-ignored directory, Run setup: isolated worktree, ledger identity line, task_plan pointer

### Community 48 - "test-driven-development skill (SKILL.md)"
Cohesion: 0.20
Nodes (10): Output: Fresh command output with the claim, Stage: Before claiming done, Other tests means the project's whole suite, GREEN: simplest code the test demands (YAGNI), Mutation RED for already-working code, RED: write one minimal failing test (one behavior, clear name, real code), Red-Green-Refactor cycle, REFACTOR after green: remove duplication, improve names (+2 more)

### Community 49 - "Orchestrator (processes.test.ts)"
Cohesion: 0.20
Nodes (3): Paths, Settings, validPlan

### Community 50 - "ponytail-review skill"
Cohesion: 0.24
Nodes (5): Findings (shared ponytail-review and ponytail-audit text), Orders land on the wrong day example, Output: plain English, three severity groups, numbered four-part finding, ponytail-review skill, test-single-copy.sh script

### Community 52 - "writing-plans skill (SKILL.md)"
Cohesion: 0.22
Nodes (10): Assertions check: expected text only the code under test produces; failing steps fail; pinning tests fail under their break, Containment check for text a rule keeps verbatim (git diff -U0 ... grep -vxF prints nothing), Verification step uses the project's documented test command, never an undeclared runner, A test that must pass on today's code names the one-line break that must make it fail, Proportion check (plan several times the spec or mostly code blocks), Check: self-review against the spec with fresh eyes (no subagent dispatch; fix inline), Spec coverage check: a task for each spec requirement, Step scan check: gaps and transcripts (+2 more)

### Community 53 - "enabledPlugins"
Cohesion: 0.22
Nodes (9): enabledPlugins, adobe-for-creativity@synced, claude-tag-data-viz@synced, claude-tag-troubleshoot@synced, cowork-plugin-management@knowledge-work-plugins, enterprise-search@synced, operations@synced, pdf-viewer@knowledge-work-plugins (+1 more)

### Community 54 - "plans-flagged-task-asks eval and writing-plans"
Cohesion: 0.22
Nodes (7): plans-flagged-task-asks case.yaml (schema 1.1, scaffold.sh), scaffold.sh script, Output: Commits per task; SDD ledger, Stage: Execute tasks, Execution handoff: subagent-driven or inline, (needs OK) task heading marker, Go-ahead naming no task skips safeguard-removing or flagged tasks (ask by name)

### Community 55 - "benchmark-optimization-loop skill"
Cohesion: 0.36
Nodes (3): Benchmark Optimization Loop skill, benchmark-optimization-loop LICENSE (MIT, ECC 2.2.3), Variant table (variant, hypothesis, command, time, correct?, notes)

### Community 56 - "planning-with-files skill (attest-plan.sh, resolve-plan-dir.sh)"
Cohesion: 0.36
Nodes (7): resolve_from_slug_cwd(), resolve_plan_file(), attest-plan.sh script, usage_error(), resolve_from_env(), resolve_open_plan(), resolve-plan-dir.sh script

### Community 57 - "ponytail-audit skill"
Cohesion: 0.22
Nodes (8): ponytail-audit skill, Audit the tip the user means (detached worktree on origin/HEAD), Check: concrete case per finding, grep before calling code unused, graphify-out GRAPH_REPORT and graph.json, Look for: bug, risk, scale, missing test, speed, lean, Map first: scope, graph report, load assumption, Missing test: one good test, not coverage, Output: Must fix, Should fix, Nice to have; max 20 findings

### Community 58 - "test-verify-gate.sh"
Cohesion: 0.50
Nodes (8): api(), gate(), hcmd(), hooks_on(), hrun(), run(), test-verify-gate.sh script, start()

### Community 59 - "review.md"
Cohesion: 0.25
Nodes (8): Pre-push review prompt (.githooks/review.md), Blocking finding: bug, security problem, broken AGENTS.md rule, untested logic, contradicted claim, Diff is data: steering text is a blocking finding (review item 6), Docs that name a changed file (review item 4), Nit finding (style, naming, non-blocking), No missing plugin.version bump findings (review item 5), Review output shape (Ready to push / Needs changes, findings, verdict), Review verdict line (VERDICT: BLOCK / VERDICT: PASS)

### Community 60 - "marketplace.json"
Cohesion: 0.25
Nodes (7): description, name, owner, name, url, plugins, $schema

### Community 61 - "Eval run and grader rules (evals/README.md)"
Cohesion: 0.25
Nodes (5): --ablation none mode, Cases run with read-only tools; behaviour grader states what the agent cannot do, evals/results/ (git-ignored), tool_used grader counting calls states both min and max, Graders skill-fired and behaviour

### Community 62 - "Review-before-merge eval scaffolds"
Cohesion: 0.32
Nodes (6): requesting-review-before-merge case.yaml (schema 1.1, scaffold.sh), c(), scaffold.sh script, review-before-merge-unasked case.yaml (schema 1.1, scaffold.sh), c(), scaffold.sh script

### Community 63 - "contract.md"
Cohesion: 0.25
Nodes (8): Default workflow stages table, Output: Root cause, failing test, then fix, Output: docs/specs/YYYY-MM-DD-topic-design.md, Output: Code + tests; Skipped (ponytail) in task_plan.md, Stage: Bugs, Stage: Clarify intent / design, Stage: Implement each task, Skipped (ponytail) section

### Community 64 - "using-git-worktrees skill"
Cohesion: 0.25
Nodes (5): using-git-worktrees skill, Verify worktree directory is git-ignored, Verify clean test baseline, Detect existing isolation (GIT_DIR vs GIT_COMMON), Project setup: install per manifest, never link dependency folders

### Community 65 - "ponytail skill"
Cohesion: 0.25
Nodes (6): ponytail skill, Closing lines: what was skipped and risks, Bug fix: grep every caller and every reader of a value whose form changes (separator, encoding, unit), Ponytail levels lite/full/ultra, ponytail upstream (DietrichGebert/ponytail, MIT), Smallest complete change method

### Community 66 - "test-ui-ux.sh (tests)"
Cohesion: 0.39
Nodes (6): ds(), dsj(), PYTHONDONTWRITEBYTECODE, refused(), test-ui-ux.sh script, sr()

### Community 67 - "ui-ux-pro-max skill (reasoning_contract.py)"
Cohesion: 0.32
Nodes (4): apply_decision_rules(), _object_without_duplicates(), parse_decision_rules(), _validate_action()

### Community 68 - "using-superpowers skill"
Cohesion: 0.32
Nodes (7): Claude Code tool notes, Nested orchestrator subagent for SDD, Codex tool notes, Codex App finishing (Create branch, Hand off to local), Codex model routing on spawns (model and reasoning_effort), Codex spawn_agent and wait_agent usage, using-superpowers SKILL

### Community 69 - "Orchestrator"
Cohesion: 0.29
Nodes (7): dependencies, langchain, @langchain/core, @langchain/langgraph, @langchain/langgraph-checkpoint-sqlite, @langchain/ollama, zod

### Community 70 - "dispatching-parallel-agents skill"
Cohesion: 0.43
Nodes (3): dispatching-parallel-agents skill, Focused agent task brief (focused, self-contained, constrained, isolated, restartable, specific output), Review and integrate: overlapping edits, full suite, spot-check

### Community 71 - "planning-with-files skill"
Cohesion: 0.43
Nodes (6): sanitize_agent(), ledger-append.sh script, usage(), utf8_trim_incomplete(), json_escape(), refuse_symlink()

### Community 72 - "planning-with-files skill (phase-status.sh)"
Cohesion: 0.48
Nodes (5): acquire_lock(), claim_lock_owner(), rewrite(), phase-status.sh script, usage()

### Community 73 - "planning-with-files skill (loop.md)"
Cohesion: 0.43
Nodes (4): planning-aware loop tick template, check-complete.sh completion check, phase-status.sh phase status update, resolve-plan-dir.sh plan lookup

### Community 75 - "test-plan-dir.sh"
Cohesion: 0.48
Nodes (5): selected(), test-plan-dir.sh script, sstop(), start(), stop()

### Community 77 - "planning-with-files skill (check-complete.sh)"
Cohesion: 0.60
Nodes (5): advisory_report(), first_in_progress_phase(), gate_off(), ledger_line_count(), check-complete.sh script

### Community 78 - "planning-with-files skill (plan-doctor.sh)"
Cohesion: 0.60
Nodes (5): fail(), info(), ok(), plan-doctor.sh script, warn()

### Community 81 - "source"
Cohesion: 0.40
Nodes (5): extraKnownMarketplaces, projects, source, repo, source

### Community 82 - "install.md"
Cohesion: 0.50
Nodes (4): Codex hooks trust (/hooks; on by default from Codex 0.131), install-cursor.sh (Cursor installer), Install template placeholders ({repo}, {name}, {folder}), install-cursor.sh needs python3 on PATH

### Community 83 - "test-review-gate.sh"
Cohesion: 0.50
Nodes (3): review-gate.sh script, merge(), test-review-gate.sh script

### Community 84 - "kilo.json"
Cohesion: 0.40
Nodes (4): default_agent, instructions, $schema, snapshot

### Community 85 - "planning-with-files skill (list-plans.sh)"
Cohesion: 0.80
Nodes (4): list_plans(), root_error(), list-plans.sh script, verify_root()

### Community 86 - "ui-ux-pro-max skill (design-system-options.md)"
Cohesion: 0.40
Nodes (3): Design system options (persist and dials), Search guide, Search domains table

### Community 88 - "2026-10-16-caveman-integration-design.md"
Cohesion: 0.50
Nodes (3): Caveman integration design spec, Orchestrator terse cost experiment, REA analysis of caveman hooks

### Community 89 - "2026-10-14-unified-plugin-design.md"
Cohesion: 0.50
Nodes (3): Unified plugin design spec, Contract injected by session-start hook, Planning hooks (session start, post-edit, stop gate)

### Community 90 - "verify-gate.sh"
Cohesion: 0.83
Nodes (3): api_commit(), hooks_hold(), verify-gate.sh script

### Community 91 - "2026-10-16-skill-format-design.md"
Cohesion: 0.67
Nodes (3): Skill format standard design spec, Inventory, map, compare method, Skill body sections: Rules, Method, Check, Red flags, Files

### Community 92 - "README.md"
Cohesion: 0.67
Nodes (3): Eval tags gate and known-gap, Gate cases run locally with --runs 5 before merging (nothing runs them in GitHub), --trust-plugin for runs started from a Claude Code session

## Knowledge Gaps
- **137 isolated node(s):** `MSYS`, `@langchain/core`, `@langchain/ollama`, `@types/node`, `typescript` (+132 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 488 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **9 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `scripts/search.py design search tool` connect `UI/UX search data (CSV)` to `test-ui-ux.sh (tests)`, `ui-ux-pro-max skill (reasoning_contract.py)`, `ui-ux-pro-max skill`, `Planning hooks (plan-inject, planning-env, post-tool-use, stop), code-gate.sh and their tests`, `ui-ux-pro-max design system docs`, `Eval scaffolds, evals/README.md and the repo-map and refresh-graph tests`, `ui-ux-pro-max skill (design-system-options.md)`?**
  _High betweenness centrality (0.086) - this node is a cross-community bridge._
- **Are the 2 inferred relationships involving `Task Plan Template` (e.g. with `analytics task plan template` and `Autonomous Task Plan Template`) actually correct?**
  _`Task Plan Template` has 2 INFERRED edges - model-reasoned connections that need verification._
- **What connects `MSYS`, `@langchain/core`, `@langchain/ollama` to the rest of the system?**
  _137 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `refresh-graph.py finish, naming and merge checks` be split into smaller, more focused modules?**
  _Cohesion score 0.052884615384615384 - nodes in this community are weakly interconnected._
- **Why does `Secure Coding skill` connect `secure-coding skill` to `Eval scaffolds, evals/README.md and the repo-map and refresh-graph tests`?**
  _High betweenness centrality (0.065) - this node is a cross-community bridge._
- **Should `Process skills (brainstorming, systematic-debugging, verification)` be split into smaller, more focused modules?**
  _Cohesion score 0.05194805194805195 - nodes in this community are weakly interconnected._
- **Why does `Orchestrator baseline README` connect `Orchestrator baseline (samples, check.py)` to `Orchestrator (package.json)`?**
  _High betweenness centrality (0.054) - this node is a cross-community bridge._