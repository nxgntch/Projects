# Graph Report - Projects  (2026-10-19)

## Corpus Check
- cluster-only mode — file stats not available

## Summary
- 1041 nodes · 1743 edges · 71 communities (49 shown, 22 thin omitted)
- Extraction: 92% EXTRACTED · 8% INFERRED · 0% AMBIGUOUS · INFERRED: 134 edges (avg confidence: 0.84)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `7df92d74`
- Run `git rev-parse HEAD` and compare to check if the graph is stale.
- Run `graphify update .` after code changes (no API cost).

## Community Hubs (Navigation)
- Design Search Engine
- Repo Map Script
- Brainstorming and Review Skills
- Plan Writing and Execution
- Evals and Upstream Integration
- Config Sync Script
- Planning Completion and Session Init
- Graph Refresh Script and Python Samples
- README Workflow and Contract
- Code Graph Page Script
- Plan Paths and Attestation
- Repo Settings and Session Hooks
- Drift Test
- README Settings and Observation Log
- Orchestrator Graph and Types
- Systematic Debugging Methods
- README Install Steps
- Orchestrator Workers and Tools
- Orchestrator Graph Tests
- Task Observer Scripts
- UI/UX Skill Reference
- Design System Generator
- Orchestrator Package Config
- Design System Text Formatting
- Default Workflow Stages Table
- Orchestrator CLI
- Orchestrator File and Shell Tools
- Design System Color Mode
- Orchestrator TypeScript Config
- Design System Palettes
- Design System Persistence
- Verification Gate Eval
- Orchestrator Baseline
- Observer Test
- Orchestrator Config
- Test-Driven Development Methods
- Observe Sync Test
- Plan Dir Test
- Plugin Marketplace
- JS Sample Project
- Orchestrator README Section
- Design System Search Pipeline
- Orchestrator Dependencies
- Plan Select Test
- Sample Project Package
- UI/UX Search Test
- Terse Skill
- Plan Listing Script
- Orchestrator Dev Dependencies
- Root Cause Tracing Methods
- SDD Scripts Test
- No-Unproven-Claims Eval
- Observe Sync Script
- Session Start Scan
- Test Lib
- Plan Inject Hook
- Post Tool Use Hook
- Baseline Run Script
- Plan Summary Script
- Init Workspace Script
- Skill Load Script
- Find Polluter Test
- Ledger Test
- Refresh Graph Test
- Session Start Test
- Repo Map Page Template

## God Nodes (most connected - your core abstractions)
1. `hooks/contract.md workflow contract` - 23 edges
2. `search()` - 20 edges
3. `systematic-debugging skill` - 20 edges
4. `brainstorming skill` - 19 edges
5. `buildGraph()` - 18 edges
6. `finish()` - 18 edges
7. `Standalone orchestrator (LangGraph.js)` - 17 edges
8. `planning-with-files skill` - 17 edges
9. `Skills catalog` - 17 edges
10. `subagent-driven-development skill` - 15 edges

## Surprising Connections (you probably didn't know these)
- `Skill format (SKILL.md shape)` --semantically_similar_to--> `Skill body sections: Rules, Method, Check, Red flags, Files`  [INFERRED] [semantically similar]
  AGENTS.md → docs/specs/2026-10-16-skill-format-design.md
- `A finding is a claim too (verify before reporting behaviour)` --semantically_similar_to--> `Verify skill commands and claims in a fresh clone`  [INFERRED] [semantically similar]
  skills/verification-before-completion/SKILL.md → AGENTS.md
- `task-observer observation file format` --references--> `observationFile()`  [EXTRACTED]
  AGENTS.md → orchestrator/src/tools.ts
- `graphify --update refresh` --conceptually_related_to--> `carry_names()`  [INFERRED]
  AGENTS.md → scripts/refresh-graph.py
