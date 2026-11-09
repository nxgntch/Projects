# Graph Report - Projects  (2026-11-09)

## Corpus Check
- cluster-only mode — file stats not available

## Summary
- 1375 nodes · 2605 edges · 104 communities (86 shown, 18 thin omitted)
- Extraction: 94% EXTRACTED · 6% INFERRED · 0% AMBIGUOUS · INFERRED: 162 edges (avg confidence: 0.82)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `833ef9da`
- Check it: `python3 scripts/refresh-graph.py status`; refresh it: `python3 scripts/refresh-graph.py prepare` (README.md, section Using it with graphify). `graphify update .` marks changed docs current without re-reading them.

## Community Hubs (Navigation)
- refresh-graph.py
- Process skills (brainstorming, systematic-debugging, verification)
- Orchestrator (README.md)
- sync-config.py
- secure-coding skill
- UI/UX search data (CSV)
- Settings (environment variables)
- task-observer skill
- lib.bash
- Orchestrator config and graph tests
- repo-map.py
- ui-ux-pro-max skill (core.py)
- Planning hooks (plan-inject, planning-env)
- Orchestrator Graph and Types
- ui-ux-pro-max design system docs
- DesignSystemGenerator
- json.sh (hooks)
- Orchestrator package.json
- Orchestrator Workers and Tools
- Orchestrator TypeScript Config
- test-drift.sh and test-config.sh
- inherit-legacy-style skill
- Orchestrator (tools.ts)
- docs/README.md (specs/plans index, historical specs, settings link)
- Git hooks (pre-commit, pre-push, run-tests)
- Orchestrator (cli.ts)
- planning-with-files skill (plan-paths.sh)
- ui-ux-pro-max skill (palette contrast)
- ui-ux-pro-max skill (ASCII box output)
- subagent-driven-development skill
- test-observer.sh
- ui-ux-pro-max skill (BM25 search)
- Session start hook and its tests
- test-driven-development skill
- requesting-code-review skill (code-reviewer.md)
- subagent-driven-development skill (sdd-workspace)
- task-observer skill (review.md)
- settings.json skill overrides
- subagent-driven-development skill (dispatch.md)
- test-ui-ux.sh (tests)
- planning-with-files skill
- writing-plans skill (SKILL.md)
- ui-ux-pro-max skill (stack search)
- evals README and scaffolds
- Review and verify gates and their tests
- Orchestrator (processes.test.ts)
- executing-plans skill
- subagent-driven-development skill (run-ledger.md)
- dispatching-parallel-agents skill
- ponytail-review skill
- task-observer skill (observe-env.sh)
- terse skill
- ui-ux-pro-max skill (design_system.py)
- enabledPlugins
- contract.md
- benchmark-optimization-loop skill
- planning-with-files skill (init-session.sh)
- ponytail-audit skill
- subagent-driven-development skill (task-reviewer-prompt.md)
- writing-plans skill
- review.md
- Case scaffold: case.yaml + scaffold.sh (--scaffold)
- Merge-review eval scaffolds
- using-git-worktrees skill
- ponytail skill
- ui-ux-pro-max skill
- settings.json
- plans-flagged-task-asks eval
- Execution handoff: subagent-driven or inline
- observe-sync.sh
- superpowers-session-start.sh
- Orchestrator
- planning-with-files skill (ledger-append.sh)
- planning-with-files skill (phase-status.sh)
- planning-with-files skill (loop.md)
- ponytail-debt skill
- test-plan-dir.sh
- task_plan.md, findings.md, progress.md planning files
- planning-with-files skill (check-complete.sh)
- planning-with-files skill (plan-doctor.sh)
- ponytail-review skill (findings.md)
- receiving-code-review skill
- task-observer skill (SKILL.md)
- test-driven-development skill (SKILL.md)
- ui-ux-pro-max skill (search.py)
- ui-ux-pro-max skill (color mode)
- test-observe-sync.sh
- source
- README.md (evals)
- test-code-gate.sh
- planning-with-files skill (attest-plan.sh)
- planning-with-files skill (list-plans.sh)
- ui-ux-pro-max skill (stack row filter)
- 2026-10-16-caveman-integration-design.md
- 2026-10-15-langgraph-orchestrator-design.md
- review-two-reviewers-unattended eval
- planning-with-files skill (resolve-plan-dir.sh)
- ui-ux-pro-max skill (page overrides)
- writing-plans skill (plans-dir)
- legacy-style-onboarding eval
- review-two-reviewers-no-subagent eval
- sdd-dispatch-per-task eval
- tdd-tests-for-working-code eval
- verification-gate-unmodified eval

