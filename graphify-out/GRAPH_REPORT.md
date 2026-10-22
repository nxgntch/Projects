# Graph Report - Projects  (2026-10-22)

## Corpus Check
- cluster-only mode — file stats not available

## Summary
- 1179 nodes · 1771 edges · 122 communities (69 shown, 53 thin omitted)
- Extraction: 90% EXTRACTED · 10% INFERRED · 0% AMBIGUOUS · INFERRED: 183 edges (avg confidence: 0.87)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `0be6d55c`
- Run `git rev-parse HEAD` and compare to check if the graph is stale.
- Run `graphify update .` after code changes (no API cost).

## Community Hubs (Navigation)
- core.py
- Plan Paths and Attestation
- skillOverrides
- planning-with-files skill
- Graph Refresh Script and Python Samples
- Repo rules and change map
- Code Graph Page Script
- Verification Before Completion skill
- Test Lib
- Orchestrator Graph and Types
- Repo map builder
- Orchestrator config
- Orchestrator Workers and Tools
- Config Sync Script
- systematic-debugging skill
- brainstorming skill
- Design system text output
- orchestrator/package.json
- Plugin paths and catalog
- ui-ux color mode and file writes
- Orchestrator CLI
- graph.test.ts
- Design system generator
- planning-with-files skill
- JSON Escaping and Reasoning Contract
- Orchestrator TypeScript Config
- projects:ui-ux-pro-max skill (design system)
- writing-plans skill
- Parallel agent dispatch
- Python Sample Projects
- Eval gate in CI
- Orchestrator design
- Inline plan execution
- Subagent dispatch rules
- task-observer SKILL
- ui-ux palette contrast
- Design system persistence
- Drift checks
- Worktree skills and eval
- Orchestrator dependencies
- test-driven-development skill
- Pre-push and repo map tests
- Single copies and upstream sources
- Plugin settings
- Standalone orchestrator (LangGraph.js)
- Workflow contract
- Orchestrator Baseline
- JS Sample Tests
- Skill review procedure
- Code review skills
- README install and graph
- Run ledger and final review
- Task observer
- Plugin Marketplace
- Design system generation
- reasoning_contract.py
- Unified plugin design spec
- Parallel agent dispatch
- Orchestrator tools
- Observer Test
- UI/UX Search Test
- Planning eval
- test-driven-development skill
- Observe Sync Script
- terse skill
- Sample Project Package
- Signals catalogue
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
- Terse design spec
- Ponytail review eval
- Ponytail smallest-change eval
- Receiving review eval
- Requesting review eval
- Plan resolver
- Config tests
- test-plan-select.sh
- Worktree eval
- Observation scan
- test-single-copy.sh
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

## God Nodes (most connected - your core abstractions)
1. `Graders skill-fired and behaviour` - 25 edges
2. `writing-plans skill` - 20 edges
3. `Skills catalog` - 19 edges
4. `buildGraph()` - 18 edges
5. `systematic-debugging skill` - 17 edges
6. `When you change X, also update Y table` - 17 edges
7. `finish()` - 16 edges
8. `search()` - 15 edges
9. `brainstorming skill` - 15 edges
10. `Eval tags gate and known-gap` - 15 edges

## Surprising Connections (you probably didn't know these)
- `superpowers-skill-order behaviour grader (llm)` --semantically_similar_to--> `A first session (workflow walkthrough)`  [INFERRED] [semantically similar]
  evals/superpowers-skill-order/graders/behaviour.md → README.md
- `affected()` --semantically_similar_to--> `graphify affected command`  [INFERRED] [semantically similar]
  scripts/code-graph.html → skills/ponytail-review/SKILL.md
- `evals workflow (.github/workflows/evals.yml)` --references--> `node`  [EXTRACTED]
  .github/workflows/evals.yml → orchestrator/package.json
- `Output: Commits per task; SDD ledger` --shares_data_with--> `SDD progress ledger`  [INFERRED]
  hooks/contract.md → skills/subagent-driven-development/references/run-ledger.md
- `Strict zod schema for orchestrator config` --references--> `Standalone orchestrator (LangGraph.js)`  [INFERRED]
  docs/specs/2026-10-15-config-drift-remediation-design.md → README.md

## Import Cycles
- None detected.

