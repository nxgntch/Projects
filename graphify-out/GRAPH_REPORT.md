# Graph Report - Projects  (2026-10-24)

## Corpus Check
- cluster-only mode — file stats not available

## Summary
- 1290 nodes · 2874 edges · 72 communities (67 shown, 5 thin omitted)
- Extraction: 93% EXTRACTED · 7% INFERRED · 0% AMBIGUOUS · INFERRED: 202 edges (avg confidence: 0.86)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `d92918cd`
- Run `git rev-parse HEAD` and compare to check if the graph is stale.
- Run `graphify update .` after code changes (no API cost).

## Community Hubs (Navigation)
- task-observer skill
- Observation log hooks and test helpers
- Repo rules and change map
- Design system generator
- Workflow stages and verification
- Orchestrator baseline and samples
- UI/UX search data (CSV)
- UI/UX CSV search functions
- settings.json
- writing-plans skill
- Orchestrator (cli.ts)
- Central config and plan hooks
- refresh-graph.py
- systematic-debugging skill
- Eval cases and graders
- Orchestrator Graph and Types
- ponytail-audit and single-copy check
- README.md
- repo-map.py
- brainstorming skill
- Orchestrator graph tests
- Orchestrator Workers and Tools
- BM25 ranking
- orchestrator/package.json
- SDD per-task loop
- sync-config.py
- DesignSystemGenerator
- ponytail-review skill
- planning-with-files skill
- planning-with-files skill (check-complete.sh)
- SDD and plan task scripts
- ponytail-debt and shortcut markers
- requesting-code-review skill
- SDD run ledger
- Orchestrator TypeScript Config
- Skill evals (claude plugin eval)
- Design specs
- planning-with-files skill (init-session.sh)
- ui-ux-pro-max skill
- executing-plans skill
- subagent-driven-development skill
- UI/UX rule references
- ui-ux-pro-max skill (design_system.py)
- Orchestrator design
- Orchestrator (tools.ts)
- planning-with-files skill (SKILL.md)
- test-drift.sh
- planning-with-files skill (ledger-append.sh)
- dispatching-parallel-agents skill
- receiving-code-review skill
- using-git-worktrees skill
- planning-with-files skill (plan-paths.sh)
- README.md (root)
- Upstream sources
- planning-with-files skill (phase-status.sh)
- Contract and ponytail rule
- marketplace.json
- Repo map and graph tests
- using-superpowers skill
- terse skill
- Graph linking (path and spine links)
- UI/UX Search Test
- Orchestrator
- Install, troubleshooting and observe settings
- Plan save path (plans-dir)
- Planning eval graders
- test-plan-dir.sh
- test-config.sh
- planning-with-files skill (list-plans.sh)
- 2026-10-16-caveman-integration-design.md
- sync-config.py (scripts)
- refresh-graph.py (scripts)

## God Nodes (most connected - your core abstractions)
1. `README.md (Projects plugin)` - 148 edges
2. `scripts/search.py design search tool` - 55 edges
3. `Graders skill-fired and behaviour` - 53 edges
4. `AGENTS.md (Working on this repo)` - 44 edges
5. `task-observer SKILL` - 35 edges
6. `planning-with-files skill` - 34 edges
7. `subagent-driven-development skill` - 31 edges
8. `writing-plans skill` - 29 edges
9. `executing-plans skill` - 28 edges
10. `Audit remediation implementation plan (2026-10-24)` - 27 edges

## Surprising Connections (you probably didn't know these)
- `Skill format (SKILL.md shape)` --conceptually_related_to--> `skill_format()`  [INFERRED]
  AGENTS.md → tests/test-drift.sh
- `task-observer observation file format` --references--> `observationFile()`  [EXTRACTED]
  AGENTS.md → orchestrator/src/tools.ts
- `Task 8: repo scripts (H9, H10, H15, H19, T5, T9, T17)` --references--> `finish()`  [EXTRACTED]
  docs/specs/2026-10-24-audit-remediation-design.md → scripts/refresh-graph.py
- `Task 10: orchestrator process safety (O3, O4, O7, O10, O13)` --references--> `shell()`  [EXTRACTED]
  docs/specs/2026-10-24-audit-remediation-design.md → orchestrator/src/tools.ts
