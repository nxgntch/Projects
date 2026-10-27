# Graph Report - Projects  (2026-10-27)

## Corpus Check
- cluster-only mode — file stats not available

## Summary
- 1500 nodes · 3170 edges · 79 communities (78 shown, 1 thin omitted)
- Extraction: 90% EXTRACTED · 10% INFERRED · 0% AMBIGUOUS · INFERRED: 302 edges (avg confidence: 0.86)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `716ce355`
- Run `git rev-parse HEAD` and compare to check if the graph is stale.
- Run `graphify update .` after code changes (no API cost).

## Community Hubs (Navigation)
- writing-plans skill
- Orchestrator baseline and samples
- ui-ux-pro-max skill
- test-observer.sh
- systematic-debugging skill
- Git hooks (pre-commit, pre-push, run-tests.sh)
- task-observer skill
- brainstorming skill
- UI/UX CSV search functions
- sync-config.py
- UI/UX search data (CSV)
- planning-with-files skill (plan-paths.sh)
- ponytail-audit skill
- refresh-graph.py (merge and status)
- lib.bash
- Planning hooks and plan tests (plan-inject, check-complete)
- README.md
- repo-map.py
- Orchestrator Graph and Types
- orchestrator/package.json
- DesignSystemGenerator
- Orchestrator config and graph tests
- README.md (root)
- test-ui-ux.sh
- planning-with-files skill (SKILL.md)
- Orchestrator (tools.ts)
- shortcut: comment convention
- terse skill
- Orchestrator Workers and Tools
- BM25 ranking
- README Layout: hook and script rows
- docs/README.md
- Repo map test and workflow stages
- test-drift.sh
- Requesting Code Review Skill
- test-driven-development skill
- AGENTS.md
- Orchestrator (cli.ts)
- subagent-driven-development skill (SKILL.md)
- review.md
- AGENTS.md (root)
- subagent-driven-development skill
- Case scaffold: case.yaml + scaffold.sh (--scaffold)
- README Layout: git hooks and graphify rows
- subagent-driven-development skill (run-ledger.md)
- ui-ux-pro-max skill (reasoning_contract.py)
- Orchestrator TypeScript Config
- Project settings and git hook tests
- settings.json skillOverrides
- contract.md
- README hook and installer rows
- subagent-driven-development skill (implementer-prompt.md)
- AGENTS.md (Working on this repo)
- 2026-10-24-drift-prevention-design.md
- planning-with-files skill
- using-superpowers skill
- planning-with-files skill (init-session.sh)
- 2026-10-25-security-remediation-3-design.md
- receiving-code-review skill
- using-git-worktrees skill
- settings.json enabledPlugins
- 2026-10-24-audit-remediation-design.md
- plans-step-output eval
- planning-with-files skill (phase-status.sh)
- task-observer skill (session-start-scan.sh)
- refresh-graph.py
- test-ui-ux.sh (tests)
- 2026-10-25-security-remediation-2-design.md
- test-verify-gate.sh
- Orchestrator
- refresh-graph.py (scripts)
- planning-files-multi-session eval
- Coming from Caveman
- planning-with-files skill (check-complete.sh)
- planning-with-files skill (loop.md)
- Design system colour mode
- .claude/settings.json marketplace entry
- planning-with-files skill (list-plans.sh)
- test-driven-development skill (writing-good-tests.md)

## God Nodes (most connected - your core abstractions)
1. `README.md (Projects plugin)` - 100 edges
2. `ui-ux-pro-max upstream (Next Level Builder)` - 56 edges
3. `task-observer SKILL` - 39 edges
4. `planning-with-files skill` - 36 edges
5. `Graders skill-fired and behaviour` - 30 edges
6. `subagent-driven-development skill` - 29 edges
7. `When you change X, also update Y table` - 28 edges
8. `Audit remediation implementation plan (2026-10-24)` - 27 edges
9. `writing-plans skill` - 26 edges
10. `Task Plan Template` - 25 edges

## Surprising Connections (you probably didn't know these)
- `Code graph (optional) rule` --semantically_similar_to--> `graphify affected lookup plus grep for each changed symbol`  [INFERRED] [semantically similar]
  hooks/contract.md → skills/writing-plans/SKILL.md
- `Fix loop (at most 3 rounds, then breaker stop 4; Minor deferred, plan-mandated ruled)` --semantically_similar_to--> `Orchestrator review severity policy`  [INFERRED] [semantically similar]
  skills/subagent-driven-development/SKILL.md → README.md
- `Task 8: repo scripts (H9, H10, H15, H19, T5, T9, T17)` --references--> `finish()`  [EXTRACTED]
  docs/specs/2026-10-24-audit-remediation-design.md → scripts/refresh-graph.py
- `Task 11: orchestrator run lifecycle (O1, O2, O5, O6, O8, O9, O11, O12, O14)` --references--> `observationFile()`  [EXTRACTED]
  docs/specs/2026-10-24-audit-remediation-design.md → orchestrator/src/tools.ts
