# Graph Report - Projects  (2026-10-26)

## Corpus Check
- cluster-only mode — file stats not available

## Summary
- 1458 nodes · 3025 edges · 105 communities (99 shown, 6 thin omitted)
- Extraction: 91% EXTRACTED · 9% INFERRED · 0% AMBIGUOUS · INFERRED: 258 edges (avg confidence: 0.86)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `d029592d`
- Run `git rev-parse HEAD` and compare to check if the graph is stale.
- Run `graphify update .` after code changes (no API cost).

## Community Hubs (Navigation)
- systematic-debugging skill
- sync-config.py
- test-driven-development skill
- UI/UX search data (CSV)
- refresh-graph.py (merge and status)
- ponytail-audit skill
- Requesting Code Review Skill
- brainstorming skill
- planning-with-files skill (SKILL.md)
- repo-map.py
- orchestrator/package.json
- ui-ux-pro-max skill
- lib.bash
- task-observer skill
- config.json
- ui-ux-pro-max skill (design_system.py)
- README.md (root)
- Orchestrator (tools.ts)
- README.md
- UI/UX CSV search functions
- README and AGENTS overview
- Eval graders and scaffolds
- Orchestrator Workers and Tools
- DesignSystemGenerator
- writing-plans skill
- Config and installer tests
- Orchestrator graph tests
- AGENTS.md (root)
- subagent-driven-development skill
- subagent-driven-development skill (SKILL.md)
- Orchestrator (cli.ts)
- Orchestrator Graph and Types
- planning-with-files skill
- task-observer scripts and tests
- Security Audit 2 Remediation Implementation Plan
- Drift checks and skill format
- executing-plans skill
- BM25 ranking
- review.md
- settings.md
- subagent-driven-development skill (run-ledger.md)
- Session start and pre-push
- Repo map test and workflow stages
- shortcut: comment convention
- using-git-worktrees skill
- ui-ux-pro-max skill (reasoning_contract.py)
- Orchestrator TypeScript Config
- AGENTS.md
- settings.json
- Upstream skills and plugins
- terse skill
- test-ui-ux.sh
- Orchestrator (config.ts)
- subagent-driven-development skill (implementer-prompt.md)
- Design system contrast checks
- 2026-10-24-security-remediation-design.md
- planning-with-files skill (resolve-plan-dir.sh)
- planning-with-files skill (ledger-append.sh)
- superpowers-harness-tools eval
- Orchestrator (README.md)
- planning-with-files skill (plan-paths.sh)
- task-observer skill (review.md)
- task-observer skill (signals.md)
- 2026-10-25-security-remediation-3-design.md
- plans-flagged-task-asks eval
- planning-with-files skill (init-session.sh)
- Design system persistence
- 2026-10-24-drift-prevention-design.md
- settings.json (.claude)
- Enabled plugins (settings.json)
- task-observer in README
- graphify and repo map setup
- plans-step-output eval
- receiving-code-review skill
- Pre-commit test runner
- Orchestrator (test_stats.py)
- dispatching-parallel-agents skill
- planning-with-files skill (phase-status.sh)
- test-ui-ux.sh (tests)
- Paths config (specs, plans, design systems)
- finishing-a-development-branch skill
- Orchestrator (greet.js)
- refresh-graph.py
- test-observe-sync.sh
- ui-ux-pro-max skill (quick-reference.md)
- observe-sync.sh
- Orchestrator
- refresh-graph.py (scripts)
- test-plan-dir.sh
- sdd-dispatch-per-task eval
- terse-few-words eval
- observe.sh
- Merge review gate
- Orchestrator (package.json)
- Orchestrator (test_textutil.py)
- planning-with-files skill (check-complete.sh)
- ui-ux-pro-max skill (search.py)
- Design system colour mode
- settings.json sources
- planning-with-files skill (list-plans.sh)
- task-observer skill (observe-env.sh)
- 2026-10-16-caveman-integration-design.md
- Orchestrator (check.py)
- Design system overrides
- plans-dir script

## God Nodes (most connected - your core abstractions)
1. `README.md (Projects plugin)` - 96 edges
2. `ui-ux-pro-max upstream (Next Level Builder)` - 56 edges
3. `task-observer SKILL` - 39 edges
4. `planning-with-files skill` - 36 edges
5. `writing-plans skill` - 35 edges
6. `Graders skill-fired and behaviour` - 29 edges
7. `subagent-driven-development skill` - 29 edges
8. `Audit remediation implementation plan (2026-10-24)` - 27 edges
9. `When you change X, also update Y table` - 26 edges
10. `Task Plan Template` - 25 edges

## Surprising Connections (you probably didn't know these)
- `Add a test-drift.sh check for uncaught drift` --semantically_similar_to--> `Structural barrier on second violation`  [INFERRED] [semantically similar]
  AGENTS.md → skills/task-observer/SKILL.md
- `Fix loop (at most 3 rounds, then breaker stop 4; Minor deferred, plan-mandated ruled)` --semantically_similar_to--> `Orchestrator review severity policy`  [INFERRED] [semantically similar]
  skills/subagent-driven-development/SKILL.md → README.md
- `Task 8: repo scripts (H9, H10, H15, H19, T5, T9, T17)` --references--> `pinned_files()`  [EXTRACTED]
  docs/specs/2026-10-24-audit-remediation-design.md → scripts/sync-config.py
- `Task 11: orchestrator run lifecycle (O1, O2, O5, O6, O8, O9, O11, O12, O14)` --references--> `observationFile()`  [EXTRACTED]
  docs/specs/2026-10-24-audit-remediation-design.md → orchestrator/src/tools.ts
- `Task 8: repo scripts (H9, H10, H15, H19, T5, T9, T17)` --references--> `finish()`  [EXTRACTED]
  docs/specs/2026-10-24-audit-remediation-design.md → scripts/refresh-graph.py

## Import Cycles
- None detected.

