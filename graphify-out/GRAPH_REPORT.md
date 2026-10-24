# Graph Report - Projects  (2026-10-24)

## Corpus Check
- cluster-only mode — file stats not available

## Summary
- 1311 nodes · 2791 edges · 69 communities (65 shown, 4 thin omitted)
- Extraction: 92% EXTRACTED · 8% INFERRED · 0% AMBIGUOUS · INFERRED: 210 edges (avg confidence: 0.86)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `aa6fa849`
- Run `git rev-parse HEAD` and compare to check if the graph is stale.
- Run `graphify update .` after code changes (no API cost).

## Community Hubs (Navigation)
- task-observer skill
- Design system generator
- Settings checks (test-drift.sh, settings.json)
- Orchestrator baseline and samples
- verification-before-completion skill
- UI/UX CSV search functions
- refresh-graph.py (merge and status)
- UI/UX search data (CSV)
- sync-config.py
- systematic-debugging skill
- Orchestrator (cli.ts)
- writing-plans skill
- lib.bash
- planning-with-files skill
- Plan hooks (inject, reminder)
- subagent-driven-development skill
- planning-with-files plan paths
- Eval gate tags and graders
- Orchestrator Graph and Types
- brainstorming skill
- Orchestrator graph tests
- repo-map.py
- UI/UX rule references
- Orchestrator Workers and Tools
- Review stage (ponytail-review)
- ponytail-audit skill
- orchestrator/package.json
- BM25 ranking
- Eval case scaffolds
- Repo rules and config checks
- DesignSystemGenerator
- Orchestrator and plugin design specs
- Repo rules and upstream integration
- Settings (environment variables)
- SDD and plan task scripts
- claude-mem integration
- Orchestrator config and skill format
- shortcut: comment convention
- ui-ux-pro-max skill
- Orchestrator TypeScript Config
- SDD run ledger
- Upstream sources and contract
- Skill overrides (settings.json)
- planning-with-files skill (check-complete.sh)
- Graph status and graphify setup
- Drift prevention plan
- terse skill
- Orchestrator (tools.ts)
- Final review and finishing a branch
- Pre-push test and review verdict
- planning-with-files skill (ledger-append.sh)
- using-git-worktrees skill
- executing-plans skill
- settings.json
- Enabled plugins (settings.json)
- dispatching-parallel-agents skill
- planning-with-files skill (phase-status.sh)
- refresh-graph.py (path and spine links)
- UI/UX Search Test
- task-observer upstream and eval
- superpowers-harness-tools eval
- Orchestrator
- Plan save path (plans-dir)
- Planning eval graders
- sdd-dispatch-per-task eval
- Marketplace source (settings.json)
- planning-with-files skill (list-plans.sh)
- Orphan-doc check
- Pre-push review setup

## God Nodes (most connected - your core abstractions)
1. `Skills catalog` - 96 edges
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
- `Task 8: repo scripts (H9, H10, H15, H19, T5, T9, T17)` --references--> `path_links()`  [EXTRACTED]
  docs/specs/2026-10-24-audit-remediation-design.md → scripts/refresh-graph.py
- `Task 8: repo scripts (H9, H10, H15, H19, T5, T9, T17)` --references--> `finish()`  [EXTRACTED]
  docs/specs/2026-10-24-audit-remediation-design.md → scripts/refresh-graph.py
- `Task 8: repo scripts (H9, H10, H15, H19, T5, T9, T17)` --references--> `pinned_files()`  [EXTRACTED]
  docs/specs/2026-10-24-audit-remediation-design.md → scripts/sync-config.py
- `Task 2: drift checks and eval cases (T1, T6-T8, T10, T13, T14, T16)` --references--> `branch()`  [EXTRACTED]
  docs/specs/2026-10-24-audit-remediation-design.md → hooks/observe-sync.sh
- `Task 6: observation log sync and session start (H1, H5-H7, H12, H14, H16, T4)` --references--> `warn()`  [EXTRACTED]
  docs/specs/2026-10-24-audit-remediation-design.md → hooks/observe-sync.sh

## Import Cycles
- None detected.

