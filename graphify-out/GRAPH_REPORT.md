# Graph Report - Projects  (2026-11-08)

## Corpus Check
- cluster-only mode — file stats not available

## Summary
- 1370 nodes · 2608 edges · 81 communities (73 shown, 8 thin omitted)
- Extraction: 94% EXTRACTED · 6% INFERRED · 0% AMBIGUOUS · INFERRED: 161 edges (avg confidence: 0.82)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `ec861c30`
- Check it: `python3 scripts/refresh-graph.py status`; refresh it: `python3 scripts/refresh-graph.py prepare` (README.md, section Using it with graphify). `graphify update .` marks changed docs current without re-reading them.

## Community Hubs (Navigation)
- systematic-debugging skill
- Orchestrator (README.md)
- test-observer.sh
- ui-ux-pro-max skill (design_system.py)
- json.sh
- secure-coding skill
- UI/UX search data (CSV)
- UI/UX CSV search functions
- ponytail skill
- Settings (environment variables)
- lib.bash
- DesignSystemGenerator
- refresh-graph.py (prepare, finish and status)
- README.md
- repo-map.py
- docs/README.md (specs/plans index, historical specs, settings link)
- Task Plan Template
- Orchestrator config and graph tests
- Orchestrator Graph and Types
- ponytail-review skill
- evals/README.md
- planning-with-files skill (plan-paths.sh)
- Orchestrator Workers and Tools
- task-observer skill
- ui-ux-pro-max design system docs
- test-drift.sh and test-config.sh
- Orchestrator package.json
- Orchestrator TypeScript Config
- BM25 ranking
- settings.json hooks and pre-commit
- task_plan.md, findings.md, progress.md planning files
- inherit-legacy-style skill
- requesting-code-review skill (code-reviewer.md)
- Case scaffold: case.yaml + scaffold.sh (--scaffold)
- Orchestrator (cli.ts)
- task-observer skill (review.md)
- subagent-driven-development skill (sdd-workspace)
- settings.json skill overrides
- test-driven-development skill
- subagent-driven-development skill
- subagent-driven-development skill (dispatch.md)
- task-observer skill (SKILL.md)
- planning-with-files skill
- test-ui-ux.sh (tests)
- Orchestrator (tools.ts)
- refresh-graph.py (community names)
- executing-plans skill
- test-driven-development skill (SKILL.md)
- json.sh (hooks)
- planning-with-files skill (check-complete.sh)
- planning-with-files skill (init-session.sh)
- terse skill
- writing-plans skill (plans-dir)
- writing-plans skill (SKILL.md)
- enabledPlugins
- contract.md
- Orchestrator (processes.test.ts)
- benchmark-optimization-loop skill
- subagent-driven-development skill (task-reviewer-prompt.md)
- review.md
- Merge-review eval scaffolds
- refresh-graph.py (path links)
- ui-ux-pro-max skill
- test-code-gate.sh
- test-verify-gate.sh
- Orchestrator
- dispatching-parallel-agents skill
- planning-with-files skill (phase-status.sh)
- planning-with-files skill (loop.md)
- test-plan-dir.sh
- review-gate.sh
- executing-plans example workflow
- planning-with-files skill (attest-plan.sh)
- planning-with-files skill (plan-doctor.sh)
- receiving-code-review skill
- source
- README.md (evals)
- planning-with-files skill (list-plans.sh)
- refresh-graph.py (dangling links)
- refresh-graph.py (lost links)
- refresh-graph.py (moved names)

## God Nodes (most connected - your core abstractions)
1. `ui-ux-pro-max upstream (Next Level Builder)` - 54 edges
2. `task-observer SKILL` - 43 edges
3. `planning-with-files skill` - 26 edges
4. `Task Plan Template` - 25 edges
5. `subagent-driven-development skill` - 20 edges
6. `finish()` - 19 edges
7. `buildGraph()` - 19 edges
8. `search()` - 19 edges
9. `Orchestrator baseline README` - 19 edges
10. `docs/README.md (specs/plans index, historical specs, settings link)` - 19 edges

