# Graph Report - Projects  (2026-12-11)

## Corpus Check
- cluster-only mode — file stats not available

## Summary
- 1455 nodes · 2779 edges · 119 communities (102 shown, 17 thin omitted)
- Extraction: 95% EXTRACTED · 5% INFERRED · 0% AMBIGUOUS · INFERRED: 141 edges (avg confidence: 0.81)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `217ba8bf`
- Check it: `python3 scripts/refresh-graph.py status`; refresh it: `python3 scripts/refresh-graph.py prepare` (README.md, section Using it with graphify). `graphify update .` marks changed docs current without re-reading them.

## Community Hubs (Navigation)
- Orchestrator baseline (samples, check.py)
- Gate hooks, Kilo config and Cursor installer (code-gate, review-gate, install-cursor.sh)
- secure-coding skill
- task-observer skill
- UI/UX search data (CSV)
- ui-ux-pro-max skill
- refresh-graph.py finish, naming and merge checks
- Orchestrator config and graph tests
- lib.bash
- systematic-debugging skill
- docs/settings.md and finishing-a-development-branch skill
- repo-map.py
- git wrapper and plan task scripts (task-start, task-done, review-package, sdd-workspace)
- Orchestrator Graph and Types
- sync-config.py
- planning-with-files skill (plan-paths.sh)
- ui-ux-pro-max design system generator (DesignSystemGenerator)
- Planning and gate hooks (planning-env, plan-inject, code-gate, stop)
- Orchestrator (package.json, processes test)
- brainstorming skill
- writing-plans skill
- Orchestrator TypeScript Config
- json.sh hook helpers
- ui-ux-pro-max query mode parsing (dark, light, app shell)
- Orchestrator Workers and Tools
- docs/README.md and historical specs
- ui-ux-pro-max terminal box output (format_ascii_box, display width)
- Git hooks and test runner (pre-commit, pre-push, run-tests.sh)
- Session-start and verify-gate hooks (superpowers-session-start.sh)
- test-observer.sh
- verification-before-completion skill
- test-ui-ux.sh (tests)
- ui-ux-pro-max skill (core.py)
- Orchestrator (cli.ts)
- Orchestrator (tools.ts)
- refresh-graph.py
- inherit-legacy-style skill (and writing-plans file map)
- ui-ux-pro-max palette selection and contrast (_select_palette_for_mode)
- ui-ux-pro-max persisted MASTER.md and page overrides (persist_design_system)
- settings.json skill overrides
- Orchestrator (run.sh)
- executing-plans skill
- planning-with-files skill
- subagent-driven-development skill (dispatch.md)
- task-observer skill (review.md)
- Case scaffold: case.yaml + scaffold.sh (--scaffold)
- contract.md
- test-drift.sh, test-pre-push and test-orchestrator
- test-driven-development skill
- requesting-code-review skill (code-reviewer.md)
- refresh-graph.py (scripts)
- Code reviewer prompt (code-reviewer.md) and plan review steps
- ponytail-review skill
- receiving-code-review skill and the TDD cycle
- subagent-driven-development skill and its fix loop
- test-verify-gate.sh
- Orchestrator (processes.test.ts)
- ponytail skill
- subagent-driven-development skill (task-reviewer-prompt.md)
- terse skill
- enabledPlugins
- observe-sync.sh
- benchmark-optimization-loop skill
- planning-with-files skill (init-session.sh)
- task-observer skill (session-start-scan.sh)
- review.md
- marketplace.json
- Eval run and grader rules (evals/README.md)
- dispatching-parallel-agents skill
- ponytail-audit skill
- using-git-worktrees skill
- subagent-driven-development skill
- ui-ux-pro-max markdown output (generate_design_system, format_markdown)
- ui-ux-pro-max skill (reasoning_contract.py)
- using-superpowers skill
- test-code-gate.sh
- Claude Code settings (.claude/settings.json)
- observe.sh
- Orchestrator
- refresh-graph.py status and .graphifyignore
- planning-with-files skill (ledger-append.sh)
- planning-with-files skill (phase-status.sh)
- planning-with-files skill (loop.md)
- task-observer skill (observe-env.sh)
- test-git-wrapper.sh
- test-observe-sync.sh
- test-plan-dir.sh
- plans-flagged-task-asks eval case
- Plan file paths (writing-plans, planning-with-files, contract)
- planning-with-files skill (check-complete.sh)
- planning-with-files skill (plan-doctor.sh)
- ponytail-debt skill
- source
- install.md
- planning-with-files skill (list-plans.sh)
- task-observer skill (signals.md)
- ui-ux-pro-max skill (search.py)
- ui-ux-pro-max skill (design-system-options.md)
- ui-ux-pro-max stack row filter (core.py)
- 2026-10-16-caveman-integration-design.md
- 2026-10-15-langgraph-orchestrator-design.md
- review-two-reviewers-unattended eval
- Code graph lookups (graphify affected)
- planning-with-files skill (resolve-plan-dir.sh)
- ui-ux-pro-max skill (pro-rules.md)
- ui-ux-pro-max skill (quick-reference.md)
- ui-ux-pro-max row identities (core.py)
- ui-ux-pro-max skill (SKILL.md)
- test-review-gate.sh
- Eval docs (evals/README.md)
- legacy-style-onboarding eval
- requesting-review-before-merge eval
- review-before-merge-unasked eval
- review-two-reviewers-no-subagent eval
- sdd-dispatch-per-task eval
- small-task-no-legacy-style eval
- tdd-tests-for-working-code eval
- verification-gate-unmodified eval
- ui-ux-pro-max identity lookup (design_system.py)

## God Nodes (most connected - your core abstractions)
1. `scripts/search.py design search tool` - 51 edges
2. `task-observer SKILL` - 43 edges
3. `Writing Plans skill` - 32 edges
4. `Task Plan Template` - 28 edges
5. `planning-with-files skill` - 23 edges
6. `finish()` - 22 edges
7. `buildGraph()` - 21 edges
8. `Orchestrator baseline README` - 20 edges
9. `subagent-driven-development skill` - 19 edges
10. `docs/README.md (specs/plans index, historical specs, settings link)` - 18 edges

