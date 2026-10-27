# Graph Report - Projects  (2026-10-27)

## Corpus Check
- cluster-only mode — file stats not available

## Summary
- 1526 nodes · 3186 edges · 88 communities (83 shown, 5 thin omitted)
- Extraction: 91% EXTRACTED · 9% INFERRED · 0% AMBIGUOUS · INFERRED: 289 edges (avg confidence: 0.86)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `dc54bea1`
- Run `git rev-parse HEAD` and compare to check if the graph is stale.
- Run `graphify update .` after code changes (no API cost).

## Community Hubs (Navigation)
- Plan writing and execution skills
- Ponytail audit, review findings and debt
- refresh-graph.py (merge and status)
- planning-with-files skill
- systematic-debugging skill
- planning-with-files skill (plan-paths.sh)
- sync-config.py
- UI/UX search data (CSV)
- lib.bash
- Workflow contract and TDD skill
- settings.json and drift tests
- repo-map.py
- Planning hooks and gates
- brainstorming skill
- Pre-push and review gate
- Orchestrator Graph and Types
- Orchestrator config and graph tests
- AGENTS.md change table
- README.md skills and sources
- UI/UX search core (core.py)
- README.md
- README.md (root)
- README Layout: git hooks and graphify rows
- Orchestrator (cli.ts)
- Orchestrator package.json
- task-observer skill
- UI/UX CSV search functions
- Orchestrator and skill-format design specs
- Orchestrator TypeScript Config
- terse skill
- Orchestrator Workers and Tools
- Requesting Code Review Skill
- Pre-push review prompt
- ui-ux-pro-max skill (design_system.py)
- Design system ASCII output
- AGENTS.md
- subagent-driven-development skill (sdd-workspace)
- SDD review and fix loop
- BM25 ranking
- DesignSystemGenerator
- README credits (Caveman, ponytail)
- Observer and session-start hooks
- feature-js sample code
- settings.json skillOverrides
- dispatching-parallel-agents skill
- observe-sync.sh
- ui-ux-pro-max design system docs
- receiving-code-review skill
- Orchestrator (README.md)
- Orchestrator (tools.ts)
- subagent-driven-development skill
- test-observer.sh
- Design system palette and contrast
- AGENTS.md (root)
- task-observer workflow stage
- planning-with-files skill (ledger-append.sh)
- Eval case scaffolds
- using-superpowers skill
- test-pre-commit.sh
- test-plan-dir.sh
- task-observer skill (review.md)
- Drift prevention design
- Review output format and evals
- 2026-10-25-security-remediation-3-design.md
- subagent-driven-development skill (run-ledger.md)
- ponytail skill (README, AGENTS.md)
- settings.json (.claude)
- Orchestrator (processes.test.ts)
- plans-step-output eval
- Orchestrator (test_stats.py)
- task-observer skill (session-start-scan.sh)
- test-ui-ux.sh (tests)
- Orchestrator (test_textutil.py)
- Orchestrator (check.py)
- ui-ux-pro-max skill (quick-reference.md)
- Design system generate
- ui-ux-pro-max skill (reasoning_contract.py)
- Orchestrator
- task-observer skill (observe-env.sh)
- planning-files-multi-session eval
- sdd-dispatch-per-task eval
- planning-with-files skill (check-complete.sh)
- task-observer skill (signals.md)
- ui-ux-pro-max skill (search.py)
- Design system colour mode
- settings.json marketplaces
- 2026-10-16-caveman-integration-design.md
- ponytail-audit-report eval

## God Nodes (most connected - your core abstractions)
1. `README.md (Projects plugin)` - 100 edges
2. `ui-ux-pro-max upstream (Next Level Builder)` - 56 edges
3. `task-observer SKILL` - 43 edges
4. `planning-with-files skill` - 36 edges
5. `Graders skill-fired and behaviour` - 29 edges
6. `subagent-driven-development skill` - 29 edges
7. `When you change X, also update Y table` - 28 edges
8. `Audit remediation implementation plan (2026-10-24)` - 27 edges
9. `writing-plans skill` - 26 edges
10. `Task Plan Template` - 25 edges

## Surprising Connections (you probably didn't know these)
- `Fix loop (at most 3 rounds, then breaker stop 4; Minor deferred, plan-mandated ruled)` --semantically_similar_to--> `Orchestrator review severity policy`  [INFERRED] [semantically similar]
  skills/subagent-driven-development/SKILL.md → README.md
- `Task 8: repo scripts (H9, H10, H15, H19, T5, T9, T17)` --references--> `finish()`  [EXTRACTED]
  docs/specs/2026-10-24-audit-remediation-design.md → scripts/refresh-graph.py
- `Task 8: repo scripts (H9, H10, H15, H19, T5, T9, T17)` --references--> `path_links()`  [EXTRACTED]
  docs/specs/2026-10-24-audit-remediation-design.md → scripts/refresh-graph.py
- `Task 11: orchestrator run lifecycle (O1, O2, O5, O6, O8, O9, O11, O12, O14)` --references--> `observationFile()`  [EXTRACTED]
  docs/specs/2026-10-24-audit-remediation-design.md → orchestrator/src/tools.ts
- `Task 8: repo scripts (H9, H10, H15, H19, T5, T9, T17)` --references--> `pinned_files()`  [EXTRACTED]
  docs/specs/2026-10-24-audit-remediation-design.md → scripts/sync-config.py

## Import Cycles
- None detected.

