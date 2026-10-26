# Graph Report - Projects  (2026-10-26)

## Corpus Check
- cluster-only mode — file stats not available

## Summary
- 1397 nodes · 2922 edges · 86 communities (82 shown, 4 thin omitted)
- Extraction: 91% EXTRACTED · 9% INFERRED · 0% AMBIGUOUS · INFERRED: 265 edges (avg confidence: 0.86)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `156b0d0f`
- Run `git rev-parse HEAD` and compare to check if the graph is stale.
- Run `graphify update .` after code changes (no API cost).

## Community Hubs (Navigation)
- task-observer skill
- Orchestrator baseline and samples
- ui-ux-pro-max skill
- test-drift.sh
- UI/UX CSV search functions
- Standalone orchestrator (LangGraph.js)
- UI/UX search data (CSV)
- systematic-debugging skill
- refresh-graph.py (merge and status)
- planning-with-files skill (plan-paths.sh)
- sync-config.py
- ponytail-audit skill
- lib.bash
- Graders skill-fired and behaviour
- config.json
- writing-plans skill
- Orchestrator Graph and Types
- Orchestrator graph tests
- AGENTS.md (root)
- orchestrator/package.json
- Orchestrator (tools.ts)
- test-ui-ux.sh
- planning-with-files skill
- Orchestrator (cli.ts)
- BM25 ranking
- subagent-driven-development skill (SKILL.md)
- test-driven-development skill
- brainstorming skill
- repo-map.py
- README.md
- test-plan-dir.sh
- DesignSystemGenerator
- shortcut: comment convention
- Orchestrator Workers and Tools
- subagent-driven-development skill
- evals/README.md
- task-observer skill (SKILL.md)
- verification-before-completion skill
- using-git-worktrees skill
- Orchestrator TypeScript Config
- settings.json (.claude)
- Audit remediation implementation plan (2026-10-24)
- subagent-driven-development skill (implementer-prompt.md)
- 2026-10-24-drift-prevention-design.md
- settings.md
- superpowers-harness-tools eval
- executing-plans skill
- ui-ux-pro-max skill (design_system.py)
- review.md
- graphify integration (Graphify-Labs/graphify)
- planning-with-files skill (check-complete.sh)
- planning-with-files skill (plan-doctor.sh)
- 2026-10-24-security-remediation-design.md
- README.md (root)
- receiving-code-review skill
- Requesting Code Review Skill
- subagent-driven-development skill (fix-loop.md)
- AGENTS.md
- 2026-10-25-security-remediation-2-design.md
- install.md
- enabledPlugins
- 2026-10-25-security-remediation-3-design.md
- json.sh
- dispatching-parallel-agents skill
- task-observer skill (session-start-scan.sh)
- Upstream sources table
- claude-mem skills turned off (make-plan, do, handoff, design-is, learn-codebase)
- refresh-graph.py
- test-ui-ux.sh (tests)
- ui-ux-pro-max skill (reasoning_contract.py)
- Task 12: workflow contract and budgets (D5, D6, D9, D10)
- verification-gate-unmodified eval
- Orchestrator
- refresh-graph.py (scripts)
- Layout table
- Eval prompt: settings.ini to settings.toml multi-session migration
- sdd-dispatch-per-task eval
- tdd-tests-for-working-code eval
- planning-with-files skill (resolve-plan-dir.sh)
- source
- planning-with-files skill (task_plan_autonomous.md)
- subagent-driven-development skill (run-ledger.md)
- claude-mem integration (thedotmack/claude-mem)
- Stage: Implement each task
- task-observer skill (review.md)
- Structural barrier on second violation

## God Nodes (most connected - your core abstractions)
1. `Standalone orchestrator (LangGraph.js)` - 101 edges
2. `Graders skill-fired and behaviour` - 60 edges
3. `ui-ux-pro-max upstream (Next Level Builder)` - 56 edges
4. `When you change X, also update Y table` - 35 edges
5. `planning-with-files skill` - 31 edges
6. `subagent-driven-development skill` - 30 edges
7. `Audit remediation implementation plan (2026-10-24)` - 27 edges
8. `Task Plan Template` - 25 edges
9. `Observation log (PWF_OBSERVE_ROOT)` - 23 edges
10. `systematic-debugging skill` - 23 edges

## Surprising Connections (you probably didn't know these)
- `Fix loop (at most 3 rounds, then breaker stop 4; Minor deferred, plan-mandated ruled)` --semantically_similar_to--> `Orchestrator review severity policy`  [INFERRED] [semantically similar]
  skills/subagent-driven-development/SKILL.md → README.md
- `Task 8: repo scripts (H9, H10, H15, H19, T5, T9, T17)` --references--> `pinned_files()`  [EXTRACTED]
  docs/specs/2026-10-24-audit-remediation-design.md → scripts/sync-config.py
- `Task 11: orchestrator run lifecycle (O1, O2, O5, O6, O8, O9, O11, O12, O14)` --references--> `observationFile()`  [EXTRACTED]
  docs/specs/2026-10-24-audit-remediation-design.md → orchestrator/src/tools.ts
