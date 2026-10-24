# Graph Report - Projects  (2026-10-24)

## Corpus Check
- cluster-only mode — file stats not available

## Summary
- 1345 nodes · 2800 edges · 64 communities (61 shown, 3 thin omitted)
- Extraction: 93% EXTRACTED · 7% INFERRED · 0% AMBIGUOUS · INFERRED: 204 edges (avg confidence: 0.86)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `7d3e1876`
- Run `git rev-parse HEAD` and compare to check if the graph is stale.
- Run `graphify update .` after code changes (no API cost).

## Community Hubs (Navigation)
- task-observer skill
- Design system generator
- writing-plans and the audit plan
- README.md
- Orchestrator baseline and samples
- settings.json
- lib.bash
- UI/UX CSV search functions
- Graders skill-fired and behaviour
- refresh-graph.py (merge and status)
- UI/UX search data (CSV)
- test-driven-development skill
- ponytail-audit skill
- Orchestrator Workers and Tools
- Plan hooks (inject, reminder)
- repo-map.py
- planning-with-files skill
- AGENTS.md
- Orchestrator graph tests
- planning-with-files skill (init-session.sh)
- Orchestrator (cli.ts)
- docs/README.md
- planning-with-files skill (phase-status.sh)
- Orchestrator Graph and Types
- brainstorming skill
- systematic-debugging skill
- sync-config.py
- observe.sh
- subagent-driven-development skill
- orchestrator/package.json
- BM25 ranking
- sdd-workspace
- contract.md
- Observation log sync at session start
- UI/UX rule references
- DesignSystemGenerator
- 2026-10-24-drift-prevention-design.md
- test-plan-dir.sh
- shortcut: comment convention
- executing-plans skill
- Orchestrator TypeScript Config
- Requesting Code Review Skill
- test-refresh-graph.sh
- test-ui-ux.sh
- ui-ux-pro-max skill (reasoning_contract.py)
- test-drift.sh
- subagent-driven-development skill
- subagent-driven-development skill (implementer-prompt.md)
- ui-ux-pro-max skill
- 2026-10-24-security-remediation-design.md
- AGENTS.md (root)
- review.md
- terse skill
- using-git-worktrees skill
- receiving-code-review skill
- marketplace.json
- sdd-dispatch-per-task eval
- Orchestrator
- 2026-10-15-langgraph-orchestrator-design.md
- Eval prompt: settings.ini to settings.toml multi-session migration
- refresh-graph.py
- systematic-debugging skill (root-cause-tracing.md)
- planning-with-files skill (list-plans.sh)
- brainstorming-before-building eval

## God Nodes (most connected - your core abstractions)
1. `README.md (Projects plugin)` - 147 edges
2. `ui-ux-pro-max upstream (Next Level Builder)` - 56 edges
3. `Graders skill-fired and behaviour` - 53 edges
4. `AGENTS.md (Working on this repo)` - 46 edges
5. `planning-with-files skill` - 34 edges
6. `task-observer SKILL` - 33 edges
7. `subagent-driven-development skill` - 30 edges
8. `Audit remediation implementation plan (2026-10-24)` - 27 edges
9. `writing-plans skill` - 27 edges
10. `executing-plans skill` - 26 edges

## Surprising Connections (you probably didn't know these)
- `Task 8: repo scripts (H9, H10, H15, H19, T5, T9, T17)` --references--> `pinned_files()`  [EXTRACTED]
  docs/specs/2026-10-24-audit-remediation-design.md → scripts/sync-config.py
- `Task 8: repo scripts (H9, H10, H15, H19, T5, T9, T17)` --references--> `finish()`  [EXTRACTED]
  docs/specs/2026-10-24-audit-remediation-design.md → scripts/refresh-graph.py
- `Task 2: drift checks and eval cases (T1, T6-T8, T10, T13, T14, T16)` --references--> `branch()`  [EXTRACTED]
  docs/specs/2026-10-24-audit-remediation-design.md → hooks/observe-sync.sh
- `Task 6: observation log sync and session start (H1, H5-H7, H12, H14, H16, T4)` --references--> `warn()`  [EXTRACTED]
  docs/specs/2026-10-24-audit-remediation-design.md → hooks/observe-sync.sh