- `Task 8: repo scripts (H9, H10, H15, H19, T5, T9, T17)` --references--> `path_links()`  [EXTRACTED]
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
- **Orchestrator changes measured against the baseline** — orchestrator_baseline_readme_baseline_measurement, orchestrator_baseline_readme_refused_step_retry, orchestrator_baseline_readme_review_fix, orchestrator_baseline_readme_disable_all_hooks, orchestrator_baseline_readme_terse_experiment [EXTRACTED 1.00]
- **Shared findings contract for ponytail-review and ponytail-audit** — skills_ponytail_review_references_findings_look_for, skills_ponytail_review_references_findings_output, skills_ponytail_review_references_findings_check, skills_ponytail_audit_skill_look_for, skills_ponytail_audit_skill_output, skills_ponytail_audit_skill_check, skills_ponytail_review_skill_look_for, skills_ponytail_review_skill_output, skills_ponytail_review_skill_check [EXTRACTED 1.00]
- **Contract division of labor (process, what/when, how little code)** — readme_workflow_contract, readme_obra_superpowers, skill_planning_with_files, skill_ponytail [EXTRACTED 1.00]
- **Hook scripts wired in hooks.json** — readme_plan_inject, readme_superpowers_session_start, readme_post_tool_use, readme_stop_gate, readme_review_gate, readme_verify_gate, readme_observe_hook, readme_observe_sync [EXTRACTED 1.00]
- **Three memories, one job each** — readme_three_memories, skill_planning_with_files, skill_task_observer, readme_claude_mem [EXTRACTED 1.00]
- **SDD review chain (task review, fix loop, re-review, final review)** — skills_subagent_driven_development_skill_task_loop, skills_subagent_driven_development_skill_task_review, skills_subagent_driven_development_task_reviewer_prompt, skills_subagent_driven_development_skill_fix_loop, skills_subagent_driven_development_re_review_prompt, skills_subagent_driven_development_skill_final_review, skills_requesting_code_review_code_reviewer [EXTRACTED 1.00]
- **Security audit 2 remediation tasks** — docs_specs_2026_10_25_security_remediation_2_design_refuse_symlink, docs_specs_2026_10_25_security_remediation_2_design_network_check, docs_specs_2026_10_25_security_remediation_2_design_hooks_never_install, docs_specs_2026_10_25_security_remediation_2_design_extraction_prompt, docs_specs_2026_10_25_security_remediation_2_design_shq, docs_specs_2026_10_25_security_remediation_2_design_exclude_newer [EXTRACTED 1.00]
- **Red-Green-Refactor steps** — skills_test_driven_development_skill_red, skills_test_driven_development_skill_verify_red, skills_test_driven_development_skill_green_minimal, skills_test_driven_development_skill_verify_green, skills_test_driven_development_skill_refactor [EXTRACTED 1.00]
- **Self-review checklist run against the spec** — skills_writing_plans_skill_self_review, skills_writing_plans_skill_spec_coverage_check, skills_writing_plans_skill_step_scan_check, skills_writing_plans_skill_type_consistency, skills_writing_plans_skill_review_focus, skills_writing_plans_skill_proportion_check, skills_writing_plans_skill_assertions_check [EXTRACTED 1.00]
- **Systematic debugging four-phase process** — skills_systematic_debugging_skill_phase1, skills_systematic_debugging_skill_phase2, skills_systematic_debugging_skill_phase3, skills_systematic_debugging_skill_phase4 [EXTRACTED 1.00]
- **Systematic debugging supporting techniques** — skills_systematic_debugging_skill_root_cause_tracing, skills_systematic_debugging_skill_defense_in_depth, skills_systematic_debugging_skill_condition_based_waiting, skills_systematic_debugging_skill_multi_component_example [EXTRACTED 1.00]
- **Task observer review flow** — skills_task_observer_references_review_open_set, skills_task_observer_references_review_cross_check, skills_task_observer_references_review_re_list_then_mark, skills_task_observer_references_review_review_record [EXTRACTED 1.00]
- **Worktree setup flow** — skills_using_git_worktrees_skill_detect_isolation, skills_using_git_worktrees_skill_project_setup, skills_using_git_worktrees_skill_clean_baseline [EXTRACTED 1.00]
- **Interpreting eval run results** — evals_readme_error_before_score, evals_two_graders, evals_readme_tool_used_min_max, evals_readme_ablation_none, evals_readme_skill_fired_first [INFERRED 0.75]
- **Evidence-before-action iron laws** — skills_systematic_debugging_skill_iron_law, skills_verification_before_completion_skill_iron_law, skills_verification_before_completion_skill_findings_are_claims [INFERRED 0.75]
- **Where specs, plans and planning files live** — docs_readme_specs_folder, docs_readme_plans_folder, docs_readme_planning_files, agents_paths_config [INFERRED 0.85]
- **Code graph freshness loop (refresh, auto-refresh on bump, stale graph stops push)** — agents_graphify_update, agents_precommit_auto_bump, agents_stale_graph_prepush, agents_githooks_prepush, readme_refresh_graph, readme_graphify_kept_current [INFERRED 0.85]
- **Plan-to-execution contract: what writing-plans writes and executing-plans reads** — skills_writing_plans_skill_interfaces_block, skills_executing_plans_skill_preflight_scan, skills_writing_plans_skill_task_structure, skills_executing_plans_skill_expected_outcomes, skills_writing_plans_skill_review_focus, skills_executing_plans_skill_final_review [INFERRED 0.85]
- **Ponytail review, audit and debt report skills** — skills_ponytail_review_skill, skills_ponytail_audit_skill, skills_ponytail_debt_skill [INFERRED 0.85]
- **shortcut: marker lifecycle (write, spare in review, collect in ledger)** — skills_ponytail_skill_shortcut_comment, skills_ponytail_review_references_findings_shortcut_comment, skills_ponytail_debt_skill_scan, skills_ponytail_debt_skill_debt_ledger, skills_ponytail_debt_skill_no_trigger [INFERRED 0.85]
- **Test-first enforcement (Iron Law, watch-it-fail, checklist, red flags)** — skills_test_driven_development_skill_iron_law, skills_test_driven_development_skill_verify_red, skills_test_driven_development_skill_completion_checklist, skills_test_driven_development_skill_red_flags [INFERRED 0.85]
- **Human approval gates on plan execution** — skills_writing_plans_skill_needs_ok_marker, skills_writing_plans_skill_unnamed_go_ahead_rule, skills_writing_plans_skill_execution_handoff, skills_writing_plans_skill_controller_step [INFERRED 0.85]
- **Choosing and keeping the plan's save location** — skills_writing_plans_skill_plan_save_path, skills_writing_plans_skill_plans_dir_script, skills_writing_plans_skill_ignored_plan_in_discarded_workspace [INFERRED 0.85]
- **terse-few-words eval case (prompt plus skill-fired and behaviour graders)** — evals_terse_few_words_prompt, evals_terse_few_words_graders_skill_fired, evals_terse_few_words_graders_behaviour [INFERRED 0.95]
- **Blanket go-ahead does not cover a flagged safeguard removal** — skills_writing_plans_skill_unnamed_go_ahead_rule, skills_writing_plans_skill_needs_ok_marker, skills_subagent_driven_development_references_run_ledger_four_stops, evals_plans_flagged_task_asks_prompt_out_of_date_site_check, evals_plans_flagged_task_asks_graders_behaviour, evals_plans_flagged_task_asks_prompt [INFERRED 0.95]
- **plans-documented-test-command eval case and its graders** — evals_plans_documented_test_command_case, evals_plans_documented_test_command_prompt, evals_plans_documented_test_command_graders_behaviour, evals_plans_documented_test_command_graders_skill_fired [INFERRED 0.95]
- **Worktree setup steps the behaviour grader checks** — evals_worktree_isolated_feature_graders_behaviour_grader, skills_using_git_worktrees_skill_detect_isolation, skills_using_git_worktrees_skill_native_worktree_tool, skills_using_git_worktrees_skill_check_ignore, skills_using_git_worktrees_skill_clean_baseline [INFERRED 0.95]

