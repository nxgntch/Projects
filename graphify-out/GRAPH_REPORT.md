# Graph Report - Projects  (2026-10-21)

## Corpus Check
- cluster-only mode — file stats not available

## Summary
- 1169 nodes · 1850 edges · 90 communities (60 shown, 30 thin omitted)
- Extraction: 89% EXTRACTED · 11% INFERRED · 0% AMBIGUOUS · INFERRED: 206 edges (avg confidence: 0.87)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `cda54b86`
- Run `git rev-parse HEAD` and compare to check if the graph is stale.
- Run `graphify update .` after code changes (no API cost).

## Community Hubs (Navigation)
- core.py
- planning-with-files skill
- Repo rules and change map
- task-observer SKILL
- Plan Paths and Attestation
- writing-plans skill
- Standalone orchestrator (LangGraph.js)
- skillOverrides
- Graph Refresh Script and Python Samples
- Code Graph Page Script
- graph.test.ts
- Repo map builder
- Test Lib
- Eval gate in CI
- test-driven-development skill
- systematic-debugging skill
- Default workflow stages table
- Orchestrator Graph and Types
- Orchestrator Workers and Tools
- ponytail-review skill
- orchestrator/package.json
- Plan completion checks
- JS Sample Tests
- Config Sync Script
- Subagent dispatch and review
- Workflow contract and skill order
- Skills catalog
- Verification Before Completion skill
- projects:ui-ux-pro-max skill (design system)
- format_ascii_box
- JSON Escaping and Reasoning Contract
- Orchestrator CLI
- Design system generator
- ui-ux color mode and file writes
- Orchestrator TypeScript Config
- Python Sample Projects
- executing-plans skill
- ui-ux palette contrast
- Design system persistence
- using-git-worktrees skill
- Plugin credits
- Memory and observations
- Orchestrator Baseline
- Orchestrator tools
- Plugin Marketplace
- Design system generation
- reasoning_contract.py
- Unified plugin design spec
- Parallel agent dispatch
- Orchestrator dependencies
- run-ledger reference
- Observer Test
- Behaviour grader: inline, task order, test first, no check-in
- Verification skill eval
- Sample Project Package
- using-superpowers SKILL
- Orchestrator baseline check
- Plan Listing Script
- Observation log helper (observe-env.sh)
- Observe Sync Test
- test-plan-dir.sh
- UI/UX Search Test
- Observe Sync Script
- Stop hook and planning env
- Config tests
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

## God Nodes (most connected - your core abstractions)
1. `Graders skill-fired and behaviour` - 24 edges
2. `hooks/contract.md workflow contract` - 20 edges
3. `task-observer SKILL` - 20 edges
4. `search()` - 19 edges
5. `systematic-debugging skill` - 19 edges
6. `Skills catalog` - 19 edges
7. `buildGraph()` - 18 edges
8. `When you change X, also update Y table` - 18 edges
9. `finish()` - 16 edges
10. `brainstorming skill` - 16 edges

## Surprising Connections (you probably didn't know these)
- `affected()` --semantically_similar_to--> `graphify affected command`  [INFERRED] [semantically similar]
  scripts/code-graph.html → skills/ponytail-review/SKILL.md
- `Phase 4: Implementation (failing test, single fix, verify)` --semantically_similar_to--> `Behaviour grader: inline, task order, test first, no check-in`  [INFERRED] [semantically similar]
  skills/systematic-debugging/SKILL.md → evals/plans-inline-execution/graders/behaviour.md
- `superpowers-skill-order behaviour grader (llm)` --semantically_similar_to--> `A first session (workflow walkthrough)`  [INFERRED] [semantically similar]
  evals/superpowers-skill-order/graders/behaviour.md → README.md
- `dispatching-parallel-agents skill` --semantically_similar_to--> `subagent-driven-development skill`  [INFERRED] [semantically similar]
  skills/dispatching-parallel-agents/SKILL.md → README.md
- `Observation log (PWF_OBSERVE_ROOT)` --shares_data_with--> `observationFile()`  [EXTRACTED]
  skills/task-observer/SKILL.md → orchestrator/src/tools.ts

## Import Cycles
- None detected.

