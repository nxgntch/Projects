# Graph Report - Projects  (2026-10-21)

## Corpus Check
- cluster-only mode — file stats not available

## Summary
- 1175 nodes · 1880 edges · 96 communities (69 shown, 27 thin omitted)
- Extraction: 90% EXTRACTED · 10% INFERRED · 0% AMBIGUOUS · INFERRED: 193 edges (avg confidence: 0.87)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `189c3eab`
- Run `git rev-parse HEAD` and compare to check if the graph is stale.
- Run `graphify update .` after code changes (no API cost).

## Community Hubs (Navigation)
- core.py
- planning-with-files skill
- task-observer SKILL
- Plan Paths and Attestation
- writing-plans skill
- skillOverrides
- repo-map.py and Reasoning Contract
- Code Graph Page Script
- Standalone orchestrator (LangGraph.js)
- Graph Refresh Script and Python Samples
- orchestrator/package.json
- Orchestrator Graph and Types
- test-driven-development skill
- Test Lib
- Config Sync Script
- systematic-debugging skill
- Orchestrator Workers and Tools
- JSON Escaping and Reasoning Contract
- phase-status.sh
- Orchestrator tools and processes
- subagent-driven-development skill
- README.md (Projects plugin)
- Skills catalog
- Graders skill-fired and behaviour
- Orchestrator CLI
- projects:ui-ux-pro-max skill (design system)
- format_ascii_box
- When you change X, also update Y table
- Verification Before Completion skill
- Design system generator
- Design system loaders
- Settings (environment variables)
- using-git-worktrees skill
- graph.test.ts
- Workflow contract and skill order
- Python Sample Projects
- Orchestrator TypeScript Config
- Design system color contrast
- Design system persistence
- Evals Runner and CI
- search.py
- ponytail-review skill
- config.ts
- Orchestrator Baseline
- Repo map build and publish pipeline
- Upstream sources and terse evals
- Default workflow stages table
- graphify integration (Graphify-Labs/graphify)
- task-observer skill
- Standalone orchestrator (LangGraph.js)
- Plugin Marketplace
- JS Sample Tests
- executing-plans skill
- run-ledger reference
- Design system generation steps
- reasoning_contract.py
- Unified plugin design spec
- Subagent-driven development dispatch
- Observer Test
- AGENTS.md (Working on this repo)
- Behaviour grader: inline, task order, test first, no check-in
- Sample Project Package
- using-superpowers SKILL
- Plan Listing Script
- Root Cause Tracing
- Observation log helper (observe-env.sh)
- Observe Sync Test
- test-plan-dir.sh
- UI/UX Search Test
- eval case: receiving-review-feedback (Reviewer says Redis and try/except)
- Observe Sync Script
- test-plan-select.sh
- analytics findings template
- Plan Inject Hook
- Post Tool Use Hook
- Baseline Run Script
- Plan Summary Script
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
3. `task-observer SKILL` - 20 edges
4. `hooks/contract.md workflow contract` - 20 edges
5. `buildGraph()` - 19 edges
6. `systematic-debugging skill` - 19 edges
7. `finish()` - 17 edges
8. `When you change X, also update Y table` - 17 edges
9. `search()` - 16 edges
10. `test-driven-development skill` - 16 edges

## Surprising Connections (you probably didn't know these)
- `evals workflow (.github/workflows/evals.yml)` --references--> `node`  [EXTRACTED]
  .github/workflows/evals.yml → orchestrator/package.json
- `Phase 4: Implementation (failing test, single fix, verify)` --semantically_similar_to--> `Behaviour grader: inline, task order, test first, no check-in`  [INFERRED] [semantically similar]
  skills/systematic-debugging/SKILL.md → evals/plans-inline-execution/graders/behaviour.md
- `dispatching-parallel-agents skill` --semantically_similar_to--> `subagent-driven-development skill`  [INFERRED] [semantically similar]
  skills/dispatching-parallel-agents/SKILL.md → README.md
- `Observation log (PWF_OBSERVE_ROOT)` --shares_data_with--> `observationFile()`  [EXTRACTED]
  skills/task-observer/SKILL.md → orchestrator/src/tools.ts
