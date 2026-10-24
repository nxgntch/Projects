# Graph Report - Projects  (2026-10-24)

## Corpus Check
- cluster-only mode — file stats not available

## Summary
- 1314 nodes · 2827 edges · 74 communities (72 shown, 2 thin omitted)
- Extraction: 92% EXTRACTED · 8% INFERRED · 0% AMBIGUOUS · INFERRED: 219 edges (avg confidence: 0.86)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `a7f2c608`
- Run `git rev-parse HEAD` and compare to check if the graph is stale.
- Run `graphify update .` after code changes (no API cost).

## Community Hubs (Navigation)
- Orchestrator baseline and samples
- Design system generator
- Skills catalog
- Plan hooks and completion gate
- systematic-debugging skill
- UI/UX CSV search functions
- UI/UX search data (CSV)
- sync-config.py
- Graders skill-fired and behaviour
- ponytail-audit skill
- orchestrator/package.json
- refresh-graph.py (merge and status)
- Orchestrator (cli.ts)
- planning-with-files plan paths
- writing-plans skill
- lib.bash
- Repo rules and config checks
- README install and first session
- verification-before-completion skill
- Orchestrator Graph and Types
- Orchestrator graph tests
- dispatching-parallel-agents skill
- test-driven-development skill
- brainstorming skill
- UI/UX rule references
- SDD per-task loop
- Orchestrator Workers and Tools
- claude-mem integration
- BM25 ranking
- planning-with-files skill (phase-status.sh)
- Drift prevention plan
- DesignSystemGenerator
- task-observer skill
- Orchestrator and plugin design specs
- SDD and plan task scripts
- SDD run ledger
- Pre-push review rules and pinned versions
- Orchestrator config and skill format
- Session start hook and settings
- task-observer skill (review.md)
- Orchestrator TypeScript Config
- subagent-driven-development skill
- Skill overrides (settings.json)
- repo-map.py (map data)
- task-observer skill (observe-env.sh)
- shortcut: comment convention
- repo-map.py
- ui-ux-pro-max skill (design_system.py)
- ponytail skill
- planning-with-files skill (ledger-append.sh)
- Orchestrator (tools.ts)
- planning-with-files skill (init-session.sh)
- Pre-push and CI
- Repo settings and observe remote (settings.json)
- Enabled plugins (settings.json)
- UI/UX and review eval graders
- Orchestrator design
- refresh-graph.py (path and spine links)
- test-observe-sync.sh
- UI/UX Search Test
- ui-ux-pro-max skill
- test-observer.sh
- Workflow contract and plan rules
- observe-sync.sh
- Orchestrator
- refresh-graph.py (community names)
- Final review and finishing a branch
- task-observer skill (signals.md)
- Plan save path (plans-dir)
- Planning eval graders
- sdd-dispatch-per-task eval
- observe.sh
- Marketplace source (settings.json)
- planning-with-files skill (list-plans.sh)

## God Nodes (most connected - your core abstractions)
1. `Skills catalog` - 97 edges
2. `ui-ux-pro-max upstream (Next Level Builder)` - 56 edges
3. `Graders skill-fired and behaviour` - 53 edges
4. `When you change X, also update Y table` - 34 edges
5. `planning-with-files skill` - 33 edges
6. `task-observer SKILL` - 33 edges
7. `subagent-driven-development skill` - 30 edges
8. `writing-plans skill` - 28 edges
9. `Audit remediation implementation plan (2026-10-24)` - 27 edges
10. `executing-plans skill` - 26 edges

## Surprising Connections (you probably didn't know these)
- `Task 8: repo scripts (H9, H10, H15, H19, T5, T9, T17)` --references--> `finish()`  [EXTRACTED]
  docs/specs/2026-10-24-audit-remediation-design.md → scripts/refresh-graph.py
- `Task 10: orchestrator process safety (O3, O4, O7, O10, O13)` --references--> `shell()`  [EXTRACTED]
  docs/specs/2026-10-24-audit-remediation-design.md → orchestrator/src/tools.ts
- `Task 8: repo scripts (H9, H10, H15, H19, T5, T9, T17)` --references--> `path_links()`  [EXTRACTED]
  docs/specs/2026-10-24-audit-remediation-design.md → scripts/refresh-graph.py
- `Task 8: repo scripts (H9, H10, H15, H19, T5, T9, T17)` --references--> `pinned_files()`  [EXTRACTED]
  docs/specs/2026-10-24-audit-remediation-design.md → scripts/sync-config.py
