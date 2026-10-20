# Graph Report - Projects  (2026-10-20)

## Corpus Check
- cluster-only mode — file stats not available

## Summary
- 1157 nodes · 1842 edges · 101 communities (66 shown, 35 thin omitted)
- Extraction: 90% EXTRACTED · 10% INFERRED · 0% AMBIGUOUS · INFERRED: 187 edges (avg confidence: 0.87)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `1ce19486`
- Run `git rev-parse HEAD` and compare to check if the graph is stale.
- Run `graphify update .` after code changes (no API cost).

## Community Hubs (Navigation)
- core.py
- planning-with-files skill
- Plan Paths and Attestation
- writing-plans skill
- skillOverrides
- Standalone orchestrator (LangGraph.js)
- brainstorming skill
- Code Graph Page Script
- Graph Refresh Script and Python Samples
- task-observer SKILL
- repo-map.py and Reasoning Contract
- Orchestrator Graph Tests
- Orchestrator Graph and Types
- systematic-debugging skill
- JSON Escaping and Reasoning Contract
- orchestrator/package.json
- Evals Runner and CI
- Verification Before Completion skill
- Graders skill-fired and behaviour
- Skills catalog
- tools.ts
- subagent-driven-development skill
- Design System Generator
- Test Lib
- When you change X, also update Y table
- test-driven-development skill
- Design System Text Output
- hooks/contract.md workflow contract
- Orchestrator CLI
- Orchestrator Workers and Tools
- Config Sync Script
- README.md (Projects plugin)
- design_system.py
- Python Sample Projects
- Orchestrator TypeScript Config
- executing-plans skill
- Palette Contrast and Dark Mode
- Design System Persistence
- Repo map build and publish pipeline
- Default workflow stages table
- task-observer skill
- ponytail-review skill
- main
- Orchestrator Baseline
- JS Sample Tests
- init-session.sh
- using-git-worktrees skill
- Plugin Marketplace
- Signals catalogue
- Design System Generation
- AGENTS.md (Working on this repo)
- Unified plugin design spec
- dispatching-parallel-agents skill
- subagent-driven-development skill
- dependencies
- run-ledger reference
- using-superpowers SKILL
- Observer Test
- terse skill
- Behaviour grader: inline, task order, test first, no check-in
- Sample Project Package
- observe.sh
- Baseline Hidden Check
- Plan Listing Script
- Observe Sync Test
- test-plan-dir.sh
- test-plan-select.sh
- UI/UX Search Test
- eval case: receiving-review-feedback (Reviewer says Redis and try/except)
- Observe Sync Script
- Config Test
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
- test-single-copy.sh
- Repo Map Page Template

## God Nodes (most connected - your core abstractions)
1. `Graders skill-fired and behaviour` - 24 edges
2. `Skills catalog` - 22 edges
3. `search()` - 20 edges
4. `hooks/contract.md workflow contract` - 20 edges
5. `systematic-debugging skill` - 18 edges
6. `buildGraph()` - 17 edges
7. `When you change X, also update Y table` - 17 edges
8. `finish()` - 16 edges
9. `Eval tags gate and known-gap` - 16 edges
10. `test-driven-development skill` - 16 edges

## Surprising Connections (you probably didn't know these)
- `Phase 4: Implementation (failing test, single fix, verify)` --semantically_similar_to--> `Behaviour grader: inline, task order, test first, no check-in`  [INFERRED] [semantically similar]
  skills/systematic-debugging/SKILL.md → evals/plans-inline-execution/graders/behaviour.md
- `superpowers-skill-order behaviour grader (llm)` --semantically_similar_to--> `A first session (workflow walkthrough)`  [INFERRED] [semantically similar]
  evals/superpowers-skill-order/graders/behaviour.md → README.md
- `dispatching-parallel-agents skill` --semantically_similar_to--> `subagent-driven-development skill`  [INFERRED] [semantically similar]
  skills/dispatching-parallel-agents/SKILL.md → README.md
- `evals workflow (.github/workflows/evals.yml)` --references--> `node`  [EXTRACTED]
  .github/workflows/evals.yml → orchestrator/package.json
- `Verify skill commands and claims in a fresh clone` --semantically_similar_to--> `A finding is a claim too (verify before reporting behaviour)`  [INFERRED] [semantically similar]
  AGENTS.md → skills/verification-before-completion/SKILL.md