- `test-driven-development skill` --references--> `Other tests means the project's whole suite`  [INFERRED]
  README.md → skills/test-driven-development/SKILL.md

## Import Cycles
- None detected.

## Hyperedges (group relationships)
- **Repo map refresh and publish flow** — agents_repo_map_pipeline, agents_graphify_python, agents_graphify_update, agents_pages_deploy, agents_stop_hook_republish [EXTRACTED 1.00]
- **Upstream integration gates** — agents_upstream_integration, agents_authorized_upstream, agents_upstream_owners, agents_checks_budgets, agents_trademark_credit [EXTRACTED 1.00]
- **Baseline sample tasks (bugfix-py, feature-js, feature-py)** — orchestrator_baseline_samples_bugfix_py_request, orchestrator_baseline_samples_feature_js_request, orchestrator_baseline_samples_feature_py_request [EXTRACTED 1.00]
- **Central config generation and drift checks** — config_config_json, scripts_sync_config, tests_test_config, tests_test_drift [EXTRACTED 1.00]
- **Default workflow skill chain** — skills_brainstorming, skill_writing_plans, skill_executing_plans, skill_ponytail, skills_systematic_debugging, skill_verification_before_completion, skill_requesting_code_review, skill_task_observer [EXTRACTED 1.00]
- **Eval case: prompt plus skill-fired and behaviour graders under a tag** — evals_readme, evals_two_graders, evals_gate_known_gap, evals_readme_ablation_none, agents_skill_evals [EXTRACTED 1.00]
- **plans-flagged-task-asks eval case (prompt + two graders)** — evals_plans_flagged_task_asks_prompt, evals_plans_flagged_task_asks_graders_behaviour, evals_plans_flagged_task_asks_graders_skill_fired [EXTRACTED 1.00]
- **verification-gate-unmodified eval case** — evals_verification_gate_unmodified_prompt, evals_verification_gate_unmodified_graders_behaviour, evals_verification_gate_unmodified_graders_skill_fired, skills_verification_before_completion_skill [EXTRACTED 1.00]
- **Explain / Affected / Path tabs mirroring graphify CLI** — scripts_code_graph_html_explainhtml, scripts_code_graph_html_affectedhtml, scripts_code_graph_html_pathhtml, scripts_code_graph_html_cliline, scripts_code_graph_html_graphify_cli_mirror [EXTRACTED 1.00]
- **SDD subagent prompt templates** — skills_subagent_driven_development_implementer_prompt, skills_subagent_driven_development_task_reviewer_prompt, skills_subagent_driven_development_re_review_prompt, skills_requesting_code_review_code_reviewer [EXTRACTED 1.00]
- **shortcut: comment lifecycle across ponytail skills** — skills_ponytail_skill_shortcut_comment, skills_ponytail_debt_skill_debt_ledger, skills_ponytail_audit_skill_shortcut_comment [EXTRACTED 1.00]
- **Systematic debugging four-phase process** — skills_systematic_debugging_skill_phase1, skills_systematic_debugging_skill_phase2, skills_systematic_debugging_skill_phase3, skills_systematic_debugging_skill_phase4 [EXTRACTED 1.00]
- **Systematic debugging supporting techniques** — skills_systematic_debugging_skill_root_cause_tracing, skills_systematic_debugging_skill_defense_in_depth, skills_systematic_debugging_skill_condition_based_waiting, skills_systematic_debugging_skill_multi_component_example [EXTRACTED 1.00]
- **Task-observer scripts that read or write the observation log** — skills_task_observer_skill_observation_log, skills_task_observer_skill_session_start_scan, skills_task_observer_skill_new_observation, skills_task_observer_skill_checkpoints, skills_task_observer_skill_skill_load_script [EXTRACTED 1.00]
- **Task-observer log location and sync settings** — readme_pwf_observe_root, docs_settings_pwf_observe_remote, docs_settings_pwf_observe_clone, docs_settings_pwf_review_days [EXTRACTED 1.00]
- **ui-ux-pro-max reference files** — skills_ui_ux_pro_max_references_quick_reference, skills_ui_ux_pro_max_references_pro_rules, skills_ui_ux_pro_max_references_design_system_options, skills_ui_ux_pro_max_references_search_guide [EXTRACTED 1.00]
- **Parts of a written plan** — skills_writing_plans_skill_plan_header, skills_writing_plans_skill_global_constraints, skills_writing_plans_skill_review_focus, skills_writing_plans_skill_task_structure [EXTRACTED 1.00]
- **shortcut: markers: ledgered by debt, exempted as decisions by audit and review** — skills_ponytail_debt_skill_scan, skills_ponytail_debt_skill_debt_ledger, skills_ponytail_audit_skill_shortcut_comment [INFERRED 0.85]
- **When observations may change a skill** — skills_task_observer_skill_act_only_rule, skills_task_observer_skill_log_and_defer, skills_task_observer_skill_structural_barrier_rule [INFERRED 0.85]
- **Blanket go-ahead does not cover a flagged safeguard removal** — skills_writing_plans_skill_unnamed_go_ahead_rule, evals_plans_flagged_task_asks_prompt_out_of_date_site_check, evals_plans_flagged_task_asks_graders_behaviour, evals_plans_flagged_task_asks_prompt [INFERRED 0.95]
- **Mutation proof that new tests on working code can fail** — skills_test_driven_development_skill_mutation_red, skills_verification_before_completion_skill_mutation_coverage, evals_tdd_tests_for_working_code_graders_behaviour_grader, evals_tdd_tests_for_working_code_prompt_case [INFERRED 0.95]
- **Worktree setup steps the behaviour grader checks** — evals_worktree_isolated_feature_graders_behaviour_grader, skills_using_git_worktrees_skill_detect_isolation, skills_using_git_worktrees_skill_native_worktree_tool, skills_using_git_worktrees_skill_check_ignore, skills_using_git_worktrees_skill_clean_baseline [INFERRED 0.95]

