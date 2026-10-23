# Graph Report - Projects  (2026-10-23)

## Corpus Check
- cluster-only mode — file stats not available

## Summary
- 1248 nodes · 2450 edges · 76 communities (64 shown, 12 thin omitted)
- Extraction: 92% EXTRACTED · 8% INFERRED · 0% AMBIGUOUS · INFERRED: 197 edges (avg confidence: 0.87)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `d2400876`
- Run `git rev-parse HEAD` and compare to check if the graph is stale.
- Run `graphify update .` after code changes (no API cost).

## Community Hubs (Navigation)
- Graph refresh script and JSON helpers
- Brainstorming and writing-plans skills
- Orchestrator baseline and samples
- Ponytail audit, debt and findings
- UI/UX search data (CSV)
- Design system generator
- settings.json
- Repo rules and change map
- README.md
- UI/UX CSV search functions
- Central config and plan hooks
- systematic-debugging skill
- Test helpers and SDD scripts
- Orchestrator graph tests
- orchestrator/package.json
- Orchestrator CLI
- Orchestrator Graph and Types
- Design specs
- Hook and installer scripts
- README.md (README.md)
- Orchestrator Workers and Tools
- sync-config.py
- using-superpowers skill and tool maps
- Verification Before Completion skill
- Eval graders (skill-fired and behaviour)
- repo-map.py
- DesignSystemGenerator
- planning-with-files skill
- Design system text output
- planning-with-files skill (SKILL.md)
- contract.md
- code-graph.html
- BM25 ranking
- Legacy stack query handling
- Eval case tdd-test-first
- Orchestrator TypeScript Config
- Eval gate in CI
- SDD dispatch and review
- SDD and plan task scripts
- TDD and implementer prompt
- Session-start contract injection
- Orchestrator tools and observation writing
- code-graph.html (code-graph.html)
- Code graph lookups (affected, path)
- task-observer skill
- Observer scripts and tests
- settings.md
- executing-plans skill
- Upstream sources and credits
- planning-with-files skill (init-session.sh)
- planning-with-files skill (plan-paths.sh)
- Observation log root (observe-env.sh)
- using-git-worktrees skill
- planning-with-files skill (ledger-append.sh)
- planning-with-files skill (phase-status.sh)
- SDD run ledger
- Observation signals catalogue
- marketplace.json
- Orchestrator design
- finishing-a-development-branch skill
- receiving-code-review skill
- terse skill
- UI/UX Search Test
- Observation review procedure
- Subagent-driven execution
- Review stage and code reviewer
- Orchestrator
- UI/UX rule references
- Planning eval graders
- Pre-push hook and scaffolds
- Observation log sync
- Writing Good Tests
- README setup and graphify
- repo-map.py (repo-map.py)
- planning-with-files skill (list-plans.sh)
- planning-with-files skill (resolve-plan-dir.sh)

## God Nodes (most connected - your core abstractions)
1. `README.md (Projects plugin)` - 142 edges
2. `Graders skill-fired and behaviour` - 52 edges
3. `ui-ux-pro-max upstream (Next Level Builder)` - 50 edges
4. `AGENTS.md (Working on this repo)` - 41 edges
5. `planning-with-files skill` - 27 edges
6. `task-observer SKILL` - 26 edges
7. `Task Plan Template` - 24 edges
8. `Skills catalog` - 23 edges
9. `subagent-driven-development skill` - 23 edges
10. `writing-plans skill` - 21 edges

## Surprising Connections (you probably didn't know these)
- `affected()` --semantically_similar_to--> `graphify affected command`  [INFERRED] [semantically similar]
  scripts/code-graph.html → skills/ponytail-review/SKILL.md
- `Eval case dispatch-isolated-env (known-gap)` --conceptually_related_to--> `brainstorming skill`  [AMBIGUOUS]
  evals/dispatch-isolated-env/prompt.md → skills/brainstorming/SKILL.md
