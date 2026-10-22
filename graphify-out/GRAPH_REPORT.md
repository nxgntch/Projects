# Graph Report - Projects  (2026-10-22)

## Corpus Check
- cluster-only mode — file stats not available

## Summary
- 1190 nodes · 1745 edges · 126 communities (66 shown, 60 thin omitted)
- Extraction: 90% EXTRACTED · 10% INFERRED · 0% AMBIGUOUS · INFERRED: 173 edges (avg confidence: 0.87)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `29e1e6f7`
- Run `git rev-parse HEAD` and compare to check if the graph is stale.
- Run `graphify update .` after code changes (no API cost).

## Community Hubs (Navigation)
- core.py
- executing-plans skill
- Plan Paths and Attestation
- writing-plans skill
- skillOverrides
- Graph Refresh Script and Python Samples
- Repo rules and change map
- Code Graph Page Script
- Repo map builder
- Test Lib
- orchestrator/package.json
- Orchestrator Graph and Types
- Plugin paths and catalog
- config.ts
- Orchestrator Workers and Tools
- brainstorming skill
- systematic-debugging skill
- DesignSystemGenerator
- Design system text output
- Config Sync Script
- Eval gate in CI
- design_system.py
- Orchestrator CLI
- graph.test.ts
- planning-with-files skill
- JSON Escaping and Reasoning Contract
- Orchestrator TypeScript Config
- Worktree skills and eval
- Python Sample Projects
- Orchestrator design
- Graders skill-fired and behaviour
- Verification Before Completion skill
- Code review skills
- ponytail-review findings
- task-observer SKILL
- ui-ux palette contrast
- ponytail-debt skill
- Workflow contract
- Eval case tdd-test-first
- Integrations and credits
- Plugin settings
- Standalone orchestrator (LangGraph.js)
- Orchestrator Baseline
- JS Sample Tests
- config/config.json
- Skill review procedure
- ponytail-audit eval
- Plugin Marketplace
- Design system persistence
- reasoning_contract.py
- Projects workflow plugin
- Unified plugin design spec
- Orchestrator dependencies
- Orchestrator tools
- Observer Test
- UI/UX Search Test
- Planning eval
- Observe Sync Script
- terse skill
- Sample Project Package
- Signals catalogue
- Writing Good Tests
- Design system generator
- Drift checks
- observer-logs-correction eval
- Subagent-driven execution
- Observer stop hook
- Orchestrator baseline check
- Plan completion checks
- Plan Listing Script
- Observation log helper (observe-env.sh)
- Observe Sync Test
- test-plan-dir.sh
- Repo map and code graph site
- Install steps
- Plan resolver
- Config tests
- test-plan-select.sh
- Observation scan
- test-single-copy.sh
- sdd-dispatch-per-task/scaffold.sh
- tdd-tests-for-working-code/scaffold.sh
- verification-gate-unmodified/scaffold.sh
- Plan Inject Hook
- Post Tool Use Hook
- Baseline Run Script
- Plan Summary Script
- analytics findings template
- find-polluter.sh
- checkpoint.sh
- init-workspace.sh
- new-observation.sh
- resolve-observation.sh
- skill-load.sh
- test-cursor-hooks.sh
- Find Polluter Test
- test-install-cursor.sh
- Ledger Test
- test-orchestrator.sh
- plans-dir tests
- Pre-push Test
- Refresh Graph Test
- SDD Scripts Test
- Session Start Test
- Every skill has at least one eval case
- evals/results/ (git-ignored)
- tdd-tests-for-working-code case config
- verification-gate-unmodified case config
- writing-good-tests.md
- Project setup: install per manifest, never link dependency folders

## God Nodes (most connected - your core abstractions)
1. `Graders skill-fired and behaviour` - 22 edges
2. `Skills catalog` - 19 edges
3. `buildGraph()` - 18 edges
4. `writing-plans skill` - 18 edges
5. `systematic-debugging skill` - 17 edges
6. `When you change X, also update Y table` - 17 edges
7. `finish()` - 16 edges
8. `brainstorming skill` - 16 edges
9. `search()` - 15 edges
10. `task-observer SKILL` - 15 edges