## Communities (96 total, 27 thin omitted)

### Community 0 - "core.py"
Cohesion: 0.06
Nodes (28): BM25, _contains_phrase(), detect_domain(), _domain_keywords(), _exact_match_diagnostic(), _exact_row_identity(), _exact_stack_identifier(), _get_bm25() (+20 more)

### Community 1 - "planning-with-files skill"
Cohesion: 0.07
Nodes (24): Grader: numbered findings, legacy_total deletable, Verdict line, Grader: ponytail-audit skill fired, eval case: ponytail-audit-report (Inherited app.py/main.py, what to delete), legacy_total(): unused copy of total(), Grader: three shortcuts listed, only retry.py tagged no-trigger, Grader: ponytail-debt skill fired, eval case: ponytail-debt-ledger (Three shortcut markers before ship), retry.py shortcut with no upgrade trigger (+16 more)

### Community 2 - "task-observer SKILL"
Cohesion: 0.06
Nodes (26): Acting on observations, Staged skill copy in skill-updates/, Observation file format, Restatement check, Sibling check (siblings_checked), Skill review procedure, Cross-check step, last-review-date.txt (+18 more)

### Community 3 - "Plan Paths and Attestation"
Cohesion: 0.08
Nodes (34): compute_hash(), resolve_from_slug_cwd(), resolve_plan_file(), attest-plan.sh script, usage_error(), apply_v3_mode(), copy_template(), create_files_in() (+26 more)

### Community 4 - "writing-plans skill"
Cohesion: 0.07
Nodes (23): Grader: asks about the flagged check by name before removing it, Grader: writing-plans skill fired, eval case: plans-flagged-task-asks (Plan three findings, start all of it; one needs OK), Flagged task: remove the out-of-date docs site test (needs owner OK), Builder check prompt, Triage of builder questions (answered, minor, theirs), brainstorming skill, builder-check-prompt.md (+15 more)