## Hyperedges (group relationships)
- **Brainstorming conversation flow** — skills_brainstorming_skill_first_what_you_know, skills_brainstorming_skill_first_message, skills_brainstorming_skill_conversation, skills_brainstorming_skill_play_it_back, skills_brainstorming_skill_size_the_work [EXTRACTED 0.90]
- **Pre-push gate: tests, staleness check and Claude review** — agents_githooks_prepush, agents_prepush_claude_review, agents_prepush_graphify_named, agents_stale_graph_prepush [EXTRACTED 1.00]
- **Baseline sample tasks (bugfix-py, feature-js, feature-py)** — orchestrator_baseline_samples_bugfix_py_request, orchestrator_baseline_samples_feature_js_request, orchestrator_baseline_samples_feature_py_request [EXTRACTED 1.00]
- **Central config generation and drift checks** — config_config_json, scripts_sync_config, tests_test_config, tests_test_drift [EXTRACTED 1.00]
- **Systematic debugging supporting techniques** — skills_systematic_debugging_root_cause_tracing, skills_systematic_debugging_defense_in_depth, skills_systematic_debugging_condition_based_waiting [EXTRACTED 1.00]
- **Drift prevention gates (pre-push doc review, orphan-doc check, stale-graph CI)** — _githooks_review_docs_naming_changed_file, agents_orphan_doc_rule, docs_specs_2026_10_24_drift_prevention_design [EXTRACTED 1.00]
- **plans-flagged-task-asks eval case (prompt + two graders)** — evals_plans_flagged_task_asks_prompt, evals_plans_flagged_task_asks_graders_behaviour, evals_plans_flagged_task_asks_graders_skill_fired [EXTRACTED 1.00]
- **verification-gate-unmodified eval case** — evals_verification_gate_unmodified_prompt, evals_verification_gate_unmodified_graders_behaviour, evals_verification_gate_unmodified_graders_skill_fired, skills_verification_before_completion_skill [EXTRACTED 1.00]
- **Shared findings contract for ponytail-review and ponytail-audit** — skills_ponytail_review_references_findings_look_for, skills_ponytail_review_references_findings_output, skills_ponytail_review_references_findings_check, skills_ponytail_audit_skill_look_for, skills_ponytail_audit_skill_output, skills_ponytail_audit_skill_check, skills_ponytail_review_skill_look_for, skills_ponytail_review_skill_output, skills_ponytail_review_skill_check [EXTRACTED 1.00]
- **Upstream sources and the skills adapted from them** — readme_upstream_sources, readme_obra_superpowers, readme_othmanadi_planning_with_files, readme_dietrichgebert_ponytail, readme_rebelytics_one_skill, readme_nextlevelbuilder_ui_ux_pro_max, readme_juliusbrussee_caveman [EXTRACTED 1.00]
- **Verification gate rules** — skills_verification_before_completion_skill_iron_law, skills_verification_before_completion_skill_gate_function, skills_verification_before_completion_skill_claim_evidence_table [EXTRACTED 1.00]
- **Code graph refresh and staleness gate** — agents_graphify_update, agents_stale_graph_prepush, readme_refresh_graph, readme_graphify_kept_current, agents_githooks_prepush [INFERRED 0.85]
- **Ponytail review, audit and debt report skills** — skills_ponytail_review_skill, skills_ponytail_audit_skill, skills_ponytail_debt_skill [INFERRED 0.85]
- **shortcut: marker lifecycle (write, spare in review, collect in ledger)** — skills_ponytail_skill_shortcut_comment, skills_ponytail_review_references_findings_shortcut_comment, skills_ponytail_debt_skill_scan, skills_ponytail_debt_skill_debt_ledger, skills_ponytail_debt_skill_no_trigger [INFERRED 0.85]
- **Blanket go-ahead does not cover a flagged safeguard removal** — skills_writing_plans_skill_unnamed_go_ahead_rule, skills_writing_plans_skill_needs_ok_marker, skills_subagent_driven_development_references_run_ledger_four_stops, evals_plans_flagged_task_asks_prompt_out_of_date_site_check, evals_plans_flagged_task_asks_graders_behaviour, evals_plans_flagged_task_asks_prompt [INFERRED 0.95]
- **Worktree setup steps the behaviour grader checks** — evals_worktree_isolated_feature_graders_behaviour_grader, skills_using_git_worktrees_skill_detect_isolation, skills_using_git_worktrees_skill_native_worktree_tool, skills_using_git_worktrees_skill_check_ignore, skills_using_git_worktrees_skill_clean_baseline [INFERRED 0.95]

