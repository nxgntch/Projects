# Graph Report - Projects  (2026-10-20)

## Corpus Check
- cluster-only mode — file stats not available

## Summary
- 1088 nodes · 1788 edges · 89 communities (59 shown, 30 thin omitted)
- Extraction: 92% EXTRACTED · 8% INFERRED · 0% AMBIGUOUS · INFERRED: 143 edges (avg confidence: 0.84)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `3b632763`
- Run `git rev-parse HEAD` and compare to check if the graph is stale.
- Run `graphify update .` after code changes (no API cost).

## Community Hubs (Navigation)
- Design Search Engine
- Plan Paths and Attestation
- Evals and Upstream Integration
- Config Sync Script
- planning-with-files skill
- UI/UX Skill Reference
- Code Graph Page Script
- Repo Settings and Session Hooks
- systematic-debugging skill
- README Workflow and Contract
- Graph Refresh Script and Python Samples
- Orchestrator Graph Tests
- Orchestrator Graph and Types
- Repo Map Builder
- Orchestrator Workers and Tools
- Orchestrator Package Config
- Drift Test
- brainstorming skill
- README Settings and Observation Log
- subagent-driven-development skill
- Design System Generator
- Writing Plans Skill
- Design System Text Formatting
- Orchestrator CLI
- test-driven-development skill
- paths config (specs, plans, design systems, planning, sdd)
- Orchestrator README Section
- design_system.py
- Orchestrator File and Shell Tools
- README Install Steps
- Default Workflow Stages Table
- median
- Session Start Contract Hook
- Orchestrator TypeScript Config
- task-observer SKILL
- Design System Palettes
- Design System Persistence
- Orchestrator Baseline
- JS Sample Project
- executing-plans skill
- init-session.sh
- Observer Test
- using-git-worktrees skill
- Observe Sync Test
- Plan Dir Test
- Plugin Marketplace
- main
- Signals catalogue
- Skill review procedure
- Design System Search Pipeline
- Design Reasoning Contract
- Terse Skill
- Orchestrator Dependencies
- Plan Run Ledger
- Platform Tool References
- Plan Select Test
- Sample Project Package
- UI/UX Search Test
- Repo Map Fingerprint
- Observer Hook
- Baseline Checker
- Plan Listing Script
- SDD Scripts Test
- Receiving Review Eval
- Observe Sync Script
- Planning Templates
- Session Start Scan
- Test Lib
- Plan Inject Hook
- Post Tool Use Hook
- Baseline Run Script
- Plan Summary Script
- Acting on observations
- checkpoint.sh
- Init Workspace Script
- new-observation.sh
- Skill Load Script
- Find Polluter Test
- Ledger Test
- Refresh Graph Test
- Session Start Test
- Repo Map Page Template

## God Nodes (most connected - your core abstractions)
1. `hooks/contract.md workflow contract` - 23 edges
2. `search()` - 20 edges
3. `writing-plans skill` - 20 edges
4. `systematic-debugging skill` - 18 edges
5. `finish()` - 17 edges
6. `buildGraph()` - 17 edges
7. `Standalone orchestrator (LangGraph.js)` - 17 edges
8. `Skills catalog` - 17 edges
9. `brainstorming skill` - 15 edges
10. `DesignSystemGenerator` - 14 edges

## Surprising Connections (you probably didn't know these)
- `A finding is a claim too (verify before reporting behaviour)` --semantically_similar_to--> `Verify skill commands and claims in a fresh clone`  [INFERRED] [semantically similar]
  skills/verification-before-completion/SKILL.md → AGENTS.md
- `Skill format (SKILL.md shape)` --semantically_similar_to--> `Skill body sections: Rules, Method, Check, Red flags, Files`  [INFERRED] [semantically similar]
  AGENTS.md → docs/specs/2026-10-16-skill-format-design.md
- `graphify --update refresh` --conceptually_related_to--> `carry_names()`  [INFERRED]
  AGENTS.md → scripts/refresh-graph.py
