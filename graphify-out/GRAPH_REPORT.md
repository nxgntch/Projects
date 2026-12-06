# Graph Report - Projects  (2026-12-06)

## Corpus Check
- cluster-only mode — file stats not available

## Summary
- 1413 nodes · 2643 edges · 104 communities (93 shown, 11 thin omitted)
- Extraction: 94% EXTRACTED · 6% INFERRED · 0% AMBIGUOUS · INFERRED: 148 edges (avg confidence: 0.81)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `4efadb44`
- Check it: `python3 scripts/refresh-graph.py status`; refresh it: `python3 scripts/refresh-graph.py prepare` (README.md, section Using it with graphify). `graphify update .` marks changed docs current without re-reading them.

## Community Hubs (Navigation)
- refresh-graph.py finish, naming and merge checks
- Orchestrator baseline (samples, check.py)
- Observation hooks (observe.sh, observe-sync.sh) and test-observer.sh
- task-observer skill
- UI/UX search data (CSV)
- ui-ux-pro-max skill (core.py)
- secure-coding skill
- ui-ux-pro-max skill
- docs/settings.md and finishing-a-development-branch skill
- lib.bash test helpers, test-code-gate.sh and test-find-polluter.sh
- Orchestrator config and graph tests
- Host config files (.kilo/kilo.json, .cursor rules, .gitattributes)
- Planning hooks (plan-inject, planning-env, post-tool-use, stop), code-gate.sh and their tests
- Orchestrator (package.json)
- repo-map.py
- Orchestrator Graph and Types
- ui-ux-pro-max skill (DesignSystemGenerator)
- docs/README.md, historical specs and install-cursor.sh
- Orchestrator TypeScript Config
- ui-ux-pro-max skill (BM25 search)
- json.sh and superpowers-session-start.sh
- Orchestrator Workers and Tools
- writing-plans skill
- Drift and pre-push tests (test-drift.sh, test-pre-push.sh) and plans-dir
- Orchestrator (tools.ts)
- planning-with-files skill (plan-paths.sh)
- subagent-driven-development skill and its fix loop
- ui-ux-pro-max design_system.py output formatting
- Plugin manifests, test-config.sh and the benchmark runner
- Orchestrator (cli.ts)
- sync-config.py
- SDD and executing-plans scripts (sdd-workspace, task-brief, task-start, task-done) and test-sdd.sh
- inherit-legacy-style skill
- subagent-driven-development skill (dispatch.md)
- systematic-debugging skill
- Gate tests (test-verify-gate.sh, test-review-gate.sh)
- settings.json skill overrides
- Git hooks (pre-commit, pre-push, run-tests.sh) and test-pre-commit.sh
- test-driven-development skill
- brainstorming skill
- Case scaffold: case.yaml + scaffold.sh (--scaffold)
- contract.md
- requesting-code-review skill (code-reviewer.md)
- Code reviewer prompt (code-reviewer.md) and plan review steps
- ui-ux-pro-max design system docs
- superpowers-session-start.sh, verify-gate.sh and test-session-start.sh
- executing-plans skill
- planning-with-files skill (SKILL.md and templates)
- subagent-driven-development skill
- terse skill
- verification-before-completion skill
- enabledPlugins
- plans-flagged-task-asks eval case
- benchmark-optimization-loop skill
- planning-with-files skill (init-session.sh)
- review.md
- marketplace.json
- Eval run and grader rules (evals/README.md)
- sync-config.py (scripts)
- brainstorming skill (SKILL.md)
- dispatching-parallel-agents skill
- ponytail-audit skill
- ponytail-review skill
- ponytail-debt skill
- using-git-worktrees skill
- test-driven-development skill (SKILL.md)
- test-ui-ux.sh (tests)
- ui-ux-pro-max skill (reasoning_contract.py)
- using-superpowers skill
- settings.json
- Orchestrator
- planning-with-files skill
- planning-with-files skill (phase-status.sh)
- ponytail skill
- planning-with-files skill (loop.md)
- receiving-code-review skill
- systematic-debugging skill (root-cause-tracing.md)
- test-code-gate.sh
- test-plan-dir.sh
- Plan file paths (writing-plans, planning-with-files, contract)
- planning-with-files skill (check-complete.sh)
- planning-with-files skill (plan-doctor.sh)
- source
- install.md
- planning-with-files skill (attest-plan.sh)
- planning-with-files skill (list-plans.sh)
- systematic-debugging skill (SKILL.md)
- ui-ux-pro-max skill (design-system-options.md)
- 2026-10-16-caveman-integration-design.md
- 2026-10-15-langgraph-orchestrator-design.md
- review-two-reviewers-unattended eval
- graphify affected command (ponytail-audit, ponytail-review, writing-plans)
- Orchestrator devDependencies
- planning-with-files skill (resolve-plan-dir.sh)
- Eval docs (evals/README.md)
- legacy-style-onboarding eval
- requesting-review-before-merge eval
- review-before-merge-unasked eval
- review-two-reviewers-no-subagent eval
- sdd-dispatch-per-task eval
- small-task-no-legacy-style eval
- tdd-tests-for-working-code eval
- verification-gate-unmodified eval
- writing-plans skill (SKILL.md)

## God Nodes (most connected - your core abstractions)
1. `scripts/search.py design search tool` - 50 edges
2. `task-observer SKILL` - 43 edges
3. `Writing Plans skill` - 34 edges
4. `Task Plan Template` - 28 edges
5. `planning-with-files skill` - 26 edges
6. `finish()` - 22 edges
7. `buildGraph()` - 21 edges
8. `Orchestrator baseline README` - 20 edges
9. `test-driven-development skill` - 20 edges
10. `subagent-driven-development skill` - 19 edges