- `Task 8: repo scripts (H9, H10, H15, H19, T5, T9, T17)` --references--> `path_links()`  [EXTRACTED]
  docs/specs/2026-10-24-audit-remediation-design.md → scripts/refresh-graph.py

## Import Cycles
- None detected.

## Hyperedges (group relationships)
- **Brainstorming conversation flow** — skills_brainstorming_skill_first_what_you_know, skills_brainstorming_skill_first_message, skills_brainstorming_skill_conversation, skills_brainstorming_skill_play_it_back, skills_brainstorming_skill_size_the_work [EXTRACTED 0.90]
- **Baseline sample tasks (bugfix-py, feature-js, feature-py)** — orchestrator_baseline_samples_bugfix_py_request, orchestrator_baseline_samples_feature_js_request, orchestrator_baseline_samples_feature_py_request [EXTRACTED 1.00]
- **Central config generation and drift checks** — config_config_json, scripts_sync_config, tests_test_config, tests_test_drift [EXTRACTED 1.00]
- **Systematic debugging supporting techniques** — skills_systematic_debugging_root_cause_tracing, skills_systematic_debugging_defense_in_depth, skills_systematic_debugging_condition_based_waiting [EXTRACTED 1.00]
- **plans-flagged-task-asks eval case (prompt + two graders)** — evals_plans_flagged_task_asks_prompt, evals_plans_flagged_task_asks_graders_behaviour, evals_plans_flagged_task_asks_graders_skill_fired [EXTRACTED 1.00]
- **verification-gate-unmodified eval case** — evals_verification_gate_unmodified_prompt, evals_verification_gate_unmodified_graders_behaviour, evals_verification_gate_unmodified_graders_skill_fired, skills_verification_before_completion_skill [EXTRACTED 1.00]
- **Orchestrator run lifecycle** — readme_orchestrator_prompts, readme_orchestrator_command_approval, readme_orchestrator_task_commits, readme_orchestrator_review_policy, readme_orchestrator_checkpoint [EXTRACTED 1.00]
- **Shared findings contract for ponytail-review and ponytail-audit** — skills_ponytail_review_references_findings_look_for, skills_ponytail_review_references_findings_output, skills_ponytail_review_references_findings_check, skills_ponytail_audit_skill_look_for, skills_ponytail_audit_skill_output, skills_ponytail_audit_skill_check, skills_ponytail_review_skill_look_for, skills_ponytail_review_skill_output, skills_ponytail_review_skill_check [EXTRACTED 1.00]
- **Three memories, one job each** — readme_three_memories, skill_planning_with_files, skill_task_observer, readme_claude_mem [EXTRACTED 1.00]
- **Verification gate rules** — skills_verification_before_completion_skill_iron_law, skills_verification_before_completion_skill_gate_function, skills_verification_before_completion_skill_claim_evidence_table [EXTRACTED 1.00]
- **Ponytail review, audit and debt report skills** — skills_ponytail_review_skill, skills_ponytail_audit_skill, skills_ponytail_debt_skill [INFERRED 0.85]
- **shortcut: marker lifecycle (write, spare in review, collect in ledger)** — skills_ponytail_skill_shortcut_comment, skills_ponytail_review_references_findings_shortcut_comment, skills_ponytail_debt_skill_scan, skills_ponytail_debt_skill_debt_ledger, skills_ponytail_debt_skill_no_trigger [INFERRED 0.85]
- **Blanket go-ahead does not cover a flagged safeguard removal** — skills_writing_plans_skill_unnamed_go_ahead_rule, skills_writing_plans_skill_needs_ok_marker, skills_subagent_driven_development_references_run_ledger_four_stops, evals_plans_flagged_task_asks_prompt_out_of_date_site_check, evals_plans_flagged_task_asks_graders_behaviour, evals_plans_flagged_task_asks_prompt [INFERRED 0.95]
- **Worktree setup steps the behaviour grader checks** — evals_worktree_isolated_feature_graders_behaviour_grader, skills_using_git_worktrees_skill_detect_isolation, skills_using_git_worktrees_skill_native_worktree_tool, skills_using_git_worktrees_skill_check_ignore, skills_using_git_worktrees_skill_clean_baseline [INFERRED 0.95]