## God Nodes (most connected - your core abstractions)
1. `ui-ux-pro-max upstream (Next Level Builder)` - 54 edges
2. `task-observer SKILL` - 43 edges
3. `planning-with-files skill` - 26 edges
4. `Task Plan Template` - 25 edges
5. `buildGraph()` - 22 edges
6. `docs/README.md (specs/plans index, historical specs, settings link)` - 20 edges
7. `subagent-driven-development skill` - 20 edges
8. `finish()` - 19 edges
9. `Orchestrator baseline README` - 19 edges
10. `Writing Plans skill` - 19 edges

## Surprising Connections (you probably didn't know these)
- `Code graph (optional) rule` --semantically_similar_to--> `graphify affected lookup plus grep for each changed symbol`  [INFERRED] [semantically similar]
  hooks/contract.md → skills/writing-plans/SKILL.md
- `Codex tool notes` --conceptually_related_to--> `Codex hooks trust (/hooks; on by default from Codex 0.131)`  [INFERRED]
  skills/using-superpowers/references/codex-tools.md → config/install.md
- `requesting-review-before-merge case.yaml (schema 1.1, scaffold.sh)` --references--> `Requesting Code Review Skill`  [INFERRED]
  evals/requesting-review-before-merge/case.yaml → skills/requesting-code-review/SKILL.md
- `Stage: Before claiming done` --conceptually_related_to--> `Other tests means the project's whole suite`  [INFERRED]
  hooks/contract.md → skills/test-driven-development/SKILL.md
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

## Communities (104 total, 18 thin omitted)

### Community 0 - "refresh-graph.py"
Cohesion: 0.06
Nodes (32): auto_names(), carry_names(), clean(), cluster_only(), dangling(), edge(), extraction_prompt(), file_mains() (+24 more)

### Community 1 - "Process skills (brainstorming, systematic-debugging, verification)"
Cohesion: 0.05
Nodes (33): Builder check prompt, brainstorming skill, builder-check-prompt.md, graphify-out/GRAPH_REPORT.md (read before recon), Ground to cover: goals, non-goals, anti-goals, prior art, current state, Red flags table, Size the work: quick task, small change, project, Spec path docs/specs/YYYY-MM-DD-<topic>-design.md (+25 more)

### Community 2 - "Orchestrator (README.md)"
Cohesion: 0.06
Nodes (31): plans-documented-test-command eval case, scaffold.sh script, run(), unit(), Orchestrator baseline README, Orchestrator baseline measurement (cost and correctness on three fixed samples), Steps start claude with disableAllHooks, Hidden check (check.py cases the model never saw) (+23 more)

### Community 3 - "sync-config.py"
Cohesion: 0.07
Nodes (31): description, name, owner, name, url, plugins, $schema, Codex hooks trust (/hooks; on by default from Codex 0.131) (+23 more)

### Community 4 - "secure-coding skill"
Cohesion: 0.09
Nodes (37): Cloud & Infrastructure Security checklist, Backup and disaster recovery (automated backups, point-in-time recovery, deletion protection, RPO/RTO), CI/CD pipeline security (minimal permissions, OIDC, secret scanning, dependency audit, npm ci), Cloudflare and CDN security (security headers, WAF with OWASP rules, rate limiting, bot and DDoS protection), IAM least privilege, MFA for privileged accounts, roles over long-lived credentials, Logging and monitoring (security events without sensitive data, 90+ day retention, alerts), Common cloud misconfigurations (public S3 bucket, publicly accessible RDS), Network security (restricted security groups, no public database, bastion-only SSH, VPC flow logs) (+29 more)

### Community 6 - "Settings (environment variables)"
Cohesion: 0.09
Nodes (27): Settings (environment variables), PLAN_ID, PLANNING_DISABLED, PWF_GATE_CAP / completion gate, PWF_INJECT / PWF_INJECT_BYTES, PWF_OBSERVE_CLONE, PWF_OBSERVE_REMOTE, PWF_OBSERVE_ROOT (+19 more)