## Hyperedges (group relationships)
- **Baseline sample tasks (bugfix-py, feature-js, feature-py)** — orchestrator_baseline_samples_bugfix_py_request, orchestrator_baseline_samples_feature_js_request, orchestrator_baseline_samples_feature_py_request [EXTRACTED 1.00]
- **Code graph lookup tabs mirroring graphify CLI** — scripts_code_graph_html_explainhtml, scripts_code_graph_html_affectedhtml, scripts_code_graph_html_pathhtml [EXTRACTED 1.00]
- **Central config generation and drift checks** — config_config_json, scripts_sync_config, tests_test_config, tests_test_drift [EXTRACTED 1.00]
- **Default workflow skill chain** — skills_brainstorming, skill_writing_plans, skill_executing_plans, skill_ponytail, skills_systematic_debugging, skill_verification_before_completion, skill_requesting_code_review, skill_task_observer [EXTRACTED 1.00]
- **Eval case: prompt plus skill-fired and behaviour graders under a tag** — evals_readme, evals_two_graders, evals_gate_known_gap, evals_readme_ablation_none, agents_skill_evals [EXTRACTED 1.00]
- **plans-flagged-task-asks eval case (prompt + two graders)** — evals_plans_flagged_task_asks_prompt, evals_plans_flagged_task_asks_graders_behaviour, evals_plans_flagged_task_asks_graders_skill_fired [EXTRACTED 1.00]
- **verification-gate-unmodified eval case** — evals_verification_gate_unmodified_prompt, evals_verification_gate_unmodified_graders_behaviour, evals_verification_gate_unmodified_graders_skill_fired, skills_verification_before_completion_skill [EXTRACTED 1.00]
- **Shared findings structure** — skills_ponytail_review_references_findings_look_for, skills_ponytail_review_references_findings_output, skills_ponytail_review_references_findings_check [EXTRACTED 1.00]
- **Three memories** — readme_three_memories, skill_planning_with_files, skill_task_observer, readme_claude_mem [EXTRACTED 1.00]
- **Upstream sources merged into the plugin** — readme_obra_superpowers, readme_othmanadi_planning_with_files, readme_dietrichgebert_ponytail, readme_rebelytics_one_skill, readme_nextlevelbuilder_ui_ux_pro_max, readme_juliusbrussee_caveman [EXTRACTED 1.00]
- **SDD subagent prompt templates** — skills_subagent_driven_development_implementer_prompt, skills_subagent_driven_development_task_reviewer_prompt, skills_subagent_driven_development_re_review_prompt, skills_requesting_code_review_code_reviewer [EXTRACTED 1.00]
- **shortcut: comment lifecycle across ponytail skills** — skills_ponytail_skill_shortcut_comment, skills_ponytail_debt_skill_debt_ledger, skills_ponytail_audit_skill_shortcut_comment [EXTRACTED 1.00]
- **Systematic debugging four-phase process** — skills_systematic_debugging_skill_phase1, skills_systematic_debugging_skill_phase2, skills_systematic_debugging_skill_phase3, skills_systematic_debugging_skill_phase4 [EXTRACTED 1.00]
- **Systematic debugging supporting techniques** — skills_systematic_debugging_skill_root_cause_tracing, skills_systematic_debugging_skill_defense_in_depth, skills_systematic_debugging_skill_condition_based_waiting, skills_systematic_debugging_skill_multi_component_example [EXTRACTED 1.00]
- **Task-observer scripts that read or write the observation log** — skills_task_observer_skill_observation_log, skills_task_observer_skill_session_start_scan, skills_task_observer_skill_new_observation, skills_task_observer_skill_checkpoints, skills_task_observer_skill_skill_load_script [EXTRACTED 1.00]
- **ui-ux-pro-max reference files** — skills_ui_ux_pro_max_references_quick_reference, skills_ui_ux_pro_max_references_pro_rules, skills_ui_ux_pro_max_references_design_system_options, skills_ui_ux_pro_max_references_search_guide [EXTRACTED 1.00]
- **Parts of a written plan** — skills_writing_plans_skill_plan_header, skills_writing_plans_skill_global_constraints, skills_writing_plans_skill_review_focus, skills_writing_plans_skill_task_structure [EXTRACTED 1.00]
- **shortcut: markers: ledgered by debt, exempted as decisions by audit and review** — skills_ponytail_debt_skill_scan, skills_ponytail_debt_skill_debt_ledger, skills_ponytail_audit_skill_shortcut_comment [INFERRED 0.85]
- **When observations may change a skill** — skills_task_observer_skill_act_only_rule, skills_task_observer_skill_log_and_defer, skills_task_observer_skill_structural_barrier_rule [INFERRED 0.85]
- **Blanket go-ahead does not cover a flagged safeguard removal** — skills_writing_plans_skill_unnamed_go_ahead_rule, evals_plans_flagged_task_asks_prompt_out_of_date_site_check, evals_plans_flagged_task_asks_graders_behaviour, evals_plans_flagged_task_asks_prompt [INFERRED 0.95]
- **Mutation proof that new tests on working code can fail** — skills_test_driven_development_skill_mutation_red, skills_verification_before_completion_skill_mutation_coverage, evals_tdd_tests_for_working_code_graders_behaviour_grader, evals_tdd_tests_for_working_code_prompt_case [INFERRED 0.95]
- **Worktree setup steps the behaviour grader checks** — evals_worktree_isolated_feature_graders_behaviour_grader, skills_using_git_worktrees_skill_detect_isolation, skills_using_git_worktrees_skill_native_worktree_tool, skills_using_git_worktrees_skill_check_ignore, skills_using_git_worktrees_skill_clean_baseline [INFERRED 0.95]