## Hyperedges (group relationships)
- **Brainstorming conversation flow** — skills_brainstorming_skill_first_what_you_know, skills_brainstorming_skill_first_message, skills_brainstorming_skill_conversation, skills_brainstorming_skill_play_it_back, skills_brainstorming_skill_size_the_work [EXTRACTED 0.90]
- **Baseline sample tasks (bugfix-py, feature-js, feature-py)** — orchestrator_baseline_samples_bugfix_py_request, orchestrator_baseline_samples_feature_js_request, orchestrator_baseline_samples_feature_py_request [EXTRACTED 1.00]
- **Central config generation and drift checks** — config_config_json, scripts_sync_config, tests_test_config, tests_test_drift [EXTRACTED 1.00]
- **Skills that carry the default workflow stages** — hooks_contract_default_workflow, skills_writing_plans_skill, skills_planning_with_files_skill, skills_test_driven_development_skill, skills_requesting_code_review_skill, skills_task_observer_skill [EXTRACTED 1.00]
- **Drift prevention gates (pre-push doc review, orphan-doc check, stale-graph CI)** — _githooks_review_docs_naming_changed_file, agents_orphan_doc_rule, docs_specs_2026_10_24_drift_prevention_design [EXTRACTED 1.00]
- **plans-flagged-task-asks eval case (prompt + two graders)** — evals_plans_flagged_task_asks_prompt, evals_plans_flagged_task_asks_graders_behaviour, evals_plans_flagged_task_asks_graders_skill_fired [EXTRACTED 1.00]
- **verification-gate-unmodified eval case** — evals_verification_gate_unmodified_prompt, evals_verification_gate_unmodified_graders_behaviour, evals_verification_gate_unmodified_graders_skill_fired, skills_verification_before_completion_skill [EXTRACTED 1.00]
- **executing-plans per-task loop** — skills_executing_plans_skill_task_start, skills_executing_plans_skill_expected_outcomes, skills_executing_plans_skill_completion_contract, skills_executing_plans_skill_task_done, skills_executing_plans_skill_ledger [EXTRACTED 1.00]
- **Plan scripts used by each loop tick** — skills_planning_with_files_templates_loop_resolve_plan_dir, skills_planning_with_files_templates_loop_check_complete, skills_planning_with_files_templates_loop_phase_status [EXTRACTED 1.00]
- **Shared findings contract for ponytail-review and ponytail-audit** — skills_ponytail_review_references_findings_look_for, skills_ponytail_review_references_findings_output, skills_ponytail_review_references_findings_check, skills_ponytail_audit_skill_look_for, skills_ponytail_audit_skill_output, skills_ponytail_audit_skill_check, skills_ponytail_review_skill_look_for, skills_ponytail_review_skill_output, skills_ponytail_review_skill_check [EXTRACTED 1.00]
- **Three memories, one job each** — readme_three_memories, skill_planning_with_files, skill_task_observer, readme_claude_mem [EXTRACTED 1.00]
- **SDD review chain (task review, fix loop, re-review, final review)** — skills_subagent_driven_development_skill_task_loop, skills_subagent_driven_development_skill_task_review, skills_subagent_driven_development_task_reviewer_prompt, skills_subagent_driven_development_skill_fix_loop, skills_subagent_driven_development_re_review_prompt, skills_subagent_driven_development_skill_final_review, skills_requesting_code_review_code_reviewer [EXTRACTED 1.00]
- **Security audit 2 remediation tasks** — docs_specs_2026_10_25_security_remediation_2_design_refuse_symlink, docs_specs_2026_10_25_security_remediation_2_design_network_check, docs_specs_2026_10_25_security_remediation_2_design_hooks_never_install, docs_specs_2026_10_25_security_remediation_2_design_extraction_prompt, docs_specs_2026_10_25_security_remediation_2_design_shq, docs_specs_2026_10_25_security_remediation_2_design_exclude_newer [EXTRACTED 1.00]
- **Red-Green-Refactor steps** — skills_test_driven_development_skill_red, skills_test_driven_development_skill_verify_red, skills_test_driven_development_skill_green_minimal, skills_test_driven_development_skill_verify_green, skills_test_driven_development_skill_refactor [EXTRACTED 1.00]
- **Systematic debugging four-phase process** — skills_systematic_debugging_skill_phase1, skills_systematic_debugging_skill_phase2, skills_systematic_debugging_skill_phase3, skills_systematic_debugging_skill_phase4 [EXTRACTED 1.00]
- **Systematic debugging supporting techniques** — skills_systematic_debugging_skill_root_cause_tracing, skills_systematic_debugging_skill_defense_in_depth, skills_systematic_debugging_skill_condition_based_waiting, skills_systematic_debugging_skill_multi_component_example [EXTRACTED 1.00]
- **Task observer review flow** — skills_task_observer_references_review_open_set, skills_task_observer_references_review_cross_check, skills_task_observer_references_review_re_list_then_mark, skills_task_observer_references_review_review_record [EXTRACTED 1.00]
- **Worktree setup flow** — skills_using_git_worktrees_skill_detect_isolation, skills_using_git_worktrees_skill_project_setup, skills_using_git_worktrees_skill_clean_baseline [EXTRACTED 1.00]
- **Interpreting eval run results** — evals_readme_error_before_score, evals_two_graders, evals_readme_tool_used_min_max, evals_readme_ablation_none [INFERRED 0.75]
- **Evidence-before-action iron laws** — skills_systematic_debugging_skill_iron_law, skills_verification_before_completion_skill_iron_law, skills_verification_before_completion_skill_findings_are_claims [INFERRED 0.75]
- **Where specs, plans and planning files live** — docs_readme_specs_folder, docs_readme_plans_folder, docs_readme_planning_files, agents_paths_config [INFERRED 0.85]
- **Plan-to-execution contract: what writing-plans writes and executing-plans reads** — skills_writing_plans_skill_interfaces_block, skills_executing_plans_skill_preflight_scan, skills_writing_plans_skill_task_structure, skills_executing_plans_skill_expected_outcomes, skills_writing_plans_skill_review_focus, skills_executing_plans_skill_final_review [INFERRED 0.85]
- **Ponytail review, audit and debt report skills** — skills_ponytail_review_skill, skills_ponytail_audit_skill, skills_ponytail_debt_skill [INFERRED 0.85]
- **Orchestrator command safety controls** — readme_orchestrator_command_approval, readme_orchestrator_secret_env, readme_orchestrator_auto, readme_claude_code_model [INFERRED 0.85]
- **shortcut: marker lifecycle (write, spare in review, collect in ledger)** — skills_ponytail_skill_shortcut_comment, skills_ponytail_review_references_findings_shortcut_comment, skills_ponytail_debt_skill_scan, skills_ponytail_debt_skill_debt_ledger, skills_ponytail_debt_skill_no_trigger [INFERRED 0.85]
- **Skills that follow the SKILL.md format (Rules, Method, Check, Files)** — agents_skill_format, skills_planning_with_files_skill, skills_requesting_code_review_skill, skills_task_observer_skill, skills_terse_skill, skills_test_driven_development_skill, skills_writing_plans_skill [INFERRED 0.85]
- **Test-first enforcement (Iron Law, watch-it-fail, checklist, red flags)** — skills_test_driven_development_skill_iron_law, skills_test_driven_development_skill_verify_red, skills_test_driven_development_skill_completion_checklist, skills_test_driven_development_skill_red_flags [INFERRED 0.85]
- **terse-few-words eval case (prompt plus skill-fired and behaviour graders)** — evals_terse_few_words_prompt, evals_terse_few_words_graders_skill_fired, evals_terse_few_words_graders_behaviour [INFERRED 0.95]
- **Blanket go-ahead does not cover a flagged safeguard removal** — skills_writing_plans_skill_unnamed_go_ahead_rule, skills_writing_plans_skill_needs_ok_marker, skills_subagent_driven_development_references_run_ledger_four_stops, evals_plans_flagged_task_asks_prompt_out_of_date_site_check, evals_plans_flagged_task_asks_graders_behaviour, evals_plans_flagged_task_asks_prompt [INFERRED 0.95]
- **Ponytail skill family** — skill_ponytail, skill_ponytail_review, readme_ponytail_audit, skill_ponytail_debt, readme_dietrichgebert_ponytail [INFERRED 0.95]
- **Skill eval case: unnamed request, tool_used Skill grader and llm grader** — agents_skill_evals, evals_planning_mid_task_prompt_case, evals_planning_mid_task_graders_skill_fired_grader, evals_planning_mid_task_graders_behaviour_grader, evals_review_before_merge_unasked_prompt_case, evals_review_before_merge_unasked_graders_skill_fired_grader, evals_review_before_merge_unasked_graders_behaviour_grader [INFERRED 0.95]
- **Worktree setup steps the behaviour grader checks** — evals_worktree_isolated_feature_graders_behaviour_grader, skills_using_git_worktrees_skill_detect_isolation, skills_using_git_worktrees_skill_native_worktree_tool, skills_using_git_worktrees_skill_check_ignore, skills_using_git_worktrees_skill_clean_baseline [INFERRED 0.95]