## Surprising Connections (you probably didn't know these)
- `Code graph (optional) rule` --semantically_similar_to--> `graphify affected lookup plus grep for each changed symbol`  [INFERRED] [semantically similar]
  hooks/contract.md → skills/writing-plans/SKILL.md
- `Output: Observation log files` --shares_data_with--> `Observation log (PWF_OBSERVE_ROOT)`  [INFERRED]
  hooks/contract.md → skills/task-observer/SKILL.md
- `requesting-review-before-merge case.yaml (schema 1.1, scaffold.sh)` --references--> `Requesting Code Review Skill`  [INFERRED]
  evals/requesting-review-before-merge/case.yaml → skills/requesting-code-review/SKILL.md
- `Output: Root cause, failing test, then fix` --conceptually_related_to--> `TDD Iron Law: no production code without failing test`  [INFERRED]
  hooks/contract.md → skills/test-driven-development/SKILL.md
- `PWF_GATE_CAP / completion gate` --conceptually_related_to--> `Step 1: full suite green on the tree being integrated`  [INFERRED]
  docs/settings.md → skills/finishing-a-development-branch/SKILL.md

## Import Cycles
- None detected.

## Hyperedges (group relationships)
- **Persisted design system flow (generation, MASTER overrides, dials)** — skills_ui_ux_pro_max_skill_design_system_generation, skills_ui_ux_pro_max_references_design_system_options_master_overrides, skills_ui_ux_pro_max_references_design_system_options_design_dials [EXTRACTED 0.95]
- **Central config generation and drift checks** — config_config_json, scripts_sync_config, tests_test_config, tests_test_drift [EXTRACTED 1.00]
- **Skills that carry the default workflow stages** — hooks_contract_default_workflow, skills_writing_plans_skill, skills_planning_with_files_skill, skills_test_driven_development_skill, skills_requesting_code_review_skill, skills_task_observer_skill [EXTRACTED 1.00]
- **Executing-plans per-task loop** — skills_executing_plans_skill_task_start, skills_executing_plans_skill_expected_outcomes, skills_executing_plans_skill_completion_contract, skills_executing_plans_skill_task_done [EXTRACTED 1.00]
- **Finishing a branch flow** — skills_finishing_a_development_branch_skill_verify_tests, skills_finishing_a_development_branch_skill_detect_environment, skills_finishing_a_development_branch_skill_base_branch, skills_finishing_a_development_branch_skill_integration_menu, skills_finishing_a_development_branch_skill_execute_choice, skills_finishing_a_development_branch_skill_worktree_cleanup [EXTRACTED 1.00]
- **Fix-loop escalation: scoped re-review, breaker, ruling** — skills_subagent_driven_development_references_fix_loop_scoped_re_review, skills_subagent_driven_development_references_fix_loop_breaker, skills_subagent_driven_development_references_fix_loop_park_ruling [EXTRACTED 1.00]
- **ponytail-review and ponytail-audit share one findings text** — skills_ponytail_review_skill, skills_ponytail_audit_skill, skills_ponytail_review_references_findings [EXTRACTED 1.00]
- **Plan run lifecycle (setup, execution, final review, finish)** — skills_subagent_driven_development_references_run_ledger_setup, skills_subagent_driven_development_references_run_ledger_continuous_execution, skills_subagent_driven_development_references_run_ledger_final_review, skills_subagent_driven_development_references_run_ledger_finish [EXTRACTED 1.00]
- **SDD per-task flow** — skills_subagent_driven_development_skill_task_loop, skills_subagent_driven_development_skill_task_review, skills_subagent_driven_development_skill_fix_loop, skills_subagent_driven_development_skill_final_review [EXTRACTED 1.00]
- **Secure coding rules 1-9, each with FAIL and PASS patterns in references/patterns.md** — skills_secure_coding_skill_secrets_rule, skills_secure_coding_skill_input_validation_rule, skills_secure_coding_skill_sql_injection_rule, skills_secure_coding_skill_auth_rule, skills_secure_coding_skill_xss_csp_rule, skills_secure_coding_skill_csrf_rule, skills_secure_coding_skill_rate_limiting_rule, skills_secure_coding_skill_sensitive_data_rule, skills_secure_coding_skill_dependencies_rule [EXTRACTED 1.00]
- **Four phases of systematic debugging** — skills_systematic_debugging_skill_phase1, skills_systematic_debugging_skill_phase2, skills_systematic_debugging_skill_phase3, skills_systematic_debugging_skill_phase4 [EXTRACTED 1.00]
- **Supporting technique files** — skills_systematic_debugging_skill_root_cause_tracing, skills_systematic_debugging_skill_defense_in_depth, skills_systematic_debugging_skill_condition_based_waiting, skills_systematic_debugging_skill_multi_component_example [EXTRACTED 1.00]
- **Acting gate: skills change only through a review or a named request** — skills_task_observer_skill_act_only_rule, skills_task_observer_skill_log_and_defer, skills_task_observer_skill_review_ref, skills_task_observer_skill_acting_ref, skills_task_observer_skill_resolve_observation [EXTRACTED 1.00]
- **Observation log script toolkit (all source observe-env.sh, all read PWF_OBSERVE_ROOT)** — skills_task_observer_skill_observe_env, skills_task_observer_skill_session_start_scan, skills_task_observer_skill_new_observation, skills_task_observer_skill_skill_load_script, skills_task_observer_skill_resolve_observation, skills_task_observer_skill_checkpoints, skills_task_observer_skill_observation_log [EXTRACTED 1.00]
- **Task-observer log location and sync settings** — docs_settings_pwf_observe_root, docs_settings_pwf_observe_remote, docs_settings_pwf_observe_clone, docs_settings_pwf_review_days [EXTRACTED 1.00]
- **Checks before writing an observation** — skills_task_observer_references_file_format_restatement_check, skills_task_observer_references_file_format_sibling_check, skills_task_observer_references_file_format [EXTRACTED 1.00]
- **TDD Red-Green-Refactor steps** — skills_test_driven_development_skill_red, skills_test_driven_development_skill_verify_red, skills_test_driven_development_skill_green_minimal, skills_test_driven_development_skill_verify_green, skills_test_driven_development_skill_refactor [EXTRACTED 1.00]
- **Worktree setup flow** — skills_using_git_worktrees_skill_detect_isolation, skills_using_git_worktrees_skill_project_setup, skills_using_git_worktrees_skill_clean_baseline [EXTRACTED 1.00]
- **Receiving review feedback flow** — skills_receiving_code_review_skill_clarify_first, skills_receiving_code_review_skill_response_pattern, skills_receiving_code_review_skill_pushback [INFERRED 0.75]
- **Review procedure core steps** — skills_task_observer_references_review_open_set, skills_task_observer_references_review_cross_check, skills_task_observer_references_review_re_list_then_mark, skills_task_observer_references_review_review_record [INFERRED 0.75]
- **Benchmark optimization workflow** — skills_benchmark_optimization_loop_skill_preconditions_rule, skills_benchmark_optimization_loop_skill_measured_loop, skills_benchmark_optimization_loop_skill_promotion_check [INFERRED 0.85]
- **Baseline evaluation method (medians, keep rule, hidden checks)** — orchestrator_baseline_readme_three_runs_per_sample, orchestrator_baseline_readme_keep_rule, orchestrator_baseline_readme_hidden_check, orchestrator_baseline_readme_baseline_measurement [INFERRED 0.85]
- **Plan selection and injection settings** — docs_settings_planning_disabled, docs_settings_plan_id, docs_settings_pwf_plan_root, docs_settings_pwf_inject, docs_settings_pwf_remind_minutes [INFERRED 0.85]
- **Task plan template variants** — skills_planning_with_files_templates_task_plan, skills_planning_with_files_templates_task_plan_autonomous, skills_planning_with_files_templates_analytics_task_plan [INFERRED 0.85]
- **shortcut: marker lifecycle (write, spare in review, collect in ledger)** — skills_ponytail_skill_shortcut_comment, skills_ponytail_review_references_findings_shortcut_comment, skills_ponytail_debt_skill_scan, skills_ponytail_debt_skill_debt_ledger, skills_ponytail_debt_skill_no_trigger [INFERRED 0.85]
- **Observations carried in a reply or report instead of the log** — skills_task_observer_skill_without_shell, skills_task_observer_skill_report_back_mode, skills_task_observer_skill_subagents_write_nothing [INFERRED 0.85]
- **plans-documented-test-command eval case and its graders** — evals_plans_documented_test_command_case [INFERRED 0.95]