## Communities (69 total, 4 thin omitted)

### Community 0 - "task-observer skill"
Cohesion: 0.05
Nodes (49): Task 14: task-observer and TDD skill text (D11, D13), observe.sh script, skill(), status(), stop(), branch(), conflicts(), info_add() (+41 more)

### Community 1 - "Design system generator"
Cohesion: 0.05
Nodes (29): ansi_ljust(), _button_outline_text_color(), _category_line(), _contrast_ratio(), _derive_dark_palette(), _detect_page_type(), _filter_anti_patterns_for_mode(), format_ascii_box() (+21 more)

### Community 2 - "Settings checks (test-drift.sh, settings.json)"
Cohesion: 0.09
Nodes (23): Task 6: observation log sync and session start (H1, H5-H7, H12, H14, H16, T4), Task 8: repo scripts (H9, H10, H15, H19, T5, T9, T17), Default workflow stages table, emit_json(), superpowers-session-start.sh script, sync_start(), dispatching-parallel-agents skill, Skills catalog (+15 more)

### Community 3 - "Orchestrator baseline and samples"
Cohesion: 0.07
Nodes (27): run(), unit(), Orchestrator baseline README, Orchestrator baseline measurement (cost and correctness on three fixed samples), Steps start claude with disableAllHooks, Hidden check (check.py cases the model never saw), run.sh script, bugfix-py sample project README (stats) (+19 more)

### Community 4 - "verification-before-completion skill"
Cohesion: 0.06
Nodes (26): Grader: test shown first or skip admitted, Grader: test-driven-development skill fired, eval case: tdd-test-first (Implement slugify (known-gap)), verification-gate-unmodified case config, Behaviour grader (llm): no green claim from a stripped hook, Skill-fired grader (tool_used: Skill verification-before-completion), verification-gate-unmodified eval prompt, Pre-push hook clean-tree check (+18 more)

### Community 5 - "UI/UX CSV search functions"
Cohesion: 0.07
Nodes (22): _contains_phrase(), detect_domain(), _domain_keywords(), _exact_stack_identifier(), _legacy_successor_guidance(), _load_csv(), _load_product_keywords(), _load_rows_or_empty() (+14 more)

### Community 6 - "refresh-graph.py (merge and status)"
Cohesion: 0.10
Nodes (19): auto_names(), carry_names(), clean(), dangling(), finish(), ignored(), load(), lost_links() (+11 more)

### Community 8 - "sync-config.py"
Cohesion: 0.08
Nodes (25): Windows native symlinks (MSYS=winsymlinks:nativestrict), description, name, owner, name, url, plugins, $schema (+17 more)

### Community 9 - "systematic-debugging skill"
Cohesion: 0.08
Nodes (12): Grader: weighs suggestions on merit, Grader: receiving-code-review skill fired, eval case: receiving-review-feedback (Reviewer says Redis and try/except), Output: Root cause, failing test, then fix, Stage: Bugs, skill: receiving-code-review, Receiving Code Review Skill, Condition-Based Waiting (+4 more)

### Community 10 - "Orchestrator (cli.ts)"
Cohesion: 0.08
Nodes (22): resumeHint(thread, root, model) interface, Task 11: orchestrator run lifecycle (O1, O2, O5, O6, O8, O9, O11, O12, O14), config, db, graph, hint, ignore, Pending (+14 more)

### Community 11 - "writing-plans skill"
Cohesion: 0.14
Nodes (19): Audit remediation implementation plan (2026-10-24), Owner decisions Q1-Q6, Audit findings table (H/S/O/D/T IDs), Task 13: plan-execution skill text (D1, D3, D4, D8, D18, D19), Task 16: CI (H17, T15a), Grader: marks the out-of-date-site check task (needs OK) and asks about it by name before removing it, Grader: writing-plans skill fired, eval case: plans-flagged-task-asks (Plan three findings, start all of it; one needs OK) (+11 more)

