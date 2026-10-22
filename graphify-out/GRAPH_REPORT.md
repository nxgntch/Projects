# Graph Report - Projects  (2026-10-22)

## Corpus Check
- cluster-only mode — file stats not available

## Summary
- 1180 nodes · 1763 edges · 114 communities (65 shown, 49 thin omitted)
- Extraction: 90% EXTRACTED · 10% INFERRED · 0% AMBIGUOUS · INFERRED: 178 edges (avg confidence: 0.87)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `34a026f0`
- Run `git rev-parse HEAD` and compare to check if the graph is stale.
- Run `graphify update .` after code changes (no API cost).

## Community Hubs (Navigation)
- core.py
- Plan Paths and Attestation
- executing-plans skill
- writing-plans skill
- skillOverrides
- ponytail-audit skill
- Graph Refresh Script and Python Samples
- Repo rules and change map
- Code Graph Page Script
- graph.test.ts
- Test Lib
- Orchestrator Graph and Types
- Repo map builder
- Orchestrator Workers and Tools
- Plugin paths and catalog
- orchestrator/package.json
- Config Sync Script
- brainstorming skill
- Design system generator
- JS Sample Tests
- Design system text output
- Eval gate in CI
- design_system.py
- Graders skill-fired and behaviour
- Verification Before Completion skill
- JSON Escaping and Reasoning Contract
- Orchestrator CLI
- planning-with-files skill
- Orchestrator TypeScript Config
- Verification Before Completion skill
- Python Sample Projects
- Orchestrator design
- Code review skills
- systematic-debugging skill
- task-observer SKILL
- ui-ux palette contrast
- Workflow contract
- Worktree skills and eval
- Plugin settings
- Standalone orchestrator (LangGraph.js)
- Orchestrator Baseline
- Integrations and credits
- config/config.json
- Skill review procedure
- Orchestrator tools
- Plugin Marketplace
- Design system persistence
- reasoning_contract.py
- Projects workflow plugin
- Unified plugin design spec
- Orchestrator dependencies
- Root Cause Tracing
- Observer Test
- UI/UX Search Test
- Planning eval
- Eval case tdd-test-first
- Observe Sync Script
- terse skill
- Sample Project Package
- Signals catalogue
- Design system generator
- Drift checks
- Subagent-driven execution
- Observer stop hook
- Orchestrator baseline check
- Plan completion checks
- Plan Listing Script
- Observation log helper (observe-env.sh)
- Observe Sync Test
- test-plan-dir.sh
- Repo map and code graph site
- Install steps
- Ponytail review eval
- Requesting review eval
- Plan resolver
- Config tests
- test-plan-select.sh
- Worktree eval
- Observation scan
- test-single-copy.sh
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

## God Nodes (most connected - your core abstractions)
1. `Graders skill-fired and behaviour` - 23 edges
2. `Skills catalog` - 19 edges
3. `buildGraph()` - 18 edges
4. `writing-plans skill` - 18 edges
5. `systematic-debugging skill` - 17 edges
6. `When you change X, also update Y table` - 17 edges
7. `finish()` - 16 edges
8. `brainstorming skill` - 16 edges
9. `search()` - 15 edges
10. `task-observer SKILL` - 15 edges

## Surprising Connections (you probably didn't know these)
- `affected()` --semantically_similar_to--> `graphify affected command`  [INFERRED] [semantically similar]
  scripts/code-graph.html → skills/ponytail-review/SKILL.md
- `evals workflow (.github/workflows/evals.yml)` --references--> `node`  [EXTRACTED]
  .github/workflows/evals.yml → orchestrator/package.json
- `Eval case dispatch-isolated-env (known-gap)` --conceptually_related_to--> `brainstorming skill`  [AMBIGUOUS]
  evals/dispatch-isolated-env/prompt.md → skills/brainstorming/SKILL.md
- `Strict zod schema for orchestrator config` --references--> `Standalone orchestrator (LangGraph.js)`  [INFERRED]
  docs/specs/2026-10-15-config-drift-remediation-design.md → README.md