### Community 7 - "task-observer skill"
Cohesion: 0.15
Nodes (16): Output: Observation log files, Stage: Any multi-step task, task-observer SKILL, references/acting.md (partly applied entries, where changes go), references/file-format.md (observation format and before-writing checks), findings.md holds task facts; the observation log holds how a skill worked, new-observation.sh only way to create an observation, Observation log (PWF_OBSERVE_ROOT) (+8 more)

### Community 8 - "lib.bash"
Cohesion: 0.09
Nodes (18): lib.bash script, default_of(), defaults(), exits(), fail(), get(), GIT_AUTHOR_EMAIL, GIT_AUTHOR_NAME (+10 more)

### Community 9 - "Orchestrator config and graph tests"
Cohesion: 0.10
Nodes (17): cfg, parsePaths(), parsePlugin(), parseSettings(), Paths, Plugin, repo, skillNames() (+9 more)

### Community 10 - "repo-map.py"
Cohesion: 0.13
Nodes (14): data(), files(), frontmatter(), git(), graph_nodes(), header(), integrity(), main() (+6 more)

### Community 11 - "ui-ux-pro-max skill (core.py)"
Cohesion: 0.10
Nodes (14): _contains_phrase(), detect_domain(), _domain_keywords(), _exact_row_identity(), _load_csv(), _load_product_keywords(), _load_rows_or_empty(), _normalize() (+6 more)

### Community 12 - "Planning hooks (plan-inject, planning-env)"
Cohesion: 0.18
Nodes (10): plan-inject.sh script, planning-env.sh script, post-tool-use.sh script, stop.sh script, plan-summary.sh script, progress template, Task Plan Template, test-cursor-hooks.sh script (+2 more)

### Community 13 - "Orchestrator Graph and Types"
Cohesion: 0.14
Nodes (15): allChecks(), Answer, buildGraph(), Deps, need(), Observation, planned(), Review (+7 more)

### Community 14 - "ui-ux-pro-max design system docs"
Cohesion: 0.13
Nodes (14): Design system options (persist and dials), Pro rules and pre-delivery checklist, Light/Dark mode contrast rules, Pre-Delivery Checklist (app UI), Touch target minimum (44pt iOS / 48dp Android), Quick Reference full rule set, Search guide, Search domains table (+6 more)

### Community 16 - "json.sh (hooks)"
Cohesion: 0.17
Nodes (15): deny_tool(), gate_asked(), gate_deny(), hook_block(), hook_context(), json_true(), json.sh script, skill_gate_open() (+7 more)

### Community 17 - "Orchestrator package.json"
Cohesion: 0.11
Nodes (18): devDependencies, @types/node, typescript, vitest, engines, node, name, private (+10 more)

### Community 18 - "Orchestrator Workers and Tools"
Cohesion: 0.18
Nodes (17): Plan, oneLine(), Ask, AskOnce, Brainstorm, claudeCode(), claudeCodeArgs(), claudeCodeEnv() (+9 more)

### Community 19 - "Orchestrator TypeScript Config"
Cohesion: 0.11
Nodes (18): compilerOptions, allowImportingTsExtensions, erasableSyntaxOnly, exactOptionalPropertyTypes, module, noEmit, noFallthroughCasesInSwitch, noImplicitOverride (+10 more)

### Community 20 - "test-drift.sh and test-config.sh"
Cohesion: 0.16
Nodes (8): MSYS, install-cursor.sh script, at_origin(), test-config.sh script, test-drift.sh script, skill_format(), skill_fx(), test-orchestrator.sh script

### Community 21 - "inherit-legacy-style skill"
Cohesion: 0.18
Nodes (9): Inherit Legacy Style skill, .ai-style-rules.md (project-root rules file with commit fingerprint and scale tier), Four scan dimensions (File Anatomy, State & Control Flow, Infrastructure, Error Handling), inherit-legacy-style LICENSE (MIT, ECC 2.2.3), Three mandatory sections ([Golden Files], [Naming & State-Control Rules], [DONTs]), Review record (reviews/<date>/REVIEW.md), File structure map, graphify affected lookup plus grep for each changed symbol (+1 more)

### Community 22 - "Orchestrator (tools.ts)"
Cohesion: 0.20
Nodes (15): bound(), changes(), hooksFolder(), initObservations(), inside(), makeTools(), observationFile(), real() (+7 more)