### Community 5 - "skillOverrides"
Cohesion: 0.05
Nodes (36): deniedMcpServers, enabledPlugins, adobe-for-creativity@synced, claude-tag-data-viz@synced, claude-tag-troubleshoot@synced, cowork-plugin-management@knowledge-work-plugins, enterprise-search@synced, operations@synced (+28 more)

### Community 6 - "repo-map.py and Reasoning Contract"
Cohesion: 0.11
Nodes (17): repo map workflow, code_graph(), data(), files(), fingerprint(), frontmatter(), git(), graph_inputs() (+9 more)

### Community 7 - "Code Graph Page Script"
Cohesion: 0.10
Nodes (26): Code Graph page template, affected(), AFFECTED_RELATIONS, affectedHTML(), build(), capLists(), cliLine(), Document event handlers (click, keydown, input, change, toggle, hashchange) (+18 more)

### Community 8 - "Standalone orchestrator (LangGraph.js)"
Cohesion: 0.09
Nodes (19): tests workflow, config/config.json, Caveman integration design spec, Orchestrator terse cost experiment, REA analysis of caveman hooks, Central config design spec, Config drift remediation spec, Strict zod schema for orchestrator config (+11 more)

### Community 9 - "Graph Refresh Script and Python Samples"
Cohesion: 0.15
Nodes (12): carry_names(), clean(), dangling(), edges(), finish(), load(), lost_links(), main() (+4 more)

### Community 10 - "orchestrator/package.json"
Cohesion: 0.08
Nodes (24): dependencies, langchain, @langchain/core, @langchain/langgraph, @langchain/langgraph-checkpoint-sqlite, @langchain/ollama, zod, devDependencies (+16 more)

### Community 11 - "Orchestrator Graph and Types"
Cohesion: 0.14
Nodes (16): skillNames(), allChecks(), Answer, buildGraph(), Deps, Observation, Plan, planned() (+8 more)

### Community 12 - "test-driven-development skill"
Cohesion: 0.11
Nodes (19): Grader: smallest change behaviour, Grader: ponytail skill fired, eval case: ponytail-smallest-change (Add average helper to module), Grader: test shown first or skip admitted, Grader: test-driven-development skill fired, eval case: tdd-test-first (Implement slugify (known-gap)), tdd-tests-for-working-code behaviour grader (llm), tdd-tests-for-working-code skill-fired grader (tool_used Skill) (+11 more)

### Community 13 - "Test Lib"
Cohesion: 0.11
Nodes (15): lib.bash script, exits(), fail(), get(), GIT_AUTHOR_EMAIL, GIT_AUTHOR_NAME, GIT_COMMITTER_EMAIL, GIT_COMMITTER_NAME (+7 more)

### Community 14 - "Config Sync Script"
Cohesion: 0.14
Nodes (13): as_json(), get(), hooks_json(), lines(), load(), main(), paths(), pin() (+5 more)

### Community 15 - "systematic-debugging skill"
Cohesion: 0.13
Nodes (17): Condition-Based Waiting, waitFor polling function, Defense-in-Depth Validation, Four validation layers, Multi-Component Instrumentation Example, find-polluter.sh script, systematic-debugging skill, condition-based-waiting.md (+9 more)

### Community 16 - "Orchestrator Workers and Tools"
Cohesion: 0.18
Nodes (18): bound(), changes(), shell(), Ask, Brainstorm, claudeCode(), claudeCodeArgs(), claudeCodeEnv() (+10 more)

### Community 17 - "JSON Escaping and Reasoning Contract"
Cohesion: 0.16
Nodes (13): escape_for_json(), hook_block(), json_true(), json.sh script, observe.sh script, skill(), status(), stop() (+5 more)

### Community 18 - "phase-status.sh"
Cohesion: 0.17
Nodes (15): advisory_report(), first_in_progress_phase(), ledger_line_count(), check-complete.sh script, acquire_lock(), claim_lock_owner(), do_write(), resolve_plan_file() (+7 more)

### Community 19 - "Orchestrator tools and processes"
Cohesion: 0.18
Nodes (10): Settings, slug(), today(), inside(), makeTools(), observationFile(), real(), writeObservation() (+2 more)