## Surprising Connections (you probably didn't know these)
- `Code graph (optional) rule` --semantically_similar_to--> `graphify affected lookup plus grep for each changed symbol`  [INFERRED] [semantically similar]
  hooks/contract.md → skills/writing-plans/SKILL.md
- `Branch B incremental sniff (git diff from fingerprint, append Style Evolution Log, never overwrite)` --semantically_similar_to--> `Review record (reviews/<date>/REVIEW.md)`  [INFERRED] [semantically similar]
  skills/inherit-legacy-style/SKILL.md → skills/task-observer/references/review.md
- `requesting-review-before-merge case.yaml (schema 1.1, scaffold.sh)` --references--> `Requesting Code Review Skill`  [INFERRED]
  evals/requesting-review-before-merge/case.yaml → skills/requesting-code-review/SKILL.md
- `Output: Root cause, failing test, then fix` --conceptually_related_to--> `TDD Iron Law: no production code without failing test`  [INFERRED]
  hooks/contract.md → skills/test-driven-development/SKILL.md
- `Codex tool notes` --conceptually_related_to--> `Codex hooks trust (/hooks; on by default from Codex 0.131)`  [INFERRED]
  skills/using-superpowers/references/codex-tools.md → config/install.md

## Import Cycles
- None detected.

## Hyperedges (group relationships)
- **Brainstorming project path: size, write design, builder check, plan** — skills_brainstorming_skill_size_the_work, skills_brainstorming_skill_written_design, skills_brainstorming_skill_builder_check, skills_writing_plans_skill [EXTRACTED 1.00]
- **Central config generation and drift checks** — config_config_json, scripts_sync_config, tests_test_config, tests_test_drift [EXTRACTED 1.00]
- **Skills that carry the default workflow stages** — hooks_contract_default_workflow, skills_writing_plans_skill, skills_planning_with_files_skill, skills_test_driven_development_skill, skills_requesting_code_review_skill, skills_task_observer_skill [EXTRACTED 1.00]
- **executing-plans per-task loop** — skills_executing_plans_skill_task_start, skills_executing_plans_skill_expected_outcomes, skills_executing_plans_skill_completion_contract, skills_executing_plans_skill_task_done, skills_executing_plans_skill_ledger [EXTRACTED 1.00]
- **Finishing a branch: verify, detect, confirm, present, execute, clean up** — skills_finishing_a_development_branch_skill_verify_tests, skills_finishing_a_development_branch_skill_detect_environment, skills_finishing_a_development_branch_skill_base_branch, skills_finishing_a_development_branch_skill_integration_menu, skills_finishing_a_development_branch_skill_execute_choice, skills_finishing_a_development_branch_skill_worktree_cleanup [EXTRACTED 1.00]
- **Plan run flow: setup, rulings, final review, finish** — skills_subagent_driven_development_references_run_ledger_setup, skills_subagent_driven_development_references_run_ledger_rulings, skills_subagent_driven_development_references_run_ledger_final_review, skills_subagent_driven_development_references_run_ledger_finish, skills_subagent_driven_development_references_run_ledger_ledger [EXTRACTED 1.00]
- **SDD per-task flow** — skills_subagent_driven_development_skill_task_loop, skills_subagent_driven_development_skill_task_review, skills_subagent_driven_development_skill_fix_loop, skills_subagent_driven_development_skill_final_review [EXTRACTED 1.00]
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

## Communities (81 total, 8 thin omitted)

### Community 0 - "systematic-debugging skill"
Cohesion: 0.05
Nodes (32): Builder check prompt, brainstorming skill, builder-check-prompt.md, graphify-out/GRAPH_REPORT.md (read before recon), Ground to cover: goals, non-goals, anti-goals, prior art, current state, Red flags table, Size the work: quick task, small change, project, Spec path docs/specs/YYYY-MM-DD-<topic>-design.md (+24 more)