### Community 23 - "docs/README.md (specs/plans index, historical specs, settings link)"
Cohesion: 0.14
Nodes (15): docs/README.md (specs/plans index, historical specs, settings link), Cloud container discards git-ignored plans, Current rules live in AGENTS.md, hooks/contract.md and skills, Historical specs (dated design records; not living docs), planning-with-files files in .planning/<id>/ (task_plan.md, findings.md, progress.md), docs/plans/ (implementation plans, git-ignored), settings.md (generated from config/config.json), docs/specs/ (dated design specs, committed) (+7 more)

### Community 24 - "Git hooks (pre-commit, pre-push, run-tests)"
Cohesion: 0.15
Nodes (10): run_tests(), run-tests.sh script, ran(), run(), test-pre-commit.sh script, STALE, STOPS, FAKE_REVIEW (+2 more)

### Community 25 - "Orchestrator (cli.ts)"
Cohesion: 0.14
Nodes (14): run.sh script, approve(), ask(), config, graph, Pending, reply(), rl (+6 more)

### Community 26 - "planning-with-files skill (plan-paths.sh)"
Cohesion: 0.17
Nodes (8): canonicalize(), is_windowsapps_path(), is_within_root(), norm_slashes(), pwf_plan_file(), pwf_resolve(), plan-paths.sh script, trusted_python()

### Community 27 - "ui-ux-pro-max skill (palette contrast)"
Cohesion: 0.17
Nodes (7): _button_outline_text_color(), _contrast_ratio(), _derive_dark_palette(), _palette_is_dark(), _relative_luminance(), _resolve_dial(), _select_palette_for_mode()

### Community 28 - "ui-ux-pro-max skill (ASCII box output)"
Cohesion: 0.14
Nodes (9): ansi_ljust(), _category_line(), format_ascii_box(), add_wrapped(), wrap_text(), format_markdown(), hex_to_ansi(), _mode_support_labels() (+1 more)

### Community 29 - "subagent-driven-development skill"
Cohesion: 0.24
Nodes (11): executing-plans example workflow, Executor's Ledger Notes (Ruling, deferred-minor and parked lines weighed by the reviewer), SDD Example Workflow, SDD Fix Loop, subagent-driven-development skill, Final whole-branch review, Fix loop (at most 3 rounds, then breaker stop 4; Minor deferred, plan-mandated ruled), Pre-flight conflict scan table (+3 more)

### Community 30 - "test-observer.sh"
Cohesion: 0.22
Nodes (12): checkpoint.sh script, skill-load.sh script, ago(), due(), loaded(), mklog(), PWF_OBSERVE_ROOT, test-observer.sh script (+4 more)

### Community 31 - "ui-ux-pro-max skill (BM25 search)"
Cohesion: 0.17
Nodes (3): BM25, _get_bm25(), _suggest_identities()

### Community 32 - "Session start hook and its tests"
Cohesion: 0.31
Nodes (3): hooks/contract.md workflow contract, test-refresh-graph.sh script, test-repo-map.sh script

### Community 33 - "test-driven-development skill"
Cohesion: 0.16
Nodes (12): Output: Root cause, failing test, then fix, Stage: Bugs, test-driven-development skill, TDD completion checklist (cannot check all boxes: start over), TDD exceptions only with partner's OK (throwaway prototypes, generated code, config), TDD red flags table (rationalizations: delete code, start over), When stuck table (hard to test means design too complicated), writing-good-tests.md (+4 more)

### Community 34 - "requesting-code-review skill (code-reviewer.md)"
Cohesion: 0.23
Nodes (6): Output: Findings and verdict in reply, Stage: Review (requesting-code-review / ponytail-review), Code Reviewer Prompt Template, Requesting Code Review Skill, code-reviewer.md (reviewer prompt template), Review Focus section (top five uncovered input classes, each with a pinning test)

### Community 36 - "task-observer skill (review.md)"
Cohesion: 0.22
Nodes (9): Acting on observations, Observation file format, parked status with mandatory parked_until condition, Restatement check, Sibling check (siblings_checked), Skill review procedure, last-review-date.txt, Open observation set (+1 more)

