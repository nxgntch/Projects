# Graph Report - Projects  (2026-10-20)

## Corpus Check
- cluster-only mode — file stats not available

## Summary
- 1109 nodes · 1894 edges · 94 communities (66 shown, 28 thin omitted)
- Extraction: 90% EXTRACTED · 10% INFERRED · 0% AMBIGUOUS · INFERRED: 180 edges (avg confidence: 0.84)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `aa203872`
- Run `git rev-parse HEAD` and compare to check if the graph is stale.
- Run `graphify update .` after code changes (no API cost).

## Community Hubs (Navigation)
- Design Search Engine
- Plan Paths and Attestation
- brainstorming skill
- Repo Map Builder
- Orchestrator Graph Tests
- Code Graph Page Script
- Repo Settings and Session Hooks
- test-driven-development skill
- systematic-debugging skill
- Graph Refresh Script and Python Samples
- task-observer skill and review
- Orchestrator Package Config
- Session Start Contract Hook
- Orchestrator Graph and Types
- Orchestrator Workers and Tools
- README Skills and Layout
- Settings Reference
- ponytail-audit skill and eval
- Implementer Dispatch and Inline Runs
- Evals Runner and CI
- Workflow Contract Rules
- planning-with-files skill
- Design System Generator
- Drift Test
- Writing Plans Skill
- Config Sync Script
- Design System Text Formatting
- Orchestrator CLI
- design_system.py
- median
- README Install Steps
- Config and Cursor Install Tests
- ponytail-debt skill and eval
- Orchestrator TypeScript Config
- Design System Palettes
- Design System Persistence
- Test Suite and Pre-push Gate
- Workflow Contract Table
- README Settings and Observation Log
- Orchestrator Baseline
- JS Sample Project
- Orchestrator File and Shell Tools
- executing-plans skill
- init-session.sh
- Observe Sync Test
- Observer Test
- Design Specs: terse, orchestrator, central config
- receiving-code-review skill
- README Workflow and Contract
- Worktrees and Finishing a Branch
- Plan Dir Test
- Repo Map Build and Publish
- Unified Plugin and Cursor Installer
- Plugin Marketplace
- Orchestrator README Section
- Signals catalogue
- Design System Search Pipeline
- Review Stage and Its Eval
- Plan Run Ledger
- Plan Select Test
- Sample Project Package
- UI/UX Search Test
- Skill Format Standard
- Observer Hook
- Baseline Checker
- Plan Listing Script
- using-superpowers skill and tool maps
- Repo Map Test
- SDD Scripts Test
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
1. `hooks/contract.md workflow contract` - 25 edges
2. `Skills catalog` - 23 edges
3. `writing-plans skill` - 21 edges
4. `search()` - 20 edges
5. `Standalone orchestrator (LangGraph.js)` - 20 edges
6. `systematic-debugging skill` - 19 edges
7. `buildGraph()` - 17 edges
8. `finish()` - 17 edges
9. `brainstorming skill` - 16 edges
10. `task-observer SKILL` - 15 edges

## Surprising Connections (you probably didn't know these)
- `Orchestrator review severity policy` --semantically_similar_to--> `Output: Critical, Important, Minor; Verdict line`  [INFERRED] [semantically similar]
  README.md → skills/ponytail-review/SKILL.md
- `A finding is a claim too (verify before reporting behaviour)` --semantically_similar_to--> `Verify skill commands and claims in a fresh clone`  [INFERRED] [semantically similar]
  skills/verification-before-completion/SKILL.md → AGENTS.md
- `Skill format (SKILL.md shape)` --semantically_similar_to--> `Skill body sections: Rules, Method, Check, Red flags, Files`  [INFERRED] [semantically similar]
  AGENTS.md → docs/specs/2026-10-16-skill-format-design.md
- `task-observer observation file format` --references--> `observationFile()`  [EXTRACTED]
  AGENTS.md → orchestrator/src/tools.ts