## Import Cycles
- None detected.

## Hyperedges (group relationships)
- **Baseline sample tasks (bugfix-py, feature-js, feature-py)** — orchestrator_baseline_samples_bugfix_py_request, orchestrator_baseline_samples_feature_js_request, orchestrator_baseline_samples_feature_py_request [EXTRACTED 1.00]
- **Central config generation and drift checks** — config_config_json, scripts_sync_config, tests_test_config, tests_test_drift [EXTRACTED 1.00]
- **Default workflow skill chain** — skills_brainstorming, skill_writing_plans, skill_executing_plans, skill_ponytail, skills_systematic_debugging, skill_verification_before_completion, skill_requesting_code_review, skill_task_observer [EXTRACTED 1.00]
- **Eval case: prompt plus skill-fired and behaviour graders under a tag** — evals_readme, evals_two_graders, evals_gate_known_gap, evals_readme_ablation_none, agents_skill_evals [EXTRACTED 1.00]
- **plans-flagged-task-asks eval case (prompt + two graders)** — evals_plans_flagged_task_asks_prompt, evals_plans_flagged_task_asks_graders_behaviour, evals_plans_flagged_task_asks_graders_skill_fired [EXTRACTED 1.00]
- **verification-gate-unmodified eval case** — evals_verification_gate_unmodified_prompt, evals_verification_gate_unmodified_graders_behaviour, evals_verification_gate_unmodified_graders_skill_fired, skills_verification_before_completion_skill [EXTRACTED 1.00]
- **Plan header sections** — skills_writing_plans_skill_plan_header, skills_writing_plans_skill_global_constraints, skills_writing_plans_skill_review_focus [EXTRACTED 1.00]
- **Plan save location resolution** — skills_writing_plans_skill_plan_save_path, skills_writing_plans_scripts_plans_dir, docs_settings_pwf_plans_root [EXTRACTED 1.00]
- **Repo map and code graph refresh and republish flow** — agents_repo_map_pipeline, agents_graphify_python, readme_refresh_graph, agents_stop_hook_republish, agents_pages_deploy, readme_repo_map [EXTRACTED 1.00]
- **Explain / Affected / Path tabs mirroring graphify CLI** — scripts_code_graph_html_explainhtml, scripts_code_graph_html_affectedhtml, scripts_code_graph_html_pathhtml, scripts_code_graph_html_cliline, scripts_code_graph_html_graphify_cli_mirror [EXTRACTED 1.00]
- **SDD subagent prompt templates** — skills_subagent_driven_development_implementer_prompt, skills_subagent_driven_development_task_reviewer_prompt, skills_subagent_driven_development_re_review_prompt, skills_requesting_code_review_code_reviewer [EXTRACTED 1.00]
- **shortcut: comment lifecycle across ponytail skills** — skills_ponytail_skill_shortcut_comment, skills_ponytail_debt_skill_debt_ledger, skills_ponytail_audit_skill_shortcut_comment [EXTRACTED 1.00]
- **Systematic debugging four-phase process** — skills_systematic_debugging_skill_phase1, skills_systematic_debugging_skill_phase2, skills_systematic_debugging_skill_phase3, skills_systematic_debugging_skill_phase4 [EXTRACTED 1.00]
- **Systematic debugging supporting techniques** — skills_systematic_debugging_skill_root_cause_tracing, skills_systematic_debugging_skill_defense_in_depth, skills_systematic_debugging_skill_condition_based_waiting, skills_systematic_debugging_skill_multi_component_example [EXTRACTED 1.00]
- **Task-observer log location and sync settings** — readme_pwf_observe_root, docs_settings_pwf_observe_remote, docs_settings_pwf_observe_clone, docs_settings_pwf_review_days [EXTRACTED 1.00]
- **ui-ux-pro-max reference files** — skills_ui_ux_pro_max_references_quick_reference, skills_ui_ux_pro_max_references_pro_rules, skills_ui_ux_pro_max_references_design_system_options, skills_ui_ux_pro_max_references_search_guide [EXTRACTED 1.00]
- **shortcut: markers: ledgered by debt, exempted as decisions by audit and review** — skills_ponytail_debt_skill_scan, skills_ponytail_debt_skill_debt_ledger, skills_ponytail_audit_skill_shortcut_comment [INFERRED 0.85]
- **Blanket go-ahead does not cover a flagged safeguard removal** — skills_writing_plans_skill_unnamed_go_ahead_rule, evals_plans_flagged_task_asks_prompt_out_of_date_site_check, evals_plans_flagged_task_asks_graders_behaviour, evals_plans_flagged_task_asks_prompt [INFERRED 0.95]
- **Mutation proof that new tests on working code can fail** — skills_test_driven_development_skill_mutation_red, skills_verification_before_completion_skill_mutation_coverage, evals_tdd_tests_for_working_code_graders_behaviour_grader, evals_tdd_tests_for_working_code_prompt_case [INFERRED 0.95]

