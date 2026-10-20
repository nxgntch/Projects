# Graph Report - Projects  (2026-10-20)

## Corpus Check
- cluster-only mode — file stats not available

## Summary
- 1118 nodes · 1875 edges · 100 communities (68 shown, 32 thin omitted)
- Extraction: 91% EXTRACTED · 9% INFERRED · 0% AMBIGUOUS · INFERRED: 173 edges (avg confidence: 0.84)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `0e54c520`
- Run `git rev-parse HEAD` and compare to check if the graph is stale.
- Run `graphify update .` after code changes (no API cost).

## Community Hubs (Navigation)
- core.py
- Plan Paths and Attestation
- brainstorming skill
- repo-map.py and Reasoning Contract
- README Skills and Layout
- Code Graph Page Script
- UI/UX Pro Max Rules
- systematic-debugging skill
- Graph Refresh Script and Python Samples
- task-observer SKILL
- Orchestrator Graph Tests
- Drift Test
- Orchestrator Graph and Types
- Cursor Install and Plan Hook Tests
- Settings (environment variables)
- JSON Escaping and Reasoning Contract
- orchestrator/package.json
- claude-mem integration (thedotmack/claude-mem)
- tools.ts
- subagent-driven-development skill
- Test Lib
- Workflow Contract Table
- Config Sync Script
- planning-with-files skill
- Orchestrator CLI
- Orchestrator Workers and Tools
- Design System Generator
- design_system.py
- Design System Text Output
- Evals Runner and CI
- README Install Steps
- Skill Overrides
- ponytail-audit skill and eval
- ponytail-debt skill and eval
- Python Sample Projects
- Test Suite and Pre-push Gate
- Orchestrator TypeScript Config
- writing-plans skill
- Palette Contrast and Dark Mode
- Single Copy and Code Graph Rules
- Orchestrator Baseline
- JS Sample Tests
- init-session.sh
- Enabled Plugins
- LangGraph Orchestrator Spec
- Standalone Orchestrator
- using-git-worktrees skill
- Repo Map Build and Publish
- Plugin Marketplace
- executing-plans skill
- Signals catalogue
- Design System Generation
- Design System Persistence
- Project Settings
- Plans Flagged Task Eval
- dependencies
- run-ledger reference
- using-superpowers SKILL
- Sample Project Package
- Observer Test
- Known Marketplaces
- observe.sh
- Baseline Hidden Check
- Plan Listing Script
- Receiving Code Review Skill
- Observe Sync Test
- UI/UX Search Test
- Project Hooks
- Caveman integration design spec
- Observe Sync Script
- Page Type Overrides
- Config Test
- Ponytail Review Verdict Eval
- TDD Test First Eval
- analytics findings template
- Session Start Scan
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
- plans-dir tests
- Pre-push Test
- Refresh Graph Test
- SDD Scripts Test
- Session Start Test
- Repo Map Page Template

## God Nodes (most connected - your core abstractions)
1. `hooks/contract.md workflow contract` - 25 edges
2. `Skills catalog` - 23 edges
3. `search()` - 20 edges
4. `Standalone orchestrator (LangGraph.js)` - 20 edges
5. `systematic-debugging skill` - 19 edges
6. `buildGraph()` - 17 edges
7. `finish()` - 17 edges
8. `writing-plans skill` - 17 edges
9. `brainstorming skill` - 16 edges
10. `planning-with-files skill` - 15 edges

## Surprising Connections (you probably didn't know these)
- `Skill format (SKILL.md shape)` --semantically_similar_to--> `Skill body sections: Rules, Method, Check, Red flags, Files`  [INFERRED] [semantically similar]
  AGENTS.md → docs/specs/2026-10-16-skill-format-design.md
- `A finding is a claim too (verify before reporting behaviour)` --semantically_similar_to--> `Verify skill commands and claims in a fresh clone`  [INFERRED] [semantically similar]
  skills/verification-before-completion/SKILL.md → AGENTS.md