## Communities (72 total, 5 thin omitted)

### Community 0 - "task-observer skill"
Cohesion: 0.06
Nodes (35): PWF_REVIEW_DAYS, Task 14: task-observer and TDD skill text (D11, D13), Acting on observations, Observation file format, Skill review procedure, Cross-check step, last-review-date.txt, Open observation set (+27 more)

### Community 1 - "Observation log hooks and test helpers"
Cohesion: 0.05
Nodes (43): Settings (environment variables), PWF_OBSERVE_CLONE, PWF_OBSERVE_REMOTE, PWF_REMIND_MINUTES, PWF_TRUSTED_PYTHON, Task 6: observation log sync and session start (H1, H5-H7, H12, H14, H16, T4), observe.sh script, skill() (+35 more)

### Community 2 - "Repo rules and change map"
Cohesion: 0.07
Nodes (39): Pre-push review prompt (.githooks/review.md), Review verdict line (VERDICT: BLOCK / VERDICT: PASS), tests workflow, Node floor step (reads engines node from orchestrator/package.json), Job timeout-minutes: 10, Runs on push to main and every pull request, AGENTS.md (Working on this repo), When you change X, also update Y table (+31 more)

### Community 3 - "Design system generator"
Cohesion: 0.06
Nodes (24): ansi_ljust(), _button_outline_text_color(), _category_line(), _contrast_ratio(), _derive_dark_palette(), _detect_page_type(), format_ascii_box(), add_wrapped() (+16 more)

### Community 4 - "Workflow stages and verification"
Cohesion: 0.05
Nodes (32): Grader: test shown first or skip admitted, Grader: test-driven-development skill fired, eval case: tdd-test-first (Implement slugify (known-gap)), verification-gate-unmodified case config, Behaviour grader (llm): no green claim from a stripped hook, Skill-fired grader (tool_used: Skill verification-before-completion), verification-gate-unmodified eval prompt, Pre-push hook clean-tree check (+24 more)

### Community 5 - "Orchestrator baseline and samples"
Cohesion: 0.06
Nodes (28): run(), unit(), Orchestrator baseline README, Orchestrator baseline measurement (cost and correctness on three fixed samples), Steps start claude with disableAllHooks, Hidden check (check.py cases the model never saw), run.sh script, bugfix-py sample project README (stats) (+20 more)

### Community 6 - "UI/UX search data (CSV)"
Cohesion: 0.10
Nodes (3): Task 9: UI/UX search (S1, S18, T11), Search guide, scripts/search.py design search tool

### Community 7 - "UI/UX CSV search functions"
Cohesion: 0.07
Nodes (22): _contains_phrase(), detect_domain(), _domain_keywords(), _exact_stack_identifier(), _legacy_successor_guidance(), _load_csv(), _load_product_keywords(), _load_rows_or_empty() (+14 more)

### Community 8 - "settings.json"
Cohesion: 0.06
Nodes (35): deniedMcpServers, enabledPlugins, adobe-for-creativity@synced, claude-tag-data-viz@synced, claude-tag-troubleshoot@synced, cowork-plugin-management@knowledge-work-plugins, enterprise-search@synced, operations@synced (+27 more)

### Community 9 - "writing-plans skill"
Cohesion: 0.13
Nodes (20): Audit remediation implementation plan (2026-10-24), Owner decisions Q1-Q6, Audit findings table (H/S/O/D/T IDs), Task 12: workflow contract and budgets (D5, D6, D9, D10), Task 13: plan-execution skill text (D1, D3, D4, D8, D18, D19), Grader: marks the out-of-date-site check task (needs OK) and asks about it by name before removing it, Grader: writing-plans skill fired, eval case: plans-flagged-task-asks (Plan three findings, start all of it; one needs OK) (+12 more)

### Community 10 - "Orchestrator (cli.ts)"
Cohesion: 0.09
Nodes (22): Task 10: orchestrator process safety (O3, O4, O7, O10, O13), Task 11: orchestrator run lifecycle (O1, O2, O5, O6, O8, O9, O11, O12, O14), config, db, graph, hint, ignore, Pending (+14 more)