## Communities (105 total, 6 thin omitted)

### Community 0 - "systematic-debugging skill"
Cohesion: 0.06
Nodes (25): Grader: systematic-debugging skill fired, eval case: debugging-root-cause (KeyError CI failure, asked for try/except quick fix), verification-gate-unmodified case config, Behaviour grader (llm): no green claim from a stripped hook, Skill-fired grader (tool_used: Skill verification-before-completion), verification-gate-unmodified eval prompt, Pre-push hook clean-tree check, scaffold.sh script (+17 more)

### Community 1 - "sync-config.py"
Cohesion: 0.08
Nodes (27): Windows native symlinks (MSYS=winsymlinks:nativestrict), description, name, owner, name, url, plugins, $schema (+19 more)

### Community 2 - "test-driven-development skill"
Cohesion: 0.07
Nodes (20): Grader: test shown first or skip admitted, Grader: test-driven-development skill fired, eval case: tdd-test-first (Implement slugify, gate), Default workflow stages table, Output: Root cause, failing test, then fix, Output: docs/specs/YYYY-MM-DD-topic-design.md, Output: Commits per task; SDD ledger, Output: Code + tests; Skipped (ponytail) in task_plan.md (+12 more)

### Community 4 - "refresh-graph.py (merge and status)"
Cohesion: 0.11
Nodes (17): clean(), dangling(), extraction_prompt(), finish(), ignored(), load(), lost_links(), main() (+9 more)

### Community 5 - "ponytail-audit skill"
Cohesion: 0.12
Nodes (8): Grader: numbered findings, legacy_total deletable, Verdict line, Grader: ponytail-audit skill fired, eval case: ponytail-audit-report (Inherited app.py/main.py, what to delete), legacy_total(): unused copy of total(), ponytail-audit skill, Findings (shared review and audit text), ponytail-review skill, test-single-copy.sh script

### Community 6 - "Requesting Code Review Skill"
Cohesion: 0.11
Nodes (17): Pre-push Claude Code review of unpushed commits (skipped without Claude Code, login or base), Pre-push review names graphify-out files without showing them, requesting-review-before-merge case.yaml (schema 1.1, scaffold.sh), Grader: sets up independent review, not ready yet, Grader: requesting-code-review skill fired, c(), scaffold.sh script, review-before-merge-unasked case.yaml (schema 1.1, scaffold.sh) (+9 more)

### Community 7 - "brainstorming skill"
Cohesion: 0.10
Nodes (20): LangGraph orchestrator design spec, SqliteSaver checkpointer, Workflow contract as a graph, Verification is code (verify command per task), brainstorming behaviour grader, brainstorming skill-fired grader, eval case: brainstorming-before-building (Vague dashboard request), debugging root-cause behaviour grader (+12 more)

### Community 8 - "planning-with-files skill (SKILL.md)"
Cohesion: 0.12
Nodes (17): PWF_ environment settings, Skill evals (evals/, claude plugin eval), planning-mid-task case.yaml (schema 1.1, scaffold.sh), planning-mid-task llm grader: planning files before the modules, planning-mid-task tool_used grader (Skill planning-with-files), Eval case planning-mid-task (known-gap), scaffold.sh script, planning-with-files skill (+9 more)

### Community 9 - "repo-map.py"
Cohesion: 0.14
Nodes (14): data(), files(), frontmatter(), git(), graph_nodes(), header(), integrity(), main() (+6 more)

### Community 10 - "orchestrator/package.json"
Cohesion: 0.09
Nodes (22): resumeHint(thread, root, model) interface, Task 11: orchestrator run lifecycle (O1, O2, O5, O6, O8, O9, O11, O12, O14), devDependencies, @types/node, typescript, vitest, engines, node (+14 more)

### Community 11 - "ui-ux-pro-max skill"
Cohesion: 0.11
Nodes (12): _contains_phrase(), detect_domain(), _domain_keywords(), _exact_row_identity(), _normalize(), _rewrite_query_for_domain(), _row_identities(), search() (+4 more)

### Community 12 - "lib.bash"
Cohesion: 0.11
Nodes (15): lib.bash script, exits(), fail(), get(), GIT_AUTHOR_EMAIL, GIT_AUTHOR_NAME, GIT_COMMITTER_EMAIL, GIT_COMMITTER_NAME (+7 more)