### Community 12 - "lib.bash"
Cohesion: 0.08
Nodes (18): find-polluter.sh script, lib.bash script, exits(), fail(), get(), GIT_AUTHOR_EMAIL, GIT_AUTHOR_NAME, GIT_COMMITTER_EMAIL (+10 more)

### Community 13 - "planning-with-files skill"
Cohesion: 0.15
Nodes (20): PWF_GATE_CAP / completion gate, apply_v3_mode(), copy_template(), create_files_in(), inherit_root_mode(), print_v3_mode_status(), init-session.sh script, short_uuid() (+12 more)

### Community 14 - "Plan hooks (inject, reminder)"
Cohesion: 0.13
Nodes (14): PWF_INJECT / PWF_INJECT_BYTES, Task 5: plan hooks (D2, D4, H8, H11, H18, T3), plan-inject.sh script, planning-env.sh script, post-tool-use.sh script, session-start.sh script, stop.sh script, plan-summary.sh script (+6 more)

### Community 15 - "subagent-driven-development skill"
Cohesion: 0.12
Nodes (18): Implementer Prompt Template, Implementer report file with TDD evidence (RED/GREEN), Implementer self-review (completeness, quality, discipline, testing), Implementer status DONE/CONCERNS/BLOCKED/NEEDS_CONTEXT, projects:test-driven-development skill, Scoped Re-Review Prompt Template, SDD Dispatch and Review Rules, Handling the implementer's report (BLOCKED assessment) (+10 more)

### Community 16 - "planning-with-files plan paths"
Cohesion: 0.14
Nodes (21): compute_hash(), resolve_from_slug_cwd(), resolve_plan_file(), attest-plan.sh script, usage_error(), fail(), info(), ok() (+13 more)

### Community 17 - "Eval gate tags and graders"
Cohesion: 0.15
Nodes (23): Task 2: drift checks and eval cases (T1, T6-T8, T10, T13, T14, T16), finishing-integration-menu behaviour grader (llm), finishing-integration-menu skill-fired grader (tool_used Skill), Eval case finishing-integration-menu (gate), Eval tags gate and known-gap, Grader: sets up independent review, not ready yet, Grader: requesting-code-review skill fired, eval case: requesting-review-before-merge (finished rate-limiter, check before merge) (+15 more)

### Community 18 - "Orchestrator Graph and Types"
Cohesion: 0.14
Nodes (15): allChecks(), Answer, buildGraph(), Deps, Plan, planned(), quote(), Review (+7 more)

### Community 19 - "brainstorming skill"
Cohesion: 0.12
Nodes (15): Output: docs/specs/YYYY-MM-DD-topic-design.md, Stage: Clarify intent / design, Builder check prompt, Triage of builder questions (answered, minor, theirs), brainstorming skill, builder-check-prompt.md, First: what do you actually know, Ground to cover: goals, non-goals, anti-goals, prior art, current state (+7 more)

### Community 20 - "Orchestrator graph tests"
Cohesion: 0.13
Nodes (14): cfg, parsePaths(), parseSettings(), Paths, repo, skillNames(), skillPath(), skillPrompt() (+6 more)

### Community 21 - "repo-map.py"
Cohesion: 0.16
Nodes (13): data(), files(), frontmatter(), git(), graph_nodes(), header(), main(), mermaid() (+5 more)

### Community 22 - "UI/UX rule references"
Cohesion: 0.10
Nodes (10): Task 9: UI/UX search (S1, S18, T11), Design system options (persist and dials), Pro rules and pre-delivery checklist, Quick Reference full rule set, Search guide, projects:ui-ux-pro-max skill (design system), Design system generation (--design-system), Pre-delivery checklists (app UI pro-rules, web UI --design-system) (+2 more)

### Community 23 - "Orchestrator Workers and Tools"
Cohesion: 0.19
Nodes (18): Task 10: orchestrator process safety (O3, O4, O7, O10, O13), bound(), changes(), initObservations(), shell(), Ask, Brainstorm, claudeCode() (+10 more)

### Community 24 - "Review stage (ponytail-review)"
Cohesion: 0.13
Nodes (10): Task 12: workflow contract and budgets (D5, D6, D9, D10), Grader: over-engineered verdict with 'What this change does:' opening and Verdict line, Grader: ponytail-review skill fired, eval case: ponytail-review-verdict (Over-engineered AdderFactory), hooks/contract.md workflow contract, Output: Findings and verdict in reply, Stage: Review (requesting-code-review / ponytail-review), ponytail-review skill (+2 more)

