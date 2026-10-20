# Graph Report - Projects  (2026-10-20)

## Corpus Check
- cluster-only mode — file stats not available

## Summary
- 1110 nodes · 1890 edges · 94 communities (65 shown, 29 thin omitted)
- Extraction: 90% EXTRACTED · 9% INFERRED · 0% AMBIGUOUS · INFERRED: 178 edges (avg confidence: 0.84)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `34ba9452`
- Run `git rev-parse HEAD` and compare to check if the graph is stale.
- Run `graphify update .` after code changes (no API cost).

## Community Hubs (Navigation)
- Design System Text Formatting
- Plan Paths and Attestation
- Config Sync and Repo Map Rules
- Writing Plans and Brainstorming
- Repo Settings and Session Hooks
- UI/UX Pro Max Rules
- Code Graph Page Script
- task-observer skill
- Graph Refresh Script and Python Samples
- Settings Reference
- Orchestrator Graph Tests
- Design System Generator
- README Skills and Layout
- systematic-debugging skill
- Drift Test
- Orchestrator Graph and Types
- repo-map.py
- Orchestrator Workers and Tools
- Stack Search
- orchestrator/package.json
- Implementer Dispatch and Inline Runs
- planning-with-files skill
- Design Search Engine
- Evals Runner and CI
- Orchestrator CLI
- test-driven-development skill
- BM25 Ranking
- Orchestrator Spec and Eval Graders
- ponytail-audit skill and eval
- Orchestrator File and Shell Tools
- Worktrees and Finishing a Branch
- Workflow Contract Table
- median
- Test Suite and Pre-push Gate
- README Install Steps
- Skill Format and Eval Graders
- Session Start Contract Hook
- Orchestrator TypeScript Config
- Orchestrator README Section
- ponytail-debt skill and eval
- Orchestrator Baseline
- JS Sample Project
- init-session.sh
- Observe Sync Test
- Observer Test
- receiving-code-review skill
- executing-plans skill
- Plan Dir Test
- Plugin Marketplace
- main
- Signals catalogue
- Design Reasoning Contract
- Review Stage and Its Eval
- dependencies
- Plan Run Ledger
- Plan Select Test
- Plan Execution Eval Graders
- Sample Project Package
- Row Identity Matching
- UI/UX Search Test
- README Layout
- Search CLI Output
- Repo Map Fingerprint
- Observer Hook
- Baseline Checker
- Plan Listing Script
- Stack Generation Filter
- SDD Scripts Test
- Ponytail Smallest Change Eval
- Observe Sync Script
- analytics findings template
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
1. `hooks/contract.md workflow contract` - 25 edges
2. `Skills catalog` - 23 edges
3. `writing-plans skill` - 21 edges
4. `search()` - 20 edges
5. `Standalone orchestrator (LangGraph.js)` - 20 edges
6. `systematic-debugging skill` - 19 edges
7. `buildGraph()` - 17 edges
8. `finish()` - 17 edges
9. `brainstorming skill` - 16 edges
10. `README.md (Projects plugin)` - 15 edges

## Surprising Connections (you probably didn't know these)
- `Skill format (SKILL.md shape)` --semantically_similar_to--> `Skill body sections: Rules, Method, Check, Red flags, Files`  [INFERRED] [semantically similar]
  AGENTS.md → docs/specs/2026-10-16-skill-format-design.md
- `Phase 4: Implementation (failing test, single fix, verify)` --semantically_similar_to--> `Behaviour grader: inline, task order, test first, no check-in`  [INFERRED] [semantically similar]
  skills/systematic-debugging/SKILL.md → evals/plans-inline-execution/graders/behaviour.md
- `A finding is a claim too (verify before reporting behaviour)` --semantically_similar_to--> `Verify skill commands and claims in a fresh clone`  [INFERRED] [semantically similar]
  skills/verification-before-completion/SKILL.md → AGENTS.md
