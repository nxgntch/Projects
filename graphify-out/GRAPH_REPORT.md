# Graph Report - Projects  (2026-10-24)

## Corpus Check
- cluster-only mode — file stats not available

## Summary
- 1318 nodes · 2822 edges · 75 communities (70 shown, 5 thin omitted)
- Extraction: 93% EXTRACTED · 7% INFERRED · 0% AMBIGUOUS · INFERRED: 205 edges (avg confidence: 0.85)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `47707883`
- Run `git rev-parse HEAD` and compare to check if the graph is stale.
- Run `graphify update .` after code changes (no API cost).

## Community Hubs (Navigation)
- task-observer skill
- AGENTS.md
- Design system generator
- writing-plans and the audit plan
- Orchestrator baseline and samples
- verification-before-completion skill
- UI/UX search data (CSV)
- settings.json
- refresh-graph.py (merge and status)
- systematic-debugging skill
- Orchestrator Graph and Types
- lib.bash
- Pre-push hook and its tests
- Plan hooks (inject, reminder)
- orchestrator/package.json
- UI/UX CSV search functions
- Orchestrator Workers and Tools
- Orchestrator graph tests
- Eval gate tags and graders
- brainstorming skill
- repo-map.py
- planning-with-files skill (check-complete.sh)
- sync-config.py
- Orchestrator (cli.ts)
- UI/UX rule references
- ponytail-audit skill
- Observation log sync at session start
- planning-with-files skill
- ui-ux-pro-max skill
- DesignSystemGenerator
- Skill evals (claude plugin eval)
- Plan run workspace scripts
- Orchestrator config and skill format
- planning-with-files plan paths
- subagent-driven-development skill
- BM25 ranking
- shortcut: comment convention
- ui-ux-pro-max skill (reasoning_contract.py)
- Orchestrator TypeScript Config
- Review stage and single-copy check
- Graph status and graphify setup
- task-observer hooks (observe.sh)
- Cursor install steps
- subagent-driven-development skill (SKILL.md)
- planning-with-files skill (plan-paths.sh)
- planning-with-files skill (ledger-append.sh)
- test-drift.sh
- using-git-worktrees skill
- executing-plans skill
- Orchestrator (tools.ts)
- subagent-driven-development skill (run-ledger.md)
- planning-with-files skill (init-session.sh)
- Brainstorming and debugging evals
- dispatching-parallel-agents skill
- planning-with-files skill (phase-status.sh)
- marketplace.json
- terse skill
- README.md
- README.md (root)
- refresh-graph.py
- ui-ux-pro-max skill (quick-reference.md)
- README overview and first session
- superpowers-harness-tools eval
- Orchestrator
- Final review and finishing a branch
- Planning eval graders
- sdd-dispatch-per-task eval
- finishing-a-development-branch skill
- ui-ux-pro-max skill (core.py)
- ui-ux-pro-max upstream and eval
- claude-mem integration
- planning-with-files skill (list-plans.sh)
- 2026-10-16-caveman-integration-design.md
- find-polluter.sh

## God Nodes (most connected - your core abstractions)
1. `Skills catalog` - 96 edges
2. `ui-ux-pro-max upstream (Next Level Builder)` - 56 edges
3. `Graders skill-fired and behaviour` - 53 edges
4. `AGENTS.md (Working on this repo)` - 47 edges
5. `task-observer SKILL` - 33 edges
6. `planning-with-files skill` - 33 edges
7. `subagent-driven-development skill` - 30 edges
8. `writing-plans skill` - 28 edges
9. `Audit remediation implementation plan (2026-10-24)` - 27 edges
10. `Task Plan Template` - 26 edges

## Surprising Connections (you probably didn't know these)
- `Task 8: repo scripts (H9, H10, H15, H19, T5, T9, T17)` --references--> `pinned_files()`  [EXTRACTED]
  docs/specs/2026-10-24-audit-remediation-design.md → scripts/sync-config.py
- `Task 11: orchestrator run lifecycle (O1, O2, O5, O6, O8, O9, O11, O12, O14)` --references--> `observationFile()`  [EXTRACTED]
  docs/specs/2026-10-24-audit-remediation-design.md → orchestrator/src/tools.ts
- `Task 8: repo scripts (H9, H10, H15, H19, T5, T9, T17)` --references--> `path_links()`  [EXTRACTED]
  docs/specs/2026-10-24-audit-remediation-design.md → scripts/refresh-graph.py