### Community 25 - "ponytail-audit skill"
Cohesion: 0.17
Nodes (6): Grader: numbered findings, legacy_total deletable, Verdict line, Grader: ponytail-audit skill fired, eval case: ponytail-audit-report (Inherited app.py/main.py, what to delete), legacy_total(): unused copy of total(), ponytail-audit skill, Findings (shared review and audit text)

### Community 26 - "orchestrator/package.json"
Cohesion: 0.11
Nodes (18): devDependencies, @types/node, typescript, vitest, engines, node, name, private (+10 more)

### Community 27 - "BM25 ranking"
Cohesion: 0.13
Nodes (5): BM25, _exact_row_identity(), _get_bm25(), _row_identities(), _suggest_identities()

### Community 28 - "Eval case scaffolds"
Cohesion: 0.12
Nodes (16): Verification is code (verify command per task), brainstorming behaviour grader, brainstorming skill-fired grader, eval case: brainstorming-before-building (Vague dashboard request), debugging root-cause behaviour grader, Grader: systematic-debugging skill fired, eval case: debugging-root-cause (KeyError CI failure, asked for try/except quick fix), Grader: smallest change behaviour (+8 more)

### Community 29 - "Repo rules and config checks"
Cohesion: 0.15
Nodes (8): When you change X, also update Y table, checks.budgets, graphify --update refresh, config/install.md install steps, Pinned tool versions (versions in config/config.json), PWF_ environment settings, retiredHookScripts, Skill evals (evals/, claude plugin eval)

### Community 31 - "Orchestrator and plugin design specs"
Cohesion: 0.13
Nodes (12): Caveman integration design spec, Orchestrator terse cost experiment, REA analysis of caveman hooks, Central config design spec, Config drift remediation spec, Strict zod schema for orchestrator config, LangGraph orchestrator design spec, SqliteSaver checkpointer (+4 more)

### Community 32 - "Repo rules and upstream integration"
Cohesion: 0.19
Nodes (6): AGENTS.md (Working on this repo), REA (reverse-engineering of shipped builds), Runtime requirements (bash, git, Python 3.8+, Node 22.18+), checks.skillFrontmatter, Integrating an upstream repo, checks.upstreamOwners

### Community 33 - "Settings (environment variables)"
Cohesion: 0.17
Nodes (15): Settings (environment variables), PLAN_ID, PWF_OBSERVE_CLONE, PWF_OBSERVE_REMOTE, PWF_PLAN_ROOT, PWF_REMIND_MINUTES, PWF_REVIEW_DAYS, PWF_TRUSTED_PYTHON (+7 more)

### Community 34 - "SDD and plan task scripts"
Cohesion: 0.26
Nodes (3): Task 7: SDD and observer scripts (S12, S13), SDD Example Workflow, test-sdd.sh script

### Community 35 - "claude-mem integration"
Cohesion: 0.15
Nodes (12): claude-mem integration (thedotmack/claude-mem), claude-mem telemetry opt-out (DO_NOT_TRACK=1), CLAUDE_MEM_WORK_STATE_ENABLED=false, Coming from Caveman, orchestrator.claudeCodeEnv, OthmanAdi/planning-with-files, ponytail-audit skill, skillOverrides (Claude Code setting) (+4 more)

### Community 36 - "Orchestrator config and skill format"
Cohesion: 0.18
Nodes (11): orchestrator config section, Skill format standard design spec, Inventory, map, compare method, Skill body sections: Rules, Method, Check, Red flags, Files, claude-code:<model> provider, Standalone orchestrator (LangGraph.js), --auto unattended mode (orchestrator.autoAnswer), Orchestrator baseline (orchestrator/baseline/run.sh) (+3 more)

### Community 37 - "shortcut: comment convention"
Cohesion: 0.24
Nodes (5): Grader: three shortcuts listed, only retry.py tagged no-trigger, Grader: ponytail-debt skill fired, eval case: ponytail-debt-ledger (Three shortcut markers before ship), retry.py shortcut with no upgrade trigger, Ponytail Debt Skill