## Surprising Connections (you probably didn't know these)
- `Code graph (optional) rule` --semantically_similar_to--> `graphify affected lookup plus grep for each changed symbol`  [INFERRED] [semantically similar]
  hooks/contract.md → skills/writing-plans/SKILL.md
- `Output: Observation log files` --shares_data_with--> `Observation log (PWF_OBSERVE_ROOT)`  [INFERRED]
  hooks/contract.md → skills/task-observer/SKILL.md
- `Branch B incremental sniff (git diff from fingerprint, append Style Evolution Log, never overwrite)` --semantically_similar_to--> `Review record (reviews/<date>/REVIEW.md)`  [INFERRED] [semantically similar]
  skills/inherit-legacy-style/SKILL.md → skills/task-observer/references/review.md
- `requesting-review-before-merge case.yaml (schema 1.1, scaffold.sh)` --references--> `Requesting Code Review Skill`  [INFERRED]
  evals/requesting-review-before-merge/case.yaml → skills/requesting-code-review/SKILL.md
- `analytics task plan template` --semantically_similar_to--> `Task Plan Template`  [INFERRED] [semantically similar]
  skills/planning-with-files/templates/analytics_task_plan.md → skills/planning-with-files/templates/task_plan.md

## Import Cycles
- None detected.

## Hyperedges (group relationships)
- **Brainstorming project path: size, write design, builder check, plan** — skills_brainstorming_skill_size_the_work, skills_brainstorming_skill_written_design, skills_brainstorming_skill_builder_check, skills_writing_plans_skill [EXTRACTED 1.00]
- **Central config generation and drift checks** — config_config_json, scripts_sync_config, tests_test_config, tests_test_drift [EXTRACTED 1.00]
- **Skills that carry the default workflow stages** — hooks_contract_default_workflow, skills_writing_plans_skill, skills_planning_with_files_skill, skills_test_driven_development_skill, skills_requesting_code_review_skill, skills_task_observer_skill [EXTRACTED 1.00]
- **executing-plans per-task loop** — skills_executing_plans_skill_task_start, skills_executing_plans_skill_expected_outcomes, skills_executing_plans_skill_completion_contract, skills_executing_plans_skill_task_done, skills_executing_plans_skill_ledger [EXTRACTED 1.00]
- **Finishing a branch: verify, detect, confirm, present, execute, clean up** — skills_finishing_a_development_branch_skill_verify_tests, skills_finishing_a_development_branch_skill_detect_environment, skills_finishing_a_development_branch_skill_base_branch, skills_finishing_a_development_branch_skill_integration_menu, skills_finishing_a_development_branch_skill_execute_choice, skills_finishing_a_development_branch_skill_worktree_cleanup [EXTRACTED 1.00]
- **Fix-loop escalation: scoped re-review, breaker, ruling** — skills_subagent_driven_development_references_fix_loop_scoped_re_review, skills_subagent_driven_development_references_fix_loop_breaker, skills_subagent_driven_development_references_fix_loop_park_ruling [EXTRACTED 1.00]
- **ponytail-review and ponytail-audit share one findings text** — skills_ponytail_review_skill, skills_ponytail_audit_skill, skills_ponytail_review_references_findings [EXTRACTED 1.00]
- **Plan run flow: setup, rulings, final review, finish** — skills_subagent_driven_development_references_run_ledger_setup, skills_subagent_driven_development_references_run_ledger_rulings, skills_subagent_driven_development_references_run_ledger_final_review, skills_subagent_driven_development_references_run_ledger_finish, skills_subagent_driven_development_references_run_ledger_ledger [EXTRACTED 1.00]
- **SDD per-task flow** — skills_subagent_driven_development_skill_task_loop, skills_subagent_driven_development_skill_task_review, skills_subagent_driven_development_skill_fix_loop, skills_subagent_driven_development_skill_final_review [EXTRACTED 1.00]
- **Secure coding rules 1-9, each with FAIL and PASS patterns in references/patterns.md** — skills_secure_coding_skill_secrets_rule, skills_secure_coding_skill_input_validation_rule, skills_secure_coding_skill_sql_injection_rule, skills_secure_coding_skill_auth_rule, skills_secure_coding_skill_xss_csp_rule, skills_secure_coding_skill_csrf_rule, skills_secure_coding_skill_rate_limiting_rule, skills_secure_coding_skill_sensitive_data_rule, skills_secure_coding_skill_dependencies_rule [EXTRACTED 1.00]
- **Four phases of systematic debugging** — skills_systematic_debugging_skill_phase1, skills_systematic_debugging_skill_phase2, skills_systematic_debugging_skill_phase3, skills_systematic_debugging_skill_phase4 [EXTRACTED 1.00]
- **Supporting technique files** — skills_systematic_debugging_skill_root_cause_tracing, skills_systematic_debugging_skill_defense_in_depth, skills_systematic_debugging_skill_condition_based_waiting, skills_systematic_debugging_skill_multi_component_example [EXTRACTED 1.00]
- **Acting gate: skills change only through a review or a named request** — skills_task_observer_skill_act_only_rule, skills_task_observer_skill_log_and_defer, skills_task_observer_skill_review_ref, skills_task_observer_skill_acting_ref, skills_task_observer_skill_resolve_observation [EXTRACTED 1.00]
- **Observation log script toolkit (all source observe-env.sh, all read PWF_OBSERVE_ROOT)** — skills_task_observer_skill_observe_env, skills_task_observer_skill_session_start_scan, skills_task_observer_skill_new_observation, skills_task_observer_skill_skill_load_script, skills_task_observer_skill_resolve_observation, skills_task_observer_skill_checkpoints, skills_task_observer_skill_observation_log [EXTRACTED 1.00]
- **Task-observer log location and sync settings** — docs_settings_pwf_observe_root, docs_settings_pwf_observe_remote, docs_settings_pwf_observe_clone, docs_settings_pwf_review_days [EXTRACTED 1.00]
- **Checks before writing an observation** — skills_task_observer_references_file_format_restatement_check, skills_task_observer_references_file_format_sibling_check, skills_task_observer_references_file_format [EXTRACTED 1.00]
- **Review loop: cross-check, re-list, record** — skills_task_observer_references_review_cross_check, skills_task_observer_references_review_re_list_then_mark, skills_task_observer_references_review_review_record, skills_task_observer_references_review_last_review_date [EXTRACTED 1.00]
- **TDD Red-Green-Refactor cycle steps** — skills_test_driven_development_skill_red, skills_test_driven_development_skill_verify_red, skills_test_driven_development_skill_green_minimal, skills_test_driven_development_skill_verify_green, skills_test_driven_development_skill_refactor [EXTRACTED 1.00]
- **UI pre-delivery check flow** — skills_ui_ux_pro_max_skill_pre_delivery_check, skills_ui_ux_pro_max_references_pro_rules_pre_delivery_checklist, skills_ui_ux_pro_max_skill_design_system_generation [EXTRACTED 1.00]
- **Worktree setup flow** — skills_using_git_worktrees_skill_detect_isolation, skills_using_git_worktrees_skill_project_setup, skills_using_git_worktrees_skill_clean_baseline [EXTRACTED 1.00]
- **Baseline evaluation method (medians, keep rule, hidden checks)** — orchestrator_baseline_readme_three_runs_per_sample, orchestrator_baseline_readme_keep_rule, orchestrator_baseline_readme_hidden_check, orchestrator_baseline_readme_baseline_measurement [INFERRED 0.85]
- **Plan selection and injection settings** — docs_settings_planning_disabled, docs_settings_plan_id, docs_settings_pwf_plan_root, docs_settings_pwf_inject, docs_settings_pwf_remind_minutes [INFERRED 0.85]
- **Plan-to-execution contract: what writing-plans writes and executing-plans reads** — skills_writing_plans_skill_interfaces_block, skills_executing_plans_skill_preflight_scan, skills_writing_plans_skill_task_structure, skills_executing_plans_skill_expected_outcomes, skills_writing_plans_skill_review_focus, skills_executing_plans_skill_final_review [INFERRED 0.85]
- **Task plan template variants** — skills_planning_with_files_templates_task_plan, skills_planning_with_files_templates_task_plan_autonomous, skills_planning_with_files_templates_analytics_task_plan [INFERRED 0.85]
- **shortcut: marker lifecycle (write, spare in review, collect in ledger)** — skills_ponytail_skill_shortcut_comment, skills_ponytail_review_references_findings_shortcut_comment, skills_ponytail_debt_skill_scan, skills_ponytail_debt_skill_debt_ledger, skills_ponytail_debt_skill_no_trigger [INFERRED 0.85]
- **Observations carried in a reply or report instead of the log** — skills_task_observer_skill_without_shell, skills_task_observer_skill_report_back_mode, skills_task_observer_skill_subagents_write_nothing [INFERRED 0.85]
- **plans-documented-test-command eval case and its graders** — evals_plans_documented_test_command_case [INFERRED 0.95]

