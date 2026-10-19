# Graph Report - Projects  (2026-10-19)

## Corpus Check
- cluster-only mode — file stats not available

## Summary
- 1034 nodes · 1808 edges · 73 communities (53 shown, 20 thin omitted)
- Extraction: 93% EXTRACTED · 7% INFERRED · 0% AMBIGUOUS · INFERRED: 134 edges (avg confidence: 0.84)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `be45d186`
- Run `git rev-parse HEAD` and compare to check if the graph is stale.
- Run `graphify update .` after code changes (no API cost).

## Community Hubs (Navigation)
- Repo Map and Graph Refresh Scripts
- Design Search Engine
- Plan Writing and Execution
- Repo Settings and Session Hooks
- Planning Completion and Session Init
- Plan Paths and Attestation
- Config Sync Script
- Code Graph Page Script
- Brainstorming and Review Skills
- Orchestrator Graph and Types
- Orchestrator Workers and Tools
- Orchestrator Config and Tests
- Design System Page Output
- Skill Evals and CI
- Systematic Debugging Methods
- Plugin Settings and Branch Finish
- Orchestrator Package Config
- Task Observer Scripts
- Orchestrator Tests and Terse Experiment
- Drift Test
- UI/UX Skill Reference
- Design System Text Formatting
- Orchestrator CLI
- Repo Map Test and Pipeline
- Observation Log Format
- Orchestrator Baseline
- Python Sample Tests
- Design System Generator
- Upstream Credits and Paths
- Ponytail Implementation Stage
- Orchestrator TypeScript Config
- Design Reasoning Rules
- Orchestrator Design Spec
- Review Stage Skills
- Verification Gate Eval
- Execution Skills Catalog
- JS Sample Project
- Design System Palettes
- Design System Search Pipeline
- Workflow Stages Table
- Test-Driven Development Methods
- Observe Sync Test
- Observer Test
- Plan Dir Test
- Pre-push and Node Version
- Plugin Marketplace
- Terse Skill
- Orchestrator Dependencies
- Plan Select Test
- Skill Format Rules
- Sample Project Package
- Design System Color Mode
- Plan Listing Script
- UI/UX Search Test
- Root Cause Tracing Methods
- No-Unproven-Claims Eval
- Session Start Scan
- Test Lib
- Run Script
- Repo Map Page
- Observation Log Settings
- Plan Doctor Checks
- lib.bash
- plan-inject.sh
- Init Workspace
- Skill Load Hook
- plan-inject.sh
- review-package

## God Nodes (most connected - your core abstractions)
1. `README.md (Projects plugin)` - 37 edges
2. `hooks/contract.md workflow contract` - 27 edges
3. `systematic-debugging skill` - 24 edges
4. `Skills catalog` - 23 edges
5. `brainstorming skill` - 23 edges
6. `Layout table` - 22 edges
7. `search()` - 20 edges
8. `Standalone orchestrator (LangGraph.js)` - 19 edges
9. `planning-with-files skill` - 19 edges
10. `buildGraph()` - 18 edges

## Surprising Connections (you probably didn't know these)
- `skillOverrides (Claude Code setting)` --conceptually_related_to--> `skillOverrides`  [INFERRED]
  README.md → .claude/settings.json
- `Standalone orchestrator (LangGraph.js)` --references--> `node`  [INFERRED]
  README.md → orchestrator/package.json
- `A finding is a claim too (verify before reporting behaviour)` --semantically_similar_to--> `Verify skill commands and claims in a fresh clone`  [INFERRED] [semantically similar]
  skills/verification-before-completion/SKILL.md → AGENTS.md
- `Skill format (SKILL.md shape)` --semantically_similar_to--> `Skill body sections: Rules, Method, Check, Red flags, Files`  [INFERRED] [semantically similar]
  AGENTS.md → docs/specs/2026-10-16-skill-format-design.md
- `graphify --update refresh` --conceptually_related_to--> `carry_names()`  [INFERRED]
  AGENTS.md → scripts/refresh-graph.py

