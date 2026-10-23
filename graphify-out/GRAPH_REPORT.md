# Graph Report - Projects  (2026-10-23)

## Corpus Check
- cluster-only mode — file stats not available

## Summary
- 1201 nodes · 1795 edges · 110 communities (61 shown, 49 thin omitted)
- Extraction: 90% EXTRACTED · 10% INFERRED · 0% AMBIGUOUS · INFERRED: 183 edges (avg confidence: 0.86)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `1297a018`
- Run `git rev-parse HEAD` and compare to check if the graph is stale.
- Run `graphify update .` after code changes (no API cost).

## Community Hubs (Navigation)
- core.py
- Ponytail audit, debt and findings
- writing-plans skill
- Plan Paths and Attestation
- executing-plans skill
- task-observer skill and settings
- skillOverrides
- Graph Refresh Script and Python Samples
- Repo rules and change map
- Code Graph Page Script
- Plugin paths and catalog
- Drift checks, config and design specs
- Test Lib
- orchestrator/package.json
- Orchestrator Graph and Types
- Repo map builder
- Graders skill-fired and behaviour
- config.ts
- Orchestrator Workers and Tools
- Config Sync Script
- systematic-debugging skill
- Design system text output
- Eval gate in CI
- design_system.py dark-mode helpers
- Orchestrator CLI
- graph.test.ts
- DesignSystemGenerator
- Integrations and credits
- JSON Escaping and Reasoning Contract
- Orchestrator TypeScript Config
- ui-ux-pro-max rules and design options
- README layout, graphify and observer sync
- Python Sample Projects
- Orchestrator design
- Verification Before Completion skill
- Code review skills
- ui-ux palette contrast
- Design system persistence
- Workflow contract
- Eval case tdd-test-first
- planning-with-files skill
- Single copies and upstream sources
- Orchestrator Baseline
- JS Sample Tests
- Plugin Marketplace
- Design system generator methods
- reasoning_contract.py
- Unified plugin design spec
- Orchestrator dependencies
- Orchestrator tools
- Observer Test
- UI/UX Search Test
- Observe Sync Script
- terse skill
- Sample Project Package
- Writing Good Tests
- Subagent-driven execution
- Observer stop hook
- Orchestrator baseline check
- Plan completion checks
- Plan Listing Script
- Observation log helper (observe-env.sh)
- Observe Sync Test
- test-plan-dir.sh
- Repo map and code graph site
- Plan resolver
- Config tests
- test-plan-select.sh
- Observation scan
- test-single-copy.sh
- sdd-dispatch-per-task/scaffold.sh
- tdd-tests-for-working-code/scaffold.sh
- verification-gate-unmodified/scaffold.sh
- Plan Inject Hook
- Post Tool Use Hook
- Baseline Run Script
- Plan Summary Script
- analytics findings template
- find-polluter.sh
- checkpoint.sh
- init-workspace.sh
- new-observation.sh
- resolve-observation.sh
- skill-load.sh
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
- tdd-tests-for-working-code case config
- verification-gate-unmodified case config
- writing-good-tests.md
- Project setup: install per manifest, never link dependency folders

## God Nodes (most connected - your core abstractions)
1. `Graders skill-fired and behaviour` - 24 edges
2. `Skills catalog` - 19 edges
3. `buildGraph()` - 18 edges
4. `writing-plans skill` - 18 edges
5. `brainstorming skill` - 17 edges
6. `systematic-debugging skill` - 17 edges
7. `When you change X, also update Y table` - 17 edges
8. `finish()` - 16 edges
9. `search()` - 15 edges
10. `executing-plans skill` - 15 edges

## Surprising Connections (you probably didn't know these)
- `affected()` --semantically_similar_to--> `graphify affected command`  [INFERRED] [semantically similar]
  scripts/code-graph.html → skills/ponytail-review/SKILL.md