- `ui-ux-pro-max upstream (Next Level Builder)` --conceptually_related_to--> `nextlevelbuilder/ui-ux-pro-max-skill (MIT)`  [INFERRED]
  skills/ui-ux-pro-max/SKILL.md → README.md

## Import Cycles
- None detected.

## Hyperedges (group relationships)
- **Brainstorming conversation flow** — skills_brainstorming_skill_first_what_you_know, skills_brainstorming_skill_first_message, skills_brainstorming_skill_conversation, skills_brainstorming_skill_play_it_back, skills_brainstorming_skill_size_the_work [EXTRACTED 0.90]
- **Baseline sample tasks (bugfix-py, feature-js, feature-py)** — orchestrator_baseline_samples_bugfix_py_request, orchestrator_baseline_samples_feature_js_request, orchestrator_baseline_samples_feature_py_request [EXTRACTED 1.00]
- **Central config generation and drift checks** — config_config_json, scripts_sync_config, tests_test_config, tests_test_drift [EXTRACTED 1.00]
- **Drift prevention gates (pre-push doc review, orphan-doc check, stale-graph CI)** — _githooks_review_docs_naming_changed_file, agents_orphan_doc_rule, docs_specs_2026_10_24_drift_prevention_design [EXTRACTED 1.00]
- **plans-flagged-task-asks eval case (prompt + two graders)** — evals_plans_flagged_task_asks_prompt, evals_plans_flagged_task_asks_graders_behaviour, evals_plans_flagged_task_asks_graders_skill_fired [EXTRACTED 1.00]
- **verification-gate-unmodified eval case** — evals_verification_gate_unmodified_prompt, evals_verification_gate_unmodified_graders_behaviour, evals_verification_gate_unmodified_graders_skill_fired, skills_verification_before_completion_skill [EXTRACTED 1.00]
- **Shared findings contract for ponytail-review and ponytail-audit** — skills_ponytail_review_references_findings_look_for, skills_ponytail_review_references_findings_output, skills_ponytail_review_references_findings_check, skills_ponytail_audit_skill_look_for, skills_ponytail_audit_skill_output, skills_ponytail_audit_skill_check, skills_ponytail_review_skill_look_for, skills_ponytail_review_skill_output, skills_ponytail_review_skill_check [EXTRACTED 1.00]
- **Systematic debugging four-phase process** — skills_systematic_debugging_skill_phase1, skills_systematic_debugging_skill_phase2, skills_systematic_debugging_skill_phase3, skills_systematic_debugging_skill_phase4 [EXTRACTED 1.00]
- **Systematic debugging supporting techniques** — skills_systematic_debugging_skill_root_cause_tracing, skills_systematic_debugging_skill_defense_in_depth, skills_systematic_debugging_skill_condition_based_waiting, skills_systematic_debugging_skill_multi_component_example [EXTRACTED 1.00]
- **Evidence-before-action iron laws** — skills_systematic_debugging_skill_iron_law, skills_verification_before_completion_skill_iron_law, skills_verification_before_completion_skill_findings_are_claims [INFERRED 0.75]
- **Orchestrator run behaviours** — readme_orchestrator_auto, readme_orchestrator_command_approval, readme_orchestrator_task_commits, readme_orchestrator_checkpoint [INFERRED 0.75]
- **Where specs, plans and planning files live** — docs_readme_specs_folder, docs_readme_plans_folder, docs_readme_planning_files, agents_paths_config [INFERRED 0.85]
- **Ponytail review, audit and debt report skills** — skills_ponytail_review_skill, skills_ponytail_audit_skill, skills_ponytail_debt_skill [INFERRED 0.85]
- **Pre-push review flow** — agents_githooks_prepush, agents_prepush_claude_review, _githooks_review_output_shape, _githooks_review_verdict_line [INFERRED 0.85]
- **shortcut: marker lifecycle (write, spare in review, collect in ledger)** — skills_ponytail_skill_shortcut_comment, skills_ponytail_review_references_findings_shortcut_comment, skills_ponytail_debt_skill_scan, skills_ponytail_debt_skill_debt_ledger, skills_ponytail_debt_skill_no_trigger [INFERRED 0.85]
- **Blanket go-ahead does not cover a flagged safeguard removal** — skills_writing_plans_skill_unnamed_go_ahead_rule, skills_writing_plans_skill_needs_ok_marker, skills_subagent_driven_development_references_run_ledger_four_stops, evals_plans_flagged_task_asks_prompt_out_of_date_site_check, evals_plans_flagged_task_asks_graders_behaviour, evals_plans_flagged_task_asks_prompt [INFERRED 0.95]
- **Worktree setup steps the behaviour grader checks** — evals_worktree_isolated_feature_graders_behaviour_grader, skills_using_git_worktrees_skill_detect_isolation, skills_using_git_worktrees_skill_native_worktree_tool, skills_using_git_worktrees_skill_check_ignore, skills_using_git_worktrees_skill_clean_baseline [INFERRED 0.95]

