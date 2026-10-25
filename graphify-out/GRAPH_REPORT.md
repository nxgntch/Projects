# Graph Report - Projects  (2026-10-25)

## Corpus Check
- cluster-only mode — file stats not available

## Summary
- 1355 nodes · 2810 edges · 81 communities (79 shown, 2 thin omitted)
- Extraction: 93% EXTRACTED · 7% INFERRED · 0% AMBIGUOUS · INFERRED: 204 edges (avg confidence: 0.86)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `d630d67e`
- Run `git rev-parse HEAD` and compare to check if the graph is stale.
- Run `graphify update .` after code changes (no API cost).

## Community Hubs (Navigation)
- task-observer skill
- Design system generator
- systematic-debugging skill
- refresh-graph.py (merge and status)
- Orchestrator baseline and samples
- README.md
- UI/UX search data (CSV)
- settings.json
- ponytail-audit skill
- Orchestrator graph tests
- repo-map.py
- UI/UX CSV search functions
- orchestrator/package.json
- Orchestrator Graph and Types
- lib.bash
- writing-plans skill
- brainstorming skill
- Task Plan Template
- sync-config.py
- subagent-driven-development skill (implementer-prompt.md)
- Orchestrator (cli.ts)
- test-ui-ux.sh
- Orchestrator Workers and Tools
- Orchestrator (tools.ts)
- AGENTS.md (root)
- Graders skill-fired and behaviour
- observe.sh
- test-plan-select.sh
- evals/README.md
- ui-ux-pro-max skill
- DesignSystemGenerator
- pre-push
- sdd-workspace
- docs/README.md
- test-drift.sh
- planning-with-files skill
- shortcut: comment convention
- test-driven-development skill (writing-good-tests.md)
- BM25 ranking
- AGENTS.md
- subagent-driven-development skill
- Orchestrator TypeScript Config
- using-git-worktrees skill
- Requesting Code Review Skill
- ui-ux-pro-max skill (reasoning_contract.py)
- 2026-10-24-drift-prevention-design.md
- Audit remediation implementation plan (2026-10-24)
- terse skill
- Default workflow stages table
- core.hooksPath .githooks pre-push
- Task 2: drift checks and eval cases (T1, T6-T8, T10, T13, T14, T16)
- subagent-driven-development skill (SKILL.md)
- planning-with-files skill (init-session.sh)
- planning-with-files skill (plan-paths.sh)
- Security Audit 2 Remediation Implementation Plan
- Settings (environment variables)
- test-plan-dir.sh
- executing-plans skill
- phase-status.sh
- planning-with-files skill (plan-doctor.sh)
- 2026-10-24-security-remediation-design.md
- Skill format standard design spec
- receiving-code-review skill
- planning-with-files skill (attest-plan.sh)
- install.md
- marketplace.json
- plans-dir
- ui-ux-pro-max skill (quick-reference.md)
- review.md
- sdd-dispatch-per-task eval
- superpowers-harness-tools eval
- observe-sync.sh
- Orchestrator
- README.md (root)
- 2026-10-15-langgraph-orchestrator-design.md
- Eval prompt: settings.ini to settings.toml multi-session migration
- refresh-graph.py
- ui-ux-pro-max skill (core.py)
- test-observe-sync.sh
- planning-with-files skill (list-plans.sh)
- brainstorming-before-building eval

## God Nodes (most connected - your core abstractions)
1. `test-driven-development skill` - 156 edges
2. `ui-ux-pro-max upstream (Next Level Builder)` - 56 edges
3. `Graders skill-fired and behaviour` - 53 edges
4. `When you change X, also update Y table` - 34 edges
5. `task-observer SKILL` - 33 edges
6. `planning-with-files skill` - 32 edges
7. `subagent-driven-development skill` - 30 edges
8. `writing-plans skill` - 27 edges
9. `Audit remediation implementation plan (2026-10-24)` - 27 edges
10. `executing-plans skill` - 26 edges

## Surprising Connections (you probably didn't know these)
- `Task 8: repo scripts (H9, H10, H15, H19, T5, T9, T17)` --references--> `pinned_files()`  [EXTRACTED]
  docs/specs/2026-10-24-audit-remediation-design.md → scripts/sync-config.py
- `Task 2: drift checks and eval cases (T1, T6-T8, T10, T13, T14, T16)` --references--> `branch()`  [EXTRACTED]
  docs/specs/2026-10-24-audit-remediation-design.md → hooks/observe-sync.sh
- `Task 6: observation log sync and session start (H1, H5-H7, H12, H14, H16, T4)` --references--> `warn()`  [EXTRACTED]
  docs/specs/2026-10-24-audit-remediation-design.md → hooks/observe-sync.sh
- `Eval case dispatch-isolated-env (known-gap)` --conceptually_related_to--> `brainstorming skill`  [AMBIGUOUS]
  evals/dispatch-isolated-env/prompt.md → skills/brainstorming/SKILL.md
