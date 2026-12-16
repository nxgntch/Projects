# Graph Report - Projects  (2026-12-16)

## Corpus Check
- cluster-only mode — file stats not available

## Summary
- 1461 nodes · 2808 edges · 105 communities (88 shown, 17 thin omitted)
- Extraction: 95% EXTRACTED · 5% INFERRED · 0% AMBIGUOUS · INFERRED: 134 edges (avg confidence: 0.81)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `477d275c`
- Check it: `python3 scripts/refresh-graph.py status`; refresh it: `python3 scripts/refresh-graph.py prepare` (README.md, section Using it with graphify). `graphify update .` marks changed docs current without re-reading them.

## Community Hubs (Navigation)
- refresh-graph.py finish, naming and merge checks
- Orchestrator baseline (samples, check.py)
- lib.bash
- systematic-debugging and finishing-a-development-branch skills
- UI/UX search data (CSV)
- docs/README.md (specs/plans index, historical specs, settings link)
- task-observer skill
- ui-ux-pro-max skill
- brainstorming and executing-plans skills
- Planning and gate hooks (planning-env, plan-inject, code-gate, stop)
- secure-coding skill
- Orchestrator config and graph tests
- Repo docs and their tests (README.md, AGENTS.md, test-repo-map.sh, test-single-copy.sh)
- Gate hook tests (test-verify-gate.sh, test-code-gate.sh)
- subagent-driven-development skill (sdd-workspace)
- repo-map.py
- Orchestrator Graph and Types
- planning-with-files skill (plan-paths.sh)
- ui-ux-pro-max DesignSystemGenerator (design_system.py)
- Orchestrator (package.json, processes test)
- ui-ux-pro-max light/dark mode parsing (design_system.py)
- Orchestrator TypeScript Config
- ui-ux-pro-max skill (core.py)
- Pre-commit hook and its settings (pre-commit, run-tests.sh, test-pre-commit.sh)
- inherit-legacy-style skill
- json.sh
- Orchestrator (tools.ts)
- Orchestrator Workers and Tools
- sync-config.py
- subagent-driven-development skill (dispatch.md)
- Session-start and verify-gate hooks (superpowers-session-start.sh)
- test-ui-ux.sh
- ui-ux-pro-max terminal box and markdown output (format_ascii_box, format_markdown)
- Orchestrator (cli.ts)
- task-observer skill (review.md)
- git wrapper and plans-dir (hooks/git-wrapper/git, plans-dir)
- verification-before-completion skill
- ui-ux-pro-max palette selection and contrast (design_system.py)
- ui-ux-pro-max skill (design_system.py)
- settings.json skill overrides
- planning-with-files skill
- test-driven-development skill
- Config and session-start tests (test-config.sh, benchmark/run.sh)
- writing-plans skill
- requesting-code-review skill (code-reviewer.md)
- ponytail-review and audit findings (findings.md)
- receiving-code-review skill
- subagent-driven-development skill and its fix loop
- task-observer skill (observe-env.sh)
- test-observer.sh
- Eval rules and the small-task-no-legacy-style case (evals/README.md)
- contract.md
- Orchestrator (processes.test.ts)
- ponytail-audit skill
- ponytail skill
- subagent-driven-development skill (task-reviewer-prompt.md)
- secure-coding skill (cloud-infrastructure-security.md)
- terse skill
- writing-plans skill (SKILL.md)
- enabledPlugins
- writing-plans handoff and the plans-flagged-task-asks eval
- observe-sync.sh
- benchmark-optimization-loop skill
- Code reviewer prompt (code-reviewer.md) and plan review steps
- planning-with-files skill (init-session.sh)
- Pre-push review prompt (.githooks/review.md)
- marketplace.json
- Eval case scaffolds (case.yaml + scaffold.sh)
- Review-before-merge eval cases (scaffold.sh)
- dispatching-parallel-agents skill
- using-git-worktrees skill
- subagent-driven-development skill
- ui-ux-pro-max design system entry point and markdown output (design_system.py)
- ui-ux-pro-max skill (reasoning_contract.py)
- using-superpowers skill
- observe.sh
- Orchestrator
- planning-with-files skill (ledger-append.sh)
- planning-with-files skill (phase-status.sh)
- planning-with-files skill (loop.md)
- test-plan-dir.sh
- planning-with-files skill (check-complete.sh)
- planning-with-files skill (plan-doctor.sh)
- ponytail-debt skill
- source
- install.md
- README.md (evals)
- planning-with-files skill (list-plans.sh)
- task-observer skill (signals.md)
- ui-ux-pro-max skill (design-system-options.md)
- ui-ux-pro-max stack row filter (core.py)
- review-two-reviewers-no-subagent eval
- review-two-reviewers-unattended eval
- sync-config.py (scripts)
- planning-with-files skill (resolve-plan-dir.sh)
- ui-ux-pro-max skill (pro-rules.md)
- ui-ux-pro-max skill (quick-reference.md)
- legacy-style-onboarding eval
- sdd-dispatch-per-task eval
- tdd-tests-for-working-code eval
- verification-gate-unmodified eval
- task-observer skill (session-start-scan.sh)
- ui-ux-pro-max row identity lookup (design_system.py)
- Design system generation (--design-system)
- Rule categories by priority (10)

## God Nodes (most connected - your core abstractions)
1. `scripts/search.py design search tool` - 51 edges
2. `task-observer SKILL` - 43 edges
3. `Task Plan Template` - 28 edges
4. `planning-with-files skill` - 23 edges
5. `finish()` - 22 edges
6. `buildGraph()` - 21 edges
7. `Orchestrator baseline README` - 20 edges
8. `subagent-driven-development skill` - 19 edges
9. `Writing Plans skill` - 18 edges
10. `docs/README.md (specs/plans index, historical specs, settings link)` - 18 edges