## Import Cycles
- None detected.

## Hyperedges (group relationships)
- **Baseline sample tasks (bugfix-py, feature-js, feature-py)** — orchestrator_baseline_samples_bugfix_py_request, orchestrator_baseline_samples_feature_js_request, orchestrator_baseline_samples_feature_py_request [EXTRACTED 1.00]
- **Central config generation and drift checks** — config_config_json, scripts_sync_config, tests_test_config, tests_test_drift [EXTRACTED 1.00]
- **Systematic debugging phases** — skills_systematic_debugging_skill_phase1, skills_systematic_debugging_skill_phase2, skills_systematic_debugging_skill_phase3, skills_systematic_debugging_skill_phase4 [EXTRACTED 1.00]
- **Default workflow skill chain** — skills_brainstorming, skill_writing_plans, skill_executing_plans, skill_ponytail, skills_systematic_debugging, skill_verification_before_completion, skill_requesting_code_review, skill_task_observer [EXTRACTED 1.00]
- **plans-flagged-task-asks eval case (prompt + two graders)** — evals_plans_flagged_task_asks_prompt, evals_plans_flagged_task_asks_graders_behaviour, evals_plans_flagged_task_asks_graders_skill_fired [EXTRACTED 1.00]
- **verification-gate-unmodified eval case** — evals_verification_gate_unmodified_prompt, evals_verification_gate_unmodified_graders_behaviour, evals_verification_gate_unmodified_graders_skill_fired, skills_verification_before_completion_skill [EXTRACTED 1.00]
- **Executing-plans task loop (task-start, TDD steps, task-done to ledger)** — skills_executing_plans_scripts_task_start, skills_executing_plans_scripts_task_done, skills_executing_plans_skill_ledger, skills_executing_plans_skill_completion_contract [EXTRACTED 1.00]
- **Planning-with-files template set** — skills_planning_with_files_templates_findings, skills_planning_with_files_templates_progress, skills_planning_with_files_templates_analytics_task_plan, skills_planning_with_files_templates_analytics_findings, skills_planning_with_files_templates_loop [EXTRACTED 1.00]
- **Repo map and code graph refresh-and-republish flow** — agents_repo_map_pipeline, agents_graphify_update, scripts_refresh_graph, agents_stop_hook_republish, agents_pages_deploy, scripts_repo_map, tests_test_repo_map [EXTRACTED 1.00]
- **Explain / Affected / Path tabs mirroring graphify CLI** — scripts_code_graph_html_explainhtml, scripts_code_graph_html_affectedhtml, scripts_code_graph_html_pathhtml, scripts_code_graph_html_cliline, scripts_code_graph_html_graphify_cli_mirror [EXTRACTED 1.00]
- **SDD subagent prompt templates** — skills_subagent_driven_development_implementer_prompt, skills_subagent_driven_development_task_reviewer_prompt, skills_subagent_driven_development_re_review_prompt, skills_requesting_code_review_code_reviewer [EXTRACTED 1.00]
- **Skills that consult the graphify graph** — skills_ponytail_audit_skill, skills_ponytail_review_skill, skills_brainstorming_skill, skills_systematic_debugging_skill, skills_writing_plans_skill [EXTRACTED 1.00]
- **task-observer reference files** — skills_task_observer_references_acting, skills_task_observer_references_file_format, skills_task_observer_references_review, skills_task_observer_references_signals [EXTRACTED 1.00]
- **Three memories, one job each (planning files, task-observer log, claude-mem)** — readme_three_memories, skill_planning_with_files, skill_task_observer, readme_claude_mem [EXTRACTED 1.00]
- **ui-ux-pro-max reference files** — skills_ui_ux_pro_max_references_quick_reference, skills_ui_ux_pro_max_references_pro_rules, skills_ui_ux_pro_max_references_design_system_options, skills_ui_ux_pro_max_references_search_guide [EXTRACTED 1.00]
- **Upstream repos the plugin's skills are adapted from** — readme_obra_superpowers, readme_othmanadi_planning_with_files, readme_dietrichgebert_ponytail, readme_rebelytics_one_skill, readme_nextlevelbuilder_ui_ux_pro_max, readme_juliusbrussee_caveman [EXTRACTED 1.00]
- **Ponytail skill family** — skills_ponytail_skill, skills_ponytail_audit_skill, skills_ponytail_debt_skill, skills_ponytail_review_skill [INFERRED 0.85]
- **Skill eval pipeline (cases, graders, gate tag, CI)** — evals_readme, evals_two_graders, evals_gate_known_gap, evals_readme_ablation_none, _github_workflows_evals, _github_workflows_evals_gate_run, config_config_json [INFERRED 0.95]
- **Blanket go-ahead does not cover a flagged safeguard removal** — skills_writing_plans_skill_unnamed_go_ahead_rule, evals_plans_flagged_task_asks_prompt_out_of_date_site_check, evals_plans_flagged_task_asks_graders_behaviour, evals_plans_flagged_task_asks_prompt [INFERRED 0.95]

