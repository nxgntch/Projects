# Graph Report - Projects  (2026-10-24)

## Corpus Check
- cluster-only mode — file stats not available

## Summary
- 1316 nodes · 2789 edges · 75 communities (73 shown, 2 thin omitted)
- Extraction: 93% EXTRACTED · 7% INFERRED · 0% AMBIGUOUS · INFERRED: 202 edges (avg confidence: 0.86)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `14806b58`
- Run `git rev-parse HEAD` and compare to check if the graph is stale.
- Run `graphify update .` after code changes (no API cost).

## Community Hubs (Navigation)
- refresh-graph.py
- Orchestrator baseline and samples
- Design system generator
- Central config and plan hooks
- UI/UX CSV search functions
- sync-config.py
- UI/UX search data (CSV)
- Upstream sources
- ponytail-audit and single-copy check
- Eval cases and graders
- systematic-debugging skill
- Orchestrator (cli.ts)
- Orchestrator Graph and Types
- Repo rules and config checks
- Pre-push hook and its tests
- writing-plans skill
- lib.bash
- orchestrator/package.json
- brainstorming skill
- Orchestrator graph tests
- repo-map.py
- subagent-driven-development skill
- verification-before-completion skill
- Orchestrator config and skill format
- BM25 ranking
- Orchestrator Workers and Tools
- settings.json
- UI/UX rule references
- task-observer skill
- DesignSystemGenerator
- Cursor installer and config test
- planning-with-files skill (check-complete.sh)
- task-observer skill (review.md)
- README integrations and plugin overview
- SDD and plan task scripts
- planning-with-files skill
- Graph refresh, status gate and repo map
- test-driven-development skill
- Pre-push review prompt
- test-drift.sh checks
- using-git-worktrees skill
- Orchestrator TypeScript Config
- Drift prevention plan
- settings.json (.claude)
- UI/UX Search Test
- ponytail-debt and shortcut markers
- SDD run ledger
- task-observer skill (observe-env.sh)
- planning-with-files skill (SKILL.md)
- planning-with-files skill (init-session.sh)
- ui-ux-pro-max skill (design_system.py)
- Settings (environment variables)
- executing-plans skill
- Final review and finishing a branch
- CI tests workflow
- Orchestrator (tools.ts)
- planning-with-files skill (plan-paths.sh)
- SDD per-task loop
- Enabled plugins (settings.json)
- Orchestrator design
- planning-with-files skill (phase-status.sh)
- Plan save path (plans-dir)
- test-observer.sh
- task-observer upstream and eval
- sdd-dispatch-per-task eval
- using-superpowers skill
- observe-sync.sh
- Orchestrator
- task-observer skill (file-format.md)
- Workflow contract and code graph rule
- Planning eval graders
- observe.sh
- test-observe-sync.sh
- Marketplace source (settings.json)
- planning-with-files skill (list-plans.sh)

## God Nodes (most connected - your core abstractions)
1. `test-driven-development skill` - 95 edges
2. `ui-ux-pro-max upstream (Next Level Builder)` - 56 edges
3. `Graders skill-fired and behaviour` - 53 edges
4. `task-observer SKILL` - 33 edges
5. `planning-with-files skill` - 33 edges
6. `When you change X, also update Y table` - 32 edges
7. `subagent-driven-development skill` - 30 edges
8. `writing-plans skill` - 28 edges
9. `Audit remediation implementation plan (2026-10-24)` - 27 edges
10. `Task Plan Template` - 26 edges

## Surprising Connections (you probably didn't know these)
- `Task 8: repo scripts (H9, H10, H15, H19, T5, T9, T17)` --references--> `finish()`  [EXTRACTED]
  docs/specs/2026-10-24-audit-remediation-design.md → scripts/refresh-graph.py
- `Task 8: repo scripts (H9, H10, H15, H19, T5, T9, T17)` --references--> `path_links()`  [EXTRACTED]
  docs/specs/2026-10-24-audit-remediation-design.md → scripts/refresh-graph.py
- `Task 10: orchestrator process safety (O3, O4, O7, O10, O13)` --references--> `shell()`  [EXTRACTED]
  docs/specs/2026-10-24-audit-remediation-design.md → orchestrator/src/tools.ts
- `Task 8: repo scripts (H9, H10, H15, H19, T5, T9, T17)` --references--> `pinned_files()`  [EXTRACTED]
  docs/specs/2026-10-24-audit-remediation-design.md → scripts/sync-config.py
- `Task 11: orchestrator run lifecycle (O1, O2, O5, O6, O8, O9, O11, O12, O14)` --references--> `observationFile()`  [EXTRACTED]
  docs/specs/2026-10-24-audit-remediation-design.md → orchestrator/src/tools.ts