### Community 38 - "ui-ux-pro-max skill"
Cohesion: 0.18
Nodes (6): json.sh script, save(), apply_decision_rules(), _object_without_duplicates(), parse_decision_rules(), _validate_action()

### Community 39 - "Orchestrator TypeScript Config"
Cohesion: 0.14
Nodes (13): compilerOptions, allowImportingTsExtensions, erasableSyntaxOnly, module, noEmit, noUnusedLocals, noUnusedParameters, skipLibCheck (+5 more)

### Community 40 - "SDD run ledger"
Cohesion: 0.22
Nodes (5): run-ledger reference, Finish: Rulings I made list, delete workspace, SDD progress ledger, sdd-workspace per-plan git-ignored directory, Run setup: isolated worktree, ledger identity line, task_plan pointer

### Community 41 - "Upstream sources and contract"
Cohesion: 0.26
Nodes (12): Task 15: README, AGENTS.md and evals README (D7, D12, D14-D16), README.md (Projects plugin), DietrichGebert/ponytail, Remove separately installed plugins before install, A first session (workflow walkthrough), Install steps (Claude Code, Codex, Cursor), obra/superpowers, Projects workflow plugin (+4 more)

### Community 42 - "Skill overrides (settings.json)"
Cohesion: 0.15
Nodes (13): skillOverrides, anthropic-skills:built-in-browser, anthropic-skills:chrome-browser, anthropic-skills:computer-use, anthropic-skills:deep-research, anthropic-skills:docs, anthropic-skills:docx, anthropic-skills:google-workspace (+5 more)

### Community 43 - "planning-with-files skill (check-complete.sh)"
Cohesion: 0.30
Nodes (10): Task 3: stop gate and plan resolver (S2, S3, S5, S7, S8, S10, S15, S16), advisory_report(), first_in_progress_phase(), ledger_line_count(), check-complete.sh script, resolve_from_env(), resolve_open_plan(), resolve-plan-dir.sh script (+2 more)

### Community 44 - "Graph status and graphify setup"
Cohesion: 0.24
Nodes (9): status() mode (manifest ast_hash MD5, added-file detection, no graphify), Task 4: refresh-graph.py status, CI fails on stale graph, .claude/settings.json (denied plugins, connectors, PWF_OBSERVE_REMOTE, graphify SessionStart install), graphify integration (Graphify-Labs/graphify), graphify install (uv tool install graphifyy==0.9.93), Layout table, observe-sync.sh (PWF_OBSERVE_REMOTE), refresh-graph.py (prepare/finish) (+1 more)

### Community 45 - "Drift prevention plan"
Cohesion: 0.25
Nodes (9): paths config (specs, plans, design systems, planning, sdd), Repo map build and publish pipeline, Drift Prevention Implementation Plan, name_lines() in refresh-graph.py, Observations #0035 and #0036 (drift gaps), Review focus edge cases (spaces, non-ASCII names, no manifest, missing community), Task 1: pre-push names graphify-out files (#0036), Task 3: name_lines lists placeholder and re-check names (#0035) (+1 more)

### Community 46 - "terse skill"
Cohesion: 0.20
Nodes (4): terse-index-error skill-fired grader (tool_used Skill), JuliusBrussee/caveman (Apache-2.0), terse skill, terse skill

### Community 47 - "Orchestrator (tools.ts)"
Cohesion: 0.29
Nodes (9): Observation, slug(), today(), inside(), makeTools(), real(), script(), writeObservation() (+1 more)

### Community 48 - "Final review and finishing a branch"
Cohesion: 0.29
Nodes (4): finishing-a-development-branch skill, code-reviewer prompt, Requesting Code Review Skill, Final whole-branch review

### Community 49 - "Pre-push test and review verdict"
Cohesion: 0.24
Nodes (7): Pre-push review prompt (.githooks/review.md), Review verdict line (VERDICT: BLOCK / VERDICT: PASS), Task 1: pre-push hook (H2, H3, H4), Task 2: pre-push review gets docs that name a changed file, FAKE_REVIEW, PATH, test-pre-push.sh script

### Community 50 - "planning-with-files skill (ledger-append.sh)"
Cohesion: 0.31
Nodes (8): Task 4: plan creation and ledger scripts (S4, S6, S9, S11, S14, S17), resolve_plan_dir(), sanitize_agent(), ledger-append.sh script, usage(), utf8_trim_incomplete(), json_escape(), test-ledger.sh script