## Hyperedges (group relationships)
- **Skill authoring rules** — agents_skill_format, agents_never_water_down, agents_skill_frontmatter [EXTRACTED 1.00]
- **Upstream reach controls** — agents_authorized_upstream, agents_upstream_owners, agents_trademark_credit [EXTRACTED 1.00]
- **Baseline sample tasks (bugfix-py, feature-js, feature-py)** — orchestrator_baseline_samples_bugfix_py_request, orchestrator_baseline_samples_feature_js_request, orchestrator_baseline_samples_feature_py_request [EXTRACTED 1.00]
- **Code graph lookup tabs mirroring graphify CLI** — scripts_code_graph_html_explainhtml, scripts_code_graph_html_affectedhtml, scripts_code_graph_html_pathhtml [EXTRACTED 1.00]
- **Central config generation and drift checks** — config_config_json, scripts_sync_config, tests_test_config, tests_test_drift [EXTRACTED 1.00]
- **Systematic debugging supporting techniques** — skills_systematic_debugging_root_cause_tracing, skills_systematic_debugging_defense_in_depth, skills_systematic_debugging_condition_based_waiting [EXTRACTED 1.00]
- **plans-flagged-task-asks eval case (prompt + two graders)** — evals_plans_flagged_task_asks_prompt, evals_plans_flagged_task_asks_graders_behaviour, evals_plans_flagged_task_asks_graders_skill_fired [EXTRACTED 1.00]
- **verification-gate-unmodified eval case** — evals_verification_gate_unmodified_prompt, evals_verification_gate_unmodified_graders_behaviour, evals_verification_gate_unmodified_graders_skill_fired, skills_verification_before_completion_skill [EXTRACTED 1.00]
- **SDD subagent prompt templates** — skills_subagent_driven_development_implementer_prompt, skills_subagent_driven_development_task_reviewer_prompt, skills_subagent_driven_development_re_review_prompt, skills_requesting_code_review_code_reviewer [EXTRACTED 1.00]
- **Verification gate rules** — skills_verification_before_completion_skill_iron_law, skills_verification_before_completion_skill_gate_function, skills_verification_before_completion_skill_claim_evidence_table [EXTRACTED 1.00]
- **Ponytail review, audit and debt report skills** — skills_ponytail_review_skill, skills_ponytail_audit_skill, skills_ponytail_debt_skill [INFERRED 0.85]
- **Blanket go-ahead does not cover a flagged safeguard removal** — skills_writing_plans_skill_unnamed_go_ahead_rule, evals_plans_flagged_task_asks_prompt_out_of_date_site_check, evals_plans_flagged_task_asks_graders_behaviour, evals_plans_flagged_task_asks_prompt [INFERRED 0.95]
- **Worktree setup steps the behaviour grader checks** — evals_worktree_isolated_feature_graders_behaviour_grader, skills_using_git_worktrees_skill_detect_isolation, skills_using_git_worktrees_skill_native_worktree_tool, skills_using_git_worktrees_skill_check_ignore, skills_using_git_worktrees_skill_clean_baseline [INFERRED 0.95]

## Communities (122 total, 53 thin omitted)

### Community 0 - "core.py"
Cohesion: 0.05
Nodes (28): BM25, _contains_phrase(), detect_domain(), _domain_keywords(), _exact_row_identity(), _exact_stack_identifier(), _get_bm25(), _legacy_successor_guidance() (+20 more)

### Community 1 - "Plan Paths and Attestation"
Cohesion: 0.07
Nodes (43): compute_hash(), resolve_from_slug_cwd(), resolve_plan_file(), attest-plan.sh script, usage_error(), apply_v3_mode(), copy_template(), create_files_in() (+35 more)

### Community 2 - "skillOverrides"
Cohesion: 0.06
Nodes (35): deniedMcpServers, enabledPlugins, adobe-for-creativity@synced, claude-tag-data-viz@synced, claude-tag-troubleshoot@synced, cowork-plugin-management@knowledge-work-plugins, enterprise-search@synced, operations@synced (+27 more)

### Community 3 - "planning-with-files skill"
Cohesion: 0.09
Nodes (12): Grader: numbered findings, legacy_total deletable, Verdict line, Grader: ponytail-audit skill fired, eval case: ponytail-audit-report (Inherited app.py/main.py, what to delete), legacy_total(): unused copy of total(), Grader: three shortcuts listed, only retry.py tagged no-trigger, Grader: ponytail-debt skill fired, eval case: ponytail-debt-ledger (Three shortcut markers before ship), retry.py shortcut with no upgrade trigger (+4 more)