## Surprising Connections (you probably didn't know these)
- `Code graph (optional) rule` --semantically_similar_to--> `graphify affected lookup plus grep`  [INFERRED] [semantically similar]
  hooks/contract.md → skills/writing-plans/SKILL.md
- `requesting-review-before-merge case.yaml (schema 1.1, scaffold.sh)` --references--> `Requesting Code Review Skill`  [INFERRED]
  evals/requesting-review-before-merge/case.yaml → skills/requesting-code-review/SKILL.md
- `Output: Observation log files` --shares_data_with--> `Observation log (PWF_OBSERVE_ROOT)`  [INFERRED]
  hooks/contract.md → skills/task-observer/SKILL.md
- `Branch B incremental sniff (git diff from fingerprint, append Style Evolution Log, never overwrite)` --semantically_similar_to--> `Review record (reviews/<date>/REVIEW.md)`  [INFERRED] [semantically similar]
  skills/inherit-legacy-style/SKILL.md → skills/task-observer/references/review.md
- `PWF_GATE_CAP / completion gate` --conceptually_related_to--> `Step 1: full suite green on the tree being integrated`  [INFERRED]
  docs/settings.md → skills/finishing-a-development-branch/SKILL.md

## Import Cycles
- None detected.

## Hyperedges (group relationships)
- **Persisted design system flow (generation, MASTER overrides, dials)** — skills_ui_ux_pro_max_skill_design_system_generation, skills_ui_ux_pro_max_references_design_system_options_master_overrides, skills_ui_ux_pro_max_references_design_system_options_design_dials [EXTRACTED 0.95]
- **Central config generation and drift checks** — config_config_json, scripts_sync_config, tests_test_config, tests_test_drift [EXTRACTED 1.00]
- **Skills that carry the default workflow stages** — hooks_contract_default_workflow, skills_writing_plans_skill, skills_planning_with_files_skill, skills_test_driven_development_skill, skills_requesting_code_review_skill, skills_task_observer_skill [EXTRACTED 1.00]
- **Per-task loop: task-start, work steps, task-done** — skills_executing_plans_skill_task_start, skills_executing_plans_skill_expected_outcomes, skills_executing_plans_skill_completion_contract, skills_executing_plans_skill_task_done [EXTRACTED 1.00]
- **Finishing a branch flow** — skills_finishing_a_development_branch_skill_verify_tests, skills_finishing_a_development_branch_skill_detect_environment, skills_finishing_a_development_branch_skill_base_branch, skills_finishing_a_development_branch_skill_integration_menu, skills_finishing_a_development_branch_skill_execute_choice, skills_finishing_a_development_branch_skill_worktree_cleanup [EXTRACTED 1.00]
- **Fix-loop escalation: scoped re-review, breaker, ruling** — skills_subagent_driven_development_references_fix_loop_scoped_re_review, skills_subagent_driven_development_references_fix_loop_breaker, skills_subagent_driven_development_references_fix_loop_park_ruling [EXTRACTED 1.00]
- **ponytail-review and ponytail-audit share one findings text** — skills_ponytail_review_skill, skills_ponytail_audit_skill, skills_ponytail_review_references_findings [EXTRACTED 1.00]
- **Plan run lifecycle (setup, execution, final review, finish)** — skills_subagent_driven_development_references_run_ledger_setup, skills_subagent_driven_development_references_run_ledger_continuous_execution, skills_subagent_driven_development_references_run_ledger_final_review, skills_subagent_driven_development_references_run_ledger_finish [EXTRACTED 1.00]
- **SDD per-task flow** — skills_subagent_driven_development_skill_task_loop, skills_subagent_driven_development_skill_task_review, skills_subagent_driven_development_skill_fix_loop, skills_subagent_driven_development_skill_final_review [EXTRACTED 1.00]
- **Four phases of systematic debugging** — skills_systematic_debugging_skill_phase1, skills_systematic_debugging_skill_phase2, skills_systematic_debugging_skill_phase3, skills_systematic_debugging_skill_phase4 [EXTRACTED 1.00]
- **Supporting technique files** — skills_systematic_debugging_skill_root_cause_tracing, skills_systematic_debugging_skill_defense_in_depth, skills_systematic_debugging_skill_condition_based_waiting, skills_systematic_debugging_skill_multi_component_example [EXTRACTED 1.00]
- **Acting gate: skills change only through a review or a named request** — skills_task_observer_skill_act_only_rule, skills_task_observer_skill_log_and_defer, skills_task_observer_skill_review_ref, skills_task_observer_skill_acting_ref, skills_task_observer_skill_resolve_observation [EXTRACTED 1.00]
- **Observation log script toolkit (all source observe-env.sh, all read PWF_OBSERVE_ROOT)** — skills_task_observer_skill_observe_env, skills_task_observer_skill_session_start_scan, skills_task_observer_skill_new_observation, skills_task_observer_skill_skill_load_script, skills_task_observer_skill_resolve_observation, skills_task_observer_skill_checkpoints, skills_task_observer_skill_observation_log [EXTRACTED 1.00]
- **Task-observer log location and sync settings** — docs_settings_pwf_observe_root, docs_settings_pwf_observe_remote, docs_settings_pwf_observe_clone, docs_settings_pwf_review_days [EXTRACTED 1.00]
- **Checks before writing an observation** — skills_task_observer_references_file_format_restatement_check, skills_task_observer_references_file_format_sibling_check, skills_task_observer_references_file_format [EXTRACTED 1.00]
- **TDD Red-Green-Refactor steps** — skills_test_driven_development_skill_red, skills_test_driven_development_skill_verify_red, skills_test_driven_development_skill_green_minimal, skills_test_driven_development_skill_verify_green, skills_test_driven_development_skill_refactor [EXTRACTED 1.00]
- **Worktree setup flow** — skills_using_git_worktrees_skill_detect_isolation, skills_using_git_worktrees_skill_project_setup, skills_using_git_worktrees_skill_clean_baseline [EXTRACTED 1.00]
- **Self-review checklist** — skills_writing_plans_skill_spec_coverage_check, skills_writing_plans_skill_step_scan_check, skills_writing_plans_skill_type_consistency, skills_writing_plans_skill_review_focus, skills_writing_plans_skill_proportion_check, skills_writing_plans_skill_assertions_check [EXTRACTED 1.00]
- **Checks before trusting an eval score** — evals_readme_error_before_score, evals_readme_skill_fired_first, evals_readme_tool_used_min_max [INFERRED 0.75]
- **Receiving review feedback flow** — skills_receiving_code_review_skill_clarify_first, skills_receiving_code_review_skill_response_pattern, skills_receiving_code_review_skill_pushback [INFERRED 0.75]
- **Secure coding rules and their patterns** — skills_secure_coding_skill_auth_rule, skills_secure_coding_skill_csrf_rule, skills_secure_coding_skill_sql_injection_rule, skills_secure_coding_skill_xss_csp_rule [INFERRED 0.75]
- **Benchmark optimization workflow** — skills_benchmark_optimization_loop_skill_preconditions_rule, skills_benchmark_optimization_loop_skill_measured_loop, skills_benchmark_optimization_loop_skill_promotion_check [INFERRED 0.85]
- **Finding classification and verdict** — _githooks_review_blocking_finding, _githooks_review_nit_finding, _githooks_review_verdict_line [INFERRED 0.85]
- **Baseline evaluation method (medians, keep rule, hidden checks)** — orchestrator_baseline_readme_three_runs_per_sample, orchestrator_baseline_readme_keep_rule, orchestrator_baseline_readme_hidden_check, orchestrator_baseline_readme_baseline_measurement [INFERRED 0.85]
- **Plan selection and injection settings** — docs_settings_planning_disabled, docs_settings_plan_id, docs_settings_pwf_plan_root, docs_settings_pwf_inject, docs_settings_pwf_remind_minutes [INFERRED 0.85]
- **Task plan template variants** — skills_planning_with_files_templates_task_plan, skills_planning_with_files_templates_task_plan_autonomous, skills_planning_with_files_templates_analytics_task_plan [INFERRED 0.85]
- **shortcut: marker lifecycle (write, spare in review, collect in ledger)** — skills_ponytail_skill_shortcut_comment, skills_ponytail_review_references_findings_shortcut_comment, skills_ponytail_debt_skill_scan, skills_ponytail_debt_skill_debt_ledger, skills_ponytail_debt_skill_no_trigger [INFERRED 0.85]
- **Skill review flow** — skills_task_observer_references_review_open_set, skills_task_observer_references_review_cross_check, skills_task_observer_references_review_re_list_then_mark, skills_task_observer_references_review_review_record [INFERRED 0.85]
- **Observations carried in a reply or report instead of the log** — skills_task_observer_skill_without_shell, skills_task_observer_skill_report_back_mode, skills_task_observer_skill_subagents_write_nothing [INFERRED 0.85]
- **UI/UX Pro Max search workflow** — skills_ui_ux_pro_max_skill_search_py, skills_ui_ux_pro_max_skill_query_contract, skills_ui_ux_pro_max_skill_design_system_generation, skills_ui_ux_pro_max_skill_stack_detection [INFERRED 0.85]
- **plans-documented-test-command eval case and its graders** — evals_plans_documented_test_command_case [INFERRED 0.95]