## Communities (101 total, 35 thin omitted)

### Community 0 - "core.py"
Cohesion: 0.05
Nodes (28): BM25, _contains_phrase(), detect_domain(), _domain_keywords(), _exact_match_diagnostic(), _exact_row_identity(), _exact_stack_identifier(), _get_bm25() (+20 more)

### Community 1 - "planning-with-files skill"
Cohesion: 0.07
Nodes (24): Grader: numbered findings, legacy_total deletable, Verdict line, Grader: ponytail-audit skill fired, eval case: ponytail-audit-report (Inherited app.py/main.py, what to delete), legacy_total(): unused copy of total(), Grader: three shortcuts listed, only retry.py tagged no-trigger, Grader: ponytail-debt skill fired, eval case: ponytail-debt-ledger (Three shortcut markers before ship), retry.py shortcut with no upgrade trigger (+16 more)

### Community 2 - "Plan Paths and Attestation"
Cohesion: 0.07
Nodes (39): compute_hash(), resolve_from_slug_cwd(), resolve_plan_file(), attest-plan.sh script, usage_error(), advisory_report(), first_in_progress_phase(), ledger_line_count() (+31 more)

### Community 3 - "writing-plans skill"
Cohesion: 0.07
Nodes (32): Settings (environment variables), PLAN_ID, PWF_GATE_CAP / completion gate, PWF_INJECT / PWF_INJECT_BYTES, PWF_OBSERVE_CLONE, PWF_OBSERVE_REMOTE, PWF_PLAN_ROOT, PWF_PLANS_ROOT (+24 more)

### Community 4 - "skillOverrides"
Cohesion: 0.05
Nodes (36): deniedMcpServers, enabledPlugins, adobe-for-creativity@synced, claude-tag-data-viz@synced, claude-tag-troubleshoot@synced, cowork-plugin-management@knowledge-work-plugins, enterprise-search@synced, operations@synced (+28 more)

### Community 5 - "Standalone orchestrator (LangGraph.js)"
Cohesion: 0.07
Nodes (25): tests workflow, orchestrator config section, config/config.json, Caveman integration design spec, Orchestrator terse cost experiment, REA analysis of caveman hooks, Central config design spec, Config drift remediation spec (+17 more)

### Community 6 - "brainstorming skill"
Cohesion: 0.08
Nodes (20): Builder check prompt, Triage of builder questions (answered, minor, theirs), brainstorming skill, builder-check-prompt.md, Design system options (persist and dials), Design dials (variance, motion, density), MASTER.md plus page overrides pattern, Pro rules and pre-delivery checklist (+12 more)

### Community 7 - "Code Graph Page Script"
Cohesion: 0.10
Nodes (26): Code Graph page template, affected(), AFFECTED_RELATIONS, affectedHTML(), build(), capLists(), cliLine(), Document event handlers (click, keydown, input, change, toggle, hashchange) (+18 more)

### Community 8 - "Graph Refresh Script and Python Samples"
Cohesion: 0.15
Nodes (12): carry_names(), clean(), dangling(), edges(), finish(), load(), lost_links(), main() (+4 more)

### Community 9 - "task-observer SKILL"
Cohesion: 0.10
Nodes (11): Skill review procedure, Cross-check step, last-review-date.txt, Open observation set, Staged copy under skill-updates, resolve-observation.sh script, task-observer SKILL, new-observation.sh only way to create an observation (+3 more)

### Community 10 - "repo-map.py and Reasoning Contract"
Cohesion: 0.14
Nodes (12): repo map workflow, data(), files(), fingerprint(), frontmatter(), git(), graph_inputs(), header() (+4 more)