### Community 37 - "settings.json skill overrides"
Cohesion: 0.15
Nodes (13): skillOverrides, anthropic-skills:built-in-browser, anthropic-skills:chrome-browser, anthropic-skills:computer-use, anthropic-skills:deep-research, anthropic-skills:docs, anthropic-skills:docx, anthropic-skills:google-workspace (+5 more)

### Community 38 - "subagent-driven-development skill (dispatch.md)"
Cohesion: 0.19
Nodes (8): Implementer Prompt Template, Implementer report file with TDD evidence (RED/GREEN), Implementer self-review (completeness, quality, discipline, testing), Implementer status DONE/CONCERNS/BLOCKED/NEEDS_CONTEXT, projects:test-driven-development skill, SDD Dispatch and Review Rules, Handling the implementer's report (BLOCKED assessment), Task brief and report files handoff

### Community 39 - "test-ui-ux.sh (tests)"
Cohesion: 0.21
Nodes (6): ds(), dsj(), PYTHONDONTWRITEBYTECODE, refused(), test-ui-ux.sh script, sr()

### Community 40 - "planning-with-files skill"
Cohesion: 0.18
Nodes (11): planning-with-files skill, init-session.sh --autonomous / --gated (plan attestation), Scope is the current phase; no optional architecture nobody asked for, PLAN_ID pin for plan selection, Restore project state via resolve-plan-dir.sh, 3-strike error protocol, 2-Action Rule, analytics findings template (+3 more)

### Community 41 - "writing-plans skill (SKILL.md)"
Cohesion: 0.18
Nodes (12): Mutation RED for already-working code, Verify RED: watch the test fail, Assertions check: expected text only the code under test produces; failing steps fail; pinning tests fail under their break, Containment check for text a rule keeps verbatim (git diff -U0 ... grep -vxF prints nothing), Verification step uses the project's documented test command, never an undeclared runner, A test that must pass on today's code names the one-line break that must make it fail, Proportion check (plan several times the spec or mostly code blocks), Check: self-review against the spec with fresh eyes (no subagent dispatch; fix inline) (+4 more)

### Community 42 - "ui-ux-pro-max skill (stack search)"
Cohesion: 0.17
Nodes (8): _exact_stack_identifier(), _legacy_successor_guidance(), _passes_threshold(), _project_row(), _query_coverage(), search_stack(), _suggest_terms(), _valid_max_results()

### Community 43 - "evals README and scaffolds"
Cohesion: 0.20
Nodes (5): Eval tags gate and known-gap, evals/results/ (git-ignored), --trust-plugin for runs started from a Claude Code session, Eval case small-task-no-legacy-style (schema 1.1, scaffold.sh), scaffold.sh script

### Community 44 - "Review and verify gates and their tests"
Cohesion: 0.24
Nodes (7): review-gate.sh script, verify-gate.sh script, merge(), test-review-gate.sh script, gate(), run(), test-verify-gate.sh script

### Community 45 - "Orchestrator (processes.test.ts)"
Cohesion: 0.18
Nodes (4): Settings, validPlan, @langchain/langgraph-checkpoint-sqlite, vitest

### Community 46 - "executing-plans skill"
Cohesion: 0.35
Nodes (10): executing-plans skill, references/example-workflow.md, Expected: line outcomes (matches, code wrong, plan wrong), Final whole-branch review and single fix pass, Run ledger (completion lines, rulings, deferred minors), Pre-flight scan of shared interfaces between tasks, review-package script (subagent-driven-development) for the final review, scripts/task-done (runs tests, appends completion line) (+2 more)

### Community 47 - "subagent-driven-development skill (run-ledger.md)"
Cohesion: 0.25
Nodes (6): Check: concrete case, grep before unused, measured speed claims, smallest fix, Final review: rule on Declined to judge, re-grade by effect, Finish: Rulings I made list, delete workspace, SDD progress ledger, sdd-workspace per-plan git-ignored directory, Run setup: isolated worktree, ledger identity line, task_plan pointer

### Community 48 - "dispatching-parallel-agents skill"
Cohesion: 0.27
Nodes (3): dispatching-parallel-agents skill, Focused agent task brief (focused, self-contained, constrained, isolated, restartable, specific output), Review and integrate: overlapping edits, full suite, spot-check

### Community 49 - "ponytail-review skill"
Cohesion: 0.24
Nodes (5): Findings (shared ponytail-review and ponytail-audit text), Orders land on the wrong day example, Output: plain English, three severity groups, numbered four-part finding, ponytail-review skill, test-single-copy.sh script