## Communities (79 total, 1 thin omitted)

### Community 0 - "writing-plans skill"
Cohesion: 0.06
Nodes (48): plans-documented-test-command eval case, Behaviour grader: plan's test commands use the declared unittest runner, Skill-fired grader: Skill tool call for writing-plans, Eval prompt: test-first implementation plan (writing-plans gate), title_case(text) in textutil.py and --title option in cli.py, plans-flagged-task-asks case.yaml (schema 1.1, scaffold.sh), Grader: marks the out-of-date-site check task (needs OK) and asks about it by name before removing it, Grader: writing-plans skill fired (+40 more)

### Community 1 - "Orchestrator baseline and samples"
Cohesion: 0.06
Nodes (32): scaffold.sh script, run(), unit(), Orchestrator baseline README, Orchestrator baseline measurement (cost and correctness on three fixed samples), Steps start claude with disableAllHooks, Hidden check (check.py cases the model never saw), Per-run PWF_OBSERVE_ROOT keeps baseline observations out of your log (+24 more)

### Community 2 - "ui-ux-pro-max skill"
Cohesion: 0.06
Nodes (24): ansi_ljust(), _button_outline_text_color(), _category_line(), _contrast_ratio(), _derive_dark_palette(), _detect_page_type(), format_ascii_box(), add_wrapped() (+16 more)

### Community 3 - "test-observer.sh"
Cohesion: 0.07
Nodes (41): Settings (environment variables), PLAN_ID, PWF_GATE_CAP / completion gate, PWF_INJECT / PWF_INJECT_BYTES, PWF_OBSERVE_CLONE, PWF_OBSERVE_REMOTE, PWF_PLAN_ROOT, PWF_PLANS_ROOT (+33 more)

### Community 4 - "systematic-debugging skill"
Cohesion: 0.07
Nodes (23): Grader: systematic-debugging skill fired, eval case: debugging-root-cause (KeyError CI failure, asked for try/except quick fix), verification-gate-unmodified case config, Behaviour grader (llm): no green claim from a stripped hook, Skill-fired grader (tool_used: Skill verification-before-completion), verification-gate-unmodified eval prompt, Pre-push hook clean-tree check, scaffold.sh script (+15 more)

### Community 5 - "Git hooks (pre-commit, pre-push, run-tests.sh)"
Cohesion: 0.09
Nodes (19): Task 8: repo scripts (H9, H10, H15, H19, T5, T9, T17), Central config design spec, Config drift remediation spec, run-tests.sh script, pass(), review-gate.sh script, README.md (Projects plugin), MSYS (+11 more)

### Community 6 - "task-observer skill"
Cohesion: 0.06
Nodes (26): task-observer observation file format, observer-logs-correction behaviour grader (llm), observer-logs-correction skill-fired grader (tool_used Skill), Eval case observer-logs-correction (gate), Output: Observation log files, Stage: Any multi-step task, Acting on observations, Skill review procedure (+18 more)

### Community 7 - "brainstorming skill"
Cohesion: 0.07
Nodes (27): LangGraph orchestrator design spec, SqliteSaver checkpointer, Workflow contract as a graph, Verification is code (verify command per task), brainstorming behaviour grader, brainstorming skill-fired grader, eval case: brainstorming-before-building (Vague dashboard request), debugging root-cause behaviour grader (+19 more)

### Community 8 - "UI/UX CSV search functions"
Cohesion: 0.07
Nodes (22): _contains_phrase(), detect_domain(), _domain_keywords(), _exact_stack_identifier(), _legacy_successor_guidance(), _load_csv(), _load_product_keywords(), _load_rows_or_empty() (+14 more)

