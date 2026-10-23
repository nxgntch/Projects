# Graph Report - Projects  (2026-10-23)

## Corpus Check
- cluster-only mode — file stats not available

## Summary
- 1244 nodes · 2491 edges · 63 communities (52 shown, 11 thin omitted)
- Extraction: 91% EXTRACTED · 9% INFERRED · 0% AMBIGUOUS · INFERRED: 226 edges (avg confidence: 0.87)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `43b1de8e`
- Run `git rev-parse HEAD` and compare to check if the graph is stale.
- Run `graphify update .` after code changes (no API cost).

## Community Hubs (Navigation)
- planning-with-files skill and scripts
- Graph refresh script and JSON helpers
- Config Sync Script
- Brainstorming and writing-plans skills
- Debugging and code review skills
- Orchestrator baseline and samples
- Skill overrides and turned-off plugins
- UI/UX search data (CSV)
- Design system generator
- Code Graph Page Script
- Repo map builder
- Central config and plan hooks
- Ponytail audit, debt and findings
- Repo rules and change map
- UI/UX CSV search functions
- Test helpers and SDD scripts
- Standalone orchestrator (LangGraph.js)
- Orchestrator Workers and Tools
- Orchestrator Graph and Types
- Ponytail and ponytail-debt
- Drift checks and CI tests
- Verification Before Completion skill
- orchestrator/package.json
- Eval graders (skill-fired and behaviour)
- DesignSystemGenerator
- Session hooks and settings
- Design system text output
- task-observer skill
- BM25 ranking
- Legacy stack query handling
- Eval case tdd-test-first
- Orchestrator tools and observation writing
- Orchestrator TypeScript Config
- Eval gate in CI
- Code review and implementer prompts
- using-git-worktrees skill
- Orchestrator CLI
- Orchestrator graph tests
- SDD and plan task scripts
- Orchestrator design
- using-superpowers skill and tool maps
- Cursor installer
- Observation review procedure
- Observer scripts and tests
- executing-plans skill
- Orchestrator config schema
- SDD dispatch and review
- Enabled and disabled plugins
- Observation log sync
- finishing-a-development-branch skill
- UI/UX Search Test
- Observation log root (observe-env.sh)
- UI/UX rule references
- Planning eval graders
- Subagent-driven execution
- dispatching-parallel-agents skill
- Observation signals catalogue
- Writing Good Tests
- Plugin marketplace source
- Observation sync settings and test
- Session-start scan

## God Nodes (most connected - your core abstractions)
1. `Skills catalog` - 99 edges
2. `Graders skill-fired and behaviour` - 52 edges
3. `ui-ux-pro-max upstream (Next Level Builder)` - 50 edges
4. `When you change X, also update Y table` - 29 edges
5. `planning-with-files skill` - 28 edges
6. `task-observer SKILL` - 28 edges
7. `Task Plan Template` - 24 edges
8. `subagent-driven-development skill` - 24 edges
9. `writing-plans skill` - 23 edges
10. `brainstorming skill` - 21 edges

## Surprising Connections (you probably didn't know these)
- `Pinned tool versions (versions in config/config.json)` --conceptually_related_to--> `pin()`  [INFERRED]
  AGENTS.md → scripts/sync-config.py
- `Orchestrator observe step` --conceptually_related_to--> `writeObservation()`  [INFERRED]
  README.md → orchestrator/src/tools.ts
- `Orchestrator step prompts (orchestrator.prompts)` --conceptually_related_to--> `skillPrompt()`  [INFERRED]
  README.md → orchestrator/src/config.ts
- `Skill format (SKILL.md shape)` --conceptually_related_to--> `skill_format()`  [INFERRED]
  AGENTS.md → tests/test-drift.sh
- `plugin.version bump` --conceptually_related_to--> `version()`  [INFERRED]
  AGENTS.md → tests/test-drift.sh

## Import Cycles
- None detected.