- `Tracked plan named, not injected (Task 5)` --references--> `planning-with-files skill`  [INFERRED]
  docs/specs/2026-10-24-security-remediation-design.md → skills/planning-with-files/SKILL.md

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
- **Security audit 2 remediation tasks** — docs_specs_2026_10_25_security_remediation_2_design_refuse_symlink, docs_specs_2026_10_25_security_remediation_2_design_network_check, docs_specs_2026_10_25_security_remediation_2_design_hooks_never_install, docs_specs_2026_10_25_security_remediation_2_design_extraction_prompt, docs_specs_2026_10_25_security_remediation_2_design_shq, docs_specs_2026_10_25_security_remediation_2_design_exclude_newer [EXTRACTED 1.00]
- **Systematic debugging four-phase process** — skills_systematic_debugging_skill_phase1, skills_systematic_debugging_skill_phase2, skills_systematic_debugging_skill_phase3, skills_systematic_debugging_skill_phase4 [EXTRACTED 1.00]
- **Systematic debugging supporting techniques** — skills_systematic_debugging_skill_root_cause_tracing, skills_systematic_debugging_skill_defense_in_depth, skills_systematic_debugging_skill_condition_based_waiting, skills_systematic_debugging_skill_multi_component_example [EXTRACTED 1.00]
- **Upstream integration guards** — agents_upstream_integration, agents_authorized_upstream, agents_upstream_owners, agents_trademark_credit [EXTRACTED 1.00]
- **Evidence-before-action iron laws** — skills_systematic_debugging_skill_iron_law, skills_verification_before_completion_skill_iron_law, skills_verification_before_completion_skill_findings_are_claims [INFERRED 0.75]
- **Where specs, plans and planning files live** — docs_readme_specs_folder, docs_readme_plans_folder, docs_readme_planning_files, agents_paths_config [INFERRED 0.85]
- **Graph refresh and stale-graph gate** — agents_graphify_update, agents_repo_map_pipeline, agents_stale_graph_prepush, readme_refresh_graph [INFERRED 0.85]
- **Ponytail review, audit and debt report skills** — skills_ponytail_review_skill, skills_ponytail_audit_skill, skills_ponytail_debt_skill [INFERRED 0.85]
- **shortcut: marker lifecycle (write, spare in review, collect in ledger)** — skills_ponytail_skill_shortcut_comment, skills_ponytail_review_references_findings_shortcut_comment, skills_ponytail_debt_skill_scan, skills_ponytail_debt_skill_debt_ledger, skills_ponytail_debt_skill_no_trigger [INFERRED 0.85]
- **Blanket go-ahead does not cover a flagged safeguard removal** — skills_writing_plans_skill_unnamed_go_ahead_rule, skills_writing_plans_skill_needs_ok_marker, skills_subagent_driven_development_references_run_ledger_four_stops, evals_plans_flagged_task_asks_prompt_out_of_date_site_check, evals_plans_flagged_task_asks_graders_behaviour, evals_plans_flagged_task_asks_prompt [INFERRED 0.95]
- **Worktree setup steps the behaviour grader checks** — evals_worktree_isolated_feature_graders_behaviour_grader, skills_using_git_worktrees_skill_detect_isolation, skills_using_git_worktrees_skill_native_worktree_tool, skills_using_git_worktrees_skill_check_ignore, skills_using_git_worktrees_skill_clean_baseline [INFERRED 0.95]

## Communities (81 total, 2 thin omitted)

### Community 0 - "task-observer skill"
Cohesion: 0.06
Nodes (37): PWF_REVIEW_DAYS, Task 14: task-observer and TDD skill text (D11, D13), rebelytics/one-skill-to-rule-them-all (CC BY 4.0), Acting on observations, Observation file format, Skill review procedure, Cross-check step, last-review-date.txt (+29 more)

### Community 1 - "Design system generator"
Cohesion: 0.05
Nodes (28): ansi_ljust(), _button_outline_text_color(), _category_line(), _contrast_ratio(), _derive_dark_palette(), _detect_page_type(), _filter_anti_patterns_for_mode(), format_ascii_box() (+20 more)

### Community 2 - "systematic-debugging skill"
Cohesion: 0.05
Nodes (29): Grader: systematic-debugging skill fired, eval case: debugging-root-cause (KeyError CI failure, asked for try/except quick fix), verification-gate-unmodified case config, Behaviour grader (llm): no green claim from a stripped hook, Skill-fired grader (tool_used: Skill verification-before-completion), verification-gate-unmodified eval prompt, Pre-push hook clean-tree check, scaffold.sh script (+21 more)

### Community 3 - "refresh-graph.py (merge and status)"
Cohesion: 0.08
Nodes (24): Task 8: repo scripts (H9, H10, H15, H19, T5, T9, T17), auto_names(), carry_names(), clean(), dangling(), extraction_prompt(), finish(), ignored() (+16 more)