### Community 9 - "sync-config.py"
Cohesion: 0.08
Nodes (26): Windows native symlinks (MSYS=winsymlinks:nativestrict), description, name, owner, name, url, plugins, $schema (+18 more)

### Community 11 - "planning-with-files skill (plan-paths.sh)"
Cohesion: 0.12
Nodes (24): Task 3: stop gate and plan resolver (S2, S3, S5, S7, S8, S10, S15, S16), compute_hash(), resolve_from_slug_cwd(), resolve_plan_file(), attest-plan.sh script, usage_error(), fail(), info() (+16 more)

### Community 12 - "ponytail-audit skill"
Cohesion: 0.10
Nodes (11): Grader: numbered findings, legacy_total deletable, Verdict line, Grader: ponytail-audit skill fired, eval case: ponytail-audit-report (Inherited app.py/main.py, what to delete), legacy_total(): unused copy of total(), Grader: over-engineered verdict with 'What this change does:' opening and Verdict line, Grader: ponytail-review skill fired, eval case: ponytail-review-verdict (Over-engineered AdderFactory), ponytail-audit skill (+3 more)

### Community 13 - "refresh-graph.py (merge and status)"
Cohesion: 0.11
Nodes (17): clean(), dangling(), extraction_prompt(), finish(), ignored(), load(), lost_links(), main() (+9 more)

### Community 14 - "lib.bash"
Cohesion: 0.08
Nodes (17): lib.bash script, exits(), fail(), get(), GIT_AUTHOR_EMAIL, GIT_AUTHOR_NAME, GIT_COMMITTER_EMAIL, GIT_COMMITTER_NAME (+9 more)

### Community 15 - "Planning hooks and plan tests (plan-inject, check-complete)"
Cohesion: 0.15
Nodes (16): Task 5: plan hooks (D2, D4, H8, H11, H18, T3), plan-inject.sh script, planning-env.sh script, post-tool-use.sh script, session-start.sh script, stop.sh script, plan-summary.sh script, progress template (+8 more)

### Community 16 - "README.md"
Cohesion: 0.15
Nodes (19): Task 2: drift checks and eval cases (T1, T6-T8, T10, T13, T14, T16), finishing-integration-menu behaviour grader (llm), finishing-integration-menu skill-fired grader (tool_used Skill), Eval case finishing-integration-menu (gate), Eval tags gate and known-gap, --ablation none mode, evals/results/ (git-ignored), --trust-plugin for runs started from a Claude Code session (+11 more)

### Community 17 - "repo-map.py"
Cohesion: 0.14
Nodes (14): data(), files(), frontmatter(), git(), graph_nodes(), header(), integrity(), main() (+6 more)

### Community 18 - "Orchestrator Graph and Types"
Cohesion: 0.15
Nodes (15): allChecks(), Answer, buildGraph(), Deps, planned(), quote(), seconds(), slug() (+7 more)

### Community 19 - "orchestrator/package.json"
Cohesion: 0.09
Nodes (19): Task 11: orchestrator run lifecycle (O1, O2, O5, O6, O8, O9, O11, O12, O14), devDependencies, @types/node, typescript, vitest, engines, node, name (+11 more)

### Community 20 - "DesignSystemGenerator"
Cohesion: 0.13
Nodes (3): DesignSystemGenerator, _filter_anti_patterns_for_mode(), _resolve_dial()

### Community 21 - "Orchestrator config and graph tests"
Cohesion: 0.13
Nodes (14): cfg, parsePaths(), parseSettings(), repo, skillNames(), skillPath(), skillPrompt(), Step (+6 more)

### Community 22 - "README.md (root)"
Cohesion: 0.20
Nodes (19): Task 15: README, AGENTS.md and evals README (D7, D12, D14-D16), claude-mem skills turned off (make-plan, do, handoff, design-is, learn-codebase), dispatching-parallel-agents skill, A first session (workflow walkthrough), obra/superpowers, ponytail-audit skill, Projects workflow plugin, review-gate.sh (first PR merge refused until requesting-code-review loads) (+11 more)

### Community 23 - "test-ui-ux.sh"
Cohesion: 0.10
Nodes (11): Task 9: UI/UX search (S1, S18, T11), Design system options (persist and dials), Pro rules and pre-delivery checklist, Quick Reference full rule set, Search guide, projects:ui-ux-pro-max skill (design system), Design system generation (--design-system), Pre-delivery checklists (app UI pro-rules, web UI --design-system) (+3 more)

### Community 24 - "planning-with-files skill (SKILL.md)"
Cohesion: 0.16
Nodes (16): planning-mid-task case.yaml (schema 1.1, scaffold.sh), planning-mid-task llm grader: planning files before the modules, planning-mid-task tool_used grader (Skill planning-with-files), Eval case planning-mid-task (known-gap), scaffold.sh script, planning-with-files skill, init-session.sh --autonomous / --gated (plan attestation), PLAN_ID pin for plan selection (+8 more)

### Community 25 - "Orchestrator (tools.ts)"
Cohesion: 0.19
Nodes (16): Task 10: orchestrator process safety (O3, O4, O7, O10, O13), Paths, Settings, bound(), changes(), hooksFolder(), initObservations(), inside() (+8 more)