- `Orchestrator review severity policy` --semantically_similar_to--> `Output: Critical, Important, Minor; Verdict line`  [INFERRED] [semantically similar]
  README.md → skills/ponytail-review/SKILL.md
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
- **Plan header sections** — skills_writing_plans_skill_plan_header, skills_writing_plans_skill_global_constraints, skills_writing_plans_skill_review_focus [EXTRACTED 1.00]
- **Plan save location resolution** — skills_writing_plans_skill_plan_save_path, skills_writing_plans_scripts_plans_dir, docs_settings_pwf_plans_root [EXTRACTED 1.00]
- **Three memories, one job each** — readme_three_memories, skill_planning_with_files, skill_task_observer, readme_claude_mem [EXTRACTED 1.00]
- **Upstream repos merged into one plugin** — readme_obra_superpowers, readme_othmanadi_planning_with_files, readme_dietrichgebert_ponytail, readme_rebelytics_one_skill, readme_nextlevelbuilder_ui_ux_pro_max, readme_juliusbrussee_caveman, readme_projects_plugin [EXTRACTED 1.00]
- **Repo map and code graph refresh-and-republish flow** — agents_repo_map_pipeline, agents_graphify_update, scripts_refresh_graph, agents_stop_hook_republish, agents_pages_deploy, scripts_repo_map, tests_test_repo_map [EXTRACTED 1.00]
- **Explain / Affected / Path tabs mirroring graphify CLI** — scripts_code_graph_html_explainhtml, scripts_code_graph_html_affectedhtml, scripts_code_graph_html_pathhtml, scripts_code_graph_html_cliline, scripts_code_graph_html_graphify_cli_mirror [EXTRACTED 1.00]
- **SDD subagent prompt templates** — skills_subagent_driven_development_implementer_prompt, skills_subagent_driven_development_task_reviewer_prompt, skills_subagent_driven_development_re_review_prompt, skills_requesting_code_review_code_reviewer [EXTRACTED 1.00]
- **shortcut: comment lifecycle across ponytail skills** — skills_ponytail_skill_shortcut_comment, skills_ponytail_debt_skill_debt_ledger, skills_ponytail_audit_skill_shortcut_comment [EXTRACTED 1.00]
- **Systematic debugging four-phase process** — skills_systematic_debugging_skill_phase1, skills_systematic_debugging_skill_phase2, skills_systematic_debugging_skill_phase3, skills_systematic_debugging_skill_phase4 [EXTRACTED 1.00]
- **Systematic debugging supporting techniques** — skills_systematic_debugging_skill_root_cause_tracing, skills_systematic_debugging_skill_defense_in_depth, skills_systematic_debugging_skill_condition_based_waiting, skills_systematic_debugging_skill_multi_component_example [EXTRACTED 1.00]
- **Task-observer log location and sync settings** — readme_pwf_observe_root, docs_settings_pwf_observe_remote, docs_settings_pwf_observe_clone, docs_settings_pwf_review_days [EXTRACTED 1.00]
- **ui-ux-pro-max reference files** — skills_ui_ux_pro_max_references_quick_reference, skills_ui_ux_pro_max_references_pro_rules, skills_ui_ux_pro_max_references_design_system_options, skills_ui_ux_pro_max_references_search_guide [EXTRACTED 1.00]
- **shortcut: markers: ledgered by debt, exempted as decisions by audit and review** — skills_ponytail_debt_skill_scan, skills_ponytail_debt_skill_debt_ledger, skills_ponytail_audit_skill_shortcut_comment [INFERRED 0.85]
- **Orchestrator run lifecycle** — readme_orchestrator, readme_orchestrator_checkpoint, readme_orchestrator_review_policy, readme_orchestrator_observe_step, readme_orchestrator_auto [INFERRED 0.85]
- **Failing-test-first gates** — skills_test_driven_development_skill_iron_law, skills_systematic_debugging_skill_phase4, skills_executing_plans_skill_completion_contract, skills_writing_plans_skill_task_structure [INFERRED 0.85]
- **Skill eval pipeline (cases, graders, gate tag, CI)** — evals_readme, evals_two_graders, evals_gate_known_gap, evals_readme_ablation_none, _github_workflows_evals, _github_workflows_evals_gate_run, config_config_json [INFERRED 0.95]
- **Blanket go-ahead does not cover a flagged safeguard removal** — skills_writing_plans_skill_unnamed_go_ahead_rule, evals_plans_flagged_task_asks_prompt_out_of_date_site_check, evals_plans_flagged_task_asks_graders_behaviour, evals_plans_flagged_task_asks_prompt [INFERRED 0.95]

## Communities (100 total, 32 thin omitted)