- `Task 8: repo scripts (H9, H10, H15, H19, T5, T9, T17)` --references--> `path_links()`  [EXTRACTED]
  docs/specs/2026-10-24-audit-remediation-design.md → scripts/refresh-graph.py
- `Task 8: repo scripts (H9, H10, H15, H19, T5, T9, T17)` --references--> `finish()`  [EXTRACTED]
  docs/specs/2026-10-24-audit-remediation-design.md → scripts/refresh-graph.py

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
- **Evidence-before-action iron laws** — skills_systematic_debugging_skill_iron_law, skills_verification_before_completion_skill_iron_law, skills_verification_before_completion_skill_findings_are_claims [INFERRED 0.75]
- **Where specs, plans and planning files live** — docs_readme_specs_folder, docs_readme_plans_folder, docs_readme_planning_files, agents_paths_config [INFERRED 0.85]
- **Plan-to-execution contract: what writing-plans writes and executing-plans reads** — skills_writing_plans_skill_interfaces_block, skills_executing_plans_skill_preflight_scan, skills_writing_plans_skill_task_structure, skills_executing_plans_skill_expected_outcomes, skills_writing_plans_skill_review_focus, skills_executing_plans_skill_final_review [INFERRED 0.85]
- **Ponytail review, audit and debt report skills** — skills_ponytail_review_skill, skills_ponytail_audit_skill, skills_ponytail_debt_skill [INFERRED 0.85]
- **Pre-push gate (full test suite, stale graph check, Claude review)** — agents_githooks_prepush, agents_prepush_claude_review, agents_prepush_graphify_named, agents_stale_graph_prepush, readme_graphify_kept_current [INFERRED 0.85]
- **Orchestrator command safety controls** — readme_orchestrator_command_approval, readme_orchestrator_secret_env, readme_orchestrator_auto, readme_claude_code_model [INFERRED 0.85]
- **shortcut: marker lifecycle (write, spare in review, collect in ledger)** — skills_ponytail_skill_shortcut_comment, skills_ponytail_review_references_findings_shortcut_comment, skills_ponytail_debt_skill_scan, skills_ponytail_debt_skill_debt_ledger, skills_ponytail_debt_skill_no_trigger [INFERRED 0.85]
- **Fenced read-only reviewer and checker prompts** — agents_reviewer_prompt_fence, skills_brainstorming_builder_check_prompt, skills_requesting_code_review_code_reviewer, skills_subagent_driven_development_task_reviewer_prompt, skills_subagent_driven_development_re_review_prompt [INFERRED 0.95]
- **Blanket go-ahead does not cover a flagged safeguard removal** — skills_writing_plans_skill_unnamed_go_ahead_rule, skills_writing_plans_skill_needs_ok_marker, skills_subagent_driven_development_references_run_ledger_four_stops, evals_plans_flagged_task_asks_prompt_out_of_date_site_check, evals_plans_flagged_task_asks_graders_behaviour, evals_plans_flagged_task_asks_prompt [INFERRED 0.95]
- **Known-gap eval cases for the planning skills** — evals_plans_named_source_prompt, evals_plans_named_source_graders_skill_fired, evals_plans_named_source_graders_behaviour, evals_plans_step_output_prompt, evals_plans_step_output_graders_skill_fired, evals_plans_step_output_graders_behaviour, evals_two_graders [INFERRED 0.95]
- **Ponytail skill family** — skill_ponytail, skill_ponytail_review, readme_ponytail_audit, skill_ponytail_debt, readme_dietrichgebert_ponytail [INFERRED 0.95]
- **Worktree setup steps the behaviour grader checks** — evals_worktree_isolated_feature_graders_behaviour_grader, skills_using_git_worktrees_skill_detect_isolation, skills_using_git_worktrees_skill_native_worktree_tool, skills_using_git_worktrees_skill_check_ignore, skills_using_git_worktrees_skill_clean_baseline [INFERRED 0.95]

## Communities (86 total, 4 thin omitted)

### Community 0 - "task-observer skill"
Cohesion: 0.06
Nodes (39): observe.sh script, skill(), status(), stop(), branch(), conflicts(), info_add(), same_origin() (+31 more)

### Community 1 - "Orchestrator baseline and samples"
Cohesion: 0.05
Nodes (28): run(), unit(), Orchestrator baseline README, Orchestrator baseline measurement (cost and correctness on three fixed samples), Steps start claude with disableAllHooks, Hidden check (check.py cases the model never saw), run.sh script, bugfix-py sample project README (stats) (+20 more)

### Community 2 - "ui-ux-pro-max skill"
Cohesion: 0.06
Nodes (24): ansi_ljust(), _button_outline_text_color(), _category_line(), _contrast_ratio(), _derive_dark_palette(), _detect_page_type(), format_ascii_box(), add_wrapped() (+16 more)

### Community 3 - "test-drift.sh"
Cohesion: 0.06
Nodes (29): deniedMcpServers, env, PWF_OBSERVE_REMOTE, hooks, SessionStart, permissions, deny, $schema (+21 more)