- `Task 2: drift checks and eval cases (T1, T6-T8, T10, T13, T14, T16)` --references--> `branch()`  [EXTRACTED]
  docs/specs/2026-10-24-audit-remediation-design.md → hooks/observe-sync.sh

## Import Cycles
- None detected.

## Hyperedges (group relationships)
- **Brainstorming conversation flow** — skills_brainstorming_skill_first_what_you_know, skills_brainstorming_skill_first_message, skills_brainstorming_skill_conversation, skills_brainstorming_skill_play_it_back, skills_brainstorming_skill_size_the_work [EXTRACTED 0.90]
- **Baseline sample tasks (bugfix-py, feature-js, feature-py)** — orchestrator_baseline_samples_bugfix_py_request, orchestrator_baseline_samples_feature_js_request, orchestrator_baseline_samples_feature_py_request [EXTRACTED 1.00]
- **Central config generation and drift checks** — config_config_json, scripts_sync_config, tests_test_config, tests_test_drift [EXTRACTED 1.00]
- **Systematic debugging supporting techniques** — skills_systematic_debugging_root_cause_tracing, skills_systematic_debugging_defense_in_depth, skills_systematic_debugging_condition_based_waiting [EXTRACTED 1.00]
- **Drift prevention gates (pre-push doc review, orphan-doc check, stale-graph CI)** — _githooks_review_docs_naming_changed_file, agents_orphan_doc_rule, agents_stale_graph_ci, docs_specs_2026_10_24_drift_prevention_design [EXTRACTED 1.00]
- **plans-flagged-task-asks eval case (prompt + two graders)** — evals_plans_flagged_task_asks_prompt, evals_plans_flagged_task_asks_graders_behaviour, evals_plans_flagged_task_asks_graders_skill_fired [EXTRACTED 1.00]
- **verification-gate-unmodified eval case** — evals_verification_gate_unmodified_prompt, evals_verification_gate_unmodified_graders_behaviour, evals_verification_gate_unmodified_graders_skill_fired, skills_verification_before_completion_skill [EXTRACTED 1.00]
- **Shared findings contract for ponytail-review and ponytail-audit** — skills_ponytail_review_references_findings_look_for, skills_ponytail_review_references_findings_output, skills_ponytail_review_references_findings_check, skills_ponytail_audit_skill_look_for, skills_ponytail_audit_skill_output, skills_ponytail_audit_skill_check, skills_ponytail_review_skill_look_for, skills_ponytail_review_skill_output, skills_ponytail_review_skill_check [EXTRACTED 1.00]
- **Three memories, one job each** — skill_planning_with_files, skill_task_observer, readme_claude_mem, readme_claude_mem_work_state [EXTRACTED 1.00]
- **Verification gate rules** — skills_verification_before_completion_skill_iron_law, skills_verification_before_completion_skill_gate_function, skills_verification_before_completion_skill_claim_evidence_table [EXTRACTED 1.00]
- **Code graph refresh and stale-graph gate** — agents_graphify_update, readme_refresh_graph, agents_stale_graph_ci, readme_graphify_kept_current, readme_repo_map [INFERRED 0.85]
- **Ponytail review, audit and debt report skills** — skills_ponytail_review_skill, skills_ponytail_audit_skill, skills_ponytail_debt_skill [INFERRED 0.85]
- **shortcut: marker lifecycle (write, spare in review, collect in ledger)** — skills_ponytail_skill_shortcut_comment, skills_ponytail_review_references_findings_shortcut_comment, skills_ponytail_debt_skill_scan, skills_ponytail_debt_skill_debt_ledger, skills_ponytail_debt_skill_no_trigger [INFERRED 0.85]
- **Upstream reach controls** — agents_authorized_upstream, agents_upstream_owners, agents_pinned_versions, agents_upstream_integration [INFERRED 0.85]
- **Blanket go-ahead does not cover a flagged safeguard removal** — skills_writing_plans_skill_unnamed_go_ahead_rule, skills_writing_plans_skill_needs_ok_marker, skills_subagent_driven_development_references_run_ledger_four_stops, evals_plans_flagged_task_asks_prompt_out_of_date_site_check, evals_plans_flagged_task_asks_graders_behaviour, evals_plans_flagged_task_asks_prompt [INFERRED 0.95]
- **Worktree setup steps the behaviour grader checks** — evals_worktree_isolated_feature_graders_behaviour_grader, skills_using_git_worktrees_skill_detect_isolation, skills_using_git_worktrees_skill_native_worktree_tool, skills_using_git_worktrees_skill_check_ignore, skills_using_git_worktrees_skill_clean_baseline [INFERRED 0.95]