### Community 50 - "task-observer skill (observe-env.sh)"
Cohesion: 0.24
Nodes (6): observe_root(), observe_root_or_exit(), observe-env.sh script, resolve-observation.sh script, cut_short(), session-start-scan.sh script

### Community 52 - "ui-ux-pro-max skill (design_system.py)"
Cohesion: 0.24
Nodes (5): format_master_md(), format_page_override_md(), persist_design_system(), safe_slug(), _write_persisted_file()

### Community 53 - "enabledPlugins"
Cohesion: 0.22
Nodes (9): enabledPlugins, adobe-for-creativity@synced, claude-tag-data-viz@synced, claude-tag-troubleshoot@synced, cowork-plugin-management@knowledge-work-plugins, enterprise-search@synced, operations@synced, pdf-viewer@knowledge-work-plugins (+1 more)

### Community 54 - "contract.md"
Cohesion: 0.22
Nodes (8): Default workflow stages table, Output: docs/specs/YYYY-MM-DD-topic-design.md, Output: Code + tests; Skipped (ponytail) in task_plan.md, Output: Fresh command output with the claim, Stage: Clarify intent / design, Stage: Implement each task, Stage: Before claiming done, Skipped (ponytail) section

### Community 55 - "benchmark-optimization-loop skill"
Cohesion: 0.36
Nodes (3): Benchmark Optimization Loop skill, benchmark-optimization-loop LICENSE (MIT, ECC 2.2.3), Variant table (variant, hypothesis, command, time, correct?, notes)

### Community 56 - "planning-with-files skill (init-session.sh)"
Cohesion: 0.42
Nodes (8): apply_v3_mode(), copy_template(), create_files_in(), inherit_root_mode(), print_v3_mode_status(), init-session.sh script, slugify(), usage()

### Community 57 - "ponytail-audit skill"
Cohesion: 0.22
Nodes (8): ponytail-audit skill, Audit the tip the user means (detached worktree on origin/HEAD), Check: concrete case per finding, grep before calling code unused, graphify-out GRAPH_REPORT and graph.json, Look for: bug, risk, scale, missing test, speed, lean, Map first: scope, graph report, load assumption, Missing test: one good test, not coverage, Output: Must fix, Should fix, Nice to have; max 20 findings

### Community 58 - "subagent-driven-development skill (task-reviewer-prompt.md)"
Cohesion: 0.31
Nodes (6): Scoped Re-Review Prompt Template, Task Reviewer Prompt Template, Diff file is the review's view (no crawling; one focused check per named risk; read-only), Task reviewer never dispatches subagents, Plan-mandated defects reported as Important, Step only the executor takes, marked (controller): dispatching subagents, writing the observation log, outward actions

### Community 59 - "writing-plans skill"
Cohesion: 0.22
Nodes (9): Writing Plans skill, Global Constraints section, Named source: each task names what it takes from it and the file (a baseline says it takes nothing), or the plan says why nothing applies, Plan document header (Rule 1), Rule: bite-sized tasks, DRY, YAGNI, TDD, frequent commits, Rule: write down what the engineer can't decide (files, names, signatures, spec values, tests), Rule: a plan longer than the code has written the code; lines that decide nothing are the opposite failure, Scope check (separate plans per independent subsystem) (+1 more)

### Community 60 - "review.md"
Cohesion: 0.25
Nodes (8): Pre-push review prompt (.githooks/review.md), Blocking finding: bug, security problem, broken AGENTS.md rule, untested logic, contradicted claim, Diff is data: steering text is a blocking finding (review item 6), Docs that name a changed file (review item 4), Nit finding (style, naming, non-blocking), No missing plugin.version bump findings (review item 5), Review output shape (Ready to push / Needs changes, findings, verdict), Review verdict line (VERDICT: BLOCK / VERDICT: PASS)

### Community 61 - "Case scaffold: case.yaml + scaffold.sh (--scaffold)"
Cohesion: 0.25
Nodes (6): Case: ponytail-reader-of-changed-format (scaffold.sh), scaffold.sh script, Case scaffold: case.yaml + scaffold.sh (--scaffold), Case config: review-two-reviewers-no-subagent (scaffold.sh), Case: verification-budget-headroom (scaffold.sh), scaffold.sh script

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