### Community 4 - "Orchestrator baseline and samples"
Cohesion: 0.07
Nodes (27): run(), unit(), Orchestrator baseline README, Orchestrator baseline measurement (cost and correctness on three fixed samples), Steps start claude with disableAllHooks, Hidden check (check.py cases the model never saw), run.sh script, bugfix-py sample project README (stats) (+19 more)

### Community 5 - "README.md"
Cohesion: 0.05
Nodes (37): claude-code:<model> provider, claude-mem integration (thedotmack/claude-mem), claude-mem skills turned off (make-plan, do, handoff, design-is, learn-codebase), claude-mem telemetry opt-out (DO_NOT_TRACK=1), CLAUDE_MEM_WORK_STATE_ENABLED=false, Coming from Caveman, DietrichGebert/ponytail, dispatching-parallel-agents skill (+29 more)

### Community 7 - "settings.json"
Cohesion: 0.06
Nodes (35): deniedMcpServers, enabledPlugins, adobe-for-creativity@synced, claude-tag-data-viz@synced, claude-tag-troubleshoot@synced, cowork-plugin-management@knowledge-work-plugins, enterprise-search@synced, operations@synced (+27 more)

### Community 8 - "ponytail-audit skill"
Cohesion: 0.11
Nodes (6): Query graph before searching files, ponytail-audit skill, Findings (shared review and audit text), ponytail-review skill, File structure map, test-single-copy.sh script

### Community 9 - "Orchestrator graph tests"
Cohesion: 0.11
Nodes (16): cfg, parsePaths(), parseSettings(), Paths, repo, skillNames(), skillPath(), skillPrompt() (+8 more)

### Community 10 - "repo-map.py"
Cohesion: 0.14
Nodes (14): data(), files(), frontmatter(), git(), graph_nodes(), header(), integrity(), main() (+6 more)

### Community 11 - "UI/UX CSV search functions"
Cohesion: 0.11
Nodes (13): _exact_stack_identifier(), _load_csv(), _load_rows_or_empty(), _passes_threshold(), _project_row(), _query_coverage(), search(), _search_csv_detailed() (+5 more)

### Community 12 - "orchestrator/package.json"
Cohesion: 0.09
Nodes (19): devDependencies, @types/node, typescript, vitest, engines, node, name, private (+11 more)

### Community 13 - "Orchestrator Graph and Types"
Cohesion: 0.15
Nodes (15): allChecks(), Answer, buildGraph(), Deps, Observation, planned(), quote(), Review (+7 more)

### Community 14 - "lib.bash"
Cohesion: 0.11
Nodes (15): lib.bash script, exits(), fail(), get(), GIT_AUTHOR_EMAIL, GIT_AUTHOR_NAME, GIT_COMMITTER_EMAIL, GIT_COMMITTER_NAME (+7 more)

### Community 15 - "writing-plans skill"
Cohesion: 0.18
Nodes (14): Grader: marks the out-of-date-site check task (needs OK) and asks about it by name before removing it, Grader: writing-plans skill fired, eval case: plans-flagged-task-asks (Plan three findings, start all of it; one needs OK), Flagged task: remove the out-of-date docs site test (needs owner OK), writing-plans skill, Containment check for text kept verbatim, Execution handoff: subagent-driven or inline, Global Constraints section (+6 more)

### Community 16 - "brainstorming skill"
Cohesion: 0.12
Nodes (15): Output: docs/specs/YYYY-MM-DD-topic-design.md, Stage: Clarify intent / design, Builder check prompt, Triage of builder questions (answered, minor, theirs), brainstorming skill, builder-check-prompt.md, First: what do you actually know, Ground to cover: goals, non-goals, anti-goals, prior art, current state (+7 more)

### Community 17 - "Task Plan Template"
Cohesion: 0.16
Nodes (13): PWF_INJECT / PWF_INJECT_BYTES, PWF_REMIND_MINUTES, Task 5: plan hooks (D2, D4, H8, H11, H18, T3), plan-inject.sh script, post-tool-use.sh script, session-start.sh script, plan-summary.sh script, Task Plan Template (+5 more)

### Community 18 - "sync-config.py"
Cohesion: 0.16
Nodes (13): as_json(), get(), hooks_json(), lines(), load(), main(), paths(), pin() (+5 more)

### Community 19 - "subagent-driven-development skill (implementer-prompt.md)"
Cohesion: 0.12
Nodes (11): dispatching-parallel-agents skill, Review and integrate: overlapping edits, full suite, spot-check, Implementer Prompt Template, Implementer report file with TDD evidence (RED/GREEN), Implementer self-review (completeness, quality, discipline, testing), Implementer status DONE/CONCERNS/BLOCKED/NEEDS_CONTEXT, projects:test-driven-development skill, SDD Dispatch and Review Rules (+3 more)