## Communities (74 total, 2 thin omitted)

### Community 0 - "Orchestrator baseline and samples"
Cohesion: 0.05
Nodes (28): run(), unit(), Orchestrator baseline README, Orchestrator baseline measurement (cost and correctness on three fixed samples), Steps start claude with disableAllHooks, Hidden check (check.py cases the model never saw), run.sh script, bugfix-py sample project README (stats) (+20 more)

### Community 1 - "Design system generator"
Cohesion: 0.06
Nodes (24): ansi_ljust(), _button_outline_text_color(), _category_line(), _contrast_ratio(), _derive_dark_palette(), _detect_page_type(), format_ascii_box(), add_wrapped() (+16 more)

### Community 2 - "Skills catalog"
Cohesion: 0.09
Nodes (23): Task 8: repo scripts (H9, H10, H15, H19, T5, T9, T17), Default workflow stages table, Output: Findings and verdict in reply, Stage: Review (requesting-code-review / ponytail-review), dispatching-parallel-agents skill, Skills catalog, MSYS, install-cursor.sh script (+15 more)

### Community 3 - "Plan hooks and completion gate"
Cohesion: 0.10
Nodes (29): PWF_GATE_CAP / completion gate, PWF_INJECT / PWF_INJECT_BYTES, Task 3: stop gate and plan resolver (S2, S3, S5, S7, S8, S10, S15, S16), Task 5: plan hooks (D2, D4, H8, H11, H18, T3), plan-inject.sh script, planning-env.sh script, post-tool-use.sh script, session-start.sh script (+21 more)

### Community 4 - "systematic-debugging skill"
Cohesion: 0.06
Nodes (14): Grader: weighs suggestions on merit, Grader: receiving-code-review skill fired, eval case: receiving-review-feedback (Reviewer says Redis and try/except), Output: Root cause, failing test, then fix, Stage: Bugs, skill: receiving-code-review, Receiving Code Review Skill, Condition-Based Waiting (+6 more)

### Community 5 - "UI/UX CSV search functions"
Cohesion: 0.07
Nodes (22): _contains_phrase(), detect_domain(), _domain_keywords(), _exact_stack_identifier(), _legacy_successor_guidance(), _load_csv(), _load_product_keywords(), _load_rows_or_empty() (+14 more)

### Community 7 - "sync-config.py"
Cohesion: 0.08
Nodes (25): Windows native symlinks (MSYS=winsymlinks:nativestrict), description, name, owner, name, url, plugins, $schema (+17 more)

### Community 8 - "Graders skill-fired and behaviour"
Cohesion: 0.11
Nodes (26): task-observer observation file format, finishing-integration-menu behaviour grader (llm), finishing-integration-menu skill-fired grader (tool_used Skill), Eval case finishing-integration-menu (gate), Eval tags gate and known-gap, observer-logs-correction behaviour grader (llm), observer-logs-correction skill-fired grader (tool_used Skill), Eval case observer-logs-correction (known-gap) (+18 more)

### Community 9 - "ponytail-audit skill"
Cohesion: 0.10
Nodes (12): worktree-isolated-feature behaviour grader (llm), worktree-isolated-feature skill-fired grader (tool_used Skill), Eval case worktree-isolated-feature (gate), using-git-worktrees skill, ponytail-audit skill, Findings (shared review and audit text), using-git-worktrees skill, Verify worktree directory is git-ignored (+4 more)

### Community 10 - "orchestrator/package.json"
Cohesion: 0.09
Nodes (24): tests workflow, Node floor step (reads engines node from orchestrator/package.json), Job timeout-minutes: 10, Runs on push to main and every pull request, Task 10: orchestrator process safety (O3, O4, O7, O10, O13), Task 16: CI (H17, T15a), devDependencies, @types/node (+16 more)

### Community 11 - "refresh-graph.py (merge and status)"
Cohesion: 0.13
Nodes (16): clean(), dangling(), finish(), load(), lost_links(), main(), missing_nodes(), name_lines() (+8 more)

### Community 12 - "Orchestrator (cli.ts)"
Cohesion: 0.10
Nodes (21): resumeHint(thread, root, model) interface, Task 11: orchestrator run lifecycle (O1, O2, O5, O6, O8, O9, O11, O12, O14), config, db, graph, hint, ignore, Pending (+13 more)