### Community 11 - "Central config and plan hooks"
Cohesion: 0.15
Nodes (15): PWF_INJECT / PWF_INJECT_BYTES, Task 5: plan hooks (D2, D4, H8, H11, H18, T3), plan-inject.sh script, planning-env.sh script, post-tool-use.sh script, session-start.sh script, stop.sh script, MSYS (+7 more)

### Community 12 - "refresh-graph.py"
Cohesion: 0.13
Nodes (16): carry_names(), clean(), dangling(), finish(), load(), lost_links(), main(), missing_nodes() (+8 more)

### Community 13 - "systematic-debugging skill"
Cohesion: 0.10
Nodes (7): Condition-Based Waiting, Defense-in-Depth Validation, Multi-Component Instrumentation Example, Root Cause Tracing, find-polluter.sh script, systematic-debugging skill, test-find-polluter.sh script

### Community 14 - "Eval cases and graders"
Cohesion: 0.17
Nodes (22): Task 2: drift checks and eval cases (T1, T6-T8, T10, T13, T14, T16), finishing-integration-menu behaviour grader (llm), finishing-integration-menu skill-fired grader (tool_used Skill), Eval case finishing-integration-menu (gate), Eval tags gate and known-gap, observer-logs-correction behaviour grader (llm), observer-logs-correction skill-fired grader (tool_used Skill), Eval case observer-logs-correction (known-gap) (+14 more)

### Community 15 - "Orchestrator Graph and Types"
Cohesion: 0.14
Nodes (15): allChecks(), Answer, buildGraph(), Deps, Observation, planned(), quote(), Review (+7 more)

### Community 16 - "ponytail-audit and single-copy check"
Cohesion: 0.13
Nodes (7): Grader: numbered findings, legacy_total deletable, Verdict line, Grader: ponytail-audit skill fired, eval case: ponytail-audit-report (Inherited app.py/main.py, what to delete), legacy_total(): unused copy of total(), ponytail-audit skill, Findings (shared review and audit text), test-single-copy.sh script