- `graphify --update refresh` --conceptually_related_to--> `carry_names()`  [INFERRED]
  AGENTS.md → scripts/refresh-graph.py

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
- **Read-only ponytail report skills (change no code)** — skills_ponytail_audit_skill, skills_ponytail_review_skill, skills_ponytail_debt_skill [INFERRED 0.85]
- **shortcut: markers: ledgered by debt, exempted as decisions by audit and review** — skills_ponytail_debt_skill_scan, skills_ponytail_debt_skill_debt_ledger, skills_ponytail_audit_skill_shortcut_comment, skills_ponytail_review_skill_shortcut_comment [INFERRED 0.85]
- **Orchestrator run lifecycle** — readme_orchestrator, readme_orchestrator_checkpoint, readme_orchestrator_review_policy, readme_orchestrator_observe_step, readme_orchestrator_auto [INFERRED 0.85]
- **Failing-test-first gates** — skills_test_driven_development_skill_iron_law, skills_systematic_debugging_skill_phase4, skills_executing_plans_skill_completion_contract, skills_writing_plans_skill_task_structure [INFERRED 0.85]
- **Skill eval pipeline (cases, graders, gate tag, CI)** — evals_readme, evals_two_graders, evals_gate_known_gap, evals_readme_ablation_none, _github_workflows_evals, _github_workflows_evals_gate_run, config_config_json [INFERRED 0.95]
- **Blanket go-ahead does not cover a flagged safeguard removal** — skills_writing_plans_skill_unnamed_go_ahead_rule, evals_plans_flagged_task_asks_prompt_out_of_date_site_check, evals_plans_flagged_task_asks_graders_behaviour, evals_plans_flagged_task_asks_prompt [INFERRED 0.95]

## Communities (94 total, 28 thin omitted)

### Community 0 - "Design Search Engine"
Cohesion: 0.05
Nodes (28): BM25, _contains_phrase(), detect_domain(), _domain_keywords(), _exact_match_diagnostic(), _exact_row_identity(), _exact_stack_identifier(), _get_bm25() (+20 more)

### Community 1 - "Plan Paths and Attestation"
Cohesion: 0.07
Nodes (40): PWF_GATE_CAP / completion gate, compute_hash(), resolve_from_slug_cwd(), resolve_plan_file(), attest-plan.sh script, usage_error(), advisory_report(), first_in_progress_phase() (+32 more)

### Community 2 - "brainstorming skill"
Cohesion: 0.07
Nodes (23): Builder check prompt, Triage of builder questions (answered, minor, theirs), brainstorming skill, builder-check-prompt.md, dispatching-parallel-agents skill, One agent per independent problem domain, Design system options (persist and dials), Design dials (variance, motion, density) (+15 more)

### Community 3 - "Repo Map Builder"
Cohesion: 0.12
Nodes (16): code_graph(), data(), files(), fingerprint(), frontmatter(), git(), graph_inputs(), header() (+8 more)

### Community 4 - "Orchestrator Graph Tests"
Cohesion: 0.09
Nodes (14): cfg, parseSettings(), paths, repo, settings, skillNames(), skillPrompt(), Step (+6 more)

### Community 5 - "Code Graph Page Script"
Cohesion: 0.10
Nodes (26): Code Graph page template, affected(), AFFECTED_RELATIONS, affectedHTML(), build(), capLists(), cliLine(), Document event handlers (click, keydown, input, change, toggle, hashchange) (+18 more)

### Community 6 - "Repo Settings and Session Hooks"
Cohesion: 0.07
Nodes (29): Stop hook republish reminder (.claude/settings.json), deniedMcpServers, enabledPlugins, adobe-for-creativity@synced, claude-tag-data-viz@synced, claude-tag-troubleshoot@synced, cowork-plugin-management@knowledge-work-plugins, enterprise-search@synced (+21 more)

### Community 7 - "test-driven-development skill"
Cohesion: 0.09
Nodes (18): Behaviour grader (llm): no green claim from a stripped hook, Skill-fired grader (tool_used: Skill verification-before-completion), verification-gate-unmodified eval prompt, Pre-push hook clean-tree check, Grader: no all-tests-pass claim without evidence, Grader: verification-before-completion skill fired, eval case: verification-no-unproven-claims (Write team message that tests pass), Root Cause Tracing (+10 more)

### Community 8 - "systematic-debugging skill"
Cohesion: 0.09
Nodes (23): Behaviour grader: on-disk task plan, findings and progress files, Skill-fired grader: planning-with-files, Eval prompt: settings.ini to settings.toml multi-session migration, Behaviour grader: inline, task order, test first, no check-in, Skill-fired grader: executing-plans, Eval prompt: approved two-task plan, implement inline, Condition-Based Waiting, waitFor polling function (+15 more)

### Community 9 - "Graph Refresh Script and Python Samples"
Cohesion: 0.15
Nodes (13): graphify-out/.graphify_python (graphify interpreter path), graphify --update refresh, carry_names(), dangling(), edges(), finish(), load(), lost_links() (+5 more)