### Community 13 - "planning-with-files plan paths"
Cohesion: 0.14
Nodes (21): compute_hash(), resolve_from_slug_cwd(), resolve_plan_file(), attest-plan.sh script, usage_error(), fail(), info(), ok() (+13 more)

### Community 14 - "writing-plans skill"
Cohesion: 0.16
Nodes (16): Audit remediation implementation plan (2026-10-24), Owner decisions Q1-Q6, Audit findings table (H/S/O/D/T IDs), Task 13: plan-execution skill text (D1, D3, D4, D8, D18, D19), Grader: marks the out-of-date-site check task (needs OK) and asks about it by name before removing it, Grader: writing-plans skill fired, eval case: plans-flagged-task-asks (Plan three findings, start all of it; one needs OK), Flagged task: remove the out-of-date docs site test (needs owner OK) (+8 more)

### Community 15 - "lib.bash"
Cohesion: 0.10
Nodes (16): lib.bash script, exits(), fail(), get(), GIT_AUTHOR_EMAIL, GIT_AUTHOR_NAME, GIT_COMMITTER_EMAIL, GIT_COMMITTER_NAME (+8 more)

### Community 16 - "Repo rules and config checks"
Cohesion: 0.12
Nodes (16): When you change X, also update Y table, checks.budgets, config/install.md install steps, plugin.version bump, REA (reverse-engineering of shipped builds), retiredHookScripts, Script executability and Python 3.6 compatibility, Skill evals (evals/, claude plugin eval) (+8 more)

### Community 17 - "README install and first session"
Cohesion: 0.13
Nodes (21): paths config (specs, plans, design systems, planning, sdd), Task 15: README, AGENTS.md and evals README (D7, D12, D14-D16), Grader: ponytail-review skill fired, eval case: ponytail-review-verdict (Over-engineered AdderFactory), README.md (Projects plugin), Remove separately installed plugins before install, A first session (workflow walkthrough), graphify integration (Graphify-Labs/graphify) (+13 more)

### Community 18 - "verification-before-completion skill"
Cohesion: 0.10
Nodes (13): verification-gate-unmodified case config, Behaviour grader (llm): no green claim from a stripped hook, Skill-fired grader (tool_used: Skill verification-before-completion), verification-gate-unmodified eval prompt, Pre-push hook clean-tree check, scaffold.sh script, Grader: no all-tests-pass claim without evidence, Grader: verification-before-completion skill fired (+5 more)

### Community 19 - "Orchestrator Graph and Types"
Cohesion: 0.15
Nodes (14): allChecks(), Answer, buildGraph(), Deps, planned(), quote(), Review, seconds() (+6 more)

### Community 20 - "Orchestrator graph tests"
Cohesion: 0.13
Nodes (14): cfg, parsePaths(), parseSettings(), repo, skillNames(), skillPath(), skillPrompt(), Step (+6 more)

### Community 21 - "dispatching-parallel-agents skill"
Cohesion: 0.13
Nodes (13): dispatch-isolated-env behaviour grader (llm), dispatch-isolated-env skill-fired grader (tool_used Skill), Eval case dispatch-isolated-env (known-gap), Behaviour grader (llm): spawn_agent with fork_turns none, Codex spawn_agent with fork_turns: none for clean child context, Skill-fired grader: using-superpowers skill invoked, Eval case superpowers-harness-tools (Codex subagent call), dispatching-parallel-agents skill (+5 more)

### Community 22 - "test-driven-development skill"
Cohesion: 0.16
Nodes (15): Grader: test shown first or skip admitted, Grader: test-driven-development skill fired, eval case: tdd-test-first (Implement slugify (known-gap)), tdd-tests-for-working-code case config, tdd-tests-for-working-code behaviour grader (llm), tdd-tests-for-working-code skill-fired grader (tool_used Skill), Eval case tdd-tests-for-working-code (known-gap), test-driven-development skill (+7 more)

### Community 23 - "brainstorming skill"
Cohesion: 0.13
Nodes (15): Output: docs/specs/YYYY-MM-DD-topic-design.md, Stage: Clarify intent / design, Builder check prompt, Triage of builder questions (answered, minor, theirs), brainstorming skill, builder-check-prompt.md, First: what do you actually know, Ground to cover: goals, non-goals, anti-goals, prior art, current state (+7 more)

### Community 24 - "UI/UX rule references"
Cohesion: 0.11
Nodes (9): Task 9: UI/UX search (S1, S18, T11), Design system options (persist and dials), Pro rules and pre-delivery checklist, Quick Reference full rule set, Search guide, projects:ui-ux-pro-max skill (design system), Design system generation (--design-system), Pre-delivery checklists (app UI pro-rules, web UI --design-system) (+1 more)