## Communities (105 total, 17 thin omitted)

### Community 0 - "refresh-graph.py finish, naming and merge checks"
Cohesion: 0.05
Nodes (35): auto_names(), carry_names(), clean(), cluster_only(), dangling(), edge(), extraction_prompt(), file_mains() (+27 more)

### Community 1 - "Orchestrator baseline (samples, check.py)"
Cohesion: 0.05
Nodes (35): plans-documented-test-command eval case, scaffold.sh script, run(), unit(), Orchestrator baseline README, Orchestrator baseline measurement (cost and correctness on three fixed samples), Steps start claude with disableAllHooks, Hidden check (check.py cases the model never saw) (+27 more)

### Community 2 - "lib.bash"
Cohesion: 0.07
Nodes (31): lib.bash script, default_of(), defaults(), exits(), fail(), finish_plan(), get(), GIT_AUTHOR_EMAIL (+23 more)

### Community 3 - "systematic-debugging and finishing-a-development-branch skills"
Cohesion: 0.06
Nodes (20): PWF_GATE_CAP / completion gate, finishing-a-development-branch skill, Condition-Based Waiting, waitFor polling function, Defense-in-Depth Validation, Empty projectDir git init bug example, Multi-Component Instrumentation Example, Root Cause Tracing (+12 more)

### Community 5 - "docs/README.md (specs/plans index, historical specs, settings link)"
Cohesion: 0.07
Nodes (32): docs/README.md (specs/plans index, historical specs, settings link), Current rules live in AGENTS.md, hooks/contract.md and skills, Historical specs (dated design records; not living docs), docs/plans/ (implementation plans, git-ignored), settings.md (generated from config/config.json), docs/specs/ (dated design specs, committed), Settings (environment variables), PLAN_ID (+24 more)