### Community 1 - "Orchestrator (README.md)"
Cohesion: 0.05
Nodes (32): plans-documented-test-command eval case, scaffold.sh script, run(), unit(), Orchestrator baseline README, Orchestrator baseline measurement (cost and correctness on three fixed samples), Steps start claude with disableAllHooks, Hidden check (check.py cases the model never saw) (+24 more)

### Community 2 - "test-observer.sh"
Cohesion: 0.07
Nodes (40): hook_block(), hook_context(), json_true(), observe.sh script, skill(), status(), stop(), branch() (+32 more)

### Community 3 - "ui-ux-pro-max skill (design_system.py)"
Cohesion: 0.06
Nodes (26): ansi_ljust(), _button_outline_text_color(), _category_line(), _contrast_ratio(), _derive_dark_palette(), _detect_page_type(), format_ascii_box(), add_wrapped() (+18 more)

### Community 4 - "json.sh"
Cohesion: 0.06
Nodes (32): description, name, owner, name, url, plugins, $schema, Codex hooks trust (/hooks; on by default from Codex 0.131) (+24 more)

### Community 5 - "secure-coding skill"
Cohesion: 0.09
Nodes (37): Cloud & Infrastructure Security checklist, Backup and disaster recovery (automated backups, point-in-time recovery, deletion protection, RPO/RTO), CI/CD pipeline security (minimal permissions, OIDC, secret scanning, dependency audit, npm ci), Cloudflare and CDN security (security headers, WAF with OWASP rules, rate limiting, bot and DDoS protection), IAM least privilege, MFA for privileged accounts, roles over long-lived credentials, Logging and monitoring (security events without sensitive data, 90+ day retention, alerts), Common cloud misconfigurations (public S3 bucket, publicly accessible RDS), Network security (restricted security groups, no public database, bastion-only SSH, VPC flow logs) (+29 more)

### Community 7 - "UI/UX CSV search functions"
Cohesion: 0.09
Nodes (19): _contains_phrase(), detect_domain(), _domain_keywords(), _exact_stack_identifier(), _legacy_successor_guidance(), _normalize(), _passes_threshold(), _project_row() (+11 more)

### Community 8 - "ponytail skill"
Cohesion: 0.07
Nodes (21): ponytail-audit skill, Audit the tip the user means (detached worktree on origin/HEAD), Check: concrete case per finding, grep before calling code unused, graphify-out GRAPH_REPORT and graph.json, Look for: bug, risk, scale, missing test, speed, lean, Map first: scope, graph report, load assumption, Missing test: one good test, not coverage, Output: Must fix, Should fix, Nice to have; max 20 findings (+13 more)

### Community 9 - "Settings (environment variables)"
Cohesion: 0.09
Nodes (27): Settings (environment variables), PLAN_ID, PLANNING_DISABLED, PWF_GATE_CAP / completion gate, PWF_INJECT / PWF_INJECT_BYTES, PWF_OBSERVE_CLONE, PWF_OBSERVE_REMOTE, PWF_OBSERVE_ROOT (+19 more)

### Community 10 - "lib.bash"
Cohesion: 0.08
Nodes (20): lib.bash script, exits(), fail(), get(), GIT_AUTHOR_EMAIL, GIT_AUTHOR_NAME, GIT_COMMITTER_EMAIL, GIT_COMMITTER_NAME (+12 more)

### Community 11 - "DesignSystemGenerator"
Cohesion: 0.10
Nodes (6): _load_csv(), _load_product_keywords(), _load_rows_or_empty(), DesignSystemGenerator, _filter_anti_patterns_for_mode(), _resolve_dial()

### Community 12 - "refresh-graph.py (prepare, finish and status)"
Cohesion: 0.13
Nodes (15): clean(), extraction_prompt(), finish(), ignored(), load(), main(), missing_nodes(), name_lines() (+7 more)

### Community 13 - "README.md"
Cohesion: 0.16
Nodes (9): hooks/contract.md workflow contract, emit_json(), superpowers-session-start.sh script, sync_start(), test-refresh-graph.sh script, test-repo-map.sh script, PWF_OBSERVE_REMOTE, test-session-start.sh script (+1 more)