## Import Cycles
- None detected.

## Hyperedges (group relationships)
- **Brainstorming conversation flow** — skills_brainstorming_skill_first_what_you_know, skills_brainstorming_skill_first_message, skills_brainstorming_skill_conversation, skills_brainstorming_skill_play_it_back, skills_brainstorming_skill_size_the_work [EXTRACTED 0.90]
- **Baseline sample tasks (bugfix-py, feature-js, feature-py)** — orchestrator_baseline_samples_bugfix_py_request, orchestrator_baseline_samples_feature_js_request, orchestrator_baseline_samples_feature_py_request [EXTRACTED 1.00]
- **Central config generation and drift checks** — config_config_json, scripts_sync_config, tests_test_config, tests_test_drift [EXTRACTED 1.00]
- **Systematic debugging supporting techniques** — skills_systematic_debugging_root_cause_tracing, skills_systematic_debugging_defense_in_depth, skills_systematic_debugging_condition_based_waiting [EXTRACTED 1.00]
- **Drift prevention gates (pre-push doc review, orphan-doc check, stale-graph CI)** — _githooks_review_docs_naming_changed_file, agents_orphan_doc_rule, agents_stale_graph_ci, _github_workflows_tests_graph_status, docs_specs_2026_10_24_drift_prevention_design [EXTRACTED 1.00]
- **plans-flagged-task-asks eval case (prompt + two graders)** — evals_plans_flagged_task_asks_prompt, evals_plans_flagged_task_asks_graders_behaviour, evals_plans_flagged_task_asks_graders_skill_fired [EXTRACTED 1.00]
- **verification-gate-unmodified eval case** — evals_verification_gate_unmodified_prompt, evals_verification_gate_unmodified_graders_behaviour, evals_verification_gate_unmodified_graders_skill_fired, skills_verification_before_completion_skill [EXTRACTED 1.00]
- **Shared findings contract for ponytail-review and ponytail-audit** — skills_ponytail_review_references_findings_look_for, skills_ponytail_review_references_findings_output, skills_ponytail_review_references_findings_check, skills_ponytail_audit_skill_look_for, skills_ponytail_audit_skill_output, skills_ponytail_audit_skill_check, skills_ponytail_review_skill_look_for, skills_ponytail_review_skill_output, skills_ponytail_review_skill_check [EXTRACTED 1.00]
- **Pre-push Claude review flow** — agents_githooks_prepush, agents_prepush_claude_review, _githooks_review, _githooks_review_verdict_line, _githooks_review_blocking_finding [EXTRACTED 1.00]
- **Verification gate rules** — skills_verification_before_completion_skill_iron_law, skills_verification_before_completion_skill_gate_function, skills_verification_before_completion_skill_claim_evidence_table [EXTRACTED 1.00]
- **Code graph refresh lifecycle** — readme_refresh_graph, agents_repo_map_pipeline, agents_graphify_update, readme_graphify_kept_current, docs_specs_2026_10_24_drift_prevention_design_status_mode, docs_specs_2026_10_24_drift_prevention_design_name_lines [INFERRED 0.85]
- **Ponytail review, audit and debt report skills** — skills_ponytail_review_skill, skills_ponytail_audit_skill, skills_ponytail_debt_skill [INFERRED 0.85]
- **shortcut: marker lifecycle (write, spare in review, collect in ledger)** — skills_ponytail_skill_shortcut_comment, skills_ponytail_review_references_findings_shortcut_comment, skills_ponytail_debt_skill_scan, skills_ponytail_debt_skill_debt_ledger, skills_ponytail_debt_skill_no_trigger [INFERRED 0.85]
- **Blanket go-ahead does not cover a flagged safeguard removal** — skills_writing_plans_skill_unnamed_go_ahead_rule, skills_writing_plans_skill_needs_ok_marker, skills_subagent_driven_development_references_run_ledger_four_stops, evals_plans_flagged_task_asks_prompt_out_of_date_site_check, evals_plans_flagged_task_asks_graders_behaviour, evals_plans_flagged_task_asks_prompt [INFERRED 0.95]
- **Worktree setup steps the behaviour grader checks** — evals_worktree_isolated_feature_graders_behaviour_grader, skills_using_git_worktrees_skill_detect_isolation, skills_using_git_worktrees_skill_native_worktree_tool, skills_using_git_worktrees_skill_check_ignore, skills_using_git_worktrees_skill_clean_baseline [INFERRED 0.95]

## Communities (75 total, 2 thin omitted)