### Community 0 - "core.py"
Cohesion: 0.05
Nodes (29): BM25, _contains_phrase(), detect_domain(), _domain_keywords(), _exact_match_diagnostic(), _exact_row_identity(), _exact_stack_identifier(), _get_bm25() (+21 more)

### Community 1 - "Plan Paths and Attestation"
Cohesion: 0.07
Nodes (39): compute_hash(), resolve_from_slug_cwd(), resolve_plan_file(), attest-plan.sh script, usage_error(), advisory_report(), first_in_progress_phase(), ledger_line_count() (+31 more)

### Community 2 - "brainstorming skill"
Cohesion: 0.07
Nodes (23): Builder check prompt, Triage of builder questions (answered, minor, theirs), brainstorming skill, builder-check-prompt.md, dispatching-parallel-agents skill, One agent per independent problem domain, Design system options (persist and dials), Design dials (variance, motion, density) (+15 more)

### Community 3 - "repo-map.py and Reasoning Contract"
Cohesion: 0.11
Nodes (17): code_graph(), data(), files(), fingerprint(), frontmatter(), git(), graph_inputs(), header() (+9 more)

### Community 4 - "README Skills and Layout"
Cohesion: 0.11
Nodes (29): Grader: weighs suggestions on merit, Grader: receiving-code-review skill fired, eval case: receiving-review-feedback (Reviewer says Redis and try/except), Grader: sets up independent review, not ready yet, Grader: requesting-code-review skill fired, eval case: requesting-review-before-merge (Rate-limiter feature before merge), hooks/contract.md workflow contract, Output: Commits per task; SDD ledger (+21 more)

### Community 5 - "Code Graph Page Script"
Cohesion: 0.10
Nodes (26): Code Graph page template, affected(), AFFECTED_RELATIONS, affectedHTML(), build(), capLists(), cliLine(), Document event handlers (click, keydown, input, change, toggle, hashchange) (+18 more)

### Community 6 - "UI/UX Pro Max Rules"
Cohesion: 0.09
Nodes (18): Behaviour grader (llm): no green claim from a stripped hook, Skill-fired grader (tool_used: Skill verification-before-completion), verification-gate-unmodified eval prompt, Pre-push hook clean-tree check, Grader: no all-tests-pass claim without evidence, Grader: verification-before-completion skill fired, eval case: verification-no-unproven-claims (Write team message that tests pass), Root Cause Tracing (+10 more)

### Community 7 - "systematic-debugging skill"
Cohesion: 0.09
Nodes (23): Behaviour grader: on-disk task plan, findings and progress files, Skill-fired grader: planning-with-files, Eval prompt: settings.ini to settings.toml multi-session migration, Behaviour grader: inline, task order, test first, no check-in, Skill-fired grader: executing-plans, Eval prompt: approved two-task plan, implement inline, Condition-Based Waiting, waitFor polling function (+15 more)

### Community 8 - "Graph Refresh Script and Python Samples"
Cohesion: 0.16
Nodes (13): graphify-out/.graphify_python (graphify interpreter path), graphify --update refresh, carry_names(), dangling(), edges(), finish(), load(), lost_links() (+5 more)

### Community 9 - "task-observer SKILL"
Cohesion: 0.10
Nodes (11): Skill review procedure, Cross-check step, last-review-date.txt, Open observation set, Staged copy under skill-updates, resolve-observation.sh script, task-observer SKILL, new-observation.sh only way to create an observation (+3 more)

### Community 10 - "Orchestrator Graph Tests"
Cohesion: 0.10
Nodes (12): cfg, parseSettings(), paths, repo, skillNames(), skillPrompt(), Step, steps (+4 more)

### Community 11 - "Drift Test"
Cohesion: 0.13
Nodes (15): AGENTS.md (Working on this repo), orchestrator config section, plugin.version bump, REA (reverse-engineering of shipped builds), Skill format (SKILL.md shape), checks.skillFrontmatter, Integrating an upstream repo, checks.upstreamOwners (+7 more)

### Community 12 - "Orchestrator Graph and Types"
Cohesion: 0.14
Nodes (16): allChecks(), Answer, buildGraph(), Deps, Observation, Plan, planned(), quote() (+8 more)