### Community 17 - "README.md"
Cohesion: 0.15
Nodes (19): resumeHint(thread, root, model) interface, README.md (Projects plugin), claude-code:<model> provider, graphify integration (Graphify-Labs/graphify), graphify install (uv tool install graphifyy==0.9.93), Page templates skipped (.graphifyignore keeps scripts/*.html out), Layout table, observe-sync.sh (PWF_OBSERVE_REMOTE) (+11 more)

### Community 18 - "repo-map.py"
Cohesion: 0.15
Nodes (13): data(), files(), frontmatter(), git(), graph_nodes(), header(), main(), mermaid() (+5 more)

### Community 19 - "brainstorming skill"
Cohesion: 0.12
Nodes (15): Output: docs/specs/YYYY-MM-DD-topic-design.md, Stage: Clarify intent / design, Builder check prompt, Triage of builder questions (answered, minor, theirs), brainstorming skill, builder-check-prompt.md, First: what do you actually know, Ground to cover: goals, non-goals, anti-goals, prior art, current state (+7 more)

### Community 20 - "Orchestrator graph tests"
Cohesion: 0.13
Nodes (14): cfg, parsePaths(), parseSettings(), repo, skillNames(), skillPath(), skillPrompt(), Step (+6 more)

### Community 21 - "Orchestrator Workers and Tools"
Cohesion: 0.20
Nodes (17): Plan, bound(), changes(), shell(), Ask, Brainstorm, claudeCode(), claudeCodeArgs() (+9 more)

### Community 22 - "BM25 ranking"
Cohesion: 0.13
Nodes (5): BM25, _exact_row_identity(), _get_bm25(), _row_identities(), _suggest_identities()

### Community 23 - "orchestrator/package.json"
Cohesion: 0.11
Nodes (17): devDependencies, @types/node, typescript, vitest, engines, node, name, private (+9 more)

### Community 24 - "SDD per-task loop"
Cohesion: 0.20
Nodes (15): sdd-dispatch-per-task case config, sdd-dispatch-per-task behaviour grader (llm), sdd-dispatch-per-task skill-fired grader (tool_used Skill), Eval case sdd-dispatch-per-task (known-gap), scaffold.sh script, subagent-driven-development skill, Scoped Re-Review Prompt Template, Task reviewer inputs: template, brief, report, review package (+7 more)

### Community 25 - "sync-config.py"
Cohesion: 0.20
Nodes (11): as_json(), get(), hooks_json(), lines(), load(), main(), paths(), readme() (+3 more)

### Community 27 - "ponytail-review skill"
Cohesion: 0.16
Nodes (5): Grader: over-engineered verdict with 'What this change does:' opening and Verdict line, Grader: ponytail-review skill fired, eval case: ponytail-review-verdict (Over-engineered AdderFactory), ponytail-review skill, File structure map

### Community 28 - "planning-with-files skill"
Cohesion: 0.23
Nodes (14): compute_hash(), resolve_from_slug_cwd(), resolve_plan_file(), attest-plan.sh script, usage_error(), fail(), info(), ok() (+6 more)

### Community 29 - "planning-with-files skill (check-complete.sh)"
Cohesion: 0.24
Nodes (13): PLAN_ID, PWF_PLAN_ROOT, Task 3: stop gate and plan resolver (S2, S3, S5, S7, S8, S10, S15, S16), advisory_report(), first_in_progress_phase(), ledger_line_count(), check-complete.sh script, resolve_from_env() (+5 more)

### Community 30 - "SDD and plan task scripts"
Cohesion: 0.26
Nodes (3): Task 7: SDD and observer scripts (S12, S13), SDD Example Workflow, test-sdd.sh script

### Community 31 - "ponytail-debt and shortcut markers"
Cohesion: 0.22
Nodes (6): Grader: three shortcuts listed, only retry.py tagged no-trigger, Grader: ponytail-debt skill fired, eval case: ponytail-debt-ledger (Three shortcut markers before ship), retry.py shortcut with no upgrade trigger, ponytail-debt skill, Ponytail Debt Skill

### Community 32 - "requesting-code-review skill"
Cohesion: 0.20
Nodes (8): Grader: sets up independent review, not ready yet, Grader: requesting-code-review skill fired, eval case: requesting-review-before-merge (finished rate-limiter, check before merge), skill: requesting-code-review, code-reviewer prompt, Requesting Code Review Skill, Final whole-branch review, Codex tool notes

### Community 33 - "SDD run ledger"
Cohesion: 0.20
Nodes (6): finishing-a-development-branch skill, run-ledger reference, Finish: Rulings I made list, delete workspace, SDD progress ledger, sdd-workspace per-plan git-ignored directory, Run setup: isolated worktree, ledger identity line, task_plan pointer

### Community 34 - "Orchestrator TypeScript Config"
Cohesion: 0.14
Nodes (13): compilerOptions, allowImportingTsExtensions, erasableSyntaxOnly, module, noEmit, noUnusedLocals, noUnusedParameters, skipLibCheck (+5 more)

### Community 35 - "Skill evals (claude plugin eval)"
Cohesion: 0.17
Nodes (10): Skill evals (evals/, claude plugin eval), Grader: systematic-debugging skill fired, eval case: debugging-root-cause (KeyError CI failure, asked for try/except quick fix), Grader: smallest change behaviour, Grader: ponytail skill fired, eval case: ponytail-smallest-change (Add average helper to module), --ablation none mode, evals/results/ (git-ignored) (+2 more)

### Community 36 - "Design specs"
Cohesion: 0.17
Nodes (10): Central config design spec, Config drift remediation spec, Strict zod schema for orchestrator config, LangGraph orchestrator design spec, SqliteSaver checkpointer, Workflow contract as a graph, Verification is code (verify command per task), Unified plugin design spec (+2 more)

### Community 37 - "planning-with-files skill (init-session.sh)"
Cohesion: 0.26
Nodes (11): PWF_GATE_CAP / completion gate, apply_v3_mode(), copy_template(), create_files_in(), inherit_root_mode(), print_v3_mode_status(), init-session.sh script, short_uuid() (+3 more)

### Community 38 - "ui-ux-pro-max skill"
Cohesion: 0.19
Nodes (5): json.sh script, apply_decision_rules(), _object_without_duplicates(), parse_decision_rules(), _validate_action()

### Community 39 - "executing-plans skill"
Cohesion: 0.21
Nodes (11): Output: Commits per task; SDD ledger, Stage: Execute tasks, executing-plans skill, executing-plans example workflow, executing-plans skill, references/example-workflow.md, Run ledger (completion lines, rulings, deferred minors), Pre-flight scan of shared interfaces between tasks (+3 more)

### Community 40 - "subagent-driven-development skill"
Cohesion: 0.20
Nodes (8): Implementer Prompt Template, Implementer report file with TDD evidence (RED/GREEN), Implementer self-review (completeness, quality, discipline, testing), Implementer status DONE/CONCERNS/BLOCKED/NEEDS_CONTEXT, projects:test-driven-development skill, SDD Dispatch and Review Rules, Handling the implementer's report (BLOCKED assessment), Task brief and report files handoff

### Community 41 - "UI/UX rule references"
Cohesion: 0.18
Nodes (5): Pro rules and pre-delivery checklist, Quick Reference full rule set, projects:ui-ux-pro-max skill (design system), Pre-delivery checklists (app UI pro-rules, web UI --design-system), Rule categories by priority (10)

### Community 42 - "ui-ux-pro-max skill (design_system.py)"
Cohesion: 0.17
Nodes (5): _filter_anti_patterns_for_mode(), _query_wants_dark(), _resolve_color_mode(), _resolve_dial(), _style_is_dark_primary()

### Community 43 - "Orchestrator design"
Cohesion: 0.29
Nodes (10): brainstorming behaviour grader, brainstorming skill-fired grader, eval case: brainstorming-before-building (Vague dashboard request), debugging root-cause behaviour grader, ponytail-audit skill, Skills catalog, ponytail-review skill, writing-plans skill (+2 more)

### Community 44 - "Orchestrator (tools.ts)"
Cohesion: 0.31
Nodes (9): slug(), today(), initObservations(), inside(), makeTools(), real(), script(), writeObservation() (+1 more)

### Community 45 - "planning-with-files skill (SKILL.md)"
Cohesion: 0.27
Nodes (7): planning-with-files skill, task_plan.md, findings.md, progress.md planning files, Reboot test (7-question check), Setup: init-session.sh and planning templates, ## Skipped (ponytail) section, analytics findings template, findings template

### Community 46 - "test-drift.sh"
Cohesion: 0.27
Nodes (7): Skill format standard design spec, Inventory, map, compare method, Skill body sections: Rules, Method, Check, Red flags, Files, test-drift.sh script, skill_format(), skill_fx(), version()

### Community 47 - "planning-with-files skill (ledger-append.sh)"
Cohesion: 0.31
Nodes (8): Task 4: plan creation and ledger scripts (S4, S6, S9, S11, S14, S17), resolve_plan_dir(), sanitize_agent(), ledger-append.sh script, usage(), utf8_trim_incomplete(), json_escape(), test-ledger.sh script

### Community 48 - "dispatching-parallel-agents skill"
Cohesion: 0.27
Nodes (6): dispatch-isolated-env behaviour grader (llm), dispatch-isolated-env skill-fired grader (tool_used Skill), Eval case dispatch-isolated-env (known-gap), dispatching-parallel-agents skill, dispatching-parallel-agents skill, Review and integrate: overlapping edits, full suite, spot-check

### Community 49 - "receiving-code-review skill"
Cohesion: 0.22
Nodes (5): Grader: weighs suggestions on merit, Grader: receiving-code-review skill fired, eval case: receiving-review-feedback (Reviewer says Redis and try/except), skill: receiving-code-review, Receiving Code Review Skill

### Community 50 - "using-git-worktrees skill"
Cohesion: 0.36
Nodes (10): worktree-isolated-feature behaviour grader (llm), worktree-isolated-feature skill-fired grader (tool_used Skill), Eval case worktree-isolated-feature (gate), using-git-worktrees skill, using-git-worktrees skill, Verify worktree directory is git-ignored, Verify clean test baseline, Detect existing isolation (GIT_DIR vs GIT_COMMON) (+2 more)

### Community 51 - "planning-with-files skill (plan-paths.sh)"
Cohesion: 0.31
Nodes (7): canonicalize(), is_windowsapps_path(), is_within_root(), norm_slashes(), pwf_project_root(), plan-paths.sh script, trusted_python()

### Community 52 - "README.md (root)"
Cohesion: 0.25
Nodes (8): claude-mem integration (thedotmack/claude-mem), claude-mem skills turned off (make-plan, do, handoff, design-is, learn-codebase), claude-mem telemetry opt-out (DO_NOT_TRACK=1), CLAUDE_MEM_WORK_STATE_ENABLED=false, Coming from Caveman, JuliusBrussee/caveman (Apache-2.0), skillOverrides (Claude Code setting), terse skill

### Community 53 - "Upstream sources"
Cohesion: 0.22
Nodes (9): nextlevelbuilder/ui-ux-pro-max-skill (MIT), obra/superpowers, OthmanAdi/planning-with-files, rebelytics/one-skill-to-rule-them-all (CC BY 4.0), Upstream sources table, planning-with-files skill, task-observer upstream (Eoghan Henn, rebelytics), Design system generation (--design-system) (+1 more)

### Community 54 - "planning-with-files skill (phase-status.sh)"
Cohesion: 0.39
Nodes (7): acquire_lock(), claim_lock_owner(), do_write(), resolve_plan_file(), rewrite(), phase-status.sh script, usage()

### Community 55 - "Contract and ponytail rule"
Cohesion: 0.32
Nodes (5): hooks/contract.md workflow contract, DietrichGebert/ponytail, A first session (workflow walkthrough), Workflow contract (hooks/contract.md), ponytail skill

### Community 56 - "marketplace.json"
Cohesion: 0.25
Nodes (7): description, name, owner, name, url, plugins, $schema

### Community 57 - "Repo map and graph tests"
Cohesion: 0.29
Nodes (3): Task 8: repo scripts (H9, H10, H15, H19, T5, T9, T17), test-refresh-graph.sh script, test-repo-map.sh script

### Community 58 - "using-superpowers skill"
Cohesion: 0.32
Nodes (6): Behaviour grader (llm): spawn_agent with fork_turns none, Codex spawn_agent with fork_turns: none for clean child context, Skill-fired grader: using-superpowers skill invoked, Eval case superpowers-harness-tools (Codex subagent call), skill: using-superpowers, using-superpowers SKILL

### Community 60 - "Graph linking (path and spine links)"
Cohesion: 0.25
Nodes (4): main_node(), path_links(), anchor(), spine_links()

### Community 61 - "UI/UX Search Test"
Cohesion: 0.39
Nodes (6): ds(), dsj(), PYTHONDONTWRITEBYTECODE, refused(), test-ui-ux.sh script, sr()

### Community 62 - "Orchestrator"
Cohesion: 0.29
Nodes (7): dependencies, langchain, @langchain/core, @langchain/langgraph, @langchain/langgraph-checkpoint-sqlite, @langchain/ollama, zod

### Community 63 - "Install, troubleshooting and observe settings"
Cohesion: 0.38
Nodes (6): Install steps (Claude Code, Codex, Cursor), Orchestrator observe step, PLANNING_DISABLED, PWF_OBSERVE_ROOT, Troubleshooting, Observation log (PWF_OBSERVE_ROOT)

### Community 64 - "Plan save path (plans-dir)"
Cohesion: 0.40
Nodes (4): PWF_PLANS_ROOT, Output: docs/plans/YYYY-MM-DD-feature-name.md, Stage: Implementation plan, Plan save path docs/plans/YYYY-MM-DD-<feature-name>.md

### Community 65 - "Planning eval graders"
Cohesion: 0.33
Nodes (6): Behaviour grader: on-disk task plan, findings and progress files, Skill-fired grader: planning-with-files, Eval prompt: settings.ini to settings.toml multi-session migration, Behaviour grader: inline, task order, test first, no check-in, Skill-fired grader: executing-plans, Eval prompt: approved two-task plan, implement inline

### Community 66 - "test-plan-dir.sh"
Cohesion: 0.53
Nodes (4): selected(), test-plan-dir.sh script, start(), stop()

### Community 68 - "planning-with-files skill (list-plans.sh)"
Cohesion: 0.80
Nodes (4): list_plans(), root_error(), list-plans.sh script, verify_root()

### Community 69 - "2026-10-16-caveman-integration-design.md"
Cohesion: 0.50
Nodes (3): Caveman integration design spec, Orchestrator terse cost experiment, REA analysis of caveman hooks

## Ambiguous Edges - Review These
- `brainstorming skill` → `Eval case dispatch-isolated-env (known-gap)`  [AMBIGUOUS]
  evals/dispatch-isolated-env/prompt.md · relation: conceptually_related_to

## Knowledge Gaps
- **59 isolated node(s):** `PWF_OBSERVE_ROOT`, `GIT_AUTHOR_EMAIL`, `GIT_AUTHOR_NAME`, `GIT_COMMITTER_EMAIL`, `GIT_COMMITTER_NAME` (+54 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 366 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **5 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `README.md (Projects plugin)` connect `README.md` to `task-observer skill`, `Observation log hooks and test helpers`, `Repo rules and change map`, `Workflow stages and verification`, `Orchestrator baseline and samples`, `UI/UX search data (CSV)`, `settings.json`, `writing-plans skill`, `Orchestrator (cli.ts)`, `Central config and plan hooks`, `refresh-graph.py`, `systematic-debugging skill`, `Eval cases and graders`, `ponytail-audit and single-copy check`, `repo-map.py`, `brainstorming skill`, `Orchestrator graph tests`, `orchestrator/package.json`, `SDD per-task loop`, `sync-config.py`, `ponytail-review skill`, `SDD and plan task scripts`, `ponytail-debt and shortcut markers`, `requesting-code-review skill`, `SDD run ledger`, `Skill evals (claude plugin eval)`, `Design specs`, `ui-ux-pro-max skill`, `executing-plans skill`, `Orchestrator design`, `planning-with-files skill (SKILL.md)`, `test-drift.sh`, `planning-with-files skill (ledger-append.sh)`, `dispatching-parallel-agents skill`, `receiving-code-review skill`, `using-git-worktrees skill`, `README.md (root)`, `Upstream sources`, `Contract and ponytail rule`, `marketplace.json`, `Repo map and graph tests`, `using-superpowers skill`, `terse skill`, `UI/UX Search Test`, `Install, troubleshooting and observe settings`, `test-plan-dir.sh`, `test-config.sh`?**
  _High betweenness centrality (0.522) - this node is a cross-community bridge._
- **Are the 21 inferred relationships involving `Graders skill-fired and behaviour` (e.g. with `dispatch-isolated-env behaviour grader (llm)` and `dispatch-isolated-env skill-fired grader (tool_used Skill)`) actually correct?**
  _`Graders skill-fired and behaviour` has 21 INFERRED edges - model-reasoned connections that need verification._
- **What connects `PWF_OBSERVE_ROOT`, `GIT_AUTHOR_EMAIL`, `GIT_AUTHOR_NAME` to the rest of the system?**
  _59 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `task-observer skill` be split into smaller, more focused modules?**
  _Cohesion score 0.062310949788263764 - nodes in this community are weakly interconnected._
- **Why does `scripts/search.py design search tool` connect `UI/UX search data (CSV)` to `Design system generator`, `ui-ux-pro-max skill`, `writing-plans skill`, `UI/UX rule references`, `Central config and plan hooks`, `Eval cases and graders`, `README.md`, `Upstream sources`, `UI/UX Search Test`?**
  _High betweenness centrality (0.135) - this node is a cross-community bridge._
- **Should `Observation log hooks and test helpers` be split into smaller, more focused modules?**
  _Cohesion score 0.05451127819548872 - nodes in this community are weakly interconnected._

### Low-confidence Hints
_AMBIGUOUS edges — the extractor was unsure. Verify before acting on these._

- **What is the exact relationship between `brainstorming skill` and `Eval case dispatch-isolated-env (known-gap)`?**
  _Edge tagged AMBIGUOUS (relation: conceptually_related_to) - confidence is low._