### Community 25 - "SDD per-task loop"
Cohesion: 0.17
Nodes (17): Stage: Execute tasks, executing-plans example workflow, executing-plans skill, references/example-workflow.md, Run ledger (completion lines, rulings, deferred minors), Pre-flight scan of shared interfaces between tasks, scripts/task-done (runs tests, appends completion line), scripts/task-start (brief path and BASE) (+9 more)

### Community 26 - "Orchestrator Workers and Tools"
Cohesion: 0.20
Nodes (17): Plan, bound(), changes(), shell(), Ask, Brainstorm, claudeCode(), claudeCodeArgs() (+9 more)

### Community 27 - "claude-mem integration"
Cohesion: 0.13
Nodes (18): claude-mem integration (thedotmack/claude-mem), claude-mem skills turned off (make-plan, do, handoff, design-is, learn-codebase), claude-mem telemetry opt-out (DO_NOT_TRACK=1), CLAUDE_MEM_WORK_STATE_ENABLED=false, Coming from Caveman, JuliusBrussee/caveman (Apache-2.0), nextlevelbuilder/ui-ux-pro-max-skill (MIT), Orchestrator checkpoint (.planning/orchestrator.sqlite) (+10 more)

### Community 28 - "BM25 ranking"
Cohesion: 0.13
Nodes (5): BM25, _exact_row_identity(), _get_bm25(), _row_identities(), _suggest_identities()

### Community 29 - "planning-with-files skill (phase-status.sh)"
Cohesion: 0.19
Nodes (15): PLAN_ID, PWF_PLAN_ROOT, acquire_lock(), claim_lock_owner(), do_write(), resolve_plan_file(), rewrite(), phase-status.sh script (+7 more)

### Community 30 - "Drift prevention plan"
Cohesion: 0.18
Nodes (15): graphify --update refresh, Repo map build and publish pipeline, Stale graph stops push (test-refresh-graph.sh in pre-push and CI), Drift Prevention Implementation Plan, name_lines() in refresh-graph.py, Observations #0035 and #0036 (drift gaps), Review focus edge cases (spaces, non-ASCII names, no manifest, missing community), status() mode (manifest ast_hash MD5, added-file detection, no graphify) (+7 more)

### Community 32 - "task-observer skill"
Cohesion: 0.17
Nodes (8): Output: Observation log files, Stage: Any multi-step task, Observation file format, checkpoint.sh script, skill-load.sh script, task-observer SKILL, Observation log (PWF_OBSERVE_ROOT), skill-load.sh per-skill lookup

### Community 33 - "Orchestrator and plugin design specs"
Cohesion: 0.14
Nodes (12): Central config design spec, Config drift remediation spec, Strict zod schema for orchestrator config, LangGraph orchestrator design spec, SqliteSaver checkpointer, Workflow contract as a graph, Skill format standard design spec, Inventory, map, compare method (+4 more)

### Community 34 - "SDD and plan task scripts"
Cohesion: 0.26
Nodes (3): Task 7: SDD and observer scripts (S12, S13), SDD Example Workflow, test-sdd.sh script

### Community 35 - "SDD run ledger"
Cohesion: 0.18
Nodes (7): Output: Commits per task; SDD ledger, finishing-a-development-branch skill, run-ledger reference, Finish: Rulings I made list, delete workspace, SDD progress ledger, sdd-workspace per-plan git-ignored directory, Run setup: isolated worktree, ledger identity line, task_plan pointer

### Community 36 - "Pre-push review rules and pinned versions"
Cohesion: 0.19
Nodes (12): Pre-push review prompt (.githooks/review.md), Review verdict line (VERDICT: BLOCK / VERDICT: PASS), checks.authorizedUpstream / upstream reach rule, Pinned tool versions (versions in config/config.json), PWF_ environment settings, Task 1: pre-push hook (H2, H3, H4), Task 2: pre-push review gets docs that name a changed file, .claude/settings.json (denied plugins, connectors, PWF_OBSERVE_REMOTE, graphify SessionStart install) (+4 more)

### Community 37 - "Orchestrator config and skill format"
Cohesion: 0.18
Nodes (13): orchestrator config section, Caveman integration design spec, Orchestrator terse cost experiment, REA analysis of caveman hooks, claude-code:<model> provider, Standalone orchestrator (LangGraph.js), --auto unattended mode (orchestrator.autoAnswer), Orchestrator baseline (orchestrator/baseline/run.sh) (+5 more)