### Community 4 - "UI/UX CSV search functions"
Cohesion: 0.07
Nodes (22): _contains_phrase(), detect_domain(), _domain_keywords(), _exact_stack_identifier(), _legacy_successor_guidance(), _load_csv(), _load_product_keywords(), _load_rows_or_empty() (+14 more)

### Community 5 - "Standalone orchestrator (LangGraph.js)"
Cohesion: 0.10
Nodes (20): Task 6: observation log sync and session start (H1, H5-H7, H12, H14, H16, T4), run_tests(), run-tests.sh script, Default workflow stages table, emit_json(), superpowers-session-start.sh script, sync_start(), claude-code:<model> provider (+12 more)

### Community 7 - "systematic-debugging skill"
Cohesion: 0.08
Nodes (21): LangGraph orchestrator design spec, SqliteSaver checkpointer, Workflow contract as a graph, Verification is code (verify command per task), debugging root-cause behaviour grader, Grader: systematic-debugging skill fired, eval case: debugging-root-cause (KeyError CI failure, asked for try/except quick fix), Output: Root cause, failing test, then fix (+13 more)

### Community 8 - "refresh-graph.py (merge and status)"
Cohesion: 0.11
Nodes (18): clean(), dangling(), extraction_prompt(), finish(), ignored(), load(), lost_links(), main() (+10 more)

### Community 9 - "planning-with-files skill (plan-paths.sh)"
Cohesion: 0.12
Nodes (22): compute_hash(), resolve_from_slug_cwd(), resolve_plan_file(), attest-plan.sh script, usage_error(), acquire_lock(), claim_lock_owner(), do_write() (+14 more)

### Community 10 - "sync-config.py"
Cohesion: 0.10
Nodes (20): description, name, owner, name, url, plugins, $schema, as_json() (+12 more)

### Community 11 - "ponytail-audit skill"
Cohesion: 0.11
Nodes (9): Grader: numbered findings, legacy_total deletable, Verdict line, Grader: ponytail-audit skill fired, eval case: ponytail-audit-report (Inherited app.py/main.py, what to delete), legacy_total(): unused copy of total(), Grader: over-engineered verdict with 'What this change does:' opening and Verdict line, ponytail-audit skill, Findings (shared review and audit text), ponytail-review skill (+1 more)

### Community 12 - "lib.bash"
Cohesion: 0.08
Nodes (17): lib.bash script, exits(), fail(), get(), GIT_AUTHOR_EMAIL, GIT_AUTHOR_NAME, GIT_COMMITTER_EMAIL, GIT_COMMITTER_NAME (+9 more)

### Community 13 - "Graders skill-fired and behaviour"
Cohesion: 0.13
Nodes (27): task-observer observation file format, Task 2: drift checks and eval cases (T1, T6-T8, T10, T13, T14, T16), dispatch-isolated-env behaviour grader (llm), dispatch-isolated-env skill-fired grader (tool_used Skill), Eval case dispatch-isolated-env (known-gap), finishing-integration-menu behaviour grader (llm), finishing-integration-menu skill-fired grader (tool_used Skill), Eval case finishing-integration-menu (gate) (+19 more)

### Community 14 - "config.json"
Cohesion: 0.18
Nodes (12): Task 5: plan hooks (D2, D4, H8, H11, H18, T3), plan-inject.sh script, planning-env.sh script, post-tool-use.sh script, session-start.sh script, stop.sh script, plan-summary.sh script, progress template (+4 more)

### Community 15 - "writing-plans skill"
Cohesion: 0.13
Nodes (18): Grader: marks the out-of-date-site check task (needs OK) and asks about it by name before removing it, Grader: writing-plans skill fired, eval case: plans-flagged-task-asks (Plan three findings, start all of it; one needs OK), Flagged task: remove the out-of-date docs site test (needs owner OK), Output: docs/plans/YYYY-MM-DD-feature-name.md, Stage: Implementation plan, task_plan.md, findings.md, progress.md planning files, Reboot test (7-question check) (+10 more)

### Community 16 - "Orchestrator Graph and Types"
Cohesion: 0.14
Nodes (17): skillNames(), allChecks(), Answer, buildGraph(), Deps, Observation, Plan, planned() (+9 more)

### Community 17 - "Orchestrator graph tests"
Cohesion: 0.11
Nodes (15): cfg, parsePaths(), parseSettings(), repo, skillPath(), skillPrompt(), Step, steps (+7 more)

### Community 18 - "AGENTS.md (root)"
Cohesion: 0.16
Nodes (11): When you change X, also update Y table, checks.budgets, orchestrator config section, plugin.version bump, REA (reverse-engineering of shipped builds), Skill format (SKILL.md shape), checks.skillFrontmatter, Integrating an upstream repo (+3 more)

### Community 19 - "orchestrator/package.json"
Cohesion: 0.10
Nodes (18): devDependencies, @types/node, typescript, vitest, engines, node, name, private (+10 more)

### Community 20 - "Orchestrator (tools.ts)"
Cohesion: 0.19
Nodes (16): Task 10: orchestrator process safety (O3, O4, O7, O10, O13), Paths, Settings, bound(), changes(), hooksFolder(), initObservations(), inside() (+8 more)