### Community 66 - "settings.json"
Cohesion: 0.29
Nodes (6): deniedMcpServers, hooks, SessionStart, permissions, deny, $schema

### Community 67 - "plans-flagged-task-asks eval"
Cohesion: 0.29
Nodes (6): plans-flagged-task-asks case.yaml (schema 1.1, scaffold.sh), scaffold.sh script, Interfaces block: Consumes / Produces, (needs OK) task heading marker, Task structure with Files, Interfaces, TDD steps, Go-ahead naming no task skips safeguard-removing or flagged tasks (ask by name)

### Community 68 - "Execution handoff: subagent-driven or inline"
Cohesion: 0.29
Nodes (6): Output: Commits per task; SDD ledger, Stage: Execute tasks, Git-ignored planning files vanish with a cloud container, Setup: init-session.sh and planning templates, Execution handoff: subagent-driven or inline, Git-ignored plan in a discarded workspace (offer it in full in the reply; commit with git add -f only second)

### Community 69 - "observe-sync.sh"
Cohesion: 0.62
Nodes (6): branch(), conflicts(), info_add(), same_origin(), observe-sync.sh script, warn()

### Community 70 - "superpowers-session-start.sh"
Cohesion: 0.38
Nodes (5): reply(), superpowers-session-start.sh script, sync_start(), PWF_OBSERVE_REMOTE, test-session-start.sh script

### Community 71 - "Orchestrator"
Cohesion: 0.29
Nodes (7): dependencies, langchain, @langchain/core, @langchain/langgraph, @langchain/langgraph-checkpoint-sqlite, @langchain/ollama, zod

### Community 72 - "planning-with-files skill (ledger-append.sh)"
Cohesion: 0.43
Nodes (6): sanitize_agent(), ledger-append.sh script, usage(), utf8_trim_incomplete(), json_escape(), refuse_symlink()

### Community 73 - "planning-with-files skill (phase-status.sh)"
Cohesion: 0.48
Nodes (5): acquire_lock(), claim_lock_owner(), rewrite(), phase-status.sh script, usage()

### Community 74 - "planning-with-files skill (loop.md)"
Cohesion: 0.43
Nodes (4): planning-aware loop tick template, check-complete.sh completion check, phase-status.sh phase status update, resolve-plan-dir.sh plan lookup

### Community 76 - "test-plan-dir.sh"
Cohesion: 0.48
Nodes (5): selected(), test-plan-dir.sh script, sstop(), start(), stop()

### Community 77 - "task_plan.md, findings.md, progress.md planning files"
Cohesion: 0.40
Nodes (6): Output: docs/plans/YYYY-MM-DD-feature-name.md, Stage: Implementation plan, task_plan.md, findings.md, progress.md planning files, Reboot test (7-question check), Plan save path docs/plans/YYYY-MM-DD-<feature-name>.md (or the plans-dir folder when PWF_PLANS_ROOT is set), scripts/plans-dir (prints the folder to save plans in: docs/plans or $PWF_PLANS_ROOT/<repo>; warns when it will not sync)

### Community 78 - "planning-with-files skill (check-complete.sh)"
Cohesion: 0.60
Nodes (5): advisory_report(), first_in_progress_phase(), gate_off(), ledger_line_count(), check-complete.sh script

### Community 79 - "planning-with-files skill (plan-doctor.sh)"
Cohesion: 0.60
Nodes (5): fail(), info(), ok(), plan-doctor.sh script, warn()

### Community 83 - "test-driven-development skill (SKILL.md)"
Cohesion: 0.33
Nodes (6): Other tests means the project's whole suite, GREEN: simplest code the test demands (YAGNI), RED: write one minimal failing test (one behavior, clear name, real code), Red-Green-Refactor cycle, REFACTOR after green: remove duplication, improve names, Verify GREEN: watch it pass, output pristine

### Community 85 - "ui-ux-pro-max skill (color mode)"
Cohesion: 0.33
Nodes (3): _query_wants_dark(), _resolve_color_mode(), _style_is_dark_primary()

### Community 86 - "test-observe-sync.sh"
Cohesion: 0.40
Nodes (5): PWF_OBSERVE_CLONE, PWF_OBSERVE_REMOTE, PWF_OBSERVE_ROOT, rw(), test-observe-sync.sh script

