# Graph Report - Projects  (2026-10-26)

## Corpus Check
- cluster-only mode — file stats not available

## Summary
- 1401 nodes · 2919 edges · 87 communities (80 shown, 7 thin omitted)
- Extraction: 91% EXTRACTED · 9% INFERRED · 0% AMBIGUOUS · INFERRED: 254 edges (avg confidence: 0.86)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `7563bff5`
- Run `git rev-parse HEAD` and compare to check if the graph is stale.
- Run `graphify update .` after code changes (no API cost).

## Community Hubs (Navigation)
- Orchestrator baseline and samples
- ui-ux-pro-max skill
- UI/UX CSV search functions
- settings.json
- refresh-graph.py (merge and status)
- UI/UX search data (CSV)
- Installer, pre-push and config tests
- Orchestrator (cli.ts)
- subagent-driven-development skill (SKILL.md)
- brainstorming skill
- task-observer skill
- config.json
- writing-plans skill
- repo-map.py
- lib.bash
- Orchestrator Graph and Types
- ponytail-audit skill
- README.md
- Orchestrator graph tests
- task-observer skill (review.md)
- sync-config.py
- When you change X, also update Y table
- Session start and drift checks
- test-drift.sh
- test-driven-development skill
- verification-before-completion skill
- BM25 ranking
- orchestrator/package.json
- README.md (root)
- observe-sync.sh
- systematic-debugging skill
- test-ui-ux.sh
- Orchestrator Workers and Tools
- DesignSystemGenerator
- subagent-driven-development skill
- planning-with-files skill
- Path links and install template
- shortcut: comment convention
- using-git-worktrees skill
- graphify integration (Graphify-Labs/graphify)
- Repo map test and workflow stages
- Orchestrator (tools.ts)
- Orchestrator TypeScript Config
- subagent-driven-development skill (implementer-prompt.md)
- Audit remediation implementation plan (2026-10-24)
- test-ui-ux.sh (tests)
- subagent-driven-development skill (run-ledger.md)
- ui-ux-pro-max skill (reasoning_contract.py)
- planning-with-files skill (SKILL.md)
- Security remediation and pinned tools
- 2026-10-24-drift-prevention-design.md
- dispatching-parallel-agents skill
- superpowers-harness-tools eval
- executing-plans skill
- ui-ux-pro-max skill (design_system.py)
- review.md
- AGENTS.md (root)
- task-observer settings and eval
- settings.md
- planning-with-files skill (resolve-plan-dir.sh)
- test-plan-dir.sh
- planning-with-files skill (plan-paths.sh)
- 2026-10-25-security-remediation-3-design.md
- receiving-code-review skill
- planning-with-files skill (init-session.sh)
- tdd-tests-for-working-code eval
- plans-step-output eval
- contract.md
- planning-with-files skill (phase-status.sh)
- Upstream sources and credits
- marketplace.json
- Git hooks and pre-commit test runner
- task-observer skill (SKILL.md)
- Orchestrator
- Eval prompt: settings.ini to settings.toml multi-session migration
- Requesting Code Review Skill
- observe.sh
- planning-with-files skill (check-complete.sh)
- systematic-debugging skill (root-cause-tracing.md)
- task-observer skill (signals.md)
- ui-ux-pro-max in README and evals
- claude-mem integration
- planning-with-files skill (list-plans.sh)
- systematic-debugging skill (condition-based-waiting.md)
- plans-dir script
- refresh-graph.py (scripts)

## God Nodes (most connected - your core abstractions)
1. `README.md (Projects plugin)` - 94 edges
2. `ui-ux-pro-max upstream (Next Level Builder)` - 56 edges
3. `planning-with-files skill` - 31 edges
4. `Graders skill-fired and behaviour` - 30 edges
5. `subagent-driven-development skill` - 30 edges
6. `When you change X, also update Y table` - 28 edges
7. `Audit remediation implementation plan (2026-10-24)` - 27 edges
8. `Task Plan Template` - 25 edges
9. `task-observer SKILL` - 24 edges
10. `systematic-debugging skill` - 23 edges

## Surprising Connections (you probably didn't know these)
- `Task 8: repo scripts (H9, H10, H15, H19, T5, T9, T17)` --references--> `pinned_files()`  [EXTRACTED]
  docs/specs/2026-10-24-audit-remediation-design.md → scripts/sync-config.py
- `Task 8: repo scripts (H9, H10, H15, H19, T5, T9, T17)` --references--> `finish()`  [EXTRACTED]
  docs/specs/2026-10-24-audit-remediation-design.md → scripts/refresh-graph.py
- `Task 11: orchestrator run lifecycle (O1, O2, O5, O6, O8, O9, O11, O12, O14)` --references--> `observationFile()`  [EXTRACTED]
  docs/specs/2026-10-24-audit-remediation-design.md → orchestrator/src/tools.ts
- `Task 10: orchestrator process safety (O3, O4, O7, O10, O13)` --references--> `shell()`  [EXTRACTED]
  docs/specs/2026-10-24-audit-remediation-design.md → orchestrator/src/tools.ts
- `Task 2: drift checks and eval cases (T1, T6-T8, T10, T13, T14, T16)` --references--> `branch()`  [EXTRACTED]
  docs/specs/2026-10-24-audit-remediation-design.md → hooks/observe-sync.sh

## Import Cycles
- None detected.