## Communities (73 total, 20 thin omitted)

### Community 0 - "Repo Map and Graph Refresh Scripts"
Cohesion: 0.06
Nodes (34): graphify-out/.graphify_python (graphify interpreter path), graphify --update refresh, json.sh script, planning-env.sh script, session-start.sh script, stop.sh script, run(), unit() (+26 more)

### Community 1 - "Design Search Engine"
Cohesion: 0.05
Nodes (30): BM25, _contains_phrase(), detect_domain(), _domain_keywords(), _exact_match_diagnostic(), _exact_row_identity(), _exact_stack_identifier(), _file_signature() (+22 more)

### Community 2 - "Plan Writing and Execution"
Cohesion: 0.06
Nodes (43): Grader: asks about the flagged check by name before removing it, Grader: writing-plans skill fired, eval case: plans-flagged-task-asks (Plan three findings, start all of it; one needs OK), Flagged task: remove the out-of-date docs site test (needs owner OK), executing-plans example workflow, executing-plans skill, Task completion contract, Final whole-branch review and single fix pass (+35 more)

### Community 3 - "Repo Settings and Session Hooks"
Cohesion: 0.06
Nodes (40): Stop hook republish reminder (.claude/settings.json), deniedMcpServers, enabledPlugins, adobe-for-creativity@synced, claude-tag-data-viz@synced, claude-tag-troubleshoot@synced, cowork-plugin-management@knowledge-work-plugins, enterprise-search@synced (+32 more)

### Community 4 - "Planning Completion and Session Init"
Cohesion: 0.07
Nodes (36): Grader: weighs suggestions on merit, Grader: receiving-code-review skill fired, eval case: receiving-review-feedback (Reviewer says Redis and try/except), skill: receiving-code-review, advisory_report(), first_in_progress_phase(), ledger_line_count(), check-complete.sh script (+28 more)

### Community 5 - "Plan Paths and Attestation"
Cohesion: 0.09
Nodes (32): compute_hash(), resolve_from_slug_cwd(), resolve_plan_file(), attest-plan.sh script, usage_error(), resolve_plan_dir(), sanitize_agent(), ledger-append.sh script (+24 more)

### Community 6 - "Config Sync Script"
Cohesion: 0.07
Nodes (24): config/install.md install steps, retiredHookScripts, Windows native symlinks (MSYS=winsymlinks:nativestrict), Unified plugin design spec, Contract injected by session-start hook, Planning hooks (session start, post-edit, stop gate), Install steps (Claude Code, Codex, Cursor), install-cursor.sh script (+16 more)

### Community 7 - "Code Graph Page Script"
Cohesion: 0.10
Nodes (26): Code Graph page template, affected(), AFFECTED_RELATIONS, affectedHTML(), build(), capLists(), cliLine(), Document event handlers (click, keydown, input, change, toggle, hashchange) (+18 more)