## Communities (104 total, 11 thin omitted)

### Community 0 - "refresh-graph.py finish, naming and merge checks"
Cohesion: 0.05
Nodes (35): auto_names(), carry_names(), clean(), cluster_only(), dangling(), edge(), extraction_prompt(), file_mains() (+27 more)

### Community 1 - "Orchestrator baseline (samples, check.py)"
Cohesion: 0.05
Nodes (35): plans-documented-test-command eval case, scaffold.sh script, run(), unit(), Orchestrator baseline README, Orchestrator baseline measurement (cost and correctness on three fixed samples), Steps start claude with disableAllHooks, Hidden check (check.py cases the model never saw) (+27 more)

### Community 2 - "Observation hooks (observe.sh, observe-sync.sh) and test-observer.sh"
Cohesion: 0.07
Nodes (39): gate(), observe.sh script, skill(), status(), stop(), branch(), conflicts(), info_add() (+31 more)

### Community 3 - "task-observer skill"
Cohesion: 0.08
Nodes (30): Output: Observation log files, Stage: Any multi-step task, Acting on observations, Observation file format, parked status with mandatory parked_until condition, Restatement check, Sibling check (siblings_checked), Skill review procedure (+22 more)

### Community 4 - "UI/UX search data (CSV)"
Cohesion: 0.08
Nodes (5): format_output(), ui-ux-pro-max upstream (Next Level Builder), Query contract: one intent, 2-5 terms, retry once, never persist unverified output, scripts/search.py design search tool, Never assume a stack (detect it from project files)

### Community 5 - "ui-ux-pro-max skill (core.py)"
Cohesion: 0.07
Nodes (22): _contains_phrase(), detect_domain(), _domain_keywords(), _exact_stack_identifier(), _legacy_successor_guidance(), _load_csv(), _load_product_keywords(), _load_rows_or_empty() (+14 more)

### Community 6 - "secure-coding skill"
Cohesion: 0.09
Nodes (37): Cloud & Infrastructure Security checklist, Backup and disaster recovery (automated backups, point-in-time recovery, deletion protection, RPO/RTO), CI/CD pipeline security (minimal permissions, OIDC, secret scanning, dependency audit, npm ci), Cloudflare and CDN security (security headers, WAF with OWASP rules, rate limiting, bot and DDoS protection), IAM least privilege, MFA for privileged accounts, roles over long-lived credentials, Logging and monitoring (security events without sensitive data, 90+ day retention, alerts), Common cloud misconfigurations (public S3 bucket, publicly accessible RDS), Network security (restricted security groups, no public database, bastion-only SSH, VPC flow logs) (+29 more)