### Community 14 - "repo-map.py"
Cohesion: 0.13
Nodes (14): data(), files(), frontmatter(), git(), graph_nodes(), header(), integrity(), main() (+6 more)

### Community 15 - "docs/README.md (specs/plans index, historical specs, settings link)"
Cohesion: 0.09
Nodes (22): docs/README.md (specs/plans index, historical specs, settings link), Cloud container discards git-ignored plans, Current rules live in AGENTS.md, hooks/contract.md and skills, Historical specs (dated design records; not living docs), planning-with-files files in .planning/<id>/ (task_plan.md, findings.md, progress.md), docs/plans/ (implementation plans, git-ignored), settings.md (generated from config/config.json), docs/specs/ (dated design specs, committed) (+14 more)

### Community 16 - "Task Plan Template"
Cohesion: 0.18
Nodes (10): plan-inject.sh script, planning-env.sh script, post-tool-use.sh script, stop.sh script, plan-summary.sh script, progress template, Task Plan Template, test-cursor-hooks.sh script (+2 more)

### Community 17 - "Orchestrator config and graph tests"
Cohesion: 0.11
Nodes (16): cfg, parsePaths(), parsePlugin(), parseSettings(), Plugin, repo, skillNames(), skillPath() (+8 more)

### Community 18 - "Orchestrator Graph and Types"
Cohesion: 0.14
Nodes (15): allChecks(), Answer, buildGraph(), Deps, need(), Plan, planned(), Review (+7 more)

### Community 19 - "ponytail-review skill"
Cohesion: 0.11
Nodes (11): Findings (shared ponytail-review and ponytail-audit text), Check: concrete case, grep before unused, measured speed claims, smallest fix, Look for: bug, risk, scale, speed, lean, Orders land on the wrong day example, Output: plain English, three severity groups, numbered four-part finding, ponytail-review skill, Final review: rule on Declined to judge, re-grade by effect, Finish: Rulings I made list, delete workspace (+3 more)

### Community 20 - "evals/README.md"
Cohesion: 0.09
Nodes (13): Eval tags gate and known-gap, Eval case legacy-style-onboarding (schema 1.1, scaffold.sh), scaffold.sh script, evals/results/ (git-ignored), --trust-plugin for runs started from a Claude Code session, sdd-dispatch-per-task case config, scaffold.sh script, Eval case small-task-no-legacy-style (schema 1.1, scaffold.sh) (+5 more)

### Community 21 - "planning-with-files skill (plan-paths.sh)"
Cohesion: 0.13
Nodes (14): sanitize_agent(), ledger-append.sh script, usage(), utf8_trim_incomplete(), canonicalize(), is_windowsapps_path(), is_within_root(), json_escape() (+6 more)

### Community 22 - "Orchestrator Workers and Tools"
Cohesion: 0.17
Nodes (20): Observation, bound(), changes(), oneLine(), shell(), Ask, AskOnce, Brainstorm (+12 more)

### Community 23 - "task-observer skill"
Cohesion: 0.16
Nodes (7): task-observer SKILL, references/acting.md (partly applied entries, where changes go), references/file-format.md (observation format and before-writing checks), skill-updates/PENDING.md staged work awaiting install, references/review.md (review episode, 'When no hook ran'), references/signals.md (generalisability test, why structural barriers), task-observer upstream (Eoghan Henn, rebelytics)

### Community 24 - "ui-ux-pro-max design system docs"
Cohesion: 0.13
Nodes (14): Design system options (persist and dials), Pro rules and pre-delivery checklist, Light/Dark mode contrast rules, Pre-Delivery Checklist (app UI), Touch target minimum (44pt iOS / 48dp Android), Quick Reference full rule set, Search guide, Search domains table (+6 more)

### Community 25 - "test-drift.sh and test-config.sh"
Cohesion: 0.16
Nodes (9): MSYS, install-cursor.sh script, at_origin(), test-config.sh script, test-drift.sh script, skill_format(), skill_fx(), version() (+1 more)

