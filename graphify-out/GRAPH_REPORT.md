# Graph Report - Projects  (2026-11-07)

## Corpus Check
- cluster-only mode — file stats not available

## Summary
- 1432 nodes · 2829 edges · 82 communities (76 shown, 6 thin omitted)
- Extraction: 94% EXTRACTED · 6% INFERRED · 0% AMBIGUOUS · INFERRED: 181 edges (avg confidence: 0.83)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `a2e3e691`
- Check it: `python3 scripts/refresh-graph.py status`; refresh it: `python3 scripts/refresh-graph.py prepare` (README.md, section Using it with graphify). `graphify update .` marks changed docs current without re-reading them.

## Community Hubs (Navigation)
- task-observer skill
- evals/README.md
- Orchestrator (README.md)
- ui-ux-pro-max skill (design_system.py)
- test-observer.sh
- sync-config.py
- UI/UX CSV search functions
- secure-coding skill
- refresh-graph.py (merge and status)
- UI/UX search data (CSV)
- Drift Prevention Implementation Plan
- test-driven-development and code review (skills, contract, review evals)
- ponytail skill
- Planning hooks (plan-inject, stop, session-start)
- Workflow contract and session-start tests
- Orchestrator config and graph tests
- repo-map.py
- Orchestrator Graph and Types
- lib.bash
- subagent-driven-development skill
- test-drift.sh
- Orchestrator package.json
- Orchestrator Workers and Tools
- docs layout and dated specs
- requesting-code-review skill (code-reviewer.md)
- Orchestrator TypeScript Config
- BM25 ranking
- Task 13: plan-execution skill text (D1, D3, D4, D8, D18, D19)
- json.sh and reasoning_contract.py
- planning-with-files skill (SKILL.md)
- ui-ux-pro-max design system docs
- Inherit Legacy Style skill
- ponytail-review skill
- DesignSystemGenerator
- Orchestrator (cli.ts)
- planning-with-files skill (plan-paths.sh)
- subagent-driven-development skill (dispatch.md)
- systematic-debugging skill
- brainstorming skill
- subagent-driven-development skill (sdd-workspace)
- writing-plans skill
- settings.json
- finishing-a-development-branch skill
- Audit remediation implementation plan (2026-10-24)
- test-ui-ux.sh (tests)
- writing-plans skill (SKILL.md)
- settings.json (.claude)
- ui-ux-pro-max skill
- Orchestrator (processes.test.ts)
- pre-push
- executing-plans skill
- planning-with-files skill (ledger-append.sh)
- Orchestrator (tools.ts)
- planning-with-files skill (init-session.sh)
- terse skill
- verification-before-completion skill
- enabledPlugins
- using-superpowers skill
- benchmark-optimization-loop skill
- planning-with-files skill (loop.md)
- refresh-graph.py
- planning-with-files skill (phase-status.sh)
- systematic-debugging skill (SKILL.md)
- 2026-10-25-security-remediation-2-design.md
- test-code-gate.sh
- test-verify-gate.sh
- Orchestrator
- refresh-graph.py (scripts)
- dispatching-parallel-agents skill
- test-plan-dir.sh
- review-gate.sh
- planning-with-files skill (attest-plan.sh)
- planning-with-files skill (check-complete.sh)
- planning-with-files skill (plan-doctor.sh)
- receiving-code-review skill
- source
- install.md
- brainstorming skill (SKILL.md)
- planning-with-files skill (list-plans.sh)
- 2026-10-16-caveman-integration-design.md
- planning-with-files skill (resolve-plan-dir.sh)
- test-pre-push.sh

## God Nodes (most connected - your core abstractions)
1. `ui-ux-pro-max upstream (Next Level Builder)` - 54 edges
2. `task-observer SKILL` - 45 edges
3. `planning-with-files skill` - 33 edges
4. `Audit remediation implementation plan (2026-10-24)` - 27 edges
5. `Task Plan Template` - 25 edges
6. `subagent-driven-development skill` - 25 edges
7. `docs/README.md (specs/plans index, historical specs, settings link)` - 25 edges
8. `Writing Plans skill` - 23 edges
9. `buildGraph()` - 20 edges
10. `finish()` - 20 edges

## Surprising Connections (you probably didn't know these)
- `Code graph (optional) rule` --semantically_similar_to--> `graphify affected lookup plus grep for each changed symbol`  [INFERRED] [semantically similar]
  hooks/contract.md → skills/writing-plans/SKILL.md
- `Task 8: repo scripts (H9, H10, H15, H19, T5, T9, T17)` --references--> `pinned_files()`  [EXTRACTED]
  docs/specs/2026-10-24-audit-remediation-design.md → scripts/sync-config.py
- `Task 8: repo scripts (H9, H10, H15, H19, T5, T9, T17)` --references--> `path_links()`  [EXTRACTED]
  docs/specs/2026-10-24-audit-remediation-design.md → scripts/refresh-graph.py