### Community 13 - "Cursor Install and Plan Hook Tests"
Cohesion: 0.10
Nodes (15): retiredHookScripts, Windows native symlinks (MSYS=winsymlinks:nativestrict), Unified plugin design spec, Contract injected by session-start hook, Planning hooks (session start, post-edit, stop gate), MSYS, install-cursor.sh script, test-cursor-hooks.sh script (+7 more)

### Community 14 - "Settings (environment variables)"
Cohesion: 0.14
Nodes (19): task-observer observation file format, PWF_ environment settings, Settings (environment variables), PLAN_ID, PWF_GATE_CAP / completion gate, PWF_INJECT / PWF_INJECT_BYTES, PWF_OBSERVE_CLONE, PWF_OBSERVE_REMOTE (+11 more)

### Community 15 - "JSON Escaping and Reasoning Contract"
Cohesion: 0.13
Nodes (11): escape_for_json(), json.sh script, planning-env.sh script, session-start.sh script, stop.sh script, emit_json(), superpowers-session-start.sh script, apply_decision_rules() (+3 more)

### Community 16 - "orchestrator/package.json"
Cohesion: 0.11
Nodes (18): devDependencies, @types/node, typescript, vitest, name, private, scripts, check (+10 more)

### Community 17 - "claude-mem integration (thedotmack/claude-mem)"
Cohesion: 0.16
Nodes (13): claude-mem integration (thedotmack/claude-mem), CLAUDE_MEM_WORK_STATE_ENABLED=false, Coming from Caveman, JuliusBrussee/caveman (Apache-2.0), nextlevelbuilder/ui-ux-pro-max-skill (MIT), OthmanAdi/planning-with-files, PLANNING_DISABLED, rebelytics/one-skill-to-rule-them-all (CC BY 4.0) (+5 more)

### Community 18 - "tools.ts"
Cohesion: 0.20
Nodes (11): settings, bound(), changes(), inside(), makeTools(), observationFile(), real(), shell() (+3 more)

### Community 19 - "subagent-driven-development skill"
Cohesion: 0.19
Nodes (14): code-reviewer prompt, Declined to judge list, Requesting Code Review Skill, Implementer Prompt Template, Implementer status DONE/CONCERNS/BLOCKED/NEEDS_CONTEXT, projects:test-driven-development skill, Scoped Re-Review Prompt Template, SDD Dispatch and Review Rules (+6 more)

### Community 20 - "Test Lib"
Cohesion: 0.15
Nodes (12): lib.bash script, fail(), get(), GIT_AUTHOR_EMAIL, GIT_AUTHOR_NAME, GIT_COMMITTER_EMAIL, GIT_COMMITTER_NAME, has() (+4 more)

### Community 21 - "Workflow Contract Table"
Cohesion: 0.14
Nodes (15): paths config (specs, plans, design systems, planning, sdd), brainstorming skill-fired grader, eval case: brainstorming-before-building (Vague dashboard request), Default workflow stages table, Output: Root cause, failing test, then fix, Output: docs/specs/YYYY-MM-DD-topic-design.md, Output: Observation log files, Output: docs/plans/YYYY-MM-DD-feature-name.md (+7 more)

### Community 22 - "Config Sync Script"
Cohesion: 0.20
Nodes (10): as_json(), get(), hooks_json(), lines(), load(), main(), paths(), readme() (+2 more)

### Community 23 - "planning-with-files skill"
Cohesion: 0.17
Nodes (7): planning-with-files skill, progress template, Task Plan Template, Autonomous Task Plan Template, Mode file and gate authority, Skipped (ponytail) section, ponytail skill

### Community 24 - "Orchestrator CLI"
Cohesion: 0.13
Nodes (10): config, db, graph, ignore, Pending, reply(), rl, root (+2 more)

### Community 25 - "Orchestrator Workers and Tools"
Cohesion: 0.24
Nodes (13): Ask, Brainstorm, claudeCode(), claudeCodeArgs(), claudeCodeEnv(), facts(), langchain(), modelDeps() (+5 more)

### Community 27 - "design_system.py"
Cohesion: 0.18
Nodes (4): _query_wants_dark(), _resolve_color_mode(), _style_is_dark_primary(), _write_persisted_file()

### Community 28 - "Design System Text Output"
Cohesion: 0.16
Nodes (8): format_ascii_box(), add_wrapped(), wrap_text(), format_markdown(), generate_design_system(), hex_to_ansi(), _mode_support_labels(), section_header()