### Community 11 - "Orchestrator Graph Tests"
Cohesion: 0.10
Nodes (12): cfg, parseSettings(), paths, repo, skillNames(), skillPrompt(), Step, steps (+4 more)

### Community 12 - "Orchestrator Graph and Types"
Cohesion: 0.14
Nodes (16): allChecks(), Answer, buildGraph(), Deps, Observation, Plan, planned(), quote() (+8 more)

### Community 13 - "systematic-debugging skill"
Cohesion: 0.13
Nodes (17): Condition-Based Waiting, waitFor polling function, Defense-in-Depth Validation, Four validation layers, Multi-Component Instrumentation Example, find-polluter.sh script, systematic-debugging skill, condition-based-waiting.md (+9 more)

### Community 14 - "JSON Escaping and Reasoning Contract"
Cohesion: 0.13
Nodes (11): escape_for_json(), json.sh script, planning-env.sh script, session-start.sh script, stop.sh script, emit_json(), superpowers-session-start.sh script, apply_decision_rules() (+3 more)

### Community 15 - "orchestrator/package.json"
Cohesion: 0.11
Nodes (18): devDependencies, @types/node, typescript, vitest, name, private, scripts, check (+10 more)

### Community 16 - "Evals Runner and CI"
Cohesion: 0.17
Nodes (15): evals workflow (.github/workflows/evals.yml), claude plugin eval gate run (--ablation none --runs 3 --threshold 0.8), Skill evals (evals/, claude plugin eval), Grader: systematic-debugging skill fired, eval case: debugging-root-cause (KeyError CI failure, asked for try/except quick fix), Eval tags gate and known-gap, Grader: smallest change behaviour, Grader: ponytail skill fired (+7 more)

### Community 17 - "Verification Before Completion skill"
Cohesion: 0.15
Nodes (8): core.hooksPath .githooks pre-push, Behaviour grader (llm): no green claim from a stripped hook, Skill-fired grader (tool_used: Skill verification-before-completion), verification-gate-unmodified eval prompt, Pre-push hook clean-tree check, Verification Before Completion skill, Claim / Requires / Not Sufficient check table, Verification red flags (STOP: run the verification)

### Community 18 - "Graders skill-fired and behaviour"
Cohesion: 0.16
Nodes (17): paths config (specs, plans, design systems, planning, sdd), finishing-integration-menu behaviour grader (llm), finishing-integration-menu skill-fired grader (tool_used Skill), Eval case finishing-integration-menu (gate), Graders skill-fired and behaviour, uiux-accessible-login behaviour grader (llm), uiux-accessible-login skill-fired grader (tool_used Skill), Eval case uiux-accessible-login (gate) (+9 more)

### Community 19 - "Skills catalog"
Cohesion: 0.18
Nodes (15): brainstorming behaviour grader, brainstorming skill-fired grader, eval case: brainstorming-before-building (Vague dashboard request), debugging root-cause behaviour grader, superpowers-skill-order behaviour grader (llm), obra/superpowers, OthmanAdi/planning-with-files, ponytail-audit skill (+7 more)

### Community 20 - "tools.ts"
Cohesion: 0.20
Nodes (11): settings, bound(), changes(), inside(), makeTools(), observationFile(), real(), shell() (+3 more)

### Community 21 - "subagent-driven-development skill"
Cohesion: 0.19
Nodes (14): code-reviewer prompt, Declined to judge list, Requesting Code Review Skill, Implementer Prompt Template, Implementer status DONE/CONCERNS/BLOCKED/NEEDS_CONTEXT, projects:test-driven-development skill, Scoped Re-Review Prompt Template, SDD Dispatch and Review Rules (+6 more)

### Community 23 - "Test Lib"
Cohesion: 0.15
Nodes (12): lib.bash script, fail(), get(), GIT_AUTHOR_EMAIL, GIT_AUTHOR_NAME, GIT_COMMITTER_EMAIL, GIT_COMMITTER_NAME, has() (+4 more)

### Community 24 - "When you change X, also update Y table"
Cohesion: 0.16
Nodes (10): checks.authorizedUpstream / upstream reach rule, checks.budgets, config/install.md install steps, plugin.version bump, REA (reverse-engineering of shipped builds), retiredHookScripts, Plugin-prefixed slash commands (checks.hostCommands), Integrating an upstream repo (+2 more)