### Community 20 - "Orchestrator (cli.ts)"
Cohesion: 0.12
Nodes (17): resumeHint(thread, root, model) interface, Task 11: orchestrator run lifecycle (O1, O2, O5, O6, O8, O9, O11, O12, O14), config, db, graph, hint, ignore, Pending (+9 more)

### Community 21 - "test-ui-ux.sh"
Cohesion: 0.13
Nodes (12): Task 9: UI/UX search (S1, S18, T11), Design system options (persist and dials), Search guide, projects:ui-ux-pro-max skill (design system), Design system generation (--design-system), scripts/search.py design search tool, ds(), dsj() (+4 more)

### Community 22 - "Orchestrator Workers and Tools"
Cohesion: 0.19
Nodes (17): Plan, initObservations(), script(), writeObservation(), Ask, Brainstorm, claudeCode(), claudeCodeArgs() (+9 more)

### Community 23 - "Orchestrator (tools.ts)"
Cohesion: 0.20
Nodes (13): Task 10: orchestrator process safety (O3, O4, O7, O10, O13), Settings, bound(), changes(), hooksFolder(), inside(), makeTools(), real() (+5 more)

### Community 24 - "AGENTS.md (root)"
Cohesion: 0.15
Nodes (13): checks.authorizedUpstream / upstream reach rule, checks.budgets, config/config.json as single source of plugin config, Never water down (inventory and compare), plugin.version bump, REA (reverse-engineering of shipped builds), Script executability and Python 3.6 compatibility, Skill format (SKILL.md shape) (+5 more)

### Community 25 - "Graders skill-fired and behaviour"
Cohesion: 0.21
Nodes (17): task-observer observation file format, dispatch-isolated-env behaviour grader (llm), dispatch-isolated-env skill-fired grader (tool_used Skill), Eval case dispatch-isolated-env (known-gap), finishing-integration-menu behaviour grader (llm), finishing-integration-menu skill-fired grader (tool_used Skill), Eval case finishing-integration-menu (gate), observer-logs-correction behaviour grader (llm) (+9 more)

### Community 26 - "observe.sh"
Cohesion: 0.19
Nodes (9): observe.sh script, skill(), status(), stop(), synced(), MSYS, install-cursor.sh script, test-config.sh script (+1 more)

### Community 27 - "test-plan-select.sh"
Cohesion: 0.18
Nodes (10): PWF_GATE_CAP / completion gate, Task 3: stop gate and plan resolver (S2, S3, S5, S7, S8, S10, S15, S16), planning-env.sh script, stop.sh script, advisory_report(), first_in_progress_phase(), ledger_line_count(), check-complete.sh script (+2 more)

### Community 28 - "evals/README.md"
Cohesion: 0.16
Nodes (13): Eval tags gate and known-gap, --ablation none mode, evals/results/ (git-ignored), Case scaffold: case.yaml + scaffold.sh (--scaffold), Grader: sets up independent review, not ready yet, Grader: requesting-code-review skill fired, eval case: requesting-review-before-merge (finished rate-limiter, check before merge), tdd-tests-for-working-code case config (+5 more)

### Community 29 - "ui-ux-pro-max skill"
Cohesion: 0.14
Nodes (9): _contains_phrase(), detect_domain(), _domain_keywords(), _legacy_successor_guidance(), _load_product_keywords(), _normalize(), _rewrite_query_for_domain(), _stack_query_requests_legacy() (+1 more)

### Community 31 - "pre-push"
Cohesion: 0.19
Nodes (8): run_tests(), run-tests.sh script, ran(), run(), test-pre-commit.sh script, FAKE_REVIEW, PATH, test-pre-push.sh script

### Community 32 - "sdd-workspace"
Cohesion: 0.25
Nodes (4): Task 7: SDD and observer scripts (S12, S13), progress template, SDD Example Workflow, test-sdd.sh script

### Community 33 - "docs/README.md"
Cohesion: 0.17
Nodes (10): paths config (specs, plans, design systems, planning, sdd), planning-with-files files in .planning/<id>/ (task_plan.md, findings.md, progress.md), docs/plans/ (implementation plans, git-ignored), docs/specs/ (dated design specs, committed), Central config design spec, Config drift remediation spec, Strict zod schema for orchestrator config, Unified plugin design spec (+2 more)

### Community 34 - "test-drift.sh"
Cohesion: 0.19
Nodes (10): Skill evals (evals/, claude plugin eval), emit_json(), superpowers-session-start.sh script, sync_start(), test-drift.sh script, skill_format(), skill_fx(), version() (+2 more)

### Community 35 - "planning-with-files skill"
Cohesion: 0.18
Nodes (15): PLAN_ID, PWF_PLAN_ROOT, planning-with-files skill, Git-ignored planning files vanish with a cloud container, Scope is the current phase; no optional architecture nobody asked for, task_plan.md, findings.md, progress.md planning files, Reboot test (7-question check), Restore project state via resolve-plan-dir.sh (+7 more)