### Community 87 - "source"
Cohesion: 0.40
Nodes (5): extraKnownMarketplaces, projects, source, repo, source

### Community 89 - "test-code-gate.sh"
Cohesion: 0.50
Nodes (3): code-gate.sh script, edit(), test-code-gate.sh script

### Community 90 - "planning-with-files skill (attest-plan.sh)"
Cohesion: 0.70
Nodes (4): resolve_from_slug_cwd(), resolve_plan_file(), attest-plan.sh script, usage_error()

### Community 91 - "planning-with-files skill (list-plans.sh)"
Cohesion: 0.80
Nodes (4): list_plans(), root_error(), list-plans.sh script, verify_root()

### Community 93 - "2026-10-16-caveman-integration-design.md"
Cohesion: 0.50
Nodes (3): Caveman integration design spec, Orchestrator terse cost experiment, REA analysis of caveman hooks

### Community 94 - "2026-10-15-langgraph-orchestrator-design.md"
Cohesion: 0.50
Nodes (4): LangGraph orchestrator design spec, SqliteSaver checkpointer, Workflow contract as a graph, Verification is code (verify command per task)

### Community 95 - "review-two-reviewers-unattended eval"
Cohesion: 0.67
Nodes (3): Case: review-two-reviewers-unattended (scaffold.sh), c(), scaffold.sh script

### Community 96 - "planning-with-files skill (resolve-plan-dir.sh)"
Cohesion: 0.83
Nodes (3): resolve_from_env(), resolve_open_plan(), resolve-plan-dir.sh script

## Knowledge Gaps
- **125 isolated node(s):** `@langchain/core`, `@langchain/ollama`, `@types/node`, `typescript`, `MSYS` (+120 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 465 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **18 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `ui-ux-pro-max upstream (Next Level Builder)` connect `UI/UX search data (CSV)` to `Session start hook and its tests`, `ui-ux-pro-max skill`, `test-ui-ux.sh (tests)`, `Planning hooks (plan-inject, planning-env)`, `ui-ux-pro-max design system docs`, `ui-ux-pro-max skill (search.py)`, `ui-ux-pro-max skill (palette contrast)`?**
  _High betweenness centrality (0.094) - this node is a cross-community bridge._
- **Are the 2 inferred relationships involving `Task Plan Template` (e.g. with `analytics task plan template` and `Autonomous Task Plan Template`) actually correct?**
  _`Task Plan Template` has 2 INFERRED edges - model-reasoned connections that need verification._
- **What connects `@langchain/core`, `@langchain/ollama`, `@types/node` to the rest of the system?**
  _125 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `refresh-graph.py` be split into smaller, more focused modules?**
  _Cohesion score 0.05786090005844535 - nodes in this community are weakly interconnected._
- **Why does `task-observer SKILL` connect `task-observer skill` to `Session start hook and its tests`, `task-observer skill (review.md)`, `Settings (environment variables)`, `Planning hooks (plan-inject, planning-env)`, `task-observer skill (observe-env.sh)`, `task-observer skill (SKILL.md)`, `Orchestrator (tools.ts)`, `test-observer.sh`?**
  _High betweenness centrality (0.066) - this node is a cross-community bridge._
- **Should `Process skills (brainstorming, systematic-debugging, verification)` be split into smaller, more focused modules?**
  _Cohesion score 0.05194805194805195 - nodes in this community are weakly interconnected._
- **Why does `planning-with-files skill` connect `planning-with-files skill` to `planning-with-files skill (resolve-plan-dir.sh)`, `Session start hook and its tests`, `planning-with-files skill (plan-paths.sh)`, `Execution handoff: subagent-driven or inline`, `planning-with-files skill (ledger-append.sh)`, `planning-with-files skill (phase-status.sh)`, `planning-with-files skill (loop.md)`, `Planning hooks (plan-inject, planning-env)`, `task_plan.md, findings.md, progress.md planning files`, `planning-with-files skill (check-complete.sh)`, `planning-with-files skill (plan-doctor.sh)`, `planning-with-files skill (init-session.sh)`, `planning-with-files skill (attest-plan.sh)`, `planning-with-files skill (list-plans.sh)`?**
  _High betweenness centrality (0.051) - this node is a cross-community bridge._