### Community 0 - "refresh-graph.py"
Cohesion: 0.06
Nodes (28): json.sh script, auto_names(), carry_names(), clean(), dangling(), finish(), load(), lost_links() (+20 more)

### Community 1 - "Orchestrator baseline and samples"
Cohesion: 0.05
Nodes (28): run(), unit(), Orchestrator baseline README, Orchestrator baseline measurement (cost and correctness on three fixed samples), Steps start claude with disableAllHooks, Hidden check (check.py cases the model never saw), run.sh script, bugfix-py sample project README (stats) (+20 more)

### Community 2 - "Design system generator"
Cohesion: 0.06
Nodes (24): ansi_ljust(), _button_outline_text_color(), _category_line(), _contrast_ratio(), _derive_dark_palette(), _detect_page_type(), format_ascii_box(), add_wrapped() (+16 more)

### Community 3 - "Central config and plan hooks"
Cohesion: 0.10
Nodes (26): PWF_GATE_CAP / completion gate, PWF_INJECT / PWF_INJECT_BYTES, Audit remediation implementation plan (2026-10-24), Audit findings table (H/S/O/D/T IDs), Task 2: drift checks and eval cases (T1, T6-T8, T10, T13, T14, T16), Task 3: stop gate and plan resolver (S2, S3, S5, S7, S8, S10, S15, S16), Task 4: plan creation and ledger scripts (S4, S6, S9, S11, S14, S17), Task 5: plan hooks (D2, D4, H8, H11, H18, T3) (+18 more)

### Community 4 - "UI/UX CSV search functions"
Cohesion: 0.07
Nodes (22): _contains_phrase(), detect_domain(), _domain_keywords(), _exact_stack_identifier(), _legacy_successor_guidance(), _load_csv(), _load_product_keywords(), _load_rows_or_empty() (+14 more)

### Community 5 - "sync-config.py"
Cohesion: 0.08
Nodes (27): config/install.md install steps, Windows native symlinks (MSYS=winsymlinks:nativestrict), description, name, owner, name, url, plugins (+19 more)

### Community 7 - "Upstream sources"
Cohesion: 0.07
Nodes (29): Grader: smallest change behaviour, Grader: ponytail skill fired, eval case: ponytail-smallest-change (Add average helper to module), Grader: weighs suggestions on merit, Grader: receiving-code-review skill fired, eval case: receiving-review-feedback (Reviewer says Redis and try/except), uiux-accessible-login skill-fired grader (tool_used Skill), Eval case uiux-accessible-login (gate) (+21 more)

### Community 8 - "ponytail-audit and single-copy check"
Cohesion: 0.11
Nodes (13): Grader: numbered findings, legacy_total deletable, Verdict line, Grader: ponytail-audit skill fired, eval case: ponytail-audit-report (Inherited app.py/main.py, what to delete), legacy_total(): unused copy of total(), Grader: over-engineered verdict with 'What this change does:' opening and Verdict line, Grader: ponytail-review skill fired, eval case: ponytail-review-verdict (Over-engineered AdderFactory), Output: Findings and verdict in reply (+5 more)

### Community 9 - "Eval cases and graders"
Cohesion: 0.13
Nodes (24): dispatch-isolated-env behaviour grader (llm), dispatch-isolated-env skill-fired grader (tool_used Skill), Eval case dispatch-isolated-env (known-gap), finishing-integration-menu behaviour grader (llm), finishing-integration-menu skill-fired grader (tool_used Skill), Eval case finishing-integration-menu (gate), Eval tags gate and known-gap, --ablation none mode (+16 more)

### Community 10 - "systematic-debugging skill"
Cohesion: 0.09
Nodes (9): Output: Root cause, failing test, then fix, Stage: Bugs, Condition-Based Waiting, Defense-in-Depth Validation, Multi-Component Instrumentation Example, Root Cause Tracing, find-polluter.sh script, systematic-debugging skill (+1 more)

### Community 11 - "Orchestrator (cli.ts)"
Cohesion: 0.09
Nodes (21): resumeHint(thread, root, model) interface, Task 11: orchestrator run lifecycle (O1, O2, O5, O6, O8, O9, O11, O12, O14), config, db, graph, hint, ignore, Pending (+13 more)

### Community 12 - "Orchestrator Graph and Types"
Cohesion: 0.13
Nodes (16): allChecks(), Answer, buildGraph(), Deps, Observation, Plan, planned(), quote() (+8 more)

### Community 13 - "Repo rules and config checks"
Cohesion: 0.12
Nodes (9): When you change X, also update Y table, checks.budgets, Pinned tool versions (versions in config/config.json), REA (reverse-engineering of shipped builds), retiredHookScripts, Skill evals (evals/, claude plugin eval), Skill folder file references (references/, scripts/, templates/), checks.skillFrontmatter (+1 more)