### Community 36 - "shortcut: comment convention"
Cohesion: 0.21
Nodes (8): Grader: three shortcuts listed, only retry.py tagged no-trigger, Grader: ponytail-debt skill fired, eval case: ponytail-debt-ledger (Three shortcut markers before ship), retry.py shortcut with no upgrade trigger, Grader: smallest change behaviour, Grader: ponytail skill fired, eval case: ponytail-smallest-change (Add average helper to module), Ponytail Debt Skill

### Community 37 - "test-driven-development skill (writing-good-tests.md)"
Cohesion: 0.14
Nodes (9): Grader: test shown first or skip admitted, Grader: test-driven-development skill fired, eval case: tdd-test-first (Implement slugify (known-gap)), Red-Green-Refactor cycle, writing-good-tests.md, Writing Good Tests, Exercise the real thing (no mock assertions), Mutation check (+1 more)

### Community 38 - "BM25 ranking"
Cohesion: 0.17
Nodes (3): BM25, _get_bm25(), _suggest_identities()

### Community 39 - "AGENTS.md"
Cohesion: 0.15
Nodes (13): When you change X, also update Y table, Add a test-drift.sh check for uncaught drift, orchestrator config section, A new doc must be linked from a doc that covers it, PWF_ environment settings, retiredHookScripts, Single copy of workflow table and ponytail rules, Skill folder file references (references/, scripts/, templates/) (+5 more)

### Community 40 - "subagent-driven-development skill"
Cohesion: 0.24
Nodes (6): Task 13: plan-execution skill text (D1, D3, D4, D8, D18, D19), run-ledger reference, Finish: Rulings I made list, delete workspace, SDD progress ledger, sdd-workspace per-plan git-ignored directory, Run setup: isolated worktree, ledger identity line, task_plan pointer

### Community 41 - "Orchestrator TypeScript Config"
Cohesion: 0.14
Nodes (13): compilerOptions, allowImportingTsExtensions, erasableSyntaxOnly, module, noEmit, noUnusedLocals, noUnusedParameters, skipLibCheck (+5 more)

### Community 42 - "using-git-worktrees skill"
Cohesion: 0.24
Nodes (10): worktree-isolated-feature behaviour grader (llm), worktree-isolated-feature skill-fired grader (tool_used Skill), Eval case worktree-isolated-feature (gate), using-git-worktrees skill, using-git-worktrees skill, Verify worktree directory is git-ignored, Verify clean test baseline, Detect existing isolation (GIT_DIR vs GIT_COMMON) (+2 more)

### Community 43 - "Requesting Code Review Skill"
Cohesion: 0.22
Nodes (6): Output: Findings and verdict in reply, Stage: Review (requesting-code-review / ponytail-review), code-reviewer prompt, Requesting Code Review Skill, code-reviewer.md (reviewer prompt template), Final whole-branch review

### Community 44 - "ui-ux-pro-max skill (reasoning_contract.py)"
Cohesion: 0.19
Nodes (5): json.sh script, apply_decision_rules(), _object_without_duplicates(), parse_decision_rules(), _validate_action()

### Community 45 - "2026-10-24-drift-prevention-design.md"
Cohesion: 0.23
Nodes (11): Docs that name a changed file (review item 4), Repo map build and publish pipeline, Drift Prevention Implementation Plan, name_lines() in refresh-graph.py, Observations #0035 and #0036 (drift gaps), Review focus edge cases (spaces, non-ASCII names, no manifest, missing community), Task 1: pre-push names graphify-out files (#0036), Task 2: pre-push review gets docs that name a changed file (+3 more)

### Community 46 - "Audit remediation implementation plan (2026-10-24)"
Cohesion: 0.23
Nodes (7): Audit remediation implementation plan (2026-10-24), Owner decisions Q1-Q6, Audit findings table (H/S/O/D/T IDs), Task 12: workflow contract and budgets (D5, D6, D9, D10), Task 16: CI (H17, T15a), hooks/contract.md workflow contract, finishing-a-development-branch skill

### Community 47 - "terse skill"
Cohesion: 0.20
Nodes (5): terse-index-error behaviour grader (llm), terse-index-error skill-fired grader (tool_used Skill), Eval case terse-index-error (known-gap), terse skill, terse skill

### Community 48 - "Default workflow stages table"
Cohesion: 0.21
Nodes (6): Default workflow stages table, Output: Code + tests; Skipped (ponytail) in task_plan.md, Stage: Implement each task, ponytail skill, ## Skipped (ponytail) section, test-repo-map.sh script

### Community 49 - "core.hooksPath .githooks pre-push"
Cohesion: 0.18
Nodes (11): core.hooksPath .githooks pre-push, graphify --update refresh, Pre-push Claude Code review of unpushed commits (skipped without Claude Code, login or base), Pre-push review names graphify-out files without showing them, Stale graph stops push (test-refresh-graph.sh in the pre-push hook), status() mode (manifest ast_hash MD5, added-file detection, no graphify), Task 4: refresh-graph.py status, CI fails on stale graph, Fast pre-commit hook (Task 1) (+3 more)