## Communities (119 total, 17 thin omitted)

### Community 0 - "Orchestrator baseline (samples, check.py)"
Cohesion: 0.05
Nodes (34): plans-documented-test-command eval case, scaffold.sh script, run(), unit(), Orchestrator baseline README, Orchestrator baseline measurement (cost and correctness on three fixed samples), Steps start claude with disableAllHooks, Hidden check (check.py cases the model never saw) (+26 more)

### Community 1 - "Gate hooks, Kilo config and Cursor installer (code-gate, review-gate, install-cursor.sh)"
Cohesion: 0.11
Nodes (15): code-gate.sh script, hooks/contract.md workflow contract, review-gate.sh script, default_agent, instructions, $schema, snapshot, MSYS (+7 more)

### Community 2 - "secure-coding skill"
Cohesion: 0.09
Nodes (37): Cloud & Infrastructure Security checklist, Backup and disaster recovery (automated backups, point-in-time recovery, deletion protection, RPO/RTO), CI/CD pipeline security (minimal permissions, OIDC, secret scanning, dependency audit, npm ci), Cloudflare and CDN security (security headers, WAF with OWASP rules, rate limiting, bot and DDoS protection), IAM least privilege, MFA for privileged accounts, roles over long-lived credentials, Logging and monitoring (security events without sensitive data, 90+ day retention, alerts), Common cloud misconfigurations (public S3 bucket, publicly accessible RDS), Network security (restricted security groups, no public database, bastion-only SSH, VPC flow logs) (+29 more)

### Community 3 - "task-observer skill"
Cohesion: 0.12
Nodes (17): Output: Observation log files, Stage: Any multi-step task, task-observer SKILL, references/acting.md (partly applied entries, where changes go), references/file-format.md (observation format and before-writing checks), findings.md holds task facts; the observation log holds how a skill worked, new-observation.sh only way to create an observation, Observation log (PWF_OBSERVE_ROOT) (+9 more)

### Community 4 - "UI/UX search data (CSV)"
Cohesion: 0.11
Nodes (3): ui-ux-pro-max upstream (Next Level Builder), Query contract: one intent, 2-5 terms, retry once, never persist unverified output, scripts/search.py design search tool

### Community 5 - "ui-ux-pro-max skill"
Cohesion: 0.08
Nodes (20): _contains_phrase(), detect_domain(), _domain_keywords(), _exact_stack_identifier(), _legacy_successor_guidance(), _load_csv(), _load_product_keywords(), _load_rows_or_empty() (+12 more)

### Community 6 - "refresh-graph.py finish, naming and merge checks"
Cohesion: 0.10
Nodes (18): clean(), dangling(), extraction_prompt(), finish(), lost_links(), lost_words(), main(), missing_nodes() (+10 more)

### Community 7 - "Orchestrator config and graph tests"
Cohesion: 0.09
Nodes (19): cfg, parsePaths(), parsePlugin(), parseSettings(), Plugin, repo, Settings, skillNames() (+11 more)

### Community 8 - "lib.bash"
Cohesion: 0.09
Nodes (19): lib.bash script, default_of(), defaults(), exits(), fail(), finish_plan(), get(), GIT_AUTHOR_EMAIL (+11 more)