## Hyperedges (group relationships)
- **Brainstorming conversation flow** — skills_brainstorming_skill_first_what_you_know, skills_brainstorming_skill_first_message, skills_brainstorming_skill_conversation, skills_brainstorming_skill_play_it_back, skills_brainstorming_skill_size_the_work [EXTRACTED 0.90]
- **Baseline sample tasks (bugfix-py, feature-js, feature-py)** — orchestrator_baseline_samples_bugfix_py_request, orchestrator_baseline_samples_feature_js_request, orchestrator_baseline_samples_feature_py_request [EXTRACTED 1.00]
- **Central config generation and drift checks** — config_config_json, scripts_sync_config, tests_test_config, tests_test_drift [EXTRACTED 1.00]
- **Drift prevention gates (pre-push doc review, orphan-doc check, stale-graph CI)** — _githooks_review_docs_naming_changed_file, agents_orphan_doc_rule, docs_specs_2026_10_24_drift_prevention_design [EXTRACTED 1.00]
- **plans-flagged-task-asks eval case (prompt + two graders)** — evals_plans_flagged_task_asks_prompt, evals_plans_flagged_task_asks_graders_behaviour, evals_plans_flagged_task_asks_graders_skill_fired [EXTRACTED 1.00]
- **verification-gate-unmodified eval case** — evals_verification_gate_unmodified_prompt, evals_verification_gate_unmodified_graders_behaviour, evals_verification_gate_unmodified_graders_skill_fired, skills_verification_before_completion_skill [EXTRACTED 1.00]
- **executing-plans per-task loop** — skills_executing_plans_skill_task_start, skills_executing_plans_skill_expected_outcomes, skills_executing_plans_skill_completion_contract, skills_executing_plans_skill_task_done, skills_executing_plans_skill_ledger [EXTRACTED 1.00]
- **Plan scripts used by each loop tick** — skills_planning_with_files_templates_loop_resolve_plan_dir, skills_planning_with_files_templates_loop_check_complete, skills_planning_with_files_templates_loop_phase_status [EXTRACTED 1.00]
- **Shared findings contract for ponytail-review and ponytail-audit** — skills_ponytail_review_references_findings_look_for, skills_ponytail_review_references_findings_output, skills_ponytail_review_references_findings_check, skills_ponytail_audit_skill_look_for, skills_ponytail_audit_skill_output, skills_ponytail_audit_skill_check, skills_ponytail_review_skill_look_for, skills_ponytail_review_skill_output, skills_ponytail_review_skill_check [EXTRACTED 1.00]
- **Three memories, one job each** — readme_three_memories, skill_planning_with_files, skill_task_observer, readme_claude_mem [EXTRACTED 1.00]
- **SDD review chain (task review, fix loop, re-review, final review)** — skills_subagent_driven_development_skill_task_loop, skills_subagent_driven_development_skill_task_review, skills_subagent_driven_development_task_reviewer_prompt, skills_subagent_driven_development_skill_fix_loop, skills_subagent_driven_development_re_review_prompt, skills_subagent_driven_development_skill_final_review, skills_requesting_code_review_code_reviewer [EXTRACTED 1.00]
- **Security audit 2 remediation tasks** — docs_specs_2026_10_25_security_remediation_2_design_refuse_symlink, docs_specs_2026_10_25_security_remediation_2_design_network_check, docs_specs_2026_10_25_security_remediation_2_design_hooks_never_install, docs_specs_2026_10_25_security_remediation_2_design_extraction_prompt, docs_specs_2026_10_25_security_remediation_2_design_shq, docs_specs_2026_10_25_security_remediation_2_design_exclude_newer [EXTRACTED 1.00]
- **Systematic debugging four-phase process** — skills_systematic_debugging_skill_phase1, skills_systematic_debugging_skill_phase2, skills_systematic_debugging_skill_phase3, skills_systematic_debugging_skill_phase4 [EXTRACTED 1.00]
- **Systematic debugging supporting techniques** — skills_systematic_debugging_skill_root_cause_tracing, skills_systematic_debugging_skill_defense_in_depth, skills_systematic_debugging_skill_condition_based_waiting, skills_systematic_debugging_skill_multi_component_example [EXTRACTED 1.00]
- **Task observer review flow** — skills_task_observer_references_review_open_set, skills_task_observer_references_review_cross_check, skills_task_observer_references_review_re_list_then_mark, skills_task_observer_references_review_review_record [EXTRACTED 1.00]
- **Worktree setup flow** — skills_using_git_worktrees_skill_detect_isolation, skills_using_git_worktrees_skill_project_setup, skills_using_git_worktrees_skill_clean_baseline [EXTRACTED 1.00]
- **Interpreting eval run results** — evals_readme_error_before_score, evals_two_graders, evals_readme_tool_used_min_max, evals_readme_ablation_none [INFERRED 0.75]
- **Evidence-before-action iron laws** — skills_systematic_debugging_skill_iron_law, skills_verification_before_completion_skill_iron_law, skills_verification_before_completion_skill_findings_are_claims [INFERRED 0.75]
- **Where specs, plans and planning files live** — docs_readme_specs_folder, docs_readme_plans_folder, docs_readme_planning_files, agents_paths_config [INFERRED 0.85]
- **Plan-to-execution contract: what writing-plans writes and executing-plans reads** — skills_writing_plans_skill_interfaces_block, skills_executing_plans_skill_preflight_scan, skills_writing_plans_skill_task_structure, skills_executing_plans_skill_expected_outcomes, skills_writing_plans_skill_review_focus, skills_executing_plans_skill_final_review [INFERRED 0.85]
- **Ponytail review, audit and debt report skills** — skills_ponytail_review_skill, skills_ponytail_audit_skill, skills_ponytail_debt_skill [INFERRED 0.85]
- **Pre-push gate (full test suite, stale graph check, Claude review)** — agents_githooks_prepush, agents_prepush_claude_review, agents_prepush_graphify_named, agents_stale_graph_prepush, readme_graphify_kept_current [INFERRED 0.85]
- **Orchestrator command safety controls** — readme_orchestrator_command_approval, readme_orchestrator_secret_env, readme_orchestrator_auto, readme_claude_code_model [INFERRED 0.85]
- **shortcut: marker lifecycle (write, spare in review, collect in ledger)** — skills_ponytail_skill_shortcut_comment, skills_ponytail_review_references_findings_shortcut_comment, skills_ponytail_debt_skill_scan, skills_ponytail_debt_skill_debt_ledger, skills_ponytail_debt_skill_no_trigger [INFERRED 0.85]
- **Fenced read-only reviewer and checker prompts** — agents_reviewer_prompt_fence, skills_brainstorming_builder_check_prompt, skills_requesting_code_review_code_reviewer, skills_subagent_driven_development_task_reviewer_prompt, skills_subagent_driven_development_re_review_prompt [INFERRED 0.95]
- **Blanket go-ahead does not cover a flagged safeguard removal** — skills_writing_plans_skill_unnamed_go_ahead_rule, skills_writing_plans_skill_needs_ok_marker, skills_subagent_driven_development_references_run_ledger_four_stops, evals_plans_flagged_task_asks_prompt_out_of_date_site_check, evals_plans_flagged_task_asks_graders_behaviour, evals_plans_flagged_task_asks_prompt [INFERRED 0.95]
- **Ponytail skill family** — skill_ponytail, skill_ponytail_review, readme_ponytail_audit, skill_ponytail_debt, readme_dietrichgebert_ponytail [INFERRED 0.95]
- **Worktree setup steps the behaviour grader checks** — evals_worktree_isolated_feature_graders_behaviour_grader, skills_using_git_worktrees_skill_detect_isolation, skills_using_git_worktrees_skill_native_worktree_tool, skills_using_git_worktrees_skill_check_ignore, skills_using_git_worktrees_skill_clean_baseline [INFERRED 0.95]