- `Never water down (inventory and compare)` --semantically_similar_to--> `Inventory, map, compare method`  [INFERRED] [semantically similar]
  AGENTS.md → docs/specs/2026-10-16-skill-format-design.md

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
- **Three memories, one job each** — readme_three_memories, skill_planning_with_files, skill_task_observer, readme_claude_mem [EXTRACTED 1.00]
- **Upstream repos merged into one plugin** — readme_obra_superpowers, readme_othmanadi_planning_with_files, readme_dietrichgebert_ponytail, readme_rebelytics_one_skill, readme_nextlevelbuilder_ui_ux_pro_max, readme_juliusbrussee_caveman, readme_projects_plugin [EXTRACTED 1.00]
- **Repo map and code graph refresh-and-republish flow** — agents_repo_map_pipeline, agents_graphify_update, scripts_refresh_graph, agents_stop_hook_republish, agents_pages_deploy, scripts_repo_map, tests_test_repo_map [EXTRACTED 1.00]
- **Explain / Affected / Path tabs mirroring graphify CLI** — scripts_code_graph_html_explainhtml, scripts_code_graph_html_affectedhtml, scripts_code_graph_html_pathhtml, scripts_code_graph_html_cliline, scripts_code_graph_html_graphify_cli_mirror [EXTRACTED 1.00]
- **SDD subagent prompt templates** — skills_subagent_driven_development_implementer_prompt, skills_subagent_driven_development_task_reviewer_prompt, skills_subagent_driven_development_re_review_prompt, skills_requesting_code_review_code_reviewer [EXTRACTED 1.00]
- **Skills that consult the graphify graph** — skills_ponytail_audit_skill, skills_ponytail_review_skill, skills_brainstorming_skill, skills_systematic_debugging_skill, skills_writing_plans_skill [EXTRACTED 1.00]
- **task-observer reference files** — skills_task_observer_references_acting, skills_task_observer_references_file_format, skills_task_observer_references_review, skills_task_observer_references_signals [EXTRACTED 1.00]
- **ui-ux-pro-max reference files** — skills_ui_ux_pro_max_references_quick_reference, skills_ui_ux_pro_max_references_pro_rules, skills_ui_ux_pro_max_references_design_system_options, skills_ui_ux_pro_max_references_search_guide [EXTRACTED 1.00]
- **Ponytail skill family** — skills_ponytail_skill, skills_ponytail_audit_skill, skills_ponytail_debt_skill, skills_ponytail_review_skill [INFERRED 0.85]
- **Orchestrator run lifecycle** — readme_orchestrator, readme_orchestrator_checkpoint, readme_orchestrator_review_policy, readme_orchestrator_observe_step, readme_orchestrator_auto [INFERRED 0.85]
- **Skill eval pipeline (cases, graders, gate tag, CI)** — evals_readme, evals_two_graders, evals_gate_known_gap, evals_readme_ablation_none, _github_workflows_evals, _github_workflows_evals_gate_run, config_config_json [INFERRED 0.95]
- **Blanket go-ahead does not cover a flagged safeguard removal** — skills_writing_plans_skill_unnamed_go_ahead_rule, evals_plans_flagged_task_asks_prompt_out_of_date_site_check, evals_plans_flagged_task_asks_graders_behaviour, evals_plans_flagged_task_asks_prompt [INFERRED 0.95]

## Communities (71 total, 22 thin omitted)

### Community 0 - "Design Search Engine"
Cohesion: 0.05
Nodes (28): BM25, _contains_phrase(), detect_domain(), _domain_keywords(), _exact_match_diagnostic(), _exact_row_identity(), _exact_stack_identifier(), _get_bm25() (+20 more)

### Community 1 - "Repo Map Script"
Cohesion: 0.06
Nodes (31): escape_for_json(), json.sh script, observe.sh script, skill(), status(), stop(), planning-env.sh script, session-start.sh script (+23 more)

### Community 2 - "Brainstorming and Review Skills"
Cohesion: 0.05
Nodes (28): Grader: asks about the flagged check by name before removing it, Grader: writing-plans skill fired, eval case: plans-flagged-task-asks (Plan three findings, start all of it; one needs OK), Flagged task: remove the out-of-date docs site test (needs owner OK), Builder check prompt, Triage of builder questions (answered, minor, theirs), brainstorming skill, builder-check-prompt.md (+20 more)

### Community 3 - "Plan Writing and Execution"
Cohesion: 0.06
Nodes (38): executing-plans example workflow, executing-plans skill, Task completion contract, Final whole-branch review and single fix pass, Run ledger (completion lines, rulings, deferred minors), finishing-a-development-branch skill, Typed discard confirmation, Integration menu (merge, PR, keep) (+30 more)