### Community 9 - "systematic-debugging skill"
Cohesion: 0.10
Nodes (18): Condition-Based Waiting, waitFor polling function, Defense-in-Depth Validation, Empty projectDir git init bug example, Multi-Component Instrumentation Example, Root Cause Tracing, find-polluter.sh script, systematic-debugging skill (+10 more)

### Community 10 - "docs/settings.md and finishing-a-development-branch skill"
Cohesion: 0.10
Nodes (14): Settings (environment variables), PLAN_ID, PLANNING_DISABLED, PWF_GATE_CAP / completion gate, PWF_INJECT / PWF_INJECT_BYTES, PWF_OBSERVE_CLONE, PWF_OBSERVE_REMOTE, PWF_OBSERVE_ROOT (+6 more)

### Community 11 - "repo-map.py"
Cohesion: 0.13
Nodes (14): data(), files(), frontmatter(), git(), graph_nodes(), header(), integrity(), main() (+6 more)

### Community 12 - "git wrapper and plan task scripts (task-start, task-done, review-package, sdd-workspace)"
Cohesion: 0.14
Nodes (3): test-ledger.sh script, test-plans-dir.sh script, test-sdd.sh script

### Community 13 - "Orchestrator Graph and Types"
Cohesion: 0.15
Nodes (15): allChecks(), Answer, buildGraph(), Deps, need(), Observation, Plan, planned() (+7 more)

### Community 14 - "sync-config.py"
Cohesion: 0.15
Nodes (13): as_json(), bump(), hooks_json(), lines(), load(), main(), paths(), pin() (+5 more)

### Community 15 - "planning-with-files skill (plan-paths.sh)"
Cohesion: 0.16
Nodes (16): resolve_from_slug_cwd(), resolve_plan_file(), attest-plan.sh script, usage_error(), attestation_path(), canonicalize(), is_windowsapps_path(), is_within_root() (+8 more)

### Community 16 - "ui-ux-pro-max design system generator (DesignSystemGenerator)"
Cohesion: 0.13
Nodes (5): DesignSystemGenerator, _filter_anti_patterns_for_mode(), _pattern_is_landing(), _resolve_dial(), _style_is_blur_heavy()

### Community 17 - "Planning and gate hooks (planning-env, plan-inject, code-gate, stop)"
Cohesion: 0.19
Nodes (9): plan-inject.sh script, planning-env.sh script, post-tool-use.sh script, stop.sh script, plan-summary.sh script, progress template, Task Plan Template, test-cursor-hooks.sh script (+1 more)

### Community 18 - "Orchestrator (package.json, processes test)"
Cohesion: 0.10
Nodes (19): devDependencies, @types/node, typescript, vitest, engines, node, name, private (+11 more)

### Community 19 - "brainstorming skill"
Cohesion: 0.11
Nodes (17): Builder check prompt, brainstorming skill, Builder check by fresh subagent, builder-check-prompt.md, Conversation: one question per message, get them describing, First message: skip offer plus one open question, First: what do you actually know, graphify-out/GRAPH_REPORT.md (read before recon) (+9 more)

### Community 20 - "writing-plans skill"
Cohesion: 0.10
Nodes (17): Writing Plans skill, Containment check for text a rule keeps verbatim (git diff -U0 ... grep -vxF prints nothing), Verification step uses the project's documented test command, never an undeclared runner, Global Constraints section, High-risk change map: consumers and providers, deployment order, side-by-side window, each step's rollback or that it cannot be undone, Git-ignored plan in a discarded workspace (offer it in full in the reply; commit with git add -f only second), A test that must pass on today's code names the one-line break that must make it fail, Plan document header (Rule 1) (+9 more)

### Community 21 - "Orchestrator TypeScript Config"
Cohesion: 0.11
Nodes (18): compilerOptions, allowImportingTsExtensions, erasableSyntaxOnly, exactOptionalPropertyTypes, module, noEmit, noFallthroughCasesInSwitch, noImplicitOverride (+10 more)

### Community 22 - "json.sh hook helpers"
Cohesion: 0.15
Nodes (11): deny_tool(), gate_asked(), gate_deny(), hook_context(), hook_files(), hooks_state(), input_sid(), input_transcript() (+3 more)

### Community 23 - "ui-ux-pro-max query mode parsing (dark, light, app shell)"
Cohesion: 0.16
Nodes (10): _is_negated(), _is_negated_dark(), _light_mode_search_query(), _matches_phrase(), _query_wants_app_shell(), _query_wants_dark(), _resolve_color_mode(), _strip_negated_dark() (+2 more)

### Community 24 - "Orchestrator Workers and Tools"
Cohesion: 0.21
Nodes (15): Ask, AskOnce, Brainstorm, claudeCode(), claudeCodeArgs(), claudeCodeEnv(), facts(), langchain() (+7 more)

### Community 25 - "docs/README.md and historical specs"
Cohesion: 0.14
Nodes (13): docs/README.md (specs/plans index, historical specs, settings link), Current rules live in AGENTS.md, hooks/contract.md and skills, Historical specs (dated design records; not living docs), docs/plans/ (implementation plans, git-ignored), settings.md (generated from config/config.json), docs/specs/ (dated design specs, committed), Central config design spec, Skill format standard design spec (+5 more)

### Community 26 - "ui-ux-pro-max terminal box output (format_ascii_box, display width)"
Cohesion: 0.18
Nodes (9): ansi_ljust(), _char_display_width(), display_width(), format_ascii_box(), add_wrapped(), wrap_text(), hex_to_ansi(), section_header() (+1 more)

### Community 27 - "Git hooks and test runner (pre-commit, pre-push, run-tests.sh)"
Cohesion: 0.17
Nodes (7): scaffold.sh script, run-tests.sh script, ran(), run(), test-pre-commit.sh script, STALE, STOPS

### Community 28 - "Session-start and verify-gate hooks (superpowers-session-start.sh)"
Cohesion: 0.20
Nodes (12): hooks_record(), reply(), reset_asks(), superpowers-session-start.sh script, sync_start(), api_commit(), hooks_hold(), LC_ALL (+4 more)