- `Skill-fired grader: executing-plans` --references--> `executing-plans skill`  [EXTRACTED]
  evals/plans-inline-execution/graders/skill-fired.md → skills/executing-plans/SKILL.md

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
- **plans-flagged-task-asks eval case (prompt + two graders)** — evals_plans_flagged_task_asks_prompt, evals_plans_flagged_task_asks_graders_behaviour, evals_plans_flagged_task_asks_graders_skill_fired [EXTRACTED 1.00]
- **verification-gate-unmodified eval case** — evals_verification_gate_unmodified_prompt, evals_verification_gate_unmodified_graders_behaviour, evals_verification_gate_unmodified_graders_skill_fired, skills_verification_before_completion_skill [EXTRACTED 1.00]
- **SDD subagent prompt templates** — skills_subagent_driven_development_implementer_prompt, skills_subagent_driven_development_task_reviewer_prompt, skills_subagent_driven_development_re_review_prompt, skills_requesting_code_review_code_reviewer [EXTRACTED 1.00]
- **Verification gate rules** — skills_verification_before_completion_skill_iron_law, skills_verification_before_completion_skill_gate_function, skills_verification_before_completion_skill_claim_evidence_table [EXTRACTED 1.00]
- **Ponytail review, audit and debt report skills** — skills_ponytail_review_skill, skills_ponytail_audit_skill, skills_ponytail_debt_skill [INFERRED 0.85]
- **Blanket go-ahead does not cover a flagged safeguard removal** — skills_writing_plans_skill_unnamed_go_ahead_rule, evals_plans_flagged_task_asks_prompt_out_of_date_site_check, evals_plans_flagged_task_asks_graders_behaviour, evals_plans_flagged_task_asks_prompt [INFERRED 0.95]
- **Worktree setup steps the behaviour grader checks** — evals_worktree_isolated_feature_graders_behaviour_grader, skills_using_git_worktrees_skill_detect_isolation, skills_using_git_worktrees_skill_native_worktree_tool, skills_using_git_worktrees_skill_check_ignore, skills_using_git_worktrees_skill_clean_baseline [INFERRED 0.95]

## Communities (114 total, 49 thin omitted)

### Community 0 - "core.py"
Cohesion: 0.05
Nodes (28): BM25, _contains_phrase(), detect_domain(), _domain_keywords(), _exact_row_identity(), _exact_stack_identifier(), _get_bm25(), _legacy_successor_guidance() (+20 more)

### Community 1 - "Plan Paths and Attestation"
Cohesion: 0.07
Nodes (43): compute_hash(), resolve_from_slug_cwd(), resolve_plan_file(), attest-plan.sh script, usage_error(), apply_v3_mode(), copy_template(), create_files_in() (+35 more)

### Community 2 - "executing-plans skill"
Cohesion: 0.06
Nodes (14): executing-plans example workflow, executing-plans skill, Implementer Prompt Template, projects:test-driven-development skill, Scoped Re-Review Prompt Template, SDD Dispatch and Review Rules, SDD Example Workflow, SDD Fix Loop (+6 more)

### Community 3 - "writing-plans skill"
Cohesion: 0.06
Nodes (11): tests workflow, Grader: asks about the flagged check by name before removing it, Grader: writing-plans skill fired, eval case: plans-flagged-task-asks (Plan three findings, start all of it; one needs OK), Flagged task: remove the out-of-date docs site test (needs owner OK), Design system options (persist and dials), Pro rules and pre-delivery checklist, Quick Reference full rule set (+3 more)

### Community 4 - "skillOverrides"
Cohesion: 0.06
Nodes (35): deniedMcpServers, enabledPlugins, adobe-for-creativity@synced, claude-tag-data-viz@synced, claude-tag-troubleshoot@synced, cowork-plugin-management@knowledge-work-plugins, enterprise-search@synced, operations@synced (+27 more)

### Community 5 - "ponytail-audit skill"
Cohesion: 0.09
Nodes (12): Grader: numbered findings, legacy_total deletable, Verdict line, Grader: ponytail-audit skill fired, eval case: ponytail-audit-report (Inherited app.py/main.py, what to delete), legacy_total(): unused copy of total(), Grader: three shortcuts listed, only retry.py tagged no-trigger, Grader: ponytail-debt skill fired, eval case: ponytail-debt-ledger (Three shortcut markers before ship), retry.py shortcut with no upgrade trigger (+4 more)