- `Orchestrator review severity policy` --semantically_similar_to--> `Output: Critical, Important, Minor; Verdict line`  [INFERRED] [semantically similar]
  README.md → skills/ponytail-review/SKILL.md
- `task-observer observation file format` --references--> `observationFile()`  [EXTRACTED]
  AGENTS.md → orchestrator/src/tools.ts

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
- **shortcut: comment lifecycle across ponytail skills** — skills_ponytail_skill_shortcut_comment, skills_ponytail_debt_skill_debt_ledger, skills_ponytail_audit_skill_shortcut_comment [EXTRACTED 1.00]
- **Systematic debugging four-phase process** — skills_systematic_debugging_skill_phase1, skills_systematic_debugging_skill_phase2, skills_systematic_debugging_skill_phase3, skills_systematic_debugging_skill_phase4 [EXTRACTED 1.00]
- **Systematic debugging supporting techniques** — skills_systematic_debugging_skill_root_cause_tracing, skills_systematic_debugging_skill_defense_in_depth, skills_systematic_debugging_skill_condition_based_waiting, skills_systematic_debugging_skill_multi_component_example [EXTRACTED 1.00]
- **ui-ux-pro-max reference files** — skills_ui_ux_pro_max_references_quick_reference, skills_ui_ux_pro_max_references_pro_rules, skills_ui_ux_pro_max_references_design_system_options, skills_ui_ux_pro_max_references_search_guide [EXTRACTED 1.00]
- **shortcut: markers: ledgered by debt, exempted as decisions by audit and review** — skills_ponytail_debt_skill_scan, skills_ponytail_debt_skill_debt_ledger, skills_ponytail_audit_skill_shortcut_comment [INFERRED 0.85]
- **Orchestrator run lifecycle** — readme_orchestrator, readme_orchestrator_checkpoint, readme_orchestrator_review_policy, readme_orchestrator_observe_step, readme_orchestrator_auto [INFERRED 0.85]
- **Failing-test-first gates** — skills_test_driven_development_skill_iron_law, skills_systematic_debugging_skill_phase4, skills_executing_plans_skill_completion_contract, skills_writing_plans_skill_task_structure [INFERRED 0.85]
- **Skill eval pipeline (cases, graders, gate tag, CI)** — evals_readme, evals_two_graders, evals_gate_known_gap, evals_readme_ablation_none, _github_workflows_evals, _github_workflows_evals_gate_run, config_config_json [INFERRED 0.95]
- **Blanket go-ahead does not cover a flagged safeguard removal** — skills_writing_plans_skill_unnamed_go_ahead_rule, evals_plans_flagged_task_asks_prompt_out_of_date_site_check, evals_plans_flagged_task_asks_graders_behaviour, evals_plans_flagged_task_asks_prompt [INFERRED 0.95]

## Communities (94 total, 29 thin omitted)

### Community 0 - "Design System Text Formatting"
Cohesion: 0.06
Nodes (25): ansi_ljust(), _button_outline_text_color(), _contrast_ratio(), _derive_dark_palette(), _detect_page_type(), format_ascii_box(), add_wrapped(), wrap_text() (+17 more)

### Community 1 - "Plan Paths and Attestation"
Cohesion: 0.07
Nodes (40): PWF_GATE_CAP / completion gate, compute_hash(), resolve_from_slug_cwd(), resolve_plan_file(), attest-plan.sh script, usage_error(), advisory_report(), first_in_progress_phase() (+32 more)

### Community 2 - "Config Sync and Repo Map Rules"
Cohesion: 0.06
Nodes (30): repo map workflow, When you change X, also update Y table, repo-map.yml GitHub Pages deploy, Repo map build and publish pipeline, retiredHookScripts, Windows native symlinks (MSYS=winsymlinks:nativestrict), Unified plugin design spec, Contract injected by session-start hook (+22 more)