### Community 7 - "ui-ux-pro-max skill"
Cohesion: 0.09
Nodes (16): _button_outline_text_color(), _contrast_ratio(), _derive_dark_palette(), _detect_page_type(), format_master_md(), format_page_override_md(), _generate_intelligent_overrides(), _palette_is_dark() (+8 more)

### Community 8 - "docs/settings.md and finishing-a-development-branch skill"
Cohesion: 0.09
Nodes (27): Settings (environment variables), PLAN_ID, PLANNING_DISABLED, PWF_GATE_CAP / completion gate, PWF_INJECT / PWF_INJECT_BYTES, PWF_OBSERVE_CLONE, PWF_OBSERVE_REMOTE, PWF_OBSERVE_ROOT (+19 more)

### Community 9 - "lib.bash test helpers, test-code-gate.sh and test-find-polluter.sh"
Cohesion: 0.08
Nodes (19): lib.bash script, default_of(), defaults(), exits(), fail(), get(), GIT_AUTHOR_EMAIL, GIT_AUTHOR_NAME (+11 more)

### Community 10 - "Orchestrator config and graph tests"
Cohesion: 0.09
Nodes (19): cfg, parsePaths(), parsePlugin(), parseSettings(), Paths, Plugin, repo, skillNames() (+11 more)

### Community 11 - "Host config files (.kilo/kilo.json, .cursor rules, .gitattributes)"
Cohesion: 0.15
Nodes (10): hooks/contract.md workflow contract, default_agent, instructions, $schema, snapshot, ponytail-review skill, Understand first: diff, callers, flow, load, test-refresh-graph.sh script (+2 more)

### Community 12 - "Planning hooks (plan-inject, planning-env, post-tool-use, stop), code-gate.sh and their tests"
Cohesion: 0.15
Nodes (12): code-gate.sh script, plan-inject.sh script, planning-env.sh script, post-tool-use.sh script, review-gate.sh script, stop.sh script, plan-summary.sh script, progress template (+4 more)

### Community 13 - "Orchestrator (package.json)"
Cohesion: 0.09
Nodes (18): engines, node, name, private, scripts, check, type, Settings (+10 more)

### Community 14 - "repo-map.py"
Cohesion: 0.10
Nodes (14): data(), files(), frontmatter(), git(), graph_nodes(), header(), integrity(), main() (+6 more)

### Community 15 - "Orchestrator Graph and Types"
Cohesion: 0.15
Nodes (15): allChecks(), Answer, buildGraph(), Deps, need(), Observation, Plan, planned() (+7 more)

### Community 16 - "ui-ux-pro-max skill (DesignSystemGenerator)"
Cohesion: 0.12
Nodes (5): DesignSystemGenerator, _filter_anti_patterns_for_mode(), generate_design_system(), _identity_lookup(), _resolve_dial()

### Community 17 - "docs/README.md, historical specs and install-cursor.sh"
Cohesion: 0.12
Nodes (15): docs/README.md (specs/plans index, historical specs, settings link), Current rules live in AGENTS.md, hooks/contract.md and skills, Historical specs (dated design records; not living docs), docs/plans/ (implementation plans, git-ignored), settings.md (generated from config/config.json), docs/specs/ (dated design specs, committed), Central config design spec, Skill format standard design spec (+7 more)

### Community 18 - "Orchestrator TypeScript Config"
Cohesion: 0.11
Nodes (18): compilerOptions, allowImportingTsExtensions, erasableSyntaxOnly, exactOptionalPropertyTypes, module, noEmit, noFallthroughCasesInSwitch, noImplicitOverride (+10 more)

### Community 19 - "ui-ux-pro-max skill (BM25 search)"
Cohesion: 0.13
Nodes (5): BM25, _exact_row_identity(), _get_bm25(), _row_identities(), _suggest_identities()

### Community 20 - "json.sh and superpowers-session-start.sh"
Cohesion: 0.15
Nodes (10): deny_tool(), gate_asked(), gate_deny(), hook_context(), hook_files(), hooks_state(), input_sid(), json.sh script (+2 more)

### Community 21 - "Orchestrator Workers and Tools"
Cohesion: 0.21
Nodes (15): Ask, AskOnce, Brainstorm, claudeCode(), claudeCodeArgs(), claudeCodeEnv(), facts(), langchain() (+7 more)

### Community 22 - "writing-plans skill"
Cohesion: 0.12
Nodes (14): Writing Plans skill, Containment check for text a rule keeps verbatim (git diff -U0 ... grep -vxF prints nothing), Verification step uses the project's documented test command, never an undeclared runner, High-risk change map: consumers and providers, deployment order, side-by-side window, each step's rollback or that it cannot be undone, Git-ignored plan in a discarded workspace (offer it in full in the reply; commit with git add -f only second), A test that must pass on today's code names the one-line break that must make it fail, Proportion check (plan several times the spec or mostly code blocks), Scope check (separate plans per independent subsystem) (+6 more)

### Community 23 - "Drift and pre-push tests (test-drift.sh, test-pre-push.sh) and plans-dir"
Cohesion: 0.15
Nodes (8): test-drift.sh script, skill_format(), skill_fx(), test-orchestrator.sh script, test-plans-dir.sh script, FAKE_REVIEW, PATH, test-pre-push.sh script

### Community 24 - "Orchestrator (tools.ts)"
Cohesion: 0.23
Nodes (14): bound(), changes(), hooksFolder(), initObservations(), inside(), makeTools(), observationFile(), real() (+6 more)

### Community 25 - "planning-with-files skill (plan-paths.sh)"
Cohesion: 0.17
Nodes (8): canonicalize(), is_windowsapps_path(), is_within_root(), norm_slashes(), pwf_plan_file(), pwf_resolve(), plan-paths.sh script, trusted_python()