## Communities (64 total, 3 thin omitted)

### Community 0 - "task-observer skill"
Cohesion: 0.07
Nodes (32): PWF_REVIEW_DAYS, Task 14: task-observer and TDD skill text (D11, D13), rebelytics/one-skill-to-rule-them-all (CC BY 4.0), Acting on observations, Observation file format, Skill review procedure, Cross-check step, last-review-date.txt (+24 more)

### Community 1 - "Design system generator"
Cohesion: 0.06
Nodes (24): ansi_ljust(), _button_outline_text_color(), _category_line(), _contrast_ratio(), _derive_dark_palette(), _detect_page_type(), format_ascii_box(), add_wrapped() (+16 more)

### Community 2 - "writing-plans and the audit plan"
Cohesion: 0.08
Nodes (31): PWF_PLANS_ROOT, Audit remediation implementation plan (2026-10-24), Owner decisions Q1-Q6, Audit findings table (H/S/O/D/T IDs), Task 12: workflow contract and budgets (D5, D6, D9, D10), Task 13: plan-execution skill text (D1, D3, D4, D8, D18, D19), Task 16: CI (H17, T15a), Grader: marks the out-of-date-site check task (needs OK) and asks about it by name before removing it (+23 more)

### Community 3 - "README.md"
Cohesion: 0.05
Nodes (43): Task 15: README, AGENTS.md and evals README (D7, D12, D14-D16), --auto warning for model-written checks (Task 2), README.md (Projects plugin), claude-code:<model> provider, claude-mem integration (thedotmack/claude-mem), claude-mem skills turned off (make-plan, do, handoff, design-is, learn-codebase), claude-mem telemetry opt-out (DO_NOT_TRACK=1), CLAUDE_MEM_WORK_STATE_ENABLED=false (+35 more)

### Community 4 - "Orchestrator baseline and samples"
Cohesion: 0.07
Nodes (27): run(), unit(), Orchestrator baseline README, Orchestrator baseline measurement (cost and correctness on three fixed samples), Steps start claude with disableAllHooks, Hidden check (check.py cases the model never saw), run.sh script, bugfix-py sample project README (stats) (+19 more)

### Community 5 - "settings.json"
Cohesion: 0.05
Nodes (40): deniedMcpServers, enabledPlugins, adobe-for-creativity@synced, claude-tag-data-viz@synced, claude-tag-troubleshoot@synced, cowork-plugin-management@knowledge-work-plugins, enterprise-search@synced, operations@synced (+32 more)

### Community 6 - "lib.bash"
Cohesion: 0.06
Nodes (25): scaffold.sh script, run_tests(), run-tests.sh script, lib.bash script, exits(), fail(), get(), GIT_AUTHOR_EMAIL (+17 more)

### Community 7 - "UI/UX CSV search functions"
Cohesion: 0.07
Nodes (22): _contains_phrase(), detect_domain(), _domain_keywords(), _exact_stack_identifier(), _legacy_successor_guidance(), _load_csv(), _load_product_keywords(), _load_rows_or_empty() (+14 more)