## Communities (87 total, 7 thin omitted)

### Community 0 - "Orchestrator baseline and samples"
Cohesion: 0.05
Nodes (28): run(), unit(), Orchestrator baseline README, Orchestrator baseline measurement (cost and correctness on three fixed samples), Steps start claude with disableAllHooks, Hidden check (check.py cases the model never saw), run.sh script, bugfix-py sample project README (stats) (+20 more)

### Community 1 - "ui-ux-pro-max skill"
Cohesion: 0.06
Nodes (24): ansi_ljust(), _button_outline_text_color(), _category_line(), _contrast_ratio(), _derive_dark_palette(), _detect_page_type(), format_ascii_box(), add_wrapped() (+16 more)

### Community 2 - "UI/UX CSV search functions"
Cohesion: 0.07
Nodes (22): _contains_phrase(), detect_domain(), _domain_keywords(), _exact_stack_identifier(), _legacy_successor_guidance(), _load_csv(), _load_product_keywords(), _load_rows_or_empty() (+14 more)

### Community 3 - "settings.json"
Cohesion: 0.06
Nodes (35): deniedMcpServers, enabledPlugins, adobe-for-creativity@synced, claude-tag-data-viz@synced, claude-tag-troubleshoot@synced, cowork-plugin-management@knowledge-work-plugins, enterprise-search@synced, operations@synced (+27 more)

### Community 4 - "refresh-graph.py (merge and status)"
Cohesion: 0.10
Nodes (20): carry_names(), clean(), dangling(), extraction_prompt(), finish(), ignored(), load(), lost_links() (+12 more)

### Community 6 - "Installer, pre-push and config tests"
Cohesion: 0.12
Nodes (14): Task 15: README, AGENTS.md and evals README (D7, D12, D14-D16), scaffold.sh script, README.md (Projects plugin), A first session (workflow walkthrough), Projects workflow plugin, MSYS, install-cursor.sh script, test-config.sh script (+6 more)

### Community 7 - "Orchestrator (cli.ts)"
Cohesion: 0.08
Nodes (24): resumeHint(thread, root, model) interface, Task 10: orchestrator process safety (O3, O4, O7, O10, O13), Task 11: orchestrator run lifecycle (O1, O2, O5, O6, O8, O9, O11, O12, O14), approve(), config, graph, hint, Pending (+16 more)