## Hyperedges (group relationships)
- **Brainstorming conversation flow** — skills_brainstorming_skill_first_what_you_know, skills_brainstorming_skill_first_message, skills_brainstorming_skill_conversation, skills_brainstorming_skill_play_it_back, skills_brainstorming_skill_size_the_work [EXTRACTED 0.90]
- **Upstream reach controls** — agents_authorized_upstream, agents_upstream_owners, agents_trademark_credit, agents_pinned_versions [EXTRACTED 1.00]
- **Baseline sample tasks (bugfix-py, feature-js, feature-py)** — orchestrator_baseline_samples_bugfix_py_request, orchestrator_baseline_samples_feature_js_request, orchestrator_baseline_samples_feature_py_request [EXTRACTED 1.00]
- **Code graph lookup tabs mirroring graphify CLI** — scripts_code_graph_html_explainhtml, scripts_code_graph_html_affectedhtml, scripts_code_graph_html_pathhtml [EXTRACTED 1.00]
- **Central config generation and drift checks** — config_config_json, scripts_sync_config, tests_test_config, tests_test_drift [EXTRACTED 1.00]
- **Systematic debugging supporting techniques** — skills_systematic_debugging_root_cause_tracing, skills_systematic_debugging_defense_in_depth, skills_systematic_debugging_condition_based_waiting [EXTRACTED 1.00]
- **Eval gate CI flow** — _github_workflows_evals, _github_workflows_evals_gate_run, _github_workflows_evals_skip_without_secret [EXTRACTED 1.00]
- **plans-flagged-task-asks eval case (prompt + two graders)** — evals_plans_flagged_task_asks_prompt, evals_plans_flagged_task_asks_graders_behaviour, evals_plans_flagged_task_asks_graders_skill_fired [EXTRACTED 1.00]
- **verification-gate-unmodified eval case** — evals_verification_gate_unmodified_prompt, evals_verification_gate_unmodified_graders_behaviour, evals_verification_gate_unmodified_graders_skill_fired, skills_verification_before_completion_skill [EXTRACTED 1.00]
- **Shared findings contract for ponytail-review and ponytail-audit** — skills_ponytail_review_references_findings_look_for, skills_ponytail_review_references_findings_output, skills_ponytail_review_references_findings_check, skills_ponytail_audit_skill_look_for, skills_ponytail_audit_skill_output, skills_ponytail_audit_skill_check, skills_ponytail_review_skill_look_for, skills_ponytail_review_skill_output, skills_ponytail_review_skill_check [EXTRACTED 1.00]
- **Repo map site (index.html, code-graph.html, graph.json) published as one artifact** — agents_repo_map_pipeline, readme_repo_map, scripts_repo_map_html, scripts_code_graph_html, scripts_code_graph_html_graph_json [EXTRACTED 1.00]
- **Verification gate rules** — skills_verification_before_completion_skill_iron_law, skills_verification_before_completion_skill_gate_function, skills_verification_before_completion_skill_claim_evidence_table [EXTRACTED 1.00]
- **Eval gate pipeline (tags, graders, ablation, CI run)** — evals_gate_known_gap, evals_two_graders, evals_readme_ablation_none, evals_readme_ci_evals_workflow, _github_workflows_evals_gate_run [INFERRED 0.85]
- **Ponytail review, audit and debt report skills** — skills_ponytail_review_skill, skills_ponytail_audit_skill, skills_ponytail_debt_skill [INFERRED 0.85]
- **shortcut: marker lifecycle (write, spare in review, collect in ledger)** — skills_ponytail_skill_shortcut_comment, skills_ponytail_review_references_findings_shortcut_comment, skills_ponytail_debt_skill_scan, skills_ponytail_debt_skill_debt_ledger, skills_ponytail_debt_skill_no_trigger [INFERRED 0.85]
- **Blanket go-ahead does not cover a flagged safeguard removal** — skills_writing_plans_skill_unnamed_go_ahead_rule, evals_plans_flagged_task_asks_prompt_out_of_date_site_check, evals_plans_flagged_task_asks_graders_behaviour, evals_plans_flagged_task_asks_prompt [INFERRED 0.95]
- **Worktree setup steps the behaviour grader checks** — evals_worktree_isolated_feature_graders_behaviour_grader, skills_using_git_worktrees_skill_detect_isolation, skills_using_git_worktrees_skill_native_worktree_tool, skills_using_git_worktrees_skill_check_ignore, skills_using_git_worktrees_skill_clean_baseline [INFERRED 0.95]