## Communities (90 total, 30 thin omitted)

### Community 0 - "core.py"
Cohesion: 0.05
Nodes (28): BM25, _contains_phrase(), detect_domain(), _domain_keywords(), _exact_row_identity(), _exact_stack_identifier(), _get_bm25(), _legacy_successor_guidance() (+20 more)

### Community 1 - "planning-with-files skill"
Cohesion: 0.06
Nodes (31): Grader: numbered findings, legacy_total deletable, Verdict line, Grader: ponytail-audit skill fired, eval case: ponytail-audit-report (Inherited app.py/main.py, what to delete), legacy_total(): unused copy of total(), Grader: three shortcuts listed, only retry.py tagged no-trigger, Grader: ponytail-debt skill fired, eval case: ponytail-debt-ledger (Three shortcut markers before ship), retry.py shortcut with no upgrade trigger (+23 more)

### Community 2 - "Repo rules and change map"
Cohesion: 0.05
Nodes (45): repo map workflow, AGENTS.md (Working on this repo), checks.authorizedUpstream / upstream reach rule, When you change X, also update Y table, checks.budgets, CI test suite (tests/*.sh via tests.yml), config/config.json as single source of plugin config, core.hooksPath .githooks pre-push (+37 more)

### Community 3 - "task-observer SKILL"
Cohesion: 0.06
Nodes (26): Acting on observations, Staged skill copy in skill-updates/, Observation file format, Restatement check, Sibling check (siblings_checked), Skill review procedure, Cross-check step, last-review-date.txt (+18 more)

### Community 4 - "Plan Paths and Attestation"
Cohesion: 0.08
Nodes (34): compute_hash(), resolve_from_slug_cwd(), resolve_plan_file(), attest-plan.sh script, usage_error(), apply_v3_mode(), copy_template(), create_files_in() (+26 more)

### Community 5 - "writing-plans skill"
Cohesion: 0.07
Nodes (22): Grader: asks about the flagged check by name before removing it, Grader: writing-plans skill fired, eval case: plans-flagged-task-asks (Plan three findings, start all of it; one needs OK), Flagged task: remove the out-of-date docs site test (needs owner OK), Builder check prompt, Triage of builder questions (answered, minor, theirs), brainstorming skill, builder-check-prompt.md (+14 more)

### Community 6 - "Standalone orchestrator (LangGraph.js)"
Cohesion: 0.06
Nodes (32): tests workflow, config/install.md install steps, orchestrator config section, config/config.json, install-cursor.sh (Cursor installer), Install template placeholders ({repo}, {name}, {folder}), Caveman integration design spec, Orchestrator terse cost experiment (+24 more)

### Community 7 - "skillOverrides"
Cohesion: 0.06
Nodes (35): deniedMcpServers, enabledPlugins, adobe-for-creativity@synced, claude-tag-data-viz@synced, claude-tag-troubleshoot@synced, cowork-plugin-management@knowledge-work-plugins, enterprise-search@synced, operations@synced (+27 more)

### Community 8 - "Graph Refresh Script and Python Samples"
Cohesion: 0.14
Nodes (13): carry_names(), clean(), dangling(), finish(), load(), lost_links(), main(), missing_nodes() (+5 more)

### Community 9 - "Code Graph Page Script"
Cohesion: 0.10
Nodes (24): affected(), AFFECTED_RELATIONS, affectedHTML(), build(), capLists(), cliLine(), Document event handlers (click, keydown, input, change, toggle, hashchange), explainHTML() (+16 more)

### Community 10 - "graph.test.ts"
Cohesion: 0.10
Nodes (11): cfg, parsePaths(), parseSettings(), repo, skillNames(), Step, steps, setup() (+3 more)

### Community 11 - "Repo map builder"
Cohesion: 0.15
Nodes (12): data(), files(), frontmatter(), git(), header(), main(), mermaid(), orchestrator() (+4 more)

### Community 12 - "Test Lib"
Cohesion: 0.11
Nodes (15): lib.bash script, exits(), fail(), get(), GIT_AUTHOR_EMAIL, GIT_AUTHOR_NAME, GIT_COMMITTER_EMAIL, GIT_COMMITTER_NAME (+7 more)

### Community 13 - "Eval gate in CI"
Cohesion: 0.14
Nodes (20): evals workflow (.github/workflows/evals.yml), claude plugin eval gate run (--ablation none --runs 3 --threshold 0.8), finishing-integration-menu behaviour grader (llm), finishing-integration-menu skill-fired grader (tool_used Skill), Eval case finishing-integration-menu (gate), Eval tags gate and known-gap, --ablation none mode, evals.yml CI gate run (ANTHROPIC_API_KEY) (+12 more)

### Community 14 - "test-driven-development skill"
Cohesion: 0.12
Nodes (18): Grader: smallest change behaviour, Grader: ponytail skill fired, eval case: ponytail-smallest-change (Add average helper to module), Grader: test shown first or skip admitted, Grader: test-driven-development skill fired, eval case: tdd-test-first (Implement slugify (known-gap)), tdd-tests-for-working-code behaviour grader (llm), tdd-tests-for-working-code skill-fired grader (tool_used Skill) (+10 more)

### Community 15 - "systematic-debugging skill"
Cohesion: 0.13
Nodes (17): Condition-Based Waiting, waitFor polling function, Defense-in-Depth Validation, Four validation layers, Multi-Component Instrumentation Example, find-polluter.sh script, systematic-debugging skill, condition-based-waiting.md (+9 more)

### Community 16 - "Default workflow stages table"
Cohesion: 0.10
Nodes (21): LangGraph orchestrator design spec, SqliteSaver checkpointer, Workflow contract as a graph, Verification is code (verify command per task), brainstorming behaviour grader, brainstorming skill-fired grader, eval case: brainstorming-before-building (Vague dashboard request), debugging root-cause behaviour grader (+13 more)

### Community 17 - "Orchestrator Graph and Types"
Cohesion: 0.17
Nodes (13): allChecks(), Answer, buildGraph(), Deps, Observation, planned(), quote(), Review (+5 more)

### Community 18 - "Orchestrator Workers and Tools"
Cohesion: 0.18
Nodes (18): skillPrompt(), Plan, bound(), changes(), shell(), Ask, Brainstorm, claudeCode() (+10 more)

### Community 19 - "ponytail-review skill"
Cohesion: 0.12
Nodes (19): Grader: over-engineered verdict behaviour, Grader: ponytail-review skill fired, eval case: ponytail-review-verdict (Over-engineered AdderFactory), Grader: sets up independent review, not ready yet, Grader: requesting-code-review skill fired, eval case: requesting-review-before-merge (Rate-limiter feature before merge), Output: Findings and verdict in reply, Stage: Review (+11 more)

### Community 20 - "orchestrator/package.json"
Cohesion: 0.11
Nodes (18): devDependencies, @types/node, typescript, vitest, name, private, scripts, check (+10 more)

### Community 21 - "Plan completion checks"
Cohesion: 0.17
Nodes (15): advisory_report(), first_in_progress_phase(), ledger_line_count(), check-complete.sh script, acquire_lock(), claim_lock_owner(), do_write(), resolve_plan_file() (+7 more)

### Community 22 - "JS Sample Tests"
Cohesion: 0.12
Nodes (9): assert, cli, { execFileSync }, path, { test }, Paths, Settings, validPlan (+1 more)

### Community 23 - "Config Sync Script"
Cohesion: 0.19
Nodes (11): as_json(), get(), hooks_json(), lines(), load(), main(), paths(), pinned_files() (+3 more)

### Community 24 - "Subagent dispatch and review"
Cohesion: 0.19
Nodes (14): code-reviewer prompt, Declined to judge list, Requesting Code Review Skill, Implementer Prompt Template, Implementer status DONE/CONCERNS/BLOCKED/NEEDS_CONTEXT, projects:test-driven-development skill, Scoped Re-Review Prompt Template, SDD Dispatch and Review Rules (+6 more)

### Community 25 - "Workflow contract and skill order"
Cohesion: 0.17
Nodes (11): paths config (specs, plans, design systems, planning, sdd), PLAN_ID, PWF_GATE_CAP / completion gate, superpowers-skill-order behaviour grader (llm), superpowers-skill-order skill-fired grader (tool_used Skill), Eval case superpowers-skill-order (known-gap), hooks/contract.md workflow contract, A first session (workflow walkthrough) (+3 more)

### Community 26 - "Skills catalog"
Cohesion: 0.16
Nodes (16): Grader: weighs suggestions on merit, Grader: receiving-code-review skill fired, eval case: receiving-review-feedback (Reviewer says Redis and try/except), sdd-dispatch-per-task behaviour grader (llm), sdd-dispatch-per-task skill-fired grader (tool_used Skill), Eval case sdd-dispatch-per-task (known-gap), worktree-isolated-feature skill-fired grader (tool_used Skill), Eval case worktree-isolated-feature (gate) (+8 more)

### Community 27 - "Verification Before Completion skill"
Cohesion: 0.16
Nodes (8): Behaviour grader (llm): no green claim from a stripped hook, Skill-fired grader (tool_used: Skill verification-before-completion), verification-gate-unmodified eval prompt, Pre-push hook clean-tree check, Verification Before Completion skill, Before Delivering App UI checks (projects:ui-ux-pro-max), Claim / Requires / Not Sufficient check table, Verification red flags (STOP: run the verification)

### Community 28 - "projects:ui-ux-pro-max skill (design system)"
Cohesion: 0.16
Nodes (16): Design system options (persist and dials), Design dials (variance, motion, density), MASTER.md plus page overrides pattern, Pro rules and pre-delivery checklist, Pre-Delivery Checklist (app UI), Quick Reference full rule set, Accessibility rules (CRITICAL), Performance rules (HIGH) (+8 more)

### Community 29 - "format_ascii_box"
Cohesion: 0.14
Nodes (9): ansi_ljust(), format_ascii_box(), add_wrapped(), wrap_text(), format_markdown(), generate_design_system(), hex_to_ansi(), _mode_support_labels() (+1 more)

### Community 30 - "JSON Escaping and Reasoning Contract"
Cohesion: 0.21
Nodes (11): escape_for_json(), hook_block(), json_true(), json.sh script, observe.sh script, skill(), status(), stop() (+3 more)

### Community 31 - "Orchestrator CLI"
Cohesion: 0.13
Nodes (10): config, db, graph, ignore, Pending, reply(), rl, root (+2 more)

### Community 33 - "ui-ux color mode and file writes"
Cohesion: 0.18
Nodes (4): _query_wants_dark(), _resolve_color_mode(), _style_is_dark_primary(), _write_persisted_file()

### Community 34 - "Orchestrator TypeScript Config"
Cohesion: 0.14
Nodes (13): compilerOptions, allowImportingTsExtensions, erasableSyntaxOnly, module, noEmit, noUnusedLocals, noUnusedParameters, skipLibCheck (+5 more)

### Community 35 - "Python Sample Projects"
Cohesion: 0.22
Nodes (4): median(), MedianTest, TitleCaseTest, title_case()

### Community 36 - "executing-plans skill"
Cohesion: 0.18
Nodes (8): executing-plans example workflow, executing-plans skill, references/example-workflow.md, scripts/task-done (runs tests, appends completion line), scripts/task-start (brief path and BASE), Root Cause Tracing, find-polluter.sh script, test-driven-development skill

### Community 37 - "ui-ux palette contrast"
Cohesion: 0.18
Nodes (6): _button_outline_text_color(), _contrast_ratio(), _derive_dark_palette(), _palette_is_dark(), _relative_luminance(), _select_palette_for_mode()

### Community 38 - "Design system persistence"
Cohesion: 0.20
Nodes (6): _detect_page_type(), format_master_md(), format_page_override_md(), _generate_intelligent_overrides(), persist_design_system(), safe_slug()

### Community 39 - "using-git-worktrees skill"
Cohesion: 0.25
Nodes (6): worktree-isolated-feature behaviour grader (llm), finishing-a-development-branch skill, Typed discard confirmation, Integration menu (merge, PR, keep), Provenance-based worktree cleanup, using-git-worktrees skill

### Community 40 - "Plugin credits"
Cohesion: 0.29
Nodes (11): README.md (Projects plugin), Coming from Caveman, DietrichGebert/ponytail, JuliusBrussee/caveman (Apache-2.0), nextlevelbuilder/ui-ux-pro-max-skill (MIT), obra/superpowers, OthmanAdi/planning-with-files, Projects workflow plugin (+3 more)

### Community 41 - "Memory and observations"
Cohesion: 0.24
Nodes (10): task-observer observation file format, observer-logs-correction behaviour grader (llm), observer-logs-correction skill-fired grader (tool_used Skill), Eval case observer-logs-correction (known-gap), claude-mem integration (thedotmack/claude-mem), CLAUDE_MEM_WORK_STATE_ENABLED=false, orchestrator.claudeCodeEnv, skillOverrides (Claude Code setting) (+2 more)

### Community 42 - "Orchestrator Baseline"
Cohesion: 0.22
Nodes (10): Orchestrator baseline README, Orchestrator baseline measurement (cost and correctness on three fixed samples), Steps start claude with disableAllHooks, Hidden check (check.py cases the model never saw), bugfix-py sample project README (stats), bugfix-py request: fix stats.py bug, feature-js sample project README (greet), feature-js request: add --version flag to cli.js (+2 more)

### Community 43 - "Orchestrator tools"
Cohesion: 0.39
Nodes (8): skillPath(), slug(), today(), inside(), makeTools(), observationFile(), real(), writeObservation()

### Community 44 - "Plugin Marketplace"
Cohesion: 0.25
Nodes (7): description, name, owner, name, url, plugins, $schema

### Community 46 - "reasoning_contract.py"
Cohesion: 0.32
Nodes (4): apply_decision_rules(), _object_without_duplicates(), parse_decision_rules(), _validate_action()

### Community 47 - "Unified plugin design spec"
Cohesion: 0.29
Nodes (5): Unified plugin design spec, Contract injected by session-start hook, Planning hooks (session start, post-edit, stop gate), MSYS, install-cursor.sh script

### Community 48 - "Parallel agent dispatch"
Cohesion: 0.43
Nodes (5): dispatch-isolated-env behaviour grader (llm), dispatch-isolated-env skill-fired grader (tool_used Skill), Eval case dispatch-isolated-env (known-gap), dispatching-parallel-agents skill, Focused agent task brief (focused, self-contained, constrained, isolated, specific output)

### Community 49 - "Orchestrator dependencies"
Cohesion: 0.29
Nodes (7): dependencies, langchain, @langchain/core, @langchain/langgraph, @langchain/langgraph-checkpoint-sqlite, @langchain/ollama, zod

### Community 51 - "Observer Test"
Cohesion: 0.48
Nodes (6): ago(), due(), mklog(), PWF_OBSERVE_ROOT, test-observer.sh script, stopin()

### Community 52 - "Behaviour grader: inline, task order, test first, no check-in"
Cohesion: 0.33
Nodes (6): Behaviour grader: on-disk task plan, findings and progress files, Skill-fired grader: planning-with-files, Eval prompt: settings.ini to settings.toml multi-session migration, Behaviour grader: inline, task order, test first, no check-in, Skill-fired grader: executing-plans, Eval prompt: approved two-task plan, implement inline

### Community 53 - "Verification skill eval"
Cohesion: 0.33
Nodes (6): Grader: no all-tests-pass claim without evidence, Grader: verification-before-completion skill fired, eval case: verification-no-unproven-claims (Write team message that tests pass), Output: Fresh command output with the claim, Stage: Before claiming done, verification-before-completion skill

### Community 54 - "Sample Project Package"
Cohesion: 0.33
Nodes (5): name, private, scripts, test, version

### Community 55 - "using-superpowers SKILL"
Cohesion: 0.40
Nodes (5): Claude Code tool notes, Nested orchestrator subagent for SDD, Codex tool notes, Codex spawn_agent and wait_agent usage, using-superpowers SKILL

### Community 57 - "Plan Listing Script"
Cohesion: 0.80
Nodes (4): list_plans(), root_error(), list-plans.sh script, verify_root()

### Community 58 - "Observation log helper (observe-env.sh)"
Cohesion: 0.50
Nodes (3): observe_root(), observe_root_or_exit(), observe-env.sh script

### Community 59 - "Observe Sync Test"
Cohesion: 0.40
Nodes (4): PWF_OBSERVE_CLONE, PWF_OBSERVE_REMOTE, PWF_OBSERVE_ROOT, test-observe-sync.sh script

### Community 60 - "test-plan-dir.sh"
Cohesion: 0.70
Nodes (4): selected(), test-plan-dir.sh script, start(), stop()

### Community 61 - "UI/UX Search Test"
Cohesion: 0.60
Nodes (4): ds(), PYTHONDONTWRITEBYTECODE, refused(), test-ui-ux.sh script

### Community 62 - "Observe Sync Script"
Cohesion: 0.83
Nodes (3): branch(), observe-sync.sh script, warn()

### Community 66 - "analytics findings template"
Cohesion: 0.67
Nodes (3): analytics findings template, analytics task plan template, findings template

## Knowledge Gaps
- **126 isolated node(s):** `GIT_AUTHOR_EMAIL`, `GIT_AUTHOR_NAME`, `GIT_COMMITTER_EMAIL`, `GIT_COMMITTER_NAME`, `HOME` (+121 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 443 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **30 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `config/config.json` connect `Standalone orchestrator (LangGraph.js)` to `Default workflow stages table`, `Eval gate in CI`, `Config Sync Script`?**
  _High betweenness centrality (0.278) - this node is a cross-community bridge._
- **Are the 22 inferred relationships involving `Graders skill-fired and behaviour` (e.g. with `dispatch-isolated-env behaviour grader (llm)` and `dispatch-isolated-env skill-fired grader (tool_used Skill)`) actually correct?**
  _`Graders skill-fired and behaviour` has 22 INFERRED edges - model-reasoned connections that need verification._
- **What connects `GIT_AUTHOR_EMAIL`, `GIT_AUTHOR_NAME`, `GIT_COMMITTER_EMAIL` to the rest of the system?**
  _126 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `core.py` be split into smaller, more focused modules?**
  _Cohesion score 0.05223880597014925 - nodes in this community are weakly interconnected._
- **Why does `evals workflow (.github/workflows/evals.yml)` connect `Eval gate in CI` to `Repo rules and change map`, `Standalone orchestrator (LangGraph.js)`?**
  _High betweenness centrality (0.256) - this node is a cross-community bridge._
- **Should `planning-with-files skill` be split into smaller, more focused modules?**
  _Cohesion score 0.06448979591836734 - nodes in this community are weakly interconnected._
- **Why does `task-observer SKILL` connect `task-observer SKILL` to `planning-with-files skill`, `Verification Before Completion skill`, `executing-plans skill`?**
  _High betweenness centrality (0.125) - this node is a cross-community bridge._