### Community 6 - "task-observer skill"
Cohesion: 0.12
Nodes (17): Output: Observation log files, Stage: Any multi-step task, task-observer SKILL, references/acting.md (partly applied entries, where changes go), references/file-format.md (observation format and before-writing checks), findings.md holds task facts; the observation log holds how a skill worked, new-observation.sh only way to create an observation, Observation log (PWF_OBSERVE_ROOT) (+9 more)

### Community 7 - "ui-ux-pro-max skill"
Cohesion: 0.08
Nodes (20): _contains_phrase(), detect_domain(), _domain_keywords(), _exact_stack_identifier(), _legacy_successor_guidance(), _load_csv(), _load_product_keywords(), _load_rows_or_empty() (+12 more)

### Community 8 - "brainstorming and executing-plans skills"
Cohesion: 0.08
Nodes (24): Builder check prompt, brainstorming skill, Builder check by fresh subagent, builder-check-prompt.md, Conversation: one question per message, get them describing, First message: skip offer plus one open question, First: what do you actually know, graphify-out/GRAPH_REPORT.md (read before recon) (+16 more)

### Community 9 - "Planning and gate hooks (planning-env, plan-inject, code-gate, stop)"
Cohesion: 0.14
Nodes (14): code-gate.sh script, plan-inject.sh script, planning-env.sh script, post-tool-use.sh script, review-gate.sh script, stop.sh script, MSYS, install-cursor.sh script (+6 more)

### Community 10 - "secure-coding skill"
Cohesion: 0.12
Nodes (18): Secure coding patterns (FAIL and PASS code per area), Pattern 4: authorization check before deletion (403 for non-admin), Pattern 5: strict Content-Security-Policy header (next.config.js), Pattern 6: X-CSRF-Token verification and SameSite cookies, Pattern 9: npm audit, audit fix, update, outdated; commit lock files, npm ci, Pattern 2: file upload validation (5MB size, type, extension), Pattern 2: zod schema validation before processing, Pattern 4: JWT in httpOnly Secure SameSite=Strict cookie, not localStorage (+10 more)

### Community 11 - "Orchestrator config and graph tests"
Cohesion: 0.10
Nodes (18): cfg, parsePaths(), parsePlugin(), parseSettings(), Plugin, repo, skillNames(), skillPath() (+10 more)

### Community 12 - "Repo docs and their tests (README.md, AGENTS.md, test-repo-map.sh, test-single-copy.sh)"
Cohesion: 0.16
Nodes (10): hooks/contract.md workflow contract, default_agent, instructions, $schema, snapshot, ponytail-review skill, Understand first: diff, callers, flow, load, test-refresh-graph.sh script (+2 more)

### Community 13 - "Gate hook tests (test-verify-gate.sh, test-code-gate.sh)"
Cohesion: 0.14
Nodes (19): edit(), seen(), test-code-gate.sh script, bashcall(), merge(), test-review-gate.sh script, api(), busy() (+11 more)

### Community 14 - "subagent-driven-development skill (sdd-workspace)"
Cohesion: 0.13
Nodes (8): test-drift.sh script, skill_format(), skill_fx(), test-orchestrator.sh script, FAKE_REVIEW, PATH, test-pre-push.sh script, test-sdd.sh script

### Community 15 - "repo-map.py"
Cohesion: 0.10
Nodes (14): data(), files(), frontmatter(), git(), graph_nodes(), header(), integrity(), main() (+6 more)

### Community 16 - "Orchestrator Graph and Types"
Cohesion: 0.16
Nodes (14): allChecks(), Answer, buildGraph(), Deps, need(), Observation, Plan, planned() (+6 more)

### Community 17 - "planning-with-files skill (plan-paths.sh)"
Cohesion: 0.16
Nodes (16): resolve_from_slug_cwd(), resolve_plan_file(), attest-plan.sh script, usage_error(), attestation_path(), canonicalize(), is_windowsapps_path(), is_within_root() (+8 more)

### Community 18 - "ui-ux-pro-max DesignSystemGenerator (design_system.py)"
Cohesion: 0.13
Nodes (5): DesignSystemGenerator, _filter_anti_patterns_for_mode(), _pattern_is_landing(), _resolve_dial(), _style_is_blur_heavy()

### Community 19 - "Orchestrator (package.json, processes test)"
Cohesion: 0.10
Nodes (19): devDependencies, @types/node, typescript, vitest, engines, node, name, private (+11 more)

### Community 20 - "ui-ux-pro-max light/dark mode parsing (design_system.py)"
Cohesion: 0.16
Nodes (11): _is_negated(), _is_negated_dark(), _light_mode_search_query(), _matches_phrase(), _query_wants_app_shell(), _query_wants_dark(), _resolve_color_mode(), _strip_negated_dark() (+3 more)

### Community 21 - "Orchestrator TypeScript Config"
Cohesion: 0.11
Nodes (18): compilerOptions, allowImportingTsExtensions, erasableSyntaxOnly, exactOptionalPropertyTypes, module, noEmit, noFallthroughCasesInSwitch, noImplicitOverride (+10 more)

### Community 22 - "ui-ux-pro-max skill (core.py)"
Cohesion: 0.13
Nodes (5): BM25, _exact_row_identity(), _get_bm25(), _row_identities(), _suggest_identities()

### Community 23 - "Pre-commit hook and its settings (pre-commit, run-tests.sh, test-pre-commit.sh)"
Cohesion: 0.13
Nodes (12): deniedMcpServers, hooks, SessionStart, permissions, deny, $schema, run-tests.sh script, ran() (+4 more)