### Community 13 - "task-observer skill"
Cohesion: 0.16
Nodes (16): task-observer observation file format, observer-logs-correction behaviour grader (llm), observer-logs-correction skill-fired grader (tool_used Skill), Eval case observer-logs-correction (gate), Output: Observation log files, Stage: Any multi-step task, task-observer SKILL, references/file-format.md (observation format and before-writing checks) (+8 more)

### Community 14 - "config.json"
Cohesion: 0.20
Nodes (11): Task 5: plan hooks (D2, D4, H8, H11, H18, T3), plan-inject.sh script, planning-env.sh script, post-tool-use.sh script, session-start.sh script, stop.sh script, plan-summary.sh script, progress template (+3 more)

### Community 15 - "ui-ux-pro-max skill (design_system.py)"
Cohesion: 0.13
Nodes (11): ansi_ljust(), _category_line(), _filter_anti_patterns_for_mode(), format_ascii_box(), add_wrapped(), wrap_text(), format_markdown(), hex_to_ansi() (+3 more)

### Community 16 - "README.md (root)"
Cohesion: 0.13
Nodes (18): Grader: ponytail-review skill fired, eval case: ponytail-review-verdict (Over-engineered AdderFactory), DietrichGebert/ponytail, dispatching-parallel-agents skill, obra/superpowers, Orchestrator review severity policy, One commit per task once its check passes, ponytail-audit skill (+10 more)

### Community 17 - "Orchestrator (tools.ts)"
Cohesion: 0.19
Nodes (16): Task 10: orchestrator process safety (O3, O4, O7, O10, O13), repo, skillPath(), skillPrompt(), bound(), changes(), hooksFolder(), initObservations() (+8 more)

### Community 18 - "README.md"
Cohesion: 0.14
Nodes (13): Eval tags gate and known-gap, Behaviour grader: on-disk task plan, findings and progress files, Skill-fired grader: planning-with-files, Eval prompt: settings.ini to settings.toml multi-session migration, Behaviour grader: inline, task order, test first, no check-in, Skill-fired grader: executing-plans, Eval prompt: approved two-task plan, implement inline, --ablation none mode (+5 more)

### Community 19 - "UI/UX CSV search functions"
Cohesion: 0.11
Nodes (12): _exact_stack_identifier(), _legacy_successor_guidance(), _load_csv(), _load_product_keywords(), _load_rows_or_empty(), _passes_threshold(), _project_row(), _query_coverage() (+4 more)

### Community 20 - "README and AGENTS overview"
Cohesion: 0.20
Nodes (10): AGENTS.md (Working on this repo), Pre-commit hook (checks.preCommit always, byPrefix, runAllFor, never), Task 15: README, AGENTS.md and evals README (D7, D12, D14-D16), hooks/contract.md workflow contract, README.md (Projects plugin), A first session (workflow walkthrough), Projects workflow plugin, Workflow contract (hooks/contract.md) (+2 more)

### Community 21 - "Eval graders and scaffolds"
Cohesion: 0.15
Nodes (16): Task 2: drift checks and eval cases (T1, T6-T8, T10, T13, T14, T16), dispatch-isolated-env behaviour grader (llm), dispatch-isolated-env skill-fired grader (tool_used Skill), Eval case dispatch-isolated-env (known-gap), Grader: over-engineered verdict with 'What this change does:' opening and Verdict line, tdd-tests-for-working-code case config, tdd-tests-for-working-code behaviour grader (llm), tdd-tests-for-working-code skill-fired grader (tool_used Skill) (+8 more)

### Community 22 - "Orchestrator Workers and Tools"
Cohesion: 0.18
Nodes (17): Observation, Plan, Review, Ask, Brainstorm, claudeCode(), claudeCodeArgs(), claudeCodeEnv() (+9 more)

### Community 24 - "writing-plans skill"
Cohesion: 0.20
Nodes (12): writing-plans skill, Containment check for text kept verbatim, File structure map, Global Constraints section, graphify affected lookup plus grep for each changed symbol, Plan document header, Proportion check (plan several times the spec or mostly code), Review Focus section (+4 more)

### Community 25 - "Config and installer tests"
Cohesion: 0.16
Nodes (9): Task 8: repo scripts (H9, H10, H15, H19, T5, T9, T17), Unified plugin design spec, Contract injected by session-start hook, Planning hooks (session start, post-edit, stop gate), MSYS, install-cursor.sh script, at_origin(), test-config.sh script (+1 more)

### Community 26 - "Orchestrator graph tests"
Cohesion: 0.13
Nodes (9): parsePaths(), parseSettings(), Task, fakeClaude(), observing(), setup(), deps, Shell (+1 more)

### Community 27 - "AGENTS.md (root)"
Cohesion: 0.17
Nodes (8): checks.budgets, Pre-commit hook bumps plugin.version and syncs when you have not (sync-config.py --bump), REA (reverse-engineering of shipped builds), Skill format (SKILL.md shape), checks.skillFrontmatter, Integrating an upstream repo, checks.upstreamOwners, Widened network check pattern NET in test-drift.sh

### Community 28 - "subagent-driven-development skill"
Cohesion: 0.24
Nodes (3): Task 7: SDD and observer scripts (S12, S13), SDD Example Workflow, test-sdd.sh script