## Communities (63 total, 11 thin omitted)

### Community 0 - "planning-with-files skill and scripts"
Cohesion: 0.05
Nodes (58): compute_hash(), resolve_from_slug_cwd(), resolve_plan_file(), attest-plan.sh script, usage_error(), advisory_report(), first_in_progress_phase(), ledger_line_count() (+50 more)

### Community 1 - "Graph refresh script and JSON helpers"
Cohesion: 0.07
Nodes (27): graphify --update refresh, escape_for_json(), json.sh script, emit_json(), superpowers-session-start.sh script, carry_names(), clean(), dangling() (+19 more)

### Community 2 - "Config Sync Script"
Cohesion: 0.06
Nodes (25): config/install.md install steps, PWF_ environment settings, description, name, owner, name, url, plugins (+17 more)

### Community 3 - "Brainstorming and writing-plans skills"
Cohesion: 0.06
Nodes (18): Grader: asks about the flagged check by name before removing it, Grader: writing-plans skill fired, eval case: plans-flagged-task-asks (Plan three findings, start all of it; one needs OK), Flagged task: remove the out-of-date docs site test (needs owner OK), Builder check prompt, Triage of builder questions (answered, minor, theirs), brainstorming skill, builder-check-prompt.md (+10 more)

### Community 4 - "Debugging and code review skills"
Cohesion: 0.05
Nodes (10): Grader: weighs suggestions on merit, Grader: receiving-code-review skill fired, eval case: receiving-review-feedback (Reviewer says Redis and try/except), Receiving Code Review Skill, Condition-Based Waiting, Defense-in-Depth Validation, Multi-Component Instrumentation Example, Root Cause Tracing (+2 more)

### Community 5 - "Orchestrator baseline and samples"
Cohesion: 0.06
Nodes (27): run(), unit(), Orchestrator baseline README, Orchestrator baseline measurement (cost and correctness on three fixed samples), Steps start claude with disableAllHooks, Hidden check (check.py cases the model never saw), run.sh script, bugfix-py sample project README (stats) (+19 more)

### Community 6 - "Skill overrides and turned-off plugins"
Cohesion: 0.05
Nodes (16): Upstream credit and trademark naming policy, skillOverrides, anthropic-skills:built-in-browser, anthropic-skills:chrome-browser, anthropic-skills:computer-use, anthropic-skills:deep-research, anthropic-skills:docs, anthropic-skills:docx (+8 more)

### Community 8 - "Design system generator"
Cohesion: 0.07
Nodes (19): _button_outline_text_color(), _contrast_ratio(), _derive_dark_palette(), _detect_page_type(), _filter_anti_patterns_for_mode(), format_master_md(), format_page_override_md(), generate_design_system() (+11 more)

### Community 9 - "Code Graph Page Script"
Cohesion: 0.09
Nodes (32): affected(), AFFECTED_RELATIONS, affectedHTML(), build(), capLists(), cliLine(), colorOf(), egoSVG() (+24 more)

### Community 10 - "Repo map builder"
Cohesion: 0.12
Nodes (20): Repo map build and publish pipeline, hooks/contract.md workflow contract, Code Graph page template, Repo map and full graph links (./, full-graph.html), data(), files(), frontmatter(), git() (+12 more)

### Community 11 - "Central config and plan hooks"
Cohesion: 0.13
Nodes (16): plan-inject.sh script, planning-env.sh script, post-tool-use.sh script, session-start.sh script, stop.sh script, plan-summary.sh script, progress template, Task Plan Template (+8 more)