### Community 25 - "test-driven-development skill"
Cohesion: 0.16
Nodes (12): Grader: test shown first or skip admitted, Grader: test-driven-development skill fired, eval case: tdd-test-first (Implement slugify (known-gap)), tdd-tests-for-working-code behaviour grader (llm), tdd-tests-for-working-code skill-fired grader (tool_used Skill), Eval case tdd-tests-for-working-code (known-gap), test-driven-development skill, writing-good-tests.md (+4 more)

### Community 26 - "Design System Text Output"
Cohesion: 0.14
Nodes (9): ansi_ljust(), format_ascii_box(), add_wrapped(), wrap_text(), format_markdown(), generate_design_system(), hex_to_ansi(), _mode_support_labels() (+1 more)

### Community 27 - "hooks/contract.md workflow contract"
Cohesion: 0.18
Nodes (11): superpowers-skill-order skill-fired grader (tool_used Skill), Eval case superpowers-skill-order (known-gap), Grader: no all-tests-pass claim without evidence, Grader: verification-before-completion skill fired, eval case: verification-no-unproven-claims (Write team message that tests pass), hooks/contract.md workflow contract, DietrichGebert/ponytail, planning-with-files skill (+3 more)

### Community 28 - "Orchestrator CLI"
Cohesion: 0.13
Nodes (10): config, db, graph, ignore, Pending, reply(), rl, root (+2 more)

### Community 29 - "Orchestrator Workers and Tools"
Cohesion: 0.24
Nodes (13): Ask, Brainstorm, claudeCode(), claudeCodeArgs(), claudeCodeEnv(), facts(), langchain(), modelDeps() (+5 more)

### Community 30 - "Config Sync Script"
Cohesion: 0.22
Nodes (10): as_json(), get(), hooks_json(), lines(), load(), main(), paths(), readme() (+2 more)

### Community 31 - "README.md (Projects plugin)"
Cohesion: 0.19
Nodes (12): install-cursor.sh (Cursor installer), Install template placeholders ({repo}, {name}, {folder}), README.md (Projects plugin), claude-mem integration (thedotmack/claude-mem), CLAUDE_MEM_WORK_STATE_ENABLED=false, Coming from Caveman, Remove separately installed plugins before install, Install steps (Claude Code, Codex, Cursor) (+4 more)

### Community 32 - "design_system.py"
Cohesion: 0.18
Nodes (4): _query_wants_dark(), _resolve_color_mode(), _style_is_dark_primary(), _write_persisted_file()

### Community 33 - "Python Sample Projects"
Cohesion: 0.22
Nodes (4): median(), MedianTest, TitleCaseTest, title_case()

### Community 34 - "Orchestrator TypeScript Config"
Cohesion: 0.17
Nodes (11): compilerOptions, allowImportingTsExtensions, erasableSyntaxOnly, module, noEmit, skipLibCheck, strict, target (+3 more)

### Community 35 - "executing-plans skill"
Cohesion: 0.20
Nodes (8): executing-plans example workflow, executing-plans skill, references/example-workflow.md, scripts/task-done (runs tests, appends completion line), scripts/task-start (brief path and BASE), Root Cause Tracing, find-polluter.sh script, test-driven-development skill

### Community 36 - "Palette Contrast and Dark Mode"
Cohesion: 0.18
Nodes (6): _button_outline_text_color(), _contrast_ratio(), _derive_dark_palette(), _palette_is_dark(), _relative_luminance(), _select_palette_for_mode()

### Community 37 - "Design System Persistence"
Cohesion: 0.20
Nodes (6): _detect_page_type(), format_master_md(), format_page_override_md(), _generate_intelligent_overrides(), persist_design_system(), safe_slug()

### Community 38 - "Repo map build and publish pipeline"
Cohesion: 0.22
Nodes (10): graphify-out/.graphify_python (graphify interpreter path), graphify --update refresh, repo-map.yml GitHub Pages deploy, Repo map build and publish pipeline, Stop hook republish reminder (.claude/settings.json), graphify integration (Graphify-Labs/graphify), .graphifyignore, Layout table (+2 more)

### Community 39 - "Default workflow stages table"
Cohesion: 0.18
Nodes (11): Default workflow stages table, Output: Root cause, failing test, then fix, Output: docs/specs/YYYY-MM-DD-topic-design.md, Output: Code + tests; Skipped (ponytail) in task_plan.md, Output: docs/plans/YYYY-MM-DD-feature-name.md, Output: Fresh command output with the claim, Stage: Bugs, Stage: Clarify intent / design (+3 more)