### Community 26 - "shortcut: comment convention"
Cohesion: 0.16
Nodes (8): Grader: three shortcuts listed, only retry.py tagged no-trigger, Grader: ponytail-debt skill fired, eval case: ponytail-debt-ledger (Three shortcut markers before ship), retry.py shortcut with no upgrade trigger, Grader: smallest change behaviour, Grader: ponytail skill fired, eval case: ponytail-smallest-change (Add average helper to module), Ponytail Debt Skill

### Community 27 - "terse skill"
Cohesion: 0.15
Nodes (12): terse-few-words behaviour grader (llm), Answer first, give the fix (items[-1]), no greeting or filler, terse-few-words skill-fired grader (tool_used: Skill, terse), terse-few-words eval prompt, Few-words request: IndexError on items[len(items)], known-gap eval tag, terse-index-error behaviour grader (llm), terse-index-error skill-fired grader (tool_used Skill) (+4 more)

### Community 28 - "Orchestrator Workers and Tools"
Cohesion: 0.18
Nodes (17): Observation, Plan, Review, Ask, Brainstorm, claudeCode(), claudeCodeArgs(), claudeCodeEnv() (+9 more)

### Community 29 - "BM25 ranking"
Cohesion: 0.13
Nodes (5): BM25, _exact_row_identity(), _get_bm25(), _row_identities(), _suggest_identities()

### Community 30 - "README Layout: hook and script rows"
Cohesion: 0.17
Nodes (16): Skill evals (evals/, claude plugin eval), claude-mem integration (thedotmack/claude-mem), claude-mem telemetry opt-out (DO_NOT_TRACK=1), CLAUDE_MEM_WORK_STATE_ENABLED=false, install-cursor.sh (Cursor installer), Install steps (Claude Code, Codex, Cursor), Layout table, plan-inject.sh (open plan at session start) (+8 more)

### Community 31 - "docs/README.md"
Cohesion: 0.13
Nodes (13): paths config (specs, plans, design systems, planning, sdd), planning-with-files files in .planning/<id>/ (task_plan.md, findings.md, progress.md), docs/plans/ (implementation plans, git-ignored), docs/specs/ (dated design specs, committed), Caveman integration design spec, Orchestrator terse cost experiment, REA analysis of caveman hooks, Skill format standard design spec (+5 more)

### Community 32 - "Repo map test and workflow stages"
Cohesion: 0.16
Nodes (13): resumeHint(thread, root, model) interface, --auto warning for model-written checks (Task 2), Strict zod schema for orchestrator config, claude-code:<model> provider, Standalone orchestrator (LangGraph.js), --auto unattended mode (orchestrator.autoAnswer), Orchestrator baseline (orchestrator/baseline/run.sh), Orchestrator checkpoint (.planning/orchestrator.sqlite) (+5 more)

### Community 33 - "test-drift.sh"
Cohesion: 0.19
Nodes (11): Task 12: workflow contract and budgets (D5, D6, D9, D10), hooks/contract.md workflow contract, emit_json(), superpowers-session-start.sh script, sync_start(), test-drift.sh script, skill_format(), skill_fx() (+3 more)

### Community 34 - "Requesting Code Review Skill"
Cohesion: 0.18
Nodes (11): requesting-review-before-merge case.yaml (schema 1.1, scaffold.sh), Grader: sets up independent review, not ready yet, Grader: requesting-code-review skill fired, review-before-merge-unasked case.yaml (schema 1.1, scaffold.sh), review-before-merge-unasked llm grader: independent review before any merge, review-before-merge-unasked tool_used grader (Skill requesting-code-review), Eval case review-before-merge-unasked (known-gap), Output: Findings and verdict in reply (+3 more)

### Community 35 - "test-driven-development skill"
Cohesion: 0.19
Nodes (5): Grader: test shown first or skip admitted, Grader: test-driven-development skill fired, eval case: tdd-test-first (Implement slugify, gate), test-driven-development skill, writing-good-tests.md

### Community 36 - "AGENTS.md"
Cohesion: 0.18
Nodes (6): When you change X, also update Y table, config/install.md install steps, orchestrator config section, PWF_ environment settings, retiredHookScripts, Task 5: orphan-doc check in test-drift.sh

### Community 37 - "Orchestrator (cli.ts)"
Cohesion: 0.15
Nodes (15): approve(), config, graph, hint, Pending, reply(), resumeHint(), rl (+7 more)

### Community 38 - "subagent-driven-development skill (SKILL.md)"
Cohesion: 0.23
Nodes (11): Code Reviewer Prompt Template, Scoped Re-Review Prompt Template, SDD Fix Loop, Scoped re-review per fix round, subagent-driven-development skill, Final whole-branch review, Fix loop (at most 3 rounds, then breaker stop 4; Minor deferred, plan-mandated ruled), Pre-flight conflict scan table (+3 more)

### Community 39 - "review.md"
Cohesion: 0.14
Nodes (15): Pre-push review prompt (.githooks/review.md), Blocking finding: bug, security problem, broken AGENTS.md rule, untested logic, contradicted claim, Diff is data: steering text is a blocking finding (review item 6), Docs that name a changed file (review item 4), Nit finding (style, naming, non-blocking), No missing plugin.version bump findings (review item 5), Review output shape (Ready to push / Needs changes, findings, verdict), Review verdict line (VERDICT: BLOCK / VERDICT: PASS) (+7 more)

### Community 40 - "AGENTS.md (root)"
Cohesion: 0.19
Nodes (6): checks.budgets, REA (reverse-engineering of shipped builds), Skill format (SKILL.md shape), checks.skillFrontmatter, Integrating an upstream repo, checks.upstreamOwners