### Community 26 - "subagent-driven-development skill and its fix loop"
Cohesion: 0.21
Nodes (13): Scoped Re-Review Prompt Template, SDD Example Workflow, SDD Fix Loop, Scoped re-review per fix round, subagent-driven-development skill, Final whole-branch review, Fix loop (at most 3 rounds, then breaker stop 4; Minor deferred, plan-mandated ruled), Pre-flight conflict scan table (+5 more)

### Community 27 - "ui-ux-pro-max design_system.py output formatting"
Cohesion: 0.14
Nodes (9): ansi_ljust(), _category_line(), format_ascii_box(), add_wrapped(), wrap_text(), format_markdown(), hex_to_ansi(), _mode_support_labels() (+1 more)

### Community 28 - "Plugin manifests, test-config.sh and the benchmark runner"
Cohesion: 0.17
Nodes (8): run_case(), run.sh script, test-benchmark.sh script, at_origin(), test-config.sh script, old(), PWF_OBSERVE_REMOTE, test-session-start.sh script

### Community 29 - "Orchestrator (cli.ts)"
Cohesion: 0.16
Nodes (13): approve(), ask(), config, graph, Pending, reply(), rl, root (+5 more)

### Community 30 - "sync-config.py"
Cohesion: 0.23
Nodes (8): as_json(), hooks_json(), pin(), pinned_files(), readme(), render(), repo_settings(), settings_md()

### Community 32 - "inherit-legacy-style skill"
Cohesion: 0.26
Nodes (6): Inherit Legacy Style skill, .ai-style-rules.md (project-root rules file with commit fingerprint and scale tier), Four scan dimensions (File Anatomy, State & Control Flow, Infrastructure, Error Handling), inherit-legacy-style LICENSE (MIT, ECC 2.2.3), Three mandatory sections ([Golden Files], [Naming & State-Control Rules], [DONTs]), File structure map

### Community 33 - "subagent-driven-development skill (dispatch.md)"
Cohesion: 0.19
Nodes (9): Implementer Prompt Template, Implementer report file with TDD evidence (RED/GREEN), Implementer self-review (completeness, quality, discipline, testing), Implementer status DONE/CONCERNS/BLOCKED/NEEDS_CONTEXT, projects:test-driven-development skill, SDD Dispatch and Review Rules, Handling the implementer's report (BLOCKED assessment), Task brief and report files handoff (+1 more)

### Community 34 - "systematic-debugging skill"
Cohesion: 0.18
Nodes (11): Condition-Based Waiting, waitFor polling function, Multi-Component Instrumentation Example, find-polluter.sh script, systematic-debugging skill, condition-based-waiting.md, references/multi-component-example.md, When process reveals no root cause (+3 more)

### Community 35 - "Gate tests (test-verify-gate.sh, test-review-gate.sh)"
Cohesion: 0.29
Nodes (12): bashcall(), merge(), test-review-gate.sh script, api(), gate(), hcmd(), hooks_on(), hrun() (+4 more)

### Community 36 - "settings.json skill overrides"
Cohesion: 0.15
Nodes (13): skillOverrides, anthropic-skills:built-in-browser, anthropic-skills:chrome-browser, anthropic-skills:computer-use, anthropic-skills:deep-research, anthropic-skills:docs, anthropic-skills:docx, anthropic-skills:google-workspace (+5 more)

### Community 37 - "Git hooks (pre-commit, pre-push, run-tests.sh) and test-pre-commit.sh"
Cohesion: 0.21
Nodes (6): run-tests.sh script, ran(), run(), test-pre-commit.sh script, STALE, STOPS

### Community 38 - "test-driven-development skill"
Cohesion: 0.15
Nodes (11): test-driven-development skill, TDD completion checklist (cannot check all boxes: start over), TDD exceptions only with partner's OK (throwaway prototypes, generated code, config), GREEN: simplest code the test demands (YAGNI), RED: write one minimal failing test (one behavior, clear name, real code), TDD red flags table (rationalizations: delete code, start over), Red-Green-Refactor cycle, REFACTOR after green: remove duplication, improve names (+3 more)

### Community 39 - "brainstorming skill"
Cohesion: 0.24
Nodes (5): brainstorming skill, graphify-out/GRAPH_REPORT.md (read before recon), Ground to cover: goals, non-goals, anti-goals, prior art, current state, Red flags table, Phase 3: Hypothesis and testing

### Community 40 - "Case scaffold: case.yaml + scaffold.sh (--scaffold)"
Cohesion: 0.23
Nodes (9): Case: ponytail-reader-of-changed-format (scaffold.sh), scaffold.sh script, Every skill has at least one eval case, Case scaffold: case.yaml + scaffold.sh (--scaffold), requesting-review-before-merge case.yaml (schema 1.1, scaffold.sh), review-before-merge-unasked case.yaml (schema 1.1, scaffold.sh), Case config: review-two-reviewers-no-subagent (scaffold.sh), Case: verification-budget-headroom (scaffold.sh) (+1 more)

### Community 41 - "contract.md"
Cohesion: 0.17
Nodes (11): Default workflow stages table, Output: Root cause, failing test, then fix, Output: docs/specs/YYYY-MM-DD-topic-design.md, Output: Code + tests; Skipped (ponytail) in task_plan.md, Output: Fresh command output with the claim, Stage: Bugs, Stage: Clarify intent / design, Stage: Implement each task (+3 more)

### Community 42 - "requesting-code-review skill (code-reviewer.md)"
Cohesion: 0.21
Nodes (10): Output: Findings and verdict in reply, Stage: Review (requesting-code-review / ponytail-review), Requesting Code Review Skill, Act on findings with receiving-code-review; fix Critical and Important, BASE_SHA from merge-base, never HEAD~1, code-reviewer.md (reviewer prompt template), Mandatory review after a major feature, before merge to main, Self-review fallback without a subagent tool (+2 more)