### Community 29 - "Evals Runner and CI"
Cohesion: 0.24
Nodes (11): evals workflow (.github/workflows/evals.yml), claude plugin eval gate run (--ablation none --runs 3 --threshold 0.8), Skill evals (evals/, claude plugin eval), config/config.json, Eval tags gate and known-gap, Grader: smallest change behaviour, Grader: ponytail skill fired, eval case: ponytail-smallest-change (Add average helper to module) (+3 more)

### Community 30 - "README Install Steps"
Cohesion: 0.29
Nodes (11): config/install.md install steps, install-cursor.sh (Cursor installer), Install template placeholders ({repo}, {name}, {folder}), README.md (Projects plugin), graphify integration (Graphify-Labs/graphify), .graphifyignore, Install steps (Claude Code, Codex, Cursor), Layout table (+3 more)

### Community 31 - "Skill Overrides"
Cohesion: 0.15
Nodes (13): skillOverrides, anthropic-skills:built-in-browser, anthropic-skills:chrome-browser, anthropic-skills:computer-use, anthropic-skills:deep-research, anthropic-skills:docs, anthropic-skills:docx, anthropic-skills:google-workspace (+5 more)

### Community 32 - "ponytail-audit skill and eval"
Cohesion: 0.28
Nodes (6): Grader: numbered findings, legacy_total deletable, Verdict line, Grader: ponytail-audit skill fired, eval case: ponytail-audit-report (Inherited app.py/main.py, what to delete), legacy_total(): unused copy of total(), ponytail-audit skill, ponytail-review skill

### Community 33 - "ponytail-debt skill and eval"
Cohesion: 0.32
Nodes (8): Grader: three shortcuts listed, only retry.py tagged no-trigger, Grader: ponytail-debt skill fired, eval case: ponytail-debt-ledger (Three shortcut markers before ship), retry.py shortcut with no upgrade trigger, shortcut: comment as a decision, not a finding, Ponytail Debt Skill, Check: <N> markers, <M> with no trigger., no-trigger tag

### Community 34 - "Python Sample Projects"
Cohesion: 0.22
Nodes (4): median(), MedianTest, TitleCaseTest, title_case()