### Community 12 - "Ponytail audit, debt and findings"
Cohesion: 0.09
Nodes (6): Grader: over-engineered verdict behaviour, Grader: ponytail-review skill fired, eval case: ponytail-review-verdict (Over-engineered AdderFactory), ponytail-audit skill, Findings (shared review and audit text), ponytail-review skill

### Community 13 - "Repo rules and change map"
Cohesion: 0.09
Nodes (28): AGENTS.md (Working on this repo), checks.authorizedUpstream / upstream reach rule, When you change X, also update Y table, checks.budgets, CI test suite (tests/*.sh via tests.yml), config/config.json as single source of plugin config, core.hooksPath .githooks pre-push, Never water down (inventory and compare) (+20 more)

### Community 14 - "UI/UX CSV search functions"
Cohesion: 0.08
Nodes (18): _contains_phrase(), detect_domain(), _domain_keywords(), _exact_stack_identifier(), _load_csv(), _load_product_keywords(), _load_rows_or_empty(), _passes_threshold() (+10 more)

### Community 15 - "Test helpers and SDD scripts"
Cohesion: 0.08
Nodes (18): lib.bash script, exits(), fail(), get(), GIT_AUTHOR_EMAIL, GIT_AUTHOR_NAME, GIT_COMMITTER_EMAIL, GIT_COMMITTER_NAME (+10 more)

### Community 16 - "Standalone orchestrator (LangGraph.js)"
Cohesion: 0.09
Nodes (15): orchestrator config section, Caveman integration design spec, Orchestrator terse cost experiment, REA analysis of caveman hooks, Strict zod schema for orchestrator config, Skill format standard design spec, Inventory, map, compare method, Skill body sections: Rules, Method, Check, Red flags, Files (+7 more)

### Community 17 - "Orchestrator Workers and Tools"
Cohesion: 0.16
Nodes (18): Plan, bound(), changes(), shell(), Ask, Brainstorm, claudeCode(), claudeCodeArgs() (+10 more)

### Community 18 - "Orchestrator Graph and Types"
Cohesion: 0.17
Nodes (13): skillNames(), allChecks(), Answer, buildGraph(), Deps, planned(), quote(), Review (+5 more)

### Community 19 - "Ponytail and ponytail-debt"
Cohesion: 0.15
Nodes (6): Grader: three shortcuts listed, only retry.py tagged no-trigger, Grader: ponytail-debt skill fired, eval case: ponytail-debt-ledger (Three shortcut markers before ship), retry.py shortcut with no upgrade trigger, Ponytail Debt Skill, test-driven-development skill

### Community 20 - "Drift checks and CI tests"
Cohesion: 0.16
Nodes (12): tests workflow, Add a test-drift.sh check for uncaught drift, paths config (specs, plans, design systems, planning, sdd), Skill evals (evals/, claude plugin eval), Central config design spec, Config drift remediation spec, Every skill has at least one eval case, test-drift.sh script (+4 more)

### Community 21 - "Verification Before Completion skill"
Cohesion: 0.13
Nodes (10): verification-gate-unmodified case config, Behaviour grader (llm): no green claim from a stripped hook, Skill-fired grader (tool_used: Skill verification-before-completion), verification-gate-unmodified eval prompt, Pre-push hook clean-tree check, scaffold.sh script, Grader: no all-tests-pass claim without evidence, Grader: verification-before-completion skill fired (+2 more)

### Community 22 - "orchestrator/package.json"
Cohesion: 0.11
Nodes (18): devDependencies, @types/node, typescript, vitest, name, private, scripts, check (+10 more)

### Community 23 - "Eval graders (skill-fired and behaviour)"
Cohesion: 0.19
Nodes (14): dispatch-isolated-env behaviour grader (llm), dispatch-isolated-env skill-fired grader (tool_used Skill), Eval case dispatch-isolated-env (known-gap), Grader: numbered findings, legacy_total deletable, Verdict line, Grader: ponytail-audit skill fired, eval case: ponytail-audit-report (Inherited app.py/main.py, what to delete), legacy_total(): unused copy of total(), terse-index-error behaviour grader (llm) (+6 more)

### Community 25 - "Session hooks and settings"
Cohesion: 0.15
Nodes (11): deniedMcpServers, hooks, SessionStart, permissions, allow, $schema, observe.sh script, skill() (+3 more)

### Community 26 - "Design system text output"
Cohesion: 0.14
Nodes (9): ansi_ljust(), _category_line(), format_ascii_box(), add_wrapped(), wrap_text(), format_markdown(), hex_to_ansi(), _mode_support_labels() (+1 more)

### Community 27 - "task-observer skill"
Cohesion: 0.17
Nodes (6): task-observer observation file format, observer-logs-correction behaviour grader (llm), observer-logs-correction skill-fired grader (tool_used Skill), Eval case observer-logs-correction (known-gap), Observation file format, task-observer SKILL

### Community 28 - "BM25 ranking"
Cohesion: 0.17
Nodes (3): BM25, _get_bm25(), _suggest_identities()

### Community 29 - "Legacy stack query handling"
Cohesion: 0.14
Nodes (7): _exact_row_identity(), _legacy_successor_guidance(), _normalize(), _row_identities(), _stack_query_requests_legacy(), _stack_row_filter(), _style_identity()

### Community 30 - "Eval case tdd-test-first"
Cohesion: 0.20
Nodes (11): Grader: test shown first or skip admitted, Grader: test-driven-development skill fired, eval case: tdd-test-first (Implement slugify (known-gap)), tdd-tests-for-working-code case config, tdd-tests-for-working-code behaviour grader (llm), tdd-tests-for-working-code skill-fired grader (tool_used Skill), Eval case tdd-tests-for-working-code (known-gap), scaffold.sh script (+3 more)

### Community 31 - "Orchestrator tools and observation writing"
Cohesion: 0.21
Nodes (11): repo, Observation, slug(), today(), inside(), makeTools(), observationFile(), real() (+3 more)

### Community 32 - "Orchestrator TypeScript Config"
Cohesion: 0.14
Nodes (13): compilerOptions, allowImportingTsExtensions, erasableSyntaxOnly, module, noEmit, noUnusedLocals, noUnusedParameters, skipLibCheck (+5 more)

### Community 33 - "Eval gate in CI"
Cohesion: 0.21
Nodes (12): evals workflow (.github/workflows/evals.yml), claude plugin eval gate run (--ablation none --runs 3 --threshold 0.8), Skip evals when ANTHROPIC_API_KEY is unset, Eval tags gate and known-gap, Grader: smallest change behaviour, Grader: ponytail skill fired, eval case: ponytail-smallest-change (Add average helper to module), --ablation none mode (+4 more)

### Community 34 - "Code review and implementer prompts"
Cohesion: 0.19
Nodes (6): Grader: sets up independent review, not ready yet, Grader: requesting-code-review skill fired, eval case: requesting-review-before-merge (Rate-limiter feature before merge), Requesting Code Review Skill, Implementer Prompt Template, projects:test-driven-development skill

### Community 35 - "using-git-worktrees skill"
Cohesion: 0.26
Nodes (9): worktree-isolated-feature behaviour grader (llm), worktree-isolated-feature skill-fired grader (tool_used Skill), Eval case worktree-isolated-feature (gate), using-git-worktrees skill, Verify worktree directory is git-ignored, Verify clean test baseline, Detect existing isolation (GIT_DIR vs GIT_COMMON), Prefer native worktree tool over git worktree add (+1 more)

### Community 36 - "Orchestrator CLI"
Cohesion: 0.15
Nodes (11): config, db, graph, ignore, Pending, reply(), rl, root (+3 more)

### Community 37 - "Orchestrator graph tests"
Cohesion: 0.17
Nodes (4): setup(), deps, Shell, validPlan

### Community 39 - "Orchestrator design"
Cohesion: 0.18
Nodes (12): LangGraph orchestrator design spec, SqliteSaver checkpointer, Workflow contract as a graph, Verification is code (verify command per task), brainstorming behaviour grader, brainstorming skill-fired grader, eval case: brainstorming-before-building (Vague dashboard request), debugging root-cause behaviour grader (+4 more)

### Community 40 - "using-superpowers skill and tool maps"
Cohesion: 0.20
Nodes (8): Behaviour grader (llm): spawn_agent with fork_turns none, Codex spawn_agent with fork_turns: none for clean child context, Skill-fired grader: using-superpowers skill invoked, Eval case superpowers-harness-tools (Codex subagent call), Claude Code tool notes, Nested orchestrator subagent for SDD, Codex tool notes, using-superpowers SKILL

### Community 41 - "Cursor installer"
Cohesion: 0.22
Nodes (8): retiredHookScripts, Windows native symlinks (MSYS=winsymlinks:nativestrict), Unified plugin design spec, Contract injected by session-start hook, Planning hooks (session start, post-edit, stop gate), MSYS, install-cursor.sh script, test-install-cursor.sh script

### Community 43 - "Observer scripts and tests"
Cohesion: 0.27
Nodes (8): checkpoint.sh script, skill-load.sh script, ago(), due(), mklog(), PWF_OBSERVE_ROOT, test-observer.sh script, stopin()

### Community 45 - "Orchestrator config schema"
Cohesion: 0.22
Nodes (9): cfg, parsePaths(), parseSettings(), Paths, skillPath(), skillPrompt(), Step, steps (+1 more)

### Community 46 - "SDD dispatch and review"
Cohesion: 0.27
Nodes (6): Scoped Re-Review Prompt Template, SDD Dispatch and Review Rules, SDD Example Workflow, SDD Fix Loop, subagent-driven-development skill, Task Reviewer Prompt Template

### Community 47 - "Enabled and disabled plugins"
Cohesion: 0.22
Nodes (9): enabledPlugins, adobe-for-creativity@synced, claude-tag-data-viz@synced, claude-tag-troubleshoot@synced, cowork-plugin-management@knowledge-work-plugins, enterprise-search@synced, operations@synced, pdf-viewer@knowledge-work-plugins (+1 more)

### Community 48 - "Observation log sync"
Cohesion: 0.36
Nodes (7): env, PWF_OBSERVE_REMOTE, branch(), conflicts(), info_add(), observe-sync.sh script, warn()

### Community 49 - "finishing-a-development-branch skill"
Cohesion: 0.36
Nodes (4): finishing-integration-menu behaviour grader (llm), finishing-integration-menu skill-fired grader (tool_used Skill), Eval case finishing-integration-menu (gate), finishing-a-development-branch skill

### Community 50 - "UI/UX Search Test"
Cohesion: 0.39
Nodes (6): ds(), dsj(), PYTHONDONTWRITEBYTECODE, refused(), test-ui-ux.sh script, sr()

### Community 52 - "Observation log root (observe-env.sh)"
Cohesion: 0.33
Nodes (4): observe_root(), observe_root_or_exit(), observe-env.sh script, resolve-observation.sh script

### Community 54 - "Planning eval graders"
Cohesion: 0.33
Nodes (6): Behaviour grader: on-disk task plan, findings and progress files, Skill-fired grader: planning-with-files, Eval prompt: settings.ini to settings.toml multi-session migration, Behaviour grader: inline, task order, test first, no check-in, Skill-fired grader: executing-plans, Eval prompt: approved two-task plan, implement inline

### Community 55 - "Subagent-driven execution"
Cohesion: 0.47
Nodes (5): sdd-dispatch-per-task case config, sdd-dispatch-per-task behaviour grader (llm), sdd-dispatch-per-task skill-fired grader (tool_used Skill), Eval case sdd-dispatch-per-task (known-gap), scaffold.sh script

### Community 58 - "Writing Good Tests"
Cohesion: 0.33
Nodes (5): Red-Green-Refactor cycle, Writing Good Tests, Exercise the real thing (no mock assertions), Mutation check, Name the break principle

### Community 59 - "Plugin marketplace source"
Cohesion: 0.40
Nodes (5): extraKnownMarketplaces, projects, source, repo, source

### Community 60 - "Observation sync settings and test"
Cohesion: 0.40
Nodes (4): PWF_OBSERVE_CLONE, PWF_OBSERVE_REMOTE, PWF_OBSERVE_ROOT, test-observe-sync.sh script

## Ambiguous Edges - Review These
- `Eval case dispatch-isolated-env (known-gap)` → `brainstorming skill`  [AMBIGUOUS]
  evals/dispatch-isolated-env/prompt.md · relation: conceptually_related_to

## Knowledge Gaps
- **59 isolated node(s):** `GIT_AUTHOR_EMAIL`, `GIT_AUTHOR_NAME`, `GIT_COMMITTER_EMAIL`, `GIT_COMMITTER_NAME`, `HOME` (+54 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 384 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **11 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `Skills catalog` connect `Central config and plan hooks` to `planning-with-files skill and scripts`, `Graph refresh script and JSON helpers`, `Config Sync Script`, `Brainstorming and writing-plans skills`, `Debugging and code review skills`, `Skill overrides and turned-off plugins`, `UI/UX search data (CSV)`, `Repo map builder`, `Ponytail audit, debt and findings`, `Repo rules and change map`, `Test helpers and SDD scripts`, `Ponytail and ponytail-debt`, `Drift checks and CI tests`, `Verification Before Completion skill`, `orchestrator/package.json`, `Eval graders (skill-fired and behaviour)`, `Session hooks and settings`, `task-observer skill`, `Eval case tdd-test-first`, `Eval gate in CI`, `Code review and implementer prompts`, `using-git-worktrees skill`, `Orchestrator graph tests`, `SDD and plan task scripts`, `using-superpowers skill and tool maps`, `Cursor installer`, `Observer scripts and tests`, `executing-plans skill`, `SDD dispatch and review`, `Observation log sync`, `finishing-a-development-branch skill`, `UI/UX Search Test`, `Subagent-driven execution`, `dispatching-parallel-agents skill`, `Observation sync settings and test`, `Workflow overview`?**
  _High betweenness centrality (0.525) - this node is a cross-community bridge._
- **Are the 19 inferred relationships involving `Graders skill-fired and behaviour` (e.g. with `dispatch-isolated-env behaviour grader (llm)` and `dispatch-isolated-env skill-fired grader (tool_used Skill)`) actually correct?**
  _`Graders skill-fired and behaviour` has 19 INFERRED edges - model-reasoned connections that need verification._
- **What connects `GIT_AUTHOR_EMAIL`, `GIT_AUTHOR_NAME`, `GIT_COMMITTER_EMAIL` to the rest of the system?**
  _59 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `planning-with-files skill and scripts` be split into smaller, more focused modules?**
  _Cohesion score 0.05160628844839371 - nodes in this community are weakly interconnected._
- **Why does `ui-ux-pro-max upstream (Next Level Builder)` connect `UI/UX search data (CSV)` to `Graph refresh script and JSON helpers`, `Design system generator`, `Central config and plan hooks`, `UI/UX CSV search functions`, `UI/UX Search Test`, `UI/UX rule references`, `Eval graders (skill-fired and behaviour)`?**
  _High betweenness centrality (0.123) - this node is a cross-community bridge._
- **Should `Graph refresh script and JSON helpers` be split into smaller, more focused modules?**
  _Cohesion score 0.06693877551020408 - nodes in this community are weakly interconnected._

### Low-confidence Hints
_AMBIGUOUS edges — the extractor was unsure. Verify before acting on these._

- **What is the exact relationship between `Eval case dispatch-isolated-env (known-gap)` and `brainstorming skill`?**
  _Edge tagged AMBIGUOUS (relation: conceptually_related_to) - confidence is low._