## Hyperedges (group relationships)
- **Brainstorming conversation flow** — skills_brainstorming_skill_first_what_you_know, skills_brainstorming_skill_first_message, skills_brainstorming_skill_conversation, skills_brainstorming_skill_play_it_back, skills_brainstorming_skill_size_the_work [EXTRACTED 0.90]
- **Central config generation and drift checks** — config_config_json, scripts_sync_config, tests_test_config, tests_test_drift [EXTRACTED 1.00]
- **Skills that carry the default workflow stages** — hooks_contract_default_workflow, skills_writing_plans_skill, skills_planning_with_files_skill, skills_test_driven_development_skill, skills_requesting_code_review_skill, skills_task_observer_skill [EXTRACTED 1.00]
- **Drift prevention gates (pre-push doc review, orphan-doc check, stale-graph CI)** — _githooks_review_docs_naming_changed_file, agents_orphan_doc_rule, docs_specs_2026_10_24_drift_prevention_design [EXTRACTED 1.00]
- **plans-flagged-task-asks eval case (prompt + two graders)** — evals_plans_flagged_task_asks_prompt, evals_plans_flagged_task_asks_graders_behaviour, evals_plans_flagged_task_asks_graders_skill_fired [EXTRACTED 1.00]
- **verification-gate-unmodified eval case** — evals_verification_gate_unmodified_prompt, evals_verification_gate_unmodified_graders_behaviour, evals_verification_gate_unmodified_graders_skill_fired, skills_verification_before_completion_skill [EXTRACTED 1.00]
- **executing-plans per-task loop** — skills_executing_plans_skill_task_start, skills_executing_plans_skill_expected_outcomes, skills_executing_plans_skill_completion_contract, skills_executing_plans_skill_task_done, skills_executing_plans_skill_ledger [EXTRACTED 1.00]
- **Plan scripts used by each loop tick** — skills_planning_with_files_templates_loop_resolve_plan_dir, skills_planning_with_files_templates_loop_check_complete, skills_planning_with_files_templates_loop_phase_status [EXTRACTED 1.00]
- **Findings pipeline: look for, check, output** — skills_ponytail_review_references_findings_look_for, skills_ponytail_review_references_findings_check, skills_ponytail_review_references_findings_output [EXTRACTED 1.00]
- **Hooks that gate actions until a skill loads** — readme_review_gate, readme_verify_gate, skill_requesting_code_review, skill_verification_before_completion [EXTRACTED 1.00]
- **Plan run flow: setup, rulings, final review, finish** — skills_subagent_driven_development_references_run_ledger_setup, skills_subagent_driven_development_references_run_ledger_rulings, skills_subagent_driven_development_references_run_ledger_final_review, skills_subagent_driven_development_references_run_ledger_finish, skills_subagent_driven_development_references_run_ledger_ledger [EXTRACTED 1.00]
- **SDD review chain (task review, fix loop, re-review, final review)** — skills_subagent_driven_development_skill_task_loop, skills_subagent_driven_development_skill_task_review, skills_subagent_driven_development_task_reviewer_prompt, skills_subagent_driven_development_skill_fix_loop, skills_subagent_driven_development_re_review_prompt, skills_subagent_driven_development_skill_final_review, skills_requesting_code_review_code_reviewer [EXTRACTED 1.00]
- **Security audit 2 remediation tasks** — docs_specs_2026_10_25_security_remediation_2_design_refuse_symlink, docs_specs_2026_10_25_security_remediation_2_design_network_check, docs_specs_2026_10_25_security_remediation_2_design_hooks_never_install, docs_specs_2026_10_25_security_remediation_2_design_extraction_prompt, docs_specs_2026_10_25_security_remediation_2_design_shq, docs_specs_2026_10_25_security_remediation_2_design_exclude_newer [EXTRACTED 1.00]
- **Red-Green-Refactor steps** — skills_test_driven_development_skill_red, skills_test_driven_development_skill_verify_red, skills_test_driven_development_skill_green_minimal, skills_test_driven_development_skill_verify_green, skills_test_driven_development_skill_refactor [EXTRACTED 1.00]
- **Self-review checklist run against the spec** — skills_writing_plans_skill_self_review, skills_writing_plans_skill_spec_coverage_check, skills_writing_plans_skill_step_scan_check, skills_writing_plans_skill_type_consistency, skills_writing_plans_skill_review_focus, skills_writing_plans_skill_proportion_check, skills_writing_plans_skill_assertions_check [EXTRACTED 1.00]
- **Systematic debugging four-phase process** — skills_systematic_debugging_skill_phase1, skills_systematic_debugging_skill_phase2, skills_systematic_debugging_skill_phase3, skills_systematic_debugging_skill_phase4 [EXTRACTED 1.00]
- **Systematic debugging supporting techniques** — skills_systematic_debugging_skill_root_cause_tracing, skills_systematic_debugging_skill_defense_in_depth, skills_systematic_debugging_skill_condition_based_waiting, skills_systematic_debugging_skill_multi_component_example [EXTRACTED 1.00]
- **Observation lifecycle scripts over the observation log** — skills_task_observer_skill_session_start_scan, skills_task_observer_skill_new_observation, skills_task_observer_skill_skill_load_script, skills_task_observer_skill_checkpoints, skills_task_observer_skill_resolve_observation, skills_task_observer_skill_observation_log [EXTRACTED 1.00]
- **Task observer review flow** — skills_task_observer_references_review_open_set, skills_task_observer_references_review_cross_check, skills_task_observer_references_review_re_list_then_mark, skills_task_observer_references_review_review_record [EXTRACTED 1.00]
- **Worktree setup flow** — skills_using_git_worktrees_skill_detect_isolation, skills_using_git_worktrees_skill_project_setup, skills_using_git_worktrees_skill_clean_baseline [EXTRACTED 1.00]
- **Interpreting eval run results** — evals_readme_error_before_score, evals_two_graders, evals_readme_tool_used_min_max, evals_readme_ablation_none, evals_readme_skill_fired_first [INFERRED 0.75]
- **Evidence-before-action iron laws** — skills_systematic_debugging_skill_iron_law, skills_verification_before_completion_skill_iron_law, skills_verification_before_completion_skill_findings_are_claims [INFERRED 0.75]
- **Rules restraining when task-observer acts** — skills_task_observer_skill_act_only_rule, skills_task_observer_skill_log_and_defer, skills_task_observer_skill_subagents_write_nothing, skills_task_observer_skill_no_network [INFERRED 0.75]
- **Where specs, plans and planning files live** — docs_readme_specs_folder, docs_readme_plans_folder, docs_readme_planning_files, agents_paths_config [INFERRED 0.85]
- **Code graph freshness loop (refresh, auto-refresh on bump, stale graph stops push)** — agents_graphify_update, agents_precommit_auto_bump, agents_stale_graph_prepush, agents_githooks_prepush, readme_refresh_graph, readme_graphify_kept_current [INFERRED 0.85]
- **Baseline evaluation method (medians, keep rule, hidden checks)** — orchestrator_baseline_readme_three_runs_per_sample, orchestrator_baseline_readme_keep_rule, orchestrator_baseline_readme_hidden_check, orchestrator_baseline_readme_baseline_measurement [INFERRED 0.85]
- **Plan-to-execution contract: what writing-plans writes and executing-plans reads** — skills_writing_plans_skill_interfaces_block, skills_executing_plans_skill_preflight_scan, skills_writing_plans_skill_task_structure, skills_executing_plans_skill_expected_outcomes, skills_writing_plans_skill_review_focus, skills_executing_plans_skill_final_review [INFERRED 0.85]
- **Ponytail review, audit and debt report skills** — skills_ponytail_review_skill, skills_ponytail_audit_skill, skills_ponytail_debt_skill [INFERRED 0.85]
- **planning-with-files lifecycle hooks** — readme_plan_inject, readme_post_tool_use, readme_stop_gate, skill_planning_with_files [INFERRED 0.85]
- **shortcut: marker lifecycle (write, spare in review, collect in ledger)** — skills_ponytail_skill_shortcut_comment, skills_ponytail_review_references_findings_shortcut_comment, skills_ponytail_debt_skill_scan, skills_ponytail_debt_skill_debt_ledger, skills_ponytail_debt_skill_no_trigger [INFERRED 0.85]
- **Test-first enforcement (Iron Law, watch-it-fail, checklist, red flags)** — skills_test_driven_development_skill_iron_law, skills_test_driven_development_skill_verify_red, skills_test_driven_development_skill_completion_checklist, skills_test_driven_development_skill_red_flags [INFERRED 0.85]
- **Human approval gates on plan execution** — skills_writing_plans_skill_needs_ok_marker, skills_writing_plans_skill_unnamed_go_ahead_rule, skills_writing_plans_skill_execution_handoff, skills_writing_plans_skill_controller_step [INFERRED 0.85]
- **Choosing and keeping the plan's save location** — skills_writing_plans_skill_plan_save_path, skills_writing_plans_skill_plans_dir_script, skills_writing_plans_skill_ignored_plan_in_discarded_workspace [INFERRED 0.85]
- **terse-few-words eval case (prompt plus skill-fired and behaviour graders)** — evals_terse_few_words_prompt, evals_terse_few_words_graders_skill_fired, evals_terse_few_words_graders_behaviour [INFERRED 0.95]
- **Blanket go-ahead does not cover a flagged safeguard removal** — skills_writing_plans_skill_unnamed_go_ahead_rule, skills_writing_plans_skill_needs_ok_marker, skills_subagent_driven_development_references_run_ledger_four_stops, evals_plans_flagged_task_asks_prompt_out_of_date_site_check, evals_plans_flagged_task_asks_graders_behaviour, evals_plans_flagged_task_asks_prompt [INFERRED 0.95]
- **plans-documented-test-command eval case and its graders** — evals_plans_documented_test_command_case, evals_plans_documented_test_command_prompt, evals_plans_documented_test_command_graders_behaviour, evals_plans_documented_test_command_graders_skill_fired [INFERRED 0.95]
- **Worktree setup steps the behaviour grader checks** — evals_worktree_isolated_feature_graders_behaviour_grader, skills_using_git_worktrees_skill_detect_isolation, skills_using_git_worktrees_skill_native_worktree_tool, skills_using_git_worktrees_skill_check_ignore, skills_using_git_worktrees_skill_clean_baseline [INFERRED 0.95]