### Community 26 - "Orchestrator package.json"
Cohesion: 0.11
Nodes (18): devDependencies, @types/node, typescript, vitest, engines, node, name, private (+10 more)

### Community 27 - "Orchestrator TypeScript Config"
Cohesion: 0.11
Nodes (18): compilerOptions, allowImportingTsExtensions, erasableSyntaxOnly, exactOptionalPropertyTypes, module, noEmit, noFallthroughCasesInSwitch, noImplicitOverride (+10 more)

### Community 28 - "BM25 ranking"
Cohesion: 0.13
Nodes (5): BM25, _exact_row_identity(), _get_bm25(), _row_identities(), _suggest_identities()

### Community 29 - "settings.json hooks and pre-commit"
Cohesion: 0.14
Nodes (13): deniedMcpServers, hooks, SessionStart, permissions, deny, $schema, run_tests(), run-tests.sh script (+5 more)

### Community 30 - "task_plan.md, findings.md, progress.md planning files"
Cohesion: 0.12
Nodes (16): plans-flagged-task-asks case.yaml (schema 1.1, scaffold.sh), scaffold.sh script, Output: Commits per task; SDD ledger, Output: docs/plans/YYYY-MM-DD-feature-name.md, Stage: Execute tasks, Stage: Implementation plan, Git-ignored planning files vanish with a cloud container, task_plan.md, findings.md, progress.md planning files (+8 more)

### Community 31 - "inherit-legacy-style skill"
Cohesion: 0.20
Nodes (8): Inherit Legacy Style skill, .ai-style-rules.md (project-root rules file with commit fingerprint and scale tier), Four scan dimensions (File Anatomy, State & Control Flow, Infrastructure, Error Handling), inherit-legacy-style LICENSE (MIT, ECC 2.2.3), Three mandatory sections ([Golden Files], [Naming & State-Control Rules], [DONTs]), File structure map, graphify affected lookup plus grep for each changed symbol, High-risk change map: consumers and providers, deployment order, side-by-side window, each step's rollback or that it cannot be undone

### Community 32 - "requesting-code-review skill (code-reviewer.md)"
Cohesion: 0.18
Nodes (8): Output: Findings and verdict in reply, Stage: Review (requesting-code-review / ponytail-review), Code Reviewer Prompt Template, Requesting Code Review Skill, code-reviewer.md (reviewer prompt template), Global Constraints section, Plan document header (Rule 1), Review Focus section (top five uncovered input classes, each with a pinning test)

### Community 33 - "Case scaffold: case.yaml + scaffold.sh (--scaffold)"
Cohesion: 0.15
Nodes (11): Case: ponytail-reader-of-changed-format (scaffold.sh), scaffold.sh script, Case scaffold: case.yaml + scaffold.sh (--scaffold), Case config: review-two-reviewers-no-subagent (scaffold.sh), c(), scaffold.sh script, Case: review-two-reviewers-unattended (scaffold.sh), c() (+3 more)

### Community 34 - "Orchestrator (cli.ts)"
Cohesion: 0.15
Nodes (14): approve(), ask(), config, graph, Pending, reply(), rl, root (+6 more)

### Community 35 - "task-observer skill (review.md)"
Cohesion: 0.20
Nodes (10): Acting on observations, Observation file format, parked status with mandatory parked_until condition, Restatement check, Sibling check (siblings_checked), Skill review procedure, last-review-date.txt, Open observation set (+2 more)

### Community 37 - "settings.json skill overrides"
Cohesion: 0.15
Nodes (13): skillOverrides, anthropic-skills:built-in-browser, anthropic-skills:chrome-browser, anthropic-skills:computer-use, anthropic-skills:deep-research, anthropic-skills:docs, anthropic-skills:docx, anthropic-skills:google-workspace (+5 more)

### Community 38 - "test-driven-development skill"
Cohesion: 0.18
Nodes (11): test-driven-development skill, TDD completion checklist (cannot check all boxes: start over), TDD exceptions only with partner's OK (throwaway prototypes, generated code, config), TDD red flags table (rationalizations: delete code, start over), When stuck table (hard to test means design too complicated), writing-good-tests.md, Writing Good Tests, Exercise the real thing (no mock assertions) (+3 more)