### Community 24 - "inherit-legacy-style skill"
Cohesion: 0.18
Nodes (9): Inherit Legacy Style skill, .ai-style-rules.md (project-root rules file with commit fingerprint and scale tier), Four scan dimensions (File Anatomy, State & Control Flow, Infrastructure, Error Handling), inherit-legacy-style LICENSE (MIT, ECC 2.2.3), Three mandatory sections ([Golden Files], [Naming & State-Control Rules], [DONTs]), Review record (reviews/<date>/REVIEW.md), File structure map, graphify affected lookup plus grep (+1 more)

### Community 25 - "json.sh"
Cohesion: 0.15
Nodes (11): deny_tool(), gate_asked(), gate_deny(), hook_context(), hook_files(), hooks_state(), input_sid(), input_transcript() (+3 more)

### Community 26 - "Orchestrator (tools.ts)"
Cohesion: 0.20
Nodes (15): bound(), changes(), hooksFolder(), initObservations(), inside(), makeTools(), observationFile(), real() (+7 more)

### Community 27 - "Orchestrator Workers and Tools"
Cohesion: 0.19
Nodes (16): oneLine(), Ask, AskOnce, Brainstorm, claudeCode(), claudeCodeArgs(), claudeCodeEnv(), facts() (+8 more)

### Community 28 - "sync-config.py"
Cohesion: 0.19
Nodes (11): as_json(), bump(), hooks_json(), lines(), load(), main(), paths(), readme() (+3 more)

### Community 29 - "subagent-driven-development skill (dispatch.md)"
Cohesion: 0.14
Nodes (12): Implementer Prompt Template, Implementer report file with TDD evidence (RED/GREEN), Implementer self-review (completeness, quality, discipline, testing), Implementer status DONE/CONCERNS/BLOCKED/NEEDS_CONTEXT, projects:test-driven-development skill, SDD Dispatch and Review Rules, Handling the implementer's report (BLOCKED assessment), Task brief and report files handoff (+4 more)

### Community 30 - "Session-start and verify-gate hooks (superpowers-session-start.sh)"
Cohesion: 0.18
Nodes (12): hooks_record(), reply(), reset_asks(), superpowers-session-start.sh script, sync_start(), api_commit(), hooks_hold(), LC_ALL (+4 more)

### Community 31 - "test-ui-ux.sh"
Cohesion: 0.21
Nodes (10): format_output(), dark(), ds(), dsj(), light(), PYTHONDONTWRITEBYTECODE, refused(), test-ui-ux.sh script (+2 more)

### Community 32 - "ui-ux-pro-max terminal box and markdown output (format_ascii_box, format_markdown)"
Cohesion: 0.18
Nodes (9): ansi_ljust(), _char_display_width(), display_width(), format_ascii_box(), add_wrapped(), wrap_text(), hex_to_ansi(), section_header() (+1 more)

### Community 33 - "Orchestrator (cli.ts)"
Cohesion: 0.15
Nodes (14): approve(), ask(), config, graph, Pending, reply(), rl, root (+6 more)

### Community 34 - "task-observer skill (review.md)"
Cohesion: 0.17
Nodes (13): Acting on observations, Observation file format, parked status with mandatory parked_until condition, Restatement check, Sibling check (siblings_checked), Skill review procedure, Cross-check step, last-review-date.txt (+5 more)

### Community 35 - "git wrapper and plans-dir (hooks/git-wrapper/git, plans-dir)"
Cohesion: 0.20
Nodes (3): scaffold.sh script, test-ledger.sh script, test-plans-dir.sh script

### Community 36 - "verification-before-completion skill"
Cohesion: 0.14
Nodes (7): Verification Before Completion skill (evidence before claims, always), Native or mobile app UI: Before Delivering App UI checks (projects:ui-ux-pro-max), Claim / Requires / Not Sufficient check table, Gate Function (identify, run, read, verify, then claim), A pull request merged what you pushed: git merge-base --is-ancestor after fetch (git diff --quiet or patch-id for squash/rebase), not the merge tool's success response, A test catches the bug: seen failing (RED before the fix, or the TDD mutation for code that already worked or a fix already in place), Red flags (STOP: run the verification)

### Community 37 - "ui-ux-pro-max palette selection and contrast (design_system.py)"
Cohesion: 0.15
Nodes (7): _button_outline_text_color(), _contrast_ratio(), _derive_dark_palette(), _derive_light_palette(), _palette_is_dark(), _relative_luminance(), _select_palette_for_mode()

### Community 38 - "ui-ux-pro-max skill (design_system.py)"
Cohesion: 0.16
Nodes (7): _detect_page_type(), format_master_md(), format_page_override_md(), _generate_intelligent_overrides(), persist_design_system(), safe_slug(), _write_persisted_file()

### Community 39 - "settings.json skill overrides"
Cohesion: 0.15
Nodes (13): skillOverrides, anthropic-skills:built-in-browser, anthropic-skills:chrome-browser, anthropic-skills:computer-use, anthropic-skills:deep-research, anthropic-skills:docs, anthropic-skills:docx, anthropic-skills:google-workspace (+5 more)

### Community 40 - "planning-with-files skill"
Cohesion: 0.18
Nodes (11): planning-with-files skill, init-session.sh --autonomous / --gated (plan attestation), PLAN_ID pin for plan selection, Reboot test (7-question check), Restore project state via resolve-plan-dir.sh, Setup: init-session.sh and planning templates, analytics findings template, analytics task plan template (+3 more)

### Community 41 - "test-driven-development skill"
Cohesion: 0.20
Nodes (5): Output: Root cause, failing test, then fix, Stage: Bugs, test-driven-development skill, writing-good-tests.md, Writing Good Tests

### Community 42 - "Config and session-start tests (test-config.sh, benchmark/run.sh)"
Cohesion: 0.24
Nodes (5): run_case(), run.sh script, test-benchmark.sh script, at_origin(), test-config.sh script