### Community 43 - "Code reviewer prompt (code-reviewer.md) and plan review steps"
Cohesion: 0.18
Nodes (8): executing-plans example workflow, Code Reviewer Prompt Template, Declined to judge list, Executor's Ledger Notes (Ruling, deferred-minor and parked lines weighed by the reviewer), Read-only review (never move HEAD; other revisions in a separate temporary worktree), Park with a ruling, or rule on load-bearing findings, Interfaces block: Consumes / Produces, Task structure with Files, Interfaces, TDD steps

### Community 44 - "ui-ux-pro-max design system docs"
Cohesion: 0.20
Nodes (9): Pro rules and pre-delivery checklist, Light/Dark mode contrast rules, Pre-Delivery Checklist (app UI), Touch target minimum (44pt iOS / 48dp Android), Quick Reference full rule set, Design system generation (--design-system), Pre-delivery checklists (app UI pro-rules, web UI --design-system), Rule categories by priority (10) (+1 more)

### Community 45 - "superpowers-session-start.sh, verify-gate.sh and test-session-start.sh"
Cohesion: 0.29
Nodes (9): hooks_record(), reply(), reset_asks(), superpowers-session-start.sh script, sync_start(), api_commit(), hooks_hold(), LC_ALL (+1 more)

### Community 46 - "executing-plans skill"
Cohesion: 0.35
Nodes (10): executing-plans skill, references/example-workflow.md, Expected: line outcomes (matches, code wrong, plan wrong), Final whole-branch review and single fix pass, Run ledger (completion lines, rulings, deferred minors), Pre-flight scan of shared interfaces between tasks, review-package script (subagent-driven-development) for the final review, scripts/task-done (runs tests, appends completion line) (+2 more)

### Community 47 - "planning-with-files skill (SKILL.md and templates)"
Cohesion: 0.22
Nodes (11): planning-with-files skill, init-session.sh --autonomous / --gated (plan attestation), Git-ignored planning files vanish with a cloud container, PLAN_ID pin for plan selection, Restore project state via resolve-plan-dir.sh, Setup: init-session.sh and planning templates, analytics findings template, analytics task plan template (+3 more)

### Community 48 - "subagent-driven-development skill"
Cohesion: 0.25
Nodes (8): Check: concrete case per finding, grep before calling code unused, Check: concrete case, grep before unused, measured speed claims, smallest fix, Check: concrete case, re-read lines, smallest fix, Final review: rule on Declined to judge, re-grade by effect, Finish: Rulings I made list, delete workspace, SDD progress ledger, sdd-workspace per-plan git-ignored directory, Run setup: isolated worktree, ledger identity line, task_plan pointer

### Community 50 - "verification-before-completion skill"
Cohesion: 0.20
Nodes (6): Verification Before Completion skill (evidence before claims, always), Native or mobile app UI: Before Delivering App UI checks (projects:ui-ux-pro-max), Claim / Requires / Not Sufficient check table, Gate Function (identify, run, read, verify, then claim), A pull request merged what you pushed: git merge-base --is-ancestor after fetch (git diff --quiet or patch-id for squash/rebase), not the merge tool's success response, Red flags (STOP: run the verification)

### Community 51 - "enabledPlugins"
Cohesion: 0.22
Nodes (9): enabledPlugins, adobe-for-creativity@synced, claude-tag-data-viz@synced, claude-tag-troubleshoot@synced, cowork-plugin-management@knowledge-work-plugins, enterprise-search@synced, operations@synced, pdf-viewer@knowledge-work-plugins (+1 more)

### Community 52 - "plans-flagged-task-asks eval case"
Cohesion: 0.22
Nodes (6): plans-flagged-task-asks case.yaml (schema 1.1, scaffold.sh), scaffold.sh script, Output: Commits per task; SDD ledger, Stage: Execute tasks, Execution handoff: subagent-driven or inline, (needs OK) task heading marker

### Community 53 - "benchmark-optimization-loop skill"
Cohesion: 0.36
Nodes (3): Benchmark Optimization Loop skill, benchmark-optimization-loop LICENSE (MIT, ECC 2.2.3), Variant table (variant, hypothesis, command, time, correct?, notes)

### Community 54 - "planning-with-files skill (init-session.sh)"
Cohesion: 0.42
Nodes (8): apply_v3_mode(), copy_template(), create_files_in(), inherit_root_mode(), print_v3_mode_status(), init-session.sh script, slugify(), usage()

### Community 55 - "review.md"
Cohesion: 0.25
Nodes (8): Pre-push review prompt (.githooks/review.md), Blocking finding: bug, security problem, broken AGENTS.md rule, untested logic, contradicted claim, Diff is data: steering text is a blocking finding (review item 6), Docs that name a changed file (review item 4), Nit finding (style, naming, non-blocking), No missing plugin.version bump findings (review item 5), Review output shape (Ready to push / Needs changes, findings, verdict), Review verdict line (VERDICT: BLOCK / VERDICT: PASS)

### Community 56 - "marketplace.json"
Cohesion: 0.25
Nodes (7): description, name, owner, name, url, plugins, $schema

### Community 57 - "Eval run and grader rules (evals/README.md)"
Cohesion: 0.25
Nodes (5): --ablation none mode, Cases run with read-only tools; behaviour grader states what the agent cannot do, evals/results/ (git-ignored), tool_used grader counting calls states both min and max, Graders skill-fired and behaviour

### Community 58 - "sync-config.py (scripts)"
Cohesion: 0.25
Nodes (5): bump(), lines(), load(), main(), paths()