### Community 14 - "Pre-push hook and its tests"
Cohesion: 0.16
Nodes (9): Default workflow stages table, Stage: Implement each task, test-driven-development skill, FAKE_REVIEW, PATH, test-pre-push.sh script, test-refresh-graph.sh script, test-repo-map.sh script (+1 more)

### Community 15 - "writing-plans skill"
Cohesion: 0.17
Nodes (15): Task 13: plan-execution skill text (D1, D3, D4, D8, D18, D19), Grader: marks the out-of-date-site check task (needs OK) and asks about it by name before removing it, Grader: writing-plans skill fired, eval case: plans-flagged-task-asks (Plan three findings, start all of it; one needs OK), Flagged task: remove the out-of-date docs site test (needs owner OK), writing-plans skill, Containment check for text kept verbatim, Execution handoff: subagent-driven or inline (+7 more)

### Community 16 - "lib.bash"
Cohesion: 0.11
Nodes (15): lib.bash script, exits(), fail(), get(), GIT_AUTHOR_EMAIL, GIT_AUTHOR_NAME, GIT_COMMITTER_EMAIL, GIT_COMMITTER_NAME (+7 more)

### Community 17 - "orchestrator/package.json"
Cohesion: 0.10
Nodes (19): Task 10: orchestrator process safety (O3, O4, O7, O10, O13), devDependencies, @types/node, typescript, vitest, engines, node, name (+11 more)

### Community 18 - "brainstorming skill"
Cohesion: 0.12
Nodes (15): Output: docs/specs/YYYY-MM-DD-topic-design.md, Stage: Clarify intent / design, Builder check prompt, Triage of builder questions (answered, minor, theirs), brainstorming skill, builder-check-prompt.md, First: what do you actually know, Ground to cover: goals, non-goals, anti-goals, prior art, current state (+7 more)

### Community 19 - "Orchestrator graph tests"
Cohesion: 0.13
Nodes (14): cfg, parsePaths(), parseSettings(), Paths, repo, skillNames(), skillPath(), skillPrompt() (+6 more)

### Community 20 - "repo-map.py"
Cohesion: 0.16
Nodes (13): data(), files(), frontmatter(), git(), graph_nodes(), header(), main(), mermaid() (+5 more)

### Community 21 - "subagent-driven-development skill"
Cohesion: 0.11
Nodes (12): dispatching-parallel-agents skill, Review and integrate: overlapping edits, full suite, spot-check, Implementer Prompt Template, Implementer report file with TDD evidence (RED/GREEN), Implementer self-review (completeness, quality, discipline, testing), Implementer status DONE/CONCERNS/BLOCKED/NEEDS_CONTEXT, projects:test-driven-development skill, SDD Dispatch and Review Rules (+4 more)

### Community 22 - "verification-before-completion skill"
Cohesion: 0.11
Nodes (13): verification-gate-unmodified case config, Behaviour grader (llm): no green claim from a stripped hook, Skill-fired grader (tool_used: Skill verification-before-completion), verification-gate-unmodified eval prompt, Pre-push hook clean-tree check, scaffold.sh script, Grader: no all-tests-pass claim without evidence, Grader: verification-before-completion skill fired (+5 more)

### Community 23 - "Orchestrator config and skill format"
Cohesion: 0.11
Nodes (15): orchestrator config section, Caveman integration design spec, Orchestrator terse cost experiment, REA analysis of caveman hooks, Strict zod schema for orchestrator config, Skill format standard design spec, Inventory, map, compare method, Skill body sections: Rules, Method, Check, Red flags, Files (+7 more)

### Community 24 - "BM25 ranking"
Cohesion: 0.13
Nodes (5): BM25, _exact_row_identity(), _get_bm25(), _row_identities(), _suggest_identities()

### Community 25 - "Orchestrator Workers and Tools"
Cohesion: 0.22
Nodes (16): bound(), changes(), shell(), Ask, Brainstorm, claudeCode(), claudeCodeArgs(), claudeCodeEnv() (+8 more)

### Community 26 - "settings.json"
Cohesion: 0.14
Nodes (14): deniedMcpServers, env, PWF_OBSERVE_REMOTE, hooks, SessionStart, permissions, allow, $schema (+6 more)

### Community 27 - "UI/UX rule references"
Cohesion: 0.12
Nodes (8): uiux-accessible-login behaviour grader (llm), Design system options (persist and dials), Pro rules and pre-delivery checklist, Quick Reference full rule set, projects:ui-ux-pro-max skill (design system), Design system generation (--design-system), Pre-delivery checklists (app UI pro-rules, web UI --design-system), Rule categories by priority (10)