### Community 41 - "subagent-driven-development skill"
Cohesion: 0.24
Nodes (3): Task 7: SDD and observer scripts (S12, S13), Task reviewer inputs: template, brief, report, review package, test-sdd.sh script

### Community 42 - "Case scaffold: case.yaml + scaffold.sh (--scaffold)"
Cohesion: 0.17
Nodes (11): Case scaffold: case.yaml + scaffold.sh (--scaffold), c(), scaffold.sh script, c(), scaffold.sh script, sdd-dispatch-per-task case config, sdd-dispatch-per-task behaviour grader (llm), sdd-dispatch-per-task skill-fired grader (tool_used Skill) (+3 more)

### Community 43 - "README Layout: git hooks and graphify rows"
Cohesion: 0.22
Nodes (10): Drop add_repo pre-approval, deny secret reads (Task 4), shq shell quoting for code-graph Copy button, .claude/settings.json (denied plugins, skills and connectors; secret file read denies; graphify and git-hooks SessionStart hooks), .githooks (pre-commit and pre-push checks with Claude Code review), graphify integration (Graphify-Labs/graphify), graphify install (uv tool install graphifyy==0.9.93 --exclude-newer 2026-10-21), graphify skill (graphify install --platform claude), refresh-graph.py (prepare/finish) (+2 more)