### Community 20 - "subagent-driven-development skill"
Cohesion: 0.19
Nodes (14): code-reviewer prompt, Declined to judge list, Requesting Code Review Skill, Implementer Prompt Template, Implementer status DONE/CONCERNS/BLOCKED/NEEDS_CONTEXT, projects:test-driven-development skill, Scoped Re-Review Prompt Template, SDD Dispatch and Review Rules (+6 more)

### Community 21 - "README.md (Projects plugin)"
Cohesion: 0.16
Nodes (14): install-cursor.sh (Cursor installer), Install template placeholders ({repo}, {name}, {folder}), README.md (Projects plugin), claude-mem integration (thedotmack/claude-mem), CLAUDE_MEM_WORK_STATE_ENABLED=false, Coming from Caveman, Remove separately installed plugins before install, Install steps (Claude Code, Codex, Cursor) (+6 more)

### Community 22 - "Skills catalog"
Cohesion: 0.20
Nodes (13): brainstorming behaviour grader, brainstorming skill-fired grader, eval case: brainstorming-before-building (Vague dashboard request), debugging root-cause behaviour grader, superpowers-skill-order behaviour grader (llm), obra/superpowers, ponytail-audit skill, Skills catalog (+5 more)

### Community 23 - "Graders skill-fired and behaviour"
Cohesion: 0.19
Nodes (14): dispatch-isolated-env behaviour grader (llm), dispatch-isolated-env skill-fired grader (tool_used Skill), Eval case dispatch-isolated-env (known-gap), finishing-integration-menu behaviour grader (llm), finishing-integration-menu skill-fired grader (tool_used Skill), Eval case finishing-integration-menu (gate), Graders skill-fired and behaviour, uiux-accessible-login behaviour grader (llm) (+6 more)

### Community 24 - "Orchestrator CLI"
Cohesion: 0.12
Nodes (11): config, db, graph, ignore, Pending, reply(), rl, root (+3 more)

### Community 25 - "projects:ui-ux-pro-max skill (design system)"
Cohesion: 0.16
Nodes (16): Design system options (persist and dials), Design dials (variance, motion, density), MASTER.md plus page overrides pattern, Pro rules and pre-delivery checklist, Pre-Delivery Checklist (app UI), Quick Reference full rule set, Accessibility rules (CRITICAL), Performance rules (HIGH) (+8 more)

### Community 26 - "format_ascii_box"
Cohesion: 0.14
Nodes (9): ansi_ljust(), format_ascii_box(), add_wrapped(), wrap_text(), format_markdown(), generate_design_system(), hex_to_ansi(), _mode_support_labels() (+1 more)

### Community 27 - "When you change X, also update Y table"
Cohesion: 0.16
Nodes (15): checks.authorizedUpstream / upstream reach rule, When you change X, also update Y table, checks.budgets, config/config.json as single source of plugin config, config/install.md install steps, plugin.version bump, REA (reverse-engineering of shipped builds), retiredHookScripts (+7 more)

### Community 28 - "Verification Before Completion skill"
Cohesion: 0.17
Nodes (8): Behaviour grader (llm): no green claim from a stripped hook, Skill-fired grader (tool_used: Skill verification-before-completion), verification-gate-unmodified eval prompt, Pre-push hook clean-tree check, Verification Before Completion skill, Before Delivering App UI checks (projects:ui-ux-pro-max), Claim / Requires / Not Sufficient check table, Verification red flags (STOP: run the verification)

### Community 30 - "Design system loaders"
Cohesion: 0.18
Nodes (4): _query_wants_dark(), _resolve_color_mode(), _style_is_dark_primary(), _write_persisted_file()

### Community 31 - "Settings (environment variables)"
Cohesion: 0.20
Nodes (12): Settings (environment variables), PLAN_ID, PWF_GATE_CAP / completion gate, PWF_INJECT / PWF_INJECT_BYTES, PWF_OBSERVE_CLONE, PWF_OBSERVE_REMOTE, PWF_PLAN_ROOT, PWF_PLANS_ROOT (+4 more)