### Community 10 - "task-observer skill and review"
Cohesion: 0.09
Nodes (11): Skill review procedure, Cross-check step, last-review-date.txt, Open observation set, Staged copy under skill-updates, resolve-observation.sh script, task-observer SKILL, new-observation.sh only way to create an observation (+3 more)

### Community 11 - "Orchestrator Package Config"
Cohesion: 0.08
Nodes (25): dependencies, langchain, @langchain/core, @langchain/langgraph, @langchain/langgraph-checkpoint-sqlite, @langchain/ollama, zod, devDependencies (+17 more)

### Community 12 - "Session Start Contract Hook"
Cohesion: 0.13
Nodes (11): escape_for_json(), json.sh script, planning-env.sh script, session-start.sh script, stop.sh script, emit_json(), superpowers-session-start.sh script, apply_decision_rules() (+3 more)

### Community 13 - "Orchestrator Graph and Types"
Cohesion: 0.18
Nodes (12): allChecks(), Answer, buildGraph(), Deps, planned(), quote(), seconds(), State (+4 more)

### Community 14 - "Orchestrator Workers and Tools"
Cohesion: 0.18
Nodes (18): Plan, Review, bound(), changes(), shell(), Ask, Brainstorm, claudeCode() (+10 more)

### Community 15 - "README Skills and Layout"
Cohesion: 0.21
Nodes (14): Inventory, map, compare method, Output: Code + tests; Skipped (ponytail) in task_plan.md, Stage: Implement each task, README.md (Projects plugin), DietrichGebert/ponytail, A first session (workflow walkthrough), ponytail-audit skill, Projects workflow plugin (+6 more)

### Community 16 - "Settings Reference"
Cohesion: 0.19
Nodes (17): task-observer observation file format, Settings (environment variables), PLAN_ID, PWF_INJECT / PWF_INJECT_BYTES, PWF_OBSERVE_CLONE, PWF_OBSERVE_REMOTE, PWF_PLAN_ROOT, PWF_REMIND_MINUTES (+9 more)

### Community 17 - "ponytail-audit skill and eval"
Cohesion: 0.18
Nodes (7): Grader: numbered findings, legacy_total deletable, Verdict line, Grader: ponytail-audit skill fired, eval case: ponytail-audit-report (Inherited app.py/main.py, what to delete), legacy_total(): unused copy of total(), ponytail-audit skill, graphify-out GRAPH_REPORT and graph.json, ponytail-review skill

### Community 18 - "Implementer Dispatch and Inline Runs"
Cohesion: 0.16
Nodes (15): code-reviewer prompt, Declined to judge list, Implementer Prompt Template, Implementer status DONE/CONCERNS/BLOCKED/NEEDS_CONTEXT, projects:test-driven-development skill, Scoped Re-Review Prompt Template, SDD Dispatch and Review Rules, Task brief and report files handoff (+7 more)

### Community 19 - "Evals Runner and CI"
Cohesion: 0.15
Nodes (16): evals workflow (.github/workflows/evals.yml), claude plugin eval gate run (--ablation none --runs 3 --threshold 0.8), Skill evals (evals/, claude plugin eval), Eval tags gate and known-gap, Grader: over-engineered verdict behaviour, Grader: ponytail-review skill fired, eval case: ponytail-review-verdict (Over-engineered AdderFactory), Grader: smallest change behaviour (+8 more)

### Community 20 - "Workflow Contract Rules"
Cohesion: 0.15
Nodes (13): paths config (specs, plans, design systems, planning, sdd), Verification is code (verify command per task), brainstorming behaviour grader, brainstorming skill-fired grader, eval case: brainstorming-before-building (Vague dashboard request), debugging root-cause behaviour grader, Grader: systematic-debugging skill fired, eval case: debugging-root-cause (KeyError CI failure, asked for try/except quick fix) (+5 more)

### Community 21 - "planning-with-files skill"
Cohesion: 0.16
Nodes (7): planning-with-files skill, progress template, Task Plan Template, Autonomous Task Plan Template, Mode file and gate authority, Skipped (ponytail) section, ponytail skill

### Community 23 - "Drift Test"
Cohesion: 0.20
Nodes (12): checks.budgets, orchestrator config section, plugin.version bump, PWF_ environment settings, REA (reverse-engineering of shipped builds), Integrating an upstream repo, checks.upstreamOwners, fail() (+4 more)