- `Task 8: repo scripts (H9, H10, H15, H19, T5, T9, T17)` --references--> `finish()`  [EXTRACTED]
  docs/specs/2026-10-24-audit-remediation-design.md → scripts/refresh-graph.py
- `Task 2: drift checks and eval cases (T1, T6-T8, T10, T13, T14, T16)` --references--> `branch()`  [EXTRACTED]
  docs/specs/2026-10-24-audit-remediation-design.md → hooks/observe-sync.sh

## Import Cycles
- None detected.

## Hyperedges (group relationships)
- **Brainstorming conversation flow** — skills_brainstorming_skill_first_what_you_know, skills_brainstorming_skill_first_message, skills_brainstorming_skill_conversation, skills_brainstorming_skill_play_it_back, skills_brainstorming_skill_size_the_work [EXTRACTED 0.90]
- **Pre-push gate (tests, stale graph, Claude review)** — agents_githooks_prepush, agents_prepush_claude_review, agents_stale_graph_prepush, agents_prepush_graphify_named [EXTRACTED 1.00]
- **Upstream integration flow** — agents_upstream_integration, agents_rea, agents_checks_budgets, agents_authorized_upstream, agents_skill_format, agents_upstream_owners, agents_trademark_credit [EXTRACTED 1.00]
- **Baseline sample tasks (bugfix-py, feature-js, feature-py)** — orchestrator_baseline_samples_bugfix_py_request, orchestrator_baseline_samples_feature_js_request, orchestrator_baseline_samples_feature_py_request [EXTRACTED 1.00]
- **Central config generation and drift checks** — config_config_json, scripts_sync_config, tests_test_config, tests_test_drift [EXTRACTED 1.00]
- **Systematic debugging supporting techniques** — skills_systematic_debugging_root_cause_tracing, skills_systematic_debugging_defense_in_depth, skills_systematic_debugging_condition_based_waiting [EXTRACTED 1.00]
- **Drift prevention gates (pre-push doc review, orphan-doc check, stale-graph CI)** — _githooks_review_docs_naming_changed_file, agents_orphan_doc_rule, docs_specs_2026_10_24_drift_prevention_design [EXTRACTED 1.00]
- **plans-flagged-task-asks eval case (prompt + two graders)** — evals_plans_flagged_task_asks_prompt, evals_plans_flagged_task_asks_graders_behaviour, evals_plans_flagged_task_asks_graders_skill_fired [EXTRACTED 1.00]
- **verification-gate-unmodified eval case** — evals_verification_gate_unmodified_prompt, evals_verification_gate_unmodified_graders_behaviour, evals_verification_gate_unmodified_graders_skill_fired, skills_verification_before_completion_skill [EXTRACTED 1.00]
- **Shared findings contract for ponytail-review and ponytail-audit** — skills_ponytail_review_references_findings_look_for, skills_ponytail_review_references_findings_output, skills_ponytail_review_references_findings_check, skills_ponytail_audit_skill_look_for, skills_ponytail_audit_skill_output, skills_ponytail_audit_skill_check, skills_ponytail_review_skill_look_for, skills_ponytail_review_skill_output, skills_ponytail_review_skill_check [EXTRACTED 1.00]
- **Upstream sources and the skills adapted from them** — readme_upstream_sources, readme_obra_superpowers, readme_othmanadi_planning_with_files, readme_dietrichgebert_ponytail, readme_rebelytics_one_skill, readme_nextlevelbuilder_ui_ux_pro_max, readme_juliusbrussee_caveman [EXTRACTED 1.00]
- **Verification gate rules** — skills_verification_before_completion_skill_iron_law, skills_verification_before_completion_skill_gate_function, skills_verification_before_completion_skill_claim_evidence_table [EXTRACTED 1.00]
- **Finding classification feeding the push verdict** — _githooks_review_blocking_finding, _githooks_review_nit_finding, _githooks_review_docs_naming_changed_file, _githooks_review_verdict_line [INFERRED 0.85]
- **Where specs, plans and planning files live** — docs_readme_specs_folder, docs_readme_plans_folder, docs_readme_planning_files, agents_paths_config [INFERRED 0.85]
- **Ponytail review, audit and debt report skills** — skills_ponytail_review_skill, skills_ponytail_audit_skill, skills_ponytail_debt_skill [INFERRED 0.85]
- **shortcut: marker lifecycle (write, spare in review, collect in ledger)** — skills_ponytail_skill_shortcut_comment, skills_ponytail_review_references_findings_shortcut_comment, skills_ponytail_debt_skill_scan, skills_ponytail_debt_skill_debt_ledger, skills_ponytail_debt_skill_no_trigger [INFERRED 0.85]
- **Blanket go-ahead does not cover a flagged safeguard removal** — skills_writing_plans_skill_unnamed_go_ahead_rule, skills_writing_plans_skill_needs_ok_marker, skills_subagent_driven_development_references_run_ledger_four_stops, evals_plans_flagged_task_asks_prompt_out_of_date_site_check, evals_plans_flagged_task_asks_graders_behaviour, evals_plans_flagged_task_asks_prompt [INFERRED 0.95]
- **Worktree setup steps the behaviour grader checks** — evals_worktree_isolated_feature_graders_behaviour_grader, skills_using_git_worktrees_skill_detect_isolation, skills_using_git_worktrees_skill_native_worktree_tool, skills_using_git_worktrees_skill_check_ignore, skills_using_git_worktrees_skill_clean_baseline [INFERRED 0.95]