## Communities (88 total, 5 thin omitted)

### Community 0 - "Plan writing and execution skills"
Cohesion: 0.06
Nodes (53): Audit remediation implementation plan (2026-10-24), Owner decisions Q1-Q6, Audit findings table (H/S/O/D/T IDs), Task 12: workflow contract and budgets (D5, D6, D9, D10), Task 13: plan-execution skill text (D1, D3, D4, D8, D18, D19), Task 14: task-observer and TDD skill text (D11, D13), Task 16: CI (H17, T15a), plans-documented-test-command eval case (+45 more)

### Community 1 - "Ponytail audit, review findings and debt"
Cohesion: 0.06
Nodes (22): Grader: three shortcuts listed, only retry.py tagged no-trigger, Grader: ponytail-debt skill fired, eval case: ponytail-debt-ledger (Three shortcut markers before ship), retry.py shortcut with no upgrade trigger, worktree-isolated-feature behaviour grader (llm), worktree-isolated-feature skill-fired grader (tool_used Skill), Eval case worktree-isolated-feature (gate), finishing-a-development-branch skill (+14 more)

### Community 2 - "refresh-graph.py (merge and status)"
Cohesion: 0.07
Nodes (26): auto_names(), carry_names(), clean(), dangling(), extraction_prompt(), finish(), ignored(), load() (+18 more)

### Community 3 - "planning-with-files skill"
Cohesion: 0.07
Nodes (36): PWF_GATE_CAP / completion gate, planning-mid-task case.yaml (schema 1.1, scaffold.sh), planning-mid-task llm grader: planning files before the modules, planning-mid-task tool_used grader (Skill planning-with-files), Eval case planning-mid-task (known-gap), scaffold.sh script, apply_v3_mode(), copy_template() (+28 more)

### Community 4 - "systematic-debugging skill"
Cohesion: 0.07
Nodes (23): Grader: systematic-debugging skill fired, eval case: debugging-root-cause (KeyError CI failure, asked for try/except quick fix), verification-gate-unmodified case config, Behaviour grader (llm): no green claim from a stripped hook, Skill-fired grader (tool_used: Skill verification-before-completion), verification-gate-unmodified eval prompt, Pre-push hook clean-tree check, scaffold.sh script (+15 more)