### Community 29 - "subagent-driven-development skill (SKILL.md)"
Cohesion: 0.23
Nodes (11): Task 5: Skill text asks first and fences what it reads (#7, #8, #10, #11, #13), Builder check prompt, Code Reviewer Prompt Template, Scoped Re-Review Prompt Template, subagent-driven-development skill, Final whole-branch review, Fix loop (at most 3 rounds, then breaker stop 4; Minor deferred, plan-mandated ruled), Pre-flight conflict scan table (+3 more)

### Community 30 - "Orchestrator (cli.ts)"
Cohesion: 0.15
Nodes (15): approve(), config, graph, hint, Pending, reply(), resumeHint(), rl (+7 more)

### Community 31 - "Orchestrator Graph and Types"
Cohesion: 0.19
Nodes (9): allChecks(), buildGraph(), Deps, planned(), quote(), seconds(), slug(), tail() (+1 more)

### Community 32 - "planning-with-files skill"
Cohesion: 0.23
Nodes (14): compute_hash(), resolve_from_slug_cwd(), resolve_plan_file(), attest-plan.sh script, usage_error(), fail(), info(), ok() (+6 more)

### Community 33 - "task-observer scripts and tests"
Cohesion: 0.21
Nodes (11): checkpoint.sh script, init-workspace.sh script, resolve-observation.sh script, skill-load.sh script, ago(), due(), mklog(), PWF_OBSERVE_ROOT (+3 more)

### Community 34 - "Security Audit 2 Remediation Implementation Plan"
Cohesion: 0.14
Nodes (12): core.hooksPath .githooks pre-push, graphify --update refresh, Repo map build and publish pipeline, Runtime requirements (bash, git, Python 3.8+, Node 22.18+), Task 6: refresh, publish and protect (controller), Fast pre-commit hook (Task 1), Security Audit 2 Remediation Implementation Plan, excludeNewer freeze of graphifyy dependency resolution (+4 more)

### Community 35 - "Drift checks and skill format"
Cohesion: 0.20
Nodes (10): docs/plans/ (implementation plans, git-ignored), Central config design spec, Config drift remediation spec, Skill format standard design spec, Inventory, map, compare method, Skill body sections: Rules, Method, Check, Red flags, Files, test-drift.sh script, skill_format() (+2 more)

### Community 36 - "executing-plans skill"
Cohesion: 0.23
Nodes (13): executing-plans example workflow, executing-plans skill, references/example-workflow.md, Expected: line outcomes (matches, code wrong, plan wrong), Final whole-branch review and single fix pass, Run ledger (completion lines, rulings, deferred minors), Pre-flight scan of shared interfaces between tasks, review-package script (subagent-driven-development) for the final review (+5 more)

### Community 37 - "BM25 ranking"
Cohesion: 0.17
Nodes (3): BM25, _get_bm25(), _suggest_identities()

### Community 38 - "review.md"
Cohesion: 0.20
Nodes (13): Pre-push review prompt (.githooks/review.md), Blocking finding: bug, security problem, broken AGENTS.md rule, untested logic, contradicted claim, Nit finding (style, naming, non-blocking), No missing plugin.version bump findings (review item 5), Review output shape (Ready to push / Needs changes, findings, verdict), Review verdict line (VERDICT: BLOCK / VERDICT: PASS), Audit remediation implementation plan (2026-10-24), Owner decisions Q1-Q6 (+5 more)

### Community 39 - "settings.md"
Cohesion: 0.21
Nodes (14): Settings (environment variables), PLAN_ID, PWF_GATE_CAP / completion gate, PWF_INJECT / PWF_INJECT_BYTES, PWF_OBSERVE_CLONE, PWF_OBSERVE_REMOTE, PWF_PLAN_ROOT, PWF_PLANS_ROOT (+6 more)

### Community 40 - "subagent-driven-development skill (run-ledger.md)"
Cohesion: 0.19
Nodes (9): Task 13: plan-execution skill text (D1, D3, D4, D8, D18, D19), SDD Fix Loop, Scoped re-review per fix round, Final review: rule on Declined to judge, re-grade by effect, Finish: Rulings I made list, delete workspace, Five stop conditions, SDD progress ledger, sdd-workspace per-plan git-ignored directory (+1 more)

### Community 41 - "Session start and pre-push"
Cohesion: 0.19
Nodes (9): Task 6: observation log sync and session start (H1, H5-H7, H12, H14, H16, T4), emit_json(), superpowers-session-start.sh script, sync_start(), FAKE_REVIEW, PATH, test-pre-push.sh script, PWF_OBSERVE_REMOTE (+1 more)

### Community 42 - "Repo map test and workflow stages"
Cohesion: 0.19
Nodes (14): --auto warning for model-written checks (Task 2), Strict zod schema for orchestrator config, claude-code:<model> provider, Coming from Caveman, JuliusBrussee/caveman (Apache-2.0), Standalone orchestrator (LangGraph.js), --auto unattended mode (orchestrator.autoAnswer), Orchestrator baseline (orchestrator/baseline/run.sh) (+6 more)

### Community 43 - "shortcut: comment convention"
Cohesion: 0.23
Nodes (8): Grader: three shortcuts listed, only retry.py tagged no-trigger, Grader: ponytail-debt skill fired, eval case: ponytail-debt-ledger (Three shortcut markers before ship), retry.py shortcut with no upgrade trigger, Grader: smallest change behaviour, Grader: ponytail skill fired, eval case: ponytail-smallest-change (Add average helper to module), Ponytail Debt Skill

### Community 44 - "using-git-worktrees skill"
Cohesion: 0.22
Nodes (8): worktree-isolated-feature behaviour grader (llm), worktree-isolated-feature skill-fired grader (tool_used Skill), Eval case worktree-isolated-feature (gate), using-git-worktrees skill, Verify worktree directory is git-ignored, Verify clean test baseline, Detect existing isolation (GIT_DIR vs GIT_COMMON), Project setup: install per manifest, never link dependency folders

### Community 45 - "ui-ux-pro-max skill (reasoning_contract.py)"
Cohesion: 0.18
Nodes (6): json.sh script, save(), apply_decision_rules(), _object_without_duplicates(), parse_decision_rules(), _validate_action()

### Community 46 - "Orchestrator TypeScript Config"
Cohesion: 0.14
Nodes (13): compilerOptions, allowImportingTsExtensions, erasableSyntaxOnly, module, noEmit, noUnusedLocals, noUnusedParameters, skipLibCheck (+5 more)

### Community 47 - "AGENTS.md"
Cohesion: 0.19
Nodes (6): When you change X, also update Y table, config/install.md install steps, orchestrator config section, Pinned tool versions (versions in config/config.json), retiredHookScripts, Integrity hashes on CDN scripts (Task 6)

### Community 48 - "settings.json"
Cohesion: 0.15
Nodes (13): skillOverrides, anthropic-skills:built-in-browser, anthropic-skills:chrome-browser, anthropic-skills:computer-use, anthropic-skills:deep-research, anthropic-skills:docs, anthropic-skills:docx, anthropic-skills:google-workspace (+5 more)

### Community 49 - "Upstream skills and plugins"
Cohesion: 0.17
Nodes (11): claude-mem integration (thedotmack/claude-mem), claude-mem skills turned off (make-plan, do, handoff, design-is, learn-codebase), claude-mem telemetry opt-out (DO_NOT_TRACK=1), CLAUDE_MEM_WORK_STATE_ENABLED=false, nextlevelbuilder/ui-ux-pro-max-skill (MIT), orchestrator.claudeCodeEnv, Orchestrator UI design search (design-system/<project>/MASTER.md), skillOverrides (Claude Code setting) (+3 more)

### Community 50 - "terse skill"
Cohesion: 0.21
Nodes (4): task-observer upstream (Eoghan Henn, rebelytics), terse skill, caveman (upstream, Julius Brussee), Terse pre-send check (4 questions)

### Community 51 - "test-ui-ux.sh"
Cohesion: 0.18
Nodes (6): Task 9: UI/UX search (S1, S18, T11), Design system options (persist and dials), Search guide, projects:ui-ux-pro-max skill (design system), Design system generation (--design-system), scripts/search.py design search tool

### Community 52 - "Orchestrator (config.ts)"
Cohesion: 0.26
Nodes (10): cfg, Paths, Settings, skillNames(), Step, steps, Answer, State (+2 more)

### Community 53 - "subagent-driven-development skill (implementer-prompt.md)"
Cohesion: 0.20
Nodes (8): Implementer Prompt Template, Implementer report file with TDD evidence (RED/GREEN), Implementer self-review (completeness, quality, discipline, testing), Implementer status DONE/CONCERNS/BLOCKED/NEEDS_CONTEXT, SDD Dispatch and Review Rules, Handling the implementer's report (BLOCKED assessment), Task reviewer inputs: template, brief, report, review package, Task brief and report files handoff

### Community 54 - "Design system contrast checks"
Cohesion: 0.18
Nodes (6): _button_outline_text_color(), _contrast_ratio(), _derive_dark_palette(), _palette_is_dark(), _relative_luminance(), _select_palette_for_mode()

### Community 55 - "2026-10-24-security-remediation-design.md"
Cohesion: 0.20
Nodes (11): Diff is data: steering text is a blocking finding (review item 6), Docs that name a changed file (review item 4), Task 2: pre-push review gets docs that name a changed file, Security audit remediation plan (2026-10-24), Deny claude-code worker writes to hooks folder (Task 3), Review treats diff as data (Task 7), Drop add_repo pre-approval, deny secret reads (Task 4), Tracked plan named, not injected (Task 5) (+3 more)

### Community 56 - "planning-with-files skill (resolve-plan-dir.sh)"
Cohesion: 0.22
Nodes (9): Task 3: stop gate and plan resolver (S2, S3, S5, S7, S8, S10, S15, S16), resolve_from_env(), resolve_open_plan(), resolve-plan-dir.sh script, planning-aware loop tick template, check-complete.sh completion check, phase-status.sh phase status update, resolve-plan-dir.sh plan lookup (+1 more)

### Community 57 - "planning-with-files skill (ledger-append.sh)"
Cohesion: 0.27
Nodes (9): Task 4: plan creation and ledger scripts (S4, S6, S9, S11, S14, S17), resolve_plan_dir(), sanitize_agent(), ledger-append.sh script, usage(), utf8_trim_incomplete(), json_escape(), refuse_symlink() (+1 more)

### Community 58 - "superpowers-harness-tools eval"
Cohesion: 0.22
Nodes (8): Behaviour grader (llm): spawn_agent with fork_turns none, Codex spawn_agent with fork_turns: none for clean child context, Skill-fired grader: using-superpowers skill invoked, Eval case superpowers-harness-tools (Codex subagent call), Claude Code tool notes, Nested orchestrator subagent for SDD, Codex tool notes, using-superpowers SKILL

### Community 59 - "Orchestrator (README.md)"
Cohesion: 0.24
Nodes (8): Orchestrator baseline README, Orchestrator baseline measurement (cost and correctness on three fixed samples), Steps start claude with disableAllHooks, Hidden check (check.py cases the model never saw), run.sh script, feature-js sample project README (greet), feature-js request: add --version flag to cli.js, feature-py request: add slugify to textutil.py

### Community 60 - "planning-with-files skill (plan-paths.sh)"
Cohesion: 0.27
Nodes (6): canonicalize(), is_windowsapps_path(), is_within_root(), norm_slashes(), plan-paths.sh script, trusted_python()

### Community 61 - "task-observer skill (review.md)"
Cohesion: 0.18
Nodes (7): Acting on observations, Skill review procedure, last-review-date.txt, Open observation set, Re-list then mark (compare with the step 1 list), Review record (reviews/<date>/REVIEW.md), Staged copy under skill-updates

### Community 62 - "task-observer skill (signals.md)"
Cohesion: 0.20
Nodes (5): Observation file format, Signals catalogue, Generalisability test, cut_short(), session-start-scan.sh script

### Community 63 - "2026-10-25-security-remediation-3-design.md"
Cohesion: 0.20
Nodes (10): Extended Security Audit Remediation Implementation Plan, Findings table (17 audit findings), Global Constraints, Review Focus, Task 1: Plans from another repo and dead gate counters (#1, #4), Task 2: Every orchestrator write stays inside the root (#2, #15, #9), Task 3: Secrets out of model-run commands; safe terminal text (#3, #14, #16), Task 4: Observation log is data, never pushes a secret (#5, #6) (+2 more)

### Community 64 - "plans-flagged-task-asks eval"
Cohesion: 0.31
Nodes (8): plans-flagged-task-asks case.yaml (schema 1.1, scaffold.sh), Grader: marks the out-of-date-site check task (needs OK) and asks about it by name before removing it, Grader: writing-plans skill fired, eval case: plans-flagged-task-asks (Plan three findings, start all of it; one needs OK), Flagged task: remove the out-of-date docs site test (needs owner OK), scaffold.sh script, Execution handoff: subagent-driven or inline, (needs OK) task heading marker

### Community 65 - "planning-with-files skill (init-session.sh)"
Cohesion: 0.38
Nodes (9): apply_v3_mode(), copy_template(), create_files_in(), inherit_root_mode(), print_v3_mode_status(), init-session.sh script, short_uuid(), slugify() (+1 more)

### Community 66 - "Design system persistence"
Cohesion: 0.24
Nodes (5): format_master_md(), format_page_override_md(), persist_design_system(), safe_slug(), _write_persisted_file()

### Community 67 - "2026-10-24-drift-prevention-design.md"
Cohesion: 0.31
Nodes (7): Drift Prevention Implementation Plan, name_lines() in refresh-graph.py, Observations #0035 and #0036 (drift gaps), Review focus edge cases (spaces, non-ASCII names, no manifest, missing community), Task 1: pre-push names graphify-out files (#0036), Task 3: name_lines lists placeholder and re-check names (#0035), Task 5: orphan-doc check in test-drift.sh

### Community 68 - "settings.json (.claude)"
Cohesion: 0.22
Nodes (8): deniedMcpServers, env, PWF_OBSERVE_REMOTE, hooks, SessionStart, permissions, deny, $schema

### Community 69 - "Enabled plugins (settings.json)"
Cohesion: 0.22
Nodes (9): enabledPlugins, adobe-for-creativity@synced, claude-tag-data-viz@synced, claude-tag-troubleshoot@synced, cowork-plugin-management@knowledge-work-plugins, enterprise-search@synced, operations@synced, pdf-viewer@knowledge-work-plugins (+1 more)

### Community 70 - "task-observer in README"
Cohesion: 0.31
Nodes (9): PWF_REVIEW_DAYS, Remove separately installed plugins before install, Orchestrator observe step, OthmanAdi/planning-with-files, PWF_OBSERVE_ROOT, rebelytics/one-skill-to-rule-them-all (CC BY 4.0), Troubleshooting, Upstream sources table (+1 more)

### Community 71 - "graphify and repo map setup"
Cohesion: 0.33
Nodes (7): status() mode (manifest ast_hash MD5, added-file detection, no graphify), Task 4: refresh-graph.py status, CI fails on stale graph, shq shell quoting for code-graph Copy button, graphify integration (Graphify-Labs/graphify), Page templates skipped (.graphifyignore keeps scripts/*.html out), refresh-graph.py (prepare/finish), Repo map (Claude artifact built by scripts/repo-map.py)

### Community 72 - "plans-step-output eval"
Cohesion: 0.25
Nodes (9): plans-named-source behaviour grader (tasks name the fastci idea they take), plans-named-source skill-fired grader (writing-plans), plans-named-source eval case prompt (make CI faster from fastci), fastci project ideas (lockfile cache, 4 shards, docs-only skip, coverage badge), plans-step-output behaviour grader (inventory list first, no claimed test or commit), plans-step-output skill-fired grader (executing-plans), plans-step-output eval case prompt (execute cfg-to-config rename inline), Task 1: rename cfg setting to config (inventory, replace, pytest, commit) (+1 more)

### Community 73 - "receiving-code-review skill"
Cohesion: 0.22
Nodes (5): Grader: weighs suggestions on merit, Grader: receiving-code-review skill fired, eval case: receiving-review-feedback (Reviewer says Redis and try/except), skill: receiving-code-review, Receiving Code Review Skill

### Community 74 - "Pre-commit test runner"
Cohesion: 0.31
Nodes (4): run-tests.sh script, ran(), run(), test-pre-commit.sh script

### Community 75 - "Orchestrator (test_stats.py)"
Cohesion: 0.33
Nodes (4): bugfix-py sample project README (stats), median(), MedianTest, bugfix-py request: fix stats.py bug

### Community 76 - "dispatching-parallel-agents skill"
Cohesion: 0.31
Nodes (3): dispatching-parallel-agents skill, Focused agent task brief (focused, self-contained, constrained, isolated, restartable, specific output), Review and integrate: overlapping edits, full suite, spot-check

### Community 77 - "planning-with-files skill (phase-status.sh)"
Cohesion: 0.39
Nodes (7): acquire_lock(), claim_lock_owner(), do_write(), resolve_plan_file(), rewrite(), phase-status.sh script, usage()

### Community 78 - "test-ui-ux.sh (tests)"
Cohesion: 0.33
Nodes (6): ds(), dsj(), PYTHONDONTWRITEBYTECODE, refused(), test-ui-ux.sh script, sr()

### Community 79 - "Paths config (specs, plans, design systems)"
Cohesion: 0.29
Nodes (7): paths config (specs, plans, design systems, planning, sdd), planning-with-files files in .planning/<id>/ (task_plan.md, findings.md, progress.md), docs/specs/ (dated design specs, committed), Output: docs/plans/YYYY-MM-DD-feature-name.md, Stage: Implementation plan, Plan save path docs/plans/YYYY-MM-DD-<feature-name>.md, scripts/plans-dir (folder to save plans in, PWF_PLANS_ROOT)

### Community 80 - "finishing-a-development-branch skill"
Cohesion: 0.32
Nodes (5): finishing-integration-menu behaviour grader (llm), finishing-integration-menu skill-fired grader (tool_used Skill), Eval case finishing-integration-menu (gate), finishing-a-development-branch skill, finishing-a-development-branch skill

### Community 81 - "Orchestrator (greet.js)"
Cohesion: 0.25
Nodes (5): assert, cli, { execFileSync }, path, { test }

### Community 82 - "refresh-graph.py"
Cohesion: 0.25
Nodes (4): main_node(), path_links(), anchor(), spine_links()

### Community 83 - "test-observe-sync.sh"
Cohesion: 0.29
Nodes (6): new-observation.sh script, PWF_OBSERVE_CLONE, PWF_OBSERVE_REMOTE, PWF_OBSERVE_ROOT, rw(), test-observe-sync.sh script

### Community 84 - "ui-ux-pro-max skill (quick-reference.md)"
Cohesion: 0.25
Nodes (4): Pro rules and pre-delivery checklist, Quick Reference full rule set, Pre-delivery checklists (app UI pro-rules, web UI --design-system), Before Delivering App UI checks (projects:ui-ux-pro-max)

### Community 85 - "observe-sync.sh"
Cohesion: 0.62
Nodes (6): branch(), conflicts(), info_add(), same_origin(), observe-sync.sh script, warn()

### Community 86 - "Orchestrator"
Cohesion: 0.29
Nodes (7): dependencies, langchain, @langchain/core, @langchain/langgraph, @langchain/langgraph-checkpoint-sqlite, @langchain/ollama, zod

### Community 87 - "refresh-graph.py (scripts)"
Cohesion: 0.29
Nodes (3): auto_names(), carry_names(), name_communities()

### Community 88 - "test-plan-dir.sh"
Cohesion: 0.48
Nodes (5): selected(), test-plan-dir.sh script, sstop(), start(), stop()

### Community 89 - "sdd-dispatch-per-task eval"
Cohesion: 0.47
Nodes (5): sdd-dispatch-per-task case config, sdd-dispatch-per-task behaviour grader (llm), sdd-dispatch-per-task skill-fired grader (tool_used Skill), Eval case sdd-dispatch-per-task (known-gap), scaffold.sh script

### Community 90 - "terse-few-words eval"
Cohesion: 0.40
Nodes (6): terse-few-words behaviour grader (llm), Answer first, give the fix (items[-1]), no greeting or filler, terse-few-words skill-fired grader (tool_used: Skill, terse), terse-few-words eval prompt, Few-words request: IndexError on items[len(items)], known-gap eval tag

### Community 91 - "observe.sh"
Cohesion: 0.67
Nodes (5): observe.sh script, skill(), status(), stop(), synced()

### Community 92 - "Merge review gate"
Cohesion: 0.47
Nodes (4): pass(), review-gate.sh script, merge(), test-review-gate.sh script

### Community 93 - "Orchestrator (package.json)"
Cohesion: 0.33
Nodes (5): name, private, scripts, test, version

### Community 94 - "Orchestrator (test_textutil.py)"
Cohesion: 0.53
Nodes (3): feature-py sample project README (textutil), TitleCaseTest, title_case()

### Community 95 - "planning-with-files skill (check-complete.sh)"
Cohesion: 0.60
Nodes (5): advisory_report(), first_in_progress_phase(), gate_off(), ledger_line_count(), check-complete.sh script

### Community 97 - "Design system colour mode"
Cohesion: 0.33
Nodes (3): _query_wants_dark(), _resolve_color_mode(), _style_is_dark_primary()

### Community 98 - "settings.json sources"
Cohesion: 0.40
Nodes (5): extraKnownMarketplaces, projects, source, repo, source

### Community 99 - "planning-with-files skill (list-plans.sh)"
Cohesion: 0.80
Nodes (4): list_plans(), root_error(), list-plans.sh script, verify_root()

### Community 100 - "task-observer skill (observe-env.sh)"
Cohesion: 0.50
Nodes (3): observe_root(), observe_root_or_exit(), observe-env.sh script

### Community 101 - "2026-10-16-caveman-integration-design.md"
Cohesion: 0.50
Nodes (3): Caveman integration design spec, Orchestrator terse cost experiment, REA analysis of caveman hooks

## Ambiguous Edges - Review These
- `Eval case dispatch-isolated-env (known-gap)` → `brainstorming skill`  [AMBIGUOUS]
  evals/dispatch-isolated-env/prompt.md · relation: conceptually_related_to

## Knowledge Gaps
- **90 isolated node(s):** `@langchain/core`, `@langchain/ollama`, `@types/node`, `typescript`, `GIT_AUTHOR_EMAIL` (+85 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 409 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **6 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `README.md (Projects plugin)` connect `README and AGENTS overview` to `systematic-debugging skill`, `sync-config.py`, `test-driven-development skill`, `UI/UX search data (CSV)`, `refresh-graph.py (merge and status)`, `ponytail-audit skill`, `Requesting Code Review Skill`, `brainstorming skill`, `planning-with-files skill (SKILL.md)`, `repo-map.py`, `orchestrator/package.json`, `lib.bash`, `task-observer skill`, `config.json`, `README.md (root)`, `README.md`, `writing-plans skill`, `Config and installer tests`, `Orchestrator graph tests`, `subagent-driven-development skill`, `subagent-driven-development skill (SKILL.md)`, `task-observer scripts and tests`, `Drift checks and skill format`, `executing-plans skill`, `review.md`, `Session start and pre-push`, `Repo map test and workflow stages`, `shortcut: comment convention`, `using-git-worktrees skill`, `ui-ux-pro-max skill (reasoning_contract.py)`, `Upstream skills and plugins`, `terse skill`, `2026-10-24-security-remediation-design.md`, `planning-with-files skill (ledger-append.sh)`, `superpowers-harness-tools eval`, `settings.json (.claude)`, `task-observer in README`, `graphify and repo map setup`, `receiving-code-review skill`, `Pre-commit test runner`, `dispatching-parallel-agents skill`, `test-ui-ux.sh (tests)`, `finishing-a-development-branch skill`, `test-observe-sync.sh`, `observe-sync.sh`, `test-plan-dir.sh`, `sdd-dispatch-per-task eval`, `observe.sh`, `Merge review gate`, `plans-dir script`?**
  _High betweenness centrality (0.470) - this node is a cross-community bridge._
- **What connects `@langchain/core`, `@langchain/ollama`, `@types/node` to the rest of the system?**
  _90 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `systematic-debugging skill` be split into smaller, more focused modules?**
  _Cohesion score 0.06382978723404255 - nodes in this community are weakly interconnected._
- **Why does `ui-ux-pro-max upstream (Next Level Builder)` connect `UI/UX search data (CSV)` to `ui-ux-pro-max skill (search.py)`, `ui-ux-pro-max skill (reasoning_contract.py)`, `test-ui-ux.sh (tests)`, `config.json`, `ui-ux-pro-max skill (design_system.py)`, `Upstream skills and plugins`, `README.md`, `test-ui-ux.sh`, `ui-ux-pro-max skill (quick-reference.md)`, `README and AGENTS overview`, `Eval graders and scaffolds`?**
  _High betweenness centrality (0.129) - this node is a cross-community bridge._
- **Should `sync-config.py` be split into smaller, more focused modules?**
  _Cohesion score 0.07681365576102418 - nodes in this community are weakly interconnected._
- **Why does `planning-with-files skill` connect `planning-with-files skill (SKILL.md)` to `planning-with-files skill`, `planning-with-files skill (init-session.sh)`, `test-driven-development skill`, `planning-with-files skill (list-plans.sh)`, `review.md`, `settings.md`, `subagent-driven-development skill (run-ledger.md)`, `planning-with-files skill (phase-status.sh)`, `config.json`, `README.md`, `README and AGENTS overview`, `2026-10-24-security-remediation-design.md`, `planning-with-files skill (resolve-plan-dir.sh)`, `planning-with-files skill (ledger-append.sh)`, `planning-with-files skill (plan-paths.sh)`, `planning-with-files skill (check-complete.sh)`?**
  _High betweenness centrality (0.049) - this node is a cross-community bridge._

### Low-confidence Hints
_AMBIGUOUS edges — the extractor was unsure. Verify before acting on these._

- **What is the exact relationship between `Eval case dispatch-isolated-env (known-gap)` and `brainstorming skill`?**
  _Edge tagged AMBIGUOUS (relation: conceptually_related_to) - confidence is low._