### Community 8 - "Graders skill-fired and behaviour"
Cohesion: 0.10
Nodes (33): task-observer observation file format, finishing-integration-menu behaviour grader (llm), finishing-integration-menu skill-fired grader (tool_used Skill), Eval case finishing-integration-menu (gate), Eval tags gate and known-gap, observer-logs-correction behaviour grader (llm), observer-logs-correction skill-fired grader (tool_used Skill), Eval case observer-logs-correction (known-gap) (+25 more)

### Community 9 - "refresh-graph.py (merge and status)"
Cohesion: 0.09
Nodes (20): auto_names(), carry_names(), clean(), dangling(), finish(), ignored(), load(), lost_links() (+12 more)

### Community 11 - "test-driven-development skill"
Cohesion: 0.09
Nodes (21): Grader: test shown first or skip admitted, Grader: test-driven-development skill fired, eval case: tdd-test-first (Implement slugify (known-gap)), verification-gate-unmodified case config, Behaviour grader (llm): no green claim from a stripped hook, Skill-fired grader (tool_used: Skill verification-before-completion), verification-gate-unmodified eval prompt, Pre-push hook clean-tree check (+13 more)

### Community 12 - "ponytail-audit skill"
Cohesion: 0.09
Nodes (10): Grader: over-engineered verdict with 'What this change does:' opening and Verdict line, Grader: ponytail-review skill fired, eval case: ponytail-review-verdict (Over-engineered AdderFactory), Query graph before searching files, ponytail-review skill, ponytail-audit skill, Findings (shared review and audit text), ponytail-review skill (+2 more)

### Community 13 - "Orchestrator Workers and Tools"
Cohesion: 0.14
Nodes (28): Task 10: orchestrator process safety (O3, O4, O7, O10, O13), Settings, Observation, bound(), changes(), hooksFolder(), initObservations(), inside() (+20 more)

### Community 14 - "Plan hooks (inject, reminder)"
Cohesion: 0.15
Nodes (15): PWF_INJECT / PWF_INJECT_BYTES, Task 5: plan hooks (D2, D4, H8, H11, H18, T3), plan-inject.sh script, planning-env.sh script, post-tool-use.sh script, session-start.sh script, stop.sh script, MSYS (+7 more)

### Community 15 - "repo-map.py"
Cohesion: 0.12
Nodes (15): data(), files(), frontmatter(), git(), graph_nodes(), header(), integrity(), main() (+7 more)

### Community 16 - "planning-with-files skill"
Cohesion: 0.13
Nodes (22): compute_hash(), resolve_from_slug_cwd(), resolve_plan_file(), attest-plan.sh script, usage_error(), resolve_plan_file(), fail(), info() (+14 more)

### Community 17 - "AGENTS.md"
Cohesion: 0.09
Nodes (25): AGENTS.md (Working on this repo), checks.authorizedUpstream / upstream reach rule, Add a test-drift.sh check for uncaught drift, config/install.md install steps, orchestrator config section, A new doc must be linked from a doc that covers it, Pre-push Claude Code review of unpushed commits (skipped without Claude Code, login or base), Pre-push review names graphify-out files without showing them (+17 more)

### Community 18 - "Orchestrator graph tests"
Cohesion: 0.11
Nodes (16): cfg, parsePaths(), parseSettings(), Paths, repo, skillNames(), skillPath(), skillPrompt() (+8 more)

### Community 19 - "planning-with-files skill (init-session.sh)"
Cohesion: 0.13
Nodes (21): PWF_GATE_CAP / completion gate, apply_v3_mode(), copy_template(), create_files_in(), inherit_root_mode(), print_v3_mode_status(), init-session.sh script, short_uuid() (+13 more)

### Community 20 - "Orchestrator (cli.ts)"
Cohesion: 0.09
Nodes (19): resumeHint(thread, root, model) interface, Task 11: orchestrator run lifecycle (O1, O2, O5, O6, O8, O9, O11, O12, O14), config, db, graph, hint, ignore, Pending (+11 more)

### Community 21 - "docs/README.md"
Cohesion: 0.11
Nodes (17): paths config (specs, plans, design systems, planning, sdd), planning-with-files files in .planning/<id>/ (task_plan.md, findings.md, progress.md), docs/plans/ (implementation plans, git-ignored), docs/specs/ (dated design specs, committed), Caveman integration design spec, Orchestrator terse cost experiment, REA analysis of caveman hooks, Central config design spec (+9 more)