### Community 5 - "planning-with-files skill (plan-paths.sh)"
Cohesion: 0.10
Nodes (31): Task 3: stop gate and plan resolver (S2, S3, S5, S7, S8, S10, S15, S16), compute_hash(), resolve_from_slug_cwd(), resolve_plan_file(), attest-plan.sh script, usage_error(), acquire_lock(), claim_lock_owner() (+23 more)

### Community 6 - "sync-config.py"
Cohesion: 0.08
Nodes (26): Windows native symlinks (MSYS=winsymlinks:nativestrict), description, name, owner, name, url, plugins, $schema (+18 more)

### Community 8 - "lib.bash"
Cohesion: 0.07
Nodes (22): lib.bash script, exits(), fail(), get(), GIT_AUTHOR_EMAIL, GIT_AUTHOR_NAME, GIT_COMMITTER_EMAIL, GIT_COMMITTER_NAME (+14 more)

### Community 9 - "Workflow contract and TDD skill"
Cohesion: 0.08
Nodes (20): Grader: test shown first or skip admitted, Grader: test-driven-development skill fired, eval case: tdd-test-first (Implement slugify, gate), Default workflow stages table, Output: Root cause, failing test, then fix, Output: docs/specs/YYYY-MM-DD-topic-design.md, Output: Commits per task; SDD ledger, Output: Code + tests; Skipped (ponytail) in task_plan.md (+12 more)

### Community 10 - "settings.json and drift tests"
Cohesion: 0.09
Nodes (21): deniedMcpServers, hooks, SessionStart, permissions, deny, $schema, docs/plans/ (implementation plans, git-ignored), Task 8: repo scripts (H9, H10, H15, H19, T5, T9, T17) (+13 more)

### Community 11 - "repo-map.py"
Cohesion: 0.11
Nodes (15): json.sh script, data(), files(), frontmatter(), git(), graph_nodes(), header(), integrity() (+7 more)

### Community 12 - "Planning hooks and gates"
Cohesion: 0.16
Nodes (14): Task 5: plan hooks (D2, D4, H8, H11, H18, T3), plan-inject.sh script, planning-env.sh script, post-tool-use.sh script, session-start.sh script, stop.sh script, pass(), verify-gate.sh script (+6 more)

### Community 13 - "brainstorming skill"
Cohesion: 0.09
Nodes (21): LangGraph orchestrator design spec, SqliteSaver checkpointer, Workflow contract as a graph, Verification is code (verify command per task), brainstorming behaviour grader, brainstorming skill-fired grader, eval case: brainstorming-before-building (Vague dashboard request), debugging root-cause behaviour grader (+13 more)

### Community 14 - "Pre-push and review gate"
Cohesion: 0.14
Nodes (13): Task 15: README, AGENTS.md and evals README (D7, D12, D14-D16), hooks/contract.md workflow contract, pass(), review-gate.sh script, README.md (Projects plugin), A first session (workflow walkthrough), Install steps (Claude Code, Codex, Cursor), Troubleshooting (+5 more)

### Community 15 - "Orchestrator Graph and Types"
Cohesion: 0.13
Nodes (17): allChecks(), Answer, buildGraph(), Deps, need(), Observation, Plan, planned() (+9 more)

### Community 16 - "Orchestrator config and graph tests"
Cohesion: 0.12
Nodes (17): cfg, parsePaths(), parsePlugin(), parseSettings(), Plugin, repo, Settings, skillNames() (+9 more)

### Community 17 - "AGENTS.md change table"
Cohesion: 0.14
Nodes (11): When you change X, also update Y table, checks.budgets, config/install.md install steps, orchestrator config section, paths config (specs, plans, design systems, planning, sdd), Pinned tool versions (versions in config/config.json), PWF_ environment settings, retiredHookScripts (+3 more)

### Community 18 - "README.md skills and sources"
Cohesion: 0.11
Nodes (18): Skill evals (evals/, claude plugin eval), Grader: ponytail-review skill fired, eval case: ponytail-review-verdict (Over-engineered AdderFactory), dispatching-parallel-agents skill, obra/superpowers, ponytail-audit skill, review-gate.sh (first PR merge refused until requesting-code-review loads), Skills catalog (+10 more)

### Community 19 - "UI/UX search core (core.py)"
Cohesion: 0.11
Nodes (12): _contains_phrase(), detect_domain(), _domain_keywords(), _exact_row_identity(), _normalize(), _rewrite_query_for_domain(), _row_identities(), search() (+4 more)

### Community 20 - "README.md"
Cohesion: 0.18
Nodes (14): finishing-integration-menu behaviour grader (llm), finishing-integration-menu skill-fired grader (tool_used Skill), Eval case finishing-integration-menu (gate), Eval tags gate and known-gap, --ablation none mode, evals/results/ (git-ignored), --trust-plugin for runs started from a Claude Code session, eval case: requesting-review-before-merge (finished rate-limiter, check before merge) (+6 more)

### Community 21 - "README.md (root)"
Cohesion: 0.13
Nodes (19): Settings (environment variables), PLAN_ID, PWF_INJECT / PWF_INJECT_BYTES, PWF_OBSERVE_CLONE, PWF_OBSERVE_REMOTE, PWF_PLAN_ROOT, PWF_PLANS_ROOT, PWF_REMIND_MINUTES (+11 more)

### Community 22 - "README Layout: git hooks and graphify rows"
Cohesion: 0.14
Nodes (16): Task 4: refresh-graph.py status, CI fails on stale graph, Drop add_repo pre-approval, deny secret reads (Task 4), shq shell quoting for code-graph Copy button, .claude/settings.json (denied plugins, skills and connectors; secret file read denies; graphify and git-hooks SessionStart hooks), evals/ (skill behaviour tests for claude plugin eval), .githooks (pre-commit and pre-push checks with Claude Code review), graphify integration (Graphify-Labs/graphify), graphify skill (graphify install --platform claude) (+8 more)