### Community 29 - "test-observer.sh"
Cohesion: 0.22
Nodes (12): checkpoint.sh script, skill-load.sh script, ago(), due(), loaded(), mklog(), PWF_OBSERVE_ROOT, test-observer.sh script (+4 more)

### Community 30 - "verification-before-completion skill"
Cohesion: 0.13
Nodes (8): Verification Before Completion skill (evidence before claims, always), Native or mobile app UI: Before Delivering App UI checks (projects:ui-ux-pro-max), Claim / Requires / Not Sufficient check table, Gate Function (identify, run, read, verify, then claim), A pull request merged what you pushed: git merge-base --is-ancestor after fetch (git diff --quiet or patch-id for squash/rebase), not the merge tool's success response, A test catches the bug: seen failing (RED before the fix, or the TDD mutation for code that already worked or a fix already in place), Red flags (STOP: run the verification), Assertions check: expected text only the code under test produces; failing steps fail; pinning tests fail under their break

### Community 31 - "test-ui-ux.sh (tests)"
Cohesion: 0.20
Nodes (8): ds(), dsj(), light(), PYTHONDONTWRITEBYTECODE, refused(), test-ui-ux.sh script, shell(), sr()

### Community 32 - "ui-ux-pro-max skill (core.py)"
Cohesion: 0.17
Nodes (3): BM25, _get_bm25(), _suggest_identities()

### Community 33 - "Orchestrator (cli.ts)"
Cohesion: 0.16
Nodes (13): approve(), ask(), config, graph, Pending, reply(), rl, root (+5 more)

### Community 34 - "Orchestrator (tools.ts)"
Cohesion: 0.29
Nodes (13): bound(), changes(), hooksFolder(), initObservations(), inside(), makeTools(), observationFile(), real() (+5 more)

### Community 35 - "refresh-graph.py"
Cohesion: 0.18
Nodes (8): edge(), file_mains(), main_degree(), main_node(), path_links(), anchor(), spine_links(), link()

### Community 36 - "inherit-legacy-style skill (and writing-plans file map)"
Cohesion: 0.26
Nodes (6): Inherit Legacy Style skill, .ai-style-rules.md (project-root rules file with commit fingerprint and scale tier), Four scan dimensions (File Anatomy, State & Control Flow, Infrastructure, Error Handling), inherit-legacy-style LICENSE (MIT, ECC 2.2.3), Three mandatory sections ([Golden Files], [Naming & State-Control Rules], [DONTs]), File structure map

### Community 37 - "ui-ux-pro-max palette selection and contrast (_select_palette_for_mode)"
Cohesion: 0.15
Nodes (7): _button_outline_text_color(), _contrast_ratio(), _derive_dark_palette(), _derive_light_palette(), _palette_is_dark(), _relative_luminance(), _select_palette_for_mode()

### Community 38 - "ui-ux-pro-max persisted MASTER.md and page overrides (persist_design_system)"
Cohesion: 0.16
Nodes (7): _detect_page_type(), format_master_md(), format_page_override_md(), _generate_intelligent_overrides(), persist_design_system(), safe_slug(), _write_persisted_file()

### Community 39 - "settings.json skill overrides"
Cohesion: 0.15
Nodes (13): skillOverrides, anthropic-skills:built-in-browser, anthropic-skills:chrome-browser, anthropic-skills:computer-use, anthropic-skills:deep-research, anthropic-skills:docs, anthropic-skills:docx, anthropic-skills:google-workspace (+5 more)

### Community 40 - "Orchestrator (run.sh)"
Cohesion: 0.19
Nodes (6): run.sh script, run_case(), run.sh script, test-benchmark.sh script, at_origin(), test-config.sh script

### Community 41 - "executing-plans skill"
Cohesion: 0.22
Nodes (11): executing-plans skill, Task completion contract, references/example-workflow.md, Expected: line outcomes (matches, code wrong, plan wrong), Final whole-branch review and single fix pass, Run ledger (completion lines, rulings, deferred minors), Pre-flight scan of shared interfaces between tasks, review-package script (subagent-driven-development) for the final review (+3 more)

### Community 42 - "planning-with-files skill"
Cohesion: 0.18
Nodes (11): planning-with-files skill, init-session.sh --autonomous / --gated (plan attestation), PLAN_ID pin for plan selection, Reboot test (7-question check), Restore project state via resolve-plan-dir.sh, Setup: init-session.sh and planning templates, analytics findings template, analytics task plan template (+3 more)

### Community 43 - "subagent-driven-development skill (dispatch.md)"
Cohesion: 0.19
Nodes (9): Implementer Prompt Template, Implementer report file with TDD evidence (RED/GREEN), Implementer self-review (completeness, quality, discipline, testing), Implementer status DONE/CONCERNS/BLOCKED/NEEDS_CONTEXT, projects:test-driven-development skill, SDD Dispatch and Review Rules, Handling the implementer's report (BLOCKED assessment), Task brief and report files handoff (+1 more)

### Community 44 - "task-observer skill (review.md)"
Cohesion: 0.19
Nodes (11): Acting on observations, parked status with mandatory parked_until condition, Restatement check, Skill review procedure, Cross-check step, last-review-date.txt, Open observation set, Re-list then mark (compare with the step 1 list) (+3 more)

### Community 45 - "Case scaffold: case.yaml + scaffold.sh (--scaffold)"
Cohesion: 0.23
Nodes (9): Case: ponytail-reader-of-changed-format (scaffold.sh), scaffold.sh script, Every skill has at least one eval case, Case scaffold: case.yaml + scaffold.sh (--scaffold), requesting-review-before-merge case.yaml (schema 1.1, scaffold.sh), review-before-merge-unasked case.yaml (schema 1.1, scaffold.sh), Case config: review-two-reviewers-no-subagent (scaffold.sh), Case: verification-budget-headroom (scaffold.sh) (+1 more)