### Community 22 - "planning-with-files skill (phase-status.sh)"
Cohesion: 0.15
Nodes (19): PLAN_ID, PWF_PLAN_ROOT, Task 3: stop gate and plan resolver (S2, S3, S5, S7, S8, S10, S15, S16), advisory_report(), first_in_progress_phase(), ledger_line_count(), check-complete.sh script, acquire_lock() (+11 more)

### Community 23 - "Orchestrator Graph and Types"
Cohesion: 0.15
Nodes (15): allChecks(), Answer, buildGraph(), Deps, Plan, planned(), quote(), Review (+7 more)

### Community 24 - "brainstorming skill"
Cohesion: 0.12
Nodes (15): Output: docs/specs/YYYY-MM-DD-topic-design.md, Stage: Clarify intent / design, Builder check prompt, Triage of builder questions (answered, minor, theirs), brainstorming skill, builder-check-prompt.md, First: what do you actually know, Ground to cover: goals, non-goals, anti-goals, prior art, current state (+7 more)

### Community 25 - "systematic-debugging skill"
Cohesion: 0.15
Nodes (11): Grader: systematic-debugging skill fired, eval case: debugging-root-cause (KeyError CI failure, asked for try/except quick fix), Condition-Based Waiting, waitFor polling function, Multi-Component Instrumentation Example, find-polluter.sh script, systematic-debugging skill, condition-based-waiting.md (+3 more)

### Community 26 - "sync-config.py"
Cohesion: 0.16
Nodes (13): as_json(), get(), hooks_json(), lines(), load(), main(), paths(), pin() (+5 more)

### Community 27 - "observe.sh"
Cohesion: 0.18
Nodes (15): observe.sh script, skill(), status(), stop(), branch(), conflicts(), info_add(), same_origin() (+7 more)

### Community 28 - "subagent-driven-development skill"
Cohesion: 0.17
Nodes (14): dispatch-isolated-env behaviour grader (llm), dispatch-isolated-env skill-fired grader (tool_used Skill), Eval case dispatch-isolated-env (known-gap), dispatching-parallel-agents skill, Review and integrate: overlapping edits, full suite, spot-check, Scoped Re-Review Prompt Template, Task reviewer inputs: template, brief, report, review package, SDD Fix Loop (+6 more)

### Community 29 - "orchestrator/package.json"
Cohesion: 0.11
Nodes (18): devDependencies, @types/node, typescript, vitest, engines, node, name, private (+10 more)

### Community 30 - "BM25 ranking"
Cohesion: 0.13
Nodes (5): BM25, _exact_row_identity(), _get_bm25(), _row_identities(), _suggest_identities()

### Community 31 - "sdd-workspace"
Cohesion: 0.18
Nodes (6): Task 7: SDD and observer scripts (S12, S13), finishing-a-development-branch skill, SDD Example Workflow, Finish: Rulings I made list, delete workspace, resolve-observation.sh script, test-sdd.sh script

### Community 32 - "contract.md"
Cohesion: 0.12
Nodes (16): Grader: smallest change behaviour, Grader: ponytail skill fired, eval case: ponytail-smallest-change (Add average helper to module), Default workflow stages table, Output: Root cause, failing test, then fix, Output: Code + tests; Skipped (ponytail) in task_plan.md, Output: Observation log files, Output: Findings and verdict in reply (+8 more)

### Community 33 - "Observation log sync at session start"
Cohesion: 0.17
Nodes (15): PWF_ environment settings, Settings (environment variables), PWF_OBSERVE_CLONE, PWF_OBSERVE_REMOTE, PWF_REMIND_MINUTES, PWF_TRUSTED_PYTHON, Task 6: observation log sync and session start (H1, H5-H7, H12, H14, H16, T4), emit_json() (+7 more)

### Community 34 - "UI/UX rule references"
Cohesion: 0.12
Nodes (9): uiux-accessible-login behaviour grader (llm), Design system options (persist and dials), Pro rules and pre-delivery checklist, Quick Reference full rule set, projects:ui-ux-pro-max skill (design system), Design system generation (--design-system), Pre-delivery checklists (app UI pro-rules, web UI --design-system), Rule categories by priority (10) (+1 more)