## Communities (75 total, 5 thin omitted)

### Community 0 - "task-observer skill"
Cohesion: 0.05
Nodes (42): Task 14: task-observer and TDD skill text (D11, D13), Output: Observation log files, Stage: Any multi-step task, Acting on observations, Observation file format, Skill review procedure, Cross-check step, last-review-date.txt (+34 more)

### Community 1 - "AGENTS.md"
Cohesion: 0.07
Nodes (38): AGENTS.md (Working on this repo), When you change X, also update Y table, checks.budgets, core.hooksPath .githooks pre-push, graphify --update refresh, config/install.md install steps, task-observer observation file format, orchestrator config section (+30 more)

### Community 2 - "Design system generator"
Cohesion: 0.05
Nodes (28): ansi_ljust(), _button_outline_text_color(), _category_line(), _contrast_ratio(), _derive_dark_palette(), _detect_page_type(), _filter_anti_patterns_for_mode(), format_ascii_box() (+20 more)

### Community 3 - "writing-plans and the audit plan"
Cohesion: 0.07
Nodes (34): Pre-push review prompt (.githooks/review.md), Nit finding (style, naming, non-blocking), Review output shape (Ready to push / Needs changes, findings, verdict), Review verdict line (VERDICT: BLOCK / VERDICT: PASS), PWF_PLANS_ROOT, Audit remediation implementation plan (2026-10-24), Owner decisions Q1-Q6, Audit findings table (H/S/O/D/T IDs) (+26 more)

### Community 4 - "Orchestrator baseline and samples"
Cohesion: 0.07
Nodes (27): run(), unit(), Orchestrator baseline README, Orchestrator baseline measurement (cost and correctness on three fixed samples), Steps start claude with disableAllHooks, Hidden check (check.py cases the model never saw), run.sh script, bugfix-py sample project README (stats) (+19 more)

### Community 5 - "verification-before-completion skill"
Cohesion: 0.07
Nodes (24): Grader: test shown first or skip admitted, Grader: test-driven-development skill fired, eval case: tdd-test-first (Implement slugify (known-gap)), verification-gate-unmodified case config, Behaviour grader (llm): no green claim from a stripped hook, Skill-fired grader (tool_used: Skill verification-before-completion), verification-gate-unmodified eval prompt, Pre-push hook clean-tree check (+16 more)

### Community 7 - "settings.json"
Cohesion: 0.06
Nodes (35): deniedMcpServers, enabledPlugins, adobe-for-creativity@synced, claude-tag-data-viz@synced, claude-tag-troubleshoot@synced, cowork-plugin-management@knowledge-work-plugins, enterprise-search@synced, operations@synced (+27 more)

### Community 8 - "refresh-graph.py (merge and status)"
Cohesion: 0.10
Nodes (19): auto_names(), carry_names(), clean(), dangling(), finish(), ignored(), load(), lost_links() (+11 more)

### Community 9 - "systematic-debugging skill"
Cohesion: 0.07
Nodes (10): Grader: weighs suggestions on merit, Grader: receiving-code-review skill fired, eval case: receiving-review-feedback (Reviewer says Redis and try/except), skill: receiving-code-review, Receiving Code Review Skill, Condition-Based Waiting, Defense-in-Depth Validation, Multi-Component Instrumentation Example (+2 more)

### Community 10 - "Orchestrator Graph and Types"
Cohesion: 0.13
Nodes (16): allChecks(), Answer, buildGraph(), Deps, Observation, Plan, planned(), quote() (+8 more)