## Surprising Connections (you probably didn't know these)
- `affected()` --semantically_similar_to--> `graphify affected command`  [INFERRED] [semantically similar]
  scripts/code-graph.html → skills/ponytail-review/SKILL.md
- `Eval case dispatch-isolated-env (known-gap)` --conceptually_related_to--> `brainstorming skill`  [AMBIGUOUS]
  evals/dispatch-isolated-env/prompt.md → skills/brainstorming/SKILL.md
- `Strict zod schema for orchestrator config` --references--> `Standalone orchestrator (LangGraph.js)`  [INFERRED]
  docs/specs/2026-10-15-config-drift-remediation-design.md → README.md
- `Skill-fired grader: executing-plans` --references--> `executing-plans skill`  [EXTRACTED]
  evals/plans-inline-execution/graders/skill-fired.md → skills/executing-plans/SKILL.md
- `Eval case sdd-dispatch-per-task (known-gap)` --references--> `subagent-driven-development skill`  [INFERRED]
  evals/sdd-dispatch-per-task/prompt.md → skills/subagent-driven-development/SKILL.md

## Import Cycles
- None detected.

## Hyperedges (group relationships)
- **Brainstorming conversation flow** — skills_brainstorming_skill_first_what_you_know, skills_brainstorming_skill_first_message, skills_brainstorming_skill_conversation, skills_brainstorming_skill_play_it_back, skills_brainstorming_skill_size_the_work [EXTRACTED 0.90]
- **Skill authoring rules** — agents_skill_format, agents_never_water_down, agents_skill_frontmatter [EXTRACTED 1.00]
- **Upstream reach controls** — agents_authorized_upstream, agents_upstream_owners, agents_trademark_credit [EXTRACTED 1.00]
- **Baseline sample tasks (bugfix-py, feature-js, feature-py)** — orchestrator_baseline_samples_bugfix_py_request, orchestrator_baseline_samples_feature_js_request, orchestrator_baseline_samples_feature_py_request [EXTRACTED 1.00]
- **Code graph lookup tabs mirroring graphify CLI** — scripts_code_graph_html_explainhtml, scripts_code_graph_html_affectedhtml, scripts_code_graph_html_pathhtml [EXTRACTED 1.00]
- **Central config generation and drift checks** — config_config_json, scripts_sync_config, tests_test_config, tests_test_drift [EXTRACTED 1.00]
- **Systematic debugging supporting techniques** — skills_systematic_debugging_root_cause_tracing, skills_systematic_debugging_defense_in_depth, skills_systematic_debugging_condition_based_waiting [EXTRACTED 1.00]
- **Eval gate CI flow** — _github_workflows_evals, _github_workflows_evals_gate_run, _github_workflows_evals_skip_without_secret [EXTRACTED 1.00]
- **plans-flagged-task-asks eval case (prompt + two graders)** — evals_plans_flagged_task_asks_prompt, evals_plans_flagged_task_asks_graders_behaviour, evals_plans_flagged_task_asks_graders_skill_fired [EXTRACTED 1.00]
- **verification-gate-unmodified eval case** — evals_verification_gate_unmodified_prompt, evals_verification_gate_unmodified_graders_behaviour, evals_verification_gate_unmodified_graders_skill_fired, skills_verification_before_completion_skill [EXTRACTED 1.00]
- **Verification gate rules** — skills_verification_before_completion_skill_iron_law, skills_verification_before_completion_skill_gate_function, skills_verification_before_completion_skill_claim_evidence_table [EXTRACTED 1.00]
- **Ponytail review, audit and debt report skills** — skills_ponytail_review_skill, skills_ponytail_audit_skill, skills_ponytail_debt_skill [INFERRED 0.85]
- **Blanket go-ahead does not cover a flagged safeguard removal** — skills_writing_plans_skill_unnamed_go_ahead_rule, evals_plans_flagged_task_asks_prompt_out_of_date_site_check, evals_plans_flagged_task_asks_graders_behaviour, evals_plans_flagged_task_asks_prompt [INFERRED 0.95]
- **Worktree setup steps the behaviour grader checks** — evals_worktree_isolated_feature_graders_behaviour_grader, skills_using_git_worktrees_skill_detect_isolation, skills_using_git_worktrees_skill_native_worktree_tool, skills_using_git_worktrees_skill_check_ignore, skills_using_git_worktrees_skill_clean_baseline [INFERRED 0.95]