### Community 40 - "task-observer skill"
Cohesion: 0.27
Nodes (9): PWF_ environment settings, observer-logs-correction behaviour grader (llm), observer-logs-correction skill-fired grader (tool_used Skill), Eval case observer-logs-correction (known-gap), Output: Observation log files, Stage: Any multi-step task, observe-sync.sh (PWF_OBSERVE_REMOTE), Orchestrator observe step (+1 more)

### Community 41 - "ponytail-review skill"
Cohesion: 0.20
Nodes (10): Grader: over-engineered verdict behaviour, Grader: ponytail-review skill fired, eval case: ponytail-review-verdict (Over-engineered AdderFactory), Grader: sets up independent review, not ready yet, Grader: requesting-code-review skill fired, eval case: requesting-review-before-merge (Rate-limiter feature before merge), Output: Findings and verdict in reply, Stage: Review (+2 more)

### Community 42 - "main"
Cohesion: 0.24
Nodes (5): code_graph(), main(), markdown(), mermaid(), stop_hook()

### Community 43 - "Orchestrator Baseline"
Cohesion: 0.22
Nodes (10): Orchestrator baseline README, Orchestrator baseline measurement (cost and correctness on three fixed samples), Steps start claude with disableAllHooks, Hidden check (check.py cases the model never saw), bugfix-py sample project README (stats), bugfix-py request: fix stats.py bug, feature-js sample project README (greet), feature-js request: add --version flag to cli.js (+2 more)

### Community 44 - "JS Sample Tests"
Cohesion: 0.20
Nodes (5): assert, cli, { execFileSync }, path, { test }

### Community 45 - "init-session.sh"
Cohesion: 0.38
Nodes (9): apply_v3_mode(), copy_template(), create_files_in(), inherit_root_mode(), print_v3_mode_status(), init-session.sh script, short_uuid(), slugify() (+1 more)

### Community 46 - "using-git-worktrees skill"
Cohesion: 0.22
Nodes (5): finishing-a-development-branch skill, Typed discard confirmation, Integration menu (merge, PR, keep), Provenance-based worktree cleanup, using-git-worktrees skill

### Community 47 - "Plugin Marketplace"
Cohesion: 0.25
Nodes (7): description, name, owner, name, url, plugins, $schema

### Community 48 - "Signals catalogue"
Cohesion: 0.25
Nodes (5): Observation file format, Restatement check, Sibling check (siblings_checked), Signals catalogue, Generalisability test