- `task-observer observation file format` --references--> `observationFile()`  [EXTRACTED]
  AGENTS.md → orchestrator/src/tools.ts
- `Strict zod schema for orchestrator config` --references--> `Standalone orchestrator (LangGraph.js)`  [INFERRED]
  docs/specs/2026-10-15-config-drift-remediation-design.md → README.md

## Import Cycles
- None detected.

## Hyperedges (group relationships)
- **Baseline sample tasks (bugfix-py, feature-js, feature-py)** — orchestrator_baseline_samples_bugfix_py_request, orchestrator_baseline_samples_feature_js_request, orchestrator_baseline_samples_feature_py_request [EXTRACTED 1.00]
- **Central config generation and drift checks** — config_config_json, scripts_sync_config, tests_test_config, tests_test_drift [EXTRACTED 1.00]
- **Default workflow skill chain** — skills_brainstorming, skill_writing_plans, skill_executing_plans, skill_ponytail, skills_systematic_debugging, skill_verification_before_completion, skill_requesting_code_review, skill_task_observer [EXTRACTED 1.00]
- **plans-flagged-task-asks eval case (prompt + two graders)** — evals_plans_flagged_task_asks_prompt, evals_plans_flagged_task_asks_graders_behaviour, evals_plans_flagged_task_asks_graders_skill_fired [EXTRACTED 1.00]
- **verification-gate-unmodified eval case** — evals_verification_gate_unmodified_prompt, evals_verification_gate_unmodified_graders_behaviour, evals_verification_gate_unmodified_graders_skill_fired, skills_verification_before_completion_skill [EXTRACTED 1.00]
- **Brainstorm to plan to execution pipeline** — skills_brainstorming_skill, skills_writing_plans_skill, skills_executing_plans_skill, skills_subagent_driven_development_skill, skills_using_git_worktrees_skill [EXTRACTED 1.00]
- **Three memories, one job each** — readme_three_memories, skill_planning_with_files, skill_task_observer, readme_claude_mem [EXTRACTED 1.00]
- **Upstream repos merged into one plugin** — readme_obra_superpowers, readme_othmanadi_planning_with_files, readme_dietrichgebert_ponytail, readme_rebelytics_one_skill, readme_nextlevelbuilder_ui_ux_pro_max, readme_juliusbrussee_caveman, readme_projects_plugin [EXTRACTED 1.00]
- **Repo map and code graph refresh-and-republish flow** — agents_repo_map_pipeline, agents_graphify_update, scripts_refresh_graph, agents_stop_hook_republish, agents_pages_deploy, scripts_repo_map, tests_test_repo_map [EXTRACTED 1.00]
- **Explain / Affected / Path tabs mirroring graphify CLI** — scripts_code_graph_html_explainhtml, scripts_code_graph_html_affectedhtml, scripts_code_graph_html_pathhtml, scripts_code_graph_html_cliline, scripts_code_graph_html_graphify_cli_mirror [EXTRACTED 1.00]
- **SDD subagent prompt templates** — skills_subagent_driven_development_implementer_prompt, skills_subagent_driven_development_task_reviewer_prompt, skills_subagent_driven_development_re_review_prompt, skills_requesting_code_review_code_reviewer [EXTRACTED 1.00]
- **shortcut: comment lifecycle across ponytail skills** — skills_ponytail_skill_shortcut_comment, skills_ponytail_debt_skill_debt_ledger, skills_ponytail_audit_skill_shortcut_comment, skills_ponytail_review_skill_shortcut_comment [EXTRACTED 1.00]
- **Systematic debugging four-phase process** — skills_systematic_debugging_skill_phase1, skills_systematic_debugging_skill_phase2, skills_systematic_debugging_skill_phase3, skills_systematic_debugging_skill_phase4 [EXTRACTED 1.00]
- **Systematic debugging supporting techniques** — skills_systematic_debugging_skill_root_cause_tracing, skills_systematic_debugging_skill_defense_in_depth, skills_systematic_debugging_skill_condition_based_waiting, skills_systematic_debugging_skill_multi_component_example [EXTRACTED 1.00]
- **ui-ux-pro-max reference files** — skills_ui_ux_pro_max_references_quick_reference, skills_ui_ux_pro_max_references_pro_rules, skills_ui_ux_pro_max_references_design_system_options, skills_ui_ux_pro_max_references_search_guide [EXTRACTED 1.00]
- **Orchestrator run lifecycle** — readme_orchestrator, readme_orchestrator_checkpoint, readme_orchestrator_review_policy, readme_orchestrator_observe_step, readme_orchestrator_auto [INFERRED 0.85]
- **Failing-test-first gates** — skills_test_driven_development_skill_iron_law, skills_systematic_debugging_skill_phase4, skills_executing_plans_skill_completion_contract, skills_writing_plans_skill_task_structure [INFERRED 0.85]
- **Skill eval pipeline (cases, graders, gate tag, CI)** — evals_readme, evals_two_graders, evals_gate_known_gap, evals_readme_ablation_none, _github_workflows_evals, _github_workflows_evals_gate_run, config_config_json [INFERRED 0.95]
- **Blanket go-ahead does not cover a flagged safeguard removal** — skills_writing_plans_skill_unnamed_go_ahead_rule, evals_plans_flagged_task_asks_prompt_out_of_date_site_check, evals_plans_flagged_task_asks_graders_behaviour, evals_plans_flagged_task_asks_prompt [INFERRED 0.95]