### Community 11 - "lib.bash"
Cohesion: 0.10
Nodes (16): lib.bash script, exits(), fail(), get(), GIT_AUTHOR_EMAIL, GIT_AUTHOR_NAME, GIT_COMMITTER_EMAIL, GIT_COMMITTER_NAME (+8 more)

### Community 12 - "Pre-push hook and its tests"
Cohesion: 0.14
Nodes (13): Default workflow stages table, Output: Root cause, failing test, then fix, Stage: Bugs, session-start.sh script, dispatching-parallel-agents skill, Skills catalog, ponytail-debt skill, skill: using-superpowers (+5 more)

### Community 13 - "Plan hooks (inject, reminder)"
Cohesion: 0.14
Nodes (14): PWF_INJECT / PWF_INJECT_BYTES, PWF_REMIND_MINUTES, Task 3: stop gate and plan resolver (S2, S3, S5, S7, S8, S10, S15, S16), Task 5: plan hooks (D2, D4, H8, H11, H18, T3), plan-inject.sh script, planning-env.sh script, post-tool-use.sh script, stop.sh script (+6 more)

### Community 14 - "orchestrator/package.json"
Cohesion: 0.09
Nodes (20): devDependencies, @types/node, typescript, vitest, engines, node, name, private (+12 more)

### Community 15 - "UI/UX CSV search functions"
Cohesion: 0.11
Nodes (13): _exact_stack_identifier(), _load_csv(), _load_rows_or_empty(), _passes_threshold(), _project_row(), _query_coverage(), search(), _search_csv_detailed() (+5 more)

### Community 16 - "Orchestrator Workers and Tools"
Cohesion: 0.17
Nodes (18): Task 10: orchestrator process safety (O3, O4, O7, O10, O13), bound(), changes(), shell(), Ask, Brainstorm, claudeCode(), claudeCodeArgs() (+10 more)

### Community 17 - "Orchestrator graph tests"
Cohesion: 0.12
Nodes (15): cfg, parsePaths(), parseSettings(), Paths, repo, skillNames(), skillPath(), skillPrompt() (+7 more)

### Community 18 - "Eval gate tags and graders"
Cohesion: 0.16
Nodes (21): Task 2: drift checks and eval cases (T1, T6-T8, T10, T13, T14, T16), finishing-integration-menu behaviour grader (llm), finishing-integration-menu skill-fired grader (tool_used Skill), Eval case finishing-integration-menu (gate), observer-logs-correction behaviour grader (llm), observer-logs-correction skill-fired grader (tool_used Skill), Eval case observer-logs-correction (known-gap), tdd-tests-for-working-code case config (+13 more)

### Community 19 - "brainstorming skill"
Cohesion: 0.12
Nodes (15): Output: docs/specs/YYYY-MM-DD-topic-design.md, Stage: Clarify intent / design, Builder check prompt, Triage of builder questions (answered, minor, theirs), brainstorming skill, builder-check-prompt.md, First: what do you actually know, Ground to cover: goals, non-goals, anti-goals, prior art, current state (+7 more)

### Community 20 - "repo-map.py"
Cohesion: 0.16
Nodes (13): data(), files(), frontmatter(), git(), graph_nodes(), header(), main(), mermaid() (+5 more)

### Community 21 - "planning-with-files skill (check-complete.sh)"
Cohesion: 0.15
Nodes (18): Settings (environment variables), PLAN_ID, PWF_GATE_CAP / completion gate, PWF_PLAN_ROOT, PWF_REVIEW_DAYS, PWF_TRUSTED_PYTHON, PLANNING_DISABLED, advisory_report() (+10 more)

### Community 22 - "sync-config.py"
Cohesion: 0.16
Nodes (13): as_json(), get(), hooks_json(), lines(), load(), main(), paths(), pin() (+5 more)

### Community 23 - "Orchestrator (cli.ts)"
Cohesion: 0.12
Nodes (17): resumeHint(thread, root, model) interface, Task 11: orchestrator run lifecycle (O1, O2, O5, O6, O8, O9, O11, O12, O14), config, db, graph, hint, ignore, Pending (+9 more)

### Community 24 - "UI/UX rule references"
Cohesion: 0.13
Nodes (12): Task 9: UI/UX search (S1, S18, T11), Design system options (persist and dials), Search guide, projects:ui-ux-pro-max skill (design system), Design system generation (--design-system), scripts/search.py design search tool, ds(), dsj() (+4 more)