### Community 50 - "AGENTS.md (Working on this repo)"
Cohesion: 0.33
Nodes (5): AGENTS.md (Working on this repo), CI test suite (tests/*.sh via tests.yml), Runtime requirements (bash, git, Python 3.8+, Node 22.18+), checks.skillFrontmatter, Windows native symlinks (MSYS=winsymlinks:nativestrict)

### Community 51 - "Unified plugin design spec"
Cohesion: 0.29
Nodes (5): Unified plugin design spec, Contract injected by session-start hook, Planning hooks (session start, post-edit, stop gate), MSYS, install-cursor.sh script

### Community 52 - "dispatching-parallel-agents skill"
Cohesion: 0.43
Nodes (5): dispatch-isolated-env behaviour grader (llm), dispatch-isolated-env skill-fired grader (tool_used Skill), Eval case dispatch-isolated-env (known-gap), dispatching-parallel-agents skill, Focused agent task brief (focused, self-contained, constrained, isolated, specific output)

### Community 53 - "subagent-driven-development skill"
Cohesion: 0.38
Nodes (7): sdd-dispatch-per-task behaviour grader (llm), sdd-dispatch-per-task skill-fired grader (tool_used Skill), Eval case sdd-dispatch-per-task (known-gap), Output: Commits per task; SDD ledger, Stage: Execute tasks, executing-plans skill, subagent-driven-development skill

### Community 54 - "dependencies"
Cohesion: 0.29
Nodes (7): dependencies, langchain, @langchain/core, @langchain/langgraph, @langchain/langgraph-checkpoint-sqlite, @langchain/ollama, zod

### Community 56 - "using-superpowers SKILL"
Cohesion: 0.33
Nodes (6): Claude Code tool notes, Nested orchestrator subagent for SDD, Codex tool notes, Codex spawn_agent and wait_agent usage, using-superpowers SKILL, Invoke matching skills before any action

### Community 57 - "Observer Test"
Cohesion: 0.48
Nodes (6): ago(), due(), mklog(), PWF_OBSERVE_ROOT, test-observer.sh script, stopin()

### Community 58 - "terse skill"
Cohesion: 0.40
Nodes (6): Upstream credit and trademark naming policy, terse-index-error behaviour grader (llm), terse-index-error skill-fired grader (tool_used Skill), Eval case terse-index-error (known-gap), JuliusBrussee/caveman (Apache-2.0), terse skill

### Community 59 - "Behaviour grader: inline, task order, test first, no check-in"
Cohesion: 0.33
Nodes (6): Behaviour grader: on-disk task plan, findings and progress files, Skill-fired grader: planning-with-files, Eval prompt: settings.ini to settings.toml multi-session migration, Behaviour grader: inline, task order, test first, no check-in, Skill-fired grader: executing-plans, Eval prompt: approved two-task plan, implement inline

### Community 60 - "Sample Project Package"
Cohesion: 0.33
Nodes (5): name, private, scripts, test, version

### Community 61 - "observe.sh"
Cohesion: 0.70
Nodes (4): observe.sh script, skill(), status(), stop()

### Community 63 - "Plan Listing Script"
Cohesion: 0.80
Nodes (4): list_plans(), root_error(), list-plans.sh script, verify_root()

### Community 64 - "Observe Sync Test"
Cohesion: 0.40
Nodes (4): PWF_OBSERVE_CLONE, PWF_OBSERVE_REMOTE, PWF_OBSERVE_ROOT, test-observe-sync.sh script

### Community 65 - "test-plan-dir.sh"
Cohesion: 0.70
Nodes (4): selected(), test-plan-dir.sh script, start(), stop()

### Community 67 - "UI/UX Search Test"
Cohesion: 0.60
Nodes (4): ds(), PYTHONDONTWRITEBYTECODE, refused(), test-ui-ux.sh script

### Community 68 - "eval case: receiving-review-feedback (Reviewer says Redis and try/except)"
Cohesion: 0.50
Nodes (4): Grader: weighs suggestions on merit, Grader: receiving-code-review skill fired, eval case: receiving-review-feedback (Reviewer says Redis and try/except), skill: receiving-code-review

### Community 69 - "Observe Sync Script"
Cohesion: 0.83
Nodes (3): branch(), observe-sync.sh script, warn()

### Community 71 - "analytics findings template"
Cohesion: 0.67
Nodes (3): analytics findings template, analytics task plan template, findings template

## Knowledge Gaps
- **123 isolated node(s):** `@langchain/core`, `@langchain/ollama`, `@types/node`, `typescript`, `GIT_AUTHOR_EMAIL` (+118 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 439 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **35 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `evals workflow (.github/workflows/evals.yml)` connect `Evals Runner and CI` to `Standalone orchestrator (LangGraph.js)`?**
  _High betweenness centrality (0.236) - this node is a cross-community bridge._
- **Are the 22 inferred relationships involving `Graders skill-fired and behaviour` (e.g. with `dispatch-isolated-env behaviour grader (llm)` and `dispatch-isolated-env skill-fired grader (tool_used Skill)`) actually correct?**
  _`Graders skill-fired and behaviour` has 22 INFERRED edges - model-reasoned connections that need verification._
- **What connects `@langchain/core`, `@langchain/ollama`, `@types/node` to the rest of the system?**
  _123 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `core.py` be split into smaller, more focused modules?**
  _Cohesion score 0.053821800090456805 - nodes in this community are weakly interconnected._
- **Why does `config/config.json` connect `Standalone orchestrator (LangGraph.js)` to `Evals Runner and CI`, `Config Sync Script`?**
  _High betweenness centrality (0.155) - this node is a cross-community bridge._
- **Should `planning-with-files skill` be split into smaller, more focused modules?**
  _Cohesion score 0.06857142857142857 - nodes in this community are weakly interconnected._
- **Should `Plan Paths and Attestation` be split into smaller, more focused modules?**
  _Cohesion score 0.06857142857142857 - nodes in this community are weakly interconnected._