- `Task 8: repo scripts (H9, H10, H15, H19, T5, T9, T17)` --references--> `finish()`  [EXTRACTED]
  docs/specs/2026-10-24-audit-remediation-design.md → scripts/refresh-graph.py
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
- **Security audit 2 remediation tasks** — docs_specs_2026_10_25_security_remediation_2_design_refuse_symlink, docs_specs_2026_10_25_security_remediation_2_design_network_check, docs_specs_2026_10_25_security_remediation_2_design_hooks_never_install, docs_specs_2026_10_25_security_remediation_2_design_extraction_prompt, docs_specs_2026_10_25_security_remediation_2_design_shq, docs_specs_2026_10_25_security_remediation_2_design_exclude_newer [EXTRACTED 1.00]
- **Secure coding rules 1-9, each with FAIL and PASS patterns in references/patterns.md** — skills_secure_coding_skill_secrets_rule, skills_secure_coding_skill_input_validation_rule, skills_secure_coding_skill_sql_injection_rule, skills_secure_coding_skill_auth_rule, skills_secure_coding_skill_xss_csp_rule, skills_secure_coding_skill_csrf_rule, skills_secure_coding_skill_rate_limiting_rule, skills_secure_coding_skill_sensitive_data_rule, skills_secure_coding_skill_dependencies_rule [EXTRACTED 1.00]
- **Red-Green-Refactor steps** — skills_test_driven_development_skill_red, skills_test_driven_development_skill_verify_red, skills_test_driven_development_skill_green_minimal, skills_test_driven_development_skill_verify_green, skills_test_driven_development_skill_refactor [EXTRACTED 1.00]
- **Systematic debugging four-phase flow** — skills_systematic_debugging_skill_phase1, skills_systematic_debugging_skill_phase2, skills_systematic_debugging_skill_phase3, skills_systematic_debugging_skill_phase4 [EXTRACTED 1.00]
- **Acting gate: skills change only through a review or a named request** — skills_task_observer_skill_act_only_rule, skills_task_observer_skill_log_and_defer, skills_task_observer_skill_review_ref, skills_task_observer_skill_acting_ref, skills_task_observer_skill_resolve_observation [EXTRACTED 1.00]
- **Observation log script toolkit (all source observe-env.sh, all read PWF_OBSERVE_ROOT)** — skills_task_observer_skill_observe_env, skills_task_observer_skill_session_start_scan, skills_task_observer_skill_new_observation, skills_task_observer_skill_skill_load_script, skills_task_observer_skill_resolve_observation, skills_task_observer_skill_checkpoints, skills_task_observer_skill_observation_log [EXTRACTED 1.00]
- **Task-observer log location and sync settings** — docs_settings_pwf_observe_root, docs_settings_pwf_observe_remote, docs_settings_pwf_observe_clone, docs_settings_pwf_review_days [EXTRACTED 1.00]
- **Task-observer skill-observations data layout used by the review** — skills_task_observer_references_file_format, skills_task_observer_references_review_open_set, skills_task_observer_references_review_last_review_date, skills_task_observer_references_review_review_record, skills_task_observer_references_review_staged_copy [EXTRACTED 1.00]
- **Worktree setup flow** — skills_using_git_worktrees_skill_detect_isolation, skills_using_git_worktrees_skill_project_setup, skills_using_git_worktrees_skill_clean_baseline [EXTRACTED 1.00]
- **Interpreting eval scores correctly** — evals_readme_error_before_score, evals_readme_skill_fired_first, evals_readme_tool_used_min_max, evals_readme_realistic_prompt [INFERRED 0.85]
- **Baseline evaluation method (medians, keep rule, hidden checks)** — orchestrator_baseline_readme_three_runs_per_sample, orchestrator_baseline_readme_keep_rule, orchestrator_baseline_readme_hidden_check, orchestrator_baseline_readme_baseline_measurement [INFERRED 0.85]
- **Plan selection and injection settings** — docs_settings_planning_disabled, docs_settings_plan_id, docs_settings_pwf_plan_root, docs_settings_pwf_inject, docs_settings_pwf_remind_minutes [INFERRED 0.85]
- **Plan-to-execution contract: what writing-plans writes and executing-plans reads** — skills_writing_plans_skill_interfaces_block, skills_executing_plans_skill_preflight_scan, skills_writing_plans_skill_task_structure, skills_executing_plans_skill_expected_outcomes, skills_writing_plans_skill_review_focus, skills_executing_plans_skill_final_review [INFERRED 0.85]
- **Plan-to-merge review pipeline (Review Focus, per-task review, final whole-branch review, integration)** — skills_writing_plans_skill_review_focus, skills_subagent_driven_development_skill_task_review, skills_subagent_driven_development_task_reviewer_prompt, skills_subagent_driven_development_skill_final_review, skills_requesting_code_review_code_reviewer, skills_finishing_a_development_branch_skill_integration_menu [INFERRED 0.85]
- **Ponytail review, audit and debt report skills** — skills_ponytail_review_skill, skills_ponytail_audit_skill, skills_ponytail_debt_skill [INFERRED 0.85]
- **shortcut: marker lifecycle (write, spare in review, collect in ledger)** — skills_ponytail_skill_shortcut_comment, skills_ponytail_review_references_findings_shortcut_comment, skills_ponytail_debt_skill_scan, skills_ponytail_debt_skill_debt_ledger, skills_ponytail_debt_skill_no_trigger [INFERRED 0.85]
- **Test-first enforcement (Iron Law, watch-it-fail, checklist, red flags)** — skills_test_driven_development_skill_iron_law, skills_test_driven_development_skill_verify_red, skills_test_driven_development_skill_completion_checklist, skills_test_driven_development_skill_red_flags [INFERRED 0.85]
- **Observations carried in a reply or report instead of the log** — skills_task_observer_skill_without_shell, skills_task_observer_skill_report_back_mode, skills_task_observer_skill_subagents_write_nothing [INFERRED 0.85]
- **Task reviewer guardrails** — skills_subagent_driven_development_task_reviewer_prompt_diff_under_review, skills_subagent_driven_development_task_reviewer_prompt_no_subagents, skills_subagent_driven_development_task_reviewer_prompt_do_not_trust_report, skills_subagent_driven_development_task_reviewer_prompt_plan_mandated [INFERRED 0.85]
- **Bounded retry: stop and hand to a human after three non-converging rounds** — skills_subagent_driven_development_references_fix_loop_breaker, skills_subagent_driven_development_skill_fix_loop, skills_requesting_code_review_skill_unattended_two_reviewers, skills_planning_with_files_templates_loop_tick_steps [INFERRED 0.85]
- **Verification enforcement: law, gate, evidence table and red flags** — skills_verification_before_completion_skill_iron_law, skills_verification_before_completion_skill_gate_function, skills_verification_before_completion_skill_claim_evidence_table, skills_verification_before_completion_skill_red_flags [INFERRED 0.85]
- **plans-documented-test-command eval case and its graders** — evals_plans_documented_test_command_case [INFERRED 0.95]