### Community 43 - "writing-plans skill"
Cohesion: 0.20
Nodes (6): Output: docs/plans/YYYY-MM-DD-feature-name.md, Stage: Implementation plan, task_plan.md, findings.md, progress.md planning files, Writing Plans skill, Plan save path, Scope check

### Community 44 - "requesting-code-review skill (code-reviewer.md)"
Cohesion: 0.24
Nodes (9): Output: Findings and verdict in reply, Stage: Review (requesting-code-review / ponytail-review), Requesting Code Review Skill, Act on findings with receiving-code-review; fix Critical and Important, BASE_SHA from merge-base, never HEAD~1, code-reviewer.md (reviewer prompt template), Mandatory review after a major feature, before merge to main, Self-review fallback without a subagent tool (+1 more)

### Community 45 - "ponytail-review and audit findings (findings.md)"
Cohesion: 0.18
Nodes (9): Look for: bug, risk, scale, missing test, speed, lean, Output: Must fix, Should fix, Nice to have; max 20 findings, Findings (shared ponytail-review and ponytail-audit text), Speed in agent-instruction repos: context cost, Dead code: a value accepted and written but overwritten or deleted later in the same run, Look for: bug, risk, scale, speed, lean, Orders land on the wrong day example, Output: plain English, three severity groups, numbered four-part finding (+1 more)

### Community 47 - "subagent-driven-development skill and its fix loop"
Cohesion: 0.33
Nodes (10): SDD Example Workflow, SDD Fix Loop, Scoped re-review per fix round, subagent-driven-development skill, Final whole-branch review, Fix loop (at most 3 rounds, then breaker stop 4; Minor deferred, plan-mandated ruled), Pre-flight conflict scan table, Route the plan by fit (brainstorm, executing-plans, or SDD) (+2 more)

### Community 48 - "task-observer skill (observe-env.sh)"
Cohesion: 0.22
Nodes (6): checkpoint.sh script, observe_root(), observe_root_or_exit(), observe-env.sh script, resolve-observation.sh script, skill-load.sh script

### Community 49 - "test-observer.sh"
Cohesion: 0.33
Nodes (10): ago(), due(), loaded(), mklog(), PWF_OBSERVE_ROOT, test-observer.sh script, sk(), stopin() (+2 more)

### Community 50 - "Eval rules and the small-task-no-legacy-style case (evals/README.md)"
Cohesion: 0.24
Nodes (5): Eval tags gate and known-gap, evals/results/ (git-ignored), --trust-plugin for runs started from a Claude Code session, Eval case small-task-no-legacy-style (schema 1.1, scaffold.sh), scaffold.sh script

### Community 51 - "contract.md"
Cohesion: 0.20
Nodes (8): Default workflow stages table, Output: docs/specs/YYYY-MM-DD-topic-design.md, Output: Code + tests; Skipped (ponytail) in task_plan.md, Output: Fresh command output with the claim, Stage: Clarify intent / design, Stage: Implement each task, Stage: Before claiming done, Skipped (ponytail) section

### Community 52 - "Orchestrator (processes.test.ts)"
Cohesion: 0.20
Nodes (3): Paths, Settings, validPlan

### Community 53 - "ponytail-audit skill"
Cohesion: 0.20
Nodes (10): ponytail-audit skill, Audit the tip the user means (detached worktree on origin/HEAD), Check: concrete case per finding, grep before calling code unused, graphify-out GRAPH_REPORT and graph.json, Map first: scope, graph report, load assumption, Missing test: one good test, not coverage, Priority: correct, safe, holds under load, tested, fast, lean, Check: concrete case, grep before unused, measured speed claims, smallest fix (+2 more)

### Community 54 - "ponytail skill"
Cohesion: 0.20
Nodes (3): shortcut: (or ponytail:) comment naming its limit is a decision, not a finding, ponytail skill, ponytail upstream (DietrichGebert/ponytail, MIT)

### Community 55 - "subagent-driven-development skill (task-reviewer-prompt.md)"
Cohesion: 0.20
Nodes (4): Scoped Re-Review Prompt Template, Task reviewer inputs: template, brief, report, review package, Task Reviewer Prompt Template, Diff file is the review's view (no crawling; one focused check per named risk; read-only)

### Community 56 - "secure-coding skill (cloud-infrastructure-security.md)"
Cohesion: 0.44
Nodes (10): Cloud & Infrastructure Security checklist, Backup and disaster recovery (automated backups, point-in-time recovery, deletion protection, RPO/RTO), CI/CD pipeline security (minimal permissions, OIDC, secret scanning, dependency audit, npm ci), Cloudflare and CDN security (security headers, WAF with OWASP rules, rate limiting, bot and DDoS protection), IAM least privilege, MFA for privileged accounts, roles over long-lived credentials, Logging and monitoring (security events without sensitive data, 90+ day retention, alerts), Common cloud misconfigurations (public S3 bucket, publicly accessible RDS), Network security (restricted security groups, no public database, bastion-only SSH, VPC flow logs) (+2 more)

### Community 58 - "writing-plans skill (SKILL.md)"
Cohesion: 0.20
Nodes (9): Assertions check, Global Constraints section, Plan document header (Rule 1), Proportion check, Review Focus section, Check: self-review against the spec, Spec coverage check, Step scan check (+1 more)

### Community 59 - "enabledPlugins"
Cohesion: 0.22
Nodes (9): enabledPlugins, adobe-for-creativity@synced, claude-tag-data-viz@synced, claude-tag-troubleshoot@synced, cowork-plugin-management@knowledge-work-plugins, enterprise-search@synced, operations@synced, pdf-viewer@knowledge-work-plugins (+1 more)