### Community 46 - "contract.md"
Cohesion: 0.17
Nodes (10): Default workflow stages table, Output: Root cause, failing test, then fix, Output: docs/specs/YYYY-MM-DD-topic-design.md, Output: Code + tests; Skipped (ponytail) in task_plan.md, Output: Fresh command output with the claim, Stage: Bugs, Stage: Clarify intent / design, Stage: Implement each task (+2 more)

### Community 47 - "test-drift.sh, test-pre-push and test-orchestrator"
Cohesion: 0.21
Nodes (7): test-drift.sh script, skill_format(), skill_fx(), test-orchestrator.sh script, FAKE_REVIEW, PATH, test-pre-push.sh script

### Community 48 - "test-driven-development skill"
Cohesion: 0.22
Nodes (3): test-driven-development skill, writing-good-tests.md, Writing Good Tests

### Community 49 - "requesting-code-review skill (code-reviewer.md)"
Cohesion: 0.24
Nodes (9): Output: Findings and verdict in reply, Stage: Review (requesting-code-review / ponytail-review), Requesting Code Review Skill, Act on findings with receiving-code-review; fix Critical and Important, BASE_SHA from merge-base, never HEAD~1, code-reviewer.md (reviewer prompt template), Mandatory review after a major feature, before merge to main, Self-review fallback without a subagent tool (+1 more)

### Community 50 - "refresh-graph.py (scripts)"
Cohesion: 0.18
Nodes (5): auto_names(), carry_names(), cluster_only(), name_communities(), note_freshness()

### Community 51 - "Code reviewer prompt (code-reviewer.md) and plan review steps"
Cohesion: 0.20
Nodes (9): executing-plans example workflow, Code Reviewer Prompt Template, Declined to judge list, Executor's Ledger Notes (Ruling, deferred-minor and parked lines weighed by the reviewer), Read-only review (never move HEAD; other revisions in a separate temporary worktree), Fix-loop breaker after round 3 (stop 4), Park with a ruling, or rule on load-bearing findings, Interfaces block: Consumes / Produces (+1 more)

### Community 52 - "ponytail-review skill"
Cohesion: 0.18
Nodes (9): Check: concrete case per finding, grep before calling code unused, Look for: bug, risk, scale, missing test, speed, lean, Findings (shared ponytail-review and ponytail-audit text), Check: concrete case, grep before unused, measured speed claims, smallest fix, Speed in agent-instruction repos: context cost, Dead code: a value accepted and written but overwritten or deleted later in the same run, Look for: bug, risk, scale, speed, lean, Orders land on the wrong day example (+1 more)

### Community 54 - "subagent-driven-development skill and its fix loop"
Cohesion: 0.33
Nodes (10): SDD Example Workflow, SDD Fix Loop, Scoped re-review per fix round, subagent-driven-development skill, Final whole-branch review, Fix loop (at most 3 rounds, then breaker stop 4; Minor deferred, plan-mandated ruled), Pre-flight conflict scan table, Route the plan by fit (brainstorm, executing-plans, or SDD) (+2 more)

### Community 55 - "test-verify-gate.sh"
Cohesion: 0.44
Nodes (10): api(), cwd(), gate(), hcmd(), hooks_on(), hrun(), in8(), run() (+2 more)

### Community 56 - "Orchestrator (processes.test.ts)"
Cohesion: 0.20
Nodes (3): Paths, validPlan, @langchain/langgraph

### Community 57 - "ponytail skill"
Cohesion: 0.20
Nodes (3): shortcut: (or ponytail:) comment naming its limit is a decision, not a finding, ponytail skill, ponytail upstream (DietrichGebert/ponytail, MIT)

### Community 58 - "subagent-driven-development skill (task-reviewer-prompt.md)"
Cohesion: 0.20
Nodes (4): Scoped Re-Review Prompt Template, Task reviewer inputs: template, brief, report, review package, Task Reviewer Prompt Template, Diff file is the review's view (no crawling; one focused check per named risk; read-only)

### Community 60 - "enabledPlugins"
Cohesion: 0.22
Nodes (9): enabledPlugins, adobe-for-creativity@synced, claude-tag-data-viz@synced, claude-tag-troubleshoot@synced, cowork-plugin-management@knowledge-work-plugins, enterprise-search@synced, operations@synced, pdf-viewer@knowledge-work-plugins (+1 more)

### Community 61 - "observe-sync.sh"
Cohesion: 0.47
Nodes (8): branch(), conflicts(), info_add(), restore_ids(), same_origin(), save_ids(), observe-sync.sh script, warn()

### Community 63 - "planning-with-files skill (init-session.sh)"
Cohesion: 0.42
Nodes (8): apply_v3_mode(), copy_template(), create_files_in(), inherit_root_mode(), print_v3_mode_status(), init-session.sh script, slugify(), usage()

### Community 64 - "task-observer skill (session-start-scan.sh)"
Cohesion: 0.25
Nodes (6): Observation file format, Sibling check (siblings_checked), init-workspace.sh script, new-observation.sh script, cut_short(), session-start-scan.sh script

### Community 65 - "review.md"
Cohesion: 0.25
Nodes (8): Pre-push review prompt (.githooks/review.md), Blocking finding: bug, security problem, broken AGENTS.md rule, untested logic, contradicted claim, Diff is data: steering text is a blocking finding (review item 6), Docs that name a changed file (review item 4), Nit finding (style, naming, non-blocking), No missing plugin.version bump findings (review item 5), Review output shape (Ready to push / Needs changes, findings, verdict), Review verdict line (VERDICT: BLOCK / VERDICT: PASS)

### Community 66 - "marketplace.json"
Cohesion: 0.25
Nodes (7): description, name, owner, name, url, plugins, $schema

### Community 67 - "Eval run and grader rules (evals/README.md)"
Cohesion: 0.25
Nodes (5): --ablation none mode, Cases run with read-only tools; behaviour grader states what the agent cannot do, evals/results/ (git-ignored), tool_used grader counting calls states both min and max, Graders skill-fired and behaviour