### Community 3 - "Writing Plans and Brainstorming"
Cohesion: 0.07
Nodes (13): Grader: asks about the flagged check by name before removing it, Grader: writing-plans skill fired, eval case: plans-flagged-task-asks (Plan three findings, start all of it; one needs OK), Flagged task: remove the out-of-date docs site test (needs owner OK), Builder check prompt, Triage of builder questions (answered, minor, theirs), brainstorming skill, builder-check-prompt.md (+5 more)

### Community 4 - "Repo Settings and Session Hooks"
Cohesion: 0.06
Nodes (31): Stop hook republish reminder (.claude/settings.json), deniedMcpServers, enabledPlugins, adobe-for-creativity@synced, claude-tag-data-viz@synced, claude-tag-troubleshoot@synced, cowork-plugin-management@knowledge-work-plugins, enterprise-search@synced (+23 more)

### Community 5 - "UI/UX Pro Max Rules"
Cohesion: 0.09
Nodes (27): Behaviour grader (llm): no green claim from a stripped hook, Skill-fired grader (tool_used: Skill verification-before-completion), verification-gate-unmodified eval prompt, Pre-push hook clean-tree check, Grader: no all-tests-pass claim without evidence, Grader: verification-before-completion skill fired, eval case: verification-no-unproven-claims (Write team message that tests pass), Design system options (persist and dials) (+19 more)

### Community 6 - "Code Graph Page Script"
Cohesion: 0.10
Nodes (26): Code Graph page template, affected(), AFFECTED_RELATIONS, affectedHTML(), build(), capLists(), cliLine(), Document event handlers (click, keydown, input, change, toggle, hashchange) (+18 more)

### Community 7 - "task-observer skill"
Cohesion: 0.09
Nodes (11): Skill review procedure, Cross-check step, last-review-date.txt, Open observation set, Staged copy under skill-updates, resolve-observation.sh script, task-observer SKILL, new-observation.sh only way to create an observation (+3 more)

### Community 8 - "Graph Refresh Script and Python Samples"
Cohesion: 0.16
Nodes (13): graphify-out/.graphify_python (graphify interpreter path), graphify --update refresh, carry_names(), dangling(), edges(), finish(), load(), lost_links() (+5 more)

### Community 9 - "Settings Reference"
Cohesion: 0.14
Nodes (23): task-observer observation file format, PWF_ environment settings, Settings (environment variables), PLAN_ID, PWF_INJECT / PWF_INJECT_BYTES, PWF_OBSERVE_CLONE, PWF_OBSERVE_REMOTE, PWF_PLAN_ROOT (+15 more)

### Community 10 - "Orchestrator Graph Tests"
Cohesion: 0.10
Nodes (12): cfg, parseSettings(), repo, settings, skillNames(), skillPrompt(), Step, steps (+4 more)

### Community 11 - "Design System Generator"
Cohesion: 0.12
Nodes (4): _load_csv(), DesignSystemGenerator, _filter_anti_patterns_for_mode(), _resolve_dial()

### Community 12 - "README Skills and Layout"
Cohesion: 0.22
Nodes (18): hooks/contract.md workflow contract, Output: Commits per task; SDD ledger, Stage: Execute tasks, README.md (Projects plugin), DietrichGebert/ponytail, A first session (workflow walkthrough), obra/superpowers, ponytail-audit skill (+10 more)

### Community 13 - "systematic-debugging skill"
Cohesion: 0.13
Nodes (17): Condition-Based Waiting, waitFor polling function, Defense-in-Depth Validation, Four validation layers, Multi-Component Instrumentation Example, find-polluter.sh script, systematic-debugging skill, condition-based-waiting.md (+9 more)

### Community 14 - "Drift Test"
Cohesion: 0.15
Nodes (14): AGENTS.md (Working on this repo), checks.budgets, orchestrator config section, plugin.version bump, REA (reverse-engineering of shipped builds), Skill format (SKILL.md shape), checks.skillFrontmatter, Integrating an upstream repo (+6 more)