### Community 50 - "Task 2: drift checks and eval cases (T1, T6-T8, T10, T13, T14, T16)"
Cohesion: 0.20
Nodes (10): Task 2: drift checks and eval cases (T1, T6-T8, T10, T13, T14, T16), Grader: over-engineered verdict with 'What this change does:' opening and Verdict line, Grader: ponytail-review skill fired, eval case: ponytail-review-verdict (Over-engineered AdderFactory), uiux-accessible-login behaviour grader (llm), uiux-accessible-login skill-fired grader (tool_used Skill), Eval case uiux-accessible-login (gate), ui-ux-pro-max skill (+2 more)

### Community 51 - "subagent-driven-development skill (SKILL.md)"
Cohesion: 0.31
Nodes (9): Scoped Re-Review Prompt Template, Task reviewer inputs: template, brief, report, review package, SDD Fix Loop, Scoped re-review per fix round, subagent-driven-development skill, Per-task loop: implementer, review, fix loop, Task Reviewer Prompt Template, Claude Code tool notes (+1 more)

### Community 52 - "planning-with-files skill (init-session.sh)"
Cohesion: 0.35
Nodes (10): apply_v3_mode(), copy_template(), create_files_in(), inherit_root_mode(), print_v3_mode_status(), init-session.sh script, short_uuid(), slugify() (+2 more)

### Community 53 - "planning-with-files skill (plan-paths.sh)"
Cohesion: 0.27
Nodes (7): canonicalize(), is_windowsapps_path(), is_within_root(), norm_slashes(), pwf_project_root(), plan-paths.sh script, trusted_python()

### Community 54 - "Security Audit 2 Remediation Implementation Plan"
Cohesion: 0.22
Nodes (10): Pinned tool versions (versions in config/config.json), Runtime requirements (bash, git, Python 3.8+, Node 22.18+), Integrity hashes on CDN scripts (Task 6), Security Audit 2 Remediation Implementation Plan, excludeNewer freeze of graphifyy dependency resolution, Git hooks never install packages (npm ci stop), refuse_symlink helper (never write through a symlink), shq shell quoting for code-graph Copy button (+2 more)

### Community 55 - "Settings (environment variables)"
Cohesion: 0.29
Nodes (10): Settings (environment variables), PWF_OBSERVE_CLONE, PWF_OBSERVE_REMOTE, PWF_TRUSTED_PYTHON, Task 6: observation log sync and session start (H1, H5-H7, H12, H14, H16, T4), Output: Observation log files, Stage: Any multi-step task, PLANNING_DISABLED (+2 more)

### Community 56 - "test-plan-dir.sh"
Cohesion: 0.31
Nodes (8): Task 4: plan creation and ledger scripts (S4, S6, S9, S11, S14, S17), resolve_plan_dir(), sanitize_agent(), ledger-append.sh script, usage(), utf8_trim_incomplete(), json_escape(), test-ledger.sh script

### Community 57 - "executing-plans skill"
Cohesion: 0.27
Nodes (10): Output: Commits per task; SDD ledger, Stage: Execute tasks, executing-plans example workflow, executing-plans skill, references/example-workflow.md, Run ledger (completion lines, rulings, deferred minors), Pre-flight scan of shared interfaces between tasks, scripts/task-done (runs tests, appends completion line) (+2 more)

### Community 58 - "phase-status.sh"
Cohesion: 0.33
Nodes (8): acquire_lock(), claim_lock_owner(), do_write(), resolve_plan_file(), rewrite(), phase-status.sh script, usage(), pwf_resolve()

### Community 59 - "planning-with-files skill (plan-doctor.sh)"
Cohesion: 0.33
Nodes (8): fail(), info(), ok(), plan-doctor.sh script, warn(), resolve_from_env(), resolve_open_plan(), resolve-plan-dir.sh script

### Community 60 - "2026-10-24-security-remediation-design.md"
Cohesion: 0.22
Nodes (9): Diff is data: steering text is a blocking finding (review item 6), Security audit remediation plan (2026-10-24), --auto warning for model-written checks (Task 2), Deny claude-code worker writes to hooks folder (Task 3), Review treats diff as data (Task 7), Drop add_repo pre-approval, deny secret reads (Task 4), Tracked plan named, not injected (Task 5), .claude/settings.json (denied plugins, connectors, PWF_OBSERVE_REMOTE, graphify SessionStart install) (+1 more)

### Community 61 - "Skill format standard design spec"
Cohesion: 0.22
Nodes (8): Caveman integration design spec, Orchestrator terse cost experiment, REA analysis of caveman hooks, Skill format standard design spec, Inventory, map, compare method, Skill body sections: Rules, Method, Check, Red flags, Files, Standalone orchestrator (LangGraph.js), Orchestrator baseline (orchestrator/baseline/run.sh)