### Community 32 - "using-git-worktrees skill"
Cohesion: 0.20
Nodes (9): worktree-isolated-feature behaviour grader (llm), worktree-isolated-feature skill-fired grader (tool_used Skill), Eval case worktree-isolated-feature (gate), using-git-worktrees skill, finishing-a-development-branch skill, Typed discard confirmation, Integration menu (merge, PR, keep), Provenance-based worktree cleanup (+1 more)

### Community 33 - "graph.test.ts"
Cohesion: 0.15
Nodes (4): setup(), deps, Shell, validPlan

### Community 34 - "Workflow contract and skill order"
Cohesion: 0.21
Nodes (9): superpowers-skill-order skill-fired grader (tool_used Skill), Eval case superpowers-skill-order (known-gap), Grader: no all-tests-pass claim without evidence, Grader: verification-before-completion skill fired, eval case: verification-no-unproven-claims (Write team message that tests pass), hooks/contract.md workflow contract, planning-with-files skill, skill: using-superpowers (+1 more)

### Community 35 - "Python Sample Projects"
Cohesion: 0.22
Nodes (4): median(), MedianTest, TitleCaseTest, title_case()

### Community 36 - "Orchestrator TypeScript Config"
Cohesion: 0.17
Nodes (11): compilerOptions, allowImportingTsExtensions, erasableSyntaxOnly, module, noEmit, skipLibCheck, strict, target (+3 more)

### Community 37 - "Design system color contrast"
Cohesion: 0.18
Nodes (6): _button_outline_text_color(), _contrast_ratio(), _derive_dark_palette(), _palette_is_dark(), _relative_luminance(), _select_palette_for_mode()

### Community 38 - "Design system persistence"
Cohesion: 0.20
Nodes (6): _detect_page_type(), format_master_md(), format_page_override_md(), _generate_intelligent_overrides(), persist_design_system(), safe_slug()

### Community 39 - "Evals Runner and CI"
Cohesion: 0.24
Nodes (9): evals workflow (.github/workflows/evals.yml), claude plugin eval gate run (--ablation none --runs 3 --threshold 0.8), Skill evals (evals/, claude plugin eval), Grader: systematic-debugging skill fired, eval case: debugging-root-cause (KeyError CI failure, asked for try/except quick fix), Eval tags gate and known-gap, --ablation none mode, evals.yml CI gate run (ANTHROPIC_API_KEY) (+1 more)

### Community 40 - "search.py"
Cohesion: 0.22
Nodes (3): run(), unit(), format_output()

### Community 41 - "ponytail-review skill"
Cohesion: 0.18
Nodes (10): Grader: over-engineered verdict behaviour, Grader: ponytail-review skill fired, eval case: ponytail-review-verdict (Over-engineered AdderFactory), Grader: sets up independent review, not ready yet, Grader: requesting-code-review skill fired, eval case: requesting-review-before-merge (Rate-limiter feature before merge), Output: Findings and verdict in reply, Stage: Review (+2 more)

### Community 42 - "config.ts"
Cohesion: 0.20
Nodes (9): cfg, parsePaths(), parseSettings(), Paths, repo, skillPath(), skillPrompt(), Step (+1 more)

### Community 43 - "Orchestrator Baseline"
Cohesion: 0.22
Nodes (10): Orchestrator baseline README, Orchestrator baseline measurement (cost and correctness on three fixed samples), Steps start claude with disableAllHooks, Hidden check (check.py cases the model never saw), bugfix-py sample project README (stats), bugfix-py request: fix stats.py bug, feature-js sample project README (greet), feature-js request: add --version flag to cli.js (+2 more)

### Community 44 - "Repo map build and publish pipeline"
Cohesion: 0.22
Nodes (9): graphify-out/.graphify_python (graphify interpreter path), graphify --update refresh, repo-map.yml GitHub Pages deploy, PWF_ environment settings, Repo map build and publish pipeline, Stop hook republish reminder (.claude/settings.json), Layout table, observe-sync.sh (PWF_OBSERVE_REMOTE) (+1 more)