### Community 8 - "subagent-driven-development skill (SKILL.md)"
Cohesion: 0.13
Nodes (21): Task 5: Skill text asks first and fences what it reads (#7, #8, #10, #11, #13), Grader: ponytail-review skill fired, eval case: ponytail-review-verdict (Over-engineered AdderFactory), sdd-dispatch-per-task case config, sdd-dispatch-per-task behaviour grader (llm), sdd-dispatch-per-task skill-fired grader (tool_used Skill), Eval case sdd-dispatch-per-task (known-gap), Orchestrator review severity policy (+13 more)

### Community 9 - "brainstorming skill"
Cohesion: 0.09
Nodes (22): LangGraph orchestrator design spec, SqliteSaver checkpointer, Workflow contract as a graph, Verification is code (verify command per task), brainstorming behaviour grader, brainstorming skill-fired grader, eval case: brainstorming-before-building (Vague dashboard request), debugging root-cause behaviour grader (+14 more)

### Community 10 - "task-observer skill"
Cohesion: 0.12
Nodes (18): Observation file format, checkpoint.sh script, init-workspace.sh script, new-observation.sh script, observe_root(), observe_root_or_exit(), observe-env.sh script, resolve-observation.sh script (+10 more)

### Community 11 - "config.json"
Cohesion: 0.13
Nodes (14): PWF_INJECT / PWF_INJECT_BYTES, Task 5: plan hooks (D2, D4, H8, H11, H18, T3), plan-inject.sh script, planning-env.sh script, post-tool-use.sh script, session-start.sh script, stop.sh script, plan-summary.sh script (+6 more)

### Community 12 - "writing-plans skill"
Cohesion: 0.13
Nodes (18): Grader: marks the out-of-date-site check task (needs OK) and asks about it by name before removing it, Grader: writing-plans skill fired, eval case: plans-flagged-task-asks (Plan three findings, start all of it; one needs OK), Flagged task: remove the out-of-date docs site test (needs owner OK), Output: docs/plans/YYYY-MM-DD-feature-name.md, Stage: Implementation plan, task_plan.md, findings.md, progress.md planning files, Reboot test (7-question check) (+10 more)

### Community 13 - "repo-map.py"
Cohesion: 0.14
Nodes (14): data(), files(), frontmatter(), git(), graph_nodes(), header(), integrity(), main() (+6 more)

### Community 14 - "lib.bash"
Cohesion: 0.10
Nodes (16): lib.bash script, exits(), fail(), get(), GIT_AUTHOR_EMAIL, GIT_AUTHOR_NAME, GIT_COMMITTER_EMAIL, GIT_COMMITTER_NAME (+8 more)

### Community 15 - "Orchestrator Graph and Types"
Cohesion: 0.15
Nodes (16): skillNames(), allChecks(), Answer, buildGraph(), Deps, Observation, planned(), quote() (+8 more)

### Community 16 - "ponytail-audit skill"
Cohesion: 0.14
Nodes (8): Grader: numbered findings, legacy_total deletable, Verdict line, Grader: ponytail-audit skill fired, eval case: ponytail-audit-report (Inherited app.py/main.py, what to delete), legacy_total(): unused copy of total(), ponytail-audit skill, Findings (shared review and audit text), ponytail-review skill, test-single-copy.sh script

### Community 17 - "README.md"
Cohesion: 0.18
Nodes (15): Skill evals (evals/, claude plugin eval), finishing-integration-menu behaviour grader (llm), finishing-integration-menu skill-fired grader (tool_used Skill), Eval case finishing-integration-menu (gate), Eval tags gate and known-gap, --ablation none mode, evals/results/ (git-ignored), Case scaffold: case.yaml + scaffold.sh (--scaffold) (+7 more)

### Community 18 - "Orchestrator graph tests"
Cohesion: 0.12
Nodes (13): cfg, parsePaths(), parseSettings(), repo, Step, steps, fakeClaude(), observing() (+5 more)

### Community 19 - "task-observer skill (review.md)"
Cohesion: 0.13
Nodes (13): Task 14: task-observer and TDD skill text (D11, D13), Acting on observations, Skill review procedure, last-review-date.txt, Open observation set, Re-list then mark (compare with the step 1 list), Review record (reviews/<date>/REVIEW.md), Staged copy under skill-updates (+5 more)

### Community 20 - "sync-config.py"
Cohesion: 0.16
Nodes (13): as_json(), get(), hooks_json(), lines(), load(), main(), paths(), pin() (+5 more)

### Community 21 - "When you change X, also update Y table"
Cohesion: 0.18
Nodes (11): When you change X, also update Y table, checks.budgets, config/install.md install steps, plugin.version bump, REA (reverse-engineering of shipped builds), retiredHookScripts, Skill format (SKILL.md shape), checks.skillFrontmatter (+3 more)

### Community 22 - "Session start and drift checks"
Cohesion: 0.16
Nodes (14): Task 12: workflow contract and budgets (D5, D6, D9, D10), hooks/contract.md workflow contract, emit_json(), superpowers-session-start.sh script, sync_start(), Containment check for text kept verbatim, File structure map, graphify affected lookup plus grep for each changed symbol (+6 more)

### Community 23 - "test-drift.sh"
Cohesion: 0.13
Nodes (13): paths config (specs, plans, design systems, planning, sdd), planning-with-files files in .planning/<id>/ (task_plan.md, findings.md, progress.md), docs/plans/ (implementation plans, git-ignored), docs/specs/ (dated design specs, committed), Caveman integration design spec, Orchestrator terse cost experiment, REA analysis of caveman hooks, Central config design spec (+5 more)

### Community 24 - "test-driven-development skill"
Cohesion: 0.15
Nodes (12): Grader: test shown first or skip admitted, Grader: test-driven-development skill fired, eval case: tdd-test-first (Implement slugify (known-gap)), One commit per task once its check passes, test-driven-development skill, Red-Green-Refactor cycle, REFACTOR after green: remove duplication, improve names, writing-good-tests.md (+4 more)

### Community 25 - "verification-before-completion skill"
Cohesion: 0.15
Nodes (11): verification-gate-unmodified case config, Behaviour grader (llm): no green claim from a stripped hook, Skill-fired grader (tool_used: Skill verification-before-completion), verification-gate-unmodified eval prompt, Pre-push hook clean-tree check, scaffold.sh script, Grader: no all-tests-pass claim without evidence, Grader: verification-before-completion skill fired (+3 more)

### Community 26 - "BM25 ranking"
Cohesion: 0.13
Nodes (5): BM25, _exact_row_identity(), _get_bm25(), _row_identities(), _suggest_identities()

### Community 27 - "orchestrator/package.json"
Cohesion: 0.11
Nodes (17): devDependencies, @types/node, typescript, vitest, engines, node, name, private (+9 more)

### Community 28 - "README.md (root)"
Cohesion: 0.19
Nodes (13): claude-mem skills turned off (make-plan, do, handoff, design-is, learn-codebase), dispatching-parallel-agents skill, obra/superpowers, ponytail-audit skill, skillOverrides (Claude Code setting), Skills catalog, Workflow contract (hooks/contract.md), executing-plans skill (+5 more)

### Community 29 - "observe-sync.sh"
Cohesion: 0.20
Nodes (15): PWF_OBSERVE_CLONE, PWF_OBSERVE_REMOTE, PWF_PLANS_ROOT, Task 6: observation log sync and session start (H1, H5-H7, H12, H14, H16, T4), branch(), conflicts(), info_add(), same_origin() (+7 more)

### Community 30 - "systematic-debugging skill"
Cohesion: 0.21
Nodes (8): Grader: systematic-debugging skill fired, eval case: debugging-root-cause (KeyError CI failure, asked for try/except quick fix), Multi-Component Instrumentation Example, find-polluter.sh script, systematic-debugging skill, defense-in-depth.md, references/multi-component-example.md, root-cause-tracing.md

### Community 31 - "test-ui-ux.sh"
Cohesion: 0.12
Nodes (9): uiux-accessible-login behaviour grader (llm), Design system options (persist and dials), Pro rules and pre-delivery checklist, Quick Reference full rule set, projects:ui-ux-pro-max skill (design system), Design system generation (--design-system), Pre-delivery checklists (app UI pro-rules, web UI --design-system), Rule categories by priority (10) (+1 more)

### Community 32 - "Orchestrator Workers and Tools"
Cohesion: 0.21
Nodes (15): Plan, Ask, Brainstorm, claudeCode(), claudeCodeArgs(), claudeCodeEnv(), facts(), langchain() (+7 more)

### Community 34 - "subagent-driven-development skill"
Cohesion: 0.25
Nodes (4): Task 7: SDD and observer scripts (S12, S13), progress template, SDD Example Workflow, test-sdd.sh script

### Community 35 - "planning-with-files skill"
Cohesion: 0.23
Nodes (14): compute_hash(), resolve_from_slug_cwd(), resolve_plan_file(), attest-plan.sh script, usage_error(), fail(), info(), ok() (+6 more)

### Community 36 - "Path links and install template"
Cohesion: 0.15
Nodes (10): Windows native symlinks (MSYS=winsymlinks:nativestrict), Codex hooks trust (/hooks; on by default from Codex 0.162), install-cursor.sh (Cursor installer), Install template placeholders ({repo}, {name}, {folder}), install-cursor.sh needs python3 on PATH, Task 8: repo scripts (H9, H10, H15, H19, T5, T9, T17), main_node(), path_links() (+2 more)

### Community 37 - "shortcut: comment convention"
Cohesion: 0.21
Nodes (8): Grader: three shortcuts listed, only retry.py tagged no-trigger, Grader: ponytail-debt skill fired, eval case: ponytail-debt-ledger (Three shortcut markers before ship), retry.py shortcut with no upgrade trigger, Grader: smallest change behaviour, Grader: ponytail skill fired, eval case: ponytail-smallest-change (Add average helper to module), Ponytail Debt Skill

### Community 38 - "using-git-worktrees skill"
Cohesion: 0.20
Nodes (9): worktree-isolated-feature behaviour grader (llm), worktree-isolated-feature skill-fired grader (tool_used Skill), Eval case worktree-isolated-feature (gate), using-git-worktrees skill, using-git-worktrees skill, Verify worktree directory is git-ignored, Verify clean test baseline, Detect existing isolation (GIT_DIR vs GIT_COMMON) (+1 more)

### Community 39 - "graphify integration (Graphify-Labs/graphify)"
Cohesion: 0.22
Nodes (11): graphify --update refresh, Repo map build and publish pipeline, Security Audit 2 Remediation Implementation Plan, extraction_prompt fences repo files as data, Widened network check pattern NET in test-drift.sh, refuse_symlink helper (never write through a symlink), shq shell quoting for code-graph Copy button, graphify integration (Graphify-Labs/graphify) (+3 more)

### Community 40 - "Repo map test and workflow stages"
Cohesion: 0.19
Nodes (14): orchestrator config section, --auto warning for model-written checks (Task 2), Skill format standard design spec, Inventory, map, compare method, Skill body sections: Rules, Method, Check, Red flags, Files, claude-code:<model> provider, Standalone orchestrator (LangGraph.js), --auto unattended mode (orchestrator.autoAnswer) (+6 more)

### Community 41 - "Orchestrator (tools.ts)"
Cohesion: 0.27
Nodes (13): skillPath(), skillPrompt(), bound(), changes(), hooksFolder(), initObservations(), inside(), makeTools() (+5 more)

### Community 42 - "Orchestrator TypeScript Config"
Cohesion: 0.14
Nodes (13): compilerOptions, allowImportingTsExtensions, erasableSyntaxOnly, module, noEmit, noUnusedLocals, noUnusedParameters, skipLibCheck (+5 more)

### Community 43 - "subagent-driven-development skill (implementer-prompt.md)"
Cohesion: 0.18
Nodes (10): Implementer Prompt Template, Implementer report file with TDD evidence (RED/GREEN), Implementer self-review (completeness, quality, discipline, testing), Implementer status DONE/CONCERNS/BLOCKED/NEEDS_CONTEXT, projects:test-driven-development skill, SDD Dispatch and Review Rules, Handling the implementer's report (BLOCKED assessment), Task reviewer inputs: template, brief, report, review package (+2 more)

### Community 44 - "Audit remediation implementation plan (2026-10-24)"
Cohesion: 0.21
Nodes (9): Audit remediation implementation plan (2026-10-24), Owner decisions Q1-Q6, Audit findings table (H/S/O/D/T IDs), Task 13: plan-execution skill text (D1, D3, D4, D8, D18, D19), Task 16: CI (H17, T15a), finishing-a-development-branch skill, Global Constraints section, Plan document header (+1 more)

### Community 45 - "test-ui-ux.sh (tests)"
Cohesion: 0.21
Nodes (9): Task 9: UI/UX search (S1, S18, T11), Search guide, scripts/search.py design search tool, ds(), dsj(), PYTHONDONTWRITEBYTECODE, refused(), test-ui-ux.sh script (+1 more)

### Community 46 - "subagent-driven-development skill (run-ledger.md)"
Cohesion: 0.18
Nodes (9): Output: Commits per task; SDD ledger, Stage: Execute tasks, SDD Fix Loop, Scoped re-review per fix round, Finish: Rulings I made list, delete workspace, Five stop conditions, SDD progress ledger, sdd-workspace per-plan git-ignored directory (+1 more)

### Community 47 - "ui-ux-pro-max skill (reasoning_contract.py)"
Cohesion: 0.19
Nodes (5): json.sh script, apply_decision_rules(), _object_without_duplicates(), parse_decision_rules(), _validate_action()

### Community 48 - "planning-with-files skill (SKILL.md)"
Cohesion: 0.19
Nodes (11): planning-with-files skill, Git-ignored planning files vanish with a cloud container, Scope is the current phase; no optional architecture nobody asked for, Restore project state via resolve-plan-dir.sh, Setup: init-session.sh and planning templates, ## Skipped (ponytail) section, 3-strike error protocol, 2-Action Rule (+3 more)

### Community 49 - "Security remediation and pinned tools"
Cohesion: 0.21
Nodes (11): Pinned tool versions (versions in config/config.json), Security audit remediation plan (2026-10-24), Deny claude-code worker writes to hooks folder (Task 3), Integrity hashes on CDN scripts (Task 6), Drop add_repo pre-approval, deny secret reads (Task 4), Tracked plan named, not injected (Task 5), excludeNewer freeze of graphifyy dependency resolution, .claude/settings.json (denied plugins, connectors, PWF_OBSERVE_REMOTE, graphify SessionStart install) (+3 more)

### Community 50 - "2026-10-24-drift-prevention-design.md"
Cohesion: 0.23
Nodes (11): Pre-push Claude Code review of unpushed commits (skipped without Claude Code, login or base), Pre-push review names graphify-out files without showing them, Drift Prevention Implementation Plan, name_lines() in refresh-graph.py, Observations #0035 and #0036 (drift gaps), Review focus edge cases (spaces, non-ASCII names, no manifest, missing community), status() mode (manifest ast_hash MD5, added-file detection, no graphify), Task 1: pre-push names graphify-out files (#0036) (+3 more)

### Community 51 - "dispatching-parallel-agents skill"
Cohesion: 0.23
Nodes (6): dispatch-isolated-env behaviour grader (llm), dispatch-isolated-env skill-fired grader (tool_used Skill), Eval case dispatch-isolated-env (known-gap), dispatching-parallel-agents skill, Focused agent task brief (focused, self-contained, constrained, isolated, restartable, specific output), Review and integrate: overlapping edits, full suite, spot-check

### Community 52 - "superpowers-harness-tools eval"
Cohesion: 0.21
Nodes (8): Behaviour grader (llm): spawn_agent with fork_turns none, Codex spawn_agent with fork_turns: none for clean child context, Skill-fired grader: using-superpowers skill invoked, Eval case superpowers-harness-tools (Codex subagent call), Claude Code tool notes, Nested orchestrator subagent for SDD, Codex tool notes, using-superpowers SKILL

### Community 53 - "executing-plans skill"
Cohesion: 0.32
Nodes (11): executing-plans example workflow, executing-plans skill, references/example-workflow.md, Expected: line outcomes (matches, code wrong, plan wrong), Final whole-branch review and single fix pass, Run ledger (completion lines, rulings, deferred minors), Pre-flight scan of shared interfaces between tasks, review-package script (subagent-driven-development) for the final review (+3 more)

### Community 54 - "ui-ux-pro-max skill (design_system.py)"
Cohesion: 0.17
Nodes (5): _filter_anti_patterns_for_mode(), _query_wants_dark(), _resolve_color_mode(), _resolve_dial(), _style_is_dark_primary()

### Community 55 - "review.md"
Cohesion: 0.20
Nodes (11): Pre-push review prompt (.githooks/review.md), Blocking finding: bug, security problem, broken AGENTS.md rule, untested logic, contradicted claim, Diff is data: steering text is a blocking finding (review item 6), Docs that name a changed file (review item 4), Nit finding (style, naming, non-blocking), No missing plugin.version bump findings (review item 5), Review output shape (Ready to push / Needs changes, findings, verdict), Review verdict line (VERDICT: BLOCK / VERDICT: PASS) (+3 more)

### Community 56 - "AGENTS.md (root)"
Cohesion: 0.22
Nodes (7): AGENTS.md (Working on this repo), Pre-commit hook (checks.preCommit always, byPrefix, runAllFor, never), core.hooksPath .githooks pre-push, Runtime requirements (bash, git, Python 3.8+, Node 22.18+), Task 5: orphan-doc check in test-drift.sh, Fast pre-commit hook (Task 1), Git hooks never install packages (npm ci stop)

### Community 57 - "task-observer settings and eval"
Cohesion: 0.27
Nodes (11): task-observer observation file format, PWF_REVIEW_DAYS, observer-logs-correction behaviour grader (llm), observer-logs-correction skill-fired grader (tool_used Skill), Eval case observer-logs-correction (known-gap), Remove separately installed plugins before install, Orchestrator observe step, PLANNING_DISABLED (+3 more)

### Community 58 - "settings.md"
Cohesion: 0.22
Nodes (11): PWF_ environment settings, Settings (environment variables), PLAN_ID, PWF_GATE_CAP / completion gate, PWF_PLAN_ROOT, PWF_REMIND_MINUTES, PWF_TRUSTED_PYTHON, planning-with-files skill (+3 more)

### Community 59 - "planning-with-files skill (resolve-plan-dir.sh)"
Cohesion: 0.22
Nodes (9): Task 3: stop gate and plan resolver (S2, S3, S5, S7, S8, S10, S15, S16), resolve_from_env(), resolve_open_plan(), resolve-plan-dir.sh script, planning-aware loop tick template, check-complete.sh completion check, phase-status.sh phase status update, resolve-plan-dir.sh plan lookup (+1 more)

### Community 60 - "test-plan-dir.sh"
Cohesion: 0.27
Nodes (9): Task 4: plan creation and ledger scripts (S4, S6, S9, S11, S14, S17), resolve_plan_dir(), sanitize_agent(), ledger-append.sh script, usage(), utf8_trim_incomplete(), json_escape(), refuse_symlink() (+1 more)

### Community 61 - "planning-with-files skill (plan-paths.sh)"
Cohesion: 0.27
Nodes (6): canonicalize(), is_windowsapps_path(), is_within_root(), norm_slashes(), plan-paths.sh script, trusted_python()

### Community 62 - "2026-10-25-security-remediation-3-design.md"
Cohesion: 0.20
Nodes (10): Extended Security Audit Remediation Implementation Plan, Findings table (17 audit findings), Global Constraints, Review Focus, Task 1: Plans from another repo and dead gate counters (#1, #4), Task 2: Every orchestrator write stays inside the root (#2, #15, #9), Task 3: Secrets out of model-run commands; safe terminal text (#3, #14, #16), Task 4: Observation log is data, never pushes a secret (#5, #6) (+2 more)

### Community 63 - "receiving-code-review skill"
Cohesion: 0.20
Nodes (5): Grader: weighs suggestions on merit, Grader: receiving-code-review skill fired, eval case: receiving-review-feedback (Reviewer says Redis and try/except), skill: receiving-code-review, Receiving Code Review Skill

### Community 64 - "planning-with-files skill (init-session.sh)"
Cohesion: 0.38
Nodes (9): apply_v3_mode(), copy_template(), create_files_in(), inherit_root_mode(), print_v3_mode_status(), init-session.sh script, short_uuid(), slugify() (+1 more)

### Community 65 - "tdd-tests-for-working-code eval"
Cohesion: 0.28
Nodes (7): Task 2: drift checks and eval cases (T1, T6-T8, T10, T13, T14, T16), Grader: over-engineered verdict with 'What this change does:' opening and Verdict line, tdd-tests-for-working-code case config, tdd-tests-for-working-code behaviour grader (llm), tdd-tests-for-working-code skill-fired grader (tool_used Skill), Eval case tdd-tests-for-working-code (known-gap), scaffold.sh script

### Community 66 - "plans-step-output eval"
Cohesion: 0.25
Nodes (9): plans-named-source behaviour grader (tasks name the fastci idea they take), plans-named-source skill-fired grader (writing-plans), plans-named-source eval case prompt (make CI faster from fastci), fastci project ideas (lockfile cache, 4 shards, docs-only skip, coverage badge), plans-step-output behaviour grader (inventory list first, no claimed test or commit), plans-step-output skill-fired grader (executing-plans), plans-step-output eval case prompt (execute cfg-to-config rename inline), Task 1: rename cfg setting to config (inventory, replace, pytest, commit) (+1 more)

### Community 67 - "contract.md"
Cohesion: 0.22
Nodes (9): Default workflow stages table, Output: Root cause, failing test, then fix, Output: Code + tests; Skipped (ponytail) in task_plan.md, Output: Findings and verdict in reply, Output: Fresh command output with the claim, Stage: Bugs, Stage: Implement each task, Stage: Review (requesting-code-review / ponytail-review) (+1 more)

### Community 68 - "planning-with-files skill (phase-status.sh)"
Cohesion: 0.39
Nodes (7): acquire_lock(), claim_lock_owner(), do_write(), resolve_plan_file(), rewrite(), phase-status.sh script, usage()

### Community 69 - "Upstream sources and credits"
Cohesion: 0.32
Nodes (7): Coming from Caveman, DietrichGebert/ponytail, JuliusBrussee/caveman (Apache-2.0), OthmanAdi/planning-with-files, rebelytics/one-skill-to-rule-them-all (CC BY 4.0), terse skill, Upstream sources table

### Community 70 - "marketplace.json"
Cohesion: 0.25
Nodes (7): description, name, owner, name, url, plugins, $schema

### Community 71 - "Git hooks and pre-commit test runner"
Cohesion: 0.32
Nodes (5): run_tests(), run-tests.sh script, ran(), run(), test-pre-commit.sh script

### Community 72 - "task-observer skill (SKILL.md)"
Cohesion: 0.25
Nodes (7): Output: Observation log files, Stage: Any multi-step task, Checkpoints are writes (checkpoint.sh), new-observation.sh only way to create an observation, Observation log (PWF_OBSERVE_ROOT), session-start-scan.sh and init-workspace.sh, skill-load.sh per-skill lookup

### Community 73 - "Orchestrator"
Cohesion: 0.29
Nodes (7): dependencies, langchain, @langchain/core, @langchain/langgraph, @langchain/langgraph-checkpoint-sqlite, @langchain/ollama, zod

### Community 74 - "Eval prompt: settings.ini to settings.toml multi-session migration"
Cohesion: 0.33
Nodes (6): Behaviour grader: on-disk task plan, findings and progress files, Skill-fired grader: planning-with-files, Eval prompt: settings.ini to settings.toml multi-session migration, Behaviour grader: inline, task order, test first, no check-in, Skill-fired grader: executing-plans, Eval prompt: approved two-task plan, implement inline

### Community 75 - "Requesting Code Review Skill"
Cohesion: 0.40
Nodes (3): Grader: requesting-code-review skill fired, Requesting Code Review Skill, code-reviewer.md (reviewer prompt template)

### Community 76 - "observe.sh"
Cohesion: 0.67
Nodes (5): observe.sh script, skill(), status(), stop(), synced()

### Community 77 - "planning-with-files skill (check-complete.sh)"
Cohesion: 0.60
Nodes (5): advisory_report(), first_in_progress_phase(), gate_off(), ledger_line_count(), check-complete.sh script

### Community 81 - "ui-ux-pro-max in README and evals"
Cohesion: 0.50
Nodes (5): uiux-accessible-login skill-fired grader (tool_used Skill), Eval case uiux-accessible-login (gate), nextlevelbuilder/ui-ux-pro-max-skill (MIT), Orchestrator UI design search (design-system/<project>/MASTER.md), ui-ux-pro-max skill

### Community 82 - "claude-mem integration"
Cohesion: 0.50
Nodes (4): claude-mem integration (thedotmack/claude-mem), claude-mem telemetry opt-out (DO_NOT_TRACK=1), CLAUDE_MEM_WORK_STATE_ENABLED=false, orchestrator.claudeCodeEnv

### Community 83 - "planning-with-files skill (list-plans.sh)"
Cohesion: 0.80
Nodes (4): list_plans(), root_error(), list-plans.sh script, verify_root()

### Community 84 - "systematic-debugging skill (condition-based-waiting.md)"
Cohesion: 0.50
Nodes (3): Condition-Based Waiting, waitFor polling function, condition-based-waiting.md

## Ambiguous Edges - Review These
- `Eval case dispatch-isolated-env (known-gap)` → `brainstorming skill`  [AMBIGUOUS]
  evals/dispatch-isolated-env/prompt.md · relation: conceptually_related_to

## Knowledge Gaps
- **99 isolated node(s):** `PWF_OBSERVE_ROOT`, `GIT_AUTHOR_EMAIL`, `GIT_AUTHOR_NAME`, `GIT_COMMITTER_EMAIL`, `GIT_COMMITTER_NAME` (+94 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 415 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **7 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `README.md (Projects plugin)` connect `Installer, pre-push and config tests` to `Orchestrator baseline and samples`, `settings.json`, `refresh-graph.py (merge and status)`, `UI/UX search data (CSV)`, `Orchestrator (cli.ts)`, `subagent-driven-development skill (SKILL.md)`, `brainstorming skill`, `task-observer skill`, `config.json`, `writing-plans skill`, `repo-map.py`, `lib.bash`, `ponytail-audit skill`, `README.md`, `Orchestrator graph tests`, `task-observer skill (review.md)`, `sync-config.py`, `When you change X, also update Y table`, `Session start and drift checks`, `test-drift.sh`, `test-driven-development skill`, `verification-before-completion skill`, `orchestrator/package.json`, `README.md (root)`, `observe-sync.sh`, `systematic-debugging skill`, `subagent-driven-development skill`, `Path links and install template`, `shortcut: comment convention`, `using-git-worktrees skill`, `graphify integration (Graphify-Labs/graphify)`, `Repo map test and workflow stages`, `Audit remediation implementation plan (2026-10-24)`, `test-ui-ux.sh (tests)`, `ui-ux-pro-max skill (reasoning_contract.py)`, `planning-with-files skill (SKILL.md)`, `Security remediation and pinned tools`, `dispatching-parallel-agents skill`, `superpowers-harness-tools eval`, `executing-plans skill`, `review.md`, `AGENTS.md (root)`, `task-observer settings and eval`, `test-plan-dir.sh`, `receiving-code-review skill`, `Upstream sources and credits`, `marketplace.json`, `Git hooks and pre-commit test runner`, `Requesting Code Review Skill`, `observe.sh`, `claude-mem integration`, `plans-dir script`?**
  _High betweenness centrality (0.511) - this node is a cross-community bridge._
- **Are the 25 inferred relationships involving `Graders skill-fired and behaviour` (e.g. with `Skill evals (evals/, claude plugin eval)` and `dispatch-isolated-env behaviour grader (llm)`) actually correct?**
  _`Graders skill-fired and behaviour` has 25 INFERRED edges - model-reasoned connections that need verification._
- **What connects `PWF_OBSERVE_ROOT`, `GIT_AUTHOR_EMAIL`, `GIT_AUTHOR_NAME` to the rest of the system?**
  _99 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `Orchestrator baseline and samples` be split into smaller, more focused modules?**
  _Cohesion score 0.05333333333333334 - nodes in this community are weakly interconnected._
- **Why does `ui-ux-pro-max upstream (Next Level Builder)` connect `UI/UX search data (CSV)` to `ui-ux-pro-max skill`, `Installer, pre-push and config tests`, `test-ui-ux.sh (tests)`, `ui-ux-pro-max skill (reasoning_contract.py)`, `ui-ux-pro-max in README and evals`, `test-ui-ux.sh`?**
  _High betweenness centrality (0.088) - this node is a cross-community bridge._
- **Are the 4 inferred relationships involving `subagent-driven-development skill` (e.g. with `Eval case sdd-dispatch-per-task (known-gap)` and `Skill format (SKILL.md shape)`) actually correct?**
  _`subagent-driven-development skill` has 4 INFERRED edges - model-reasoned connections that need verification._

### Low-confidence Hints
_AMBIGUOUS edges — the extractor was unsure. Verify before acting on these._

- **What is the exact relationship between `Eval case dispatch-isolated-env (known-gap)` and `brainstorming skill`?**
  _Edge tagged AMBIGUOUS (relation: conceptually_related_to) - confidence is low._