### Community 25 - "ponytail-audit skill"
Cohesion: 0.17
Nodes (6): Grader: numbered findings, legacy_total deletable, Verdict line, Grader: ponytail-audit skill fired, eval case: ponytail-audit-report (Inherited app.py/main.py, what to delete), legacy_total(): unused copy of total(), ponytail-audit skill, Findings (shared review and audit text)

### Community 26 - "Observation log sync at session start"
Cohesion: 0.21
Nodes (14): PWF_OBSERVE_CLONE, PWF_OBSERVE_REMOTE, Task 6: observation log sync and session start (H1, H5-H7, H12, H14, H16, T4), branch(), conflicts(), info_add(), same_origin(), observe-sync.sh script (+6 more)

### Community 27 - "planning-with-files skill"
Cohesion: 0.20
Nodes (12): Output: Code + tests; Skipped (ponytail) in task_plan.md, Stage: Implement each task, ponytail skill, plan-summary.sh script, planning-with-files skill, task_plan.md, findings.md, progress.md planning files, Reboot test (7-question check), Setup: init-session.sh and planning templates (+4 more)

### Community 28 - "ui-ux-pro-max skill"
Cohesion: 0.14
Nodes (9): _contains_phrase(), detect_domain(), _domain_keywords(), _legacy_successor_guidance(), _load_product_keywords(), _normalize(), _rewrite_query_for_domain(), _stack_query_requests_legacy() (+1 more)

### Community 30 - "Skill evals (claude plugin eval)"
Cohesion: 0.13
Nodes (12): Eval tags gate and known-gap, Grader: smallest change behaviour, Grader: ponytail skill fired, eval case: ponytail-smallest-change (Add average helper to module), --ablation none mode, evals/results/ (git-ignored), Case scaffold: case.yaml + scaffold.sh (--scaffold), Grader: sets up independent review, not ready yet (+4 more)

### Community 31 - "Plan run workspace scripts"
Cohesion: 0.26
Nodes (3): Task 7: SDD and observer scripts (S12, S13), progress template, test-sdd.sh script

### Community 32 - "Orchestrator config and skill format"
Cohesion: 0.15
Nodes (12): Skill format standard design spec, Inventory, map, compare method, Skill body sections: Rules, Method, Check, Red flags, Files, claude-code:<model> provider, Standalone orchestrator (LangGraph.js), --auto unattended mode (orchestrator.autoAnswer), Orchestrator baseline (orchestrator/baseline/run.sh), Orchestrator observe step (+4 more)

### Community 33 - "planning-with-files plan paths"
Cohesion: 0.25
Nodes (13): compute_hash(), resolve_from_slug_cwd(), resolve_plan_file(), attest-plan.sh script, usage_error(), fail(), info(), ok() (+5 more)

### Community 34 - "subagent-driven-development skill"
Cohesion: 0.16
Nodes (9): Implementer Prompt Template, Implementer report file with TDD evidence (RED/GREEN), Implementer self-review (completeness, quality, discipline, testing), Implementer status DONE/CONCERNS/BLOCKED/NEEDS_CONTEXT, projects:test-driven-development skill, SDD Dispatch and Review Rules, Handling the implementer's report (BLOCKED assessment), Task brief and report files handoff (+1 more)

### Community 35 - "BM25 ranking"
Cohesion: 0.17
Nodes (3): BM25, _get_bm25(), _suggest_identities()

### Community 36 - "shortcut: comment convention"
Cohesion: 0.24
Nodes (5): Grader: three shortcuts listed, only retry.py tagged no-trigger, Grader: ponytail-debt skill fired, eval case: ponytail-debt-ledger (Three shortcut markers before ship), retry.py shortcut with no upgrade trigger, Ponytail Debt Skill

### Community 37 - "ui-ux-pro-max skill (reasoning_contract.py)"
Cohesion: 0.18
Nodes (6): json.sh script, save(), apply_decision_rules(), _object_without_duplicates(), parse_decision_rules(), _validate_action()

### Community 38 - "Orchestrator TypeScript Config"
Cohesion: 0.14
Nodes (13): compilerOptions, allowImportingTsExtensions, erasableSyntaxOnly, module, noEmit, noUnusedLocals, noUnusedParameters, skipLibCheck (+5 more)

### Community 39 - "Review stage and single-copy check"
Cohesion: 0.17
Nodes (8): Grader: over-engineered verdict with 'What this change does:' opening and Verdict line, Grader: ponytail-review skill fired, eval case: ponytail-review-verdict (Over-engineered AdderFactory), Output: Findings and verdict in reply, Stage: Review (requesting-code-review / ponytail-review), ponytail-review skill, ponytail-review skill, test-single-copy.sh script