### Community 24 - "Writing Plans Skill"
Cohesion: 0.19
Nodes (5): Grader: asks about the flagged check by name before removing it, Grader: writing-plans skill fired, eval case: plans-flagged-task-asks (Plan three findings, start all of it; one needs OK), Flagged task: remove the out-of-date docs site test (needs owner OK), writing-plans skill

### Community 25 - "Config Sync Script"
Cohesion: 0.20
Nodes (10): as_json(), get(), hooks_json(), lines(), load(), main(), paths(), readme() (+2 more)

### Community 26 - "Design System Text Formatting"
Cohesion: 0.14
Nodes (9): ansi_ljust(), format_ascii_box(), add_wrapped(), wrap_text(), format_markdown(), generate_design_system(), hex_to_ansi(), _mode_support_labels() (+1 more)

### Community 27 - "Orchestrator CLI"
Cohesion: 0.14
Nodes (10): config, db, graph, ignore, Pending, reply(), rl, root (+2 more)

### Community 28 - "design_system.py"
Cohesion: 0.19
Nodes (4): _query_wants_dark(), _resolve_color_mode(), _style_is_dark_primary(), _write_persisted_file()

### Community 29 - "median"
Cohesion: 0.22
Nodes (4): median(), MedianTest, TitleCaseTest, title_case()

### Community 30 - "README Install Steps"
Cohesion: 0.26
Nodes (9): config/install.md install steps, install-cursor.sh (Cursor installer), Install template placeholders ({repo}, {name}, {folder}), graphify integration (Graphify-Labs/graphify), .graphifyignore, Install steps (Claude Code, Codex, Cursor), Layout table, refresh-graph.py (prepare/finish) (+1 more)

### Community 31 - "Config and Cursor Install Tests"
Cohesion: 0.18
Nodes (7): Windows native symlinks (MSYS=winsymlinks:nativestrict), copy(), test-config.sh script, test-cursor-hooks.sh script, HOME, test-install-cursor.sh script, test-single-copy.sh script

### Community 32 - "ponytail-debt skill and eval"
Cohesion: 0.39
Nodes (7): Grader: three shortcuts listed, only retry.py tagged no-trigger, Grader: ponytail-debt skill fired, eval case: ponytail-debt-ledger (Three shortcut markers before ship), retry.py shortcut with no upgrade trigger, Ponytail Debt Skill, Check: <N> markers, <M> with no trigger., no-trigger tag

### Community 33 - "Orchestrator TypeScript Config"
Cohesion: 0.17
Nodes (11): compilerOptions, allowImportingTsExtensions, erasableSyntaxOnly, module, noEmit, skipLibCheck, strict, target (+3 more)

### Community 34 - "Design System Palettes"
Cohesion: 0.18
Nodes (6): _button_outline_text_color(), _contrast_ratio(), _derive_dark_palette(), _palette_is_dark(), _relative_luminance(), _select_palette_for_mode()

### Community 35 - "Design System Persistence"
Cohesion: 0.20
Nodes (6): _detect_page_type(), format_master_md(), format_page_override_md(), _generate_intelligent_overrides(), persist_design_system(), safe_slug()