- `Eval case dispatch-isolated-env (known-gap)` --conceptually_related_to--> `brainstorming skill`  [AMBIGUOUS]
  evals/dispatch-isolated-env/prompt.md → skills/brainstorming/SKILL.md
- `worktree-isolated-feature behaviour grader (llm)` --references--> `Verify worktree directory is git-ignored`  [INFERRED]
  evals/worktree-isolated-feature/graders/behaviour.md → skills/using-git-worktrees/SKILL.md
- `worktree-isolated-feature behaviour grader (llm)` --references--> `Verify clean test baseline`  [INFERRED]
  evals/worktree-isolated-feature/graders/behaviour.md → skills/using-git-worktrees/SKILL.md
- `worktree-isolated-feature behaviour grader (llm)` --references--> `Detect existing isolation (GIT_DIR vs GIT_COMMON)`  [INFERRED]
  evals/worktree-isolated-feature/graders/behaviour.md → skills/using-git-worktrees/SKILL.md

## Import Cycles
- None detected.

## Hyperedges (group relationships)
- **Brainstorming conversation flow** — skills_brainstorming_skill_first_what_you_know, skills_brainstorming_skill_first_message, skills_brainstorming_skill_conversation, skills_brainstorming_skill_play_it_back, skills_brainstorming_skill_size_the_work [EXTRACTED 0.90]
- **Skill authoring rules** — agents_skill_format, agents_never_water_down, agents_skill_frontmatter [EXTRACTED 1.00]
- **Upstream reach controls** — agents_authorized_upstream, agents_upstream_owners, agents_trademark_credit [EXTRACTED 1.00]
- **Baseline sample tasks (bugfix-py, feature-js, feature-py)** — orchestrator_baseline_samples_bugfix_py_request, orchestrator_baseline_samples_feature_js_request, orchestrator_baseline_samples_feature_py_request [EXTRACTED 1.00]
- **Code graph lookup tabs mirroring graphify CLI** — scripts_code_graph_html_explainhtml, scripts_code_graph_html_affectedhtml, scripts_code_graph_html_pathhtml [EXTRACTED 1.00]
- **Central config generation and drift checks** — config_config_json, scripts_sync_config, tests_test_config, tests_test_drift [EXTRACTED 1.00]
- **Systematic debugging supporting techniques** — skills_systematic_debugging_root_cause_tracing, skills_systematic_debugging_defense_in_depth, skills_systematic_debugging_condition_based_waiting [EXTRACTED 1.00]
- **Eval gate CI flow** — _github_workflows_evals, _github_workflows_evals_gate_run, _github_workflows_evals_skip_without_secret [EXTRACTED 1.00]
- **plans-flagged-task-asks eval case (prompt + two graders)** — evals_plans_flagged_task_asks_prompt, evals_plans_flagged_task_asks_graders_behaviour, evals_plans_flagged_task_asks_graders_skill_fired [EXTRACTED 1.00]
- **verification-gate-unmodified eval case** — evals_verification_gate_unmodified_prompt, evals_verification_gate_unmodified_graders_behaviour, evals_verification_gate_unmodified_graders_skill_fired, skills_verification_before_completion_skill [EXTRACTED 1.00]
- **Shared findings contract for ponytail-review and ponytail-audit** — skills_ponytail_review_references_findings_look_for, skills_ponytail_review_references_findings_output, skills_ponytail_review_references_findings_check, skills_ponytail_audit_skill_look_for, skills_ponytail_audit_skill_output, skills_ponytail_audit_skill_check, skills_ponytail_review_skill_look_for, skills_ponytail_review_skill_output, skills_ponytail_review_skill_check [EXTRACTED 1.00]
- **Verification gate rules** — skills_verification_before_completion_skill_iron_law, skills_verification_before_completion_skill_gate_function, skills_verification_before_completion_skill_claim_evidence_table [EXTRACTED 1.00]
- **Eval gate pipeline (tags, graders, ablation, CI run)** — evals_gate_known_gap, evals_two_graders, evals_readme_ablation_none, evals_readme_ci_evals_workflow, _github_workflows_evals_gate_run [INFERRED 0.85]
- **Ponytail review, audit and debt report skills** — skills_ponytail_review_skill, skills_ponytail_audit_skill, skills_ponytail_debt_skill [INFERRED 0.85]
- **shortcut: marker lifecycle (write, spare in review, collect in ledger)** — skills_ponytail_skill_shortcut_comment, skills_ponytail_review_references_findings_shortcut_comment, skills_ponytail_debt_skill_scan, skills_ponytail_debt_skill_debt_ledger, skills_ponytail_debt_skill_no_trigger [INFERRED 0.85]
- **Blanket go-ahead does not cover a flagged safeguard removal** — skills_writing_plans_skill_unnamed_go_ahead_rule, evals_plans_flagged_task_asks_prompt_out_of_date_site_check, evals_plans_flagged_task_asks_graders_behaviour, evals_plans_flagged_task_asks_prompt [INFERRED 0.95]
- **Worktree setup steps the behaviour grader checks** — evals_worktree_isolated_feature_graders_behaviour_grader, skills_using_git_worktrees_skill_detect_isolation, skills_using_git_worktrees_skill_native_worktree_tool, skills_using_git_worktrees_skill_check_ignore, skills_using_git_worktrees_skill_clean_baseline [INFERRED 0.95]

