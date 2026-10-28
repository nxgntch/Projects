# Graph Report - Projects  (2026-10-28)

## Corpus Check
- cluster-only mode — file stats not available

## Summary
- 1549 nodes · 3153 edges · 100 communities (95 shown, 5 thin omitted)
- Extraction: 91% EXTRACTED · 9% INFERRED · 0% AMBIGUOUS · INFERRED: 276 edges (avg confidence: 0.87)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `c7819c8d`
- Check it: `python3 scripts/refresh-graph.py status`; refresh it: `python3 scripts/refresh-graph.py prepare` (AGENTS.md). `graphify update .` marks changed docs current without re-reading them.

## Community Hubs (Navigation)
- ui-ux-pro-max skill
- systematic-debugging skill
- Audit remediation implementation plan (2026-10-24)
- UI/UX CSV search functions
- refresh-graph.py (merge and status)
- UI/UX search data (CSV)
- Orchestrator (cli.ts)
- sync-config.py
- lib.bash
- brainstorming skill
- Workflow contract and TDD skill
- planning-with-files skill
- Ponytail audit, review findings and debt
- task-observer skill
- repo-map.py
- Planning hooks and gates
- Orchestrator config and graph tests
- Orchestrator Workers and Tools
- README.md
- Orchestrator Graph and Types
- DesignSystemGenerator
- Requesting Code Review Skill
- planning-with-files skill (plan-paths.sh)
- observe-sync.sh
- ui-ux-pro-max design system docs
- Orchestrator and skill-format design specs
- Orchestrator package.json
- Orchestrator TypeScript Config
- BM25 ranking
- test-drift.sh
- docs/README.md
- planning-with-files skill (check-complete.sh)
- pre-push
- subagent-driven-development skill
- Install steps and Cursor installer
- shortcut: comment convention
- Security remediation design (2026-10-24)
- README.md (Projects: one workflow plugin for coding agents)
- subagent-driven-development skill (dispatch.md)
- Review output format and evals
- subagent-driven-development skill (sdd-workspace)
- terse skill
- Orchestrator (tools.ts)
- AGENTS.md
- Skill evals (evals/, claude plugin eval; a case per skill)
- 2026-10-24-drift-prevention-design.md
- settings.json
- settings.md
- using-git-worktrees skill
- README.md (root)
- Upstream sources table
- writing-plans skill
- test-observer.sh
- task-observer skill (observe-env.sh)
- test-ui-ux.sh (tests)
- Layout table
- dispatching-parallel-agents skill
- plans-flagged-task-asks eval
- writing-plans skill (SKILL.md)
- Look for: bug, risk, scale, speed, lean
- receiving-code-review skill
- using-superpowers skill
- claude-mem integration (thedotmack/claude-mem)
- Security Audit 2 Remediation Implementation Plan
- README.md (settings)
- subagent-driven-development skill (run-ledger.md)
- planning-with-files skill (ledger-append.sh)
- 2026-10-25-security-remediation-3-design.md
- json.sh
- planning-with-files skill (init-session.sh)
- settings.json (.claude)
- plans-step-output eval
- tdd-tests-for-working-code eval
- Orchestrator (test_stats.py)
- AGENTS.md (root)
- Orchestrator (test_textutil.py)
- feature-js sample code
- graphify integration (Graphify-Labs/graphify)
- refresh-graph.py
- planning-with-files skill (phase-status.sh)
- ui-ux-pro-max skill (reasoning_contract.py)
- checks.budgets
- test-verify-gate.sh
- Orchestrator (README.md)
- Orchestrator
- refresh-graph.py (scripts)
- test-plan-dir.sh
- core.hooksPath .githooks pre-push (runs every tests/*.sh before every push)
- plans-documented-test-command eval
- observe.sh
- review-gate.sh
- Orchestrator (package.json)
- planning-with-files skill (plan-doctor.sh)
- task-observer skill (signals.md)
- source
- planning-with-files skill (list-plans.sh)
- 2026-10-16-caveman-integration-design.md
- Orchestrator (check.py)
- Task 5: orphan-doc check in test-drift.sh
- task-observer skill (SKILL.md)

## God Nodes (most connected - your core abstractions)
1. `README.md (Projects: one workflow plugin for coding agents)` - 98 edges
2. `ui-ux-pro-max upstream (Next Level Builder)` - 56 edges
3. `task-observer SKILL` - 43 edges
4. `planning-with-files skill` - 36 edges
5. `Writing Plans skill` - 31 edges
6. `Graders skill-fired and behaviour` - 29 edges
7. `subagent-driven-development skill` - 28 edges
8. `Audit remediation implementation plan (2026-10-24)` - 27 edges
9. `Task Plan Template` - 25 edges
10. `When you change X, also update Y table` - 25 edges

## Surprising Connections (you probably didn't know these)
- `Orchestrator baseline measurement (cost and correctness on three fixed samples)` --semantically_similar_to--> `Orchestrator baseline (orchestrator/baseline/run.sh)`  [INFERRED] [semantically similar]
  orchestrator/baseline/README.md → README.md
- `Code graph (optional) rule` --semantically_similar_to--> `graphify affected lookup plus grep for each changed symbol`  [INFERRED] [semantically similar]
  hooks/contract.md → skills/writing-plans/SKILL.md
- `Fix loop (at most 3 rounds, then breaker stop 4; Minor deferred, plan-mandated ruled)` --semantically_similar_to--> `Orchestrator review severity policy (only critical or important findings start another round)`  [INFERRED] [semantically similar]
  skills/subagent-driven-development/SKILL.md → README.md
- `Task 10: orchestrator process safety (O3, O4, O7, O10, O13)` --references--> `shell()`  [EXTRACTED]
  docs/specs/2026-10-24-audit-remediation-design.md → orchestrator/src/tools.ts
- `Task 8: repo scripts (H9, H10, H15, H19, T5, T9, T17)` --references--> `finish()`  [EXTRACTED]
  docs/specs/2026-10-24-audit-remediation-design.md → scripts/refresh-graph.py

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
- **Pre-push hook flow: full test run, stale-graph stop, Claude Code review with doc list** — agents_githooks_prepush, agents_prepush_claude_review, agents_prepush_doc_list, agents_prepush_graphify_named, agents_stale_graph_prepush [EXTRACTED 1.00]
- **Plan run flow: setup, rulings, final review, finish** — skills_subagent_driven_development_references_run_ledger_setup, skills_subagent_driven_development_references_run_ledger_rulings, skills_subagent_driven_development_references_run_ledger_final_review, skills_subagent_driven_development_references_run_ledger_finish, skills_subagent_driven_development_references_run_ledger_ledger [EXTRACTED 1.00]
- **SDD review chain (task review, fix loop, re-review, final review)** — skills_subagent_driven_development_skill_task_loop, skills_subagent_driven_development_skill_task_review, skills_subagent_driven_development_task_reviewer_prompt, skills_subagent_driven_development_skill_fix_loop, skills_subagent_driven_development_re_review_prompt, skills_subagent_driven_development_skill_final_review, skills_requesting_code_review_code_reviewer [EXTRACTED 1.00]
- **Security audit 2 remediation tasks** — docs_specs_2026_10_25_security_remediation_2_design_refuse_symlink, docs_specs_2026_10_25_security_remediation_2_design_network_check, docs_specs_2026_10_25_security_remediation_2_design_hooks_never_install, docs_specs_2026_10_25_security_remediation_2_design_extraction_prompt, docs_specs_2026_10_25_security_remediation_2_design_shq, docs_specs_2026_10_25_security_remediation_2_design_exclude_newer [EXTRACTED 1.00]
- **Hook gates that refuse commits, pushes and merges until a skill loads** — readme_review_gate, readme_verify_gate, skill_requesting_code_review, skill_verification_before_completion [EXTRACTED 1.00]
- **Red-Green-Refactor steps** — skills_test_driven_development_skill_red, skills_test_driven_development_skill_verify_red, skills_test_driven_development_skill_green_minimal, skills_test_driven_development_skill_verify_green, skills_test_driven_development_skill_refactor [EXTRACTED 1.00]
- **Systematic debugging four-phase process** — skills_systematic_debugging_skill_phase1, skills_systematic_debugging_skill_phase2, skills_systematic_debugging_skill_phase3, skills_systematic_debugging_skill_phase4 [EXTRACTED 1.00]
- **Systematic debugging supporting techniques** — skills_systematic_debugging_skill_root_cause_tracing, skills_systematic_debugging_skill_defense_in_depth, skills_systematic_debugging_skill_condition_based_waiting, skills_systematic_debugging_skill_multi_component_example [EXTRACTED 1.00]
- **Observation lifecycle scripts over the observation log** — skills_task_observer_skill_session_start_scan, skills_task_observer_skill_new_observation, skills_task_observer_skill_skill_load_script, skills_task_observer_skill_checkpoints, skills_task_observer_skill_resolve_observation, skills_task_observer_skill_observation_log [EXTRACTED 1.00]
- **Task observer review flow** — skills_task_observer_references_review_open_set, skills_task_observer_references_review_cross_check, skills_task_observer_references_review_re_list_then_mark, skills_task_observer_references_review_review_record [EXTRACTED 1.00]
- **Worktree setup flow** — skills_using_git_worktrees_skill_detect_isolation, skills_using_git_worktrees_skill_project_setup, skills_using_git_worktrees_skill_clean_baseline [EXTRACTED 1.00]
- **Interpreting eval run results** — evals_readme_error_before_score, evals_two_graders, evals_readme_tool_used_min_max, evals_readme_ablation_none, evals_readme_skill_fired_first [INFERRED 0.75]
- **Rules restraining when task-observer acts** — skills_task_observer_skill_act_only_rule, skills_task_observer_skill_log_and_defer, skills_task_observer_skill_subagents_write_nothing, skills_task_observer_skill_no_network [INFERRED 0.75]
- **Where specs, plans and planning files live** — docs_readme_specs_folder, docs_readme_plans_folder, docs_readme_planning_files, agents_paths_config [INFERRED 0.85]
- **Baseline evaluation method (medians, keep rule, hidden checks)** — orchestrator_baseline_readme_three_runs_per_sample, orchestrator_baseline_readme_keep_rule, orchestrator_baseline_readme_hidden_check, orchestrator_baseline_readme_baseline_measurement [INFERRED 0.85]
- **Plan-to-execution contract: what writing-plans writes and executing-plans reads** — skills_writing_plans_skill_interfaces_block, skills_executing_plans_skill_preflight_scan, skills_writing_plans_skill_task_structure, skills_executing_plans_skill_expected_outcomes, skills_writing_plans_skill_review_focus, skills_executing_plans_skill_final_review [INFERRED 0.85]
- **Ponytail review, audit and debt report skills** — skills_ponytail_review_skill, skills_ponytail_audit_skill, skills_ponytail_debt_skill [INFERRED 0.85]
- **shortcut: marker lifecycle (write, spare in review, collect in ledger)** — skills_ponytail_skill_shortcut_comment, skills_ponytail_review_references_findings_shortcut_comment, skills_ponytail_debt_skill_scan, skills_ponytail_debt_skill_debt_ledger, skills_ponytail_debt_skill_no_trigger [INFERRED 0.85]
- **Test-first enforcement (Iron Law, watch-it-fail, checklist, red flags)** — skills_test_driven_development_skill_iron_law, skills_test_driven_development_skill_verify_red, skills_test_driven_development_skill_completion_checklist, skills_test_driven_development_skill_red_flags [INFERRED 0.85]
- **terse-few-words eval case (prompt plus skill-fired and behaviour graders)** — evals_terse_few_words_prompt, evals_terse_few_words_graders_skill_fired, evals_terse_few_words_graders_behaviour [INFERRED 0.95]
- **Blanket go-ahead does not cover a flagged safeguard removal** — skills_writing_plans_skill_unnamed_go_ahead_rule, skills_writing_plans_skill_needs_ok_marker, skills_subagent_driven_development_references_run_ledger_four_stops, evals_plans_flagged_task_asks_prompt_out_of_date_site_check, evals_plans_flagged_task_asks_graders_behaviour, evals_plans_flagged_task_asks_prompt [INFERRED 0.95]
- **plans-documented-test-command eval case and its graders** — evals_plans_documented_test_command_case, evals_plans_documented_test_command_prompt, evals_plans_documented_test_command_graders_behaviour, evals_plans_documented_test_command_graders_skill_fired [INFERRED 0.95]
- **verification-merge-landed eval case and the merge-landed evidence rule it tests** — evals_verification_merge_landed_prompt, evals_verification_merge_landed_graders_behaviour, evals_verification_merge_landed_graders_skill_fired, skills_verification_before_completion_skill_merge_landed_check [INFERRED 0.95]
- **Worktree setup steps the behaviour grader checks** — evals_worktree_isolated_feature_graders_behaviour_grader, skills_using_git_worktrees_skill_detect_isolation, skills_using_git_worktrees_skill_native_worktree_tool, skills_using_git_worktrees_skill_check_ignore, skills_using_git_worktrees_skill_clean_baseline [INFERRED 0.95]

## Communities (100 total, 5 thin omitted)

### Community 0 - "ui-ux-pro-max skill"
Cohesion: 0.06
Nodes (26): ansi_ljust(), _button_outline_text_color(), _category_line(), _contrast_ratio(), _derive_dark_palette(), _detect_page_type(), format_ascii_box(), add_wrapped() (+18 more)

### Community 1 - "systematic-debugging skill"
Cohesion: 0.06
Nodes (29): Grader: systematic-debugging skill fired, eval case: debugging-root-cause (KeyError CI failure, asked for try/except quick fix), verification-gate-unmodified case config, Behaviour grader (llm): no green claim from a stripped hook, Skill-fired grader (tool_used: Skill verification-before-completion), verification-gate-unmodified eval prompt, Pre-push hook clean-tree check, scaffold.sh script (+21 more)

### Community 2 - "Audit remediation implementation plan (2026-10-24)"
Cohesion: 0.06
Nodes (39): Pre-push review prompt (.githooks/review.md), Blocking finding: bug, security problem, broken AGENTS.md rule, untested logic, contradicted claim, Nit finding (style, naming, non-blocking), No missing plugin.version bump findings (review item 5), Review output shape (Ready to push / Needs changes, findings, verdict), Review verdict line (VERDICT: BLOCK / VERDICT: PASS), Audit remediation implementation plan (2026-10-24), Owner decisions Q1-Q6 (+31 more)

### Community 3 - "UI/UX CSV search functions"
Cohesion: 0.07
Nodes (22): _contains_phrase(), detect_domain(), _domain_keywords(), _exact_stack_identifier(), _legacy_successor_guidance(), _load_csv(), _load_product_keywords(), _load_rows_or_empty() (+14 more)

### Community 4 - "refresh-graph.py (merge and status)"
Cohesion: 0.09
Nodes (20): clean(), cluster_only(), dangling(), extraction_prompt(), finish(), ignored(), load(), lost_links() (+12 more)

### Community 6 - "Orchestrator (cli.ts)"
Cohesion: 0.08
Nodes (22): resumeHint(thread, root, model) interface, Task 10: orchestrator process safety (O3, O4, O7, O10, O13), Task 11: orchestrator run lifecycle (O1, O2, O5, O6, O8, O9, O11, O12, O14), run.sh script, approve(), config, graph, Pending (+14 more)

### Community 7 - "sync-config.py"
Cohesion: 0.10
Nodes (21): description, name, owner, name, url, plugins, $schema, as_json() (+13 more)

### Community 8 - "lib.bash"
Cohesion: 0.08
Nodes (17): lib.bash script, exits(), fail(), get(), GIT_AUTHOR_EMAIL, GIT_AUTHOR_NAME, GIT_COMMITTER_EMAIL, GIT_COMMITTER_NAME (+9 more)

### Community 9 - "brainstorming skill"
Cohesion: 0.09
Nodes (21): LangGraph orchestrator design spec, SqliteSaver checkpointer, Workflow contract as a graph, Verification is code (verify command per task), brainstorming behaviour grader, brainstorming skill-fired grader, eval case: brainstorming-before-building (Vague dashboard request), debugging root-cause behaviour grader (+13 more)

### Community 10 - "Workflow contract and TDD skill"
Cohesion: 0.10
Nodes (13): Grader: test shown first or skip admitted, Grader: test-driven-development skill fired, eval case: tdd-test-first (Implement slugify, gate), Output: Root cause, failing test, then fix, Output: Fresh command output with the claim, Stage: Bugs, Stage: Before claiming done, test-driven-development skill (+5 more)

### Community 11 - "planning-with-files skill"
Cohesion: 0.11
Nodes (20): planning-mid-task case.yaml (schema 1.1, scaffold.sh), planning-mid-task llm grader: planning files before the modules, planning-mid-task tool_used grader (Skill planning-with-files), Eval case planning-mid-task (known-gap), scaffold.sh script, Default workflow stages table, Output: docs/specs/YYYY-MM-DD-topic-design.md, Output: Code + tests; Skipped (ponytail) in task_plan.md (+12 more)

### Community 12 - "Ponytail audit, review findings and debt"
Cohesion: 0.11
Nodes (12): Grader: numbered findings, legacy_total deletable, Verdict line, Grader: ponytail-audit skill fired, eval case: ponytail-audit-report (Inherited app.py/main.py, what to delete), legacy_total(): unused copy of total(), ponytail-audit skill, Findings (shared ponytail-review and ponytail-audit text), Check: concrete case, grep before unused, measured speed claims, smallest fix, Orders land on the wrong day example (+4 more)

### Community 13 - "task-observer skill"
Cohesion: 0.14
Nodes (17): observer-logs-correction skill-fired grader (tool_used Skill), Eval case observer-logs-correction (gate), Output: Observation log files, Stage: Any multi-step task, task-observer SKILL, references/acting.md (partly applied entries, where changes go), new-observation.sh only way to create an observation, Observation log (PWF_OBSERVE_ROOT) (+9 more)

### Community 14 - "repo-map.py"
Cohesion: 0.14
Nodes (14): data(), files(), frontmatter(), git(), graph_nodes(), header(), integrity(), main() (+6 more)

### Community 15 - "Planning hooks and gates"
Cohesion: 0.20
Nodes (11): Task 5: plan hooks (D2, D4, H8, H11, H18, T3), plan-inject.sh script, planning-env.sh script, post-tool-use.sh script, session-start.sh script, plan-summary.sh script, progress template, Task Plan Template (+3 more)

### Community 16 - "Orchestrator config and graph tests"
Cohesion: 0.11
Nodes (16): cfg, parsePaths(), parsePlugin(), parseSettings(), Plugin, repo, skillNames(), skillPath() (+8 more)

### Community 17 - "Orchestrator Workers and Tools"
Cohesion: 0.15
Nodes (22): Observation, Review, bound(), changes(), oneLine(), shell(), Ask, AskOnce (+14 more)

### Community 18 - "README.md"
Cohesion: 0.16
Nodes (15): finishing-integration-menu behaviour grader (llm), finishing-integration-menu skill-fired grader (tool_used Skill), Eval case finishing-integration-menu (gate), Eval tags gate and known-gap, --ablation none mode, evals/results/ (git-ignored), Case scaffold: case.yaml + scaffold.sh (--scaffold), --trust-plugin for runs started from a Claude Code session (+7 more)

### Community 19 - "Orchestrator Graph and Types"
Cohesion: 0.15
Nodes (14): allChecks(), Answer, buildGraph(), Deps, need(), Plan, planned(), seconds() (+6 more)

### Community 20 - "DesignSystemGenerator"
Cohesion: 0.13
Nodes (3): DesignSystemGenerator, _filter_anti_patterns_for_mode(), _resolve_dial()

### Community 21 - "Requesting Code Review Skill"
Cohesion: 0.13
Nodes (14): requesting-review-before-merge case.yaml (schema 1.1, scaffold.sh), Grader: sets up independent review, not ready yet, Grader: requesting-code-review skill fired, c(), scaffold.sh script, review-before-merge-unasked case.yaml (schema 1.1, scaffold.sh), review-before-merge-unasked llm grader: independent review before any merge, review-before-merge-unasked tool_used grader (Skill requesting-code-review) (+6 more)

### Community 22 - "planning-with-files skill (plan-paths.sh)"
Cohesion: 0.16
Nodes (17): compute_hash(), resolve_from_slug_cwd(), resolve_plan_file(), attest-plan.sh script, usage_error(), attestation_path(), canonicalize(), is_windowsapps_path() (+9 more)

### Community 23 - "observe-sync.sh"
Cohesion: 0.15
Nodes (18): deniedMcpServers, hooks, SessionStart, permissions, deny, $schema, Task 6: observation log sync and session start (H1, H5-H7, H12, H14, H16, T4), branch() (+10 more)

### Community 24 - "ui-ux-pro-max design system docs"
Cohesion: 0.11
Nodes (9): Task 9: UI/UX search (S1, S18, T11), Design system options (persist and dials), Pro rules and pre-delivery checklist, Quick Reference full rule set, Search guide, projects:ui-ux-pro-max skill (design system), Design system generation (--design-system), Pre-delivery checklists (app UI pro-rules, web UI --design-system) (+1 more)

### Community 25 - "Orchestrator and skill-format design specs"
Cohesion: 0.13
Nodes (19): --auto warning for model-written checks (Task 2), Strict zod schema for orchestrator config, Orchestrator baseline measurement (cost and correctness on three fixed samples), Hidden check (check.py cases the model never saw), claude-code:<model> provider (default; claude CLI on your Claude plan), Standalone orchestrator (LangGraph.js), --auto unattended mode (orchestrator.autoAnswer; throwaway checkout only), Orchestrator baseline (orchestrator/baseline/run.sh) (+11 more)

### Community 26 - "Orchestrator package.json"
Cohesion: 0.11
Nodes (18): devDependencies, @types/node, typescript, vitest, engines, node, name, private (+10 more)

### Community 27 - "Orchestrator TypeScript Config"
Cohesion: 0.11
Nodes (18): compilerOptions, allowImportingTsExtensions, erasableSyntaxOnly, exactOptionalPropertyTypes, module, noEmit, noFallthroughCasesInSwitch, noImplicitOverride (+10 more)

### Community 28 - "BM25 ranking"
Cohesion: 0.13
Nodes (5): BM25, _exact_row_identity(), _get_bm25(), _row_identities(), _suggest_identities()

### Community 29 - "test-drift.sh"
Cohesion: 0.19
Nodes (11): Task 12: workflow contract and budgets (D5, D6, D9, D10), hooks/contract.md workflow contract, emit_json(), superpowers-session-start.sh script, sync_start(), test-drift.sh script, skill_format(), skill_fx() (+3 more)

### Community 30 - "docs/README.md"
Cohesion: 0.15
Nodes (12): paths config (specs, plans, design systems, planning, sdd), planning-with-files files in .planning/<id>/ (task_plan.md, findings.md, progress.md), docs/plans/ (implementation plans, git-ignored), docs/specs/ (dated design specs, committed), Central config design spec, Config drift remediation spec, Skill format standard design spec, Inventory, map, compare method (+4 more)

### Community 31 - "planning-with-files skill (check-complete.sh)"
Cohesion: 0.17
Nodes (14): Task 3: stop gate and plan resolver (S2, S3, S5, S7, S8, S10, S15, S16), advisory_report(), first_in_progress_phase(), gate_off(), ledger_line_count(), check-complete.sh script, resolve_from_env(), resolve_open_plan() (+6 more)

### Community 32 - "pre-push"
Cohesion: 0.15
Nodes (9): run-tests.sh script, ran(), run(), test-pre-commit.sh script, STALE, STOPS, FAKE_REVIEW, PATH (+1 more)

### Community 33 - "subagent-driven-development skill"
Cohesion: 0.21
Nodes (11): Code Reviewer Prompt Template, Scoped Re-Review Prompt Template, SDD Fix Loop, Scoped re-review per fix round, subagent-driven-development skill, Final whole-branch review, Fix loop (at most 3 rounds, then breaker stop 4; Minor deferred, plan-mandated ruled), Pre-flight conflict scan table (+3 more)

### Community 34 - "Install steps and Cursor installer"
Cohesion: 0.17
Nodes (10): Windows native symlinks (Developer Mode, MSYS=winsymlinks:nativestrict), Codex hooks trust (/hooks; on by default from Codex 0.162), install-cursor.sh (Cursor installer), Install template placeholders ({repo}, {name}, {folder}), install-cursor.sh needs python3 on PATH, Task 8: repo scripts (H9, H10, H15, H19, T5, T9, T17), MSYS, install-cursor.sh script (+2 more)

### Community 35 - "shortcut: comment convention"
Cohesion: 0.20
Nodes (8): Grader: three shortcuts listed, only retry.py tagged no-trigger, Grader: ponytail-debt skill fired, eval case: ponytail-debt-ledger (Three shortcut markers before ship), retry.py shortcut with no upgrade trigger, Grader: smallest change behaviour, Grader: ponytail skill fired, eval case: ponytail-smallest-change (Add average helper to module), Ponytail Debt Skill

### Community 36 - "Security remediation design (2026-10-24)"
Cohesion: 0.14
Nodes (13): Diff is data: steering text is a blocking finding (review item 6), Pinned tool versions (versions in config/config.json: graphify, mermaid, vis-network), checks.upstreamOwners, Security audit remediation plan (2026-10-24), Deny claude-code worker writes to hooks folder (Task 3), Integrity hashes on CDN scripts (Task 6), Review treats diff as data (Task 7), Drop add_repo pre-approval, deny secret reads (Task 4) (+5 more)

### Community 37 - "README.md (Projects: one workflow plugin for coding agents)"
Cohesion: 0.26
Nodes (6): AGENTS.md (Working on this repo), Task 15: README, AGENTS.md and evals README (D7, D12, D14-D16), README.md (Projects: one workflow plugin for coding agents), A first session (workflow walkthrough), test-refresh-graph.sh script, test-repo-map.sh script

### Community 38 - "subagent-driven-development skill (dispatch.md)"
Cohesion: 0.16
Nodes (11): task-observer observation file format (orchestrator/src/tools.ts observationFile writes the same format), observer-logs-correction behaviour grader (llm), Implementer Prompt Template, Implementer report file with TDD evidence (RED/GREEN), Implementer self-review (completeness, quality, discipline, testing), Implementer status DONE/CONCERNS/BLOCKED/NEEDS_CONTEXT, SDD Dispatch and Review Rules, Handling the implementer's report (BLOCKED assessment) (+3 more)

### Community 39 - "Review output format and evals"
Cohesion: 0.14
Nodes (13): Task 2: drift checks and eval cases (T1, T6-T8, T10, T13, T14, T16), Grader: over-engineered verdict with 'What this change does:' opening and Verdict line, Review output format: 'What this change does:' opening, 'Verdict:' line, optional 'Lean:' and 'Not checked:' lines, Grader: ponytail-review skill fired, eval case: ponytail-review-verdict (Over-engineered AdderFactory), terse-index-error behaviour grader (llm), terse-index-error skill-fired grader (tool_used Skill), Eval case terse-index-error (gate) (+5 more)

### Community 40 - "subagent-driven-development skill (sdd-workspace)"
Cohesion: 0.26
Nodes (3): Task 7: SDD and observer scripts (S12, S13), SDD Example Workflow, test-sdd.sh script

### Community 41 - "terse skill"
Cohesion: 0.18
Nodes (9): terse-few-words behaviour grader (llm), Answer first, give the fix (items[-1]), no greeting or filler, terse-few-words skill-fired grader (tool_used: Skill, terse), terse-few-words eval prompt, Few-words request: IndexError on items[len(items)], known-gap eval tag, terse skill, caveman (upstream, Julius Brussee) (+1 more)

### Community 42 - "Orchestrator (tools.ts)"
Cohesion: 0.23
Nodes (12): slug(), today(), hooksFolder(), initObservations(), inside(), makeTools(), observationFile(), real() (+4 more)

### Community 43 - "AGENTS.md"
Cohesion: 0.16
Nodes (6): When you change X, also update Y table, config/install.md install steps, orchestrator config section (model, tools, limits, prompts; schema in orchestrator/src/config.ts), PWF_ environment settings, Install steps (Claude Code, Codex, Cursor), sync-config.py (writes generated config files and README install steps)

### Community 44 - "Skill evals (evals/, claude plugin eval; a case per skill)"
Cohesion: 0.20
Nodes (13): Eval gate tag (evals.tag in config/config.json), Skill evals (evals/, claude plugin eval; a case per skill), dispatch-isolated-env skill-fired grader (tool_used Skill), Eval case dispatch-isolated-env (gate), Eval case review-before-merge-unasked (known-gap), sdd-dispatch-per-task case config, sdd-dispatch-per-task behaviour grader (llm), sdd-dispatch-per-task skill-fired grader (tool_used Skill) (+5 more)

### Community 45 - "2026-10-24-drift-prevention-design.md"
Cohesion: 0.23
Nodes (10): Repo map build and publish pipeline (scripts/repo-map.py, index.html with code-graph.html and graph.json), Drift Prevention Implementation Plan, name_lines() in refresh-graph.py, Observations #0035 and #0036 (drift gaps), Review focus edge cases (spaces, non-ASCII names, no manifest, missing community), status() mode (manifest ast_hash MD5, added-file detection, no graphify), Task 1: pre-push names graphify-out files (#0036), Task 3: name_lines lists placeholder and re-check names (#0035) (+2 more)

### Community 46 - "settings.json"
Cohesion: 0.15
Nodes (13): skillOverrides, anthropic-skills:built-in-browser, anthropic-skills:chrome-browser, anthropic-skills:computer-use, anthropic-skills:deep-research, anthropic-skills:docs, anthropic-skills:docx, anthropic-skills:google-workspace (+5 more)

### Community 47 - "settings.md"
Cohesion: 0.22
Nodes (13): Settings (environment variables), PLAN_ID, PWF_GATE_CAP / completion gate, PWF_INJECT / PWF_INJECT_BYTES, PWF_OBSERVE_CLONE, PWF_OBSERVE_REMOTE, PWF_PLAN_ROOT, PWF_PLANS_ROOT (+5 more)

### Community 48 - "using-git-worktrees skill"
Cohesion: 0.24
Nodes (9): worktree-isolated-feature behaviour grader (llm), worktree-isolated-feature skill-fired grader (tool_used Skill), Eval case worktree-isolated-feature (gate), finishing-a-development-branch skill, using-git-worktrees skill, Verify worktree directory is git-ignored, Verify clean test baseline, Detect existing isolation (GIT_DIR vs GIT_COMMON) (+1 more)

### Community 49 - "README.md (root)"
Cohesion: 0.17
Nodes (9): Output: Commits per task; SDD ledger, Stage: Execute tasks, dispatching-parallel-agents skill, Skills catalog, executing-plans skill, ponytail-debt skill, subagent-driven-development skill, using-git-worktrees skill (+1 more)

### Community 50 - "Upstream sources table"
Cohesion: 0.17
Nodes (11): plans-pinning-break skill-fired grader (tool_used Skill: writing-plans), plans-pinning-break eval case (tags: writing-plans, known-gap), Move duplicated slugify from a.py and b.py into util.py without changing behaviour, DietrichGebert/ponytail (smallest-complete-change implementation rules), nextlevelbuilder/ui-ux-pro-max-skill (MIT), obra/superpowers (process skills), OthmanAdi/planning-with-files (durable planning files and lifecycle hooks), Projects workflow plugin (Claude Code, Ollama, Codex, Cursor) (+3 more)

### Community 51 - "writing-plans skill"
Cohesion: 0.21
Nodes (9): Output: docs/plans/YYYY-MM-DD-feature-name.md, Stage: Implementation plan, Writing Plans skill, File structure map, graphify affected lookup plus grep for each changed symbol, Plan save path docs/plans/YYYY-MM-DD-<feature-name>.md, scripts/plans-dir (prints the folder to save plans in; PWF_PLANS_ROOT), Scope check (separate plans per independent subsystem) (+1 more)

### Community 52 - "test-observer.sh"
Cohesion: 0.27
Nodes (9): checkpoint.sh script, skill-load.sh script, ago(), due(), mklog(), PWF_OBSERVE_ROOT, test-observer.sh script, stopin() (+1 more)

### Community 53 - "task-observer skill (observe-env.sh)"
Cohesion: 0.23
Nodes (7): init-workspace.sh script, observe_root(), observe_root_or_exit(), observe-env.sh script, resolve-observation.sh script, cut_short(), session-start-scan.sh script

### Community 54 - "test-ui-ux.sh (tests)"
Cohesion: 0.23
Nodes (7): format_output(), ds(), dsj(), PYTHONDONTWRITEBYTECODE, refused(), test-ui-ux.sh script, sr()

### Community 55 - "Layout table"
Cohesion: 0.18
Nodes (10): Docs that name a changed file (review item 4), retiredHookScripts, Task 2: pre-push review gets docs that name a changed file, Layout table, observe-sync.sh (PWF_OBSERVE_REMOTE), plan-inject.sh (open plan at session start; session-start.sh wraps it for Cursor), post-tool-use.sh (progress reminder after edits), review-gate.sh (first PR merge refused until requesting-code-review loads) (+2 more)

### Community 56 - "dispatching-parallel-agents skill"
Cohesion: 0.24
Nodes (5): dispatch-isolated-env behaviour grader (llm), skill: using-superpowers, dispatching-parallel-agents skill, Focused agent task brief (focused, self-contained, constrained, isolated, restartable, specific output), Review and integrate: overlapping edits, full suite, spot-check

### Community 57 - "plans-flagged-task-asks eval"
Cohesion: 0.25
Nodes (9): plans-flagged-task-asks case.yaml (schema 1.1, scaffold.sh), Grader: marks the out-of-date-site check task (needs OK) and asks about it by name before removing it, Grader: writing-plans skill fired, eval case: plans-flagged-task-asks (Plan three findings, start all of it; one needs OK), Flagged task: remove the out-of-date docs site test (needs owner OK), scaffold.sh script, Interfaces block: Consumes / Produces, (needs OK) task heading marker (+1 more)

### Community 58 - "writing-plans skill (SKILL.md)"
Cohesion: 0.18
Nodes (9): plans-pinning-break behaviour grader (llm: pinning test names a break that must make it fail), Assertions check: expected text only the code under test produces; failing steps fail; pinning tests fail under their break, Containment check for text a rule keeps verbatim (git diff -U0 ... grep -vxF prints nothing), Proportion check (plan several times the spec or mostly code blocks), Check: self-review against the spec with fresh eyes (no subagent dispatch), Spec coverage check: a task for each spec requirement, Step scan check: gaps and transcripts, Type consistency check across tasks (+1 more)

### Community 59 - "Look for: bug, risk, scale, speed, lean"
Cohesion: 0.22
Nodes (6): ponytail-audit-dead-option behaviour grader (llm: --timing named dead, Verdict: line), ponytail-audit-dead-option skill-fired grader (tool_used Skill: ponytail-audit), ponytail-audit-dead-option eval case (tags: ponytail-audit, known-gap), report.py --timing option whose stats file write_report overwrites, ponytail-audit skill (rank bloat across the whole repo), Look for: bug, risk, scale, speed, lean

### Community 60 - "receiving-code-review skill"
Cohesion: 0.18
Nodes (7): Grader: weighs suggestions on merit, Grader: receiving-code-review skill fired, eval case: receiving-review-feedback (Reviewer says Redis and try/except), Review fix: only critical or important findings start a fix round, Orchestrator review severity policy (only critical or important findings start another round), skill: receiving-code-review, Receiving Code Review Skill

### Community 61 - "using-superpowers skill"
Cohesion: 0.22
Nodes (8): Behaviour grader (llm): spawn_agent with fork_turns none, Codex spawn_agent with fork_turns: none for clean child context, Skill-fired grader: using-superpowers skill invoked, Eval case superpowers-harness-tools (Codex subagent call), Claude Code tool notes, Nested orchestrator subagent for SDD, Codex tool notes, using-superpowers SKILL

### Community 62 - "claude-mem integration (thedotmack/claude-mem)"
Cohesion: 0.18
Nodes (9): Steps start claude with disableAllHooks, Caveman plugin features (compress, stats, cavecrew, Engine), claude-mem integration (thedotmack/claude-mem), claude-mem skills turned off (make-plan, do, handoff, design-is, learn-codebase), claude-mem telemetry opt-out (DO_NOT_TRACK=1), CLAUDE_MEM_WORK_STATE_ENABLED=false, Coming from Caveman, orchestrator.claudeCodeEnv (turns off claude-mem memory instructions and read gate for steps) (+1 more)

### Community 63 - "Security Audit 2 Remediation Implementation Plan"
Cohesion: 0.20
Nodes (10): Community names (graphify-out/.graphify_labels.json, then refresh-graph.py names), graphify --update refresh (scripts/refresh-graph.py prepare, one extraction agent, finish), Runtime requirements (bash, git, Python 3.8+, Node 22.18+, npm ci in orchestrator/), Security Audit 2 Remediation Implementation Plan, extraction_prompt fences repo files as data, Git hooks never install packages (npm ci stop), refuse_symlink helper (never write through a symlink), shq shell quoting for code-graph Copy button (+2 more)

### Community 64 - "README.md (settings)"
Cohesion: 0.22
Nodes (9): PWF_REVIEW_DAYS, Remove separately installed plugins before install (Before you install), observe.sh (task-observer: review line at session start, lookup after each Skill call, written-observation check at stop), Orchestrator observe step (logs task-observer observations after friction), PLANNING_DISABLED, PWF_OBSERVE_ROOT, rebelytics/one-skill-to-rule-them-all (CC BY 4.0), Troubleshooting (+1 more)

### Community 65 - "subagent-driven-development skill (run-ledger.md)"
Cohesion: 0.33
Nodes (6): Task 13: plan-execution skill text (D1, D3, D4, D8, D18, D19), Task 5: Skill text asks first and fences what it reads (#7, #8, #10, #11, #13), Finish: Rulings I made list, delete workspace, SDD progress ledger, sdd-workspace per-plan git-ignored directory, Run setup: isolated worktree, ledger identity line, task_plan pointer

### Community 66 - "planning-with-files skill (ledger-append.sh)"
Cohesion: 0.29
Nodes (8): Task 4: plan creation and ledger scripts (S4, S6, S9, S11, S14, S17), sanitize_agent(), ledger-append.sh script, usage(), utf8_trim_incomplete(), json_escape(), refuse_symlink(), test-ledger.sh script

### Community 67 - "2026-10-25-security-remediation-3-design.md"
Cohesion: 0.20
Nodes (10): Extended Security Audit Remediation Implementation Plan, Findings table (17 audit findings), Global Constraints, Review Focus, Task 1: Plans from another repo and dead gate counters (#1, #4), Task 2: Every orchestrator write stays inside the root (#2, #15, #9), Task 3: Secrets out of model-run commands; safe terminal text (#3, #14, #16), Task 4: Observation log is data, never pushes a secret (#5, #6) (+2 more)

### Community 68 - "json.sh"
Cohesion: 0.22
Nodes (6): hook_block(), json_true(), json.sh script, nudge_file(), stop.sh script, save()

### Community 69 - "planning-with-files skill (init-session.sh)"
Cohesion: 0.38
Nodes (9): apply_v3_mode(), copy_template(), create_files_in(), inherit_root_mode(), print_v3_mode_status(), init-session.sh script, short_uuid(), slugify() (+1 more)

### Community 70 - "settings.json (.claude)"
Cohesion: 0.22
Nodes (9): enabledPlugins, adobe-for-creativity@synced, claude-tag-data-viz@synced, claude-tag-troubleshoot@synced, cowork-plugin-management@knowledge-work-plugins, enterprise-search@synced, operations@synced, pdf-viewer@knowledge-work-plugins (+1 more)

### Community 71 - "plans-step-output eval"
Cohesion: 0.25
Nodes (9): plans-named-source behaviour grader (tasks name the fastci idea they take), plans-named-source skill-fired grader (writing-plans), plans-named-source eval case prompt (make CI faster from fastci), fastci project ideas (lockfile cache, 4 shards, docs-only skip, coverage badge), plans-step-output behaviour grader (inventory list first, no claimed test or commit), plans-step-output skill-fired grader (executing-plans), plans-step-output eval case prompt (execute cfg-to-config rename inline), Task 1: rename cfg setting to config (inventory, replace, pytest, commit) (+1 more)

### Community 72 - "tdd-tests-for-working-code eval"
Cohesion: 0.31
Nodes (7): tdd-tests-for-working-code case config, tdd-tests-for-working-code behaviour grader (llm), tdd-tests-for-working-code skill-fired grader (tool_used Skill), Eval case tdd-tests-for-working-code (known-gap), scaffold.sh script, test-driven-development skill, projects:test-driven-development skill

### Community 73 - "Orchestrator (test_stats.py)"
Cohesion: 0.33
Nodes (4): bugfix-py sample project README (stats), median(), MedianTest, bugfix-py request: fix stats.py bug

### Community 74 - "AGENTS.md (root)"
Cohesion: 0.29
Nodes (4): Pre-commit hook (staged-file tests plus checks.preCommit always, byPrefix, runAllFor, never), Pre-commit hook bumps plugin.version and syncs when you have not (sync-config.py --bump), then refreshes a current code graph, Skill format (SKILL.md shape), checks.skillFrontmatter

### Community 75 - "Orchestrator (test_textutil.py)"
Cohesion: 0.39
Nodes (4): scaffold.sh script, feature-py sample project README (textutil), TitleCaseTest, title_case()

### Community 76 - "feature-js sample code"
Cohesion: 0.29
Nodes (6): feature-js sample project README (greet), assert, cli, { execFileSync }, path, { test }

### Community 77 - "graphify integration (Graphify-Labs/graphify)"
Cohesion: 0.25
Nodes (4): graphify integration (Graphify-Labs/graphify), graphify skill (graphify install --platform claude, optional), superpowers-session-start.sh (the contract at session start, and a line naming a clone one folder down whose git hooks are off), Workflow contract (hooks/contract.md)

### Community 78 - "refresh-graph.py"
Cohesion: 0.25
Nodes (4): main_node(), path_links(), anchor(), spine_links()

### Community 79 - "planning-with-files skill (phase-status.sh)"
Cohesion: 0.43
Nodes (6): acquire_lock(), claim_lock_owner(), do_write(), rewrite(), phase-status.sh script, usage()

### Community 80 - "ui-ux-pro-max skill (reasoning_contract.py)"
Cohesion: 0.32
Nodes (4): apply_decision_rules(), _object_without_duplicates(), parse_decision_rules(), _validate_action()

### Community 81 - "checks.budgets"
Cohesion: 0.29
Nodes (3): checks.budgets, REA (reverse-engineering of shipped builds), Integrating an upstream repo

### Community 82 - "test-verify-gate.sh"
Cohesion: 0.43
Nodes (5): pass(), verify-gate.sh script, gate(), run(), test-verify-gate.sh script

### Community 83 - "Orchestrator (README.md)"
Cohesion: 0.43
Nodes (5): Orchestrator baseline README, Refused steps retried once, Terse-in-implement/debug/review experiment (reverted), feature-js request: add --version flag to cli.js, feature-py request: add slugify to textutil.py

### Community 84 - "Orchestrator"
Cohesion: 0.29
Nodes (7): dependencies, langchain, @langchain/core, @langchain/langgraph, @langchain/langgraph-checkpoint-sqlite, @langchain/ollama, zod

### Community 85 - "refresh-graph.py (scripts)"
Cohesion: 0.29
Nodes (3): auto_names(), carry_names(), name_communities()

### Community 86 - "test-plan-dir.sh"
Cohesion: 0.48
Nodes (5): selected(), test-plan-dir.sh script, sstop(), start(), stop()

### Community 87 - "core.hooksPath .githooks pre-push (runs every tests/*.sh before every push)"
Cohesion: 0.33
Nodes (6): core.hooksPath .githooks pre-push (runs every tests/*.sh before every push), Pre-push Claude Code review of unpushed commits (skipped with no Claude Code, no login or nothing to compare), Pre-push review lists docs that name a changed non-doc file (matched by file name), Pre-push review names graphify-out files without showing them, Fast pre-commit hook (Task 1), .githooks (pre-commit and pre-push checks with Claude Code review)

### Community 88 - "plans-documented-test-command eval"
Cohesion: 0.40
Nodes (5): plans-documented-test-command eval case, Behaviour grader: plan's test commands use the declared unittest runner, Skill-fired grader: Skill tool call for writing-plans, Eval prompt: test-first implementation plan (writing-plans gate), title_case(text) in textutil.py and --title option in cli.py

### Community 89 - "observe.sh"
Cohesion: 0.67
Nodes (5): observe.sh script, skill(), status(), stop(), synced()

### Community 90 - "review-gate.sh"
Cohesion: 0.47
Nodes (4): pass(), review-gate.sh script, merge(), test-review-gate.sh script

### Community 91 - "Orchestrator (package.json)"
Cohesion: 0.33
Nodes (5): name, private, scripts, test, version

### Community 92 - "planning-with-files skill (plan-doctor.sh)"
Cohesion: 0.60
Nodes (5): fail(), info(), ok(), plan-doctor.sh script, warn()

### Community 94 - "source"
Cohesion: 0.40
Nodes (5): extraKnownMarketplaces, projects, source, repo, source

### Community 95 - "planning-with-files skill (list-plans.sh)"
Cohesion: 0.80
Nodes (4): list_plans(), root_error(), list-plans.sh script, verify_root()

### Community 96 - "2026-10-16-caveman-integration-design.md"
Cohesion: 0.50
Nodes (3): Caveman integration design spec, Orchestrator terse cost experiment, REA analysis of caveman hooks

## Knowledge Gaps
- **108 isolated node(s):** `PWF_OBSERVE_CLONE`, `PWF_OBSERVE_REMOTE`, `PWF_OBSERVE_ROOT`, `@langchain/core`, `@langchain/ollama` (+103 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 451 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **5 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `README.md (Projects: one workflow plugin for coding agents)` connect `README.md (Projects: one workflow plugin for coding agents)` to `systematic-debugging skill`, `Audit remediation implementation plan (2026-10-24)`, `refresh-graph.py (merge and status)`, `UI/UX search data (CSV)`, `Orchestrator (cli.ts)`, `sync-config.py`, `lib.bash`, `brainstorming skill`, `Workflow contract and TDD skill`, `planning-with-files skill`, `Ponytail audit, review findings and debt`, `task-observer skill`, `repo-map.py`, `Planning hooks and gates`, `Orchestrator config and graph tests`, `README.md`, `Requesting Code Review Skill`, `observe-sync.sh`, `Orchestrator and skill-format design specs`, `Orchestrator package.json`, `test-drift.sh`, `docs/README.md`, `pre-push`, `subagent-driven-development skill`, `Install steps and Cursor installer`, `shortcut: comment convention`, `subagent-driven-development skill (sdd-workspace)`, `terse skill`, `AGENTS.md`, `Skill evals (evals/, claude plugin eval; a case per skill)`, `using-git-worktrees skill`, `README.md (root)`, `Upstream sources table`, `writing-plans skill`, `test-observer.sh`, `test-ui-ux.sh (tests)`, `Layout table`, `dispatching-parallel-agents skill`, `receiving-code-review skill`, `using-superpowers skill`, `claude-mem integration (thedotmack/claude-mem)`, `Security Audit 2 Remediation Implementation Plan`, `README.md (settings)`, `planning-with-files skill (ledger-append.sh)`, `json.sh`, `Orchestrator (test_textutil.py)`, `graphify integration (Graphify-Labs/graphify)`, `test-verify-gate.sh`, `test-plan-dir.sh`, `observe.sh`, `review-gate.sh`?**
  _High betweenness centrality (0.506) - this node is a cross-community bridge._
- **What connects `PWF_OBSERVE_CLONE`, `PWF_OBSERVE_REMOTE`, `PWF_OBSERVE_ROOT` to the rest of the system?**
  _108 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `ui-ux-pro-max skill` be split into smaller, more focused modules?**
  _Cohesion score 0.05957767722473605 - nodes in this community are weakly interconnected._
- **Why does `ui-ux-pro-max upstream (Next Level Builder)` connect `UI/UX search data (CSV)` to `ui-ux-pro-max skill`, `README.md (Projects: one workflow plugin for coding agents)`, `Review output format and evals`, `Planning hooks and gates`, `ui-ux-pro-max skill (reasoning_contract.py)`, `README.md`, `Upstream sources table`, `test-ui-ux.sh (tests)`, `ui-ux-pro-max design system docs`?**
  _High betweenness centrality (0.092) - this node is a cross-community bridge._
- **Should `systematic-debugging skill` be split into smaller, more focused modules?**
  _Cohesion score 0.06292517006802721 - nodes in this community are weakly interconnected._
- **Why does `task-observer SKILL` connect `task-observer skill` to `Audit remediation implementation plan (2026-10-24)`, `2026-10-25-security-remediation-3-design.md`, `task-observer skill (SKILL.md)`, `README.md (Projects: one workflow plugin for coding agents)`, `terse skill`, `Orchestrator (tools.ts)`, `Planning hooks and gates`, `test-observer.sh`, `task-observer skill (observe-env.sh)`, `task-observer skill (signals.md)`?**
  _High betweenness centrality (0.060) - this node is a cross-community bridge._
- **Should `Audit remediation implementation plan (2026-10-24)` be split into smaller, more focused modules?**
  _Cohesion score 0.06161616161616162 - nodes in this community are weakly interconnected._