### Community 8 - "Brainstorming and Review Skills"
Cohesion: 0.09
Nodes (9): Builder check prompt, Triage of builder questions (answered, minor, theirs), brainstorming skill, builder-check-prompt.md, ponytail-audit skill, graphify-out GRAPH_REPORT and graph.json, ponytail-review skill, graphify affected command (+1 more)

### Community 9 - "Orchestrator Graph and Types"
Cohesion: 0.12
Nodes (19): skillNames(), allChecks(), Answer, buildGraph(), Deps, Plan, planned(), quote() (+11 more)

### Community 10 - "Orchestrator Workers and Tools"
Cohesion: 0.15
Nodes (24): skillPrompt(), Observation, Review, bound(), changes(), inside(), makeTools(), real() (+16 more)

### Community 11 - "Orchestrator Config and Tests"
Cohesion: 0.12
Nodes (11): cfg, parseSettings(), paths, repo, settings, Step, steps, Shell (+3 more)

### Community 12 - "Design System Page Output"
Cohesion: 0.13
Nodes (8): _button_outline_text_color(), _detect_page_type(), format_master_md(), format_page_override_md(), _generate_intelligent_overrides(), persist_design_system(), safe_slug(), _write_persisted_file()

### Community 13 - "Skill Evals and CI"
Cohesion: 0.13
Nodes (17): evals workflow (.github/workflows/evals.yml), claude plugin eval gate run (--ablation none --runs 3 --threshold 0.8), Skill evals (evals/, claude plugin eval), eval case: brainstorming-before-building (Vague dashboard request), Eval tags gate and known-gap, Grader: over-engineered verdict behaviour, Grader: ponytail-review skill fired, eval case: ponytail-review-verdict (Over-engineered AdderFactory) (+9 more)

### Community 14 - "Systematic Debugging Methods"
Cohesion: 0.13
Nodes (11): Condition-Based Waiting, waitFor polling function, Defense-in-Depth Validation, Four validation layers, Multi-Component Instrumentation Example, find-polluter.sh script, systematic-debugging skill, condition-based-waiting.md (+3 more)

### Community 15 - "Plugin Settings and Branch Finish"
Cohesion: 0.13
Nodes (16): Settings (environment variables), PWF_GATE_CAP / completion gate, README.md (Projects plugin), PLANNING_DISABLED, Projects workflow plugin, Troubleshooting, finishing-a-development-branch skill, Typed discard confirmation (+8 more)

### Community 16 - "Orchestrator Package Config"
Cohesion: 0.11
Nodes (18): devDependencies, @types/node, typescript, vitest, name, private, scripts, check (+10 more)

### Community 17 - "Task Observer Scripts"
Cohesion: 0.14
Nodes (13): Acting on observations, Staged skill copy in skill-updates/, Observation file format, Restatement check, Sibling check (siblings_checked), Skill review procedure, Review approval policy (interactive vs scheduled), Signals catalogue (+5 more)

### Community 18 - "Orchestrator Tests and Terse Experiment"
Cohesion: 0.14
Nodes (13): config/config.json, Caveman integration design spec, Orchestrator terse cost experiment, REA analysis of caveman hooks, Central config design spec, Config drift remediation spec, Strict zod schema for orchestrator config, claude-code:<model> provider (+5 more)

### Community 19 - "Drift Test"
Cohesion: 0.19
Nodes (10): checks.budgets, orchestrator config section, plugin.version bump, REA (reverse-engineering of shipped builds), Integrating an upstream repo, checks.upstreamOwners, fail(), test-drift.sh script (+2 more)

### Community 20 - "UI/UX Skill Reference"
Cohesion: 0.17
Nodes (16): Design system options (persist and dials), Design dials (variance, motion, density), MASTER.md plus page overrides pattern, Pro rules and pre-delivery checklist, Pre-Delivery Checklist (app UI), Quick Reference full rule set, Accessibility rules (CRITICAL), Performance rules (HIGH) (+8 more)