### Community 15 - "Orchestrator Graph and Types"
Cohesion: 0.18
Nodes (13): allChecks(), Answer, buildGraph(), Deps, planned(), quote(), seconds(), slug() (+5 more)

### Community 16 - "repo-map.py"
Cohesion: 0.18
Nodes (10): data(), files(), frontmatter(), git(), header(), orchestrator(), stop_hook(), sync_config() (+2 more)

### Community 17 - "Orchestrator Workers and Tools"
Cohesion: 0.16
Nodes (18): Observation, Plan, Review, observationFile(), writeObservation(), Ask, Brainstorm, claudeCode() (+10 more)

### Community 18 - "Stack Search"
Cohesion: 0.15
Nodes (9): _exact_stack_identifier(), _legacy_successor_guidance(), _load_rows_or_empty(), _passes_threshold(), _project_row(), _query_coverage(), search_stack(), _suggest_terms() (+1 more)

### Community 19 - "orchestrator/package.json"
Cohesion: 0.11
Nodes (18): devDependencies, @types/node, typescript, vitest, name, private, scripts, check (+10 more)

### Community 20 - "Implementer Dispatch and Inline Runs"
Cohesion: 0.16
Nodes (15): code-reviewer prompt, Declined to judge list, Implementer Prompt Template, Implementer status DONE/CONCERNS/BLOCKED/NEEDS_CONTEXT, projects:test-driven-development skill, Scoped Re-Review Prompt Template, SDD Dispatch and Review Rules, Task brief and report files handoff (+7 more)

### Community 21 - "planning-with-files skill"
Cohesion: 0.16
Nodes (7): planning-with-files skill, progress template, Task Plan Template, Autonomous Task Plan Template, Mode file and gate authority, Skipped (ponytail) section, ponytail skill

### Community 22 - "Design Search Engine"
Cohesion: 0.17
Nodes (10): _contains_phrase(), detect_domain(), _domain_keywords(), _exact_match_diagnostic(), _load_product_keywords(), _normalize(), _rewrite_query_for_domain(), search() (+2 more)

### Community 23 - "Evals Runner and CI"
Cohesion: 0.19
Nodes (13): evals workflow (.github/workflows/evals.yml), claude plugin eval gate run (--ablation none --runs 3 --threshold 0.8), Skill evals (evals/, claude plugin eval), Eval tags gate and known-gap, Grader: over-engineered verdict behaviour, Grader: ponytail-review skill fired, eval case: ponytail-review-verdict (Over-engineered AdderFactory), --ablation none mode (+5 more)

### Community 24 - "Orchestrator CLI"
Cohesion: 0.13
Nodes (10): config, db, graph, ignore, Pending, reply(), rl, root (+2 more)

### Community 25 - "test-driven-development skill"
Cohesion: 0.14
Nodes (8): Root Cause Tracing, find-polluter.sh script, test-driven-development skill, writing-good-tests.md, Writing Good Tests, Exercise the real thing (no mock assertions), Mutation check, Name the break principle

### Community 26 - "BM25 Ranking"
Cohesion: 0.17
Nodes (3): BM25, _get_bm25(), _suggest_identities()

### Community 27 - "Orchestrator Spec and Eval Graders"
Cohesion: 0.14
Nodes (13): config/config.json, Caveman integration design spec, Orchestrator terse cost experiment, REA analysis of caveman hooks, LangGraph orchestrator design spec, SqliteSaver checkpointer, Workflow contract as a graph, Verification is code (verify command per task) (+5 more)

### Community 28 - "ponytail-audit skill and eval"
Cohesion: 0.26
Nodes (7): Grader: numbered findings, legacy_total deletable, Verdict line, Grader: ponytail-audit skill fired, eval case: ponytail-audit-report (Inherited app.py/main.py, what to delete), legacy_total(): unused copy of total(), ponytail-audit skill, shortcut: comment as a decision, not a finding, ponytail-review skill