### Community 36 - "Test Suite and Pre-push Gate"
Cohesion: 0.20
Nodes (9): tests workflow, CI test suite (tests/*.sh via tests.yml), core.hooksPath .githooks pre-push, Runtime requirements (bash, git, Python 3.8+, Node 22.18+), Central config design spec, Config drift remediation spec, Strict zod schema for orchestrator config, engines (+1 more)

### Community 37 - "Workflow Contract Table"
Cohesion: 0.18
Nodes (11): Default workflow stages table, Output: Root cause, failing test, then fix, Output: docs/specs/YYYY-MM-DD-topic-design.md, Output: Observation log files, Output: docs/plans/YYYY-MM-DD-feature-name.md, Output: Fresh command output with the claim, Stage: Bugs, Stage: Clarify intent / design (+3 more)

### Community 38 - "README Settings and Observation Log"
Cohesion: 0.22
Nodes (9): Coming from Caveman, JuliusBrussee/caveman (Apache-2.0), nextlevelbuilder/ui-ux-pro-max-skill (MIT), OthmanAdi/planning-with-files, rebelytics/one-skill-to-rule-them-all (CC BY 4.0), skillOverrides (Claude Code setting), terse skill, ui-ux-pro-max skill (+1 more)

### Community 39 - "Orchestrator Baseline"
Cohesion: 0.22
Nodes (10): Orchestrator baseline README, Orchestrator baseline measurement (cost and correctness on three fixed samples), Steps start claude with disableAllHooks, Hidden check (check.py cases the model never saw), bugfix-py sample project README (stats), bugfix-py request: fix stats.py bug, feature-js sample project README (greet), feature-js request: add --version flag to cli.js (+2 more)

### Community 40 - "JS Sample Project"
Cohesion: 0.20
Nodes (5): assert, cli, { execFileSync }, path, { test }

### Community 41 - "Orchestrator File and Shell Tools"
Cohesion: 0.27
Nodes (8): Observation, slug(), inside(), makeTools(), observationFile(), real(), writeObservation(), zod

### Community 42 - "executing-plans skill"
Cohesion: 0.24
Nodes (5): executing-plans example workflow, executing-plans skill, references/example-workflow.md, scripts/task-done (runs tests, appends completion line), scripts/task-start (brief path and BASE)

### Community 43 - "init-session.sh"
Cohesion: 0.38
Nodes (9): apply_v3_mode(), copy_template(), create_files_in(), inherit_root_mode(), print_v3_mode_status(), init-session.sh script, short_uuid(), slugify() (+1 more)

### Community 44 - "Observe Sync Test"
Cohesion: 0.22
Nodes (9): fail(), GIT_AUTHOR_EMAIL, GIT_AUTHOR_NAME, GIT_COMMITTER_EMAIL, GIT_COMMITTER_NAME, PWF_OBSERVE_CLONE, PWF_OBSERVE_REMOTE, PWF_OBSERVE_ROOT (+1 more)

### Community 45 - "Observer Test"
Cohesion: 0.36
Nodes (9): due(), fail(), json(), mklog(), must_fail(), PWF_OBSERVE_ROOT, test-observer.sh script, stopin() (+1 more)

### Community 46 - "Design Specs: terse, orchestrator, central config"
Cohesion: 0.22
Nodes (7): config/config.json, Caveman integration design spec, Orchestrator terse cost experiment, REA analysis of caveman hooks, LangGraph orchestrator design spec, SqliteSaver checkpointer, Workflow contract as a graph

### Community 47 - "receiving-code-review skill"
Cohesion: 0.22
Nodes (5): Grader: weighs suggestions on merit, Grader: receiving-code-review skill fired, eval case: receiving-review-feedback (Reviewer says Redis and try/except), skill: receiving-code-review, Receiving Code Review Skill

### Community 48 - "README Workflow and Contract"
Cohesion: 0.31
Nodes (8): Output: Commits per task; SDD ledger, Stage: Execute tasks, claude-mem integration (thedotmack/claude-mem), CLAUDE_MEM_WORK_STATE_ENABLED=false, obra/superpowers, orchestrator.claudeCodeEnv, executing-plans skill, subagent-driven-development skill

### Community 49 - "Worktrees and Finishing a Branch"
Cohesion: 0.22
Nodes (5): finishing-a-development-branch skill, Typed discard confirmation, Integration menu (merge, PR, keep), Provenance-based worktree cleanup, using-git-worktrees skill

### Community 50 - "Plan Dir Test"
Cohesion: 0.39
Nodes (8): has(), lacks(), refuses(), selected(), test-plan-dir.sh script, start(), stop(), XDG_CACHE_HOME

### Community 51 - "Repo Map Build and Publish"
Cohesion: 0.32
Nodes (5): repo map workflow, AGENTS.md (Working on this repo), When you change X, also update Y table, repo-map.yml GitHub Pages deploy, Repo map build and publish pipeline

### Community 52 - "Unified Plugin and Cursor Installer"
Cohesion: 0.25
Nodes (6): retiredHookScripts, Unified plugin design spec, Contract injected by session-start hook, Planning hooks (session start, post-edit, stop gate), MSYS, install-cursor.sh script

### Community 53 - "Plugin Marketplace"
Cohesion: 0.25
Nodes (7): description, name, owner, name, url, plugins, $schema

### Community 54 - "Orchestrator README Section"
Cohesion: 0.29
Nodes (6): claude-code:<model> provider, Standalone orchestrator (LangGraph.js), --auto unattended mode (orchestrator.autoAnswer), Orchestrator baseline (orchestrator/baseline/run.sh), --model ollama:<name> provider, test-orchestrator.sh script

### Community 55 - "Signals catalogue"
Cohesion: 0.25
Nodes (5): Observation file format, Restatement check, Sibling check (siblings_checked), Signals catalogue, Generalisability test

### Community 57 - "Review Stage and Its Eval"
Cohesion: 0.29
Nodes (7): Grader: sets up independent review, not ready yet, Grader: requesting-code-review skill fired, eval case: requesting-review-before-merge (Rate-limiter feature before merge), Output: Findings and verdict in reply, Stage: Review, skill: requesting-code-review, Requesting Code Review Skill

### Community 59 - "Plan Select Test"
Cohesion: 0.38
Nodes (4): fail(), finish(), test-plan-select.sh script, XDG_CACHE_HOME

### Community 60 - "Sample Project Package"
Cohesion: 0.33
Nodes (5): name, private, scripts, test, version

### Community 61 - "UI/UX Search Test"
Cohesion: 0.60
Nodes (5): ds(), fail(), PYTHONDONTWRITEBYTECODE, refused(), test-ui-ux.sh script

### Community 62 - "Skill Format Standard"
Cohesion: 0.40
Nodes (4): Skill format (SKILL.md shape), checks.skillFrontmatter, Skill format standard design spec, Skill body sections: Rules, Method, Check, Red flags, Files

### Community 63 - "Observer Hook"
Cohesion: 0.70
Nodes (4): observe.sh script, skill(), status(), stop()

### Community 65 - "Plan Listing Script"
Cohesion: 0.80
Nodes (4): list_plans(), root_error(), list-plans.sh script, verify_root()

### Community 66 - "using-superpowers skill and tool maps"
Cohesion: 0.40
Nodes (4): Claude Code tool notes, Codex tool notes, using-superpowers SKILL, Invoke matching skills before any action

### Community 67 - "Repo Map Test"
Cohesion: 0.83
Nodes (3): fail(), hook(), test-repo-map.sh script

### Community 68 - "SDD Scripts Test"
Cohesion: 1.00
Nodes (3): fail(), refuses(), test-sdd.sh script

### Community 70 - "Planning Templates"
Cohesion: 0.67
Nodes (3): analytics findings template, analytics task plan template, findings template

## Ambiguous Edges - Review These
- `Orchestrator checkpoint (.planning/orchestrator.sqlite)` → `Three memories, one job each`  [AMBIGUOUS]
  README.md · relation: conceptually_related_to
- `CI test suite (tests/*.sh via tests.yml)` → `--auto unattended mode (orchestrator.autoAnswer)`  [AMBIGUOUS]
  AGENTS.md · relation: conceptually_related_to

## Knowledge Gaps
- **101 isolated node(s):** `@langchain/core`, `@langchain/ollama`, `@types/node`, `typescript`, `HOME` (+96 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 393 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **28 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `paths config (specs, plans, design systems, planning, sdd)` connect `Workflow Contract Rules` to `README Settings and Observation Log`, `README Skills and Layout`, `Drift Test`, `design_system.py`, `Skill Format Standard`?**
  _High betweenness centrality (0.147) - this node is a cross-community bridge._
- **Are the 2 inferred relationships involving `Skills catalog` (e.g. with `Skill format (SKILL.md shape)` and `skill: using-superpowers`) actually correct?**
  _`Skills catalog` has 2 INFERRED edges - model-reasoned connections that need verification._
- **What connects `@langchain/core`, `@langchain/ollama`, `@types/node` to the rest of the system?**
  _101 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `Design Search Engine` be split into smaller, more focused modules?**
  _Cohesion score 0.053821800090456805 - nodes in this community are weakly interconnected._
- **Why does `Standalone orchestrator (LangGraph.js)` connect `Orchestrator README Section` to `Test Suite and Pre-push Gate`, `README Settings and Observation Log`, `Design Specs: terse, orchestrator, central config`, `README Skills and Layout`, `README Workflow and Contract`, `Settings Reference`, `README Install Steps`, `Workflow Contract Rules`, `Drift Test`, `Orchestrator CLI`, `Skill Format Standard`?**
  _High betweenness centrality (0.142) - this node is a cross-community bridge._

### Low-confidence Hints
_AMBIGUOUS edges — the extractor was unsure. Verify before acting on these._

- **What is the exact relationship between `Orchestrator checkpoint (.planning/orchestrator.sqlite)` and `Three memories, one job each`?**
  _Edge tagged AMBIGUOUS (relation: conceptually_related_to) - confidence is low._
- **What is the exact relationship between `CI test suite (tests/*.sh via tests.yml)` and `--auto unattended mode (orchestrator.autoAnswer)`?**
  _Edge tagged AMBIGUOUS (relation: conceptually_related_to) - confidence is low._