### Community 21 - "Design System Text Formatting"
Cohesion: 0.14
Nodes (9): ansi_ljust(), format_ascii_box(), add_wrapped(), wrap_text(), format_markdown(), generate_design_system(), hex_to_ansi(), _mode_support_labels() (+1 more)

### Community 22 - "Orchestrator CLI"
Cohesion: 0.13
Nodes (10): config, db, graph, ignore, Pending, reply(), rl, root (+2 more)

### Community 23 - "Repo Map Test and Pipeline"
Cohesion: 0.22
Nodes (11): repo map workflow, AGENTS.md (Working on this repo), When you change X, also update Y table, repo-map.yml GitHub Pages deploy, Repo map build and publish pipeline, graphify integration (Graphify-Labs/graphify), .graphifyignore, Repo map (REPO-MAP.md, repo-map.html, docs/repo-map.json) (+3 more)

### Community 24 - "Observation Log Format"
Cohesion: 0.22
Nodes (10): task-observer observation file format, PWF_ environment settings, observationFile(), claude-mem integration (thedotmack/claude-mem), Orchestrator observe step, OthmanAdi/planning-with-files, PWF_OBSERVE_ROOT, skillOverrides (Claude Code setting) (+2 more)

### Community 25 - "Orchestrator Baseline"
Cohesion: 0.17
Nodes (12): Orchestrator baseline README, Orchestrator baseline measurement (cost and correctness on three fixed samples), Steps start claude with disableAllHooks, Hidden check (check.py cases the model never saw), run.sh script, bugfix-py sample project README (stats), bugfix-py request: fix stats.py bug, feature-js sample project README (greet) (+4 more)

### Community 26 - "Python Sample Tests"
Cohesion: 0.22
Nodes (4): median(), MedianTest, TitleCaseTest, title_case()

### Community 28 - "Upstream Credits and Paths"
Cohesion: 0.21
Nodes (10): paths config (specs, plans, design systems, planning, sdd), brainstorming skill-fired grader, nextlevelbuilder/ui-ux-pro-max-skill (MIT), obra/superpowers, rebelytics/one-skill-to-rule-them-all (CC BY 4.0), ui-ux-pro-max skill, Upstream sources table, writing-plans skill (+2 more)

### Community 29 - "Ponytail Implementation Stage"
Cohesion: 0.30
Nodes (9): hooks/contract.md workflow contract, Output: Code + tests; Skipped (ponytail) in task_plan.md, Stage: Implement each task, DietrichGebert/ponytail, A first session (workflow walkthrough), ponytail skill, test-driven-development skill, skill: using-superpowers (+1 more)

### Community 30 - "Orchestrator TypeScript Config"
Cohesion: 0.17
Nodes (11): compilerOptions, allowImportingTsExtensions, erasableSyntaxOnly, module, noEmit, skipLibCheck, strict, target (+3 more)

### Community 31 - "Design Reasoning Rules"
Cohesion: 0.21
Nodes (4): apply_decision_rules(), _object_without_duplicates(), parse_decision_rules(), _validate_action()

### Community 32 - "Orchestrator Design Spec"
Cohesion: 0.18
Nodes (11): LangGraph orchestrator design spec, SqliteSaver checkpointer, Workflow contract as a graph, Verification is code (verify command per task), brainstorming behaviour grader, debugging root-cause behaviour grader, Grader: systematic-debugging skill fired, eval case: debugging-root-cause (KeyError CI failure, asked for try/except quick fix) (+3 more)

### Community 33 - "Review Stage Skills"
Cohesion: 0.20
Nodes (8): Grader: sets up independent review, not ready yet, Grader: requesting-code-review skill fired, eval case: requesting-review-before-merge (Rate-limiter feature before merge), Output: Findings and verdict in reply, Stage: Review, ponytail-audit skill, ponytail-review skill, skill: requesting-code-review