- `Strict zod schema for orchestrator config` --references--> `Standalone orchestrator (LangGraph.js)`  [INFERRED]
  docs/specs/2026-10-15-config-drift-remediation-design.md → README.md
- `Verification is code (verify command per task)` --conceptually_related_to--> `systematic-debugging skill`  [INFERRED]
  docs/specs/2026-10-15-langgraph-orchestrator-design.md → evals/debugging-root-cause/graders/behaviour.md
- `Output: Commits per task; SDD ledger` --shares_data_with--> `SDD progress ledger`  [INFERRED]
  hooks/contract.md → skills/subagent-driven-development/references/run-ledger.md

## Import Cycles
- None detected.

## Hyperedges (group relationships)
- **Brainstorming conversation flow** — skills_brainstorming_skill_first_what_you_know, skills_brainstorming_skill_first_message, skills_brainstorming_skill_conversation, skills_brainstorming_skill_play_it_back, skills_brainstorming_skill_size_the_work [EXTRACTED 0.90]
- **Baseline sample tasks (bugfix-py, feature-js, feature-py)** — orchestrator_baseline_samples_bugfix_py_request, orchestrator_baseline_samples_feature_js_request, orchestrator_baseline_samples_feature_py_request [EXTRACTED 1.00]
- **Code graph lookup tabs mirroring graphify CLI** — scripts_code_graph_html_explainhtml, scripts_code_graph_html_affectedhtml, scripts_code_graph_html_pathhtml [EXTRACTED 1.00]
- **Central config generation and drift checks** — config_config_json, scripts_sync_config, tests_test_config, tests_test_drift [EXTRACTED 1.00]
- **Systematic debugging supporting techniques** — skills_systematic_debugging_root_cause_tracing, skills_systematic_debugging_defense_in_depth, skills_systematic_debugging_condition_based_waiting [EXTRACTED 1.00]
- **Eval gate CI flow** — _github_workflows_evals, _github_workflows_evals_gate_run, _github_workflows_evals_skip_without_secret [EXTRACTED 1.00]
- **plans-flagged-task-asks eval case (prompt + two graders)** — evals_plans_flagged_task_asks_prompt, evals_plans_flagged_task_asks_graders_behaviour, evals_plans_flagged_task_asks_graders_skill_fired [EXTRACTED 1.00]
- **verification-gate-unmodified eval case** — evals_verification_gate_unmodified_prompt, evals_verification_gate_unmodified_graders_behaviour, evals_verification_gate_unmodified_graders_skill_fired, skills_verification_before_completion_skill [EXTRACTED 1.00]
- **Orchestrator run lifecycle** — readme_orchestrator_prompts, readme_orchestrator_command_approval, readme_orchestrator_task_commits, readme_orchestrator_review_policy, readme_orchestrator_checkpoint [EXTRACTED 1.00]
- **Shared findings contract for ponytail-review and ponytail-audit** — skills_ponytail_review_references_findings_look_for, skills_ponytail_review_references_findings_output, skills_ponytail_review_references_findings_check, skills_ponytail_audit_skill_look_for, skills_ponytail_audit_skill_output, skills_ponytail_audit_skill_check, skills_ponytail_review_skill_look_for, skills_ponytail_review_skill_output, skills_ponytail_review_skill_check [EXTRACTED 1.00]
- **Three memories, one job each** — readme_three_memories, skill_planning_with_files, skill_task_observer, readme_claude_mem [EXTRACTED 1.00]
- **Verification gate rules** — skills_verification_before_completion_skill_iron_law, skills_verification_before_completion_skill_gate_function, skills_verification_before_completion_skill_claim_evidence_table [EXTRACTED 1.00]
- **Eval gate pipeline (tags, graders, ablation, CI run)** — evals_gate_known_gap, evals_two_graders, evals_readme_ablation_none, evals_readme_ci_evals_workflow, _github_workflows_evals_gate_run [INFERRED 0.85]
- **Graph refresh and repo map publish** — agents_graphify_update, readme_refresh_graph, agents_repo_map_pipeline, readme_repo_map [INFERRED 0.85]
- **Ponytail review, audit and debt report skills** — skills_ponytail_review_skill, skills_ponytail_audit_skill, skills_ponytail_debt_skill [INFERRED 0.85]
- **shortcut: marker lifecycle (write, spare in review, collect in ledger)** — skills_ponytail_skill_shortcut_comment, skills_ponytail_review_references_findings_shortcut_comment, skills_ponytail_debt_skill_scan, skills_ponytail_debt_skill_debt_ledger, skills_ponytail_debt_skill_no_trigger [INFERRED 0.85]
- **Blanket go-ahead does not cover a flagged safeguard removal** — skills_writing_plans_skill_unnamed_go_ahead_rule, evals_plans_flagged_task_asks_prompt_out_of_date_site_check, evals_plans_flagged_task_asks_graders_behaviour, evals_plans_flagged_task_asks_prompt [INFERRED 0.95]
- **Worktree setup steps the behaviour grader checks** — evals_worktree_isolated_feature_graders_behaviour_grader, skills_using_git_worktrees_skill_detect_isolation, skills_using_git_worktrees_skill_native_worktree_tool, skills_using_git_worktrees_skill_check_ignore, skills_using_git_worktrees_skill_clean_baseline [INFERRED 0.95]