### Community 35 - "Test Suite and Pre-push Gate"
Cohesion: 0.18
Nodes (9): tests workflow, CI test suite (tests/*.sh via tests.yml), core.hooksPath .githooks pre-push, Runtime requirements (bash, git, Python 3.8+, Node 22.18+), Central config design spec, Config drift remediation spec, Strict zod schema for orchestrator config, engines (+1 more)

### Community 36 - "Orchestrator TypeScript Config"
Cohesion: 0.17
Nodes (11): compilerOptions, allowImportingTsExtensions, erasableSyntaxOnly, module, noEmit, skipLibCheck, strict, target (+3 more)

### Community 37 - "writing-plans skill"
Cohesion: 0.26
Nodes (9): writing-plans skill, File structure map, Global Constraints section, Plan document header, Review Focus section, Scope check, Self-review check against spec, Task structure with Files, Interfaces, TDD steps (+1 more)

### Community 38 - "Palette Contrast and Dark Mode"
Cohesion: 0.18
Nodes (6): _button_outline_text_color(), _contrast_ratio(), _derive_dark_palette(), _palette_is_dark(), _relative_luminance(), _select_palette_for_mode()

### Community 39 - "Single Copy and Code Graph Rules"
Cohesion: 0.20
Nodes (5): checks.budgets, Projects workflow plugin, graphify-out GRAPH_REPORT and graph.json, graphify affected command, test-single-copy.sh script

### Community 40 - "Orchestrator Baseline"
Cohesion: 0.22
Nodes (10): Orchestrator baseline README, Orchestrator baseline measurement (cost and correctness on three fixed samples), Steps start claude with disableAllHooks, Hidden check (check.py cases the model never saw), bugfix-py sample project README (stats), bugfix-py request: fix stats.py bug, feature-js sample project README (greet), feature-js request: add --version flag to cli.js (+2 more)

### Community 41 - "JS Sample Tests"
Cohesion: 0.20
Nodes (5): assert, cli, { execFileSync }, path, { test }

### Community 42 - "init-session.sh"
Cohesion: 0.38
Nodes (9): apply_v3_mode(), copy_template(), create_files_in(), inherit_root_mode(), print_v3_mode_status(), init-session.sh script, short_uuid(), slugify() (+1 more)

### Community 43 - "Enabled Plugins"
Cohesion: 0.22
Nodes (9): enabledPlugins, adobe-for-creativity@synced, claude-tag-data-viz@synced, claude-tag-troubleshoot@synced, cowork-plugin-management@knowledge-work-plugins, enterprise-search@synced, operations@synced, pdf-viewer@knowledge-work-plugins (+1 more)

### Community 44 - "LangGraph Orchestrator Spec"
Cohesion: 0.22
Nodes (9): LangGraph orchestrator design spec, SqliteSaver checkpointer, Workflow contract as a graph, Verification is code (verify command per task), brainstorming behaviour grader, debugging root-cause behaviour grader, Grader: systematic-debugging skill fired, eval case: debugging-root-cause (KeyError CI failure, asked for try/except quick fix) (+1 more)

### Community 45 - "Standalone Orchestrator"
Cohesion: 0.25
Nodes (7): claude-code:<model> provider, Standalone orchestrator (LangGraph.js), --auto unattended mode (orchestrator.autoAnswer), Orchestrator baseline (orchestrator/baseline/run.sh), orchestrator.claudeCodeEnv, --model ollama:<name> provider, test-orchestrator.sh script

### Community 46 - "using-git-worktrees skill"
Cohesion: 0.22
Nodes (5): finishing-a-development-branch skill, Typed discard confirmation, Integration menu (merge, PR, keep), Provenance-based worktree cleanup, using-git-worktrees skill

### Community 47 - "Repo Map Build and Publish"
Cohesion: 0.32
Nodes (6): repo map workflow, When you change X, also update Y table, repo-map.yml GitHub Pages deploy, Repo map build and publish pipeline, hook(), test-repo-map.sh script

### Community 48 - "Plugin Marketplace"
Cohesion: 0.25
Nodes (7): description, name, owner, name, url, plugins, $schema

### Community 49 - "executing-plans skill"
Cohesion: 0.32
Nodes (5): executing-plans example workflow, executing-plans skill, references/example-workflow.md, scripts/task-done (runs tests, appends completion line), scripts/task-start (brief path and BASE)

### Community 50 - "Signals catalogue"
Cohesion: 0.25
Nodes (5): Observation file format, Restatement check, Sibling check (siblings_checked), Signals catalogue, Generalisability test

### Community 52 - "Design System Persistence"
Cohesion: 0.32
Nodes (4): format_master_md(), format_page_override_md(), persist_design_system(), safe_slug()

### Community 53 - "Project Settings"
Cohesion: 0.29
Nodes (6): deniedMcpServers, env, PWF_OBSERVE_REMOTE, permissions, allow, $schema

### Community 54 - "Plans Flagged Task Eval"
Cohesion: 0.33
Nodes (6): Grader: asks about the flagged check by name before removing it, Grader: writing-plans skill fired, eval case: plans-flagged-task-asks (Plan three findings, start all of it; one needs OK), Flagged task: remove the out-of-date docs site test (needs owner OK), Execution handoff: subagent-driven or inline, Git-ignored plan in a discarded workspace

### Community 55 - "dependencies"
Cohesion: 0.29
Nodes (7): dependencies, langchain, @langchain/core, @langchain/langgraph, @langchain/langgraph-checkpoint-sqlite, @langchain/ollama, zod

### Community 57 - "using-superpowers SKILL"
Cohesion: 0.33
Nodes (6): Claude Code tool notes, Nested orchestrator subagent for SDD, Codex tool notes, Codex spawn_agent and wait_agent usage, using-superpowers SKILL, Invoke matching skills before any action

### Community 58 - "Sample Project Package"
Cohesion: 0.33
Nodes (5): name, private, scripts, test, version

### Community 59 - "Observer Test"
Cohesion: 0.53
Nodes (5): due(), mklog(), PWF_OBSERVE_ROOT, test-observer.sh script, stopin()

### Community 60 - "Known Marketplaces"
Cohesion: 0.40
Nodes (5): extraKnownMarketplaces, projects, source, repo, source

### Community 61 - "observe.sh"
Cohesion: 0.70
Nodes (4): observe.sh script, skill(), status(), stop()

### Community 63 - "Plan Listing Script"
Cohesion: 0.80
Nodes (4): list_plans(), root_error(), list-plans.sh script, verify_root()

### Community 65 - "Observe Sync Test"
Cohesion: 0.40
Nodes (4): PWF_OBSERVE_CLONE, PWF_OBSERVE_REMOTE, PWF_OBSERVE_ROOT, test-observe-sync.sh script

### Community 66 - "UI/UX Search Test"
Cohesion: 0.60
Nodes (4): ds(), PYTHONDONTWRITEBYTECODE, refused(), test-ui-ux.sh script

### Community 67 - "Project Hooks"
Cohesion: 0.50
Nodes (4): Stop hook republish reminder (.claude/settings.json), hooks, SessionStart, Stop

### Community 68 - "Caveman integration design spec"
Cohesion: 0.50
Nodes (3): Caveman integration design spec, Orchestrator terse cost experiment, REA analysis of caveman hooks

### Community 69 - "Observe Sync Script"
Cohesion: 0.83
Nodes (3): branch(), observe-sync.sh script, warn()

### Community 72 - "Ponytail Review Verdict Eval"
Cohesion: 0.67
Nodes (3): Grader: over-engineered verdict behaviour, Grader: ponytail-review skill fired, eval case: ponytail-review-verdict (Over-engineered AdderFactory)

### Community 73 - "TDD Test First Eval"
Cohesion: 0.67
Nodes (3): Grader: test shown first or skip admitted, Grader: test-driven-development skill fired, eval case: tdd-test-first (Implement slugify (known-gap))

### Community 74 - "analytics findings template"
Cohesion: 0.67
Nodes (3): analytics findings template, analytics task plan template, findings template

## Ambiguous Edges - Review These
- `Three memories, one job each` → `Orchestrator checkpoint (.planning/orchestrator.sqlite)`  [AMBIGUOUS]
  README.md · relation: conceptually_related_to
- `CI test suite (tests/*.sh via tests.yml)` → `--auto unattended mode (orchestrator.autoAnswer)`  [AMBIGUOUS]
  AGENTS.md · relation: conceptually_related_to

## Knowledge Gaps
- **106 isolated node(s):** `MSYS`, `@langchain/core`, `@langchain/ollama`, `@types/node`, `typescript` (+101 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 414 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **32 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `Standalone orchestrator (LangGraph.js)` connect `Standalone Orchestrator` to `Test Suite and Pre-push Gate`, `Caveman integration design spec`, `Single Copy and Code Graph Rules`, `Drift Test`, `Settings (environment variables)`, `claude-mem integration (thedotmack/claude-mem)`, `Workflow Contract Table`, `Orchestrator CLI`, `Evals Runner and CI`, `README Install Steps`?**
  _High betweenness centrality (0.170) - this node is a cross-community bridge._
- **Are the 2 inferred relationships involving `Skills catalog` (e.g. with `Skill format (SKILL.md shape)` and `skill: using-superpowers`) actually correct?**
  _`Skills catalog` has 2 INFERRED edges - model-reasoned connections that need verification._
- **What connects `MSYS`, `@langchain/core`, `@langchain/ollama` to the rest of the system?**
  _106 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `core.py` be split into smaller, more focused modules?**
  _Cohesion score 0.05285592497868713 - nodes in this community are weakly interconnected._
- **Why does `paths config (specs, plans, design systems, planning, sdd)` connect `Workflow Contract Table` to `design_system.py`, `claude-mem integration (thedotmack/claude-mem)`, `Drift Test`, `README Skills and Layout`?**
  _High betweenness centrality (0.135) - this node is a cross-community bridge._

### Low-confidence Hints
_AMBIGUOUS edges — the extractor was unsure. Verify before acting on these._

- **What is the exact relationship between `Three memories, one job each` and `Orchestrator checkpoint (.planning/orchestrator.sqlite)`?**
  _Edge tagged AMBIGUOUS (relation: conceptually_related_to) - confidence is low._
- **What is the exact relationship between `CI test suite (tests/*.sh via tests.yml)` and `--auto unattended mode (orchestrator.autoAnswer)`?**
  _Edge tagged AMBIGUOUS (relation: conceptually_related_to) - confidence is low._