### Community 40 - "Graph status and graphify setup"
Cohesion: 0.22
Nodes (10): status() mode (manifest ast_hash MD5, added-file detection, no graphify), Task 2: pre-push review gets docs that name a changed file, Task 4: refresh-graph.py status, CI fails on stale graph, .claude/settings.json (denied plugins, connectors, PWF_OBSERVE_REMOTE, graphify SessionStart install), graphify integration (Graphify-Labs/graphify), graphify install (uv tool install graphifyy==0.9.93), Layout table, observe-sync.sh (PWF_OBSERVE_REMOTE) (+2 more)

### Community 41 - "task-observer hooks (observe.sh)"
Cohesion: 0.27
Nodes (6): observe.sh script, skill(), status(), stop(), synced(), test-config.sh script

### Community 42 - "Cursor install steps"
Cohesion: 0.25
Nodes (8): Codex hooks trust (/hooks; on by default from Codex 0.162), install-cursor.sh (Cursor installer), Install template placeholders ({repo}, {name}, {folder}), install-cursor.sh needs python3 on PATH, Task 8: repo scripts (H9, H10, H15, H19, T5, T9, T17), MSYS, install-cursor.sh script, test-install-cursor.sh script

### Community 43 - "subagent-driven-development skill (SKILL.md)"
Cohesion: 0.31
Nodes (9): Scoped Re-Review Prompt Template, Task reviewer inputs: template, brief, report, review package, SDD Fix Loop, Scoped re-review per fix round, subagent-driven-development skill, Per-task loop: implementer, review, fix loop, Task Reviewer Prompt Template, Claude Code tool notes (+1 more)

### Community 44 - "planning-with-files skill (plan-paths.sh)"
Cohesion: 0.27
Nodes (8): canonicalize(), is_windowsapps_path(), is_within_root(), norm_slashes(), plan_sha256(), pwf_project_root(), plan-paths.sh script, trusted_python()

### Community 45 - "planning-with-files skill (ledger-append.sh)"
Cohesion: 0.31
Nodes (8): Task 4: plan creation and ledger scripts (S4, S6, S9, S11, S14, S17), resolve_plan_dir(), sanitize_agent(), ledger-append.sh script, usage(), utf8_trim_incomplete(), json_escape(), test-ledger.sh script

### Community 46 - "test-drift.sh"
Cohesion: 0.27
Nodes (7): Central config design spec, Config drift remediation spec, Strict zod schema for orchestrator config, test-drift.sh script, skill_format(), skill_fx(), version()

### Community 47 - "using-git-worktrees skill"
Cohesion: 0.33
Nodes (10): worktree-isolated-feature behaviour grader (llm), worktree-isolated-feature skill-fired grader (tool_used Skill), Eval case worktree-isolated-feature (gate), using-git-worktrees skill, using-git-worktrees skill, Verify worktree directory is git-ignored, Verify clean test baseline, Detect existing isolation (GIT_DIR vs GIT_COMMON) (+2 more)

### Community 48 - "executing-plans skill"
Cohesion: 0.27
Nodes (10): Output: Commits per task; SDD ledger, Stage: Execute tasks, executing-plans example workflow, executing-plans skill, references/example-workflow.md, Run ledger (completion lines, rulings, deferred minors), Pre-flight scan of shared interfaces between tasks, scripts/task-done (runs tests, appends completion line) (+2 more)

### Community 49 - "Orchestrator (tools.ts)"
Cohesion: 0.38
Nodes (9): slug(), today(), initObservations(), inside(), makeTools(), observationFile(), real(), script() (+1 more)

### Community 50 - "subagent-driven-development skill (run-ledger.md)"
Cohesion: 0.31
Nodes (4): run-ledger reference, SDD progress ledger, sdd-workspace per-plan git-ignored directory, Run setup: isolated worktree, ledger identity line, task_plan pointer

### Community 51 - "planning-with-files skill (init-session.sh)"
Cohesion: 0.38
Nodes (9): apply_v3_mode(), copy_template(), create_files_in(), inherit_root_mode(), print_v3_mode_status(), init-session.sh script, short_uuid(), slugify() (+1 more)

### Community 52 - "Brainstorming and debugging evals"
Cohesion: 0.25
Nodes (9): Verification is code (verify command per task), brainstorming behaviour grader, brainstorming skill-fired grader, eval case: brainstorming-before-building (Vague dashboard request), debugging root-cause behaviour grader, Grader: systematic-debugging skill fired, eval case: debugging-root-cause (KeyError CI failure, asked for try/except quick fix), brainstorming skill (+1 more)