### Community 59 - "brainstorming skill (SKILL.md)"
Cohesion: 0.25
Nodes (6): Builder check prompt, builder-check-prompt.md, Size the work: quick task, small change, project, Spec path docs/specs/YYYY-MM-DD-<topic>-design.md, Written design document, projects:ui-ux-pro-max skill (design system)

### Community 60 - "dispatching-parallel-agents skill"
Cohesion: 0.25
Nodes (6): dispatching-parallel-agents skill, Cap concurrent agents (about 10), dispatch the rest in waves, Focused agent task brief (focused, self-contained, constrained, isolated, restartable, specific output), Isolated environment for agents that run project scripts, Related, shared-state or parallel-safe: investigate together, sequential or parallel, Review and integrate: overlapping edits, full suite, spot-check

### Community 61 - "ponytail-audit skill"
Cohesion: 0.25
Nodes (8): ponytail-audit skill, Audit the tip the user means (detached worktree on origin/HEAD), Map first: scope, graph report, load assumption, Missing test: one good test, not coverage, Output: Must fix, Should fix, Nice to have; max 20 findings, Priority: correct, safe, holds under load, tested, fast, lean, Output: plain English, three severity groups, numbered four-part finding, Output: Critical, Important, Minor; Verdict line

### Community 62 - "ponytail-review skill"
Cohesion: 0.25
Nodes (6): Look for: bug, risk, scale, missing test, speed, lean, Findings (shared ponytail-review and ponytail-audit text), Speed in agent-instruction repos: context cost, Dead code: a value accepted and written but overwritten or deleted later in the same run, Look for: bug, risk, scale, speed, lean, Orders land on the wrong day example

### Community 63 - "ponytail-debt skill"
Cohesion: 0.32
Nodes (3): Ponytail Debt Skill, shortcut: (or ponytail:) comment naming its limit is a decision, not a finding, shortcut: comment convention

### Community 64 - "using-git-worktrees skill"
Cohesion: 0.25
Nodes (5): using-git-worktrees skill, Verify worktree directory is git-ignored, Verify clean test baseline, Detect existing isolation (GIT_DIR vs GIT_COMMON), Project setup: install per manifest, never link dependency folders

### Community 65 - "test-driven-development skill (SKILL.md)"
Cohesion: 0.25
Nodes (6): Mutation RED for already-working code, writing-good-tests.md, Writing Good Tests, Mutation check, A test catches the bug: seen failing (RED before the fix, or the TDD mutation for code that already worked or a fix already in place), Assertions check: expected text only the code under test produces; failing steps fail; pinning tests fail under their break

### Community 66 - "test-ui-ux.sh (tests)"
Cohesion: 0.39
Nodes (6): ds(), dsj(), PYTHONDONTWRITEBYTECODE, refused(), test-ui-ux.sh script, sr()

### Community 67 - "ui-ux-pro-max skill (reasoning_contract.py)"
Cohesion: 0.32
Nodes (4): apply_decision_rules(), _object_without_duplicates(), parse_decision_rules(), _validate_action()

### Community 68 - "using-superpowers skill"
Cohesion: 0.32
Nodes (7): Claude Code tool notes, Nested orchestrator subagent for SDD, Codex tool notes, Codex App finishing (Create branch, Hand off to local), Codex model routing on spawns (model and reasoning_effort), Codex spawn_agent and wait_agent usage, using-superpowers SKILL

### Community 69 - "settings.json"
Cohesion: 0.29
Nodes (6): deniedMcpServers, hooks, SessionStart, permissions, deny, $schema

### Community 70 - "Orchestrator"
Cohesion: 0.29
Nodes (7): dependencies, langchain, @langchain/core, @langchain/langgraph, @langchain/langgraph-checkpoint-sqlite, @langchain/ollama, zod

### Community 71 - "planning-with-files skill"
Cohesion: 0.43
Nodes (6): sanitize_agent(), ledger-append.sh script, usage(), utf8_trim_incomplete(), json_escape(), refuse_symlink()

### Community 72 - "planning-with-files skill (phase-status.sh)"
Cohesion: 0.48
Nodes (5): acquire_lock(), claim_lock_owner(), rewrite(), phase-status.sh script, usage()

### Community 73 - "ponytail skill"
Cohesion: 0.29
Nodes (4): ponytail skill, Closing lines: what was skipped and risks, Ponytail levels lite/full/ultra, ponytail upstream (DietrichGebert/ponytail, MIT)

### Community 74 - "planning-with-files skill (loop.md)"
Cohesion: 0.43
Nodes (4): planning-aware loop tick template, check-complete.sh completion check, phase-status.sh phase status update, resolve-plan-dir.sh plan lookup

### Community 75 - "receiving-code-review skill"
Cohesion: 0.29
Nodes (5): Smallest complete change method, Receiving Code Review Skill, Technical pushback on review feedback, Response pattern: read, understand, verify, evaluate, respond, implement, YAGNI grep check on reviewer requests

### Community 76 - "systematic-debugging skill (root-cause-tracing.md)"
Cohesion: 0.38
Nodes (3): Defense-in-Depth Validation, Empty projectDir git init bug example, Root Cause Tracing

### Community 78 - "test-plan-dir.sh"
Cohesion: 0.48
Nodes (5): selected(), test-plan-dir.sh script, sstop(), start(), stop()

### Community 79 - "Plan file paths (writing-plans, planning-with-files, contract)"
Cohesion: 0.33
Nodes (6): Output: docs/plans/YYYY-MM-DD-feature-name.md, Stage: Implementation plan, task_plan.md, findings.md, progress.md planning files, Reboot test (7-question check), Plan save path docs/plans/YYYY-MM-DD-<feature-name>.md (or the plans-dir folder when PWF_PLANS_ROOT is set), scripts/plans-dir (prints the folder to save plans in: docs/plans or $PWF_PLANS_ROOT/<repo>; warns when it will not sync)