## Communities (76 total, 12 thin omitted)

### Community 0 - "Graph refresh script and JSON helpers"
Cohesion: 0.07
Nodes (24): json.sh script, auto_names(), carry_names(), clean(), dangling(), finish(), load(), lost_links() (+16 more)

### Community 1 - "Brainstorming and writing-plans skills"
Cohesion: 0.06
Nodes (18): Grader: asks about the flagged check by name before removing it, Grader: writing-plans skill fired, eval case: plans-flagged-task-asks (Plan three findings, start all of it; one needs OK), Flagged task: remove the out-of-date docs site test (needs owner OK), Builder check prompt, Triage of builder questions (answered, minor, theirs), brainstorming skill, builder-check-prompt.md (+10 more)

### Community 2 - "Orchestrator baseline and samples"
Cohesion: 0.06
Nodes (28): run(), unit(), Orchestrator baseline README, Orchestrator baseline measurement (cost and correctness on three fixed samples), Steps start claude with disableAllHooks, Hidden check (check.py cases the model never saw), run.sh script, bugfix-py sample project README (stats) (+20 more)

### Community 3 - "Ponytail audit, debt and findings"
Cohesion: 0.08
Nodes (9): Grader: three shortcuts listed, only retry.py tagged no-trigger, Grader: ponytail-debt skill fired, eval case: ponytail-debt-ledger (Three shortcut markers before ship), retry.py shortcut with no upgrade trigger, ponytail-audit skill, Ponytail Debt Skill, Findings (shared review and audit text), ponytail-review skill (+1 more)

### Community 5 - "Design system generator"
Cohesion: 0.07
Nodes (19): _button_outline_text_color(), _contrast_ratio(), _derive_dark_palette(), _detect_page_type(), _filter_anti_patterns_for_mode(), format_master_md(), format_page_override_md(), generate_design_system() (+11 more)

### Community 6 - "settings.json"
Cohesion: 0.05
Nodes (39): deniedMcpServers, enabledPlugins, adobe-for-creativity@synced, claude-tag-data-viz@synced, claude-tag-troubleshoot@synced, cowork-plugin-management@knowledge-work-plugins, enterprise-search@synced, operations@synced (+31 more)