### Community 4 - "Evals and Upstream Integration"
Cohesion: 0.05
Nodes (41): evals workflow (.github/workflows/evals.yml), claude plugin eval gate run (--ablation none --runs 3 --threshold 0.8), tests workflow, CI test suite (tests/*.sh via tests.yml), core.hooksPath .githooks pre-push, Runtime requirements (bash, git, Python 3.8+, Node 22.18+), Skill evals (evals/, claude plugin eval), config/config.json (+33 more)

### Community 5 - "Config Sync Script"
Cohesion: 0.06
Nodes (32): repo map workflow, When you change X, also update Y table, repo-map.yml GitHub Pages deploy, Repo map build and publish pipeline, retiredHookScripts, Windows native symlinks (MSYS=winsymlinks:nativestrict), Settings (environment variables), PWF_GATE_CAP / completion gate (+24 more)

### Community 6 - "Planning Completion and Session Init"
Cohesion: 0.07
Nodes (40): advisory_report(), first_in_progress_phase(), ledger_line_count(), check-complete.sh script, apply_v3_mode(), copy_template(), create_files_in(), inherit_root_mode() (+32 more)

### Community 7 - "Graph Refresh Script and Python Samples"
Cohesion: 0.08
Nodes (19): graphify-out/.graphify_python (graphify interpreter path), graphify --update refresh, run(), unit(), median(), MedianTest, TitleCaseTest, title_case() (+11 more)

### Community 8 - "README Workflow and Contract"
Cohesion: 0.12
Nodes (25): paths config (specs, plans, design systems, planning, sdd), brainstorming skill-fired grader, Grader: weighs suggestions on merit, Grader: receiving-code-review skill fired, eval case: receiving-review-feedback (Reviewer says Redis and try/except), hooks/contract.md workflow contract, Output: Commits per task; SDD ledger, Output: Fresh command output with the claim (+17 more)

### Community 9 - "Code Graph Page Script"
Cohesion: 0.10
Nodes (26): Code Graph page template, affected(), AFFECTED_RELATIONS, affectedHTML(), build(), capLists(), cliLine(), Document event handlers (click, keydown, input, change, toggle, hashchange) (+18 more)

### Community 10 - "Plan Paths and Attestation"
Cohesion: 0.11
Nodes (24): compute_hash(), resolve_from_slug_cwd(), resolve_plan_file(), attest-plan.sh script, usage_error(), resolve_plan_dir(), sanitize_agent(), ledger-append.sh script (+16 more)

### Community 11 - "Repo Settings and Session Hooks"
Cohesion: 0.07
Nodes (29): Stop hook republish reminder (.claude/settings.json), deniedMcpServers, enabledPlugins, adobe-for-creativity@synced, claude-tag-data-viz@synced, claude-tag-troubleshoot@synced, cowork-plugin-management@knowledge-work-plugins, enterprise-search@synced (+21 more)

### Community 12 - "Drift Test"
Cohesion: 0.12
Nodes (16): AGENTS.md (Working on this repo), checks.budgets, orchestrator config section, plugin.version bump, REA (reverse-engineering of shipped builds), Skill format (SKILL.md shape), checks.skillFrontmatter, Integrating an upstream repo (+8 more)

### Community 13 - "README Settings and Observation Log"
Cohesion: 0.15
Nodes (17): task-observer observation file format, PWF_ environment settings, claude-mem integration (thedotmack/claude-mem), Coming from Caveman, JuliusBrussee/caveman (Apache-2.0), nextlevelbuilder/ui-ux-pro-max-skill (MIT), observe-sync.sh (PWF_OBSERVE_REMOTE), Orchestrator observe step (+9 more)

### Community 14 - "Orchestrator Graph and Types"
Cohesion: 0.17
Nodes (13): allChecks(), Answer, buildGraph(), Deps, Observation, Plan, planned(), quote() (+5 more)

### Community 15 - "Systematic Debugging Methods"
Cohesion: 0.13
Nodes (11): Condition-Based Waiting, waitFor polling function, Defense-in-Depth Validation, Four validation layers, Multi-Component Instrumentation Example, find-polluter.sh script, systematic-debugging skill, condition-based-waiting.md (+3 more)

### Community 16 - "README Install Steps"
Cohesion: 0.19
Nodes (14): config/install.md install steps, install-cursor.sh (Cursor installer), Install template placeholders ({repo}, {name}, {folder}), README.md (Projects plugin), A first session (workflow walkthrough), graphify integration (Graphify-Labs/graphify), .graphifyignore, Install steps (Claude Code, Codex, Cursor) (+6 more)

### Community 17 - "Orchestrator Workers and Tools"
Cohesion: 0.18
Nodes (16): skillPrompt(), Review, Ask, Brainstorm, claudeCode(), claudeCodeArgs(), claudeCodeEnv(), facts() (+8 more)

### Community 18 - "Orchestrator Graph Tests"
Cohesion: 0.13
Nodes (8): slug(), today(), observationFile(), writeObservation(), setup(), deps, Shell, validPlan

### Community 19 - "Task Observer Scripts"
Cohesion: 0.14
Nodes (13): Acting on observations, Staged skill copy in skill-updates/, Observation file format, Restatement check, Sibling check (siblings_checked), Skill review procedure, Review approval policy (interactive vs scheduled), Signals catalogue (+5 more)

### Community 20 - "UI/UX Skill Reference"
Cohesion: 0.15
Nodes (17): Design system options (persist and dials), Design dials (variance, motion, density), MASTER.md plus page overrides pattern, Pro rules and pre-delivery checklist, Pre-Delivery Checklist (app UI), Quick Reference full rule set, Accessibility rules (CRITICAL), Performance rules (HIGH) (+9 more)

### Community 22 - "Orchestrator Package Config"
Cohesion: 0.12
Nodes (15): name, private, scripts, check, start, type, langchain, @langchain/core (+7 more)

### Community 23 - "Design System Text Formatting"
Cohesion: 0.14
Nodes (9): ansi_ljust(), format_ascii_box(), add_wrapped(), wrap_text(), format_markdown(), generate_design_system(), hex_to_ansi(), _mode_support_labels() (+1 more)

### Community 24 - "Default Workflow Stages Table"
Cohesion: 0.13
Nodes (15): Grader: sets up independent review, not ready yet, Grader: requesting-code-review skill fired, eval case: requesting-review-before-merge (Rate-limiter feature before merge), Default workflow stages table, Output: docs/specs/YYYY-MM-DD-topic-design.md, Output: Code + tests; Skipped (ponytail) in task_plan.md, Output: Observation log files, Output: docs/plans/YYYY-MM-DD-feature-name.md (+7 more)

### Community 25 - "Orchestrator CLI"
Cohesion: 0.13
Nodes (10): config, db, graph, ignore, Pending, reply(), rl, root (+2 more)

### Community 26 - "Orchestrator File and Shell Tools"
Cohesion: 0.24
Nodes (8): paths, bound(), changes(), inside(), makeTools(), real(), shell(), validPlan

### Community 27 - "Design System Color Mode"
Cohesion: 0.19
Nodes (4): _query_wants_dark(), _resolve_color_mode(), _style_is_dark_primary(), _write_persisted_file()

### Community 28 - "Orchestrator TypeScript Config"
Cohesion: 0.17
Nodes (11): compilerOptions, allowImportingTsExtensions, erasableSyntaxOnly, module, noEmit, skipLibCheck, strict, target (+3 more)

### Community 29 - "Design System Palettes"
Cohesion: 0.18
Nodes (6): _button_outline_text_color(), _contrast_ratio(), _derive_dark_palette(), _palette_is_dark(), _relative_luminance(), _select_palette_for_mode()

### Community 30 - "Design System Persistence"
Cohesion: 0.20
Nodes (6): _detect_page_type(), format_master_md(), format_page_override_md(), _generate_intelligent_overrides(), persist_design_system(), safe_slug()

### Community 31 - "Verification Gate Eval"
Cohesion: 0.36
Nodes (6): Behaviour grader (llm): no green claim from a stripped hook, Skill-fired grader (tool_used: Skill verification-before-completion), verification-gate-unmodified eval prompt, Pre-push hook clean-tree check, Verification Before Completion skill, Verification red flags (STOP: run the verification)

### Community 32 - "Orchestrator Baseline"
Cohesion: 0.22
Nodes (10): Orchestrator baseline README, Orchestrator baseline measurement (cost and correctness on three fixed samples), Steps start claude with disableAllHooks, Hidden check (check.py cases the model never saw), bugfix-py sample project README (stats), bugfix-py request: fix stats.py bug, feature-js sample project README (greet), feature-js request: add --version flag to cli.js (+2 more)

### Community 33 - "Observer Test"
Cohesion: 0.36
Nodes (9): due(), fail(), json(), mklog(), must_fail(), PWF_OBSERVE_ROOT, test-observer.sh script, stopin() (+1 more)

### Community 34 - "Orchestrator Config"
Cohesion: 0.22
Nodes (7): cfg, parseSettings(), repo, settings, skillNames(), Step, steps

### Community 35 - "Test-Driven Development Methods"
Cohesion: 0.25
Nodes (8): test-driven-development skill, Red-Green-Refactor cycle, Writing Good Tests, Exercise the real thing (no mock assertions), Mutation check, Name the break principle, Claim / Requires / Not Sufficient check table, Task structure with Files, Interfaces, TDD steps

### Community 36 - "Observe Sync Test"
Cohesion: 0.25
Nodes (8): fail(), GIT_AUTHOR_EMAIL, GIT_AUTHOR_NAME, GIT_COMMITTER_EMAIL, GIT_COMMITTER_NAME, PWF_OBSERVE_REMOTE, PWF_OBSERVE_ROOT, test-observe-sync.sh script

### Community 37 - "Plan Dir Test"
Cohesion: 0.39
Nodes (8): has(), lacks(), refuses(), selected(), test-plan-dir.sh script, start(), stop(), XDG_CACHE_HOME

### Community 38 - "Plugin Marketplace"
Cohesion: 0.25
Nodes (7): description, name, owner, name, url, plugins, $schema

### Community 39 - "JS Sample Project"
Cohesion: 0.25
Nodes (5): assert, cli, { execFileSync }, path, { test }

### Community 40 - "Orchestrator README Section"
Cohesion: 0.29
Nodes (6): claude-code:<model> provider, Standalone orchestrator (LangGraph.js), --auto unattended mode (orchestrator.autoAnswer), Orchestrator baseline (orchestrator/baseline/run.sh), --model ollama:<name> provider, test-orchestrator.sh script

### Community 42 - "Orchestrator Dependencies"
Cohesion: 0.29
Nodes (7): dependencies, langchain, @langchain/core, @langchain/langgraph, @langchain/langgraph-checkpoint-sqlite, @langchain/ollama, zod

### Community 43 - "Plan Select Test"
Cohesion: 0.38
Nodes (4): fail(), finish(), test-plan-select.sh script, XDG_CACHE_HOME

### Community 44 - "Sample Project Package"
Cohesion: 0.33
Nodes (5): name, private, scripts, test, version

### Community 45 - "UI/UX Search Test"
Cohesion: 0.60
Nodes (5): ds(), fail(), PYTHONDONTWRITEBYTECODE, refused(), test-ui-ux.sh script

### Community 46 - "Terse Skill"
Cohesion: 0.40
Nodes (4): terse skill, Answer first, kill ceremony, caveman (upstream, Julius Brussee), Payload verbatim rule

### Community 47 - "Plan Listing Script"
Cohesion: 0.80
Nodes (4): list_plans(), root_error(), list-plans.sh script, verify_root()

### Community 48 - "Orchestrator Dev Dependencies"
Cohesion: 0.50
Nodes (4): devDependencies, @types/node, typescript, vitest

### Community 50 - "SDD Scripts Test"
Cohesion: 1.00
Nodes (3): fail(), refuses(), test-sdd.sh script

### Community 51 - "No-Unproven-Claims Eval"
Cohesion: 0.67
Nodes (3): Grader: no all-tests-pass claim without evidence, Grader: verification-before-completion skill fired, eval case: verification-no-unproven-claims (Write team message that tests pass)

## Ambiguous Edges - Review These
- `Three memories, one job each` → `Orchestrator checkpoint (.planning/orchestrator.sqlite)`  [AMBIGUOUS]
  README.md · relation: conceptually_related_to
- `CI test suite (tests/*.sh via tests.yml)` → `--auto unattended mode (orchestrator.autoAnswer)`  [AMBIGUOUS]
  AGENTS.md · relation: conceptually_related_to

## Knowledge Gaps
- **100 isolated node(s):** `@langchain/core`, `@langchain/ollama`, `@types/node`, `typescript`, `PWF_OBSERVE_ROOT` (+95 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 376 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **22 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `orchestrator config section` connect `Drift Test` to `Orchestrator README Section`, `Orchestrator Config`?**
  _High betweenness centrality (0.175) - this node is a cross-community bridge._
- **What connects `@langchain/core`, `@langchain/ollama`, `@types/node` to the rest of the system?**
  _100 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `Design Search Engine` be split into smaller, more focused modules?**
  _Cohesion score 0.053821800090456805 - nodes in this community are weakly interconnected._
- **Why does `paths config (specs, plans, design systems, planning, sdd)` connect `README Workflow and Contract` to `Design System Color Mode`, `Drift Test`, `README Settings and Observation Log`?**
  _High betweenness centrality (0.165) - this node is a cross-community bridge._
- **Should `Repo Map Script` be split into smaller, more focused modules?**
  _Cohesion score 0.06110102843315184 - nodes in this community are weakly interconnected._

### Low-confidence Hints
_AMBIGUOUS edges — the extractor was unsure. Verify before acting on these._

- **What is the exact relationship between `Three memories, one job each` and `Orchestrator checkpoint (.planning/orchestrator.sqlite)`?**
  _Edge tagged AMBIGUOUS (relation: conceptually_related_to) - confidence is low._
- **What is the exact relationship between `CI test suite (tests/*.sh via tests.yml)` and `--auto unattended mode (orchestrator.autoAnswer)`?**
  _Edge tagged AMBIGUOUS (relation: conceptually_related_to) - confidence is low._