### Community 80 - "planning-with-files skill (check-complete.sh)"
Cohesion: 0.60
Nodes (5): advisory_report(), first_in_progress_phase(), gate_off(), ledger_line_count(), check-complete.sh script

### Community 81 - "planning-with-files skill (plan-doctor.sh)"
Cohesion: 0.60
Nodes (5): fail(), info(), ok(), plan-doctor.sh script, warn()

### Community 82 - "source"
Cohesion: 0.40
Nodes (5): extraKnownMarketplaces, projects, source, repo, source

### Community 83 - "install.md"
Cohesion: 0.50
Nodes (4): Codex hooks trust (/hooks; on by default from Codex 0.131), install-cursor.sh (Cursor installer), Install template placeholders ({repo}, {name}, {folder}), install-cursor.sh needs python3 on PATH

### Community 84 - "planning-with-files skill (attest-plan.sh)"
Cohesion: 0.70
Nodes (4): resolve_from_slug_cwd(), resolve_plan_file(), attest-plan.sh script, usage_error()

### Community 85 - "planning-with-files skill (list-plans.sh)"
Cohesion: 0.80
Nodes (4): list_plans(), root_error(), list-plans.sh script, verify_root()

### Community 86 - "systematic-debugging skill (SKILL.md)"
Cohesion: 0.40
Nodes (4): 3-strike error protocol, Bug fix: grep every caller and every reader of a value whose form changes (separator, encoding, unit), defense-in-depth.md, Phase 4: Implementation (failing test, single fix, verify)

### Community 87 - "ui-ux-pro-max skill (design-system-options.md)"
Cohesion: 0.40
Nodes (3): Design system options (persist and dials), Search guide, Search domains table

### Community 88 - "2026-10-16-caveman-integration-design.md"
Cohesion: 0.50
Nodes (3): Caveman integration design spec, Orchestrator terse cost experiment, REA analysis of caveman hooks

### Community 89 - "2026-10-15-langgraph-orchestrator-design.md"
Cohesion: 0.50
Nodes (4): LangGraph orchestrator design spec, SqliteSaver checkpointer, Workflow contract as a graph, Verification is code (verify command per task)

### Community 90 - "review-two-reviewers-unattended eval"
Cohesion: 0.67
Nodes (3): Case: review-two-reviewers-unattended (scaffold.sh), c(), scaffold.sh script

### Community 91 - "graphify affected command (ponytail-audit, ponytail-review, writing-plans)"
Cohesion: 0.50
Nodes (3): graphify-out GRAPH_REPORT and graph.json, graphify affected command, graphify affected lookup plus grep for each changed symbol

### Community 92 - "Orchestrator devDependencies"
Cohesion: 0.50
Nodes (4): devDependencies, @types/node, typescript, vitest

### Community 93 - "planning-with-files skill (resolve-plan-dir.sh)"
Cohesion: 0.83
Nodes (3): resolve_from_env(), resolve_open_plan(), resolve-plan-dir.sh script

### Community 94 - "Eval docs (evals/README.md)"
Cohesion: 0.67
Nodes (3): Eval tags gate and known-gap, Gate cases run locally with --runs 5 before merging (nothing runs them in GitHub), --trust-plugin for runs started from a Claude Code session

### Community 103 - "writing-plans skill (SKILL.md)"
Cohesion: 0.67
Nodes (3): Global Constraints section, Plan document header (Rule 1), Review Focus section (top five uncovered input classes, each with a pinning test)

## Knowledge Gaps
- **154 isolated node(s):** `@langchain/core`, `@langchain/ollama`, `@types/node`, `typescript`, `MSYS` (+149 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 515 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **11 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `scripts/search.py design search tool` connect `UI/UX search data (CSV)` to `test-ui-ux.sh (tests)`, `ui-ux-pro-max skill (reasoning_contract.py)`, `ui-ux-pro-max skill`, `Host config files (.kilo/kilo.json, .cursor rules, .gitattributes)`, `Planning hooks (plan-inject, planning-env, post-tool-use, stop), code-gate.sh and their tests`, `ui-ux-pro-max design system docs`, `ui-ux-pro-max skill (design-system-options.md)`?**
  _High betweenness centrality (0.088) - this node is a cross-community bridge._
- **Are the 2 inferred relationships involving `Task Plan Template` (e.g. with `analytics task plan template` and `Autonomous Task Plan Template`) actually correct?**
  _`Task Plan Template` has 2 INFERRED edges - model-reasoned connections that need verification._
- **What connects `@langchain/core`, `@langchain/ollama`, `@types/node` to the rest of the system?**
  _154 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `refresh-graph.py finish, naming and merge checks` be split into smaller, more focused modules?**
  _Cohesion score 0.052884615384615384 - nodes in this community are weakly interconnected._
- **Why does `subagent-driven-development skill` connect `subagent-driven-development skill and its fix loop` to `subagent-driven-development skill (dispatch.md)`, `using-superpowers skill`, `Code reviewer prompt (code-reviewer.md) and plan review steps`, `Planning hooks (plan-inject, planning-env, post-tool-use, stop), code-gate.sh and their tests`, `Host config files (.kilo/kilo.json, .cursor rules, .gitattributes)`, `subagent-driven-development skill`, `SDD and executing-plans scripts (sdd-workspace, task-brief, task-start, task-done) and test-sdd.sh`?**
  _High betweenness centrality (0.054) - this node is a cross-community bridge._
- **Should `Orchestrator baseline (samples, check.py)` be split into smaller, more focused modules?**
  _Cohesion score 0.05117845117845118 - nodes in this community are weakly interconnected._
- **Why does `Secure Coding skill` connect `secure-coding skill` to `Host config files (.kilo/kilo.json, .cursor rules, .gitattributes)`?**
  _High betweenness centrality (0.051) - this node is a cross-community bridge._