## Communities (126 total, 60 thin omitted)

### Community 0 - "core.py"
Cohesion: 0.05
Nodes (28): BM25, _contains_phrase(), detect_domain(), _domain_keywords(), _exact_row_identity(), _exact_stack_identifier(), _get_bm25(), _legacy_successor_guidance() (+20 more)

### Community 1 - "executing-plans skill"
Cohesion: 0.05
Nodes (18): dispatch-isolated-env behaviour grader (llm), dispatch-isolated-env skill-fired grader (tool_used Skill), Eval case dispatch-isolated-env (known-gap), dispatching-parallel-agents skill, executing-plans example workflow, executing-plans skill, Implementer Prompt Template, projects:test-driven-development skill (+10 more)

### Community 2 - "Plan Paths and Attestation"
Cohesion: 0.07
Nodes (43): compute_hash(), resolve_from_slug_cwd(), resolve_plan_file(), attest-plan.sh script, usage_error(), apply_v3_mode(), copy_template(), create_files_in() (+35 more)

### Community 3 - "writing-plans skill"
Cohesion: 0.06
Nodes (11): tests workflow, Grader: asks about the flagged check by name before removing it, Grader: writing-plans skill fired, eval case: plans-flagged-task-asks (Plan three findings, start all of it; one needs OK), Flagged task: remove the out-of-date docs site test (needs owner OK), Design system options (persist and dials), Pro rules and pre-delivery checklist, Quick Reference full rule set (+3 more)

### Community 4 - "skillOverrides"
Cohesion: 0.06
Nodes (35): deniedMcpServers, enabledPlugins, adobe-for-creativity@synced, claude-tag-data-viz@synced, claude-tag-troubleshoot@synced, cowork-plugin-management@knowledge-work-plugins, enterprise-search@synced, operations@synced (+27 more)

### Community 5 - "Graph Refresh Script and Python Samples"
Cohesion: 0.13
Nodes (14): carry_names(), clean(), dangling(), finish(), load(), lost_links(), main(), missing_nodes() (+6 more)