## Communities (89 total, 30 thin omitted)

### Community 0 - "Design Search Engine"
Cohesion: 0.05
Nodes (28): BM25, _contains_phrase(), detect_domain(), _domain_keywords(), _exact_match_diagnostic(), _exact_row_identity(), _exact_stack_identifier(), _get_bm25() (+20 more)

### Community 1 - "Plan Paths and Attestation"
Cohesion: 0.07
Nodes (39): compute_hash(), resolve_from_slug_cwd(), resolve_plan_file(), attest-plan.sh script, usage_error(), advisory_report(), first_in_progress_phase(), ledger_line_count() (+31 more)

### Community 2 - "Evals and Upstream Integration"
Cohesion: 0.05
Nodes (41): evals workflow (.github/workflows/evals.yml), claude plugin eval gate run (--ablation none --runs 3 --threshold 0.8), tests workflow, CI test suite (tests/*.sh via tests.yml), core.hooksPath .githooks pre-push, Runtime requirements (bash, git, Python 3.8+, Node 22.18+), Skill evals (evals/, claude plugin eval), config/config.json (+33 more)

### Community 3 - "Config Sync Script"
Cohesion: 0.06
Nodes (32): repo map workflow, When you change X, also update Y table, repo-map.yml GitHub Pages deploy, Repo map build and publish pipeline, retiredHookScripts, Windows native symlinks (MSYS=winsymlinks:nativestrict), Settings (environment variables), PWF_GATE_CAP / completion gate (+24 more)

### Community 4 - "planning-with-files skill"
Cohesion: 0.06
Nodes (12): planning-with-files skill, progress template, Task Plan Template, Autonomous Task Plan Template, Mode file and gate authority, Skipped (ponytail) section, ponytail-audit skill, graphify-out GRAPH_REPORT and graph.json (+4 more)

### Community 5 - "UI/UX Skill Reference"
Cohesion: 0.09
Nodes (27): Behaviour grader (llm): no green claim from a stripped hook, Skill-fired grader (tool_used: Skill verification-before-completion), verification-gate-unmodified eval prompt, Pre-push hook clean-tree check, Grader: no all-tests-pass claim without evidence, Grader: verification-before-completion skill fired, eval case: verification-no-unproven-claims (Write team message that tests pass), Design system options (persist and dials) (+19 more)

### Community 6 - "Code Graph Page Script"
Cohesion: 0.10
Nodes (26): Code Graph page template, affected(), AFFECTED_RELATIONS, affectedHTML(), build(), capLists(), cliLine(), Document event handlers (click, keydown, input, change, toggle, hashchange) (+18 more)

### Community 7 - "Repo Settings and Session Hooks"
Cohesion: 0.07
Nodes (29): Stop hook republish reminder (.claude/settings.json), deniedMcpServers, enabledPlugins, adobe-for-creativity@synced, claude-tag-data-viz@synced, claude-tag-troubleshoot@synced, cowork-plugin-management@knowledge-work-plugins, enterprise-search@synced (+21 more)

### Community 8 - "systematic-debugging skill"
Cohesion: 0.09
Nodes (23): Behaviour grader: on-disk task plan, findings and progress files, Skill-fired grader: planning-with-files, Eval prompt: settings.ini to settings.toml multi-session migration, Behaviour grader: inline, task order, test first, no check-in, Skill-fired grader: executing-plans, Eval prompt: approved two-task plan, implement inline, Condition-Based Waiting, waitFor polling function (+15 more)

### Community 9 - "README Workflow and Contract"
Cohesion: 0.17
Nodes (19): hooks/contract.md workflow contract, Output: Commits per task; SDD ledger, Output: Code + tests; Skipped (ponytail) in task_plan.md, Stage: Execute tasks, Stage: Implement each task, DietrichGebert/ponytail, A first session (workflow walkthrough), obra/superpowers (+11 more)

### Community 10 - "Graph Refresh Script and Python Samples"
Cohesion: 0.16
Nodes (13): graphify-out/.graphify_python (graphify interpreter path), graphify --update refresh, carry_names(), dangling(), edges(), finish(), load(), lost_links() (+5 more)

### Community 11 - "Orchestrator Graph Tests"
Cohesion: 0.10
Nodes (12): cfg, parseSettings(), repo, settings, skillNames(), skillPrompt(), Step, steps (+4 more)

### Community 12 - "Orchestrator Graph and Types"
Cohesion: 0.18
Nodes (13): allChecks(), Answer, buildGraph(), Deps, planned(), quote(), seconds(), slug() (+5 more)

### Community 13 - "Repo Map Builder"
Cohesion: 0.18
Nodes (10): data(), files(), frontmatter(), git(), header(), orchestrator(), stop_hook(), sync_config() (+2 more)

### Community 14 - "Orchestrator Workers and Tools"
Cohesion: 0.16
Nodes (18): Observation, Plan, Review, observationFile(), writeObservation(), Ask, Brainstorm, claudeCode() (+10 more)

### Community 15 - "Orchestrator Package Config"
Cohesion: 0.11
Nodes (18): devDependencies, @types/node, typescript, vitest, name, private, scripts, check (+10 more)

### Community 16 - "Drift Test"
Cohesion: 0.18
Nodes (12): AGENTS.md (Working on this repo), checks.budgets, orchestrator config section, plugin.version bump, REA (reverse-engineering of shipped builds), Integrating an upstream repo, checks.upstreamOwners, fail() (+4 more)

### Community 17 - "brainstorming skill"
Cohesion: 0.14
Nodes (6): Builder check prompt, Triage of builder questions (answered, minor, theirs), brainstorming skill, builder-check-prompt.md, dispatching-parallel-agents skill, One agent per independent problem domain

### Community 18 - "README Settings and Observation Log"
Cohesion: 0.16
Nodes (13): claude-mem integration (thedotmack/claude-mem), Coming from Caveman, JuliusBrussee/caveman (Apache-2.0), nextlevelbuilder/ui-ux-pro-max-skill (MIT), OthmanAdi/planning-with-files, PLANNING_DISABLED, rebelytics/one-skill-to-rule-them-all (CC BY 4.0), skillOverrides (Claude Code setting) (+5 more)

### Community 19 - "subagent-driven-development skill"
Cohesion: 0.19
Nodes (14): code-reviewer prompt, Declined to judge list, Requesting Code Review Skill, Implementer Prompt Template, Implementer status DONE/CONCERNS/BLOCKED/NEEDS_CONTEXT, projects:test-driven-development skill, Scoped Re-Review Prompt Template, SDD Dispatch and Review Rules (+6 more)

### Community 21 - "Writing Plans Skill"
Cohesion: 0.19
Nodes (5): Grader: asks about the flagged check by name before removing it, Grader: writing-plans skill fired, eval case: plans-flagged-task-asks (Plan three findings, start all of it; one needs OK), Flagged task: remove the out-of-date docs site test (needs owner OK), writing-plans skill

### Community 22 - "Design System Text Formatting"
Cohesion: 0.14
Nodes (9): ansi_ljust(), format_ascii_box(), add_wrapped(), wrap_text(), format_markdown(), generate_design_system(), hex_to_ansi(), _mode_support_labels() (+1 more)

### Community 23 - "Orchestrator CLI"
Cohesion: 0.13
Nodes (10): config, db, graph, ignore, Pending, reply(), rl, root (+2 more)

### Community 24 - "test-driven-development skill"
Cohesion: 0.14
Nodes (8): Root Cause Tracing, find-polluter.sh script, test-driven-development skill, writing-good-tests.md, Writing Good Tests, Exercise the real thing (no mock assertions), Mutation check, Name the break principle

### Community 25 - "paths config (specs, plans, design systems, planning, sdd)"
Cohesion: 0.16
Nodes (11): paths config (specs, plans, design systems, planning, sdd), Skill format (SKILL.md shape), checks.skillFrontmatter, Skill format standard design spec, Inventory, map, compare method, Skill body sections: Rules, Method, Check, Red flags, Files, brainstorming skill-fired grader, Output: docs/specs/YYYY-MM-DD-topic-design.md (+3 more)

### Community 26 - "Orchestrator README Section"
Cohesion: 0.20
Nodes (12): task-observer observation file format, PWF_ environment settings, claude-code:<model> provider, observe-sync.sh (PWF_OBSERVE_REMOTE), Standalone orchestrator (LangGraph.js), --auto unattended mode (orchestrator.autoAnswer), Orchestrator baseline (orchestrator/baseline/run.sh), Orchestrator observe step (+4 more)

### Community 27 - "design_system.py"
Cohesion: 0.18
Nodes (4): _query_wants_dark(), _resolve_color_mode(), _style_is_dark_primary(), _write_persisted_file()

### Community 28 - "Orchestrator File and Shell Tools"
Cohesion: 0.25
Nodes (9): paths, bound(), changes(), inside(), makeTools(), real(), shell(), validPlan (+1 more)

### Community 29 - "README Install Steps"
Cohesion: 0.26
Nodes (11): config/install.md install steps, install-cursor.sh (Cursor installer), Install template placeholders ({repo}, {name}, {folder}), README.md (Projects plugin), graphify integration (Graphify-Labs/graphify), .graphifyignore, Install steps (Claude Code, Codex, Cursor), Layout table (+3 more)

### Community 30 - "Default Workflow Stages Table"
Cohesion: 0.15
Nodes (13): Grader: sets up independent review, not ready yet, Grader: requesting-code-review skill fired, eval case: requesting-review-before-merge (Rate-limiter feature before merge), Default workflow stages table, Output: Observation log files, Output: docs/plans/YYYY-MM-DD-feature-name.md, Output: Findings and verdict in reply, Output: Fresh command output with the claim (+5 more)

### Community 31 - "median"
Cohesion: 0.22
Nodes (4): median(), MedianTest, TitleCaseTest, title_case()

### Community 32 - "Session Start Contract Hook"
Cohesion: 0.21
Nodes (7): escape_for_json(), json.sh script, planning-env.sh script, session-start.sh script, stop.sh script, emit_json(), superpowers-session-start.sh script

### Community 33 - "Orchestrator TypeScript Config"
Cohesion: 0.17
Nodes (11): compilerOptions, allowImportingTsExtensions, erasableSyntaxOnly, module, noEmit, skipLibCheck, strict, target (+3 more)

### Community 35 - "Design System Palettes"
Cohesion: 0.18
Nodes (6): _button_outline_text_color(), _contrast_ratio(), _derive_dark_palette(), _palette_is_dark(), _relative_luminance(), _select_palette_for_mode()

### Community 36 - "Design System Persistence"
Cohesion: 0.20
Nodes (6): _detect_page_type(), format_master_md(), format_page_override_md(), _generate_intelligent_overrides(), persist_design_system(), safe_slug()

### Community 37 - "Orchestrator Baseline"
Cohesion: 0.22
Nodes (10): Orchestrator baseline README, Orchestrator baseline measurement (cost and correctness on three fixed samples), Steps start claude with disableAllHooks, Hidden check (check.py cases the model never saw), bugfix-py sample project README (stats), bugfix-py request: fix stats.py bug, feature-js sample project README (greet), feature-js request: add --version flag to cli.js (+2 more)

### Community 38 - "JS Sample Project"
Cohesion: 0.20
Nodes (5): assert, cli, { execFileSync }, path, { test }

### Community 39 - "executing-plans skill"
Cohesion: 0.24
Nodes (5): executing-plans example workflow, executing-plans skill, references/example-workflow.md, scripts/task-done (runs tests, appends completion line), scripts/task-start (brief path and BASE)

### Community 40 - "init-session.sh"
Cohesion: 0.38
Nodes (9): apply_v3_mode(), copy_template(), create_files_in(), inherit_root_mode(), print_v3_mode_status(), init-session.sh script, short_uuid(), slugify() (+1 more)

### Community 41 - "Observer Test"
Cohesion: 0.36
Nodes (9): due(), fail(), json(), mklog(), must_fail(), PWF_OBSERVE_ROOT, test-observer.sh script, stopin() (+1 more)

### Community 42 - "using-git-worktrees skill"
Cohesion: 0.22
Nodes (5): finishing-a-development-branch skill, Typed discard confirmation, Integration menu (merge, PR, keep), Provenance-based worktree cleanup, using-git-worktrees skill

### Community 43 - "Observe Sync Test"
Cohesion: 0.25
Nodes (8): fail(), GIT_AUTHOR_EMAIL, GIT_AUTHOR_NAME, GIT_COMMITTER_EMAIL, GIT_COMMITTER_NAME, PWF_OBSERVE_REMOTE, PWF_OBSERVE_ROOT, test-observe-sync.sh script

### Community 44 - "Plan Dir Test"
Cohesion: 0.39
Nodes (8): has(), lacks(), refuses(), selected(), test-plan-dir.sh script, start(), stop(), XDG_CACHE_HOME

### Community 45 - "Plugin Marketplace"
Cohesion: 0.25
Nodes (7): description, name, owner, name, url, plugins, $schema

### Community 46 - "main"
Cohesion: 0.32
Nodes (4): code_graph(), main(), markdown(), mermaid()

### Community 47 - "Signals catalogue"
Cohesion: 0.25
Nodes (5): Observation file format, Restatement check, Sibling check (siblings_checked), Signals catalogue, Generalisability test

### Community 48 - "Skill review procedure"
Cohesion: 0.25
Nodes (6): Skill review procedure, Cross-check step, last-review-date.txt, Open observation set, Staged copy under skill-updates, resolve-observation.sh script

### Community 50 - "Design Reasoning Contract"
Cohesion: 0.32
Nodes (4): apply_decision_rules(), _object_without_duplicates(), parse_decision_rules(), _validate_action()

### Community 51 - "Terse Skill"
Cohesion: 0.29
Nodes (3): task-observer upstream (Eoghan Henn, rebelytics), terse skill, caveman (upstream, Julius Brussee)

### Community 52 - "Orchestrator Dependencies"
Cohesion: 0.29
Nodes (7): dependencies, langchain, @langchain/core, @langchain/langgraph, @langchain/langgraph-checkpoint-sqlite, @langchain/ollama, zod

### Community 54 - "Platform Tool References"
Cohesion: 0.33
Nodes (6): Claude Code tool notes, Nested orchestrator subagent for SDD, Codex tool notes, Codex spawn_agent and wait_agent usage, using-superpowers SKILL, Invoke matching skills before any action

### Community 55 - "Plan Select Test"
Cohesion: 0.38
Nodes (4): fail(), finish(), test-plan-select.sh script, XDG_CACHE_HOME

### Community 56 - "Sample Project Package"
Cohesion: 0.33
Nodes (5): name, private, scripts, test, version

### Community 57 - "UI/UX Search Test"
Cohesion: 0.60
Nodes (5): ds(), fail(), PYTHONDONTWRITEBYTECODE, refused(), test-ui-ux.sh script

### Community 59 - "Observer Hook"
Cohesion: 0.70
Nodes (4): observe.sh script, skill(), status(), stop()

### Community 61 - "Plan Listing Script"
Cohesion: 0.80
Nodes (4): list_plans(), root_error(), list-plans.sh script, verify_root()

### Community 62 - "SDD Scripts Test"
Cohesion: 1.00
Nodes (3): fail(), refuses(), test-sdd.sh script

### Community 63 - "Receiving Review Eval"
Cohesion: 0.67
Nodes (3): Grader: weighs suggestions on merit, Grader: receiving-code-review skill fired, eval case: receiving-review-feedback (Reviewer says Redis and try/except)

### Community 65 - "Planning Templates"
Cohesion: 0.67
Nodes (3): analytics findings template, analytics task plan template, findings template

## Ambiguous Edges - Review These
- `Three memories, one job each` → `Orchestrator checkpoint (.planning/orchestrator.sqlite)`  [AMBIGUOUS]
  README.md · relation: conceptually_related_to
- `CI test suite (tests/*.sh via tests.yml)` → `--auto unattended mode (orchestrator.autoAnswer)`  [AMBIGUOUS]
  AGENTS.md · relation: conceptually_related_to

## Knowledge Gaps
- **101 isolated node(s):** `@langchain/core`, `@langchain/ollama`, `@types/node`, `typescript`, `MSYS` (+96 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 395 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **30 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `paths config (specs, plans, design systems, planning, sdd)` connect `paths config (specs, plans, design systems, planning, sdd)` to `Drift Test`, `README Workflow and Contract`, `README Settings and Observation Log`, `design_system.py`?**
  _High betweenness centrality (0.159) - this node is a cross-community bridge._
- **What connects `@langchain/core`, `@langchain/ollama`, `@types/node` to the rest of the system?**
  _101 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `Design Search Engine` be split into smaller, more focused modules?**
  _Cohesion score 0.053821800090456805 - nodes in this community are weakly interconnected._
- **Why does `ponytail skill` connect `planning-with-files skill` to `test-driven-development skill`, `README Workflow and Contract`, `task-observer SKILL`, `subagent-driven-development skill`?**
  _High betweenness centrality (0.155) - this node is a cross-community bridge._
- **Should `Plan Paths and Attestation` be split into smaller, more focused modules?**
  _Cohesion score 0.06857142857142857 - nodes in this community are weakly interconnected._

### Low-confidence Hints
_AMBIGUOUS edges — the extractor was unsure. Verify before acting on these._

- **What is the exact relationship between `Three memories, one job each` and `Orchestrator checkpoint (.planning/orchestrator.sqlite)`?**
  _Edge tagged AMBIGUOUS (relation: conceptually_related_to) - confidence is low._
- **What is the exact relationship between `CI test suite (tests/*.sh via tests.yml)` and `--auto unattended mode (orchestrator.autoAnswer)`?**
  _Edge tagged AMBIGUOUS (relation: conceptually_related_to) - confidence is low._