### Community 34 - "Verification Gate Eval"
Cohesion: 0.36
Nodes (6): Behaviour grader (llm): no green claim from a stripped hook, Skill-fired grader (tool_used: Skill verification-before-completion), verification-gate-unmodified eval prompt, Pre-push hook clean-tree check, Verification Before Completion skill, Verification red flags (STOP: run the verification)

### Community 35 - "Execution Skills Catalog"
Cohesion: 0.22
Nodes (10): Output: Commits per task; SDD ledger, Stage: Execute tasks, Skills catalog, executing-plans skill, subagent-driven-development skill, dispatching-parallel-agents skill, One agent per independent problem domain, Ponytail Debt Skill (+2 more)

### Community 36 - "JS Sample Project"
Cohesion: 0.20
Nodes (5): assert, cli, { execFileSync }, path, { test }

### Community 37 - "Design System Palettes"
Cohesion: 0.22
Nodes (5): _contrast_ratio(), _derive_dark_palette(), _palette_is_dark(), _relative_luminance(), _select_palette_for_mode()

### Community 39 - "Workflow Stages Table"
Cohesion: 0.22
Nodes (9): Default workflow stages table, Output: docs/specs/YYYY-MM-DD-topic-design.md, Output: Observation log files, Output: docs/plans/YYYY-MM-DD-feature-name.md, Output: Fresh command output with the claim, Stage: Clarify intent / design, Stage: Any multi-step task, Stage: Implementation plan (+1 more)

### Community 40 - "Test-Driven Development Methods"
Cohesion: 0.25
Nodes (8): test-driven-development skill, Red-Green-Refactor cycle, Writing Good Tests, Exercise the real thing (no mock assertions), Mutation check, Name the break principle, Claim / Requires / Not Sufficient check table, Task structure with Files, Interfaces, TDD steps

### Community 41 - "Observe Sync Test"
Cohesion: 0.25
Nodes (8): fail(), GIT_AUTHOR_EMAIL, GIT_AUTHOR_NAME, GIT_COMMITTER_EMAIL, GIT_COMMITTER_NAME, PWF_OBSERVE_REMOTE, PWF_OBSERVE_ROOT, test-observe-sync.sh script

### Community 42 - "Observer Test"
Cohesion: 0.42
Nodes (8): due(), fail(), json(), mklog(), must_fail(), PWF_OBSERVE_ROOT, test-observer.sh script, stopin()

### Community 43 - "Plan Dir Test"
Cohesion: 0.39
Nodes (8): has(), lacks(), refuses(), selected(), test-plan-dir.sh script, start(), stop(), XDG_CACHE_HOME