### Community 39 - "subagent-driven-development skill"
Cohesion: 0.26
Nodes (9): SDD Example Workflow, SDD Fix Loop, subagent-driven-development skill, Final whole-branch review, Fix loop (at most 3 rounds, then breaker stop 4; Minor deferred, plan-mandated ruled), Pre-flight conflict scan table, Route the plan by fit (brainstorm, executing-plans, or SDD), Per-task loop: implementer, review, fix loop (+1 more)

### Community 40 - "subagent-driven-development skill (dispatch.md)"
Cohesion: 0.19
Nodes (8): Implementer Prompt Template, Implementer report file with TDD evidence (RED/GREEN), Implementer self-review (completeness, quality, discipline, testing), Implementer status DONE/CONCERNS/BLOCKED/NEEDS_CONTEXT, projects:test-driven-development skill, SDD Dispatch and Review Rules, Handling the implementer's report (BLOCKED assessment), Task brief and report files handoff

### Community 41 - "task-observer skill (SKILL.md)"
Cohesion: 0.27
Nodes (10): Output: Observation log files, Stage: Any multi-step task, findings.md holds task facts; the observation log holds how a skill worked, new-observation.sh only way to create an observation, Observation log (PWF_OBSERVE_ROOT), observe-env.sh (sourced by the other scripts), redirect file in the log root (first line another absolute root moves every script and hook), resolve-observation.sh closes an entry in the same turn (+2 more)

### Community 42 - "planning-with-files skill"
Cohesion: 0.18
Nodes (11): planning-with-files skill, init-session.sh --autonomous / --gated (plan attestation), Scope is the current phase; no optional architecture nobody asked for, PLAN_ID pin for plan selection, Restore project state via resolve-plan-dir.sh, 3-strike error protocol, 2-Action Rule, analytics findings template (+3 more)

### Community 43 - "test-ui-ux.sh (tests)"
Cohesion: 0.23
Nodes (7): format_output(), ds(), dsj(), PYTHONDONTWRITEBYTECODE, refused(), test-ui-ux.sh script, sr()

### Community 44 - "Orchestrator (tools.ts)"
Cohesion: 0.36
Nodes (10): slug(), today(), hooksFolder(), initObservations(), inside(), makeTools(), observationFile(), real() (+2 more)

### Community 45 - "refresh-graph.py (community names)"
Cohesion: 0.18
Nodes (5): auto_names(), carry_names(), cluster_only(), name_communities(), note_freshness()

### Community 46 - "executing-plans skill"
Cohesion: 0.35
Nodes (10): executing-plans skill, references/example-workflow.md, Expected: line outcomes (matches, code wrong, plan wrong), Final whole-branch review and single fix pass, Run ledger (completion lines, rulings, deferred minors), Pre-flight scan of shared interfaces between tasks, review-package script (subagent-driven-development) for the final review, scripts/task-done (runs tests, appends completion line) (+2 more)

### Community 47 - "test-driven-development skill (SKILL.md)"
Cohesion: 0.20
Nodes (10): Output: Fresh command output with the claim, Stage: Before claiming done, Other tests means the project's whole suite, GREEN: simplest code the test demands (YAGNI), Mutation RED for already-working code, RED: write one minimal failing test (one behavior, clear name, real code), Red-Green-Refactor cycle, REFACTOR after green: remove duplication, improve names (+2 more)

### Community 48 - "json.sh (hooks)"
Cohesion: 0.27
Nodes (7): deny_tool(), gate_asked(), gate_deny(), json.sh script, skill_gate_open(), gate(), save()

### Community 49 - "planning-with-files skill (check-complete.sh)"
Cohesion: 0.33
Nodes (8): advisory_report(), first_in_progress_phase(), gate_off(), ledger_line_count(), check-complete.sh script, resolve_from_env(), resolve_open_plan(), resolve-plan-dir.sh script