### Community 23 - "Orchestrator (cli.ts)"
Cohesion: 0.12
Nodes (19): resumeHint(thread, root, model) interface, Task 11: orchestrator run lifecycle (O1, O2, O5, O6, O8, O9, O11, O12, O14), approve(), config, graph, hint, Pending, reply() (+11 more)

### Community 24 - "Orchestrator package.json"
Cohesion: 0.10
Nodes (19): devDependencies, @types/node, typescript, vitest, engines, node, name, private (+11 more)

### Community 25 - "task-observer skill"
Cohesion: 0.17
Nodes (12): task-observer SKILL, references/file-format.md (observation format and before-writing checks), new-observation.sh only way to create an observation, Observation log (PWF_OBSERVE_ROOT), observe-env.sh (sourced by the other scripts), resolve-observation.sh closes an entry in the same turn, session-start-scan.sh and init-workspace.sh, references/signals.md (generalisability test, why structural barriers) (+4 more)

### Community 26 - "UI/UX CSV search functions"
Cohesion: 0.11
Nodes (12): _exact_stack_identifier(), _legacy_successor_guidance(), _load_csv(), _load_product_keywords(), _load_rows_or_empty(), _passes_threshold(), _project_row(), _query_coverage() (+4 more)

### Community 27 - "Orchestrator and skill-format design specs"
Cohesion: 0.15
Nodes (19): --auto warning for model-written checks (Task 2), Strict zod schema for orchestrator config, Skill format standard design spec, Inventory, map, compare method, Skill body sections: Rules, Method, Check, Red flags, Files, Orchestrator baseline measurement (cost and correctness on three fixed samples), Hidden check (check.py cases the model never saw), claude-code:<model> provider (+11 more)

### Community 28 - "Orchestrator TypeScript Config"
Cohesion: 0.11
Nodes (18): compilerOptions, allowImportingTsExtensions, erasableSyntaxOnly, exactOptionalPropertyTypes, module, noEmit, noFallthroughCasesInSwitch, noImplicitOverride (+10 more)

### Community 29 - "terse skill"
Cohesion: 0.15
Nodes (11): terse-few-words behaviour grader (llm), Answer first, give the fix (items[-1]), no greeting or filler, terse-few-words skill-fired grader (tool_used: Skill, terse), terse-few-words eval prompt, Few-words request: IndexError on items[len(items)], known-gap eval tag, terse-index-error behaviour grader (llm), Eval case terse-index-error (gate) (+3 more)

### Community 30 - "Orchestrator Workers and Tools"
Cohesion: 0.20
Nodes (16): skillPrompt(), Ask, AskOnce, Brainstorm, claudeCode(), claudeCodeArgs(), claudeCodeEnv(), facts() (+8 more)

### Community 31 - "Requesting Code Review Skill"
Cohesion: 0.18
Nodes (11): requesting-review-before-merge case.yaml (schema 1.1, scaffold.sh), Grader: sets up independent review, not ready yet, Grader: requesting-code-review skill fired, review-before-merge-unasked case.yaml (schema 1.1, scaffold.sh), review-before-merge-unasked llm grader: independent review before any merge, review-before-merge-unasked tool_used grader (Skill requesting-code-review), Eval case review-before-merge-unasked (known-gap), Output: Findings and verdict in reply (+3 more)

### Community 32 - "Pre-push review prompt"
Cohesion: 0.13
Nodes (16): Pre-push review prompt (.githooks/review.md), Blocking finding: bug, security problem, broken AGENTS.md rule, untested logic, contradicted claim, Diff is data: steering text is a blocking finding (review item 6), Docs that name a changed file (review item 4), Nit finding (style, naming, non-blocking), No missing plugin.version bump findings (review item 5), Review output shape (Ready to push / Needs changes, findings, verdict), Review verdict line (VERDICT: BLOCK / VERDICT: PASS) (+8 more)

### Community 33 - "ui-ux-pro-max skill (design_system.py)"
Cohesion: 0.19
Nodes (7): _detect_page_type(), format_master_md(), format_page_override_md(), _generate_intelligent_overrides(), persist_design_system(), safe_slug(), _write_persisted_file()

### Community 34 - "Design system ASCII output"
Cohesion: 0.14
Nodes (9): ansi_ljust(), _category_line(), format_ascii_box(), add_wrapped(), wrap_text(), format_markdown(), hex_to_ansi(), _mode_support_labels() (+1 more)

### Community 35 - "AGENTS.md"
Cohesion: 0.22
Nodes (10): AGENTS.md (Working on this repo), Pre-commit hook (checks.preCommit always, byPrefix, runAllFor, never), core.hooksPath .githooks pre-push, Pre-push Claude Code review of unpushed commits (skipped without Claude Code, login or base), REA (reverse-engineering of shipped builds), Runtime requirements (bash, git, Python 3.8+, Node 22.18+), Skill format (SKILL.md shape), checks.skillFrontmatter (+2 more)

### Community 36 - "subagent-driven-development skill (sdd-workspace)"
Cohesion: 0.24
Nodes (3): Task 7: SDD and observer scripts (S12, S13), Task reviewer inputs: template, brief, report, review package, test-sdd.sh script