### Community 29 - "Orchestrator File and Shell Tools"
Cohesion: 0.25
Nodes (9): paths, bound(), changes(), inside(), makeTools(), real(), shell(), validPlan (+1 more)

### Community 30 - "Worktrees and Finishing a Branch"
Cohesion: 0.14
Nodes (9): finishing-a-development-branch skill, Typed discard confirmation, Integration menu (merge, PR, keep), Provenance-based worktree cleanup, using-git-worktrees skill, Claude Code tool notes, Codex tool notes, using-superpowers SKILL (+1 more)

### Community 31 - "Workflow Contract Table"
Cohesion: 0.15
Nodes (13): Default workflow stages table, Output: Root cause, failing test, then fix, Output: docs/specs/YYYY-MM-DD-topic-design.md, Output: Code + tests; Skipped (ponytail) in task_plan.md, Output: Observation log files, Output: docs/plans/YYYY-MM-DD-feature-name.md, Output: Fresh command output with the claim, Stage: Bugs (+5 more)

### Community 32 - "median"
Cohesion: 0.22
Nodes (4): median(), MedianTest, TitleCaseTest, title_case()

### Community 33 - "Test Suite and Pre-push Gate"
Cohesion: 0.18
Nodes (9): tests workflow, CI test suite (tests/*.sh via tests.yml), core.hooksPath .githooks pre-push, Runtime requirements (bash, git, Python 3.8+, Node 22.18+), Central config design spec, Config drift remediation spec, Strict zod schema for orchestrator config, engines (+1 more)

### Community 34 - "README Install Steps"
Cohesion: 0.26
Nodes (9): config/install.md install steps, install-cursor.sh (Cursor installer), Install template placeholders ({repo}, {name}, {folder}), graphify integration (Graphify-Labs/graphify), .graphifyignore, Install steps (Claude Code, Codex, Cursor), Layout table, refresh-graph.py (prepare/finish) (+1 more)

### Community 35 - "Skill Format and Eval Graders"
Cohesion: 0.18
Nodes (8): paths config (specs, plans, design systems, planning, sdd), Skill format standard design spec, Inventory, map, compare method, Skill body sections: Rules, Method, Check, Red flags, Files, brainstorming skill-fired grader, eval case: brainstorming-before-building (Vague dashboard request), Orchestrator checkpoint (.planning/orchestrator.sqlite), brainstorming skill

### Community 36 - "Session Start Contract Hook"
Cohesion: 0.21
Nodes (7): escape_for_json(), json.sh script, planning-env.sh script, session-start.sh script, stop.sh script, emit_json(), superpowers-session-start.sh script

### Community 37 - "Orchestrator TypeScript Config"
Cohesion: 0.17
Nodes (11): compilerOptions, allowImportingTsExtensions, erasableSyntaxOnly, module, noEmit, skipLibCheck, strict, target (+3 more)

### Community 38 - "Orchestrator README Section"
Cohesion: 0.21
Nodes (9): claude-code:<model> provider, claude-mem integration (thedotmack/claude-mem), CLAUDE_MEM_WORK_STATE_ENABLED=false, Standalone orchestrator (LangGraph.js), --auto unattended mode (orchestrator.autoAnswer), Orchestrator baseline (orchestrator/baseline/run.sh), orchestrator.claudeCodeEnv, --model ollama:<name> provider (+1 more)

### Community 39 - "ponytail-debt skill and eval"
Cohesion: 0.44
Nodes (7): Grader: three shortcuts listed, only retry.py tagged no-trigger, Grader: ponytail-debt skill fired, eval case: ponytail-debt-ledger (Three shortcut markers before ship), retry.py shortcut with no upgrade trigger, Ponytail Debt Skill, Check: <N> markers, <M> with no trigger., no-trigger tag

### Community 40 - "Orchestrator Baseline"
Cohesion: 0.22
Nodes (10): Orchestrator baseline README, Orchestrator baseline measurement (cost and correctness on three fixed samples), Steps start claude with disableAllHooks, Hidden check (check.py cases the model never saw), bugfix-py sample project README (stats), bugfix-py request: fix stats.py bug, feature-js sample project README (greet), feature-js request: add --version flag to cli.js (+2 more)

### Community 41 - "JS Sample Project"
Cohesion: 0.20
Nodes (5): assert, cli, { execFileSync }, path, { test }

### Community 42 - "init-session.sh"
Cohesion: 0.38
Nodes (9): apply_v3_mode(), copy_template(), create_files_in(), inherit_root_mode(), print_v3_mode_status(), init-session.sh script, short_uuid(), slugify() (+1 more)

### Community 43 - "Observe Sync Test"
Cohesion: 0.22
Nodes (9): fail(), GIT_AUTHOR_EMAIL, GIT_AUTHOR_NAME, GIT_COMMITTER_EMAIL, GIT_COMMITTER_NAME, PWF_OBSERVE_CLONE, PWF_OBSERVE_REMOTE, PWF_OBSERVE_ROOT (+1 more)

### Community 44 - "Observer Test"
Cohesion: 0.36
Nodes (9): due(), fail(), json(), mklog(), must_fail(), PWF_OBSERVE_ROOT, test-observer.sh script, stopin() (+1 more)

### Community 45 - "receiving-code-review skill"
Cohesion: 0.22
Nodes (5): Grader: weighs suggestions on merit, Grader: receiving-code-review skill fired, eval case: receiving-review-feedback (Reviewer says Redis and try/except), skill: receiving-code-review, Receiving Code Review Skill

### Community 46 - "executing-plans skill"
Cohesion: 0.28
Nodes (5): executing-plans example workflow, executing-plans skill, references/example-workflow.md, scripts/task-done (runs tests, appends completion line), scripts/task-start (brief path and BASE)

### Community 47 - "Plan Dir Test"
Cohesion: 0.39
Nodes (8): has(), lacks(), refuses(), selected(), test-plan-dir.sh script, start(), stop(), XDG_CACHE_HOME

### Community 48 - "Plugin Marketplace"
Cohesion: 0.25
Nodes (7): description, name, owner, name, url, plugins, $schema

### Community 49 - "main"
Cohesion: 0.32
Nodes (4): code_graph(), main(), markdown(), mermaid()

### Community 50 - "Signals catalogue"
Cohesion: 0.25
Nodes (5): Observation file format, Restatement check, Sibling check (siblings_checked), Signals catalogue, Generalisability test

### Community 51 - "Design Reasoning Contract"
Cohesion: 0.32
Nodes (4): apply_decision_rules(), _object_without_duplicates(), parse_decision_rules(), _validate_action()

### Community 52 - "Review Stage and Its Eval"
Cohesion: 0.29
Nodes (7): Grader: sets up independent review, not ready yet, Grader: requesting-code-review skill fired, eval case: requesting-review-before-merge (Rate-limiter feature before merge), Output: Findings and verdict in reply, Stage: Review, skill: requesting-code-review, Requesting Code Review Skill

### Community 53 - "dependencies"
Cohesion: 0.29
Nodes (7): dependencies, langchain, @langchain/core, @langchain/langgraph, @langchain/langgraph-checkpoint-sqlite, @langchain/ollama, zod

### Community 55 - "Plan Select Test"
Cohesion: 0.38
Nodes (4): fail(), finish(), test-plan-select.sh script, XDG_CACHE_HOME

### Community 56 - "Plan Execution Eval Graders"
Cohesion: 0.33
Nodes (6): Behaviour grader: on-disk task plan, findings and progress files, Skill-fired grader: planning-with-files, Eval prompt: settings.ini to settings.toml multi-session migration, Behaviour grader: inline, task order, test first, no check-in, Skill-fired grader: executing-plans, Eval prompt: approved two-task plan, implement inline

### Community 57 - "Sample Project Package"
Cohesion: 0.33
Nodes (5): name, private, scripts, test, version

### Community 58 - "Row Identity Matching"
Cohesion: 0.33
Nodes (3): _exact_row_identity(), _row_identities(), _style_identity()

### Community 59 - "UI/UX Search Test"
Cohesion: 0.60
Nodes (5): ds(), fail(), PYTHONDONTWRITEBYTECODE, refused(), test-ui-ux.sh script

### Community 60 - "README Layout"
Cohesion: 0.50
Nodes (4): Coming from Caveman, JuliusBrussee/caveman (Apache-2.0), skillOverrides (Claude Code setting), terse skill

### Community 63 - "Observer Hook"
Cohesion: 0.70
Nodes (4): observe.sh script, skill(), status(), stop()

### Community 65 - "Plan Listing Script"
Cohesion: 0.80
Nodes (4): list_plans(), root_error(), list-plans.sh script, verify_root()

### Community 67 - "SDD Scripts Test"
Cohesion: 1.00
Nodes (3): fail(), refuses(), test-sdd.sh script

### Community 68 - "Ponytail Smallest Change Eval"
Cohesion: 0.67
Nodes (3): Grader: smallest change behaviour, Grader: ponytail skill fired, eval case: ponytail-smallest-change (Add average helper to module)

### Community 70 - "analytics findings template"
Cohesion: 0.67
Nodes (3): analytics findings template, analytics task plan template, findings template

## Ambiguous Edges - Review These
- `CI test suite (tests/*.sh via tests.yml)` → `--auto unattended mode (orchestrator.autoAnswer)`  [AMBIGUOUS]
  AGENTS.md · relation: conceptually_related_to
- `Orchestrator checkpoint (.planning/orchestrator.sqlite)` → `Three memories, one job each`  [AMBIGUOUS]
  README.md · relation: conceptually_related_to

## Knowledge Gaps
- **101 isolated node(s):** `@langchain/core`, `@langchain/ollama`, `@types/node`, `typescript`, `MSYS` (+96 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 394 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **29 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `paths config (specs, plans, design systems, planning, sdd)` connect `Skill Format and Eval Graders` to `Design System Text Formatting`, `Settings Reference`, `README Skills and Layout`, `Drift Test`?**
  _High betweenness centrality (0.164) - this node is a cross-community bridge._
- **Are the 2 inferred relationships involving `Skills catalog` (e.g. with `Skill format (SKILL.md shape)` and `skill: using-superpowers`) actually correct?**
  _`Skills catalog` has 2 INFERRED edges - model-reasoned connections that need verification._
- **What connects `@langchain/core`, `@langchain/ollama`, `@types/node` to the rest of the system?**
  _101 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `Design System Text Formatting` be split into smaller, more focused modules?**
  _Cohesion score 0.055904961565338925 - nodes in this community are weakly interconnected._
- **Why does `Standalone orchestrator (LangGraph.js)` connect `Orchestrator README Section` to `Test Suite and Pre-push Gate`, `README Install Steps`, `Skill Format and Eval Graders`, `Settings Reference`, `README Skills and Layout`, `Drift Test`, `Orchestrator CLI`, `Orchestrator Spec and Eval Graders`?**
  _High betweenness centrality (0.149) - this node is a cross-community bridge._

### Low-confidence Hints
_AMBIGUOUS edges — the extractor was unsure. Verify before acting on these._

- **What is the exact relationship between `CI test suite (tests/*.sh via tests.yml)` and `--auto unattended mode (orchestrator.autoAnswer)`?**
  _Edge tagged AMBIGUOUS (relation: conceptually_related_to) - confidence is low._
- **What is the exact relationship between `Orchestrator checkpoint (.planning/orchestrator.sqlite)` and `Three memories, one job each`?**
  _Edge tagged AMBIGUOUS (relation: conceptually_related_to) - confidence is low._