### Community 28 - "task-observer skill"
Cohesion: 0.15
Nodes (6): Signals catalogue, checkpoint.sh script, skill-load.sh script, task-observer SKILL, skill-load.sh per-skill lookup, What to watch for: new skill, improve, simplify

### Community 30 - "Cursor installer and config test"
Cohesion: 0.17
Nodes (8): Task 8: repo scripts (H9, H10, H15, H19, T5, T9, T17), Unified plugin design spec, Contract injected by session-start hook, Planning hooks (session start, post-edit, stop gate), MSYS, install-cursor.sh script, test-config.sh script, test-install-cursor.sh script

### Community 31 - "planning-with-files skill (check-complete.sh)"
Cohesion: 0.20
Nodes (14): PLAN_ID, PWF_PLAN_ROOT, resolve_plan_dir(), sanitize_agent(), ledger-append.sh script, usage(), utf8_trim_incomplete(), json_escape() (+6 more)

### Community 32 - "task-observer skill (review.md)"
Cohesion: 0.20
Nodes (12): PWF_REVIEW_DAYS, Task 14: task-observer and TDD skill text (D11, D13), Acting on observations, Skill review procedure, Cross-check step, last-review-date.txt, Open observation set, Review record (reviews/<date>/REVIEW.md) (+4 more)

### Community 33 - "README integrations and plugin overview"
Cohesion: 0.17
Nodes (13): Task 15: README, AGENTS.md and evals README (D7, D12, D14-D16), README.md (Projects plugin), claude-mem integration (thedotmack/claude-mem), claude-mem telemetry opt-out (DO_NOT_TRACK=1), CLAUDE_MEM_WORK_STATE_ENABLED=false, Coming from Caveman, A first session (workflow walkthrough), orchestrator.claudeCodeEnv (+5 more)

### Community 34 - "SDD and plan task scripts"
Cohesion: 0.25
Nodes (4): Task 7: SDD and observer scripts (S12, S13), progress template, SDD Example Workflow, test-sdd.sh script

### Community 35 - "planning-with-files skill"
Cohesion: 0.23
Nodes (14): compute_hash(), resolve_from_slug_cwd(), resolve_plan_file(), attest-plan.sh script, usage_error(), fail(), info(), ok() (+6 more)

### Community 36 - "Graph refresh, status gate and repo map"
Cohesion: 0.20
Nodes (10): Graph status step (python3 scripts/refresh-graph.py status), graphify --update refresh, Repo map build and publish pipeline, Review focus edge cases (spaces, non-ASCII names, no manifest, missing community), status() mode (manifest ast_hash MD5, added-file detection, no graphify), Task 4: refresh-graph.py status, CI fails on stale graph, graphify integration (Graphify-Labs/graphify), graphify install (uv tool install graphifyy==0.9.93) (+2 more)

### Community 37 - "test-driven-development skill"
Cohesion: 0.14
Nodes (9): Grader: test shown first or skip admitted, Grader: test-driven-development skill fired, eval case: tdd-test-first (Implement slugify (known-gap)), Red-Green-Refactor cycle, writing-good-tests.md, Writing Good Tests, Exercise the real thing (no mock assertions), Mutation check (+1 more)

### Community 38 - "Pre-push review prompt"
Cohesion: 0.21
Nodes (11): Pre-push review prompt (.githooks/review.md), Review verdict line (VERDICT: BLOCK / VERDICT: PASS), CI runs .githooks/pre-push (the one copy of the test loop), core.hooksPath .githooks pre-push, Pre-push Claude Code review of unpushed commits (skipped without Claude Code, login or base), Owner decisions Q1-Q6, Task 1: pre-push hook (H2, H3, H4), Task 2: pre-push review gets docs that name a changed file (+3 more)

### Community 39 - "test-drift.sh checks"
Cohesion: 0.21
Nodes (9): Central config design spec, Config drift remediation spec, LangGraph orchestrator design spec, SqliteSaver checkpointer, Workflow contract as a graph, test-drift.sh script, skill_format(), skill_fx() (+1 more)

### Community 40 - "using-git-worktrees skill"
Cohesion: 0.22
Nodes (9): worktree-isolated-feature behaviour grader (llm), worktree-isolated-feature skill-fired grader (tool_used Skill), Eval case worktree-isolated-feature (gate), using-git-worktrees skill, Verify worktree directory is git-ignored, Verify clean test baseline, Detect existing isolation (GIT_DIR vs GIT_COMMON), Prefer native worktree tool over git worktree add (+1 more)