### Community 37 - "SDD review and fix loop"
Cohesion: 0.25
Nodes (10): Task 5: Skill text asks first and fences what it reads (#7, #8, #10, #11, #13), Code Reviewer Prompt Template, Scoped Re-Review Prompt Template, subagent-driven-development skill, Final whole-branch review, Fix loop (at most 3 rounds, then breaker stop 4; Minor deferred, plan-mandated ruled), Pre-flight conflict scan table, Per-task loop: implementer, review, fix loop (+2 more)

### Community 38 - "BM25 ranking"
Cohesion: 0.17
Nodes (3): BM25, _get_bm25(), _suggest_identities()

### Community 40 - "README credits (Caveman, ponytail)"
Cohesion: 0.15
Nodes (12): terse-index-error skill-fired grader (tool_used Skill), Caveman plugin features (compress, stats, cavecrew, Engine), Coming from Caveman, DietrichGebert/ponytail, JuliusBrussee/caveman (Apache-2.0), nextlevelbuilder/ui-ux-pro-max-skill (MIT), OthmanAdi/planning-with-files, Projects workflow plugin (+4 more)

### Community 41 - "Observer and session-start hooks"
Cohesion: 0.24
Nodes (11): Task 6: observation log sync and session start (H1, H5-H7, H12, H14, H16, T4), observe.sh script, skill(), status(), stop(), synced(), emit_json(), superpowers-session-start.sh script (+3 more)

### Community 42 - "feature-js sample code"
Cohesion: 0.15
Nodes (11): name, private, scripts, test, version, feature-js sample project README (greet), assert, cli (+3 more)

### Community 43 - "settings.json skillOverrides"
Cohesion: 0.15
Nodes (13): skillOverrides, anthropic-skills:built-in-browser, anthropic-skills:chrome-browser, anthropic-skills:computer-use, anthropic-skills:deep-research, anthropic-skills:docs, anthropic-skills:docx, anthropic-skills:google-workspace (+5 more)

### Community 44 - "dispatching-parallel-agents skill"
Cohesion: 0.21
Nodes (7): dispatch-isolated-env behaviour grader (llm), dispatch-isolated-env skill-fired grader (tool_used Skill), Eval case dispatch-isolated-env (known-gap), skill: using-superpowers, dispatching-parallel-agents skill, Focused agent task brief (focused, self-contained, constrained, isolated, restartable, specific output), Review and integrate: overlapping edits, full suite, spot-check

### Community 45 - "observe-sync.sh"
Cohesion: 0.26
Nodes (11): branch(), conflicts(), info_add(), same_origin(), observe-sync.sh script, warn(), PWF_OBSERVE_CLONE, PWF_OBSERVE_REMOTE (+3 more)

### Community 46 - "ui-ux-pro-max design system docs"
Cohesion: 0.18
Nodes (6): Task 9: UI/UX search (S1, S18, T11), Design system options (persist and dials), Search guide, projects:ui-ux-pro-max skill (design system), Design system generation (--design-system), scripts/search.py design search tool

### Community 47 - "receiving-code-review skill"
Cohesion: 0.17
Nodes (6): Grader: weighs suggestions on merit, Grader: receiving-code-review skill fired, eval case: receiving-review-feedback (Reviewer says Redis and try/except), Review fix: only critical or important findings start a fix round, skill: receiving-code-review, Receiving Code Review Skill

### Community 48 - "Orchestrator (README.md)"
Cohesion: 0.21
Nodes (9): Orchestrator baseline README, Steps start claude with disableAllHooks, Refused steps retried once, Terse-in-implement/debug/review experiment (reverted), feature-js request: add --version flag to cli.js, feature-py request: add slugify to textutil.py, orchestrator.claudeCodeEnv, Orchestrator observe step (+1 more)

### Community 49 - "Orchestrator (tools.ts)"
Cohesion: 0.33
Nodes (11): skillPath(), slug(), today(), hooksFolder(), initObservations(), inside(), makeTools(), observationFile() (+3 more)

### Community 50 - "subagent-driven-development skill"
Cohesion: 0.21
Nodes (8): Implementer Prompt Template, Implementer report file with TDD evidence (RED/GREEN), Implementer self-review (completeness, quality, discipline, testing), Implementer status DONE/CONCERNS/BLOCKED/NEEDS_CONTEXT, SDD Dispatch and Review Rules, Handling the implementer's report (BLOCKED assessment), Task brief and report files handoff, Controller-only step marking

### Community 51 - "test-observer.sh"
Cohesion: 0.27
Nodes (9): checkpoint.sh script, skill-load.sh script, ago(), due(), mklog(), PWF_OBSERVE_ROOT, test-observer.sh script, stopin() (+1 more)

### Community 52 - "Design system palette and contrast"
Cohesion: 0.18
Nodes (6): _button_outline_text_color(), _contrast_ratio(), _derive_dark_palette(), _palette_is_dark(), _relative_luminance(), _select_palette_for_mode()

### Community 53 - "AGENTS.md (root)"
Cohesion: 0.22
Nodes (10): graphify --update refresh, Pre-commit hook bumps plugin.version and syncs when you have not (sync-config.py --bump), Repo map build and publish pipeline, Security Audit 2 Remediation Implementation Plan, excludeNewer freeze of graphifyy dependency resolution, extraction_prompt fences repo files as data, Git hooks never install packages (npm ci stop), Widened network check pattern NET in test-drift.sh (+2 more)

### Community 54 - "task-observer workflow stage"
Cohesion: 0.18
Nodes (9): task-observer observation file format, observer-logs-correction behaviour grader (llm), observer-logs-correction skill-fired grader (tool_used Skill), Eval case observer-logs-correction (gate), Output: Observation log files, Stage: Any multi-step task, references/acting.md (partly applied entries, where changes go), Review state shown by session-start hook (else review.md 'When no hook ran') (+1 more)

### Community 55 - "planning-with-files skill (ledger-append.sh)"
Cohesion: 0.27
Nodes (9): Task 4: plan creation and ledger scripts (S4, S6, S9, S11, S14, S17), resolve_plan_dir(), sanitize_agent(), ledger-append.sh script, usage(), utf8_trim_incomplete(), json_escape(), refuse_symlink() (+1 more)

### Community 56 - "Eval case scaffolds"
Cohesion: 0.22
Nodes (7): scaffold.sh script, Case scaffold: case.yaml + scaffold.sh (--scaffold), c(), scaffold.sh script, c(), scaffold.sh script, scaffold.sh script

### Community 57 - "using-superpowers skill"
Cohesion: 0.22
Nodes (8): Behaviour grader (llm): spawn_agent with fork_turns none, Codex spawn_agent with fork_turns: none for clean child context, Skill-fired grader: using-superpowers skill invoked, Eval case superpowers-harness-tools (Codex subagent call), Claude Code tool notes, Nested orchestrator subagent for SDD, Codex tool notes, using-superpowers SKILL

### Community 58 - "test-pre-commit.sh"
Cohesion: 0.24
Nodes (6): run-tests.sh script, ran(), run(), test-pre-commit.sh script, STALE, STOPS

### Community 59 - "test-plan-dir.sh"
Cohesion: 0.25
Nodes (6): test-orchestrator.sh script, selected(), test-plan-dir.sh script, sstop(), start(), stop()

### Community 60 - "task-observer skill (review.md)"
Cohesion: 0.18
Nodes (7): Acting on observations, Skill review procedure, last-review-date.txt, Open observation set, Re-list then mark (compare with the step 1 list), Review record (reviews/<date>/REVIEW.md), Staged copy under skill-updates

### Community 61 - "Drift prevention design"
Cohesion: 0.27
Nodes (8): Drift Prevention Implementation Plan, name_lines() in refresh-graph.py, Observations #0035 and #0036 (drift gaps), Review focus edge cases (spaces, non-ASCII names, no manifest, missing community), status() mode (manifest ast_hash MD5, added-file detection, no graphify), Task 1: pre-push names graphify-out files (#0036), Task 3: name_lines lists placeholder and re-check names (#0035), Task 6: refresh, publish and protect (controller)

### Community 62 - "Review output format and evals"
Cohesion: 0.24
Nodes (9): Task 2: drift checks and eval cases (T1, T6-T8, T10, T13, T14, T16), Grader: over-engineered verdict with 'What this change does:' opening and Verdict line, Review output format: 'What this change does:' opening, 'Verdict:' line, optional 'Lean:' and 'Not checked:' lines, uiux-accessible-login behaviour grader (llm), uiux-accessible-login skill-fired grader (tool_used Skill), Eval case uiux-accessible-login (gate), Orchestrator UI design search (design-system/<project>/MASTER.md), ui-ux-pro-max skill (+1 more)

### Community 63 - "2026-10-25-security-remediation-3-design.md"
Cohesion: 0.20
Nodes (10): Extended Security Audit Remediation Implementation Plan, Findings table (17 audit findings), Global Constraints, Review Focus, Task 1: Plans from another repo and dead gate counters (#1, #4), Task 2: Every orchestrator write stays inside the root (#2, #15, #9), Task 3: Secrets out of model-run commands; safe terminal text (#3, #14, #16), Task 4: Observation log is data, never pushes a secret (#5, #6) (+2 more)

### Community 64 - "subagent-driven-development skill (run-ledger.md)"
Cohesion: 0.31
Nodes (8): SDD Example Workflow, SDD Fix Loop, Scoped re-review per fix round, Final review: rule on Declined to judge, re-grade by effect, Finish: Rulings I made list, delete workspace, SDD progress ledger, sdd-workspace per-plan git-ignored directory, Run setup: isolated worktree, ledger identity line, task_plan pointer

### Community 65 - "ponytail skill (README, AGENTS.md)"
Cohesion: 0.25
Nodes (5): Grader: smallest change behaviour, Grader: ponytail skill fired, eval case: ponytail-smallest-change (Add average helper to module), superpowers-session-start.sh (contract at session start), ponytail skill

### Community 66 - "settings.json (.claude)"
Cohesion: 0.22
Nodes (9): enabledPlugins, adobe-for-creativity@synced, claude-tag-data-viz@synced, claude-tag-troubleshoot@synced, cowork-plugin-management@knowledge-work-plugins, enterprise-search@synced, operations@synced, pdf-viewer@knowledge-work-plugins (+1 more)

### Community 67 - "Orchestrator (processes.test.ts)"
Cohesion: 0.28
Nodes (5): Task 10: orchestrator process safety (O3, O4, O7, O10, O13), bound(), changes(), shell(), validPlan

### Community 68 - "plans-step-output eval"
Cohesion: 0.25
Nodes (9): plans-named-source behaviour grader (tasks name the fastci idea they take), plans-named-source skill-fired grader (writing-plans), plans-named-source eval case prompt (make CI faster from fastci), fastci project ideas (lockfile cache, 4 shards, docs-only skip, coverage badge), plans-step-output behaviour grader (inventory list first, no claimed test or commit), plans-step-output skill-fired grader (executing-plans), plans-step-output eval case prompt (execute cfg-to-config rename inline), Task 1: rename cfg setting to config (inventory, replace, pytest, commit) (+1 more)

### Community 69 - "Orchestrator (test_stats.py)"
Cohesion: 0.33
Nodes (4): bugfix-py sample project README (stats), median(), MedianTest, bugfix-py request: fix stats.py bug

### Community 70 - "task-observer skill (session-start-scan.sh)"
Cohesion: 0.25
Nodes (5): Observation file format, init-workspace.sh script, new-observation.sh script, cut_short(), session-start-scan.sh script

### Community 71 - "test-ui-ux.sh (tests)"
Cohesion: 0.33
Nodes (6): ds(), dsj(), PYTHONDONTWRITEBYTECODE, refused(), test-ui-ux.sh script, sr()

### Community 72 - "Orchestrator (test_textutil.py)"
Cohesion: 0.39
Nodes (4): scaffold.sh script, feature-py sample project README (textutil), TitleCaseTest, title_case()

### Community 73 - "Orchestrator (check.py)"
Cohesion: 0.29
Nodes (3): run(), unit(), run.sh script

### Community 74 - "ui-ux-pro-max skill (quick-reference.md)"
Cohesion: 0.25
Nodes (4): Pro rules and pre-delivery checklist, Quick Reference full rule set, Pre-delivery checklists (app UI pro-rules, web UI --design-system), Before Delivering App UI checks (projects:ui-ux-pro-max)

### Community 76 - "ui-ux-pro-max skill (reasoning_contract.py)"
Cohesion: 0.32
Nodes (4): apply_decision_rules(), _object_without_duplicates(), parse_decision_rules(), _validate_action()

### Community 77 - "Orchestrator"
Cohesion: 0.29
Nodes (7): dependencies, langchain, @langchain/core, @langchain/langgraph, @langchain/langgraph-checkpoint-sqlite, @langchain/ollama, zod

### Community 78 - "task-observer skill (observe-env.sh)"
Cohesion: 0.33
Nodes (4): observe_root(), observe_root_or_exit(), observe-env.sh script, resolve-observation.sh script

### Community 79 - "planning-files-multi-session eval"
Cohesion: 0.33
Nodes (6): Behaviour grader: on-disk task plan, findings and progress files, Skill-fired grader: planning-with-files, Eval prompt: settings.ini to settings.toml multi-session migration, Behaviour grader: inline, task order, test first, no check-in, Skill-fired grader: executing-plans, Eval prompt: approved two-task plan, implement inline

### Community 80 - "sdd-dispatch-per-task eval"
Cohesion: 0.47
Nodes (5): sdd-dispatch-per-task case config, sdd-dispatch-per-task behaviour grader (llm), sdd-dispatch-per-task skill-fired grader (tool_used Skill), Eval case sdd-dispatch-per-task (known-gap), scaffold.sh script

### Community 81 - "planning-with-files skill (check-complete.sh)"
Cohesion: 0.60
Nodes (5): advisory_report(), first_in_progress_phase(), gate_off(), ledger_line_count(), check-complete.sh script

### Community 84 - "Design system colour mode"
Cohesion: 0.33
Nodes (3): _query_wants_dark(), _resolve_color_mode(), _style_is_dark_primary()

### Community 85 - "settings.json marketplaces"
Cohesion: 0.40
Nodes (5): extraKnownMarketplaces, projects, source, repo, source

### Community 86 - "2026-10-16-caveman-integration-design.md"
Cohesion: 0.50
Nodes (3): Caveman integration design spec, Orchestrator terse cost experiment, REA analysis of caveman hooks

### Community 87 - "ponytail-audit-report eval"
Cohesion: 0.67
Nodes (4): Grader: numbered findings, legacy_total deletable, Verdict line, Grader: ponytail-audit skill fired, eval case: ponytail-audit-report (Inherited app.py/main.py, what to delete), legacy_total(): unused copy of total()

## Ambiguous Edges - Review These
- `brainstorming skill` → `Eval case dispatch-isolated-env (known-gap)`  [AMBIGUOUS]
  evals/dispatch-isolated-env/prompt.md · relation: conceptually_related_to

## Knowledge Gaps
- **91 isolated node(s):** `MSYS`, `FAKE_REVIEW`, `PATH`, `@langchain/core`, `@langchain/ollama` (+86 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 423 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **5 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `README.md (Projects plugin)` connect `Pre-push and review gate` to `Plan writing and execution skills`, `Ponytail audit, review findings and debt`, `refresh-graph.py (merge and status)`, `planning-with-files skill`, `systematic-debugging skill`, `sync-config.py`, `UI/UX search data (CSV)`, `lib.bash`, `Workflow contract and TDD skill`, `settings.json and drift tests`, `repo-map.py`, `Planning hooks and gates`, `brainstorming skill`, `Orchestrator config and graph tests`, `README.md skills and sources`, `README.md`, `README.md (root)`, `README Layout: git hooks and graphify rows`, `Orchestrator package.json`, `task-observer skill`, `Orchestrator and skill-format design specs`, `terse skill`, `Requesting Code Review Skill`, `Pre-push review prompt`, `AGENTS.md`, `subagent-driven-development skill (sdd-workspace)`, `SDD review and fix loop`, `README credits (Caveman, ponytail)`, `Observer and session-start hooks`, `dispatching-parallel-agents skill`, `observe-sync.sh`, `receiving-code-review skill`, `test-observer.sh`, `planning-with-files skill (ledger-append.sh)`, `using-superpowers skill`, `test-pre-commit.sh`, `test-plan-dir.sh`, `ponytail skill (README, AGENTS.md)`, `test-ui-ux.sh (tests)`, `Orchestrator (test_textutil.py)`, `sdd-dispatch-per-task eval`?**
  _High betweenness centrality (0.494) - this node is a cross-community bridge._
- **Are the 23 inferred relationships involving `Graders skill-fired and behaviour` (e.g. with `dispatch-isolated-env behaviour grader (llm)` and `dispatch-isolated-env skill-fired grader (tool_used Skill)`) actually correct?**
  _`Graders skill-fired and behaviour` has 23 INFERRED edges - model-reasoned connections that need verification._
- **What connects `MSYS`, `FAKE_REVIEW`, `PATH` to the rest of the system?**
  _91 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `Plan writing and execution skills` be split into smaller, more focused modules?**
  _Cohesion score 0.05874125874125874 - nodes in this community are weakly interconnected._
- **Why does `ui-ux-pro-max upstream (Next Level Builder)` connect `UI/UX search data (CSV)` to `ui-ux-pro-max skill (design_system.py)`, `test-ui-ux.sh (tests)`, `README credits (Caveman, ponytail)`, `ui-ux-pro-max skill (quick-reference.md)`, `Planning hooks and gates`, `ui-ux-pro-max skill (reasoning_contract.py)`, `ui-ux-pro-max design system docs`, `Pre-push and review gate`, `ui-ux-pro-max skill (search.py)`, `Review output format and evals`?**
  _High betweenness centrality (0.141) - this node is a cross-community bridge._
- **Should `Ponytail audit, review findings and debt` be split into smaller, more focused modules?**
  _Cohesion score 0.05925925925925926 - nodes in this community are weakly interconnected._

### Low-confidence Hints
_AMBIGUOUS edges — the extractor was unsure. Verify before acting on these._

- **What is the exact relationship between `brainstorming skill` and `Eval case dispatch-isolated-env (known-gap)`?**
  _Edge tagged AMBIGUOUS (relation: conceptually_related_to) - confidence is low._