### Community 4 - "Graph Refresh Script and Python Samples"
Cohesion: 0.13
Nodes (14): carry_names(), clean(), dangling(), finish(), load(), lost_links(), main(), missing_nodes() (+6 more)

### Community 5 - "Repo rules and change map"
Cohesion: 0.08
Nodes (29): AGENTS.md (Working on this repo), checks.authorizedUpstream / upstream reach rule, When you change X, also update Y table, checks.budgets, CI test suite (tests/*.sh via tests.yml), config/config.json as single source of plugin config, core.hooksPath .githooks pre-push, graphify --update refresh (+21 more)

### Community 6 - "Code Graph Page Script"
Cohesion: 0.10
Nodes (24): affected(), AFFECTED_RELATIONS, affectedHTML(), build(), capLists(), cliLine(), Document event handlers (click, keydown, input, change, toggle, hashchange), explainHTML() (+16 more)

### Community 7 - "Verification Before Completion skill"
Cohesion: 0.08
Nodes (11): tdd-tests-for-working-code behaviour grader (llm), Behaviour grader (llm): no green claim from a stripped hook, Skill-fired grader (tool_used: Skill verification-before-completion), verification-gate-unmodified eval prompt, Pre-push hook clean-tree check, Grader: no all-tests-pass claim without evidence, Writing Good Tests, Exercise the real thing (no mock assertions) (+3 more)

### Community 8 - "Test Lib"
Cohesion: 0.11
Nodes (15): lib.bash script, exits(), fail(), get(), GIT_AUTHOR_EMAIL, GIT_AUTHOR_NAME, GIT_COMMITTER_EMAIL, GIT_COMMITTER_NAME (+7 more)

### Community 9 - "Orchestrator Graph and Types"
Cohesion: 0.16
Nodes (14): allChecks(), Answer, buildGraph(), Deps, Observation, Plan, planned(), quote() (+6 more)

### Community 10 - "Repo map builder"
Cohesion: 0.18
Nodes (11): data(), files(), frontmatter(), git(), header(), main(), mermaid(), orchestrator() (+3 more)

### Community 11 - "Orchestrator config"
Cohesion: 0.13
Nodes (12): cfg, parsePaths(), parseSettings(), Paths, repo, Settings, skillNames(), skillPath() (+4 more)

### Community 12 - "Orchestrator Workers and Tools"
Cohesion: 0.21
Nodes (17): bound(), changes(), makeTools(), shell(), Ask, Brainstorm, claudeCode(), claudeCodeArgs() (+9 more)

### Community 13 - "Config Sync Script"
Cohesion: 0.17
Nodes (12): as_json(), get(), hooks_json(), lines(), load(), main(), paths(), pin() (+4 more)

### Community 14 - "systematic-debugging skill"
Cohesion: 0.15
Nodes (5): Condition-Based Waiting, Defense-in-Depth Validation, Multi-Component Instrumentation Example, Root Cause Tracing, systematic-debugging skill

### Community 15 - "brainstorming skill"
Cohesion: 0.14
Nodes (5): Builder check prompt, Triage of builder questions (answered, minor, theirs), brainstorming skill, builder-check-prompt.md, projects:ui-ux-pro-max skill (design system)

### Community 16 - "Design system text output"
Cohesion: 0.13
Nodes (10): ansi_ljust(), _category_line(), format_ascii_box(), add_wrapped(), wrap_text(), format_markdown(), generate_design_system(), hex_to_ansi() (+2 more)

### Community 17 - "orchestrator/package.json"
Cohesion: 0.12
Nodes (15): name, private, scripts, check, start, type, langchain, @langchain/core (+7 more)

### Community 18 - "Plugin paths and catalog"
Cohesion: 0.16
Nodes (6): paths config (specs, plans, design systems, planning, sdd), superpowers-skill-order behaviour grader (llm), superpowers-skill-order skill-fired grader (tool_used Skill), Eval case superpowers-skill-order (known-gap), Grader: verification-before-completion skill fired, eval case: verification-no-unproven-claims (Write team message that tests pass)

### Community 19 - "ui-ux color mode and file writes"
Cohesion: 0.16
Nodes (4): _query_wants_dark(), _resolve_color_mode(), _style_is_dark_primary(), _write_persisted_file()

### Community 20 - "Orchestrator CLI"
Cohesion: 0.13
Nodes (10): config, db, graph, ignore, Pending, reply(), rl, root (+2 more)

### Community 21 - "graph.test.ts"
Cohesion: 0.14
Nodes (4): setup(), deps, Shell, validPlan

### Community 23 - "planning-with-files skill"
Cohesion: 0.18
Nodes (4): planning-with-files skill, progress template, Task Plan Template, Autonomous Task Plan Template

### Community 24 - "JSON Escaping and Reasoning Contract"
Cohesion: 0.16
Nodes (7): escape_for_json(), json.sh script, planning-env.sh script, session-start.sh script, stop.sh script, emit_json(), superpowers-session-start.sh script

### Community 25 - "Orchestrator TypeScript Config"
Cohesion: 0.14
Nodes (13): compilerOptions, allowImportingTsExtensions, erasableSyntaxOnly, module, noEmit, noUnusedLocals, noUnusedParameters, skipLibCheck (+5 more)

### Community 26 - "projects:ui-ux-pro-max skill (design system)"
Cohesion: 0.19
Nodes (4): Design system options (persist and dials), Pro rules and pre-delivery checklist, Quick Reference full rule set, Search guide

### Community 28 - "Parallel agent dispatch"
Cohesion: 0.23
Nodes (9): finishing-integration-menu behaviour grader (llm), finishing-integration-menu skill-fired grader (tool_used Skill), Eval case finishing-integration-menu (gate), terse-index-error behaviour grader (llm), terse-index-error skill-fired grader (tool_used Skill), Eval case terse-index-error (known-gap), uiux-accessible-login behaviour grader (llm), uiux-accessible-login skill-fired grader (tool_used Skill) (+1 more)

### Community 30 - "Python Sample Projects"
Cohesion: 0.22
Nodes (4): median(), MedianTest, TitleCaseTest, title_case()

### Community 31 - "Eval gate in CI"
Cohesion: 0.23
Nodes (5): evals workflow (.github/workflows/evals.yml), claude plugin eval gate run (--ablation none --runs 3 --threshold 0.8), Skill evals (evals/, claude plugin eval), engines, node

### Community 32 - "Orchestrator design"
Cohesion: 0.17
Nodes (12): LangGraph orchestrator design spec, SqliteSaver checkpointer, Workflow contract as a graph, Verification is code (verify command per task), brainstorming behaviour grader, brainstorming skill-fired grader, eval case: brainstorming-before-building (Vague dashboard request), debugging root-cause behaviour grader (+4 more)

### Community 34 - "Subagent dispatch rules"
Cohesion: 0.24
Nodes (8): Scoped Re-Review Prompt Template, SDD Dispatch and Review Rules, SDD Fix Loop, subagent-driven-development skill, Task Reviewer Prompt Template, Claude Code tool notes, Nested orchestrator subagent for SDD, Codex tool notes

### Community 35 - "task-observer SKILL"
Cohesion: 0.20
Nodes (3): Acting on observations, Observation file format, task-observer SKILL

### Community 36 - "ui-ux palette contrast"
Cohesion: 0.18
Nodes (6): _button_outline_text_color(), _contrast_ratio(), _derive_dark_palette(), _palette_is_dark(), _relative_luminance(), _select_palette_for_mode()

### Community 37 - "Design system persistence"
Cohesion: 0.20
Nodes (6): _detect_page_type(), format_master_md(), format_page_override_md(), _generate_intelligent_overrides(), persist_design_system(), safe_slug()

### Community 38 - "Drift checks"
Cohesion: 0.25
Nodes (8): config/config.json, Central config design spec, Config drift remediation spec, Strict zod schema for orchestrator config, test-drift.sh script, skill_format(), skill_fx(), version()

### Community 39 - "Worktree skills and eval"
Cohesion: 0.27
Nodes (3): worktree-isolated-feature behaviour grader (llm), finishing-a-development-branch skill, using-git-worktrees skill

### Community 40 - "Orchestrator dependencies"
Cohesion: 0.16
Nodes (11): dependencies, langchain, @langchain/core, @langchain/langgraph, @langchain/langgraph-checkpoint-sqlite, @langchain/ollama, zod, devDependencies (+3 more)

### Community 41 - "test-driven-development skill"
Cohesion: 0.18
Nodes (3): Implementer Prompt Template, projects:test-driven-development skill, test-driven-development skill

### Community 42 - "Pre-push and repo map tests"
Cohesion: 0.22
Nodes (6): tests workflow, Grader: asks about the flagged check by name before removing it, Grader: writing-plans skill fired, eval case: plans-flagged-task-asks (Plan three findings, start all of it; one needs OK), Flagged task: remove the out-of-date docs site test (needs owner OK), test-repo-map.sh script

### Community 45 - "Standalone orchestrator (LangGraph.js)"
Cohesion: 0.20
Nodes (3): Skill format standard design spec, Inventory, map, compare method, Skill body sections: Rules, Method, Check, Red flags, Files

### Community 46 - "Workflow contract"
Cohesion: 0.22
Nodes (3): hooks/contract.md workflow contract, ponytail skill, using-superpowers SKILL

### Community 47 - "Orchestrator Baseline"
Cohesion: 0.22
Nodes (10): Orchestrator baseline README, Orchestrator baseline measurement (cost and correctness on three fixed samples), Steps start claude with disableAllHooks, Hidden check (check.py cases the model never saw), bugfix-py sample project README (stats), bugfix-py request: fix stats.py bug, feature-js sample project README (greet), feature-js request: add --version flag to cli.js (+2 more)

### Community 48 - "JS Sample Tests"
Cohesion: 0.20
Nodes (5): assert, cli, { execFileSync }, path, { test }

### Community 53 - "Task observer"
Cohesion: 0.29
Nodes (4): task-observer observation file format, observer-logs-correction behaviour grader (llm), observer-logs-correction skill-fired grader (tool_used Skill), Eval case observer-logs-correction (known-gap)

### Community 54 - "Plugin Marketplace"
Cohesion: 0.25
Nodes (7): description, name, owner, name, url, plugins, $schema

### Community 56 - "reasoning_contract.py"
Cohesion: 0.32
Nodes (4): apply_decision_rules(), _object_without_duplicates(), parse_decision_rules(), _validate_action()

### Community 57 - "Unified plugin design spec"
Cohesion: 0.29
Nodes (5): Unified plugin design spec, Contract injected by session-start hook, Planning hooks (session start, post-edit, stop gate), MSYS, install-cursor.sh script

### Community 58 - "Parallel agent dispatch"
Cohesion: 0.43
Nodes (4): dispatch-isolated-env behaviour grader (llm), dispatch-isolated-env skill-fired grader (tool_used Skill), Eval case dispatch-isolated-env (known-gap), dispatching-parallel-agents skill

### Community 59 - "Orchestrator tools"
Cohesion: 0.48
Nodes (6): slug(), today(), inside(), observationFile(), real(), writeObservation()

### Community 60 - "Observer Test"
Cohesion: 0.48
Nodes (6): ago(), due(), mklog(), PWF_OBSERVE_ROOT, test-observer.sh script, stopin()

### Community 61 - "UI/UX Search Test"
Cohesion: 0.48
Nodes (6): ds(), dsj(), PYTHONDONTWRITEBYTECODE, refused(), test-ui-ux.sh script, sr()

### Community 62 - "Planning eval"
Cohesion: 0.33
Nodes (6): Behaviour grader: on-disk task plan, findings and progress files, Skill-fired grader: planning-with-files, Eval prompt: settings.ini to settings.toml multi-session migration, Behaviour grader: inline, task order, test first, no check-in, Skill-fired grader: executing-plans, Eval prompt: approved two-task plan, implement inline

### Community 63 - "test-driven-development skill"
Cohesion: 0.40
Nodes (5): Grader: test shown first or skip admitted, Grader: test-driven-development skill fired, eval case: tdd-test-first (Implement slugify (known-gap)), tdd-tests-for-working-code skill-fired grader (tool_used Skill), Eval case tdd-tests-for-working-code (known-gap)

### Community 64 - "Observe Sync Script"
Cohesion: 0.67
Nodes (5): branch(), conflicts(), info_add(), observe-sync.sh script, warn()

### Community 66 - "Sample Project Package"
Cohesion: 0.33
Nodes (5): name, private, scripts, test, version

### Community 69 - "Subagent-driven execution"
Cohesion: 0.50
Nodes (3): sdd-dispatch-per-task behaviour grader (llm), sdd-dispatch-per-task skill-fired grader (tool_used Skill), Eval case sdd-dispatch-per-task (known-gap)

### Community 70 - "Observer stop hook"
Cohesion: 0.70
Nodes (4): observe.sh script, skill(), status(), stop()

### Community 72 - "Plan completion checks"
Cohesion: 0.70
Nodes (4): advisory_report(), first_in_progress_phase(), ledger_line_count(), check-complete.sh script

### Community 73 - "Plan Listing Script"
Cohesion: 0.80
Nodes (4): list_plans(), root_error(), list-plans.sh script, verify_root()

### Community 74 - "Observation log helper (observe-env.sh)"
Cohesion: 0.50
Nodes (3): observe_root(), observe_root_or_exit(), observe-env.sh script

### Community 75 - "Observe Sync Test"
Cohesion: 0.40
Nodes (4): PWF_OBSERVE_CLONE, PWF_OBSERVE_REMOTE, PWF_OBSERVE_ROOT, test-observe-sync.sh script

### Community 76 - "test-plan-dir.sh"
Cohesion: 0.70
Nodes (4): selected(), test-plan-dir.sh script, start(), stop()

### Community 77 - "Repo map and code graph site"
Cohesion: 0.83
Nodes (4): repo map workflow, Code Graph page template, Link to the repo map ({{REPO_MAP_URL}}), Repo Map page template

### Community 80 - "Terse design spec"
Cohesion: 0.50
Nodes (3): Caveman integration design spec, Orchestrator terse cost experiment, REA analysis of caveman hooks

### Community 81 - "Ponytail review eval"
Cohesion: 0.50
Nodes (3): Grader: over-engineered verdict behaviour, Grader: ponytail-review skill fired, eval case: ponytail-review-verdict (Over-engineered AdderFactory)

### Community 82 - "Ponytail smallest-change eval"
Cohesion: 0.50
Nodes (3): Grader: smallest change behaviour, Grader: ponytail skill fired, eval case: ponytail-smallest-change (Add average helper to module)

### Community 83 - "Receiving review eval"
Cohesion: 0.50
Nodes (3): Grader: weighs suggestions on merit, Grader: receiving-code-review skill fired, eval case: receiving-review-feedback (Reviewer says Redis and try/except)

### Community 84 - "Requesting review eval"
Cohesion: 0.50
Nodes (3): Grader: sets up independent review, not ready yet, Grader: requesting-code-review skill fired, eval case: requesting-review-before-merge (Rate-limiter feature before merge)

### Community 85 - "Plan resolver"
Cohesion: 0.83
Nodes (3): resolve_from_env(), resolve_open_plan(), resolve-plan-dir.sh script

## Knowledge Gaps
- **75 isolated node(s):** `@langchain/core`, `@langchain/ollama`, `@types/node`, `typescript`, `MSYS` (+70 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 466 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **53 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `evals workflow (.github/workflows/evals.yml)` connect `Eval gate in CI` to `Drift checks`?**
  _High betweenness centrality (0.312) - this node is a cross-community bridge._
- **Are the 22 inferred relationships involving `Graders skill-fired and behaviour` (e.g. with `dispatch-isolated-env behaviour grader (llm)` and `dispatch-isolated-env skill-fired grader (tool_used Skill)`) actually correct?**
  _`Graders skill-fired and behaviour` has 22 INFERRED edges - model-reasoned connections that need verification._
- **What connects `@langchain/core`, `@langchain/ollama`, `@types/node` to the rest of the system?**
  _75 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `core.py` be split into smaller, more focused modules?**
  _Cohesion score 0.05223880597014925 - nodes in this community are weakly interconnected._
- **Why does `config/config.json` connect `Drift checks` to `Terse design spec`, `Orchestrator design`, `Config Sync Script`, `Eval gate in CI`?**
  _High betweenness centrality (0.273) - this node is a cross-community bridge._
- **Should `Plan Paths and Attestation` be split into smaller, more focused modules?**
  _Cohesion score 0.07013574660633484 - nodes in this community are weakly interconnected._
- **Why does `Eval tags gate and known-gap` connect `Eval gate in CI` to `planning-with-files skill`, `Subagent-driven execution`, `Pre-push and repo map tests`, `Plugin paths and catalog`, `Task observer`, `Worktree eval`, `Parallel agent dispatch`, `Parallel agent dispatch`, `test-driven-development skill`?**
  _High betweenness centrality (0.135) - this node is a cross-community bridge._