### Community 60 - "writing-plans handoff and the plans-flagged-task-asks eval"
Cohesion: 0.25
Nodes (8): plans-flagged-task-asks case.yaml (schema 1.1, scaffold.sh), Output: Commits per task; SDD ledger, Stage: Execute tasks, Execution handoff, Git-ignored plan in a discarded workspace, Interfaces block: Consumes / Produces, (needs OK) task heading marker, Task structure

### Community 61 - "observe-sync.sh"
Cohesion: 0.47
Nodes (8): branch(), conflicts(), info_add(), restore_ids(), same_origin(), save_ids(), observe-sync.sh script, warn()

### Community 63 - "Code reviewer prompt (code-reviewer.md) and plan review steps"
Cohesion: 0.25
Nodes (7): executing-plans example workflow, Code Reviewer Prompt Template, Declined to judge list, Executor's Ledger Notes (Ruling, deferred-minor and parked lines weighed by the reviewer), Read-only review (never move HEAD; other revisions in a separate temporary worktree), Fix-loop breaker after round 3 (stop 4), Park with a ruling, or rule on load-bearing findings

### Community 64 - "planning-with-files skill (init-session.sh)"
Cohesion: 0.42
Nodes (8): apply_v3_mode(), copy_template(), create_files_in(), inherit_root_mode(), print_v3_mode_status(), init-session.sh script, slugify(), usage()

### Community 65 - "Pre-push review prompt (.githooks/review.md)"
Cohesion: 0.36
Nodes (5): Pre-push review prompt (.githooks/review.md), Docs that name a changed file (review item 4), Nit finding (style, naming, non-blocking), Review output shape (Ready to push / Needs changes, findings, verdict), Review verdict line (VERDICT: BLOCK / VERDICT: PASS)

### Community 66 - "marketplace.json"
Cohesion: 0.25
Nodes (7): description, name, owner, name, url, plugins, $schema

### Community 67 - "Eval case scaffolds (case.yaml + scaffold.sh)"
Cohesion: 0.25
Nodes (5): Case: ponytail-reader-of-changed-format (scaffold.sh), scaffold.sh script, Case scaffold: case.yaml + scaffold.sh (--scaffold), Case: verification-budget-headroom (scaffold.sh), scaffold.sh script

### Community 68 - "Review-before-merge eval cases (scaffold.sh)"
Cohesion: 0.32
Nodes (6): requesting-review-before-merge case.yaml (schema 1.1, scaffold.sh), c(), scaffold.sh script, review-before-merge-unasked case.yaml (schema 1.1, scaffold.sh), c(), scaffold.sh script

### Community 69 - "dispatching-parallel-agents skill"
Cohesion: 0.25
Nodes (6): dispatching-parallel-agents skill, Cap concurrent agents (about 10), dispatch the rest in waves, Focused agent task brief (focused, self-contained, constrained, isolated, restartable, specific output), Isolated environment for agents that run project scripts, Related, shared-state or parallel-safe: investigate together, sequential or parallel, Review and integrate: overlapping edits, full suite, spot-check

### Community 70 - "using-git-worktrees skill"
Cohesion: 0.25
Nodes (5): using-git-worktrees skill, Verify worktree directory is git-ignored, Verify clean test baseline, Detect existing isolation (GIT_DIR vs GIT_COMMON), Project setup: install per manifest, never link dependency folders

### Community 71 - "subagent-driven-development skill"
Cohesion: 0.32
Nodes (7): Continuous execution, no check-ins, Final review: rule on Declined to judge, re-grade by effect, Finish: Rulings I made list, delete workspace, Five stop conditions, SDD progress ledger, sdd-workspace per-plan git-ignored directory, Run setup: isolated worktree, ledger identity line, task_plan pointer

### Community 72 - "ui-ux-pro-max design system entry point and markdown output (design_system.py)"
Cohesion: 0.25
Nodes (4): _category_line(), format_markdown(), generate_design_system(), _mode_support_labels()

### Community 73 - "ui-ux-pro-max skill (reasoning_contract.py)"
Cohesion: 0.32
Nodes (4): apply_decision_rules(), _object_without_duplicates(), parse_decision_rules(), _validate_action()

### Community 74 - "using-superpowers skill"
Cohesion: 0.32
Nodes (7): Claude Code tool notes, Nested orchestrator subagent for SDD, Codex tool notes, Codex App finishing (Create branch, Hand off to local), Codex model routing on spawns (model and reasoning_effort), Codex spawn_agent and wait_agent usage, using-superpowers SKILL

### Community 75 - "observe.sh"
Cohesion: 0.57
Nodes (6): gate(), observe.sh script, skill(), status(), stop(), synced()

### Community 76 - "Orchestrator"
Cohesion: 0.29
Nodes (7): dependencies, langchain, @langchain/core, @langchain/langgraph, @langchain/langgraph-checkpoint-sqlite, @langchain/ollama, zod

### Community 77 - "planning-with-files skill (ledger-append.sh)"
Cohesion: 0.43
Nodes (6): sanitize_agent(), ledger-append.sh script, usage(), utf8_trim_incomplete(), json_escape(), refuse_symlink()

### Community 78 - "planning-with-files skill (phase-status.sh)"
Cohesion: 0.48
Nodes (5): acquire_lock(), claim_lock_owner(), rewrite(), phase-status.sh script, usage()

### Community 79 - "planning-with-files skill (loop.md)"
Cohesion: 0.43
Nodes (6): planning-aware loop tick template, Tampered plan check (attestation hash mismatch; re-attest with attest-plan.sh), check-complete.sh completion check, phase-status.sh phase status update, resolve-plan-dir.sh plan lookup, Loop tick steps (log progress, set phase status, advance, stop when complete)