## Communities (82 total, 6 thin omitted)

### Community 0 - "task-observer skill"
Cohesion: 0.05
Nodes (36): Task 14: task-observer and TDD skill text (D11, D13), Extended Security Audit Remediation Implementation Plan, Findings table (17 audit findings), Global Constraints, Review Focus, Task 1: Plans from another repo and dead gate counters (#1, #4), Task 2: Every orchestrator write stays inside the root (#2, #15, #9), Task 3: Secrets out of model-run commands; safe terminal text (#3, #14, #16) (+28 more)

### Community 1 - "evals/README.md"
Cohesion: 0.05
Nodes (33): Task 15: README, AGENTS.md and evals README (D7, D12, D14-D16), Eval tags gate and known-gap, Eval case legacy-style-onboarding (schema 1.1, scaffold.sh), scaffold.sh script, Case: ponytail-reader-of-changed-format (scaffold.sh), scaffold.sh script, --ablation none mode, evals/results/ (git-ignored) (+25 more)

### Community 2 - "Orchestrator (README.md)"
Cohesion: 0.05
Nodes (32): plans-documented-test-command eval case, scaffold.sh script, run(), unit(), Orchestrator baseline README, Orchestrator baseline measurement (cost and correctness on three fixed samples), Steps start claude with disableAllHooks, Hidden check (check.py cases the model never saw) (+24 more)

### Community 3 - "ui-ux-pro-max skill (design_system.py)"
Cohesion: 0.06
Nodes (24): ansi_ljust(), _button_outline_text_color(), _category_line(), _contrast_ratio(), _derive_dark_palette(), _detect_page_type(), format_ascii_box(), add_wrapped() (+16 more)

### Community 4 - "test-observer.sh"
Cohesion: 0.08
Nodes (37): gate(), observe.sh script, skill(), status(), stop(), branch(), conflicts(), info_add() (+29 more)

### Community 5 - "sync-config.py"
Cohesion: 0.07
Nodes (33): description, name, owner, name, url, plugins, $schema, Settings (environment variables) (+25 more)

### Community 6 - "UI/UX CSV search functions"
Cohesion: 0.07
Nodes (22): _contains_phrase(), detect_domain(), _domain_keywords(), _exact_stack_identifier(), _legacy_successor_guidance(), _load_csv(), _load_product_keywords(), _load_rows_or_empty() (+14 more)

### Community 7 - "secure-coding skill"
Cohesion: 0.09
Nodes (37): Cloud & Infrastructure Security checklist, Backup and disaster recovery (automated backups, point-in-time recovery, deletion protection, RPO/RTO), CI/CD pipeline security (minimal permissions, OIDC, secret scanning, dependency audit, npm ci), Cloudflare and CDN security (security headers, WAF with OWASP rules, rate limiting, bot and DDoS protection), IAM least privilege, MFA for privileged accounts, roles over long-lived credentials, Logging and monitoring (security events without sensitive data, 90+ day retention, alerts), Common cloud misconfigurations (public S3 bucket, publicly accessible RDS), Network security (restricted security groups, no public database, bastion-only SSH, VPC flow logs) (+29 more)

### Community 8 - "refresh-graph.py (merge and status)"
Cohesion: 0.09
Nodes (20): clean(), cluster_only(), dangling(), extraction_prompt(), finish(), ignored(), load(), lost_links() (+12 more)

### Community 10 - "Drift Prevention Implementation Plan"
Cohesion: 0.08
Nodes (28): Pre-push review prompt (.githooks/review.md), Blocking finding: bug, security problem, broken AGENTS.md rule, untested logic, contradicted claim, Diff is data: steering text is a blocking finding (review item 6), Docs that name a changed file (review item 4), Nit finding (style, naming, non-blocking), No missing plugin.version bump findings (review item 5), Review output shape (Ready to push / Needs changes, findings, verdict), Review verdict line (VERDICT: BLOCK / VERDICT: PASS) (+20 more)

### Community 11 - "test-driven-development and code review (skills, contract, review evals)"
Cohesion: 0.09
Nodes (18): Default workflow stages table, Output: Root cause, failing test, then fix, Output: docs/specs/YYYY-MM-DD-topic-design.md, Output: Commits per task; SDD ledger, Output: Code + tests; Skipped (ponytail) in task_plan.md, Output: Fresh command output with the claim, Stage: Bugs, Stage: Clarify intent / design (+10 more)

### Community 12 - "ponytail skill"
Cohesion: 0.07
Nodes (20): ponytail-audit skill, Audit the tip the user means (detached worktree on origin/HEAD), Check: concrete case per finding, grep before calling code unused, graphify-out GRAPH_REPORT and graph.json, Look for: bug, risk, scale, missing test, speed, lean, Map first: scope, graph report, load assumption, Missing test: one good test, not coverage, Output: Must fix, Should fix, Nice to have; max 20 findings (+12 more)

### Community 13 - "Planning hooks (plan-inject, stop, session-start)"
Cohesion: 0.17
Nodes (12): Task 5: plan hooks (D2, D4, H8, H11, H18, T3), plan-inject.sh script, planning-env.sh script, post-tool-use.sh script, session-start.sh script, stop.sh script, plan-summary.sh script, progress template (+4 more)

### Community 14 - "Workflow contract and session-start tests"
Cohesion: 0.16
Nodes (7): Task 12: workflow contract and budgets (D5, D6, D9, D10), hooks/contract.md workflow contract, test-refresh-graph.sh script, test-repo-map.sh script, PWF_OBSERVE_REMOTE, test-session-start.sh script, test-single-copy.sh script

### Community 15 - "Orchestrator config and graph tests"
Cohesion: 0.11
Nodes (17): cfg, parsePaths(), parsePlugin(), parseSettings(), Plugin, repo, skillNames(), skillPath() (+9 more)

### Community 16 - "repo-map.py"
Cohesion: 0.14
Nodes (14): data(), files(), frontmatter(), git(), graph_nodes(), header(), integrity(), main() (+6 more)

### Community 17 - "Orchestrator Graph and Types"
Cohesion: 0.14
Nodes (15): allChecks(), Answer, buildGraph(), Deps, need(), Observation, planned(), Review (+7 more)

### Community 18 - "lib.bash"
Cohesion: 0.11
Nodes (15): lib.bash script, exits(), fail(), get(), GIT_AUTHOR_EMAIL, GIT_AUTHOR_NAME, GIT_COMMITTER_EMAIL, GIT_COMMITTER_NAME (+7 more)

### Community 19 - "subagent-driven-development skill"
Cohesion: 0.20
Nodes (10): Task 5: Skill text asks first and fences what it reads (#7, #8, #10, #11, #13), Builder check prompt, executing-plans example workflow, Executor's Ledger Notes (Ruling, deferred-minor and parked lines weighed by the reviewer), Scoped Re-Review Prompt Template, SDD Example Workflow, SDD Fix Loop, subagent-driven-development skill (+2 more)

### Community 20 - "test-drift.sh"
Cohesion: 0.15
Nodes (10): Task 2: drift checks and eval cases (T1, T6-T8, T10, T13, T14, T16), MSYS, install-cursor.sh script, at_origin(), test-config.sh script, test-drift.sh script, skill_format(), skill_fx() (+2 more)

### Community 21 - "Orchestrator package.json"
Cohesion: 0.10
Nodes (19): devDependencies, @types/node, typescript, vitest, engines, node, name, private (+11 more)

### Community 22 - "Orchestrator Workers and Tools"
Cohesion: 0.17
Nodes (18): Plan, bound(), oneLine(), Ask, AskOnce, Brainstorm, claudeCode(), claudeCodeArgs() (+10 more)

### Community 23 - "docs layout and dated specs"
Cohesion: 0.11
Nodes (16): docs/README.md (specs/plans index, historical specs, settings link), Current rules live in AGENTS.md, hooks/contract.md and skills, Historical specs (dated design records; not living docs), planning-with-files files in .planning/<id>/ (task_plan.md, findings.md, progress.md), docs/plans/ (implementation plans, git-ignored), settings.md (generated from config/config.json), docs/specs/ (dated design specs, committed), Central config design spec (+8 more)

### Community 24 - "requesting-code-review skill (code-reviewer.md)"
Cohesion: 0.15
Nodes (7): Output: Findings and verdict in reply, Stage: Review (requesting-code-review / ponytail-review), Code Reviewer Prompt Template, Requesting Code Review Skill, code-reviewer.md (reviewer prompt template), Diff file is the review's view (no crawling; one focused check per named risk; read-only), Review Focus section (top five uncovered input classes, each with a pinning test)

### Community 25 - "Orchestrator TypeScript Config"
Cohesion: 0.11
Nodes (18): compilerOptions, allowImportingTsExtensions, erasableSyntaxOnly, exactOptionalPropertyTypes, module, noEmit, noFallthroughCasesInSwitch, noImplicitOverride (+10 more)

### Community 26 - "BM25 ranking"
Cohesion: 0.13
Nodes (5): BM25, _exact_row_identity(), _get_bm25(), _row_identities(), _suggest_identities()

### Community 27 - "Task 13: plan-execution skill text (D1, D3, D4, D8, D18, D19)"
Cohesion: 0.16
Nodes (9): Task 13: plan-execution skill text (D1, D3, D4, D8, D18, D19), plans-flagged-task-asks case.yaml (schema 1.1, scaffold.sh), scaffold.sh script, Finish: Rulings I made list, delete workspace, SDD progress ledger, sdd-workspace per-plan git-ignored directory, Run setup: isolated worktree, ledger identity line, task_plan pointer, (needs OK) task heading marker (+1 more)

### Community 28 - "json.sh and reasoning_contract.py"
Cohesion: 0.13
Nodes (6): json.sh script, save(), apply_decision_rules(), _object_without_duplicates(), parse_decision_rules(), _validate_action()

### Community 29 - "planning-with-files skill (SKILL.md)"
Cohesion: 0.18
Nodes (12): planning-with-files skill, init-session.sh --autonomous / --gated (plan attestation), PLAN_ID pin for plan selection, task_plan.md, findings.md, progress.md planning files, Reboot test (7-question check), Restore project state via resolve-plan-dir.sh, Setup: init-session.sh and planning templates, analytics findings template (+4 more)

### Community 30 - "ui-ux-pro-max design system docs"
Cohesion: 0.15
Nodes (13): Design system options (persist and dials), Design dials (variance, motion, density), MASTER.md plus page overrides pattern, Pro rules and pre-delivery checklist, Light/Dark mode contrast rules, Pre-Delivery Checklist (app UI), Touch target minimum (44pt iOS / 48dp Android), Quick Reference full rule set (+5 more)

### Community 31 - "Inherit Legacy Style skill"
Cohesion: 0.20
Nodes (6): Inherit Legacy Style skill, .ai-style-rules.md (project-root rules file with commit fingerprint and scale tier), Four scan dimensions (File Anatomy, State & Control Flow, Infrastructure, Error Handling), inherit-legacy-style LICENSE (MIT, ECC 2.2.3), Three mandatory sections ([Golden Files], [Naming & State-Control Rules], [DONTs]), Review record (reviews/<date>/REVIEW.md)

### Community 32 - "ponytail-review skill"
Cohesion: 0.15
Nodes (7): Findings (shared ponytail-review and ponytail-audit text), Check: concrete case, grep before unused, measured speed claims, smallest fix, Look for: bug, risk, scale, speed, lean, Orders land on the wrong day example, Output: plain English, three severity groups, numbered four-part finding, ponytail-review skill, Final review: rule on Declined to judge, re-grade by effect

### Community 34 - "Orchestrator (cli.ts)"
Cohesion: 0.13
Nodes (14): resumeHint(thread, root, model) interface, Task 11: orchestrator run lifecycle (O1, O2, O5, O6, O8, O9, O11, O12, O14), config, graph, Pending, reply(), rl, root (+6 more)

### Community 35 - "planning-with-files skill (plan-paths.sh)"
Cohesion: 0.17
Nodes (8): canonicalize(), is_windowsapps_path(), is_within_root(), norm_slashes(), pwf_plan_file(), pwf_resolve(), plan-paths.sh script, trusted_python()

### Community 36 - "subagent-driven-development skill (dispatch.md)"
Cohesion: 0.15
Nodes (10): Implementer Prompt Template, Implementer report file with TDD evidence (RED/GREEN), Implementer self-review (completeness, quality, discipline, testing), Implementer status DONE/CONCERNS/BLOCKED/NEEDS_CONTEXT, projects:test-driven-development skill, SDD Dispatch and Review Rules, Handling the implementer's report (BLOCKED assessment), Task reviewer inputs: template, brief, report, review package (+2 more)

### Community 37 - "systematic-debugging skill"
Cohesion: 0.17
Nodes (11): Condition-Based Waiting, waitFor polling function, Defense-in-Depth Validation, Empty projectDir git init bug example, Multi-Component Instrumentation Example, Root Cause Tracing, systematic-debugging skill, condition-based-waiting.md (+3 more)

### Community 38 - "brainstorming skill"
Cohesion: 0.20
Nodes (6): brainstorming skill, graphify-out/GRAPH_REPORT.md (read before recon), Ground to cover: goals, non-goals, anti-goals, prior art, current state, Red flags table, Phase 3: Hypothesis and testing, Phase 4: Implementation (failing test, single fix, verify)

### Community 41 - "settings.json"
Cohesion: 0.15
Nodes (13): skillOverrides, anthropic-skills:built-in-browser, anthropic-skills:chrome-browser, anthropic-skills:computer-use, anthropic-skills:deep-research, anthropic-skills:docs, anthropic-skills:docx, anthropic-skills:google-workspace (+5 more)

### Community 42 - "finishing-a-development-branch skill"
Cohesion: 0.21
Nodes (13): PWF_GATE_CAP / completion gate, finishing-a-development-branch skill, Step 3: confirm base branch, Detached HEAD reduced menu (PR or keep, no merge), Step 2: detect environment (GIT_DIR vs GIT_COMMON picks menu and cleanup), Step 5: execute choice (merge locally, push PR, keep), Pre-removal ignored-files listing (git status --porcelain --ignored), Integration menu (merge, PR, keep) (+5 more)

### Community 43 - "Audit remediation implementation plan (2026-10-24)"
Cohesion: 0.18
Nodes (10): Audit remediation implementation plan (2026-10-24), Owner decisions Q1-Q6, Audit findings table (H/S/O/D/T IDs), Task 16: CI (H17, T15a), LangGraph orchestrator design spec, SqliteSaver checkpointer, Workflow contract as a graph, Verification is code (verify command per task) (+2 more)

### Community 44 - "test-ui-ux.sh (tests)"
Cohesion: 0.21
Nodes (9): Task 9: UI/UX search (S1, S18, T11), Search guide, scripts/search.py design search tool, ds(), dsj(), PYTHONDONTWRITEBYTECODE, refused(), test-ui-ux.sh script (+1 more)

### Community 45 - "writing-plans skill (SKILL.md)"
Cohesion: 0.19
Nodes (6): Output: docs/plans/YYYY-MM-DD-feature-name.md, Stage: Implementation plan, Writing Plans skill, Plan save path docs/plans/YYYY-MM-DD-<feature-name>.md (or the plans-dir folder when PWF_PLANS_ROOT is set), scripts/plans-dir (prints the folder to save plans in: docs/plans or $PWF_PLANS_ROOT/<repo>; warns when it will not sync), test-plans-dir.sh script

### Community 46 - "settings.json (.claude)"
Cohesion: 0.20
Nodes (10): deniedMcpServers, hooks, SessionStart, permissions, deny, $schema, Task 6: observation log sync and session start (H1, H5-H7, H12, H14, H16, T4), emit_json() (+2 more)

### Community 47 - "ui-ux-pro-max skill"
Cohesion: 0.17
Nodes (5): _filter_anti_patterns_for_mode(), _query_wants_dark(), _resolve_color_mode(), _resolve_dial(), _style_is_dark_primary()

### Community 48 - "Orchestrator (processes.test.ts)"
Cohesion: 0.24
Nodes (7): Task 10: orchestrator process safety (O3, O4, O7, O10, O13), Paths, Settings, changes(), shell(), testFirstRun(), validPlan

### Community 49 - "pre-push"
Cohesion: 0.24
Nodes (6): run-tests.sh script, ran(), run(), test-pre-commit.sh script, STALE, STOPS

### Community 50 - "executing-plans skill"
Cohesion: 0.33
Nodes (9): executing-plans skill, references/example-workflow.md, Expected: line outcomes (matches, code wrong, plan wrong), Final whole-branch review and single fix pass, Run ledger (completion lines, rulings, deferred minors), review-package script (subagent-driven-development) for the final review, scripts/task-done (runs tests, appends completion line), scripts/task-start (brief path and BASE) (+1 more)

### Community 51 - "planning-with-files skill (ledger-append.sh)"
Cohesion: 0.29
Nodes (8): Task 4: plan creation and ledger scripts (S4, S6, S9, S11, S14, S17), sanitize_agent(), ledger-append.sh script, usage(), utf8_trim_incomplete(), json_escape(), refuse_symlink(), test-ledger.sh script

### Community 52 - "Orchestrator (tools.ts)"
Cohesion: 0.40
Nodes (9): slug(), today(), hooksFolder(), initObservations(), inside(), makeTools(), real(), script() (+1 more)

### Community 53 - "planning-with-files skill (init-session.sh)"
Cohesion: 0.38
Nodes (9): apply_v3_mode(), copy_template(), create_files_in(), inherit_root_mode(), print_v3_mode_status(), init-session.sh script, short_uuid(), slugify() (+1 more)

### Community 55 - "verification-before-completion skill"
Cohesion: 0.31
Nodes (6): Verification Before Completion skill (evidence before claims, always), Claim / Requires / Not Sufficient check table, Gate Function (identify, run, read, verify, then claim), A pull request merged what you pushed: git merge-base --is-ancestor after fetch (git diff --quiet or patch-id for squash/rebase), not the merge tool's success response, A test catches the bug: seen failing (RED before the fix, or the TDD mutation for code that already worked or a fix already in place), Red flags (STOP: run the verification)

### Community 56 - "enabledPlugins"
Cohesion: 0.22
Nodes (9): enabledPlugins, adobe-for-creativity@synced, claude-tag-data-viz@synced, claude-tag-troubleshoot@synced, cowork-plugin-management@knowledge-work-plugins, enterprise-search@synced, operations@synced, pdf-viewer@knowledge-work-plugins (+1 more)

### Community 57 - "using-superpowers skill"
Cohesion: 0.28
Nodes (8): Codex hooks trust (/hooks; on by default from Codex 0.131), Claude Code tool notes, Nested orchestrator subagent for SDD, Codex tool notes, Codex App finishing (Create branch, Hand off to local), Codex model routing on spawns (model and reasoning_effort), Codex spawn_agent and wait_agent usage, using-superpowers SKILL

### Community 58 - "benchmark-optimization-loop skill"
Cohesion: 0.36
Nodes (3): Benchmark Optimization Loop skill, benchmark-optimization-loop LICENSE (MIT, ECC 2.2.3), Variant table (variant, hypothesis, command, time, correct?, notes)

### Community 59 - "planning-with-files skill (loop.md)"
Cohesion: 0.36
Nodes (5): Task 3: stop gate and plan resolver (S2, S3, S5, S7, S8, S10, S15, S16), planning-aware loop tick template, check-complete.sh completion check, phase-status.sh phase status update, resolve-plan-dir.sh plan lookup

### Community 60 - "refresh-graph.py"
Cohesion: 0.25
Nodes (4): main_node(), path_links(), anchor(), spine_links()

### Community 61 - "planning-with-files skill (phase-status.sh)"
Cohesion: 0.43
Nodes (6): acquire_lock(), claim_lock_owner(), do_write(), rewrite(), phase-status.sh script, usage()

### Community 62 - "systematic-debugging skill (SKILL.md)"
Cohesion: 0.25
Nodes (5): find-polluter.sh script, references/multi-component-example.md, Phase 1: Root cause investigation, root-cause-tracing.md, test-find-polluter.sh script

### Community 63 - "2026-10-25-security-remediation-2-design.md"
Cohesion: 0.29
Nodes (7): Security Audit 2 Remediation Implementation Plan, excludeNewer freeze of graphifyy dependency resolution, extraction_prompt fences repo files as data, Git hooks never install packages (npm ci stop), Widened network check pattern NET in test-drift.sh, refuse_symlink helper (never write through a symlink), shq shell quoting for code-graph Copy button

### Community 64 - "test-code-gate.sh"
Cohesion: 0.43
Nodes (5): pass(), code-gate.sh script, edit(), load(), test-code-gate.sh script

### Community 65 - "test-verify-gate.sh"
Cohesion: 0.43
Nodes (5): pass(), verify-gate.sh script, gate(), run(), test-verify-gate.sh script

### Community 66 - "Orchestrator"
Cohesion: 0.29
Nodes (7): dependencies, langchain, @langchain/core, @langchain/langgraph, @langchain/langgraph-checkpoint-sqlite, @langchain/ollama, zod

### Community 67 - "refresh-graph.py (scripts)"
Cohesion: 0.29
Nodes (3): auto_names(), carry_names(), name_communities()

### Community 68 - "dispatching-parallel-agents skill"
Cohesion: 0.43
Nodes (3): dispatching-parallel-agents skill, Focused agent task brief (focused, self-contained, constrained, isolated, restartable, specific output), Review and integrate: overlapping edits, full suite, spot-check

### Community 69 - "test-plan-dir.sh"
Cohesion: 0.48
Nodes (5): selected(), test-plan-dir.sh script, sstop(), start(), stop()

### Community 70 - "review-gate.sh"
Cohesion: 0.47
Nodes (4): pass(), review-gate.sh script, merge(), test-review-gate.sh script

### Community 71 - "planning-with-files skill (attest-plan.sh)"
Cohesion: 0.60
Nodes (5): compute_hash(), resolve_from_slug_cwd(), resolve_plan_file(), attest-plan.sh script, usage_error()

### Community 72 - "planning-with-files skill (check-complete.sh)"
Cohesion: 0.60
Nodes (5): advisory_report(), first_in_progress_phase(), gate_off(), ledger_line_count(), check-complete.sh script

### Community 73 - "planning-with-files skill (plan-doctor.sh)"
Cohesion: 0.60
Nodes (5): fail(), info(), ok(), plan-doctor.sh script, warn()

### Community 75 - "source"
Cohesion: 0.40
Nodes (5): extraKnownMarketplaces, projects, source, repo, source

### Community 76 - "install.md"
Cohesion: 0.60
Nodes (4): install-cursor.sh (Cursor installer), Install template placeholders ({repo}, {name}, {folder}), install-cursor.sh needs python3 on PATH, Task 8: repo scripts (H9, H10, H15, H19, T5, T9, T17)

### Community 77 - "brainstorming skill (SKILL.md)"
Cohesion: 0.40
Nodes (4): builder-check-prompt.md, Size the work: quick task, small change, project, Spec path docs/specs/YYYY-MM-DD-<topic>-design.md, Written design document

### Community 78 - "planning-with-files skill (list-plans.sh)"
Cohesion: 0.80
Nodes (4): list_plans(), root_error(), list-plans.sh script, verify_root()

### Community 79 - "2026-10-16-caveman-integration-design.md"
Cohesion: 0.50
Nodes (3): Caveman integration design spec, Orchestrator terse cost experiment, REA analysis of caveman hooks

### Community 80 - "planning-with-files skill (resolve-plan-dir.sh)"
Cohesion: 0.83
Nodes (3): resolve_from_env(), resolve_open_plan(), resolve-plan-dir.sh script

### Community 81 - "test-pre-push.sh"
Cohesion: 0.50
Nodes (3): FAKE_REVIEW, PATH, test-pre-push.sh script

## Knowledge Gaps
- **123 isolated node(s):** `PWF_OBSERVE_REMOTE`, `GIT_AUTHOR_EMAIL`, `GIT_AUTHOR_NAME`, `GIT_COMMITTER_EMAIL`, `GIT_COMMITTER_NAME` (+118 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 468 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **6 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `ui-ux-pro-max upstream (Next Level Builder)` connect `UI/UX search data (CSV)` to `ui-ux-pro-max skill (design_system.py)`, `test-ui-ux.sh (tests)`, `Planning hooks (plan-inject, stop, session-start)`, `Workflow contract and session-start tests`, `json.sh and reasoning_contract.py`, `ui-ux-pro-max design system docs`?**
  _High betweenness centrality (0.109) - this node is a cross-community bridge._
- **Are the 2 inferred relationships involving `Task Plan Template` (e.g. with `analytics task plan template` and `Autonomous Task Plan Template`) actually correct?**
  _`Task Plan Template` has 2 INFERRED edges - model-reasoned connections that need verification._
- **What connects `PWF_OBSERVE_REMOTE`, `GIT_AUTHOR_EMAIL`, `GIT_AUTHOR_NAME` to the rest of the system?**
  _123 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `task-observer skill` be split into smaller, more focused modules?**
  _Cohesion score 0.05480769230769231 - nodes in this community are weakly interconnected._
- **Why does `docs/README.md (specs/plans index, historical specs, settings link)` connect `docs layout and dated specs` to `task-observer skill`, `sync-config.py`, `Drift Prevention Implementation Plan`, `Audit remediation implementation plan (2026-10-24)`, `Workflow contract and session-start tests`, `2026-10-16-caveman-integration-design.md`, `Orchestrator config and graph tests`, `test-drift.sh`, `2026-10-25-security-remediation-2-design.md`?**
  _High betweenness centrality (0.080) - this node is a cross-community bridge._
- **Should `evals/README.md` be split into smaller, more focused modules?**
  _Cohesion score 0.05052790346907994 - nodes in this community are weakly interconnected._
- **Why does `Secure Coding skill` connect `secure-coding skill` to `Workflow contract and session-start tests`?**
  _High betweenness centrality (0.064) - this node is a cross-community bridge._