### Community 36 - "2026-10-24-drift-prevention-design.md"
Cohesion: 0.17
Nodes (15): graphify --update refresh, Repo map build and publish pipeline, Stale graph stops push (test-refresh-graph.sh in the pre-push hook), Drift Prevention Implementation Plan, name_lines() in refresh-graph.py, Observations #0035 and #0036 (drift gaps), Review focus edge cases (spaces, non-ASCII names, no manifest, missing community), status() mode (manifest ast_hash MD5, added-file detection, no graphify) (+7 more)

### Community 37 - "test-plan-dir.sh"
Cohesion: 0.20
Nodes (12): Task 4: plan creation and ledger scripts (S4, S6, S9, S11, S14, S17), resolve_plan_dir(), sanitize_agent(), ledger-append.sh script, usage(), utf8_trim_incomplete(), json_escape(), test-ledger.sh script (+4 more)

### Community 38 - "shortcut: comment convention"
Cohesion: 0.23
Nodes (5): Grader: three shortcuts listed, only retry.py tagged no-trigger, Grader: ponytail-debt skill fired, eval case: ponytail-debt-ledger (Three shortcut markers before ship), retry.py shortcut with no upgrade trigger, Ponytail Debt Skill

### Community 39 - "executing-plans skill"
Cohesion: 0.19
Nodes (10): Output: Commits per task; SDD ledger, Stage: Execute tasks, executing-plans example workflow, executing-plans skill, references/example-workflow.md, Run ledger (completion lines, rulings, deferred minors), Pre-flight scan of shared interfaces between tasks, scripts/task-done (runs tests, appends completion line) (+2 more)

### Community 40 - "Orchestrator TypeScript Config"
Cohesion: 0.14
Nodes (13): compilerOptions, allowImportingTsExtensions, erasableSyntaxOnly, module, noEmit, noUnusedLocals, noUnusedParameters, skipLibCheck (+5 more)

### Community 41 - "Requesting Code Review Skill"
Cohesion: 0.20
Nodes (5): code-reviewer prompt, Requesting Code Review Skill, code-reviewer.md (reviewer prompt template), Final whole-branch review, Codex tool notes

### Community 42 - "test-refresh-graph.sh"
Cohesion: 0.18
Nodes (9): Windows native symlinks (MSYS=winsymlinks:nativestrict), Codex hooks trust (/hooks; on by default from Codex 0.162), install-cursor.sh (Cursor installer), Install template placeholders ({repo}, {name}, {folder}), install-cursor.sh needs python3 on PATH, Task 8: repo scripts (H9, H10, H15, H19, T5, T9, T17), Install steps (Claude Code, Codex, Cursor), path_links() (+1 more)

### Community 43 - "test-ui-ux.sh"
Cohesion: 0.21
Nodes (9): Task 9: UI/UX search (S1, S18, T11), Search guide, scripts/search.py design search tool, ds(), dsj(), PYTHONDONTWRITEBYTECODE, refused(), test-ui-ux.sh script (+1 more)

### Community 44 - "ui-ux-pro-max skill (reasoning_contract.py)"
Cohesion: 0.19
Nodes (5): json.sh script, apply_decision_rules(), _object_without_duplicates(), parse_decision_rules(), _validate_action()

### Community 45 - "test-drift.sh"
Cohesion: 0.23
Nodes (6): Task 2: drift checks and eval cases (T1, T6-T8, T10, T13, T14, T16), test-config.sh script, test-drift.sh script, skill_format(), skill_fx(), version()

### Community 46 - "subagent-driven-development skill"
Cohesion: 0.26
Nodes (4): run-ledger reference, SDD progress ledger, sdd-workspace per-plan git-ignored directory, Run setup: isolated worktree, ledger identity line, task_plan pointer

### Community 47 - "subagent-driven-development skill (implementer-prompt.md)"
Cohesion: 0.20
Nodes (8): Implementer Prompt Template, Implementer report file with TDD evidence (RED/GREEN), Implementer self-review (completeness, quality, discipline, testing), Implementer status DONE/CONCERNS/BLOCKED/NEEDS_CONTEXT, projects:test-driven-development skill, SDD Dispatch and Review Rules, Handling the implementer's report (BLOCKED assessment), Task brief and report files handoff