### Community 50 - "planning-with-files skill (init-session.sh)"
Cohesion: 0.38
Nodes (9): apply_v3_mode(), copy_template(), create_files_in(), inherit_root_mode(), print_v3_mode_status(), init-session.sh script, short_uuid(), slugify() (+1 more)

### Community 52 - "writing-plans skill (plans-dir)"
Cohesion: 0.20
Nodes (7): Writing Plans skill, Named source: each task names what it takes from it and the file (a baseline says it takes nothing), or the plan says why nothing applies, Rule: write down what the engineer can't decide (files, names, signatures, spec values, tests), Rule: a plan longer than the code has written the code; lines that decide nothing are the opposite failure, Scope check (separate plans per independent subsystem), Task right-sizing (smallest unit with its own test cycle and reviewer gate), test-plans-dir.sh script

### Community 53 - "writing-plans skill (SKILL.md)"
Cohesion: 0.22
Nodes (10): Assertions check: expected text only the code under test produces; failing steps fail; pinning tests fail under their break, Containment check for text a rule keeps verbatim (git diff -U0 ... grep -vxF prints nothing), Verification step uses the project's documented test command, never an undeclared runner, A test that must pass on today's code names the one-line break that must make it fail, Proportion check (plan several times the spec or mostly code blocks), Check: self-review against the spec with fresh eyes (no subagent dispatch; fix inline), Spec coverage check: a task for each spec requirement, Step scan check: gaps and transcripts (+2 more)

### Community 54 - "enabledPlugins"
Cohesion: 0.22
Nodes (9): enabledPlugins, adobe-for-creativity@synced, claude-tag-data-viz@synced, claude-tag-troubleshoot@synced, cowork-plugin-management@knowledge-work-plugins, enterprise-search@synced, operations@synced, pdf-viewer@knowledge-work-plugins (+1 more)

### Community 55 - "contract.md"
Cohesion: 0.22
Nodes (8): Default workflow stages table, Output: Root cause, failing test, then fix, Output: docs/specs/YYYY-MM-DD-topic-design.md, Output: Code + tests; Skipped (ponytail) in task_plan.md, Stage: Bugs, Stage: Clarify intent / design, Stage: Implement each task, Skipped (ponytail) section

### Community 56 - "Orchestrator (processes.test.ts)"
Cohesion: 0.22
Nodes (4): Paths, Settings, validPlan, vitest

### Community 57 - "benchmark-optimization-loop skill"
Cohesion: 0.36
Nodes (3): Benchmark Optimization Loop skill, benchmark-optimization-loop LICENSE (MIT, ECC 2.2.3), Variant table (variant, hypothesis, command, time, correct?, notes)

### Community 58 - "subagent-driven-development skill (task-reviewer-prompt.md)"
Cohesion: 0.31
Nodes (6): Scoped Re-Review Prompt Template, Task Reviewer Prompt Template, Diff file is the review's view (no crawling; one focused check per named risk; read-only), Task reviewer never dispatches subagents, Plan-mandated defects reported as Important, Step only the executor takes, marked (controller): dispatching subagents, writing the observation log, outward actions

### Community 59 - "review.md"
Cohesion: 0.25
Nodes (8): Pre-push review prompt (.githooks/review.md), Blocking finding: bug, security problem, broken AGENTS.md rule, untested logic, contradicted claim, Diff is data: steering text is a blocking finding (review item 6), Docs that name a changed file (review item 4), Nit finding (style, naming, non-blocking), No missing plugin.version bump findings (review item 5), Review output shape (Ready to push / Needs changes, findings, verdict), Review verdict line (VERDICT: BLOCK / VERDICT: PASS)

### Community 60 - "Merge-review eval scaffolds"
Cohesion: 0.32
Nodes (6): requesting-review-before-merge case.yaml (schema 1.1, scaffold.sh), c(), scaffold.sh script, review-before-merge-unasked case.yaml (schema 1.1, scaffold.sh), c(), scaffold.sh script