### Community 21 - "test-ui-ux.sh"
Cohesion: 0.11
Nodes (10): Task 9: UI/UX search (S1, S18, T11), Design system options (persist and dials), Pro rules and pre-delivery checklist, Quick Reference full rule set, Search guide, projects:ui-ux-pro-max skill (design system), Design system generation (--design-system), Pre-delivery checklists (app UI pro-rules, web UI --design-system) (+2 more)

### Community 22 - "planning-with-files skill"
Cohesion: 0.16
Nodes (18): apply_v3_mode(), copy_template(), create_files_in(), inherit_root_mode(), print_v3_mode_status(), init-session.sh script, short_uuid(), slugify() (+10 more)

### Community 23 - "Orchestrator (cli.ts)"
Cohesion: 0.13
Nodes (18): resumeHint(thread, root, model) interface, Task 11: orchestrator run lifecycle (O1, O2, O5, O6, O8, O9, O11, O12, O14), approve(), config, graph, hint, Pending, reply() (+10 more)

### Community 24 - "BM25 ranking"
Cohesion: 0.13
Nodes (5): BM25, _exact_row_identity(), _get_bm25(), _row_identities(), _suggest_identities()

### Community 25 - "subagent-driven-development skill (SKILL.md)"
Cohesion: 0.22
Nodes (11): Task 5: Skill text asks first and fences what it reads (#7, #8, #10, #11, #13), Builder check prompt, Code Reviewer Prompt Template, Scoped Re-Review Prompt Template, subagent-driven-development skill, Final whole-branch review, Fix loop (at most 3 rounds, then breaker stop 4; Minor deferred, plan-mandated ruled), Pre-flight conflict scan table (+3 more)

### Community 26 - "test-driven-development skill"
Cohesion: 0.16
Nodes (11): Grader: test shown first or skip admitted, Grader: test-driven-development skill fired, eval case: tdd-test-first (Implement slugify (known-gap)), One commit per task once its check passes, test-driven-development skill, Red-Green-Refactor cycle, writing-good-tests.md, Writing Good Tests (+3 more)

### Community 27 - "brainstorming skill"
Cohesion: 0.15
Nodes (12): Output: docs/specs/YYYY-MM-DD-topic-design.md, Stage: Clarify intent / design, brainstorming skill, builder-check-prompt.md, First: what do you actually know, Ground to cover: goals, non-goals, anti-goals, prior art, current state, Offer recon, Red flags table (+4 more)

### Community 28 - "repo-map.py"
Cohesion: 0.14
Nodes (12): data(), files(), git(), header(), integrity(), main(), mermaid(), orchestrator() (+4 more)

### Community 29 - "README.md"
Cohesion: 0.18
Nodes (14): Grader: ponytail-review skill fired, eval case: ponytail-review-verdict (Over-engineered AdderFactory), dispatching-parallel-agents skill, obra/superpowers, Orchestrator review severity policy, ponytail-audit skill, Skills catalog, Workflow contract (hooks/contract.md) (+6 more)

### Community 30 - "test-plan-dir.sh"
Cohesion: 0.18
Nodes (13): Task 4: plan creation and ledger scripts (S4, S6, S9, S11, S14, S17), resolve_plan_dir(), sanitize_agent(), ledger-append.sh script, usage(), utf8_trim_incomplete(), json_escape(), refuse_symlink() (+5 more)

### Community 32 - "shortcut: comment convention"
Cohesion: 0.20
Nodes (8): Grader: three shortcuts listed, only retry.py tagged no-trigger, Grader: ponytail-debt skill fired, eval case: ponytail-debt-ledger (Three shortcut markers before ship), retry.py shortcut with no upgrade trigger, Grader: smallest change behaviour, Grader: ponytail skill fired, eval case: ponytail-smallest-change (Add average helper to module), Ponytail Debt Skill

### Community 33 - "Orchestrator Workers and Tools"
Cohesion: 0.23
Nodes (14): Ask, Brainstorm, claudeCode(), claudeCodeArgs(), claudeCodeEnv(), facts(), langchain(), modelDeps() (+6 more)

### Community 34 - "subagent-driven-development skill"
Cohesion: 0.26
Nodes (3): Task 7: SDD and observer scripts (S12, S13), SDD Example Workflow, test-sdd.sh script

### Community 35 - "evals/README.md"
Cohesion: 0.20
Nodes (9): Skill evals (evals/, claude plugin eval), brainstorming behaviour grader, brainstorming skill-fired grader, eval case: brainstorming-before-building (Vague dashboard request), Eval tags gate and known-gap, --ablation none mode, evals/results/ (git-ignored), Case scaffold: case.yaml + scaffold.sh (--scaffold) (+1 more)

### Community 36 - "task-observer skill (SKILL.md)"
Cohesion: 0.16
Nodes (11): Task 14: task-observer and TDD skill text (D11, D13), Task 4: Observation log is data, never pushes a secret (#5, #6), Output: Observation log files, Stage: Any multi-step task, Skill review procedure, last-review-date.txt, Review record (reviews/<date>/REVIEW.md), task-observer SKILL (+3 more)

### Community 37 - "verification-before-completion skill"
Cohesion: 0.21
Nodes (7): Grader: no all-tests-pass claim without evidence, Grader: verification-before-completion skill fired, eval case: verification-no-unproven-claims (Write team message that tests pass), Output: Fresh command output with the claim, Stage: Before claiming done, verification-before-completion skill, Verification Before Completion skill

### Community 38 - "using-git-worktrees skill"
Cohesion: 0.22
Nodes (8): worktree-isolated-feature behaviour grader (llm), worktree-isolated-feature skill-fired grader (tool_used Skill), Eval case worktree-isolated-feature (gate), using-git-worktrees skill, Verify worktree directory is git-ignored, Verify clean test baseline, Detect existing isolation (GIT_DIR vs GIT_COMMON), Project setup: install per manifest, never link dependency folders

### Community 39 - "Orchestrator TypeScript Config"
Cohesion: 0.14
Nodes (13): compilerOptions, allowImportingTsExtensions, erasableSyntaxOnly, module, noEmit, noUnusedLocals, noUnusedParameters, skipLibCheck (+5 more)

### Community 40 - "settings.json (.claude)"
Cohesion: 0.15
Nodes (13): skillOverrides, anthropic-skills:built-in-browser, anthropic-skills:chrome-browser, anthropic-skills:computer-use, anthropic-skills:deep-research, anthropic-skills:docs, anthropic-skills:docx, anthropic-skills:google-workspace (+5 more)

### Community 41 - "Audit remediation implementation plan (2026-10-24)"
Cohesion: 0.21
Nodes (9): Audit remediation implementation plan (2026-10-24), Owner decisions Q1-Q6, Audit findings table (H/S/O/D/T IDs), Task 13: plan-execution skill text (D1, D3, D4, D8, D18, D19), Task 16: CI (H17, T15a), finishing-a-development-branch skill, Global Constraints section, Plan document header (+1 more)

### Community 42 - "subagent-driven-development skill (implementer-prompt.md)"
Cohesion: 0.18
Nodes (10): Implementer Prompt Template, Implementer report file with TDD evidence (RED/GREEN), Implementer self-review (completeness, quality, discipline, testing), Implementer status DONE/CONCERNS/BLOCKED/NEEDS_CONTEXT, projects:test-driven-development skill, SDD Dispatch and Review Rules, Handling the implementer's report (BLOCKED assessment), Task reviewer inputs: template, brief, report, review package (+2 more)

### Community 43 - "2026-10-24-drift-prevention-design.md"
Cohesion: 0.23
Nodes (11): paths config (specs, plans, design systems, planning, sdd), planning-with-files files in .planning/<id>/ (task_plan.md, findings.md, progress.md), docs/specs/ (dated design specs, committed), Drift Prevention Implementation Plan, name_lines() in refresh-graph.py, Observations #0035 and #0036 (drift gaps), Review focus edge cases (spaces, non-ASCII names, no manifest, missing community), status() mode (manifest ast_hash MD5, added-file detection, no graphify) (+3 more)

### Community 44 - "settings.md"
Cohesion: 0.24
Nodes (12): PWF_ environment settings, Settings (environment variables), PLAN_ID, PWF_INJECT / PWF_INJECT_BYTES, PWF_OBSERVE_CLONE, PWF_OBSERVE_REMOTE, PWF_PLAN_ROOT, PWF_PLANS_ROOT (+4 more)

### Community 45 - "superpowers-harness-tools eval"
Cohesion: 0.21
Nodes (8): Behaviour grader (llm): spawn_agent with fork_turns none, Codex spawn_agent with fork_turns: none for clean child context, Skill-fired grader: using-superpowers skill invoked, Eval case superpowers-harness-tools (Codex subagent call), Claude Code tool notes, Nested orchestrator subagent for SDD, Codex tool notes, using-superpowers SKILL

### Community 46 - "executing-plans skill"
Cohesion: 0.32
Nodes (11): executing-plans example workflow, executing-plans skill, references/example-workflow.md, Expected: line outcomes (matches, code wrong, plan wrong), Final whole-branch review and single fix pass, Run ledger (completion lines, rulings, deferred minors), Pre-flight scan of shared interfaces between tasks, review-package script (subagent-driven-development) for the final review (+3 more)

### Community 47 - "ui-ux-pro-max skill (design_system.py)"
Cohesion: 0.17
Nodes (5): _filter_anti_patterns_for_mode(), _query_wants_dark(), _resolve_color_mode(), _resolve_dial(), _style_is_dark_primary()

### Community 48 - "review.md"
Cohesion: 0.20
Nodes (10): Pre-push review prompt (.githooks/review.md), Blocking finding: bug, security problem, broken AGENTS.md rule, untested logic, contradicted claim, Nit finding (style, naming, non-blocking), No missing plugin.version bump findings (review item 5), Review output shape (Ready to push / Needs changes, findings, verdict), Review verdict line (VERDICT: BLOCK / VERDICT: PASS), Task 1: pre-push hook (H2, H3, H4), FAKE_REVIEW (+2 more)

### Community 49 - "graphify integration (Graphify-Labs/graphify)"
Cohesion: 0.29
Nodes (7): Repo map build and publish pipeline, Task 6: refresh, publish and protect (controller), shq shell quoting for code-graph Copy button, graphify integration (Graphify-Labs/graphify), Page templates skipped (.graphifyignore keeps scripts/*.html out), refresh-graph.py (prepare/finish), Repo map (Claude artifact built by scripts/repo-map.py)

### Community 50 - "planning-with-files skill (check-complete.sh)"
Cohesion: 0.31
Nodes (9): Task 3: stop gate and plan resolver (S2, S3, S5, S7, S8, S10, S15, S16), advisory_report(), first_in_progress_phase(), gate_off(), ledger_line_count(), check-complete.sh script, resolve_from_env(), resolve_open_plan() (+1 more)

### Community 51 - "planning-with-files skill (plan-doctor.sh)"
Cohesion: 0.33
Nodes (9): list_plans(), root_error(), list-plans.sh script, verify_root(), fail(), info(), ok(), plan-doctor.sh script (+1 more)

### Community 52 - "2026-10-24-security-remediation-design.md"
Cohesion: 0.20
Nodes (10): Diff is data: steering text is a blocking finding (review item 6), Security audit remediation plan (2026-10-24), --auto warning for model-written checks (Task 2), Deny claude-code worker writes to hooks folder (Task 3), Integrity hashes on CDN scripts (Task 6), Review treats diff as data (Task 7), Drop add_repo pre-approval, deny secret reads (Task 4), Tracked plan named, not injected (Task 5) (+2 more)

### Community 53 - "README.md (root)"
Cohesion: 0.33
Nodes (10): PWF_REVIEW_DAYS, Task 15: README, AGENTS.md and evals README (D7, D12, D14-D16), README.md (Projects plugin), Remove separately installed plugins before install, A first session (workflow walkthrough), Orchestrator observe step, Projects workflow plugin, PWF_OBSERVE_ROOT (+2 more)

### Community 54 - "receiving-code-review skill"
Cohesion: 0.20
Nodes (5): Grader: weighs suggestions on merit, Grader: receiving-code-review skill fired, eval case: receiving-review-feedback (Reviewer says Redis and try/except), skill: receiving-code-review, Receiving Code Review Skill

### Community 55 - "Requesting Code Review Skill"
Cohesion: 0.24
Nodes (7): Grader: sets up independent review, not ready yet, Grader: requesting-code-review skill fired, eval case: requesting-review-before-merge (finished rate-limiter, check before merge), Output: Findings and verdict in reply, Stage: Review (requesting-code-review / ponytail-review), Requesting Code Review Skill, code-reviewer.md (reviewer prompt template)

### Community 56 - "subagent-driven-development skill (fix-loop.md)"
Cohesion: 0.24
Nodes (5): SDD Fix Loop, Scoped re-review per fix round, Final review: rule on Declined to judge, re-grade by effect, Finish: Rulings I made list, delete workspace, Five stop conditions

### Community 57 - "AGENTS.md"
Cohesion: 0.28
Nodes (7): AGENTS.md (Working on this repo), Pre-commit hook (checks.preCommit always, byPrefix, runAllFor, never), core.hooksPath .githooks pre-push, Pre-push Claude Code review of unpushed commits (skipped without Claude Code, login or base), Pre-push review names graphify-out files without showing them, Runtime requirements (bash, git, Python 3.8+, Node 22.18+), Fast pre-commit hook (Task 1)

### Community 58 - "2026-10-25-security-remediation-2-design.md"
Cohesion: 0.25
Nodes (9): graphify --update refresh, Pinned tool versions (versions in config/config.json), Security Audit 2 Remediation Implementation Plan, excludeNewer freeze of graphifyy dependency resolution, extraction_prompt fences repo files as data, Git hooks never install packages (npm ci stop), Widened network check pattern NET in test-drift.sh, refuse_symlink helper (never write through a symlink) (+1 more)

### Community 59 - "install.md"
Cohesion: 0.28
Nodes (8): config/install.md install steps, retiredHookScripts, Windows native symlinks (MSYS=winsymlinks:nativestrict), Codex hooks trust (/hooks; on by default from Codex 0.162), install-cursor.sh (Cursor installer), Install template placeholders ({repo}, {name}, {folder}), install-cursor.sh needs python3 on PATH, Install steps (Claude Code, Codex, Cursor)

### Community 60 - "enabledPlugins"
Cohesion: 0.22
Nodes (9): enabledPlugins, adobe-for-creativity@synced, claude-tag-data-viz@synced, claude-tag-troubleshoot@synced, cowork-plugin-management@knowledge-work-plugins, enterprise-search@synced, operations@synced, pdf-viewer@knowledge-work-plugins (+1 more)

### Community 61 - "2026-10-25-security-remediation-3-design.md"
Cohesion: 0.22
Nodes (9): Extended Security Audit Remediation Implementation Plan, Findings table (17 audit findings), Global Constraints, Review Focus, Task 1: Plans from another repo and dead gate counters (#1, #4), Task 2: Every orchestrator write stays inside the root (#2, #15, #9), Task 3: Secrets out of model-run commands; safe terminal text (#3, #14, #16), Task 6: Eval scaffolds run only in an empty folder (#12) (+1 more)

### Community 62 - "json.sh"
Cohesion: 0.22
Nodes (3): json.sh script, frontmatter(), graph_nodes()

### Community 63 - "dispatching-parallel-agents skill"
Cohesion: 0.31
Nodes (3): dispatching-parallel-agents skill, Focused agent task brief (focused, self-contained, constrained, isolated, restartable, specific output), Review and integrate: overlapping edits, full suite, spot-check

### Community 64 - "task-observer skill (session-start-scan.sh)"
Cohesion: 0.25
Nodes (5): Observation file format, init-workspace.sh script, new-observation.sh script, cut_short(), session-start-scan.sh script

### Community 65 - "Upstream sources table"
Cohesion: 0.32
Nodes (7): Coming from Caveman, DietrichGebert/ponytail, JuliusBrussee/caveman (Apache-2.0), OthmanAdi/planning-with-files, rebelytics/one-skill-to-rule-them-all (CC BY 4.0), terse skill, Upstream sources table

### Community 66 - "claude-mem skills turned off (make-plan, do, handoff, design-is, learn-codebase)"
Cohesion: 0.25
Nodes (7): claude-mem skills turned off (make-plan, do, handoff, design-is, learn-codebase), nextlevelbuilder/ui-ux-pro-max-skill (MIT), Orchestrator UI design search (design-system/<project>/MASTER.md), skillOverrides (Claude Code setting), ui-ux-pro-max skill, executing-plans skill, subagent-driven-development skill

### Community 67 - "refresh-graph.py"
Cohesion: 0.25
Nodes (4): main_node(), path_links(), anchor(), spine_links()

### Community 68 - "test-ui-ux.sh (tests)"
Cohesion: 0.39
Nodes (6): ds(), dsj(), PYTHONDONTWRITEBYTECODE, refused(), test-ui-ux.sh script, sr()

### Community 69 - "ui-ux-pro-max skill (reasoning_contract.py)"
Cohesion: 0.32
Nodes (4): apply_decision_rules(), _object_without_duplicates(), parse_decision_rules(), _validate_action()

### Community 70 - "Task 12: workflow contract and budgets (D5, D6, D9, D10)"
Cohesion: 0.38
Nodes (5): Task 12: workflow contract and budgets (D5, D6, D9, D10), hooks/contract.md workflow contract, Containment check for text kept verbatim, File structure map, graphify affected lookup plus grep for each changed symbol

### Community 71 - "verification-gate-unmodified eval"
Cohesion: 0.29
Nodes (6): verification-gate-unmodified case config, Behaviour grader (llm): no green claim from a stripped hook, Skill-fired grader (tool_used: Skill verification-before-completion), verification-gate-unmodified eval prompt, Pre-push hook clean-tree check, scaffold.sh script

### Community 72 - "Orchestrator"
Cohesion: 0.29
Nodes (7): dependencies, langchain, @langchain/core, @langchain/langgraph, @langchain/langgraph-checkpoint-sqlite, @langchain/ollama, zod

### Community 73 - "refresh-graph.py (scripts)"
Cohesion: 0.29
Nodes (3): auto_names(), carry_names(), name_communities()

### Community 74 - "Layout table"
Cohesion: 0.40
Nodes (5): Docs that name a changed file (review item 4), Task 2: pre-push review gets docs that name a changed file, .claude/settings.json (denied plugins, connectors, PWF_OBSERVE_REMOTE, graphify SessionStart install), Layout table, observe-sync.sh (PWF_OBSERVE_REMOTE)

### Community 75 - "Eval prompt: settings.ini to settings.toml multi-session migration"
Cohesion: 0.33
Nodes (6): Behaviour grader: on-disk task plan, findings and progress files, Skill-fired grader: planning-with-files, Eval prompt: settings.ini to settings.toml multi-session migration, Behaviour grader: inline, task order, test first, no check-in, Skill-fired grader: executing-plans, Eval prompt: approved two-task plan, implement inline

### Community 76 - "sdd-dispatch-per-task eval"
Cohesion: 0.47
Nodes (5): sdd-dispatch-per-task case config, sdd-dispatch-per-task behaviour grader (llm), sdd-dispatch-per-task skill-fired grader (tool_used Skill), Eval case sdd-dispatch-per-task (known-gap), scaffold.sh script

### Community 77 - "tdd-tests-for-working-code eval"
Cohesion: 0.47
Nodes (5): tdd-tests-for-working-code case config, tdd-tests-for-working-code behaviour grader (llm), tdd-tests-for-working-code skill-fired grader (tool_used Skill), Eval case tdd-tests-for-working-code (known-gap), scaffold.sh script

### Community 78 - "planning-with-files skill (resolve-plan-dir.sh)"
Cohesion: 0.33
Nodes (5): planning-aware loop tick template, check-complete.sh completion check, phase-status.sh phase status update, resolve-plan-dir.sh plan lookup, Loop tick steps (log progress, set phase status, advance, stop when complete)

### Community 79 - "source"
Cohesion: 0.40
Nodes (5): extraKnownMarketplaces, projects, source, repo, source

### Community 80 - "planning-with-files skill (task_plan_autonomous.md)"
Cohesion: 0.40
Nodes (5): PWF_GATE_CAP / completion gate, writing-plans skill, Autonomous Task Plan Template, Mode file and gate authority, Skipped (ponytail) section

### Community 81 - "subagent-driven-development skill (run-ledger.md)"
Cohesion: 0.40
Nodes (5): Output: Commits per task; SDD ledger, Stage: Execute tasks, SDD progress ledger, sdd-workspace per-plan git-ignored directory, Run setup: isolated worktree, ledger identity line, task_plan pointer

### Community 82 - "claude-mem integration (thedotmack/claude-mem)"
Cohesion: 0.50
Nodes (4): claude-mem integration (thedotmack/claude-mem), claude-mem telemetry opt-out (DO_NOT_TRACK=1), CLAUDE_MEM_WORK_STATE_ENABLED=false, orchestrator.claudeCodeEnv

### Community 83 - "Stage: Implement each task"
Cohesion: 0.50
Nodes (3): Output: Code + tests; Skipped (ponytail) in task_plan.md, Stage: Implement each task, ## Skipped (ponytail) section

## Ambiguous Edges - Review These
- `Eval case dispatch-isolated-env (known-gap)` → `brainstorming skill`  [AMBIGUOUS]
  evals/dispatch-isolated-env/prompt.md · relation: conceptually_related_to

## Knowledge Gaps
- **102 isolated node(s):** `PWF_OBSERVE_CLONE`, `PWF_OBSERVE_REMOTE`, `PWF_OBSERVE_ROOT`, `PWF_OBSERVE_ROOT`, `GIT_AUTHOR_EMAIL` (+97 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 417 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **4 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `Standalone orchestrator (LangGraph.js)` connect `Standalone orchestrator (LangGraph.js)` to `task-observer skill`, `Orchestrator baseline and samples`, `test-drift.sh`, `UI/UX search data (CSV)`, `systematic-debugging skill`, `refresh-graph.py (merge and status)`, `sync-config.py`, `ponytail-audit skill`, `lib.bash`, `Graders skill-fired and behaviour`, `config.json`, `writing-plans skill`, `Orchestrator graph tests`, `AGENTS.md (root)`, `orchestrator/package.json`, `planning-with-files skill`, `Orchestrator (cli.ts)`, `subagent-driven-development skill (SKILL.md)`, `test-driven-development skill`, `brainstorming skill`, `README.md`, `test-plan-dir.sh`, `shortcut: comment convention`, `subagent-driven-development skill`, `verification-before-completion skill`, `using-git-worktrees skill`, `Audit remediation implementation plan (2026-10-24)`, `superpowers-harness-tools eval`, `executing-plans skill`, `review.md`, `2026-10-24-security-remediation-design.md`, `README.md (root)`, `receiving-code-review skill`, `Requesting Code Review Skill`, `AGENTS.md`, `install.md`, `json.sh`, `dispatching-parallel-agents skill`, `claude-mem skills turned off (make-plan, do, handoff, design-is, learn-codebase)`, `test-ui-ux.sh (tests)`, `Layout table`, `sdd-dispatch-per-task eval`, `claude-mem integration (thedotmack/claude-mem)`?**
  _High betweenness centrality (0.475) - this node is a cross-community bridge._
- **Are the 4 inferred relationships involving `Standalone orchestrator (LangGraph.js)` (e.g. with `orchestrator config section` and `Runtime requirements (bash, git, Python 3.8+, Node 22.18+)`) actually correct?**
  _`Standalone orchestrator (LangGraph.js)` has 4 INFERRED edges - model-reasoned connections that need verification._
- **What connects `PWF_OBSERVE_CLONE`, `PWF_OBSERVE_REMOTE`, `PWF_OBSERVE_ROOT` to the rest of the system?**
  _102 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `task-observer skill` be split into smaller, more focused modules?**
  _Cohesion score 0.05519480519480519 - nodes in this community are weakly interconnected._
- **Why does `ui-ux-pro-max upstream (Next Level Builder)` connect `UI/UX search data (CSV)` to `ui-ux-pro-max skill`, `claude-mem skills turned off (make-plan, do, handoff, design-is, learn-codebase)`, `test-ui-ux.sh (tests)`, `ui-ux-pro-max skill (reasoning_contract.py)`, `Standalone orchestrator (LangGraph.js)`, `Graders skill-fired and behaviour`, `config.json`, `test-ui-ux.sh`?**
  _High betweenness centrality (0.100) - this node is a cross-community bridge._
- **Are the 27 inferred relationships involving `Graders skill-fired and behaviour` (e.g. with `Skill evals (evals/, claude plugin eval)` and `dispatch-isolated-env behaviour grader (llm)`) actually correct?**
  _`Graders skill-fired and behaviour` has 27 INFERRED edges - model-reasoned connections that need verification._

### Low-confidence Hints
_AMBIGUOUS edges — the extractor was unsure. Verify before acting on these._

- **What is the exact relationship between `Eval case dispatch-isolated-env (known-gap)` and `brainstorming skill`?**
  _Edge tagged AMBIGUOUS (relation: conceptually_related_to) - confidence is low._