### Community 6 - "Graph Refresh Script and Python Samples"
Cohesion: 0.12
Nodes (13): carry_names(), clean(), dangling(), finish(), load(), lost_links(), main(), missing_nodes() (+5 more)

### Community 7 - "Repo rules and change map"
Cohesion: 0.08
Nodes (31): AGENTS.md (Working on this repo), checks.authorizedUpstream / upstream reach rule, When you change X, also update Y table, checks.budgets, CI test suite (tests/*.sh via tests.yml), config/config.json as single source of plugin config, core.hooksPath .githooks pre-push, graphify --update refresh (+23 more)

### Community 8 - "Code Graph Page Script"
Cohesion: 0.10
Nodes (24): affected(), AFFECTED_RELATIONS, affectedHTML(), build(), capLists(), cliLine(), Document event handlers (click, keydown, input, change, toggle, hashchange), explainHTML() (+16 more)

### Community 9 - "graph.test.ts"
Cohesion: 0.10
Nodes (11): cfg, parsePaths(), parseSettings(), repo, skillNames(), Step, steps, setup() (+3 more)

### Community 10 - "Test Lib"
Cohesion: 0.11
Nodes (15): lib.bash script, exits(), fail(), get(), GIT_AUTHOR_EMAIL, GIT_AUTHOR_NAME, GIT_COMMITTER_EMAIL, GIT_COMMITTER_NAME (+7 more)

### Community 11 - "Orchestrator Graph and Types"
Cohesion: 0.17
Nodes (13): allChecks(), Answer, buildGraph(), Deps, Observation, planned(), quote(), Review (+5 more)

### Community 12 - "Repo map builder"
Cohesion: 0.19
Nodes (11): data(), files(), frontmatter(), git(), header(), main(), mermaid(), orchestrator() (+3 more)

### Community 13 - "Orchestrator Workers and Tools"
Cohesion: 0.18
Nodes (18): skillPrompt(), Plan, bound(), changes(), shell(), Ask, Brainstorm, claudeCode() (+10 more)

### Community 14 - "Plugin paths and catalog"
Cohesion: 0.12
Nodes (8): paths config (specs, plans, design systems, planning, sdd), observer-logs-correction skill-fired grader (tool_used Skill), Eval case observer-logs-correction (known-gap), Grader: weighs suggestions on merit, Grader: receiving-code-review skill fired, eval case: receiving-review-feedback (Reviewer says Redis and try/except), Grader: verification-before-completion skill fired, eval case: verification-no-unproven-claims (Write team message that tests pass)

### Community 15 - "orchestrator/package.json"
Cohesion: 0.11
Nodes (18): devDependencies, @types/node, typescript, vitest, name, private, scripts, check (+10 more)

### Community 16 - "Config Sync Script"
Cohesion: 0.17
Nodes (12): as_json(), get(), hooks_json(), lines(), load(), main(), paths(), pin() (+4 more)

### Community 17 - "brainstorming skill"
Cohesion: 0.14
Nodes (13): Builder check prompt, Triage of builder questions (answered, minor, theirs), brainstorming skill, builder-check-prompt.md, First: what do you actually know, Ground to cover: goals, non-goals, anti-goals, prior art, current state, Offer recon, Red flags table (+5 more)

### Community 19 - "JS Sample Tests"
Cohesion: 0.12
Nodes (9): assert, cli, { execFileSync }, path, { test }, Paths, Settings, validPlan (+1 more)

### Community 20 - "Design system text output"
Cohesion: 0.13
Nodes (10): ansi_ljust(), _category_line(), format_ascii_box(), add_wrapped(), wrap_text(), format_markdown(), generate_design_system(), hex_to_ansi() (+2 more)

### Community 21 - "Eval gate in CI"
Cohesion: 0.16
Nodes (8): evals workflow (.github/workflows/evals.yml), claude plugin eval gate run (--ablation none --runs 3 --threshold 0.8), Skill evals (evals/, claude plugin eval), Grader: smallest change behaviour, Grader: ponytail skill fired, eval case: ponytail-smallest-change (Add average helper to module), engines, node

### Community 22 - "design_system.py"
Cohesion: 0.14
Nodes (5): _detect_page_type(), _filter_anti_patterns_for_mode(), _generate_intelligent_overrides(), _resolve_dial(), _write_persisted_file()

### Community 23 - "Graders skill-fired and behaviour"
Cohesion: 0.18
Nodes (10): dispatch-isolated-env behaviour grader (llm), dispatch-isolated-env skill-fired grader (tool_used Skill), Eval case dispatch-isolated-env (known-gap), finishing-integration-menu behaviour grader (llm), finishing-integration-menu skill-fired grader (tool_used Skill), Eval case finishing-integration-menu (gate), terse-index-error behaviour grader (llm), terse-index-error skill-fired grader (tool_used Skill) (+2 more)

### Community 24 - "Verification Before Completion skill"
Cohesion: 0.13
Nodes (9): uiux-accessible-login behaviour grader (llm), uiux-accessible-login skill-fired grader (tool_used Skill), Eval case uiux-accessible-login (gate), Behaviour grader (llm): no green claim from a stripped hook, Skill-fired grader (tool_used: Skill verification-before-completion), verification-gate-unmodified eval prompt, Pre-push hook clean-tree check, Grader: no all-tests-pass claim without evidence (+1 more)

### Community 25 - "JSON Escaping and Reasoning Contract"
Cohesion: 0.15
Nodes (8): escape_for_json(), json.sh script, planning-env.sh script, session-start.sh script, stop.sh script, emit_json(), superpowers-session-start.sh script, save()

### Community 26 - "Orchestrator CLI"
Cohesion: 0.13
Nodes (10): config, db, graph, ignore, Pending, reply(), rl, root (+2 more)

### Community 27 - "planning-with-files skill"
Cohesion: 0.18
Nodes (4): planning-with-files skill, progress template, Task Plan Template, Autonomous Task Plan Template

### Community 28 - "Orchestrator TypeScript Config"
Cohesion: 0.14
Nodes (13): compilerOptions, allowImportingTsExtensions, erasableSyntaxOnly, module, noEmit, noUnusedLocals, noUnusedParameters, skipLibCheck (+5 more)

### Community 29 - "Verification Before Completion skill"
Cohesion: 0.17
Nodes (5): tdd-tests-for-working-code behaviour grader (llm), Writing Good Tests, Exercise the real thing (no mock assertions), Mutation check, Name the break principle

### Community 30 - "Python Sample Projects"
Cohesion: 0.22
Nodes (4): median(), MedianTest, TitleCaseTest, title_case()

### Community 31 - "Orchestrator design"
Cohesion: 0.17
Nodes (12): LangGraph orchestrator design spec, SqliteSaver checkpointer, Workflow contract as a graph, Verification is code (verify command per task), brainstorming behaviour grader, brainstorming skill-fired grader, eval case: brainstorming-before-building (Vague dashboard request), debugging root-cause behaviour grader (+4 more)

### Community 32 - "Code review skills"
Cohesion: 0.17
Nodes (3): ponytail skill, Receiving Code Review Skill, Requesting Code Review Skill

### Community 33 - "systematic-debugging skill"
Cohesion: 0.21
Nodes (3): Condition-Based Waiting, Multi-Component Instrumentation Example, systematic-debugging skill

### Community 34 - "task-observer SKILL"
Cohesion: 0.20
Nodes (3): Acting on observations, Observation file format, task-observer SKILL

### Community 35 - "ui-ux palette contrast"
Cohesion: 0.18
Nodes (6): _button_outline_text_color(), _contrast_ratio(), _derive_dark_palette(), _palette_is_dark(), _relative_luminance(), _select_palette_for_mode()

### Community 36 - "Workflow contract"
Cohesion: 0.22
Nodes (6): Behaviour grader (llm): spawn_agent with fork_turns none, Codex spawn_agent with fork_turns: none for clean child context, Skill-fired grader: using-superpowers skill invoked, Eval case superpowers-harness-tools (Codex subagent call), hooks/contract.md workflow contract, using-superpowers SKILL

### Community 37 - "Worktree skills and eval"
Cohesion: 0.27
Nodes (3): worktree-isolated-feature behaviour grader (llm), finishing-a-development-branch skill, using-git-worktrees skill

### Community 39 - "Standalone orchestrator (LangGraph.js)"
Cohesion: 0.20
Nodes (3): Skill format standard design spec, Inventory, map, compare method, Skill body sections: Rules, Method, Check, Red flags, Files

### Community 40 - "Orchestrator Baseline"
Cohesion: 0.22
Nodes (10): Orchestrator baseline README, Orchestrator baseline measurement (cost and correctness on three fixed samples), Steps start claude with disableAllHooks, Hidden check (check.py cases the model never saw), bugfix-py sample project README (stats), bugfix-py request: fix stats.py bug, feature-js sample project README (greet), feature-js request: add --version flag to cli.js (+2 more)

### Community 42 - "config/config.json"
Cohesion: 0.22
Nodes (7): config/config.json, Caveman integration design spec, Orchestrator terse cost experiment, REA analysis of caveman hooks, Central config design spec, Config drift remediation spec, Strict zod schema for orchestrator config

### Community 45 - "Orchestrator tools"
Cohesion: 0.39
Nodes (8): skillPath(), slug(), today(), inside(), makeTools(), observationFile(), real(), writeObservation()

### Community 46 - "Plugin Marketplace"
Cohesion: 0.25
Nodes (7): description, name, owner, name, url, plugins, $schema

### Community 47 - "Design system persistence"
Cohesion: 0.32
Nodes (4): format_master_md(), format_page_override_md(), persist_design_system(), safe_slug()

### Community 48 - "reasoning_contract.py"
Cohesion: 0.32
Nodes (4): apply_decision_rules(), _object_without_duplicates(), parse_decision_rules(), _validate_action()

### Community 50 - "Unified plugin design spec"
Cohesion: 0.29
Nodes (5): Unified plugin design spec, Contract injected by session-start hook, Planning hooks (session start, post-edit, stop gate), MSYS, install-cursor.sh script

### Community 51 - "Orchestrator dependencies"
Cohesion: 0.29
Nodes (7): dependencies, langchain, @langchain/core, @langchain/langgraph, @langchain/langgraph-checkpoint-sqlite, @langchain/ollama, zod

### Community 53 - "Observer Test"
Cohesion: 0.48
Nodes (6): ago(), due(), mklog(), PWF_OBSERVE_ROOT, test-observer.sh script, stopin()

### Community 54 - "UI/UX Search Test"
Cohesion: 0.48
Nodes (6): ds(), dsj(), PYTHONDONTWRITEBYTECODE, refused(), test-ui-ux.sh script, sr()

### Community 55 - "Planning eval"
Cohesion: 0.33
Nodes (6): Behaviour grader: on-disk task plan, findings and progress files, Skill-fired grader: planning-with-files, Eval prompt: settings.ini to settings.toml multi-session migration, Behaviour grader: inline, task order, test first, no check-in, Skill-fired grader: executing-plans, Eval prompt: approved two-task plan, implement inline

### Community 56 - "Eval case tdd-test-first"
Cohesion: 0.40
Nodes (5): Grader: test shown first or skip admitted, Grader: test-driven-development skill fired, eval case: tdd-test-first (Implement slugify (known-gap)), tdd-tests-for-working-code skill-fired grader (tool_used Skill), Eval case tdd-tests-for-working-code (known-gap)

### Community 57 - "Observe Sync Script"
Cohesion: 0.67
Nodes (5): branch(), conflicts(), info_add(), observe-sync.sh script, warn()

### Community 59 - "Sample Project Package"
Cohesion: 0.33
Nodes (5): name, private, scripts, test, version

### Community 62 - "Design system generator"
Cohesion: 0.33
Nodes (3): _query_wants_dark(), _resolve_color_mode(), _style_is_dark_primary()

### Community 63 - "Drift checks"
Cohesion: 0.53
Nodes (4): test-drift.sh script, skill_format(), skill_fx(), version()

### Community 64 - "Subagent-driven execution"
Cohesion: 0.50
Nodes (3): sdd-dispatch-per-task behaviour grader (llm), sdd-dispatch-per-task skill-fired grader (tool_used Skill), Eval case sdd-dispatch-per-task (known-gap)

### Community 65 - "Observer stop hook"
Cohesion: 0.70
Nodes (4): observe.sh script, skill(), status(), stop()

### Community 68 - "Plan completion checks"
Cohesion: 0.70
Nodes (4): advisory_report(), first_in_progress_phase(), ledger_line_count(), check-complete.sh script

### Community 69 - "Plan Listing Script"
Cohesion: 0.80
Nodes (4): list_plans(), root_error(), list-plans.sh script, verify_root()

### Community 70 - "Observation log helper (observe-env.sh)"
Cohesion: 0.50
Nodes (3): observe_root(), observe_root_or_exit(), observe-env.sh script

### Community 71 - "Observe Sync Test"
Cohesion: 0.40
Nodes (4): PWF_OBSERVE_CLONE, PWF_OBSERVE_REMOTE, PWF_OBSERVE_ROOT, test-observe-sync.sh script

### Community 72 - "test-plan-dir.sh"
Cohesion: 0.70
Nodes (4): selected(), test-plan-dir.sh script, start(), stop()

### Community 73 - "Repo map and code graph site"
Cohesion: 0.83
Nodes (4): repo map workflow, Code Graph page template, Link to the repo map ({{REPO_MAP_URL}}), Repo Map page template

### Community 75 - "Ponytail review eval"
Cohesion: 0.50
Nodes (3): Grader: over-engineered verdict behaviour, Grader: ponytail-review skill fired, eval case: ponytail-review-verdict (Over-engineered AdderFactory)

### Community 76 - "Requesting review eval"
Cohesion: 0.50
Nodes (3): Grader: sets up independent review, not ready yet, Grader: requesting-code-review skill fired, eval case: requesting-review-before-merge (Rate-limiter feature before merge)

### Community 77 - "Plan resolver"
Cohesion: 0.83
Nodes (3): resolve_from_env(), resolve_open_plan(), resolve-plan-dir.sh script

## Ambiguous Edges - Review These
- `brainstorming skill` → `Eval case dispatch-isolated-env (known-gap)`  [AMBIGUOUS]
  evals/dispatch-isolated-env/prompt.md · relation: conceptually_related_to

## Knowledge Gaps
- **80 isolated node(s):** `GIT_AUTHOR_EMAIL`, `GIT_AUTHOR_NAME`, `GIT_COMMITTER_EMAIL`, `GIT_COMMITTER_NAME`, `HOME` (+75 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 467 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **49 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `evals workflow (.github/workflows/evals.yml)` connect `Eval gate in CI` to `config/config.json`?**
  _High betweenness centrality (0.324) - this node is a cross-community bridge._
- **Are the 20 inferred relationships involving `Graders skill-fired and behaviour` (e.g. with `dispatch-isolated-env behaviour grader (llm)` and `dispatch-isolated-env skill-fired grader (tool_used Skill)`) actually correct?**
  _`Graders skill-fired and behaviour` has 20 INFERRED edges - model-reasoned connections that need verification._
- **What connects `GIT_AUTHOR_EMAIL`, `GIT_AUTHOR_NAME`, `GIT_COMMITTER_EMAIL` to the rest of the system?**
  _80 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `core.py` be split into smaller, more focused modules?**
  _Cohesion score 0.05223880597014925 - nodes in this community are weakly interconnected._
- **Why does `config/config.json` connect `config/config.json` to `Config Sync Script`, `Drift checks`, `Eval gate in CI`, `Orchestrator design`?**
  _High betweenness centrality (0.270) - this node is a cross-community bridge._
- **Should `Plan Paths and Attestation` be split into smaller, more focused modules?**
  _Cohesion score 0.07013574660633484 - nodes in this community are weakly interconnected._

### Low-confidence Hints
_AMBIGUOUS edges — the extractor was unsure. Verify before acting on these._

- **What is the exact relationship between `brainstorming skill` and `Eval case dispatch-isolated-env (known-gap)`?**
  _Edge tagged AMBIGUOUS (relation: conceptually_related_to) - confidence is low._