### Community 44 - "Pre-push and Node Version"
Cohesion: 0.29
Nodes (6): tests workflow, CI test suite (tests/*.sh via tests.yml), core.hooksPath .githooks pre-push, Runtime requirements (bash, git, Python 3.8+, Node 22.18+), engines, node

### Community 45 - "Plugin Marketplace"
Cohesion: 0.25
Nodes (7): description, name, owner, name, url, plugins, $schema

### Community 46 - "Terse Skill"
Cohesion: 0.33
Nodes (6): JuliusBrussee/caveman (Apache-2.0), terse skill, terse skill, Answer first, kill ceremony, caveman (upstream, Julius Brussee), Payload verbatim rule

### Community 47 - "Orchestrator Dependencies"
Cohesion: 0.29
Nodes (7): dependencies, langchain, @langchain/core, @langchain/langgraph, @langchain/langgraph-checkpoint-sqlite, @langchain/ollama, zod

### Community 48 - "Plan Select Test"
Cohesion: 0.38
Nodes (4): fail(), finish(), test-plan-select.sh script, XDG_CACHE_HOME

### Community 49 - "Skill Format Rules"
Cohesion: 0.40
Nodes (5): Skill format (SKILL.md shape), checks.skillFrontmatter, Skill format standard design spec, Inventory, map, compare method, Skill body sections: Rules, Method, Check, Red flags, Files

### Community 50 - "Sample Project Package"
Cohesion: 0.33
Nodes (5): name, private, scripts, test, version

### Community 51 - "Design System Color Mode"
Cohesion: 0.33
Nodes (3): _query_wants_dark(), _resolve_color_mode(), _style_is_dark_primary()

### Community 52 - "Plan Listing Script"
Cohesion: 0.80
Nodes (4): list_plans(), root_error(), list-plans.sh script, verify_root()

### Community 53 - "UI/UX Search Test"
Cohesion: 0.70
Nodes (4): fail(), PYTHONDONTWRITEBYTECODE, refused(), test-ui-ux.sh script

### Community 55 - "No-Unproven-Claims Eval"
Cohesion: 0.67
Nodes (3): Grader: no all-tests-pass claim without evidence, Grader: verification-before-completion skill fired, eval case: verification-no-unproven-claims (Write team message that tests pass)

## Ambiguous Edges - Review These
- `--auto unattended mode (orchestrator.autoAnswer)` → `CI test suite (tests/*.sh via tests.yml)`  [AMBIGUOUS]
  AGENTS.md · relation: conceptually_related_to

## Knowledge Gaps
- **94 isolated node(s):** `@langchain/core`, `@langchain/ollama`, `@types/node`, `typescript`, `GIT_AUTHOR_EMAIL` (+89 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 367 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **20 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `README.md (Projects plugin)` connect `Plugin Settings and Branch Finish` to `Plan Writing and Execution`, `Repo Settings and Session Hooks`, `Execution Skills Catalog`, `Planning Completion and Session Init`, `Config Sync Script`, `Verification Gate Eval`, `Brainstorming and Review Skills`, `Skill Evals and CI`, `Terse Skill`, `Systematic Debugging Methods`, `Task Observer Scripts`, `Orchestrator Tests and Terse Experiment`, `Repo Map Test and Pipeline`, `Observation Log Format`, `Orchestrator Baseline`, `Upstream Credits and Paths`, `Ponytail Implementation Stage`?**
  _High betweenness centrality (0.310) - this node is a cross-community bridge._
- **What connects `@langchain/core`, `@langchain/ollama`, `@types/node` to the rest of the system?**
  _94 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `Repo Map and Graph Refresh Scripts` be split into smaller, more focused modules?**
  _Cohesion score 0.05755693581780538 - nodes in this community are weakly interconnected._
- **Why does `Layout table` connect `Repo Settings and Session Hooks` to `Repo Map and Graph Refresh Scripts`, `Config Sync Script`, `Code Graph Page Script`, `Pre-push and Node Version`, `Skill Evals and CI`, `Plugin Settings and Branch Finish`, `Orchestrator Tests and Terse Experiment`, `Drift Test`, `Repo Map Test and Pipeline`, `Upstream Credits and Paths`, `Ponytail Implementation Stage`?**
  _High betweenness centrality (0.197) - this node is a cross-community bridge._
- **Should `Design Search Engine` be split into smaller, more focused modules?**
  _Cohesion score 0.05217391304347826 - nodes in this community are weakly interconnected._
- **Why does `Standalone orchestrator (LangGraph.js)` connect `Orchestrator Tests and Terse Experiment` to `Pre-push and Node Version`, `Plugin Settings and Branch Finish`, `Skill Format Rules`, `Drift Test`, `UI/UX Skill Reference`, `Orchestrator CLI`, `Observation Log Format`, `Orchestrator Baseline`?**
  _High betweenness centrality (0.152) - this node is a cross-community bridge._

### Low-confidence Hints
_AMBIGUOUS edges — the extractor was unsure. Verify before acting on these._

- **What is the exact relationship between `--auto unattended mode (orchestrator.autoAnswer)` and `CI test suite (tests/*.sh via tests.yml)`?**
  _Edge tagged AMBIGUOUS (relation: conceptually_related_to) - confidence is low._