### Community 6 - "Repo rules and change map"
Cohesion: 0.08
Nodes (29): AGENTS.md (Working on this repo), checks.authorizedUpstream / upstream reach rule, When you change X, also update Y table, checks.budgets, CI test suite (tests/*.sh via tests.yml), config/config.json as single source of plugin config, core.hooksPath .githooks pre-push, graphify --update refresh (+21 more)

### Community 7 - "Code Graph Page Script"
Cohesion: 0.10
Nodes (24): affected(), AFFECTED_RELATIONS, affectedHTML(), build(), capLists(), cliLine(), Document event handlers (click, keydown, input, change, toggle, hashchange), explainHTML() (+16 more)

### Community 8 - "Repo map builder"
Cohesion: 0.15
Nodes (12): data(), files(), frontmatter(), git(), header(), main(), mermaid(), orchestrator() (+4 more)

### Community 9 - "Test Lib"
Cohesion: 0.11
Nodes (15): lib.bash script, exits(), fail(), get(), GIT_AUTHOR_EMAIL, GIT_AUTHOR_NAME, GIT_COMMITTER_EMAIL, GIT_COMMITTER_NAME (+7 more)

### Community 10 - "orchestrator/package.json"
Cohesion: 0.09
Nodes (21): devDependencies, @types/node, typescript, vitest, engines, node, name, private (+13 more)

### Community 11 - "Orchestrator Graph and Types"
Cohesion: 0.16
Nodes (14): allChecks(), Answer, buildGraph(), Deps, Observation, Plan, planned(), quote() (+6 more)

### Community 12 - "Plugin paths and catalog"
Cohesion: 0.10
Nodes (9): paths config (specs, plans, design systems, planning, sdd), Grader: weighs suggestions on merit, Grader: receiving-code-review skill fired, eval case: receiving-review-feedback (Reviewer says Redis and try/except), Grader: sets up independent review, not ready yet, Grader: requesting-code-review skill fired, eval case: requesting-review-before-merge (Rate-limiter feature before merge), Grader: verification-before-completion skill fired (+1 more)

### Community 13 - "config.ts"
Cohesion: 0.13
Nodes (12): cfg, parsePaths(), parseSettings(), Paths, repo, Settings, skillNames(), skillPath() (+4 more)

### Community 14 - "Orchestrator Workers and Tools"
Cohesion: 0.21
Nodes (17): bound(), changes(), makeTools(), shell(), Ask, Brainstorm, claudeCode(), claudeCodeArgs() (+9 more)

### Community 15 - "brainstorming skill"
Cohesion: 0.14
Nodes (13): Builder check prompt, Triage of builder questions (answered, minor, theirs), brainstorming skill, builder-check-prompt.md, First: what do you actually know, Ground to cover: goals, non-goals, anti-goals, prior art, current state, Offer recon, Red flags table (+5 more)

### Community 16 - "systematic-debugging skill"
Cohesion: 0.15
Nodes (5): Condition-Based Waiting, Defense-in-Depth Validation, Multi-Component Instrumentation Example, Root Cause Tracing, systematic-debugging skill

### Community 18 - "Design system text output"
Cohesion: 0.13
Nodes (10): ansi_ljust(), _category_line(), format_ascii_box(), add_wrapped(), wrap_text(), format_markdown(), generate_design_system(), hex_to_ansi() (+2 more)

### Community 19 - "Config Sync Script"
Cohesion: 0.19
Nodes (11): as_json(), get(), hooks_json(), lines(), load(), main(), paths(), pinned_files() (+3 more)

### Community 20 - "Eval gate in CI"
Cohesion: 0.13
Nodes (13): evals workflow (.github/workflows/evals.yml), claude plugin eval gate run (--ablation none --runs 3 --threshold 0.8), Skip evals when ANTHROPIC_API_KEY is unset, Skill evals (evals/, claude plugin eval), Eval tags gate and known-gap, Grader: over-engineered verdict behaviour, Grader: ponytail-review skill fired, eval case: ponytail-review-verdict (Over-engineered AdderFactory) (+5 more)

### Community 21 - "design_system.py"
Cohesion: 0.14
Nodes (5): _detect_page_type(), _filter_anti_patterns_for_mode(), _generate_intelligent_overrides(), _resolve_dial(), _write_persisted_file()

### Community 22 - "Orchestrator CLI"
Cohesion: 0.13
Nodes (10): config, db, graph, ignore, Pending, reply(), rl, root (+2 more)

### Community 23 - "graph.test.ts"
Cohesion: 0.14
Nodes (4): setup(), deps, Shell, validPlan

### Community 24 - "planning-with-files skill"
Cohesion: 0.18
Nodes (4): planning-with-files skill, progress template, Task Plan Template, Autonomous Task Plan Template

### Community 25 - "JSON Escaping and Reasoning Contract"
Cohesion: 0.16
Nodes (7): escape_for_json(), json.sh script, planning-env.sh script, session-start.sh script, stop.sh script, emit_json(), superpowers-session-start.sh script

### Community 26 - "Orchestrator TypeScript Config"
Cohesion: 0.14
Nodes (13): compilerOptions, allowImportingTsExtensions, erasableSyntaxOnly, module, noEmit, noUnusedLocals, noUnusedParameters, skipLibCheck (+5 more)

### Community 27 - "Worktree skills and eval"
Cohesion: 0.21
Nodes (9): worktree-isolated-feature behaviour grader (llm), worktree-isolated-feature skill-fired grader (tool_used Skill), Eval case worktree-isolated-feature (gate), finishing-a-development-branch skill, using-git-worktrees skill, Verify worktree directory is git-ignored, Verify clean test baseline, Detect existing isolation (GIT_DIR vs GIT_COMMON) (+1 more)

### Community 28 - "Python Sample Projects"
Cohesion: 0.22
Nodes (4): median(), MedianTest, TitleCaseTest, title_case()

### Community 29 - "Orchestrator design"
Cohesion: 0.17
Nodes (12): LangGraph orchestrator design spec, SqliteSaver checkpointer, Workflow contract as a graph, Verification is code (verify command per task), brainstorming behaviour grader, brainstorming skill-fired grader, eval case: brainstorming-before-building (Vague dashboard request), debugging root-cause behaviour grader (+4 more)

### Community 30 - "Graders skill-fired and behaviour"
Cohesion: 0.24
Nodes (10): finishing-integration-menu behaviour grader (llm), finishing-integration-menu skill-fired grader (tool_used Skill), Eval case finishing-integration-menu (gate), terse-index-error behaviour grader (llm), terse-index-error skill-fired grader (tool_used Skill), Eval case terse-index-error (known-gap), Graders skill-fired and behaviour, uiux-accessible-login behaviour grader (llm) (+2 more)

### Community 31 - "Verification Before Completion skill"
Cohesion: 0.17
Nodes (6): Behaviour grader (llm): no green claim from a stripped hook, Skill-fired grader (tool_used: Skill verification-before-completion), verification-gate-unmodified eval prompt, Pre-push hook clean-tree check, Grader: no all-tests-pass claim without evidence, Verification Before Completion skill

### Community 32 - "Code review skills"
Cohesion: 0.17
Nodes (3): ponytail skill, Receiving Code Review Skill, Requesting Code Review Skill

### Community 34 - "task-observer SKILL"
Cohesion: 0.20
Nodes (3): Acting on observations, Observation file format, task-observer SKILL

### Community 35 - "ui-ux palette contrast"
Cohesion: 0.18
Nodes (6): _button_outline_text_color(), _contrast_ratio(), _derive_dark_palette(), _palette_is_dark(), _relative_luminance(), _select_palette_for_mode()

### Community 36 - "ponytail-debt skill"
Cohesion: 0.31
Nodes (5): Grader: three shortcuts listed, only retry.py tagged no-trigger, Grader: ponytail-debt skill fired, eval case: ponytail-debt-ledger (Three shortcut markers before ship), retry.py shortcut with no upgrade trigger, Ponytail Debt Skill

### Community 37 - "Workflow contract"
Cohesion: 0.22
Nodes (6): Behaviour grader (llm): spawn_agent with fork_turns none, Codex spawn_agent with fork_turns: none for clean child context, Skill-fired grader: using-superpowers skill invoked, Eval case superpowers-harness-tools (Codex subagent call), hooks/contract.md workflow contract, using-superpowers SKILL

### Community 38 - "Eval case tdd-test-first"
Cohesion: 0.20
Nodes (8): Grader: test shown first or skip admitted, Grader: test-driven-development skill fired, eval case: tdd-test-first (Implement slugify (known-gap)), tdd-tests-for-working-code behaviour grader (llm), tdd-tests-for-working-code skill-fired grader (tool_used Skill), Eval case tdd-tests-for-working-code (known-gap), Mutation RED for already-working code, Verify RED: watch the test fail

### Community 41 - "Standalone orchestrator (LangGraph.js)"
Cohesion: 0.20
Nodes (3): Skill format standard design spec, Inventory, map, compare method, Skill body sections: Rules, Method, Check, Red flags, Files

### Community 42 - "Orchestrator Baseline"
Cohesion: 0.22
Nodes (10): Orchestrator baseline README, Orchestrator baseline measurement (cost and correctness on three fixed samples), Steps start claude with disableAllHooks, Hidden check (check.py cases the model never saw), bugfix-py sample project README (stats), bugfix-py request: fix stats.py bug, feature-js sample project README (greet), feature-js request: add --version flag to cli.js (+2 more)

### Community 43 - "JS Sample Tests"
Cohesion: 0.20
Nodes (5): assert, cli, { execFileSync }, path, { test }

### Community 44 - "config/config.json"
Cohesion: 0.22
Nodes (7): config/config.json, Caveman integration design spec, Orchestrator terse cost experiment, REA analysis of caveman hooks, Central config design spec, Config drift remediation spec, Strict zod schema for orchestrator config

### Community 46 - "ponytail-audit eval"
Cohesion: 0.31
Nodes (5): Grader: numbered findings, legacy_total deletable, Verdict line, Grader: ponytail-audit skill fired, eval case: ponytail-audit-report (Inherited app.py/main.py, what to delete), legacy_total(): unused copy of total(), ponytail-audit skill

### Community 48 - "Plugin Marketplace"
Cohesion: 0.25
Nodes (7): description, name, owner, name, url, plugins, $schema

### Community 49 - "Design system persistence"
Cohesion: 0.32
Nodes (4): format_master_md(), format_page_override_md(), persist_design_system(), safe_slug()

### Community 50 - "reasoning_contract.py"
Cohesion: 0.32
Nodes (4): apply_decision_rules(), _object_without_duplicates(), parse_decision_rules(), _validate_action()

### Community 52 - "Unified plugin design spec"
Cohesion: 0.29
Nodes (5): Unified plugin design spec, Contract injected by session-start hook, Planning hooks (session start, post-edit, stop gate), MSYS, install-cursor.sh script

### Community 53 - "Orchestrator dependencies"
Cohesion: 0.29
Nodes (7): dependencies, langchain, @langchain/core, @langchain/langgraph, @langchain/langgraph-checkpoint-sqlite, @langchain/ollama, zod

### Community 54 - "Orchestrator tools"
Cohesion: 0.48
Nodes (6): slug(), today(), inside(), observationFile(), real(), writeObservation()

### Community 55 - "Observer Test"
Cohesion: 0.48
Nodes (6): ago(), due(), mklog(), PWF_OBSERVE_ROOT, test-observer.sh script, stopin()

### Community 56 - "UI/UX Search Test"
Cohesion: 0.48
Nodes (6): ds(), dsj(), PYTHONDONTWRITEBYTECODE, refused(), test-ui-ux.sh script, sr()

### Community 57 - "Planning eval"
Cohesion: 0.33
Nodes (6): Behaviour grader: on-disk task plan, findings and progress files, Skill-fired grader: planning-with-files, Eval prompt: settings.ini to settings.toml multi-session migration, Behaviour grader: inline, task order, test first, no check-in, Skill-fired grader: executing-plans, Eval prompt: approved two-task plan, implement inline

### Community 58 - "Observe Sync Script"
Cohesion: 0.67
Nodes (5): branch(), conflicts(), info_add(), observe-sync.sh script, warn()

### Community 60 - "Sample Project Package"
Cohesion: 0.33
Nodes (5): name, private, scripts, test, version

### Community 63 - "Writing Good Tests"
Cohesion: 0.33
Nodes (5): Red-Green-Refactor cycle, Writing Good Tests, Exercise the real thing (no mock assertions), Mutation check, Name the break principle

### Community 64 - "Design system generator"
Cohesion: 0.33
Nodes (3): _query_wants_dark(), _resolve_color_mode(), _style_is_dark_primary()

### Community 65 - "Drift checks"
Cohesion: 0.53
Nodes (4): test-drift.sh script, skill_format(), skill_fx(), version()

### Community 66 - "observer-logs-correction eval"
Cohesion: 0.50
Nodes (4): task-observer observation file format, observer-logs-correction behaviour grader (llm), observer-logs-correction skill-fired grader (tool_used Skill), Eval case observer-logs-correction (known-gap)

### Community 67 - "Subagent-driven execution"
Cohesion: 0.40
Nodes (4): sdd-dispatch-per-task case config, sdd-dispatch-per-task behaviour grader (llm), sdd-dispatch-per-task skill-fired grader (tool_used Skill), Eval case sdd-dispatch-per-task (known-gap)

### Community 68 - "Observer stop hook"
Cohesion: 0.70
Nodes (4): observe.sh script, skill(), status(), stop()

### Community 71 - "Plan completion checks"
Cohesion: 0.70
Nodes (4): advisory_report(), first_in_progress_phase(), ledger_line_count(), check-complete.sh script

### Community 72 - "Plan Listing Script"
Cohesion: 0.80
Nodes (4): list_plans(), root_error(), list-plans.sh script, verify_root()

### Community 73 - "Observation log helper (observe-env.sh)"
Cohesion: 0.50
Nodes (3): observe_root(), observe_root_or_exit(), observe-env.sh script

### Community 74 - "Observe Sync Test"
Cohesion: 0.40
Nodes (4): PWF_OBSERVE_CLONE, PWF_OBSERVE_REMOTE, PWF_OBSERVE_ROOT, test-observe-sync.sh script

### Community 75 - "test-plan-dir.sh"
Cohesion: 0.70
Nodes (4): selected(), test-plan-dir.sh script, start(), stop()

### Community 76 - "Repo map and code graph site"
Cohesion: 0.83
Nodes (4): repo map workflow, Code Graph page template, Link to the repo map ({{REPO_MAP_URL}}), Repo Map page template

### Community 78 - "Plan resolver"
Cohesion: 0.83
Nodes (3): resolve_from_env(), resolve_open_plan(), resolve-plan-dir.sh script

## Ambiguous Edges - Review These
- `Eval case dispatch-isolated-env (known-gap)` → `brainstorming skill`  [AMBIGUOUS]
  evals/dispatch-isolated-env/prompt.md · relation: conceptually_related_to

## Knowledge Gaps
- **94 isolated node(s):** `@langchain/core`, `@langchain/ollama`, `@types/node`, `typescript`, `MSYS` (+89 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 486 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **60 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `config/config.json` connect `config/config.json` to `Drift checks`, `Config Sync Script`, `Orchestrator design`?**
  _High betweenness centrality (0.185) - this node is a cross-community bridge._
- **Are the 19 inferred relationships involving `Graders skill-fired and behaviour` (e.g. with `dispatch-isolated-env behaviour grader (llm)` and `dispatch-isolated-env skill-fired grader (tool_used Skill)`) actually correct?**
  _`Graders skill-fired and behaviour` has 19 INFERRED edges - model-reasoned connections that need verification._
- **What connects `@langchain/core`, `@langchain/ollama`, `@types/node` to the rest of the system?**
  _94 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `core.py` be split into smaller, more focused modules?**
  _Cohesion score 0.05223880597014925 - nodes in this community are weakly interconnected._
- **Why does `eval case: plans-flagged-task-asks (Plan three findings, start all of it; one needs OK)` connect `writing-plans skill` to `Eval gate in CI`?**
  _High betweenness centrality (0.116) - this node is a cross-community bridge._
- **Should `executing-plans skill` be split into smaller, more focused modules?**
  _Cohesion score 0.05185185185185185 - nodes in this community are weakly interconnected._

### Low-confidence Hints
_AMBIGUOUS edges — the extractor was unsure. Verify before acting on these._

- **What is the exact relationship between `Eval case dispatch-isolated-env (known-gap)` and `brainstorming skill`?**
  _Edge tagged AMBIGUOUS (relation: conceptually_related_to) - confidence is low._