### Community 62 - "receiving-code-review skill"
Cohesion: 0.22
Nodes (5): Grader: weighs suggestions on merit, Grader: receiving-code-review skill fired, eval case: receiving-review-feedback (Reviewer says Redis and try/except), skill: receiving-code-review, Receiving Code Review Skill

### Community 63 - "planning-with-files skill (attest-plan.sh)"
Cohesion: 0.36
Nodes (8): compute_hash(), resolve_from_slug_cwd(), resolve_plan_file(), attest-plan.sh script, usage_error(), attestation_path(), plan_sha256(), slug_is_valid()

### Community 64 - "install.md"
Cohesion: 0.29
Nodes (7): config/install.md install steps, Windows native symlinks (MSYS=winsymlinks:nativestrict), Codex hooks trust (/hooks; on by default from Codex 0.162), install-cursor.sh (Cursor installer), Install template placeholders ({repo}, {name}, {folder}), install-cursor.sh needs python3 on PATH, Install steps (Claude Code, Codex, Cursor)

### Community 65 - "marketplace.json"
Cohesion: 0.25
Nodes (7): description, name, owner, name, url, plugins, $schema

### Community 66 - "plans-dir"
Cohesion: 0.29
Nodes (5): PWF_PLANS_ROOT, Output: docs/plans/YYYY-MM-DD-feature-name.md, Stage: Implementation plan, Plan save path docs/plans/YYYY-MM-DD-<feature-name>.md, test-plans-dir.sh script

### Community 67 - "ui-ux-pro-max skill (quick-reference.md)"
Cohesion: 0.25
Nodes (4): Pro rules and pre-delivery checklist, Quick Reference full rule set, Pre-delivery checklists (app UI pro-rules, web UI --design-system), Before Delivering App UI checks (projects:ui-ux-pro-max)

### Community 68 - "review.md"
Cohesion: 0.33
Nodes (7): Pre-push review prompt (.githooks/review.md), Blocking finding: bug, security problem, broken AGENTS.md rule, untested logic, contradicted claim, Nit finding (style, naming, non-blocking), No missing plugin.version bump findings (review item 5), Review output shape (Ready to push / Needs changes, findings, verdict), Review verdict line (VERDICT: BLOCK / VERDICT: PASS), Task 1: pre-push hook (H2, H3, H4)

### Community 69 - "sdd-dispatch-per-task eval"
Cohesion: 0.38
Nodes (6): sdd-dispatch-per-task case config, sdd-dispatch-per-task behaviour grader (llm), sdd-dispatch-per-task skill-fired grader (tool_used Skill), Eval case sdd-dispatch-per-task (known-gap), scaffold.sh script, subagent-driven-development skill

### Community 70 - "superpowers-harness-tools eval"
Cohesion: 0.38
Nodes (5): Behaviour grader (llm): spawn_agent with fork_turns none, Codex spawn_agent with fork_turns: none for clean child context, Skill-fired grader: using-superpowers skill invoked, Eval case superpowers-harness-tools (Codex subagent call), using-superpowers SKILL

### Community 71 - "observe-sync.sh"
Cohesion: 0.62
Nodes (6): branch(), conflicts(), info_add(), same_origin(), observe-sync.sh script, warn()

### Community 72 - "Orchestrator"
Cohesion: 0.29
Nodes (7): dependencies, langchain, @langchain/core, @langchain/langgraph, @langchain/langgraph-checkpoint-sqlite, @langchain/ollama, zod

### Community 73 - "README.md (root)"
Cohesion: 0.40
Nodes (6): AGENTS.md (Working on this repo), Task 15: README, AGENTS.md and evals README (D7, D12, D14-D16), README.md (Projects plugin), Remove separately installed plugins before install, A first session (workflow walkthrough), Workflow contract (hooks/contract.md)

### Community 74 - "2026-10-15-langgraph-orchestrator-design.md"
Cohesion: 0.33
Nodes (6): LangGraph orchestrator design spec, SqliteSaver checkpointer, Workflow contract as a graph, Verification is code (verify command per task), debugging root-cause behaviour grader, systematic-debugging skill

### Community 75 - "Eval prompt: settings.ini to settings.toml multi-session migration"
Cohesion: 0.33
Nodes (6): Behaviour grader: on-disk task plan, findings and progress files, Skill-fired grader: planning-with-files, Eval prompt: settings.ini to settings.toml multi-session migration, Behaviour grader: inline, task order, test first, no check-in, Skill-fired grader: executing-plans, Eval prompt: approved two-task plan, implement inline

### Community 76 - "refresh-graph.py"
Cohesion: 0.33
Nodes (3): main_node(), anchor(), spine_links()

### Community 77 - "ui-ux-pro-max skill (core.py)"
Cohesion: 0.33
Nodes (3): _exact_row_identity(), _row_identities(), _style_identity()