### Community 48 - "ui-ux-pro-max skill"
Cohesion: 0.17
Nodes (5): _filter_anti_patterns_for_mode(), _query_wants_dark(), _resolve_color_mode(), _resolve_dial(), _style_is_dark_primary()

### Community 49 - "2026-10-24-security-remediation-design.md"
Cohesion: 0.18
Nodes (11): Diff is data: steering text is a blocking finding (review item 6), core.hooksPath .githooks pre-push, Pinned tool versions (versions in config/config.json), Security audit remediation plan (2026-10-24), Deny claude-code worker writes to hooks folder (Task 3), Integrity hashes on CDN scripts (Task 6), Fast pre-commit hook (Task 1), Review treats diff as data (Task 7) (+3 more)

### Community 50 - "AGENTS.md (root)"
Cohesion: 0.22
Nodes (7): When you change X, also update Y table, checks.budgets, config/config.json as single source of plugin config, Never water down (inventory and compare), plugin.version bump, Script executability and Python 3.6 compatibility, Skill format (SKILL.md shape)

### Community 51 - "review.md"
Cohesion: 0.22
Nodes (10): Pre-push review prompt (.githooks/review.md), Blocking finding: bug, security problem, broken AGENTS.md rule, untested logic, contradicted claim, Docs that name a changed file (review item 4), Nit finding (style, naming, non-blocking), No missing plugin.version bump findings (review item 5), Review output shape (Ready to push / Needs changes, findings, verdict), Review verdict line (VERDICT: BLOCK / VERDICT: PASS), Task 1: pre-push hook (H2, H3, H4) (+2 more)

### Community 52 - "terse skill"
Cohesion: 0.22
Nodes (3): terse-index-error skill-fired grader (tool_used Skill), terse skill, terse skill

### Community 53 - "using-git-worktrees skill"
Cohesion: 0.33
Nodes (10): worktree-isolated-feature behaviour grader (llm), worktree-isolated-feature skill-fired grader (tool_used Skill), Eval case worktree-isolated-feature (gate), using-git-worktrees skill, using-git-worktrees skill, Verify worktree directory is git-ignored, Verify clean test baseline, Detect existing isolation (GIT_DIR vs GIT_COMMON) (+2 more)

### Community 54 - "receiving-code-review skill"
Cohesion: 0.22
Nodes (5): Grader: weighs suggestions on merit, Grader: receiving-code-review skill fired, eval case: receiving-review-feedback (Reviewer says Redis and try/except), skill: receiving-code-review, Receiving Code Review Skill

### Community 55 - "marketplace.json"
Cohesion: 0.25
Nodes (7): description, name, owner, name, url, plugins, $schema

### Community 56 - "sdd-dispatch-per-task eval"
Cohesion: 0.38
Nodes (6): sdd-dispatch-per-task case config, sdd-dispatch-per-task behaviour grader (llm), sdd-dispatch-per-task skill-fired grader (tool_used Skill), Eval case sdd-dispatch-per-task (known-gap), scaffold.sh script, subagent-driven-development skill

### Community 57 - "Orchestrator"
Cohesion: 0.29
Nodes (7): dependencies, langchain, @langchain/core, @langchain/langgraph, @langchain/langgraph-checkpoint-sqlite, @langchain/ollama, zod

### Community 58 - "2026-10-15-langgraph-orchestrator-design.md"
Cohesion: 0.33
Nodes (6): LangGraph orchestrator design spec, SqliteSaver checkpointer, Workflow contract as a graph, Verification is code (verify command per task), debugging root-cause behaviour grader, systematic-debugging skill

### Community 59 - "Eval prompt: settings.ini to settings.toml multi-session migration"
Cohesion: 0.33
Nodes (6): Behaviour grader: on-disk task plan, findings and progress files, Skill-fired grader: planning-with-files, Eval prompt: settings.ini to settings.toml multi-session migration, Behaviour grader: inline, task order, test first, no check-in, Skill-fired grader: executing-plans, Eval prompt: approved two-task plan, implement inline