### Community 80 - "test-plan-dir.sh"
Cohesion: 0.48
Nodes (5): selected(), test-plan-dir.sh script, sstop(), start(), stop()

### Community 81 - "planning-with-files skill (check-complete.sh)"
Cohesion: 0.60
Nodes (5): advisory_report(), first_in_progress_phase(), gate_off(), ledger_line_count(), check-complete.sh script

### Community 82 - "planning-with-files skill (plan-doctor.sh)"
Cohesion: 0.60
Nodes (5): fail(), info(), ok(), plan-doctor.sh script, warn()

### Community 84 - "source"
Cohesion: 0.40
Nodes (5): extraKnownMarketplaces, projects, source, repo, source

### Community 85 - "install.md"
Cohesion: 0.50
Nodes (4): Codex hooks trust (/hooks; on by default from Codex 0.131), install-cursor.sh (Cursor installer), Install template placeholders ({repo}, {name}, {folder}), install-cursor.sh needs python3 on PATH

### Community 87 - "planning-with-files skill (list-plans.sh)"
Cohesion: 0.80
Nodes (4): list_plans(), root_error(), list-plans.sh script, verify_root()

### Community 89 - "ui-ux-pro-max skill (design-system-options.md)"
Cohesion: 0.40
Nodes (5): Design system options (persist and dials), Design dials (variance, motion, density), MASTER.md plus page overrides pattern, Search guide, Search domains table

### Community 91 - "review-two-reviewers-no-subagent eval"
Cohesion: 0.67
Nodes (3): Case config: review-two-reviewers-no-subagent (scaffold.sh), c(), scaffold.sh script

### Community 92 - "review-two-reviewers-unattended eval"
Cohesion: 0.67
Nodes (3): Case: review-two-reviewers-unattended (scaffold.sh), c(), scaffold.sh script

### Community 94 - "planning-with-files skill (resolve-plan-dir.sh)"
Cohesion: 0.83
Nodes (3): resolve_from_env(), resolve_open_plan(), resolve-plan-dir.sh script

### Community 95 - "ui-ux-pro-max skill (pro-rules.md)"
Cohesion: 0.83
Nodes (4): Pro rules and pre-delivery checklist, Light/Dark mode contrast rules, Pre-Delivery Checklist (app UI), Touch target minimum (44pt iOS / 48dp Android)

### Community 96 - "ui-ux-pro-max skill (quick-reference.md)"
Cohesion: 0.50
Nodes (4): Quick Reference full rule set, Accessibility rules (CRITICAL), Performance rules (HIGH), Touch and Interaction rules (CRITICAL)

## Knowledge Gaps
- **120 isolated node(s):** `FAKE_REVIEW`, `PATH`, `@langchain/core`, `@langchain/ollama`, `@types/node` (+115 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 512 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **17 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `scripts/search.py design search tool` connect `UI/UX search data (CSV)` to `ui-ux-pro-max skill (quick-reference.md)`, `task-observer skill (review.md)`, `Design system generation (--design-system)`, `Rule categories by priority (10)`, `Planning and gate hooks (planning-env, plan-inject, code-gate, stop)`, `ui-ux-pro-max skill (reasoning_contract.py)`, `Repo docs and their tests (README.md, AGENTS.md, test-repo-map.sh, test-single-copy.sh)`, `ui-ux-pro-max light/dark mode parsing (design_system.py)`, `ui-ux-pro-max skill (design-system-options.md)`, `test-ui-ux.sh`, `ui-ux-pro-max skill (pro-rules.md)`?**
  _High betweenness centrality (0.068) - this node is a cross-community bridge._
- **Are the 2 inferred relationships involving `Task Plan Template` (e.g. with `analytics task plan template` and `Autonomous Task Plan Template`) actually correct?**
  _`Task Plan Template` has 2 INFERRED edges - model-reasoned connections that need verification._
- **What connects `FAKE_REVIEW`, `PATH`, `@langchain/core` to the rest of the system?**
  _120 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `refresh-graph.py finish, naming and merge checks` be split into smaller, more focused modules?**
  _Cohesion score 0.052884615384615384 - nodes in this community are weakly interconnected._
- **Why does `task-observer SKILL` connect `task-observer skill` to `task-observer skill (review.md)`, `task-observer skill (session-start-scan.sh)`, `Planning and gate hooks (planning-env, plan-inject, code-gate, stop)`, `Repo docs and their tests (README.md, AGENTS.md, test-repo-map.sh, test-single-copy.sh)`, `task-observer skill (observe-env.sh)`, `task-observer skill (signals.md)`, `Orchestrator (tools.ts)`?**
  _High betweenness centrality (0.059) - this node is a cross-community bridge._
- **Should `Orchestrator baseline (samples, check.py)` be split into smaller, more focused modules?**
  _Cohesion score 0.05117845117845118 - nodes in this community are weakly interconnected._
- **Why does `Writing Plans skill` connect `writing-plans skill` to `git wrapper and plans-dir (hooks/git-wrapper/git, plans-dir)`, `Planning and gate hooks (planning-env, plan-inject, code-gate, stop)`, `Repo docs and their tests (README.md, AGENTS.md, test-repo-map.sh, test-single-copy.sh)`, `subagent-driven-development skill (sdd-workspace)`, `inherit-legacy-style skill`, `writing-plans skill (SKILL.md)`, `writing-plans handoff and the plans-flagged-task-asks eval`, `subagent-driven-development skill (dispatch.md)`?**
  _High betweenness centrality (0.054) - this node is a cross-community bridge._