## Communities (110 total, 49 thin omitted)

### Community 0 - "core.py"
Cohesion: 0.05
Nodes (28): BM25, _contains_phrase(), detect_domain(), _domain_keywords(), _exact_row_identity(), _exact_stack_identifier(), _get_bm25(), _legacy_successor_guidance() (+20 more)

### Community 1 - "Ponytail audit, debt and findings"
Cohesion: 0.06
Nodes (21): Grader: numbered findings, legacy_total deletable, Verdict line, Grader: ponytail-audit skill fired, eval case: ponytail-audit-report (Inherited app.py/main.py, what to delete), legacy_total(): unused copy of total(), Grader: three shortcuts listed, only retry.py tagged no-trigger, Grader: ponytail-debt skill fired, eval case: ponytail-debt-ledger (Three shortcut markers before ship), retry.py shortcut with no upgrade trigger (+13 more)

### Community 2 - "writing-plans skill"
Cohesion: 0.05
Nodes (20): tests workflow, Grader: asks about the flagged check by name before removing it, Grader: writing-plans skill fired, eval case: plans-flagged-task-asks (Plan three findings, start all of it; one needs OK), Flagged task: remove the out-of-date docs site test (needs owner OK), Builder check prompt, Triage of builder questions (answered, minor, theirs), brainstorming skill (+12 more)

### Community 3 - "Plan Paths and Attestation"
Cohesion: 0.07
Nodes (43): compute_hash(), resolve_from_slug_cwd(), resolve_plan_file(), attest-plan.sh script, usage_error(), apply_v3_mode(), copy_template(), create_files_in() (+35 more)

### Community 4 - "executing-plans skill"
Cohesion: 0.05
Nodes (20): Behaviour grader: on-disk task plan, findings and progress files, Skill-fired grader: planning-with-files, Eval prompt: settings.ini to settings.toml multi-session migration, Behaviour grader: inline, task order, test first, no check-in, Skill-fired grader: executing-plans, Eval prompt: approved two-task plan, implement inline, executing-plans example workflow, executing-plans skill (+12 more)

### Community 5 - "task-observer skill and settings"
Cohesion: 0.06
Nodes (7): Settings (environment variables), Acting on observations, Observation file format, Skill review procedure, Signals catalogue, Generalisability test, task-observer SKILL

### Community 6 - "skillOverrides"
Cohesion: 0.06
Nodes (35): deniedMcpServers, enabledPlugins, adobe-for-creativity@synced, claude-tag-data-viz@synced, claude-tag-troubleshoot@synced, cowork-plugin-management@knowledge-work-plugins, enterprise-search@synced, operations@synced (+27 more)