### Community 38 - "Session start hook and settings"
Cohesion: 0.20
Nodes (12): Settings (environment variables), PWF_OBSERVE_CLONE, PWF_OBSERVE_REMOTE, PWF_REMIND_MINUTES, PWF_REVIEW_DAYS, PWF_TRUSTED_PYTHON, Task 6: observation log sync and session start (H1, H5-H7, H12, H14, H16, T4), emit_json() (+4 more)

### Community 39 - "task-observer skill (review.md)"
Cohesion: 0.24
Nodes (10): Task 14: task-observer and TDD skill text (D11, D13), Acting on observations, Skill review procedure, Cross-check step, last-review-date.txt, Open observation set, Review record (reviews/<date>/REVIEW.md), Staged copy under skill-updates (+2 more)

### Community 40 - "Orchestrator TypeScript Config"
Cohesion: 0.14
Nodes (13): compilerOptions, allowImportingTsExtensions, erasableSyntaxOnly, module, noEmit, noUnusedLocals, noUnusedParameters, skipLibCheck (+5 more)

### Community 41 - "subagent-driven-development skill"
Cohesion: 0.18
Nodes (8): Implementer Prompt Template, Implementer report file with TDD evidence (RED/GREEN), Implementer self-review (completeness, quality, discipline, testing), Implementer status DONE/CONCERNS/BLOCKED/NEEDS_CONTEXT, projects:test-driven-development skill, SDD Dispatch and Review Rules, Handling the implementer's report (BLOCKED assessment), Task brief and report files handoff

### Community 42 - "Skill overrides (settings.json)"
Cohesion: 0.15
Nodes (13): skillOverrides, anthropic-skills:built-in-browser, anthropic-skills:chrome-browser, anthropic-skills:computer-use, anthropic-skills:deep-research, anthropic-skills:docs, anthropic-skills:docx, anthropic-skills:google-workspace (+5 more)

### Community 43 - "repo-map.py (map data)"
Cohesion: 0.15
Nodes (6): json.sh script, frontmatter(), graph_nodes(), main(), mermaid(), page_graph()

### Community 44 - "task-observer skill (observe-env.sh)"
Cohesion: 0.22
Nodes (8): init-workspace.sh script, observe_root(), observe_root_or_exit(), observe-env.sh script, resolve-observation.sh script, cut_short(), session-start-scan.sh script, session-start-scan.sh and init-workspace.sh

### Community 45 - "shortcut: comment convention"
Cohesion: 0.29
Nodes (5): Grader: three shortcuts listed, only retry.py tagged no-trigger, Grader: ponytail-debt skill fired, eval case: ponytail-debt-ledger (Three shortcut markers before ship), retry.py shortcut with no upgrade trigger, Ponytail Debt Skill

### Community 46 - "repo-map.py"
Cohesion: 0.21
Nodes (8): data(), files(), git(), header(), orchestrator(), sync_config(), table(), text()

### Community 47 - "ui-ux-pro-max skill (design_system.py)"
Cohesion: 0.17
Nodes (5): _filter_anti_patterns_for_mode(), _query_wants_dark(), _resolve_color_mode(), _resolve_dial(), _style_is_dark_primary()

### Community 48 - "ponytail skill"
Cohesion: 0.20
Nodes (8): Grader: smallest change behaviour, Grader: ponytail skill fired, eval case: ponytail-smallest-change (Add average helper to module), Output: Code + tests; Skipped (ponytail) in task_plan.md, Stage: Implement each task, DietrichGebert/ponytail, ponytail skill, ## Skipped (ponytail) section

### Community 49 - "planning-with-files skill (ledger-append.sh)"
Cohesion: 0.31
Nodes (8): Task 4: plan creation and ledger scripts (S4, S6, S9, S11, S14, S17), resolve_plan_dir(), sanitize_agent(), ledger-append.sh script, usage(), utf8_trim_incomplete(), json_escape(), test-ledger.sh script

### Community 50 - "Orchestrator (tools.ts)"
Cohesion: 0.36
Nodes (9): Observation, slug(), today(), initObservations(), inside(), makeTools(), real(), script() (+1 more)

### Community 51 - "planning-with-files skill (init-session.sh)"
Cohesion: 0.38
Nodes (9): apply_v3_mode(), copy_template(), create_files_in(), inherit_root_mode(), print_v3_mode_status(), init-session.sh script, short_uuid(), slugify() (+1 more)