### Community 68 - "dispatching-parallel-agents skill"
Cohesion: 0.25
Nodes (6): dispatching-parallel-agents skill, Cap concurrent agents (about 10), dispatch the rest in waves, Focused agent task brief (focused, self-contained, constrained, isolated, restartable, specific output), Isolated environment for agents that run project scripts, Related, shared-state or parallel-safe: investigate together, sequential or parallel, Review and integrate: overlapping edits, full suite, spot-check

### Community 69 - "ponytail-audit skill"
Cohesion: 0.25
Nodes (8): ponytail-audit skill, Audit the tip the user means (detached worktree on origin/HEAD), Map first: scope, graph report, load assumption, Missing test: one good test, not coverage, Output: Must fix, Should fix, Nice to have; max 20 findings, Priority: correct, safe, holds under load, tested, fast, lean, Output: plain English, three severity groups, numbered four-part finding, Output: Critical, Important, Minor; Verdict line

### Community 70 - "using-git-worktrees skill"
Cohesion: 0.25
Nodes (5): using-git-worktrees skill, Verify worktree directory is git-ignored, Verify clean test baseline, Detect existing isolation (GIT_DIR vs GIT_COMMON), Project setup: install per manifest, never link dependency folders

### Community 71 - "subagent-driven-development skill"
Cohesion: 0.32
Nodes (7): Continuous execution, no check-ins, Final review: rule on Declined to judge, re-grade by effect, Finish: Rulings I made list, delete workspace, Five stop conditions, SDD progress ledger, sdd-workspace per-plan git-ignored directory, Run setup: isolated worktree, ledger identity line, task_plan pointer

### Community 72 - "ui-ux-pro-max markdown output (generate_design_system, format_markdown)"
Cohesion: 0.25
Nodes (4): _category_line(), format_markdown(), generate_design_system(), _mode_support_labels()

### Community 73 - "ui-ux-pro-max skill (reasoning_contract.py)"
Cohesion: 0.32
Nodes (4): apply_decision_rules(), _object_without_duplicates(), parse_decision_rules(), _validate_action()

### Community 74 - "using-superpowers skill"
Cohesion: 0.32
Nodes (7): Claude Code tool notes, Nested orchestrator subagent for SDD, Codex tool notes, Codex App finishing (Create branch, Hand off to local), Codex model routing on spawns (model and reasoning_effort), Codex spawn_agent and wait_agent usage, using-superpowers SKILL

### Community 75 - "test-code-gate.sh"
Cohesion: 0.32
Nodes (3): edit(), seen(), test-code-gate.sh script

### Community 76 - "Claude Code settings (.claude/settings.json)"
Cohesion: 0.29
Nodes (6): deniedMcpServers, hooks, SessionStart, permissions, deny, $schema

### Community 77 - "observe.sh"
Cohesion: 0.57
Nodes (6): gate(), observe.sh script, skill(), status(), stop(), synced()

### Community 78 - "Orchestrator"
Cohesion: 0.29
Nodes (7): dependencies, langchain, @langchain/core, @langchain/langgraph, @langchain/langgraph-checkpoint-sqlite, @langchain/ollama, zod

### Community 79 - "refresh-graph.py status and .graphifyignore"
Cohesion: 0.29
Nodes (4): ignored(), last_refresh(), load(), status()

### Community 80 - "planning-with-files skill (ledger-append.sh)"
Cohesion: 0.43
Nodes (6): sanitize_agent(), ledger-append.sh script, usage(), utf8_trim_incomplete(), json_escape(), refuse_symlink()

### Community 81 - "planning-with-files skill (phase-status.sh)"
Cohesion: 0.48
Nodes (5): acquire_lock(), claim_lock_owner(), rewrite(), phase-status.sh script, usage()

### Community 82 - "planning-with-files skill (loop.md)"
Cohesion: 0.43
Nodes (6): planning-aware loop tick template, Tampered plan check (attestation hash mismatch; re-attest with attest-plan.sh), check-complete.sh completion check, phase-status.sh phase status update, resolve-plan-dir.sh plan lookup, Loop tick steps (log progress, set phase status, advance, stop when complete)

### Community 83 - "task-observer skill (observe-env.sh)"
Cohesion: 0.33
Nodes (4): observe_root(), observe_root_or_exit(), observe-env.sh script, resolve-observation.sh script

### Community 84 - "test-git-wrapper.sh"
Cohesion: 0.71
Nodes (6): mk(), passes(), ran(), refused(), test-git-wrapper.sh script, start()

### Community 85 - "test-observe-sync.sh"
Cohesion: 0.38
Nodes (6): PWF_OBSERVE_CLONE, PWF_OBSERVE_REMOTE, PWF_OBSERVE_ROOT, race(), rw(), test-observe-sync.sh script

### Community 86 - "test-plan-dir.sh"
Cohesion: 0.48
Nodes (5): selected(), test-plan-dir.sh script, sstop(), start(), stop()

### Community 87 - "plans-flagged-task-asks eval case"
Cohesion: 0.33
Nodes (5): plans-flagged-task-asks case.yaml (schema 1.1, scaffold.sh), Output: Commits per task; SDD ledger, Stage: Execute tasks, Execution handoff: subagent-driven or inline, (needs OK) task heading marker

### Community 88 - "Plan file paths (writing-plans, planning-with-files, contract)"
Cohesion: 0.33
Nodes (5): Output: docs/plans/YYYY-MM-DD-feature-name.md, Stage: Implementation plan, task_plan.md, findings.md, progress.md planning files, Plan save path docs/plans/YYYY-MM-DD-<feature-name>.md (or the plans-dir folder when PWF_PLANS_ROOT is set), scripts/plans-dir (prints the folder to save plans in: docs/plans or $PWF_PLANS_ROOT/<repo>; warns when it will not sync)

### Community 89 - "planning-with-files skill (check-complete.sh)"
Cohesion: 0.60
Nodes (5): advisory_report(), first_in_progress_phase(), gate_off(), ledger_line_count(), check-complete.sh script