### Community 60 - "refresh-graph.py"
Cohesion: 0.33
Nodes (3): main_node(), anchor(), spine_links()

### Community 62 - "planning-with-files skill (list-plans.sh)"
Cohesion: 0.80
Nodes (4): list_plans(), root_error(), list-plans.sh script, verify_root()

### Community 63 - "brainstorming-before-building eval"
Cohesion: 0.67
Nodes (4): brainstorming behaviour grader, brainstorming skill-fired grader, eval case: brainstorming-before-building (Vague dashboard request), brainstorming skill

## Ambiguous Edges - Review These
- `brainstorming skill` → `Eval case dispatch-isolated-env (known-gap)`  [AMBIGUOUS]
  evals/dispatch-isolated-env/prompt.md · relation: conceptually_related_to

## Knowledge Gaps
- **112 isolated node(s):** `PWF_OBSERVE_ROOT`, `MSYS`, `@langchain/core`, `@langchain/ollama`, `@types/node` (+107 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 423 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **3 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `README.md (Projects plugin)` connect `README.md` to `task-observer skill`, `writing-plans and the audit plan`, `settings.json`, `lib.bash`, `Graders skill-fired and behaviour`, `refresh-graph.py (merge and status)`, `UI/UX search data (CSV)`, `test-driven-development skill`, `ponytail-audit skill`, `Plan hooks (inject, reminder)`, `repo-map.py`, `AGENTS.md`, `Orchestrator graph tests`, `planning-with-files skill (init-session.sh)`, `Orchestrator (cli.ts)`, `docs/README.md`, `brainstorming skill`, `systematic-debugging skill`, `sync-config.py`, `observe.sh`, `subagent-driven-development skill`, `orchestrator/package.json`, `sdd-workspace`, `contract.md`, `Observation log sync at session start`, `2026-10-24-drift-prevention-design.md`, `test-plan-dir.sh`, `shortcut: comment convention`, `executing-plans skill`, `Requesting Code Review Skill`, `test-refresh-graph.sh`, `test-ui-ux.sh`, `ui-ux-pro-max skill (reasoning_contract.py)`, `test-drift.sh`, `2026-10-24-security-remediation-design.md`, `review.md`, `terse skill`, `using-git-worktrees skill`, `receiving-code-review skill`, `marketplace.json`, `sdd-dispatch-per-task eval`?**
  _High betweenness centrality (0.525) - this node is a cross-community bridge._
- **Are the 21 inferred relationships involving `Graders skill-fired and behaviour` (e.g. with `dispatch-isolated-env behaviour grader (llm)` and `dispatch-isolated-env skill-fired grader (tool_used Skill)`) actually correct?**
  _`Graders skill-fired and behaviour` has 21 INFERRED edges - model-reasoned connections that need verification._
- **What connects `PWF_OBSERVE_ROOT`, `MSYS`, `@langchain/core` to the rest of the system?**
  _112 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `task-observer skill` be split into smaller, more focused modules?**
  _Cohesion score 0.06636500754147813 - nodes in this community are weakly interconnected._
- **Why does `ui-ux-pro-max upstream (Next Level Builder)` connect `UI/UX search data (CSV)` to `Design system generator`, `UI/UX rule references`, `README.md`, `Graders skill-fired and behaviour`, `test-ui-ux.sh`, `ui-ux-pro-max skill (reasoning_contract.py)`, `Plan hooks (inject, reminder)`?**
  _High betweenness centrality (0.094) - this node is a cross-community bridge._
- **Are the 2 inferred relationships involving `planning-with-files skill` (e.g. with `Tracked plan named, not injected (Task 5)` and `PLANNING_DISABLED`) actually correct?**
  _`planning-with-files skill` has 2 INFERRED edges - model-reasoned connections that need verification._

### Low-confidence Hints
_AMBIGUOUS edges — the extractor was unsure. Verify before acting on these._

- **What is the exact relationship between `brainstorming skill` and `Eval case dispatch-isolated-env (known-gap)`?**
  _Edge tagged AMBIGUOUS (relation: conceptually_related_to) - confidence is low._