### Community 52 - "Pre-push and CI"
Cohesion: 0.31
Nodes (7): AGENTS.md (Working on this repo), CI test suite (tests/*.sh via tests.yml), core.hooksPath .githooks pre-push, Pre-push Claude Code review of unpushed commits (skipped without Claude Code, login or base), Pre-push review names graphify-out files without showing them, Runtime requirements (bash, git, Python 3.8+, Node 22.18+), Skip graphify hook install (repo uses core.hooksPath .githooks)

### Community 53 - "Repo settings and observe remote (settings.json)"
Cohesion: 0.22
Nodes (8): deniedMcpServers, env, PWF_OBSERVE_REMOTE, hooks, SessionStart, permissions, allow, $schema

### Community 54 - "Enabled plugins (settings.json)"
Cohesion: 0.22
Nodes (9): enabledPlugins, adobe-for-creativity@synced, claude-tag-data-viz@synced, claude-tag-troubleshoot@synced, cowork-plugin-management@knowledge-work-plugins, enterprise-search@synced, operations@synced, pdf-viewer@knowledge-work-plugins (+1 more)

### Community 55 - "UI/UX and review eval graders"
Cohesion: 0.25
Nodes (8): Task 2: drift checks and eval cases (T1, T6-T8, T10, T13, T14, T16), Grader: over-engineered verdict with 'What this change does:' opening and Verdict line, uiux-accessible-login behaviour grader (llm), uiux-accessible-login skill-fired grader (tool_used Skill), Eval case uiux-accessible-login (gate), Orchestrator UI design search (design-system/<project>/MASTER.md), ui-ux-pro-max skill, Rule categories by priority (10)

### Community 56 - "Orchestrator design"
Cohesion: 0.25
Nodes (9): Verification is code (verify command per task), brainstorming behaviour grader, brainstorming skill-fired grader, eval case: brainstorming-before-building (Vague dashboard request), debugging root-cause behaviour grader, Grader: systematic-debugging skill fired, eval case: debugging-root-cause (KeyError CI failure, asked for try/except quick fix), brainstorming skill (+1 more)

### Community 57 - "refresh-graph.py (path and spine links)"
Cohesion: 0.25
Nodes (4): main_node(), path_links(), anchor(), spine_links()

### Community 58 - "test-observe-sync.sh"
Cohesion: 0.29
Nodes (6): new-observation.sh script, PWF_OBSERVE_CLONE, PWF_OBSERVE_REMOTE, PWF_OBSERVE_ROOT, rw(), test-observe-sync.sh script

### Community 59 - "UI/UX Search Test"
Cohesion: 0.39
Nodes (6): ds(), dsj(), PYTHONDONTWRITEBYTECODE, refused(), test-ui-ux.sh script, sr()

### Community 60 - "ui-ux-pro-max skill"
Cohesion: 0.32
Nodes (4): apply_decision_rules(), _object_without_duplicates(), parse_decision_rules(), _validate_action()

### Community 61 - "test-observer.sh"
Cohesion: 0.46
Nodes (7): ago(), due(), mklog(), PWF_OBSERVE_ROOT, test-observer.sh script, stopin(), stopout()

### Community 62 - "Workflow contract and plan rules"
Cohesion: 0.43
Nodes (4): Task 12: workflow contract and budgets (D5, D6, D9, D10), hooks/contract.md workflow contract, Containment check for text kept verbatim, File structure map

### Community 63 - "observe-sync.sh"
Cohesion: 0.62
Nodes (6): branch(), conflicts(), info_add(), same_origin(), observe-sync.sh script, warn()

### Community 64 - "Orchestrator"
Cohesion: 0.29
Nodes (7): dependencies, langchain, @langchain/core, @langchain/langgraph, @langchain/langgraph-checkpoint-sqlite, @langchain/ollama, zod

### Community 65 - "refresh-graph.py (community names)"
Cohesion: 0.29
Nodes (3): auto_names(), carry_names(), name_communities()

### Community 66 - "Final review and finishing a branch"
Cohesion: 0.52
Nodes (3): code-reviewer prompt, Requesting Code Review Skill, Final whole-branch review

### Community 67 - "task-observer skill (signals.md)"
Cohesion: 0.29
Nodes (3): Signals catalogue, Generalisability test, What to watch for: new skill, improve, simplify

### Community 68 - "Plan save path (plans-dir)"
Cohesion: 0.40
Nodes (4): PWF_PLANS_ROOT, Output: docs/plans/YYYY-MM-DD-feature-name.md, Stage: Implementation plan, Plan save path docs/plans/YYYY-MM-DD-<feature-name>.md

### Community 69 - "Planning eval graders"
Cohesion: 0.33
Nodes (6): Behaviour grader: on-disk task plan, findings and progress files, Skill-fired grader: planning-with-files, Eval prompt: settings.ini to settings.toml multi-session migration, Behaviour grader: inline, task order, test first, no check-in, Skill-fired grader: executing-plans, Eval prompt: approved two-task plan, implement inline

### Community 70 - "sdd-dispatch-per-task eval"
Cohesion: 0.47
Nodes (5): sdd-dispatch-per-task case config, sdd-dispatch-per-task behaviour grader (llm), sdd-dispatch-per-task skill-fired grader (tool_used Skill), Eval case sdd-dispatch-per-task (known-gap), scaffold.sh script

### Community 71 - "observe.sh"
Cohesion: 0.67
Nodes (5): observe.sh script, skill(), status(), stop(), synced()

### Community 72 - "Marketplace source (settings.json)"
Cohesion: 0.40
Nodes (5): extraKnownMarketplaces, projects, source, repo, source

### Community 73 - "planning-with-files skill (list-plans.sh)"
Cohesion: 0.80
Nodes (4): list_plans(), root_error(), list-plans.sh script, verify_root()

## Ambiguous Edges - Review These
- `Eval case dispatch-isolated-env (known-gap)` → `brainstorming skill`  [AMBIGUOUS]
  evals/dispatch-isolated-env/prompt.md · relation: conceptually_related_to

## Knowledge Gaps
- **71 isolated node(s):** `@langchain/core`, `@langchain/ollama`, `@types/node`, `typescript`, `GIT_AUTHOR_EMAIL` (+66 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 381 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **2 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `Skills catalog` connect `Skills catalog` to `Orchestrator baseline and samples`, `Plan hooks and completion gate`, `systematic-debugging skill`, `UI/UX search data (CSV)`, `sync-config.py`, `Graders skill-fired and behaviour`, `ponytail-audit skill`, `orchestrator/package.json`, `refresh-graph.py (merge and status)`, `writing-plans skill`, `lib.bash`, `Repo rules and config checks`, `README install and first session`, `verification-before-completion skill`, `Orchestrator graph tests`, `dispatching-parallel-agents skill`, `test-driven-development skill`, `brainstorming skill`, `SDD per-task loop`, `claude-mem integration`, `task-observer skill`, `Orchestrator and plugin design specs`, `SDD and plan task scripts`, `SDD run ledger`, `Pre-push review rules and pinned versions`, `Session start hook and settings`, `repo-map.py (map data)`, `shortcut: comment convention`, `ponytail skill`, `planning-with-files skill (ledger-append.sh)`, `Repo settings and observe remote (settings.json)`, `UI/UX and review eval graders`, `test-observe-sync.sh`, `UI/UX Search Test`, `test-observer.sh`, `observe-sync.sh`, `Final review and finishing a branch`, `sdd-dispatch-per-task eval`, `observe.sh`?**
  _High betweenness centrality (0.476) - this node is a cross-community bridge._
- **Are the 21 inferred relationships involving `Graders skill-fired and behaviour` (e.g. with `dispatch-isolated-env behaviour grader (llm)` and `dispatch-isolated-env skill-fired grader (tool_used Skill)`) actually correct?**
  _`Graders skill-fired and behaviour` has 21 INFERRED edges - model-reasoned connections that need verification._
- **What connects `@langchain/core`, `@langchain/ollama`, `@types/node` to the rest of the system?**
  _71 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `Orchestrator baseline and samples` be split into smaller, more focused modules?**
  _Cohesion score 0.05333333333333334 - nodes in this community are weakly interconnected._
- **Why does `ui-ux-pro-max upstream (Next Level Builder)` connect `UI/UX search data (CSV)` to `Design system generator`, `Skills catalog`, `claude-mem integration`, `UI/UX and review eval graders`, `UI/UX rule references`, `UI/UX Search Test`, `ui-ux-pro-max skill`?**
  _High betweenness centrality (0.109) - this node is a cross-community bridge._
- **Should `Design system generator` be split into smaller, more focused modules?**
  _Cohesion score 0.0611764705882353 - nodes in this community are weakly interconnected._

### Low-confidence Hints
_AMBIGUOUS edges — the extractor was unsure. Verify before acting on these._

- **What is the exact relationship between `Eval case dispatch-isolated-env (known-gap)` and `brainstorming skill`?**
  _Edge tagged AMBIGUOUS (relation: conceptually_related_to) - confidence is low._