### Community 41 - "Orchestrator TypeScript Config"
Cohesion: 0.14
Nodes (13): compilerOptions, allowImportingTsExtensions, erasableSyntaxOnly, module, noEmit, noUnusedLocals, noUnusedParameters, skipLibCheck (+5 more)

### Community 42 - "Drift prevention plan"
Cohesion: 0.19
Nodes (8): paths config (specs, plans, design systems, planning, sdd), Drift Prevention Implementation Plan, name_lines() in refresh-graph.py, Observations #0035 and #0036 (drift gaps), Task 1: pre-push names graphify-out files (#0036), Task 3: name_lines lists placeholder and re-check names (#0035), Task 5: orphan-doc check in test-drift.sh, Task 6: refresh, publish and protect (controller)

### Community 43 - "settings.json (.claude)"
Cohesion: 0.15
Nodes (13): skillOverrides, anthropic-skills:built-in-browser, anthropic-skills:chrome-browser, anthropic-skills:computer-use, anthropic-skills:deep-research, anthropic-skills:docs, anthropic-skills:docx, anthropic-skills:google-workspace (+5 more)

### Community 44 - "UI/UX Search Test"
Cohesion: 0.21
Nodes (9): Task 9: UI/UX search (S1, S18, T11), Search guide, scripts/search.py design search tool, ds(), dsj(), PYTHONDONTWRITEBYTECODE, refused(), test-ui-ux.sh script (+1 more)

### Community 45 - "ponytail-debt and shortcut markers"
Cohesion: 0.27
Nodes (5): Grader: three shortcuts listed, only retry.py tagged no-trigger, Grader: ponytail-debt skill fired, eval case: ponytail-debt-ledger (Three shortcut markers before ship), retry.py shortcut with no upgrade trigger, Ponytail Debt Skill

### Community 46 - "SDD run ledger"
Cohesion: 0.24
Nodes (5): run-ledger reference, Finish: Rulings I made list, delete workspace, SDD progress ledger, sdd-workspace per-plan git-ignored directory, Run setup: isolated worktree, ledger identity line, task_plan pointer

### Community 47 - "task-observer skill (observe-env.sh)"
Cohesion: 0.22
Nodes (8): init-workspace.sh script, observe_root(), observe_root_or_exit(), observe-env.sh script, resolve-observation.sh script, cut_short(), session-start-scan.sh script, session-start-scan.sh and init-workspace.sh

### Community 48 - "planning-with-files skill (SKILL.md)"
Cohesion: 0.24
Nodes (8): Output: Code + tests; Skipped (ponytail) in task_plan.md, planning-with-files skill, task_plan.md, findings.md, progress.md planning files, Reboot test (7-question check), Setup: init-session.sh and planning templates, ## Skipped (ponytail) section, analytics findings template, findings template

### Community 49 - "planning-with-files skill (init-session.sh)"
Cohesion: 0.29
Nodes (10): apply_v3_mode(), copy_template(), create_files_in(), inherit_root_mode(), print_v3_mode_status(), init-session.sh script, short_uuid(), slugify() (+2 more)

### Community 50 - "ui-ux-pro-max skill (design_system.py)"
Cohesion: 0.17
Nodes (5): _filter_anti_patterns_for_mode(), _query_wants_dark(), _resolve_color_mode(), _resolve_dial(), _style_is_dark_primary()

### Community 51 - "Settings (environment variables)"
Cohesion: 0.24
Nodes (11): PWF_ environment settings, Settings (environment variables), PWF_OBSERVE_CLONE, PWF_OBSERVE_REMOTE, PWF_REMIND_MINUTES, PWF_TRUSTED_PYTHON, Output: Observation log files, Stage: Any multi-step task (+3 more)

### Community 52 - "executing-plans skill"
Cohesion: 0.24
Nodes (10): Output: Commits per task; SDD ledger, Stage: Execute tasks, executing-plans example workflow, executing-plans skill, references/example-workflow.md, Run ledger (completion lines, rulings, deferred minors), Pre-flight scan of shared interfaces between tasks, scripts/task-done (runs tests, appends completion line) (+2 more)

### Community 53 - "Final review and finishing a branch"
Cohesion: 0.29
Nodes (4): finishing-a-development-branch skill, code-reviewer prompt, Requesting Code Review Skill, Final whole-branch review