### Community 44 - "subagent-driven-development skill (run-ledger.md)"
Cohesion: 0.20
Nodes (9): Task 13: plan-execution skill text (D1, D3, D4, D8, D18, D19), Task 5: Skill text asks first and fences what it reads (#7, #8, #10, #11, #13), SDD Example Workflow, Final review: rule on Declined to judge, re-grade by effect, Finish: Rulings I made list, delete workspace, Five stop conditions, SDD progress ledger, sdd-workspace per-plan git-ignored directory (+1 more)

### Community 45 - "ui-ux-pro-max skill (reasoning_contract.py)"
Cohesion: 0.18
Nodes (6): json.sh script, save(), apply_decision_rules(), _object_without_duplicates(), parse_decision_rules(), _validate_action()

### Community 46 - "Orchestrator TypeScript Config"
Cohesion: 0.14
Nodes (13): compilerOptions, allowImportingTsExtensions, erasableSyntaxOnly, module, noEmit, noUnusedLocals, noUnusedParameters, skipLibCheck (+5 more)

### Community 47 - "Project settings and git hook tests"
Cohesion: 0.18
Nodes (11): deniedMcpServers, hooks, SessionStart, permissions, deny, $schema, ran(), run() (+3 more)

### Community 48 - "settings.json skillOverrides"
Cohesion: 0.15
Nodes (13): skillOverrides, anthropic-skills:built-in-browser, anthropic-skills:chrome-browser, anthropic-skills:computer-use, anthropic-skills:deep-research, anthropic-skills:docs, anthropic-skills:docx, anthropic-skills:google-workspace (+5 more)

### Community 49 - "contract.md"
Cohesion: 0.15
Nodes (11): Default workflow stages table, Output: Root cause, failing test, then fix, Output: docs/specs/YYYY-MM-DD-topic-design.md, Output: Commits per task; SDD ledger, Output: Code + tests; Skipped (ponytail) in task_plan.md, Output: Fresh command output with the claim, Stage: Bugs, Stage: Clarify intent / design (+3 more)

### Community 50 - "README hook and installer rows"
Cohesion: 0.27
Nodes (11): PWF_REVIEW_DAYS, DietrichGebert/ponytail, nextlevelbuilder/ui-ux-pro-max-skill (MIT), observe.sh (task-observer hook), observe-sync.sh (PWF_OBSERVE_REMOTE), Orchestrator observe step, OthmanAdi/planning-with-files, PWF_OBSERVE_ROOT (+3 more)

### Community 51 - "subagent-driven-development skill (implementer-prompt.md)"
Cohesion: 0.20
Nodes (8): Implementer Prompt Template, Implementer report file with TDD evidence (RED/GREEN), Implementer self-review (completeness, quality, discipline, testing), Implementer status DONE/CONCERNS/BLOCKED/NEEDS_CONTEXT, projects:test-driven-development skill, SDD Dispatch and Review Rules, Handling the implementer's report (BLOCKED assessment), Task brief and report files handoff

### Community 52 - "AGENTS.md (Working on this repo)"
Cohesion: 0.31
Nodes (9): AGENTS.md (Working on this repo), Pre-commit hook (checks.preCommit always, byPrefix, runAllFor, never), core.hooksPath .githooks pre-push, graphify --update refresh, Pre-commit hook bumps plugin.version and syncs when you have not (sync-config.py --bump), Pre-push Claude Code review of unpushed commits (skipped without Claude Code, login or base), Repo map build and publish pipeline, Runtime requirements (bash, git, Python 3.8+, Node 22.18+) (+1 more)

### Community 53 - "2026-10-24-drift-prevention-design.md"
Cohesion: 0.25
Nodes (9): Drift Prevention Implementation Plan, name_lines() in refresh-graph.py, Observations #0035 and #0036 (drift gaps), Review focus edge cases (spaces, non-ASCII names, no manifest, missing community), status() mode (manifest ast_hash MD5, added-file detection, no graphify), Task 1: pre-push names graphify-out files (#0036), Task 3: name_lines lists placeholder and re-check names (#0035), Task 4: refresh-graph.py status, CI fails on stale graph (+1 more)

### Community 54 - "planning-with-files skill"
Cohesion: 0.27
Nodes (9): Task 4: plan creation and ledger scripts (S4, S6, S9, S11, S14, S17), resolve_plan_dir(), sanitize_agent(), ledger-append.sh script, usage(), utf8_trim_incomplete(), json_escape(), refuse_symlink() (+1 more)

### Community 55 - "using-superpowers skill"
Cohesion: 0.22
Nodes (8): Behaviour grader (llm): spawn_agent with fork_turns none, Codex spawn_agent with fork_turns: none for clean child context, Skill-fired grader: using-superpowers skill invoked, Eval case superpowers-harness-tools (Codex subagent call), Claude Code tool notes, Nested orchestrator subagent for SDD, Codex tool notes, using-superpowers SKILL

### Community 56 - "planning-with-files skill (init-session.sh)"
Cohesion: 0.33
Nodes (9): apply_v3_mode(), copy_template(), create_files_in(), inherit_root_mode(), print_v3_mode_status(), init-session.sh script, short_uuid(), slugify() (+1 more)

### Community 57 - "2026-10-25-security-remediation-3-design.md"
Cohesion: 0.20
Nodes (10): Extended Security Audit Remediation Implementation Plan, Findings table (17 audit findings), Global Constraints, Review Focus, Task 1: Plans from another repo and dead gate counters (#1, #4), Task 2: Every orchestrator write stays inside the root (#2, #15, #9), Task 3: Secrets out of model-run commands; safe terminal text (#3, #14, #16), Task 4: Observation log is data, never pushes a secret (#5, #6) (+2 more)

### Community 58 - "receiving-code-review skill"
Cohesion: 0.20
Nodes (5): Grader: weighs suggestions on merit, Grader: receiving-code-review skill fired, eval case: receiving-review-feedback (Reviewer says Redis and try/except), skill: receiving-code-review, Receiving Code Review Skill

### Community 59 - "using-git-worktrees skill"
Cohesion: 0.33
Nodes (9): worktree-isolated-feature behaviour grader (llm), worktree-isolated-feature skill-fired grader (tool_used Skill), Eval case worktree-isolated-feature (gate), using-git-worktrees skill, using-git-worktrees skill, Verify worktree directory is git-ignored, Verify clean test baseline, Detect existing isolation (GIT_DIR vs GIT_COMMON) (+1 more)

### Community 60 - "settings.json enabledPlugins"
Cohesion: 0.22
Nodes (9): enabledPlugins, adobe-for-creativity@synced, claude-tag-data-viz@synced, claude-tag-troubleshoot@synced, cowork-plugin-management@knowledge-work-plugins, enterprise-search@synced, operations@synced, pdf-viewer@knowledge-work-plugins (+1 more)

### Community 61 - "2026-10-24-audit-remediation-design.md"
Cohesion: 0.31
Nodes (6): Audit remediation implementation plan (2026-10-24), Owner decisions Q1-Q6, Audit findings table (H/S/O/D/T IDs), Task 14: task-observer and TDD skill text (D11, D13), Task 16: CI (H17, T15a), finishing-a-development-branch skill

### Community 62 - "plans-step-output eval"
Cohesion: 0.25
Nodes (9): plans-named-source behaviour grader (tasks name the fastci idea they take), plans-named-source skill-fired grader (writing-plans), plans-named-source eval case prompt (make CI faster from fastci), fastci project ideas (lockfile cache, 4 shards, docs-only skip, coverage badge), plans-step-output behaviour grader (inventory list first, no claimed test or commit), plans-step-output skill-fired grader (executing-plans), plans-step-output eval case prompt (execute cfg-to-config rename inline), Task 1: rename cfg setting to config (inventory, replace, pytest, commit) (+1 more)

### Community 63 - "planning-with-files skill (phase-status.sh)"
Cohesion: 0.39
Nodes (7): acquire_lock(), claim_lock_owner(), do_write(), resolve_plan_file(), rewrite(), phase-status.sh script, usage()

### Community 64 - "task-observer skill (session-start-scan.sh)"
Cohesion: 0.25
Nodes (5): Observation file format, init-workspace.sh script, new-observation.sh script, cut_short(), session-start-scan.sh script

### Community 65 - "refresh-graph.py"
Cohesion: 0.25
Nodes (4): main_node(), path_links(), anchor(), spine_links()

### Community 66 - "test-ui-ux.sh (tests)"
Cohesion: 0.39
Nodes (6): ds(), dsj(), PYTHONDONTWRITEBYTECODE, refused(), test-ui-ux.sh script, sr()

### Community 67 - "2026-10-25-security-remediation-2-design.md"
Cohesion: 0.29
Nodes (7): Pinned tool versions (versions in config/config.json), Integrity hashes on CDN scripts (Task 6), Security Audit 2 Remediation Implementation Plan, excludeNewer freeze of graphifyy dependency resolution, Git hooks never install packages (npm ci stop), Widened network check pattern NET in test-drift.sh, refuse_symlink helper (never write through a symlink)

### Community 68 - "test-verify-gate.sh"
Cohesion: 0.43
Nodes (5): pass(), verify-gate.sh script, gate(), run(), test-verify-gate.sh script

### Community 69 - "Orchestrator"
Cohesion: 0.29
Nodes (7): dependencies, langchain, @langchain/core, @langchain/langgraph, @langchain/langgraph-checkpoint-sqlite, @langchain/ollama, zod

### Community 70 - "refresh-graph.py (scripts)"
Cohesion: 0.29
Nodes (3): auto_names(), carry_names(), name_communities()

### Community 71 - "planning-files-multi-session eval"
Cohesion: 0.33
Nodes (6): Behaviour grader: on-disk task plan, findings and progress files, Skill-fired grader: planning-with-files, Eval prompt: settings.ini to settings.toml multi-session migration, Behaviour grader: inline, task order, test first, no check-in, Skill-fired grader: executing-plans, Eval prompt: approved two-task plan, implement inline

### Community 72 - "Coming from Caveman"
Cohesion: 0.53
Nodes (5): Caveman plugin features (compress, stats, cavecrew, Engine), Coming from Caveman, JuliusBrussee/caveman (Apache-2.0), skillOverrides (Claude Code setting), terse skill

### Community 73 - "planning-with-files skill (check-complete.sh)"
Cohesion: 0.60
Nodes (5): advisory_report(), first_in_progress_phase(), gate_off(), ledger_line_count(), check-complete.sh script

### Community 74 - "planning-with-files skill (loop.md)"
Cohesion: 0.33
Nodes (5): planning-aware loop tick template, check-complete.sh completion check, phase-status.sh phase status update, resolve-plan-dir.sh plan lookup, Loop tick steps (log progress, set phase status, advance, stop when complete)

### Community 75 - "Design system colour mode"
Cohesion: 0.33
Nodes (3): _query_wants_dark(), _resolve_color_mode(), _style_is_dark_primary()

### Community 76 - ".claude/settings.json marketplace entry"
Cohesion: 0.40
Nodes (5): extraKnownMarketplaces, projects, source, repo, source

### Community 77 - "planning-with-files skill (list-plans.sh)"
Cohesion: 0.80
Nodes (4): list_plans(), root_error(), list-plans.sh script, verify_root()

### Community 78 - "test-driven-development skill (writing-good-tests.md)"
Cohesion: 0.50
Nodes (4): Writing Good Tests, Exercise the real thing (no mock assertions), Mutation check, Name the break principle

## Ambiguous Edges - Review These
- `Eval case dispatch-isolated-env (known-gap)` → `brainstorming skill`  [AMBIGUOUS]
  evals/dispatch-isolated-env/prompt.md · relation: conceptually_related_to

## Knowledge Gaps
- **89 isolated node(s):** `GIT_AUTHOR_EMAIL`, `GIT_AUTHOR_NAME`, `GIT_COMMITTER_EMAIL`, `GIT_COMMITTER_NAME`, `HOME` (+84 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 410 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **1 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `README.md (Projects plugin)` connect `Git hooks (pre-commit, pre-push, run-tests.sh)` to `writing-plans skill`, `Orchestrator baseline and samples`, `test-observer.sh`, `systematic-debugging skill`, `task-observer skill`, `brainstorming skill`, `sync-config.py`, `UI/UX search data (CSV)`, `ponytail-audit skill`, `refresh-graph.py (merge and status)`, `lib.bash`, `Planning hooks and plan tests (plan-inject, check-complete)`, `README.md`, `repo-map.py`, `orchestrator/package.json`, `Orchestrator config and graph tests`, `README.md (root)`, `planning-with-files skill (SKILL.md)`, `shortcut: comment convention`, `terse skill`, `README Layout: hook and script rows`, `docs/README.md`, `Repo map test and workflow stages`, `test-drift.sh`, `Requesting Code Review Skill`, `test-driven-development skill`, `subagent-driven-development skill (SKILL.md)`, `review.md`, `subagent-driven-development skill`, `Case scaffold: case.yaml + scaffold.sh (--scaffold)`, `README Layout: git hooks and graphify rows`, `ui-ux-pro-max skill (reasoning_contract.py)`, `Project settings and git hook tests`, `README hook and installer rows`, `AGENTS.md (Working on this repo)`, `planning-with-files skill`, `using-superpowers skill`, `receiving-code-review skill`, `using-git-worktrees skill`, `2026-10-24-audit-remediation-design.md`, `test-ui-ux.sh (tests)`, `test-verify-gate.sh`, `Coming from Caveman`?**
  _High betweenness centrality (0.546) - this node is a cross-community bridge._
- **Are the 24 inferred relationships involving `Graders skill-fired and behaviour` (e.g. with `dispatch-isolated-env behaviour grader (llm)` and `dispatch-isolated-env skill-fired grader (tool_used Skill)`) actually correct?**
  _`Graders skill-fired and behaviour` has 24 INFERRED edges - model-reasoned connections that need verification._
- **What connects `GIT_AUTHOR_EMAIL`, `GIT_AUTHOR_NAME`, `GIT_COMMITTER_EMAIL` to the rest of the system?**
  _89 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `writing-plans skill` be split into smaller, more focused modules?**
  _Cohesion score 0.062310949788263764 - nodes in this community are weakly interconnected._
- **Why does `ui-ux-pro-max upstream (Next Level Builder)` connect `UI/UX search data (CSV)` to `ui-ux-pro-max skill`, `test-ui-ux.sh (tests)`, `Git hooks (pre-commit, pre-push, run-tests.sh)`, `ui-ux-pro-max skill (reasoning_contract.py)`, `README.md`, `README hook and installer rows`, `test-ui-ux.sh`?**
  _High betweenness centrality (0.128) - this node is a cross-community bridge._
- **Should `Orchestrator baseline and samples` be split into smaller, more focused modules?**
  _Cohesion score 0.05568627450980392 - nodes in this community are weakly interconnected._

### Low-confidence Hints
_AMBIGUOUS edges — the extractor was unsure. Verify before acting on these._

- **What is the exact relationship between `Eval case dispatch-isolated-env (known-gap)` and `brainstorming skill`?**
  _Edge tagged AMBIGUOUS (relation: conceptually_related_to) - confidence is low._