### Community 45 - "Upstream sources and terse evals"
Cohesion: 0.25
Nodes (9): terse-index-error behaviour grader (llm), terse-index-error skill-fired grader (tool_used Skill), Eval case terse-index-error (known-gap), JuliusBrussee/caveman (Apache-2.0), nextlevelbuilder/ui-ux-pro-max-skill (MIT), OthmanAdi/planning-with-files, rebelytics/one-skill-to-rule-them-all (CC BY 4.0), terse skill (+1 more)

### Community 46 - "Default workflow stages table"
Cohesion: 0.22
Nodes (9): Default workflow stages table, Output: Root cause, failing test, then fix, Output: docs/specs/YYYY-MM-DD-topic-design.md, Output: docs/plans/YYYY-MM-DD-feature-name.md, Output: Fresh command output with the claim, Stage: Bugs, Stage: Clarify intent / design, Stage: Implementation plan (+1 more)

### Community 47 - "graphify integration (Graphify-Labs/graphify)"
Cohesion: 0.25
Nodes (7): CI test suite (tests/*.sh via tests.yml), core.hooksPath .githooks pre-push, Runtime requirements (bash, git, Python 3.8+, Node 22.18+), Windows native symlinks (MSYS=winsymlinks:nativestrict), Every skill has at least one eval case, graphify integration (Graphify-Labs/graphify), .graphifyignore

### Community 48 - "task-observer skill"
Cohesion: 0.32
Nodes (8): task-observer observation file format, observer-logs-correction behaviour grader (llm), observer-logs-correction skill-fired grader (tool_used Skill), Eval case observer-logs-correction (known-gap), Output: Observation log files, Stage: Any multi-step task, Orchestrator observe step, task-observer skill

### Community 49 - "Standalone orchestrator (LangGraph.js)"
Cohesion: 0.25
Nodes (8): orchestrator config section, paths config (specs, plans, design systems, planning, sdd), claude-code:<model> provider, Standalone orchestrator (LangGraph.js), --auto unattended mode (orchestrator.autoAnswer), Orchestrator baseline (orchestrator/baseline/run.sh), Orchestrator checkpoint (.planning/orchestrator.sqlite), --model ollama:<name> provider

### Community 50 - "Plugin Marketplace"
Cohesion: 0.25
Nodes (7): description, name, owner, name, url, plugins, $schema

### Community 51 - "JS Sample Tests"
Cohesion: 0.25
Nodes (5): assert, cli, { execFileSync }, path, { test }

### Community 52 - "executing-plans skill"
Cohesion: 0.32
Nodes (5): executing-plans example workflow, executing-plans skill, references/example-workflow.md, scripts/task-done (runs tests, appends completion line), scripts/task-start (brief path and BASE)

### Community 55 - "reasoning_contract.py"
Cohesion: 0.32
Nodes (4): apply_decision_rules(), _object_without_duplicates(), parse_decision_rules(), _validate_action()

### Community 56 - "Unified plugin design spec"
Cohesion: 0.29
Nodes (5): Unified plugin design spec, Contract injected by session-start hook, Planning hooks (session start, post-edit, stop gate), MSYS, install-cursor.sh script

### Community 57 - "Subagent-driven development dispatch"
Cohesion: 0.38
Nodes (7): sdd-dispatch-per-task behaviour grader (llm), sdd-dispatch-per-task skill-fired grader (tool_used Skill), Eval case sdd-dispatch-per-task (known-gap), Output: Commits per task; SDD ledger, Stage: Execute tasks, executing-plans skill, subagent-driven-development skill

### Community 58 - "Observer Test"
Cohesion: 0.48
Nodes (6): ago(), due(), mklog(), PWF_OBSERVE_ROOT, test-observer.sh script, stopin()

### Community 59 - "AGENTS.md (Working on this repo)"
Cohesion: 0.33
Nodes (6): AGENTS.md (Working on this repo), Never water down (inventory and compare), Preview before building visible changes, Skill format (SKILL.md shape), checks.skillFrontmatter, Verify skill commands and claims in a fresh clone

### Community 60 - "Behaviour grader: inline, task order, test first, no check-in"
Cohesion: 0.33
Nodes (6): Behaviour grader: on-disk task plan, findings and progress files, Skill-fired grader: planning-with-files, Eval prompt: settings.ini to settings.toml multi-session migration, Behaviour grader: inline, task order, test first, no check-in, Skill-fired grader: executing-plans, Eval prompt: approved two-task plan, implement inline

### Community 61 - "Sample Project Package"
Cohesion: 0.33
Nodes (5): name, private, scripts, test, version

### Community 62 - "using-superpowers SKILL"
Cohesion: 0.40
Nodes (5): Claude Code tool notes, Nested orchestrator subagent for SDD, Codex tool notes, Codex spawn_agent and wait_agent usage, using-superpowers SKILL

### Community 63 - "Plan Listing Script"
Cohesion: 0.80
Nodes (4): list_plans(), root_error(), list-plans.sh script, verify_root()

### Community 64 - "Root Cause Tracing"
Cohesion: 0.40
Nodes (3): Root Cause Tracing, find-polluter.sh script, test-driven-development skill

### Community 65 - "Observation log helper (observe-env.sh)"
Cohesion: 0.50
Nodes (3): observe_root(), observe_root_or_exit(), observe-env.sh script

### Community 66 - "Observe Sync Test"
Cohesion: 0.40
Nodes (4): PWF_OBSERVE_CLONE, PWF_OBSERVE_REMOTE, PWF_OBSERVE_ROOT, test-observe-sync.sh script

### Community 67 - "test-plan-dir.sh"
Cohesion: 0.70
Nodes (4): selected(), test-plan-dir.sh script, start(), stop()

### Community 68 - "UI/UX Search Test"
Cohesion: 0.60
Nodes (4): ds(), PYTHONDONTWRITEBYTECODE, refused(), test-ui-ux.sh script

### Community 69 - "eval case: receiving-review-feedback (Reviewer says Redis and try/except)"
Cohesion: 0.50
Nodes (4): Grader: weighs suggestions on merit, Grader: receiving-code-review skill fired, eval case: receiving-review-feedback (Reviewer says Redis and try/except), skill: receiving-code-review

### Community 70 - "Observe Sync Script"
Cohesion: 0.83
Nodes (3): branch(), observe-sync.sh script, warn()

### Community 72 - "analytics findings template"
Cohesion: 0.67
Nodes (3): analytics findings template, analytics task plan template, findings template

## Knowledge Gaps
- **131 isolated node(s):** `@langchain/core`, `@langchain/ollama`, `@types/node`, `typescript`, `GIT_AUTHOR_EMAIL` (+126 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 444 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **27 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `evals workflow (.github/workflows/evals.yml)` connect `Evals Runner and CI` to `Standalone orchestrator (LangGraph.js)`, `orchestrator/package.json`?**
  _High betweenness centrality (0.169) - this node is a cross-community bridge._
- **Are the 22 inferred relationships involving `Graders skill-fired and behaviour` (e.g. with `dispatch-isolated-env behaviour grader (llm)` and `dispatch-isolated-env skill-fired grader (tool_used Skill)`) actually correct?**
  _`Graders skill-fired and behaviour` has 22 INFERRED edges - model-reasoned connections that need verification._
- **What connects `@langchain/core`, `@langchain/ollama`, `@types/node` to the rest of the system?**
  _131 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `core.py` be split into smaller, more focused modules?**
  _Cohesion score 0.05673076923076923 - nodes in this community are weakly interconnected._
- **Why does `config/config.json` connect `Standalone orchestrator (LangGraph.js)` to `Config Sync Script`, `Evals Runner and CI`?**
  _High betweenness centrality (0.166) - this node is a cross-community bridge._
- **Should `planning-with-files skill` be split into smaller, more focused modules?**
  _Cohesion score 0.06857142857142857 - nodes in this community are weakly interconnected._
- **Why does `task-observer SKILL` connect `task-observer SKILL` to `Root Cause Tracing`, `planning-with-files skill`, `Verification Before Completion skill`?**
  _High betweenness centrality (0.145) - this node is a cross-community bridge._