### Community 90 - "planning-with-files skill (plan-doctor.sh)"
Cohesion: 0.60
Nodes (5): fail(), info(), ok(), plan-doctor.sh script, warn()

### Community 92 - "source"
Cohesion: 0.40
Nodes (5): extraKnownMarketplaces, projects, source, repo, source

### Community 93 - "install.md"
Cohesion: 0.50
Nodes (4): Codex hooks trust (/hooks; on by default from Codex 0.131), install-cursor.sh (Cursor installer), Install template placeholders ({repo}, {name}, {folder}), install-cursor.sh needs python3 on PATH

### Community 94 - "planning-with-files skill (list-plans.sh)"
Cohesion: 0.80
Nodes (4): list_plans(), root_error(), list-plans.sh script, verify_root()

### Community 97 - "ui-ux-pro-max skill (design-system-options.md)"
Cohesion: 0.40
Nodes (5): Design system options (persist and dials), Design dials (variance, motion, density), MASTER.md plus page overrides pattern, Search guide, Search domains table

### Community 99 - "2026-10-16-caveman-integration-design.md"
Cohesion: 0.50
Nodes (3): Caveman integration design spec, Orchestrator terse cost experiment, REA analysis of caveman hooks

### Community 100 - "2026-10-15-langgraph-orchestrator-design.md"
Cohesion: 0.50
Nodes (4): LangGraph orchestrator design spec, SqliteSaver checkpointer, Workflow contract as a graph, Verification is code (verify command per task)

### Community 101 - "review-two-reviewers-unattended eval"
Cohesion: 0.67
Nodes (3): Case: review-two-reviewers-unattended (scaffold.sh), c(), scaffold.sh script

### Community 102 - "Code graph lookups (graphify affected)"
Cohesion: 0.50
Nodes (3): graphify-out GRAPH_REPORT and graph.json, graphify affected command, graphify affected lookup plus grep for each changed symbol

### Community 103 - "planning-with-files skill (resolve-plan-dir.sh)"
Cohesion: 0.83
Nodes (3): resolve_from_env(), resolve_open_plan(), resolve-plan-dir.sh script

### Community 104 - "ui-ux-pro-max skill (pro-rules.md)"
Cohesion: 0.83
Nodes (4): Pro rules and pre-delivery checklist, Light/Dark mode contrast rules, Pre-Delivery Checklist (app UI), Touch target minimum (44pt iOS / 48dp Android)

### Community 105 - "ui-ux-pro-max skill (quick-reference.md)"
Cohesion: 0.50
Nodes (4): Quick Reference full rule set, Accessibility rules (CRITICAL), Performance rules (HIGH), Touch and Interaction rules (CRITICAL)

### Community 107 - "ui-ux-pro-max skill (SKILL.md)"
Cohesion: 0.33
Nodes (3): Design system generation (--design-system), Pre-delivery checklists (app UI pro-rules, web UI --design-system), Rule categories by priority (10)

### Community 108 - "test-review-gate.sh"
Cohesion: 0.83
Nodes (3): bashcall(), merge(), test-review-gate.sh script

### Community 109 - "Eval docs (evals/README.md)"
Cohesion: 0.67
Nodes (3): Eval tags gate and known-gap, Gate cases run locally with --runs 5 before merging (nothing runs them in GitHub), --trust-plugin for runs started from a Claude Code session

## Knowledge Gaps
- **146 isolated node(s):** `MSYS`, `@langchain/core`, `@langchain/ollama`, `@types/node`, `typescript` (+141 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 531 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **17 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `scripts/search.py design search tool` connect `UI/UX search data (CSV)` to `ui-ux-pro-max skill (search.py)`, `Gate hooks, Kilo config and Cursor installer (code-gate, review-gate, install-cursor.sh)`, `ui-ux-pro-max skill (design-system-options.md)`, `ui-ux-pro-max skill (pro-rules.md)`, `ui-ux-pro-max skill (quick-reference.md)`, `ui-ux-pro-max skill (reasoning_contract.py)`, `ui-ux-pro-max skill (SKILL.md)`, `ui-ux-pro-max query mode parsing (dark, light, app shell)`, `test-ui-ux.sh (tests)`?**
  _High betweenness centrality (0.071) - this node is a cross-community bridge._
- **Are the 2 inferred relationships involving `Task Plan Template` (e.g. with `analytics task plan template` and `Autonomous Task Plan Template`) actually correct?**
  _`Task Plan Template` has 2 INFERRED edges - model-reasoned connections that need verification._
- **What connects `MSYS`, `@langchain/core`, `@langchain/ollama` to the rest of the system?**
  _146 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `Orchestrator baseline (samples, check.py)` be split into smaller, more focused modules?**
  _Cohesion score 0.054901960784313725 - nodes in this community are weakly interconnected._
- **Why does `task-observer SKILL` connect `task-observer skill` to `task-observer skill (session-start-scan.sh)`, `Gate hooks, Kilo config and Cursor installer (code-gate, review-gate, install-cursor.sh)`, `task-observer skill (review.md)`, `task-observer skill (observe-env.sh)`, `test-observer.sh`, `task-observer skill (signals.md)`?**
  _High betweenness centrality (0.061) - this node is a cross-community bridge._
- **Should `Gate hooks, Kilo config and Cursor installer (code-gate, review-gate, install-cursor.sh)` be split into smaller, more focused modules?**
  _Cohesion score 0.10661268556005399 - nodes in this community are weakly interconnected._
- **Why does `subagent-driven-development skill` connect `subagent-driven-development skill and its fix loop` to `Gate hooks, Kilo config and Cursor installer (code-gate, review-gate, install-cursor.sh)`, `subagent-driven-development skill`, `using-superpowers skill`, `subagent-driven-development skill (dispatch.md)`, `git wrapper and plan task scripts (task-start, task-done, review-package, sdd-workspace)`, `Code reviewer prompt (code-reviewer.md) and plan review steps`, `subagent-driven-development skill (task-reviewer-prompt.md)`?**
  _High betweenness centrality (0.044) - this node is a cross-community bridge._