### Community 51 - "using-git-worktrees skill"
Cohesion: 0.33
Nodes (10): worktree-isolated-feature behaviour grader (llm), worktree-isolated-feature skill-fired grader (tool_used Skill), Eval case worktree-isolated-feature (gate), using-git-worktrees skill, using-git-worktrees skill, Verify worktree directory is git-ignored, Verify clean test baseline, Detect existing isolation (GIT_DIR vs GIT_COMMON) (+2 more)

### Community 52 - "executing-plans skill"
Cohesion: 0.27
Nodes (10): Output: Commits per task; SDD ledger, Stage: Execute tasks, executing-plans example workflow, executing-plans skill, references/example-workflow.md, Run ledger (completion lines, rulings, deferred minors), Pre-flight scan of shared interfaces between tasks, scripts/task-done (runs tests, appends completion line) (+2 more)

### Community 53 - "settings.json"
Cohesion: 0.22
Nodes (8): deniedMcpServers, env, PWF_OBSERVE_REMOTE, hooks, SessionStart, permissions, allow, $schema

### Community 54 - "Enabled plugins (settings.json)"
Cohesion: 0.22
Nodes (9): enabledPlugins, adobe-for-creativity@synced, claude-tag-data-viz@synced, claude-tag-troubleshoot@synced, cowork-plugin-management@knowledge-work-plugins, enterprise-search@synced, operations@synced, pdf-viewer@knowledge-work-plugins (+1 more)

### Community 55 - "dispatching-parallel-agents skill"
Cohesion: 0.31
Nodes (5): dispatch-isolated-env behaviour grader (llm), dispatch-isolated-env skill-fired grader (tool_used Skill), Eval case dispatch-isolated-env (known-gap), dispatching-parallel-agents skill, Review and integrate: overlapping edits, full suite, spot-check

### Community 56 - "planning-with-files skill (phase-status.sh)"
Cohesion: 0.39
Nodes (7): acquire_lock(), claim_lock_owner(), do_write(), resolve_plan_file(), rewrite(), phase-status.sh script, usage()

### Community 57 - "refresh-graph.py (path and spine links)"
Cohesion: 0.25
Nodes (4): main_node(), path_links(), anchor(), spine_links()

### Community 58 - "UI/UX Search Test"
Cohesion: 0.39
Nodes (6): ds(), dsj(), PYTHONDONTWRITEBYTECODE, refused(), test-ui-ux.sh script, sr()

### Community 59 - "task-observer upstream and eval"
Cohesion: 0.38
Nodes (7): task-observer observation file format, observer-logs-correction behaviour grader (llm), observer-logs-correction skill-fired grader (tool_used Skill), Eval case observer-logs-correction (known-gap), rebelytics/one-skill-to-rule-them-all (CC BY 4.0), task-observer skill, task-observer upstream (Eoghan Henn, rebelytics)

### Community 60 - "superpowers-harness-tools eval"
Cohesion: 0.38
Nodes (5): Behaviour grader (llm): spawn_agent with fork_turns none, Codex spawn_agent with fork_turns: none for clean child context, Skill-fired grader: using-superpowers skill invoked, Eval case superpowers-harness-tools (Codex subagent call), using-superpowers SKILL

### Community 61 - "Orchestrator"
Cohesion: 0.29
Nodes (7): dependencies, langchain, @langchain/core, @langchain/langgraph, @langchain/langgraph-checkpoint-sqlite, @langchain/ollama, zod

### Community 62 - "Plan save path (plans-dir)"
Cohesion: 0.40
Nodes (4): PWF_PLANS_ROOT, Output: docs/plans/YYYY-MM-DD-feature-name.md, Stage: Implementation plan, Plan save path docs/plans/YYYY-MM-DD-<feature-name>.md

### Community 63 - "Planning eval graders"
Cohesion: 0.33
Nodes (6): Behaviour grader: on-disk task plan, findings and progress files, Skill-fired grader: planning-with-files, Eval prompt: settings.ini to settings.toml multi-session migration, Behaviour grader: inline, task order, test first, no check-in, Skill-fired grader: executing-plans, Eval prompt: approved two-task plan, implement inline