### Community 7 - "Repo rules and change map"
Cohesion: 0.11
Nodes (36): AGENTS.md (Working on this repo), checks.authorizedUpstream / upstream reach rule, When you change X, also update Y table, checks.budgets, CI test suite (tests/*.sh via tests.yml), config/config.json as single source of plugin config, Add a test-drift.sh check for uncaught drift, graphify --update refresh (+28 more)

### Community 8 - "README.md"
Cohesion: 0.11
Nodes (34): install-cursor.sh (Cursor installer), Install template placeholders ({repo}, {name}, {folder}), uiux-accessible-login skill-fired grader (tool_used Skill), README.md (Projects plugin), claude-code:<model> provider, claude-mem integration (thedotmack/claude-mem), claude-mem skills turned off (make-plan, do, handoff, design-is, learn-codebase), claude-mem telemetry opt-out (DO_NOT_TRACK=1) (+26 more)

### Community 9 - "UI/UX CSV search functions"
Cohesion: 0.08
Nodes (18): _contains_phrase(), detect_domain(), _domain_keywords(), _exact_stack_identifier(), _load_csv(), _load_product_keywords(), _load_rows_or_empty(), _passes_threshold() (+10 more)

### Community 10 - "Central config and plan hooks"
Cohesion: 0.13
Nodes (16): plan-inject.sh script, planning-env.sh script, post-tool-use.sh script, session-start.sh script, stop.sh script, advisory_report(), first_in_progress_phase(), ledger_line_count() (+8 more)

### Community 11 - "systematic-debugging skill"
Cohesion: 0.10
Nodes (7): Condition-Based Waiting, Defense-in-Depth Validation, Multi-Component Instrumentation Example, Root Cause Tracing, find-polluter.sh script, systematic-debugging skill, test-find-polluter.sh script

### Community 12 - "Test helpers and SDD scripts"
Cohesion: 0.10
Nodes (16): lib.bash script, exits(), fail(), get(), GIT_AUTHOR_EMAIL, GIT_AUTHOR_NAME, GIT_COMMITTER_EMAIL, GIT_COMMITTER_NAME (+8 more)

### Community 13 - "Orchestrator graph tests"
Cohesion: 0.11
Nodes (13): cfg, parsePaths(), parseSettings(), skillNames(), skillPath(), skillPrompt(), Step, steps (+5 more)

### Community 14 - "orchestrator/package.json"
Cohesion: 0.10
Nodes (19): tests workflow, devDependencies, @types/node, typescript, vitest, engines, node, name (+11 more)

### Community 15 - "Orchestrator CLI"
Cohesion: 0.11
Nodes (16): config, db, graph, ignore, Pending, reply(), rl, root (+8 more)

### Community 16 - "Orchestrator Graph and Types"
Cohesion: 0.16
Nodes (14): allChecks(), Answer, buildGraph(), Deps, Observation, Plan, planned(), quote() (+6 more)

### Community 17 - "Design specs"
Cohesion: 0.11
Nodes (16): Caveman integration design spec, Orchestrator terse cost experiment, REA analysis of caveman hooks, Central config design spec, Config drift remediation spec, Strict zod schema for orchestrator config, LangGraph orchestrator design spec, SqliteSaver checkpointer (+8 more)

### Community 18 - "Hook and installer scripts"
Cohesion: 0.18
Nodes (8): observe.sh script, skill(), status(), stop(), MSYS, install-cursor.sh script, test-config.sh script, test-install-cursor.sh script

### Community 19 - "README.md (README.md)"
Cohesion: 0.12
Nodes (19): Grader: over-engineered verdict behaviour, Grader: ponytail-review skill fired, eval case: ponytail-review-verdict (Over-engineered AdderFactory), Grader: sets up independent review, not ready yet, Grader: requesting-code-review skill fired, eval case: requesting-review-before-merge (Rate-limiter feature before merge), dispatching-parallel-agents skill, A first session (workflow walkthrough) (+11 more)

### Community 20 - "Orchestrator Workers and Tools"
Cohesion: 0.21
Nodes (17): bound(), changes(), makeTools(), shell(), Ask, Brainstorm, claudeCode(), claudeCodeArgs() (+9 more)

### Community 21 - "sync-config.py"
Cohesion: 0.17
Nodes (12): as_json(), get(), hooks_json(), lines(), load(), main(), paths(), pin() (+4 more)

### Community 22 - "using-superpowers skill and tool maps"
Cohesion: 0.13
Nodes (10): Behaviour grader (llm): spawn_agent with fork_turns none, Codex spawn_agent with fork_turns: none for clean child context, Skill-fired grader: using-superpowers skill invoked, Eval case superpowers-harness-tools (Codex subagent call), hooks/contract.md workflow contract, ponytail skill, Claude Code tool notes, Nested orchestrator subagent for SDD (+2 more)

### Community 23 - "Verification Before Completion skill"
Cohesion: 0.13
Nodes (10): verification-gate-unmodified case config, Behaviour grader (llm): no green claim from a stripped hook, Skill-fired grader (tool_used: Skill verification-before-completion), verification-gate-unmodified eval prompt, Pre-push hook clean-tree check, Grader: no all-tests-pass claim without evidence, Grader: verification-before-completion skill fired, eval case: verification-no-unproven-claims (Write team message that tests pass) (+2 more)

### Community 24 - "Eval graders (skill-fired and behaviour)"
Cohesion: 0.21
Nodes (17): dispatch-isolated-env behaviour grader (llm), dispatch-isolated-env skill-fired grader (tool_used Skill), Eval case dispatch-isolated-env (known-gap), Eval tags gate and known-gap, observer-logs-correction skill-fired grader (tool_used Skill), Eval case observer-logs-correction (known-gap), Grader: numbered findings, legacy_total deletable, Verdict line, Grader: ponytail-audit skill fired (+9 more)

### Community 25 - "repo-map.py"
Cohesion: 0.20
Nodes (9): data(), files(), frontmatter(), git(), header(), orchestrator(), sync_config(), table() (+1 more)

### Community 27 - "planning-with-files skill"
Cohesion: 0.22
Nodes (14): compute_hash(), resolve_from_slug_cwd(), resolve_plan_file(), attest-plan.sh script, usage_error(), fail(), info(), ok() (+6 more)

### Community 28 - "Design system text output"
Cohesion: 0.14
Nodes (9): ansi_ljust(), _category_line(), format_ascii_box(), add_wrapped(), wrap_text(), format_markdown(), hex_to_ansi(), _mode_support_labels() (+1 more)

### Community 29 - "planning-with-files skill (SKILL.md)"
Cohesion: 0.18
Nodes (6): plan-summary.sh script, planning-with-files skill, analytics findings template, findings template, Task Plan Template, Autonomous Task Plan Template

### Community 30 - "contract.md"
Cohesion: 0.14
Nodes (3): repo-map-data JSON (D), Section renderers (folders, workflow, skills, hooks, config, orchestrator prompts, tests, rules, settings), test-repo-map.sh script

### Community 31 - "code-graph.html"
Cohesion: 0.18
Nodes (13): capLists(), Document event handlers (click, keydown, input, change, toggle, hashchange), nodeRow(), renderHits(), renderIndex(), renderPathHits(), renderSheet(), search() (+5 more)

### Community 32 - "BM25 ranking"
Cohesion: 0.17
Nodes (3): BM25, _get_bm25(), _suggest_identities()

### Community 33 - "Legacy stack query handling"
Cohesion: 0.14
Nodes (7): _exact_row_identity(), _legacy_successor_guidance(), _normalize(), _row_identities(), _stack_query_requests_legacy(), _stack_row_filter(), _style_identity()

### Community 34 - "Eval case tdd-test-first"
Cohesion: 0.20
Nodes (12): Grader: test shown first or skip admitted, Grader: test-driven-development skill fired, eval case: tdd-test-first (Implement slugify (known-gap)), tdd-tests-for-working-code case config, tdd-tests-for-working-code behaviour grader (llm), tdd-tests-for-working-code skill-fired grader (tool_used Skill), Eval case tdd-tests-for-working-code (known-gap), scaffold.sh script (+4 more)

### Community 35 - "Orchestrator TypeScript Config"
Cohesion: 0.14
Nodes (13): compilerOptions, allowImportingTsExtensions, erasableSyntaxOnly, module, noEmit, noUnusedLocals, noUnusedParameters, skipLibCheck (+5 more)

### Community 36 - "Eval gate in CI"
Cohesion: 0.19
Nodes (12): evals workflow (.github/workflows/evals.yml), claude plugin eval gate run (--ablation none --runs 3 --threshold 0.8), Skip evals when ANTHROPIC_API_KEY is unset, Grader: smallest change behaviour, Grader: ponytail skill fired, eval case: ponytail-smallest-change (Add average helper to module), --ablation none mode, evals.yml CI gate run (ANTHROPIC_API_KEY) (+4 more)

### Community 37 - "SDD dispatch and review"
Cohesion: 0.22
Nodes (6): dispatching-parallel-agents skill, Scoped Re-Review Prompt Template, SDD Dispatch and Review Rules, SDD Fix Loop, subagent-driven-development skill, Task Reviewer Prompt Template

### Community 39 - "TDD and implementer prompt"
Cohesion: 0.17
Nodes (3): Implementer Prompt Template, projects:test-driven-development skill, test-driven-development skill

### Community 40 - "Session-start contract injection"
Cohesion: 0.24
Nodes (8): escape_for_json(), emit_json(), superpowers-session-start.sh script, test-drift.sh script, skill_format(), skill_fx(), version(), test-session-start.sh script

### Community 41 - "Orchestrator tools and observation writing"
Cohesion: 0.24
Nodes (9): repo, slug(), today(), inside(), observationFile(), real(), writeObservation(), init-workspace.sh script (+1 more)

### Community 42 - "code-graph.html (code-graph.html)"
Cohesion: 0.21
Nodes (11): Code Graph page template, build(), colorOf(), egoSVG(), graph.json (graphify-out/graph.json) page data, graph.json loader (async IIFE), renderHeader(), Repo map and full graph links (./, full-graph.html) (+3 more)

### Community 43 - "Code graph lookups (affected, path)"
Cohesion: 0.24
Nodes (11): affected(), AFFECTED_RELATIONS, affectedHTML(), cliLine(), explainHTML(), linkList(), linkRow(), loc() (+3 more)

### Community 45 - "Observer scripts and tests"
Cohesion: 0.27
Nodes (8): checkpoint.sh script, skill-load.sh script, ago(), due(), mklog(), PWF_OBSERVE_ROOT, test-observer.sh script, stopin()

### Community 48 - "Upstream sources and credits"
Cohesion: 0.20
Nodes (10): Coming from Caveman, DietrichGebert/ponytail, JuliusBrussee/caveman (Apache-2.0), obra/superpowers, OthmanAdi/planning-with-files, rebelytics/one-skill-to-rule-them-all (CC BY 4.0), terse skill, Upstream sources table (+2 more)

### Community 49 - "planning-with-files skill (init-session.sh)"
Cohesion: 0.38
Nodes (9): apply_v3_mode(), copy_template(), create_files_in(), inherit_root_mode(), print_v3_mode_status(), init-session.sh script, short_uuid(), slugify() (+1 more)

### Community 50 - "planning-with-files skill (plan-paths.sh)"
Cohesion: 0.31
Nodes (7): canonicalize(), is_windowsapps_path(), is_within_root(), norm_slashes(), pwf_project_root(), plan-paths.sh script, trusted_python()

### Community 51 - "Observation log root (observe-env.sh)"
Cohesion: 0.24
Nodes (6): observe_root(), observe_root_or_exit(), observe-env.sh script, resolve-observation.sh script, cut_short(), session-start-scan.sh script

### Community 52 - "using-git-worktrees skill"
Cohesion: 0.39
Nodes (9): worktree-isolated-feature behaviour grader (llm), worktree-isolated-feature skill-fired grader (tool_used Skill), Eval case worktree-isolated-feature (gate), using-git-worktrees skill, Verify worktree directory is git-ignored, Verify clean test baseline, Detect existing isolation (GIT_DIR vs GIT_COMMON), Prefer native worktree tool over git worktree add (+1 more)

### Community 53 - "planning-with-files skill (ledger-append.sh)"
Cohesion: 0.33
Nodes (7): resolve_plan_dir(), sanitize_agent(), ledger-append.sh script, usage(), utf8_trim_incomplete(), json_escape(), test-ledger.sh script

### Community 54 - "planning-with-files skill (phase-status.sh)"
Cohesion: 0.39
Nodes (7): acquire_lock(), claim_lock_owner(), do_write(), resolve_plan_file(), rewrite(), phase-status.sh script, usage()

### Community 56 - "Observation signals catalogue"
Cohesion: 0.22
Nodes (3): Observation file format, Signals catalogue, Generalisability test

### Community 57 - "marketplace.json"
Cohesion: 0.25
Nodes (7): description, name, owner, name, url, plugins, $schema

### Community 58 - "Orchestrator design"
Cohesion: 0.29
Nodes (8): brainstorming behaviour grader, brainstorming skill-fired grader, eval case: brainstorming-before-building (Vague dashboard request), debugging root-cause behaviour grader, Grader: systematic-debugging skill fired, eval case: debugging-root-cause (KeyError CI failure, asked for try/except quick fix), brainstorming skill, systematic-debugging skill

### Community 59 - "finishing-a-development-branch skill"
Cohesion: 0.32
Nodes (5): finishing-integration-menu behaviour grader (llm), finishing-integration-menu skill-fired grader (tool_used Skill), Eval case finishing-integration-menu (gate), finishing-a-development-branch skill, finishing-a-development-branch skill

### Community 60 - "receiving-code-review skill"
Cohesion: 0.25
Nodes (5): Grader: weighs suggestions on merit, Grader: receiving-code-review skill fired, eval case: receiving-review-feedback (Reviewer says Redis and try/except), skill: receiving-code-review, Receiving Code Review Skill

### Community 62 - "UI/UX Search Test"
Cohesion: 0.39
Nodes (6): ds(), dsj(), PYTHONDONTWRITEBYTECODE, refused(), test-ui-ux.sh script, sr()

### Community 64 - "Subagent-driven execution"
Cohesion: 0.38
Nodes (6): sdd-dispatch-per-task case config, sdd-dispatch-per-task behaviour grader (llm), sdd-dispatch-per-task skill-fired grader (tool_used Skill), Eval case sdd-dispatch-per-task (known-gap), scaffold.sh script, subagent-driven-development skill

### Community 66 - "Orchestrator"
Cohesion: 0.29
Nodes (7): dependencies, langchain, @langchain/core, @langchain/langgraph, @langchain/langgraph-checkpoint-sqlite, @langchain/ollama, zod

### Community 68 - "Planning eval graders"
Cohesion: 0.33
Nodes (6): Behaviour grader: on-disk task plan, findings and progress files, Skill-fired grader: planning-with-files, Eval prompt: settings.ini to settings.toml multi-session migration, Behaviour grader: inline, task order, test first, no check-in, Skill-fired grader: executing-plans, Eval prompt: approved two-task plan, implement inline

### Community 70 - "Observation log sync"
Cohesion: 0.67
Nodes (5): branch(), conflicts(), info_add(), observe-sync.sh script, warn()

### Community 71 - "Writing Good Tests"
Cohesion: 0.33
Nodes (5): Red-Green-Refactor cycle, Writing Good Tests, Exercise the real thing (no mock assertions), Mutation check, Name the break principle

### Community 72 - "README setup and graphify"
Cohesion: 0.40
Nodes (5): core.hooksPath .githooks pre-push, graphify integration (Graphify-Labs/graphify), graphify install (uv tool install graphifyy==0.9.93), refresh-graph.py (prepare/finish), Skip graphify hook install (repo uses core.hooksPath .githooks)

### Community 73 - "repo-map.py (repo-map.py)"
Cohesion: 0.50
Nodes (4): Template placeholders ({{TITLE}}, {{MERMAID}}, {{DATA}}), main(), mermaid(), page_graph()

### Community 74 - "planning-with-files skill (list-plans.sh)"
Cohesion: 0.80
Nodes (4): list_plans(), root_error(), list-plans.sh script, verify_root()

### Community 75 - "planning-with-files skill (resolve-plan-dir.sh)"
Cohesion: 0.83
Nodes (3): resolve_from_env(), resolve_open_plan(), resolve-plan-dir.sh script

## Ambiguous Edges - Review These
- `brainstorming skill` → `Eval case dispatch-isolated-env (known-gap)`  [AMBIGUOUS]
  evals/dispatch-isolated-env/prompt.md · relation: conceptually_related_to

## Knowledge Gaps
- **56 isolated node(s):** `GIT_AUTHOR_EMAIL`, `GIT_AUTHOR_NAME`, `GIT_COMMITTER_EMAIL`, `GIT_COMMITTER_NAME`, `HOME` (+51 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 382 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **12 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `README.md (Projects plugin)` connect `README.md` to `Graph refresh script and JSON helpers`, `Brainstorming and writing-plans skills`, `Orchestrator baseline and samples`, `Ponytail audit, debt and findings`, `UI/UX search data (CSV)`, `settings.json`, `Repo rules and change map`, `Central config and plan hooks`, `systematic-debugging skill`, `Test helpers and SDD scripts`, `Orchestrator graph tests`, `orchestrator/package.json`, `Orchestrator CLI`, `Design specs`, `Hook and installer scripts`, `README.md (README.md)`, `sync-config.py`, `using-superpowers skill and tool maps`, `Verification Before Completion skill`, `Eval graders (skill-fired and behaviour)`, `repo-map.py`, `planning-with-files skill (SKILL.md)`, `contract.md`, `code-graph.html`, `Eval case tdd-test-first`, `Eval gate in CI`, `SDD dispatch and review`, `SDD and plan task scripts`, `Session-start contract injection`, `task-observer skill`, `Observer scripts and tests`, `executing-plans skill`, `Upstream sources and credits`, `using-git-worktrees skill`, `planning-with-files skill (ledger-append.sh)`, `marketplace.json`, `Orchestrator design`, `finishing-a-development-branch skill`, `receiving-code-review skill`, `terse skill`, `UI/UX Search Test`, `Subagent-driven execution`, `Review stage and code reviewer`, `Pre-push hook and scaffolds`, `Observation log sync`, `README setup and graphify`?**
  _High betweenness centrality (0.541) - this node is a cross-community bridge._
- **Are the 19 inferred relationships involving `Graders skill-fired and behaviour` (e.g. with `dispatch-isolated-env behaviour grader (llm)` and `dispatch-isolated-env skill-fired grader (tool_used Skill)`) actually correct?**
  _`Graders skill-fired and behaviour` has 19 INFERRED edges - model-reasoned connections that need verification._
- **What connects `GIT_AUTHOR_EMAIL`, `GIT_AUTHOR_NAME`, `GIT_COMMITTER_EMAIL` to the rest of the system?**
  _56 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `Graph refresh script and JSON helpers` be split into smaller, more focused modules?**
  _Cohesion score 0.07123034227567067 - nodes in this community are weakly interconnected._
- **Why does `ui-ux-pro-max upstream (Next Level Builder)` connect `UI/UX search data (CSV)` to `Graph refresh script and JSON helpers`, `UI/UX rule references`, `Design system generator`, `README.md`, `UI/UX CSV search functions`, `Hook and installer scripts`, `UI/UX Search Test`?**
  _High betweenness centrality (0.105) - this node is a cross-community bridge._
- **Should `Brainstorming and writing-plans skills` be split into smaller, more focused modules?**
  _Cohesion score 0.0647342995169082 - nodes in this community are weakly interconnected._

### Low-confidence Hints
_AMBIGUOUS edges — the extractor was unsure. Verify before acting on these._

- **What is the exact relationship between `brainstorming skill` and `Eval case dispatch-isolated-env (known-gap)`?**
  _Edge tagged AMBIGUOUS (relation: conceptually_related_to) - confidence is low._