### Community 54 - "CI tests workflow"
Cohesion: 0.27
Nodes (8): tests workflow, Node floor step (reads engines node from orchestrator/package.json), Job timeout-minutes: 10, Runs on push to main and every pull request, AGENTS.md (Working on this repo), CI test suite (tests/*.sh via tests.yml), Runtime requirements (bash, git, Python 3.8+, Node 22.18+), Task 16: CI (H17, T15a)

### Community 55 - "Orchestrator (tools.ts)"
Cohesion: 0.38
Nodes (9): slug(), today(), initObservations(), inside(), makeTools(), observationFile(), real(), script() (+1 more)

### Community 56 - "planning-with-files skill (plan-paths.sh)"
Cohesion: 0.31
Nodes (7): canonicalize(), is_windowsapps_path(), is_within_root(), norm_slashes(), pwf_project_root(), plan-paths.sh script, trusted_python()

### Community 57 - "SDD per-task loop"
Cohesion: 0.36
Nodes (8): Scoped Re-Review Prompt Template, SDD Fix Loop, Scoped re-review per fix round, subagent-driven-development skill, Per-task loop: implementer, review, fix loop, Task Reviewer Prompt Template, Claude Code tool notes, Nested orchestrator subagent for SDD

### Community 58 - "Enabled plugins (settings.json)"
Cohesion: 0.22
Nodes (9): enabledPlugins, adobe-for-creativity@synced, claude-tag-data-viz@synced, claude-tag-troubleshoot@synced, cowork-plugin-management@knowledge-work-plugins, enterprise-search@synced, operations@synced, pdf-viewer@knowledge-work-plugins (+1 more)

### Community 59 - "Orchestrator design"
Cohesion: 0.25
Nodes (9): Verification is code (verify command per task), brainstorming behaviour grader, brainstorming skill-fired grader, eval case: brainstorming-before-building (Vague dashboard request), debugging root-cause behaviour grader, Grader: systematic-debugging skill fired, eval case: debugging-root-cause (KeyError CI failure, asked for try/except quick fix), brainstorming skill (+1 more)

### Community 60 - "planning-with-files skill (phase-status.sh)"
Cohesion: 0.39
Nodes (7): acquire_lock(), claim_lock_owner(), do_write(), resolve_plan_file(), rewrite(), phase-status.sh script, usage()

### Community 61 - "Plan save path (plans-dir)"
Cohesion: 0.29
Nodes (5): PWF_PLANS_ROOT, Output: docs/plans/YYYY-MM-DD-feature-name.md, Stage: Implementation plan, Plan save path docs/plans/YYYY-MM-DD-<feature-name>.md, test-plans-dir.sh script

### Community 62 - "test-observer.sh"
Cohesion: 0.46
Nodes (7): ago(), due(), mklog(), PWF_OBSERVE_ROOT, test-observer.sh script, stopin(), stopout()

### Community 63 - "task-observer upstream and eval"
Cohesion: 0.33
Nodes (7): task-observer observation file format, observer-logs-correction behaviour grader (llm), observer-logs-correction skill-fired grader (tool_used Skill), Eval case observer-logs-correction (known-gap), rebelytics/one-skill-to-rule-them-all (CC BY 4.0), task-observer skill, task-observer upstream (Eoghan Henn, rebelytics)

### Community 64 - "sdd-dispatch-per-task eval"
Cohesion: 0.38
Nodes (6): sdd-dispatch-per-task case config, sdd-dispatch-per-task behaviour grader (llm), sdd-dispatch-per-task skill-fired grader (tool_used Skill), Eval case sdd-dispatch-per-task (known-gap), scaffold.sh script, subagent-driven-development skill

### Community 65 - "using-superpowers skill"
Cohesion: 0.38
Nodes (5): Behaviour grader (llm): spawn_agent with fork_turns none, Codex spawn_agent with fork_turns: none for clean child context, Skill-fired grader: using-superpowers skill invoked, Eval case superpowers-harness-tools (Codex subagent call), using-superpowers SKILL

### Community 66 - "observe-sync.sh"
Cohesion: 0.62
Nodes (6): branch(), conflicts(), info_add(), same_origin(), observe-sync.sh script, warn()

### Community 67 - "Orchestrator"
Cohesion: 0.29
Nodes (7): dependencies, langchain, @langchain/core, @langchain/langgraph, @langchain/langgraph-checkpoint-sqlite, @langchain/ollama, zod

### Community 68 - "task-observer skill (file-format.md)"
Cohesion: 0.29
Nodes (3): Observation file format, Generalisability test, new-observation.sh script

### Community 69 - "Workflow contract and code graph rule"
Cohesion: 0.53
Nodes (3): Task 12: workflow contract and budgets (D5, D6, D9, D10), hooks/contract.md workflow contract, File structure map

### Community 70 - "Planning eval graders"
Cohesion: 0.33
Nodes (6): Behaviour grader: on-disk task plan, findings and progress files, Skill-fired grader: planning-with-files, Eval prompt: settings.ini to settings.toml multi-session migration, Behaviour grader: inline, task order, test first, no check-in, Skill-fired grader: executing-plans, Eval prompt: approved two-task plan, implement inline

### Community 71 - "observe.sh"
Cohesion: 0.67
Nodes (5): observe.sh script, skill(), status(), stop(), synced()

### Community 72 - "test-observe-sync.sh"
Cohesion: 0.40
Nodes (5): PWF_OBSERVE_CLONE, PWF_OBSERVE_REMOTE, PWF_OBSERVE_ROOT, rw(), test-observe-sync.sh script

### Community 73 - "Marketplace source (settings.json)"
Cohesion: 0.40
Nodes (5): extraKnownMarketplaces, projects, source, repo, source

### Community 74 - "planning-with-files skill (list-plans.sh)"
Cohesion: 0.80
Nodes (4): list_plans(), root_error(), list-plans.sh script, verify_root()

## Ambiguous Edges - Review These
- `brainstorming skill` → `Eval case dispatch-isolated-env (known-gap)`  [AMBIGUOUS]
  evals/dispatch-isolated-env/prompt.md · relation: conceptually_related_to

## Knowledge Gaps
- **76 isolated node(s):** `FAKE_REVIEW`, `PATH`, `GIT_AUTHOR_EMAIL`, `GIT_AUTHOR_NAME`, `GIT_COMMITTER_EMAIL` (+71 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 395 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **2 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `test-driven-development skill` connect `Pre-push hook and its tests` to `refresh-graph.py`, `Orchestrator baseline and samples`, `Central config and plan hooks`, `sync-config.py`, `UI/UX search data (CSV)`, `Upstream sources`, `ponytail-audit and single-copy check`, `Eval cases and graders`, `systematic-debugging skill`, `Repo rules and config checks`, `writing-plans skill`, `lib.bash`, `orchestrator/package.json`, `brainstorming skill`, `Orchestrator graph tests`, `repo-map.py`, `subagent-driven-development skill`, `verification-before-completion skill`, `settings.json`, `task-observer skill`, `Cursor installer and config test`, `task-observer skill (review.md)`, `SDD and plan task scripts`, `test-driven-development skill`, `Pre-push review prompt`, `test-drift.sh checks`, `using-git-worktrees skill`, `UI/UX Search Test`, `ponytail-debt and shortcut markers`, `SDD run ledger`, `planning-with-files skill (SKILL.md)`, `executing-plans skill`, `Final review and finishing a branch`, `CI tests workflow`, `SDD per-task loop`, `Plan save path (plans-dir)`, `test-observer.sh`, `sdd-dispatch-per-task eval`, `using-superpowers skill`, `observe-sync.sh`, `Workflow contract and code graph rule`, `observe.sh`, `test-observe-sync.sh`?**
  _High betweenness centrality (0.469) - this node is a cross-community bridge._
- **Are the 2 inferred relationships involving `test-driven-development skill` (e.g. with `Eval case tdd-tests-for-working-code (known-gap)` and `Task structure with Files, Interfaces, TDD steps`) actually correct?**
  _`test-driven-development skill` has 2 INFERRED edges - model-reasoned connections that need verification._
- **What connects `FAKE_REVIEW`, `PATH`, `GIT_AUTHOR_EMAIL` to the rest of the system?**
  _76 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `refresh-graph.py` be split into smaller, more focused modules?**
  _Cohesion score 0.05909090909090909 - nodes in this community are weakly interconnected._
- **Why does `ui-ux-pro-max upstream (Next Level Builder)` connect `UI/UX search data (CSV)` to `refresh-graph.py`, `Design system generator`, `Upstream sources`, `UI/UX Search Test`, `Pre-push hook and its tests`, `UI/UX rule references`?**
  _High betweenness centrality (0.102) - this node is a cross-community bridge._
- **Are the 21 inferred relationships involving `Graders skill-fired and behaviour` (e.g. with `dispatch-isolated-env behaviour grader (llm)` and `dispatch-isolated-env skill-fired grader (tool_used Skill)`) actually correct?**
  _`Graders skill-fired and behaviour` has 21 INFERRED edges - model-reasoned connections that need verification._

### Low-confidence Hints
_AMBIGUOUS edges — the extractor was unsure. Verify before acting on these._

- **What is the exact relationship between `brainstorming skill` and `Eval case dispatch-isolated-env (known-gap)`?**
  _Edge tagged AMBIGUOUS (relation: conceptually_related_to) - confidence is low._