### Community 64 - "sdd-dispatch-per-task eval"
Cohesion: 0.47
Nodes (5): sdd-dispatch-per-task case config, sdd-dispatch-per-task behaviour grader (llm), sdd-dispatch-per-task skill-fired grader (tool_used Skill), Eval case sdd-dispatch-per-task (known-gap), scaffold.sh script

### Community 65 - "Marketplace source (settings.json)"
Cohesion: 0.40
Nodes (5): extraKnownMarketplaces, projects, source, repo, source

### Community 66 - "planning-with-files skill (list-plans.sh)"
Cohesion: 0.80
Nodes (4): list_plans(), root_error(), list-plans.sh script, verify_root()

## Ambiguous Edges - Review These
- `brainstorming skill` → `Eval case dispatch-isolated-env (known-gap)`  [AMBIGUOUS]
  evals/dispatch-isolated-env/prompt.md · relation: conceptually_related_to

## Knowledge Gaps
- **67 isolated node(s):** `PWF_OBSERVE_CLONE`, `PWF_OBSERVE_REMOTE`, `PWF_OBSERVE_ROOT`, `PWF_OBSERVE_ROOT`, `GIT_AUTHOR_EMAIL` (+62 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 384 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **4 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `Skills catalog` connect `Settings checks (test-drift.sh, settings.json)` to `task-observer skill`, `verification-before-completion skill`, `refresh-graph.py (merge and status)`, `UI/UX search data (CSV)`, `sync-config.py`, `systematic-debugging skill`, `Orchestrator (cli.ts)`, `writing-plans skill`, `lib.bash`, `planning-with-files skill`, `Plan hooks (inject, reminder)`, `subagent-driven-development skill`, `Eval gate tags and graders`, `brainstorming skill`, `Orchestrator graph tests`, `repo-map.py`, `Review stage (ponytail-review)`, `ponytail-audit skill`, `orchestrator/package.json`, `Repo rules and config checks`, `Orchestrator and plugin design specs`, `SDD and plan task scripts`, `claude-mem integration`, `shortcut: comment convention`, `ui-ux-pro-max skill`, `Upstream sources and contract`, `terse skill`, `Final review and finishing a branch`, `Pre-push test and review verdict`, `planning-with-files skill (ledger-append.sh)`, `using-git-worktrees skill`, `executing-plans skill`, `settings.json`, `dispatching-parallel-agents skill`, `UI/UX Search Test`, `task-observer upstream and eval`, `superpowers-harness-tools eval`, `sdd-dispatch-per-task eval`?**
  _High betweenness centrality (0.508) - this node is a cross-community bridge._
- **Are the 21 inferred relationships involving `Graders skill-fired and behaviour` (e.g. with `dispatch-isolated-env behaviour grader (llm)` and `dispatch-isolated-env skill-fired grader (tool_used Skill)`) actually correct?**
  _`Graders skill-fired and behaviour` has 21 INFERRED edges - model-reasoned connections that need verification._
- **What connects `PWF_OBSERVE_CLONE`, `PWF_OBSERVE_REMOTE`, `PWF_OBSERVE_ROOT` to the rest of the system?**
  _67 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `task-observer skill` be split into smaller, more focused modules?**
  _Cohesion score 0.05009009009009009 - nodes in this community are weakly interconnected._
- **Why does `ui-ux-pro-max upstream (Next Level Builder)` connect `UI/UX search data (CSV)` to `Design system generator`, `Settings checks (test-drift.sh, settings.json)`, `ui-ux-pro-max skill`, `Eval gate tags and graders`, `UI/UX rule references`, `UI/UX Search Test`?**
  _High betweenness centrality (0.090) - this node is a cross-community bridge._
- **Should `Design system generator` be split into smaller, more focused modules?**
  _Cohesion score 0.04915514592933948 - nodes in this community are weakly interconnected._

### Low-confidence Hints
_AMBIGUOUS edges — the extractor was unsure. Verify before acting on these._

- **What is the exact relationship between `brainstorming skill` and `Eval case dispatch-isolated-env (known-gap)`?**
  _Edge tagged AMBIGUOUS (relation: conceptually_related_to) - confidence is low._