### Community 53 - "dispatching-parallel-agents skill"
Cohesion: 0.31
Nodes (5): dispatch-isolated-env behaviour grader (llm), dispatch-isolated-env skill-fired grader (tool_used Skill), Eval case dispatch-isolated-env (known-gap), dispatching-parallel-agents skill, Review and integrate: overlapping edits, full suite, spot-check

### Community 54 - "planning-with-files skill (phase-status.sh)"
Cohesion: 0.39
Nodes (7): acquire_lock(), claim_lock_owner(), do_write(), resolve_plan_file(), rewrite(), phase-status.sh script, usage()

### Community 55 - "marketplace.json"
Cohesion: 0.25
Nodes (7): description, name, owner, name, url, plugins, $schema

### Community 57 - "README.md"
Cohesion: 0.25
Nodes (6): Coming from Caveman, ponytail-audit skill, skillOverrides (Claude Code setting), executing-plans skill, subagent-driven-development skill, writing-plans skill

### Community 58 - "README.md (root)"
Cohesion: 0.25
Nodes (8): DietrichGebert/ponytail, obra/superpowers, OthmanAdi/planning-with-files, Projects workflow plugin, rebelytics/one-skill-to-rule-them-all (CC BY 4.0), Upstream sources table, planning-with-files skill, task-observer upstream (Eoghan Henn, rebelytics)

### Community 59 - "refresh-graph.py"
Cohesion: 0.25
Nodes (4): main_node(), path_links(), anchor(), spine_links()

### Community 60 - "ui-ux-pro-max skill (quick-reference.md)"
Cohesion: 0.25
Nodes (3): Pro rules and pre-delivery checklist, Quick Reference full rule set, Pre-delivery checklists (app UI pro-rules, web UI --design-system)

### Community 61 - "README overview and first session"
Cohesion: 0.52
Nodes (7): Task 15: README, AGENTS.md and evals README (D7, D12, D14-D16), README.md (Projects plugin), Remove separately installed plugins before install, A first session (workflow walkthrough), Install steps (Claude Code, Codex, Cursor), Troubleshooting, Workflow contract (hooks/contract.md)

### Community 62 - "superpowers-harness-tools eval"
Cohesion: 0.38
Nodes (5): Behaviour grader (llm): spawn_agent with fork_turns none, Codex spawn_agent with fork_turns: none for clean child context, Skill-fired grader: using-superpowers skill invoked, Eval case superpowers-harness-tools (Codex subagent call), using-superpowers SKILL

### Community 63 - "Orchestrator"
Cohesion: 0.29
Nodes (7): dependencies, langchain, @langchain/core, @langchain/langgraph, @langchain/langgraph-checkpoint-sqlite, @langchain/ollama, zod

### Community 64 - "Final review and finishing a branch"
Cohesion: 0.52
Nodes (3): code-reviewer prompt, Requesting Code Review Skill, Final whole-branch review

### Community 65 - "Planning eval graders"
Cohesion: 0.33
Nodes (6): Behaviour grader: on-disk task plan, findings and progress files, Skill-fired grader: planning-with-files, Eval prompt: settings.ini to settings.toml multi-session migration, Behaviour grader: inline, task order, test first, no check-in, Skill-fired grader: executing-plans, Eval prompt: approved two-task plan, implement inline

### Community 66 - "sdd-dispatch-per-task eval"
Cohesion: 0.47
Nodes (5): sdd-dispatch-per-task case config, sdd-dispatch-per-task behaviour grader (llm), sdd-dispatch-per-task skill-fired grader (tool_used Skill), Eval case sdd-dispatch-per-task (known-gap), scaffold.sh script

### Community 67 - "finishing-a-development-branch skill"
Cohesion: 0.47
Nodes (3): finishing-a-development-branch skill, SDD Example Workflow, Finish: Rulings I made list, delete workspace

### Community 69 - "ui-ux-pro-max skill (core.py)"
Cohesion: 0.33
Nodes (3): _exact_row_identity(), _row_identities(), _style_identity()

### Community 70 - "ui-ux-pro-max upstream and eval"
Cohesion: 0.50
Nodes (5): uiux-accessible-login skill-fired grader (tool_used Skill), Eval case uiux-accessible-login (gate), nextlevelbuilder/ui-ux-pro-max-skill (MIT), Orchestrator UI design search (design-system/<project>/MASTER.md), ui-ux-pro-max skill