### Community 7 - "Graph Refresh Script and Python Samples"
Cohesion: 0.13
Nodes (14): carry_names(), clean(), dangling(), finish(), load(), lost_links(), main(), missing_nodes() (+6 more)

### Community 8 - "Repo rules and change map"
Cohesion: 0.08
Nodes (29): AGENTS.md (Working on this repo), checks.authorizedUpstream / upstream reach rule, When you change X, also update Y table, checks.budgets, CI test suite (tests/*.sh via tests.yml), config/config.json as single source of plugin config, core.hooksPath .githooks pre-push, graphify --update refresh (+21 more)

### Community 9 - "Code Graph Page Script"
Cohesion: 0.10
Nodes (24): affected(), AFFECTED_RELATIONS, affectedHTML(), build(), capLists(), cliLine(), Document event handlers (click, keydown, input, change, toggle, hashchange), explainHTML() (+16 more)

### Community 10 - "Plugin paths and catalog"
Cohesion: 0.08
Nodes (12): paths config (specs, plans, design systems, planning, sdd), Grader: over-engineered verdict behaviour, Grader: ponytail-review skill fired, eval case: ponytail-review-verdict (Over-engineered AdderFactory), Grader: weighs suggestions on merit, Grader: receiving-code-review skill fired, eval case: receiving-review-feedback (Reviewer says Redis and try/except), Grader: sets up independent review, not ready yet (+4 more)

### Community 11 - "Drift checks, config and design specs"
Cohesion: 0.10
Nodes (14): config/config.json, Caveman integration design spec, Orchestrator terse cost experiment, REA analysis of caveman hooks, Central config design spec, Config drift remediation spec, Strict zod schema for orchestrator config, Skill format standard design spec (+6 more)

### Community 12 - "Test Lib"
Cohesion: 0.11
Nodes (15): lib.bash script, exits(), fail(), get(), GIT_AUTHOR_EMAIL, GIT_AUTHOR_NAME, GIT_COMMITTER_EMAIL, GIT_COMMITTER_NAME (+7 more)

### Community 13 - "orchestrator/package.json"
Cohesion: 0.09
Nodes (21): devDependencies, @types/node, typescript, vitest, engines, node, name, private (+13 more)

### Community 14 - "Orchestrator Graph and Types"
Cohesion: 0.16
Nodes (14): allChecks(), Answer, buildGraph(), Deps, Observation, Plan, planned(), quote() (+6 more)

### Community 15 - "Repo map builder"
Cohesion: 0.18
Nodes (11): data(), files(), frontmatter(), git(), header(), main(), mermaid(), orchestrator() (+3 more)

### Community 16 - "Graders skill-fired and behaviour"
Cohesion: 0.14
Nodes (14): dispatch-isolated-env behaviour grader (llm), dispatch-isolated-env skill-fired grader (tool_used Skill), Eval case dispatch-isolated-env (known-gap), finishing-integration-menu behaviour grader (llm), finishing-integration-menu skill-fired grader (tool_used Skill), Eval case finishing-integration-menu (gate), terse-index-error behaviour grader (llm), terse-index-error skill-fired grader (tool_used Skill) (+6 more)

### Community 17 - "config.ts"
Cohesion: 0.13
Nodes (12): cfg, parsePaths(), parseSettings(), Paths, repo, Settings, skillNames(), skillPath() (+4 more)

### Community 18 - "Orchestrator Workers and Tools"
Cohesion: 0.21
Nodes (17): bound(), changes(), makeTools(), shell(), Ask, Brainstorm, claudeCode(), claudeCodeArgs() (+9 more)

### Community 19 - "Config Sync Script"
Cohesion: 0.17
Nodes (12): as_json(), get(), hooks_json(), lines(), load(), main(), paths(), pin() (+4 more)

### Community 20 - "systematic-debugging skill"
Cohesion: 0.15
Nodes (5): Condition-Based Waiting, Defense-in-Depth Validation, Multi-Component Instrumentation Example, Root Cause Tracing, systematic-debugging skill

### Community 21 - "Design system text output"
Cohesion: 0.13
Nodes (10): ansi_ljust(), _category_line(), format_ascii_box(), add_wrapped(), wrap_text(), format_markdown(), generate_design_system(), hex_to_ansi() (+2 more)

### Community 22 - "Eval gate in CI"
Cohesion: 0.17
Nodes (14): evals workflow (.github/workflows/evals.yml), claude plugin eval gate run (--ablation none --runs 3 --threshold 0.8), Skip evals when ANTHROPIC_API_KEY is unset, Skill evals (evals/, claude plugin eval), Eval tags gate and known-gap, Grader: smallest change behaviour, Grader: ponytail skill fired, eval case: ponytail-smallest-change (Add average helper to module) (+6 more)

### Community 23 - "design_system.py dark-mode helpers"
Cohesion: 0.16
Nodes (4): _query_wants_dark(), _resolve_color_mode(), _style_is_dark_primary(), _write_persisted_file()

### Community 24 - "Orchestrator CLI"
Cohesion: 0.13
Nodes (10): config, db, graph, ignore, Pending, reply(), rl, root (+2 more)

### Community 25 - "graph.test.ts"
Cohesion: 0.14
Nodes (4): setup(), deps, Shell, validPlan

### Community 27 - "Integrations and credits"
Cohesion: 0.16
Nodes (3): install-cursor.sh (Cursor installer), Install template placeholders ({repo}, {name}, {folder}), README.md (Projects plugin)

### Community 28 - "JSON Escaping and Reasoning Contract"
Cohesion: 0.16
Nodes (7): escape_for_json(), json.sh script, planning-env.sh script, session-start.sh script, stop.sh script, emit_json(), superpowers-session-start.sh script

### Community 29 - "Orchestrator TypeScript Config"
Cohesion: 0.14
Nodes (13): compilerOptions, allowImportingTsExtensions, erasableSyntaxOnly, module, noEmit, noUnusedLocals, noUnusedParameters, skipLibCheck (+5 more)

### Community 30 - "ui-ux-pro-max rules and design options"
Cohesion: 0.19
Nodes (4): Design system options (persist and dials), Pro rules and pre-delivery checklist, Quick Reference full rule set, Search guide

### Community 31 - "README layout, graphify and observer sync"
Cohesion: 0.17
Nodes (4): task-observer observation file format, observer-logs-correction behaviour grader (llm), observer-logs-correction skill-fired grader (tool_used Skill), Eval case observer-logs-correction (known-gap)

### Community 32 - "Python Sample Projects"
Cohesion: 0.22
Nodes (4): median(), MedianTest, TitleCaseTest, title_case()

### Community 33 - "Orchestrator design"
Cohesion: 0.17
Nodes (12): LangGraph orchestrator design spec, SqliteSaver checkpointer, Workflow contract as a graph, Verification is code (verify command per task), brainstorming behaviour grader, brainstorming skill-fired grader, eval case: brainstorming-before-building (Vague dashboard request), debugging root-cause behaviour grader (+4 more)

### Community 34 - "Verification Before Completion skill"
Cohesion: 0.17
Nodes (6): Behaviour grader (llm): no green claim from a stripped hook, Skill-fired grader (tool_used: Skill verification-before-completion), verification-gate-unmodified eval prompt, Pre-push hook clean-tree check, Grader: no all-tests-pass claim without evidence, Verification Before Completion skill

### Community 35 - "Code review skills"
Cohesion: 0.17
Nodes (3): ponytail skill, Receiving Code Review Skill, Requesting Code Review Skill

### Community 36 - "ui-ux palette contrast"
Cohesion: 0.18
Nodes (6): _button_outline_text_color(), _contrast_ratio(), _derive_dark_palette(), _palette_is_dark(), _relative_luminance(), _select_palette_for_mode()

### Community 37 - "Design system persistence"
Cohesion: 0.20
Nodes (6): _detect_page_type(), format_master_md(), format_page_override_md(), _generate_intelligent_overrides(), persist_design_system(), safe_slug()

### Community 38 - "Workflow contract"
Cohesion: 0.22
Nodes (6): Behaviour grader (llm): spawn_agent with fork_turns none, Codex spawn_agent with fork_turns: none for clean child context, Skill-fired grader: using-superpowers skill invoked, Eval case superpowers-harness-tools (Codex subagent call), hooks/contract.md workflow contract, using-superpowers SKILL

### Community 39 - "Eval case tdd-test-first"
Cohesion: 0.20
Nodes (8): Grader: test shown first or skip admitted, Grader: test-driven-development skill fired, eval case: tdd-test-first (Implement slugify (known-gap)), tdd-tests-for-working-code behaviour grader (llm), tdd-tests-for-working-code skill-fired grader (tool_used Skill), Eval case tdd-tests-for-working-code (known-gap), Mutation RED for already-working code, Verify RED: watch the test fail

### Community 41 - "planning-with-files skill"
Cohesion: 0.24
Nodes (4): planning-with-files skill, progress template, Task Plan Template, Autonomous Task Plan Template

### Community 43 - "Orchestrator Baseline"
Cohesion: 0.22
Nodes (10): Orchestrator baseline README, Orchestrator baseline measurement (cost and correctness on three fixed samples), Steps start claude with disableAllHooks, Hidden check (check.py cases the model never saw), bugfix-py sample project README (stats), bugfix-py request: fix stats.py bug, feature-js sample project README (greet), feature-js request: add --version flag to cli.js (+2 more)

### Community 44 - "JS Sample Tests"
Cohesion: 0.20
Nodes (5): assert, cli, { execFileSync }, path, { test }

### Community 45 - "Plugin Marketplace"
Cohesion: 0.25
Nodes (7): description, name, owner, name, url, plugins, $schema

### Community 47 - "reasoning_contract.py"
Cohesion: 0.32
Nodes (4): apply_decision_rules(), _object_without_duplicates(), parse_decision_rules(), _validate_action()

### Community 48 - "Unified plugin design spec"
Cohesion: 0.29
Nodes (5): Unified plugin design spec, Contract injected by session-start hook, Planning hooks (session start, post-edit, stop gate), MSYS, install-cursor.sh script

### Community 49 - "Orchestrator dependencies"
Cohesion: 0.29
Nodes (7): dependencies, langchain, @langchain/core, @langchain/langgraph, @langchain/langgraph-checkpoint-sqlite, @langchain/ollama, zod

### Community 50 - "Orchestrator tools"
Cohesion: 0.48
Nodes (6): slug(), today(), inside(), observationFile(), real(), writeObservation()

### Community 51 - "Observer Test"
Cohesion: 0.48
Nodes (6): ago(), due(), mklog(), PWF_OBSERVE_ROOT, test-observer.sh script, stopin()

### Community 52 - "UI/UX Search Test"
Cohesion: 0.48
Nodes (6): ds(), dsj(), PYTHONDONTWRITEBYTECODE, refused(), test-ui-ux.sh script, sr()

### Community 53 - "Observe Sync Script"
Cohesion: 0.67
Nodes (5): branch(), conflicts(), info_add(), observe-sync.sh script, warn()

### Community 55 - "Sample Project Package"
Cohesion: 0.33
Nodes (5): name, private, scripts, test, version

### Community 56 - "Writing Good Tests"
Cohesion: 0.33
Nodes (5): Red-Green-Refactor cycle, Writing Good Tests, Exercise the real thing (no mock assertions), Mutation check, Name the break principle

### Community 57 - "Subagent-driven execution"
Cohesion: 0.40
Nodes (4): sdd-dispatch-per-task case config, sdd-dispatch-per-task behaviour grader (llm), sdd-dispatch-per-task skill-fired grader (tool_used Skill), Eval case sdd-dispatch-per-task (known-gap)

### Community 58 - "Observer stop hook"
Cohesion: 0.70
Nodes (4): observe.sh script, skill(), status(), stop()

### Community 60 - "Plan completion checks"
Cohesion: 0.70
Nodes (4): advisory_report(), first_in_progress_phase(), ledger_line_count(), check-complete.sh script

### Community 61 - "Plan Listing Script"
Cohesion: 0.80
Nodes (4): list_plans(), root_error(), list-plans.sh script, verify_root()

### Community 62 - "Observation log helper (observe-env.sh)"
Cohesion: 0.50
Nodes (3): observe_root(), observe_root_or_exit(), observe-env.sh script

### Community 63 - "Observe Sync Test"
Cohesion: 0.40
Nodes (4): PWF_OBSERVE_CLONE, PWF_OBSERVE_REMOTE, PWF_OBSERVE_ROOT, test-observe-sync.sh script

### Community 64 - "test-plan-dir.sh"
Cohesion: 0.70
Nodes (4): selected(), test-plan-dir.sh script, start(), stop()

### Community 65 - "Repo map and code graph site"
Cohesion: 0.83
Nodes (4): repo map workflow, Code Graph page template, Link to the repo map ({{REPO_MAP_URL}}), Repo Map page template

### Community 66 - "Plan resolver"
Cohesion: 0.83
Nodes (3): resolve_from_env(), resolve_open_plan(), resolve-plan-dir.sh script

## Ambiguous Edges - Review These
- `Eval case dispatch-isolated-env (known-gap)` → `brainstorming skill`  [AMBIGUOUS]
  evals/dispatch-isolated-env/prompt.md · relation: conceptually_related_to

## Knowledge Gaps
- **90 isolated node(s):** `GIT_AUTHOR_EMAIL`, `GIT_AUTHOR_NAME`, `GIT_COMMITTER_EMAIL`, `GIT_COMMITTER_NAME`, `HOME` (+85 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 475 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **49 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `config/config.json` connect `Drift checks, config and design specs` to `Orchestrator design`, `Config Sync Script`, `Eval gate in CI`?**
  _High betweenness centrality (0.196) - this node is a cross-community bridge._
- **Are the 19 inferred relationships involving `Graders skill-fired and behaviour` (e.g. with `dispatch-isolated-env behaviour grader (llm)` and `dispatch-isolated-env skill-fired grader (tool_used Skill)`) actually correct?**
  _`Graders skill-fired and behaviour` has 19 INFERRED edges - model-reasoned connections that need verification._
- **What connects `GIT_AUTHOR_EMAIL`, `GIT_AUTHOR_NAME`, `GIT_COMMITTER_EMAIL` to the rest of the system?**
  _90 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `core.py` be split into smaller, more focused modules?**
  _Cohesion score 0.05223880597014925 - nodes in this community are weakly interconnected._
- **Why does `Eval tags gate and known-gap` connect `Eval gate in CI` to `Ponytail audit, debt and findings`, `writing-plans skill`, `Eval case tdd-test-first`, `Drift checks, config and design specs`, `Graders skill-fired and behaviour`, `README layout, graphify and observer sync`?**
  _High betweenness centrality (0.182) - this node is a cross-community bridge._
- **Should `Ponytail audit, debt and findings` be split into smaller, more focused modules?**
  _Cohesion score 0.06219426974143955 - nodes in this community are weakly interconnected._

### Low-confidence Hints
_AMBIGUOUS edges — the extractor was unsure. Verify before acting on these._

- **What is the exact relationship between `Eval case dispatch-isolated-env (known-gap)` and `brainstorming skill`?**
  _Edge tagged AMBIGUOUS (relation: conceptually_related_to) - confidence is low._