### Community 78 - "test-observe-sync.sh"
Cohesion: 0.40
Nodes (5): PWF_OBSERVE_CLONE, PWF_OBSERVE_REMOTE, PWF_OBSERVE_ROOT, rw(), test-observe-sync.sh script

### Community 79 - "planning-with-files skill (list-plans.sh)"
Cohesion: 0.80
Nodes (4): list_plans(), root_error(), list-plans.sh script, verify_root()

### Community 80 - "brainstorming-before-building eval"
Cohesion: 0.67
Nodes (4): brainstorming behaviour grader, brainstorming skill-fired grader, eval case: brainstorming-before-building (Vague dashboard request), brainstorming skill

## Ambiguous Edges - Review These
- `brainstorming skill` → `Eval case dispatch-isolated-env (known-gap)`  [AMBIGUOUS]
  evals/dispatch-isolated-env/prompt.md · relation: conceptually_related_to

## Knowledge Gaps
- **117 isolated node(s):** `PWF_OBSERVE_ROOT`, `@langchain/core`, `@langchain/ollama`, `@types/node`, `typescript` (+112 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 430 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **2 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `test-driven-development skill` connect `README.md` to `task-observer skill`, `systematic-debugging skill`, `refresh-graph.py (merge and status)`, `UI/UX search data (CSV)`, `settings.json`, `ponytail-audit skill`, `Orchestrator graph tests`, `repo-map.py`, `orchestrator/package.json`, `lib.bash`, `writing-plans skill`, `brainstorming skill`, `Task Plan Template`, `sync-config.py`, `subagent-driven-development skill (implementer-prompt.md)`, `Orchestrator (cli.ts)`, `test-ui-ux.sh`, `Graders skill-fired and behaviour`, `observe.sh`, `test-plan-select.sh`, `evals/README.md`, `pre-push`, `sdd-workspace`, `docs/README.md`, `test-drift.sh`, `planning-with-files skill`, `shortcut: comment convention`, `test-driven-development skill (writing-good-tests.md)`, `AGENTS.md`, `using-git-worktrees skill`, `Requesting Code Review Skill`, `ui-ux-pro-max skill (reasoning_contract.py)`, `2026-10-24-drift-prevention-design.md`, `Audit remediation implementation plan (2026-10-24)`, `terse skill`, `Default workflow stages table`, `core.hooksPath .githooks pre-push`, `Task 2: drift checks and eval cases (T1, T6-T8, T10, T13, T14, T16)`, `subagent-driven-development skill (SKILL.md)`, `Security Audit 2 Remediation Implementation Plan`, `Settings (environment variables)`, `test-plan-dir.sh`, `executing-plans skill`, `2026-10-24-security-remediation-design.md`, `receiving-code-review skill`, `install.md`, `marketplace.json`, `plans-dir`, `review.md`, `sdd-dispatch-per-task eval`, `superpowers-harness-tools eval`, `observe-sync.sh`, `README.md (root)`, `test-observe-sync.sh`?**
  _High betweenness centrality (0.520) - this node is a cross-community bridge._
- **Are the 2 inferred relationships involving `test-driven-development skill` (e.g. with `Eval case tdd-tests-for-working-code (known-gap)` and `Task structure with Files, Interfaces, TDD steps`) actually correct?**
  _`test-driven-development skill` has 2 INFERRED edges - model-reasoned connections that need verification._
- **What connects `PWF_OBSERVE_ROOT`, `@langchain/core`, `@langchain/ollama` to the rest of the system?**
  _117 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `task-observer skill` be split into smaller, more focused modules?**
  _Cohesion score 0.059322033898305086 - nodes in this community are weakly interconnected._
- **Why does `ui-ux-pro-max upstream (Next Level Builder)` connect `UI/UX search data (CSV)` to `Design system generator`, `ui-ux-pro-max skill (quick-reference.md)`, `README.md`, `UI/UX CSV search functions`, `ui-ux-pro-max skill (reasoning_contract.py)`, `Task 2: drift checks and eval cases (T1, T6-T8, T10, T13, T14, T16)`, `test-ui-ux.sh`, `pre-push`?**
  _High betweenness centrality (0.101) - this node is a cross-community bridge._
- **Are the 21 inferred relationships involving `Graders skill-fired and behaviour` (e.g. with `dispatch-isolated-env behaviour grader (llm)` and `dispatch-isolated-env skill-fired grader (tool_used Skill)`) actually correct?**
  _`Graders skill-fired and behaviour` has 21 INFERRED edges - model-reasoned connections that need verification._

### Low-confidence Hints
_AMBIGUOUS edges — the extractor was unsure. Verify before acting on these._

- **What is the exact relationship between `brainstorming skill` and `Eval case dispatch-isolated-env (known-gap)`?**
  _Edge tagged AMBIGUOUS (relation: conceptually_related_to) - confidence is low._