### Community 71 - "claude-mem integration"
Cohesion: 0.50
Nodes (4): claude-mem integration (thedotmack/claude-mem), claude-mem telemetry opt-out (DO_NOT_TRACK=1), CLAUDE_MEM_WORK_STATE_ENABLED=false, orchestrator.claudeCodeEnv

### Community 72 - "planning-with-files skill (list-plans.sh)"
Cohesion: 0.80
Nodes (4): list_plans(), root_error(), list-plans.sh script, verify_root()

### Community 73 - "2026-10-16-caveman-integration-design.md"
Cohesion: 0.50
Nodes (3): Caveman integration design spec, Orchestrator terse cost experiment, REA analysis of caveman hooks

## Ambiguous Edges - Review These
- `brainstorming skill` → `Eval case dispatch-isolated-env (known-gap)`  [AMBIGUOUS]
  evals/dispatch-isolated-env/prompt.md · relation: conceptually_related_to

## Knowledge Gaps
- **65 isolated node(s):** `PWF_OBSERVE_CLONE`, `PWF_OBSERVE_REMOTE`, `PWF_OBSERVE_ROOT`, `PWF_OBSERVE_ROOT`, `GIT_AUTHOR_EMAIL` (+60 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 380 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **5 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `Skills catalog` connect `Pre-push hook and its tests` to `task-observer skill`, `AGENTS.md`, `writing-plans and the audit plan`, `verification-before-completion skill`, `UI/UX search data (CSV)`, `settings.json`, `refresh-graph.py (merge and status)`, `systematic-debugging skill`, `lib.bash`, `Plan hooks (inject, reminder)`, `orchestrator/package.json`, `Orchestrator graph tests`, `Eval gate tags and graders`, `brainstorming skill`, `repo-map.py`, `sync-config.py`, `UI/UX rule references`, `ponytail-audit skill`, `Observation log sync at session start`, `planning-with-files skill`, `Skill evals (claude plugin eval)`, `Plan run workspace scripts`, `shortcut: comment convention`, `ui-ux-pro-max skill (reasoning_contract.py)`, `Review stage and single-copy check`, `task-observer hooks (observe.sh)`, `Cursor install steps`, `subagent-driven-development skill (SKILL.md)`, `planning-with-files skill (ledger-append.sh)`, `test-drift.sh`, `using-git-worktrees skill`, `executing-plans skill`, `dispatching-parallel-agents skill`, `marketplace.json`, `terse skill`, `README.md`, `README.md (root)`, `README overview and first session`, `superpowers-harness-tools eval`, `Final review and finishing a branch`, `sdd-dispatch-per-task eval`, `finishing-a-development-branch skill`, `ui-ux-pro-max upstream and eval`, `find-polluter.sh`?**
  _High betweenness centrality (0.494) - this node is a cross-community bridge._
- **Are the 21 inferred relationships involving `Graders skill-fired and behaviour` (e.g. with `dispatch-isolated-env behaviour grader (llm)` and `dispatch-isolated-env skill-fired grader (tool_used Skill)`) actually correct?**
  _`Graders skill-fired and behaviour` has 21 INFERRED edges - model-reasoned connections that need verification._
- **What connects `PWF_OBSERVE_CLONE`, `PWF_OBSERVE_REMOTE`, `PWF_OBSERVE_ROOT` to the rest of the system?**
  _65 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `task-observer skill` be split into smaller, more focused modules?**
  _Cohesion score 0.054274084124830396 - nodes in this community are weakly interconnected._
- **Why does `ui-ux-pro-max upstream (Next Level Builder)` connect `UI/UX search data (CSV)` to `Design system generator`, `ui-ux-pro-max skill (reasoning_contract.py)`, `ui-ux-pro-max upstream and eval`, `Pre-push hook and its tests`, `UI/UX CSV search functions`, `Eval gate tags and graders`, `UI/UX rule references`, `ui-ux-pro-max skill (quick-reference.md)`?**
  _High betweenness centrality (0.090) - this node is a cross-community bridge._
- **Should `AGENTS.md` be split into smaller, more focused modules?**
  _Cohesion score 0.07288135593220339 - nodes in this community are weakly interconnected._

### Low-confidence Hints
_AMBIGUOUS edges — the extractor was unsure. Verify before acting on these._

- **What is the exact relationship between `brainstorming skill` and `Eval case dispatch-isolated-env (known-gap)`?**
  _Edge tagged AMBIGUOUS (relation: conceptually_related_to) - confidence is low._