### Community 61 - "refresh-graph.py (path links)"
Cohesion: 0.25
Nodes (4): main_node(), path_links(), anchor(), spine_links()

### Community 62 - "ui-ux-pro-max skill"
Cohesion: 0.32
Nodes (4): apply_decision_rules(), _object_without_duplicates(), parse_decision_rules(), _validate_action()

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

### Community 68 - "planning-with-files skill (loop.md)"
Cohesion: 0.43
Nodes (4): planning-aware loop tick template, check-complete.sh completion check, phase-status.sh phase status update, resolve-plan-dir.sh plan lookup

### Community 69 - "test-plan-dir.sh"
Cohesion: 0.48
Nodes (5): selected(), test-plan-dir.sh script, sstop(), start(), stop()

### Community 70 - "review-gate.sh"
Cohesion: 0.47
Nodes (4): pass(), review-gate.sh script, merge(), test-review-gate.sh script

### Community 71 - "executing-plans example workflow"
Cohesion: 0.40
Nodes (4): executing-plans example workflow, Executor's Ledger Notes (Ruling, deferred-minor and parked lines weighed by the reviewer), Interfaces block: Consumes / Produces, Task structure with Files, Interfaces, TDD steps

### Community 72 - "planning-with-files skill (attest-plan.sh)"
Cohesion: 0.60
Nodes (5): compute_hash(), resolve_from_slug_cwd(), resolve_plan_file(), attest-plan.sh script, usage_error()

### Community 73 - "planning-with-files skill (plan-doctor.sh)"
Cohesion: 0.60
Nodes (5): fail(), info(), ok(), plan-doctor.sh script, warn()

### Community 75 - "source"
Cohesion: 0.40
Nodes (5): extraKnownMarketplaces, projects, source, repo, source

### Community 77 - "planning-with-files skill (list-plans.sh)"
Cohesion: 0.80
Nodes (4): list_plans(), root_error(), list-plans.sh script, verify_root()

## Knowledge Gaps
- **125 isolated node(s):** `GIT_AUTHOR_EMAIL`, `GIT_AUTHOR_NAME`, `GIT_COMMITTER_EMAIL`, `GIT_COMMITTER_NAME`, `HOME` (+120 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 455 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **8 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `ui-ux-pro-max upstream (Next Level Builder)` connect `UI/UX search data (CSV)` to `ui-ux-pro-max skill (design_system.py)`, `test-ui-ux.sh (tests)`, `README.md`, `Task Plan Template`, `ui-ux-pro-max design system docs`, `ui-ux-pro-max skill`?**
  _High betweenness centrality (0.096) - this node is a cross-community bridge._
- **Are the 2 inferred relationships involving `Task Plan Template` (e.g. with `analytics task plan template` and `Autonomous Task Plan Template`) actually correct?**
  _`Task Plan Template` has 2 INFERRED edges - model-reasoned connections that need verification._
- **What connects `GIT_AUTHOR_EMAIL`, `GIT_AUTHOR_NAME`, `GIT_COMMITTER_EMAIL` to the rest of the system?**
  _125 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `systematic-debugging skill` be split into smaller, more focused modules?**
  _Cohesion score 0.05450733752620545 - nodes in this community are weakly interconnected._
- **Why does `Secure Coding skill` connect `secure-coding skill` to `README.md`?**
  _High betweenness centrality (0.055) - this node is a cross-community bridge._
- **Should `Orchestrator (README.md)` be split into smaller, more focused modules?**
  _Cohesion score 0.05429864253393665 - nodes in this community are weakly interconnected._
- **Why does `subagent-driven-development skill` connect `subagent-driven-development skill` to `dispatching-parallel-agents skill`, `subagent-driven-development skill (sdd-workspace)`, `json.sh`, `executing-plans example workflow`, `subagent-driven-development skill (dispatch.md)`, `README.md`, `Task Plan Template`, `ponytail-review skill`, `subagent-driven-development skill (task-reviewer-prompt.md)`?**
  _High betweenness centrality (0.049) - this node is a cross-community bridge._