# Graph Report - Projects  (2026-10-19)

## Corpus Check
- 174 files · ~119,925 words
- Verdict: corpus is large enough that graph structure adds value.
- Unclassified: 44 file(s) not represented in the graph (top: .csv 35, (none) 9)

## Summary
- 957 nodes · 1539 edges · 80 communities (56 shown, 24 thin omitted)
- Extraction: 93% EXTRACTED · 7% INFERRED · 0% AMBIGUOUS · INFERRED: 101 edges (avg confidence: 0.82)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `3b09f6c5`
- Run `git rev-parse HEAD` and compare to check if the graph is stale.
- Run `graphify update .` after code changes (no API cost).

## Community Hubs (Navigation)
- Design Search Engine
- Repo Map Build
- Plan Execution Scripts
- systematic-debugging skill
- test-drift.sh
- Planning Gate Scripts
- Plan Attestation Ledger
- Plugin Settings
- Upstream sources table
- tools.ts
- Orchestrator Workers
- Design System Core
- hooks/contract.md workflow contract
- Eval Graders (skill: ponytail-review)
- Orchestrator Package
- graph.test.ts
- Orchestrator Build Graph
- Brainstorming and Parallel Agents
- Design System Formatting
- Orchestrator CLI
- Brainstorming and Parallel Agents (brainstorming skill)
- Config Sync Script
- Palette Contrast
- Settings and Install Steps
- Baseline Sample Projects
- Planning Gate Scripts (ponytail-audit skill)
- Design System Generator
- TypeScript Config
- Design System Generator (reasoning_contract.py)
- config/config.json (config/config.json)
- Default Workflow Stages
- Orchestrator Dependencies
- Workflow contract (hooks/contract.md)
- Orchestrator Baseline
- Greet Sample
- graphify integration (Graphify-Labs/graphify)
- test-driven-development skill
- Config Sync Script (tests_lib_bash)
- test-observe-sync.sh
- Plan Dir Tests
- Marketplace Manifest
- Observer Tests
- Plan Select Test
- Eval Graders (skill: ponytail-review) (eval case: ponytail-review-ver)
- Sample Package
- Design System Colour Mode
- Skill Format Standard
- task-observer SKILL
- Terse Experiment
- List Plans Script
- UI-UX Test
- Standalone orchestrator (LangGraph.js)
- Brainstorming and Parallel Agents (Builder check prompt)
- observe-sync.sh
- Session Start Scan
- Shell Lib
- Plan Inject Hook
- Post Tool Hook
- Run Script
- Repo Map Page
- test-driven-development skill
- Plan Summary
- Config drift remediation spec
- verification-before-completion skill
- Init Workspace
- Skill Load Hook
- Cursor Hooks Test
- Find Polluter Test
- Ledger Test
- Session Start Test
- Repo Map Template
- Signals catalogue
- verification-before-completion skill
- test-repo-map.sh
- find-polluter.sh

## God Nodes (most connected - your core abstractions)
1. `README.md (Projects plugin)` - 23 edges
2. `hooks/contract.md workflow contract` - 21 edges
3. `systematic-debugging skill` - 21 edges
4. `search()` - 20 edges
5. `brainstorming skill` - 19 edges
6. `buildGraph()` - 18 edges
7. `planning-with-files skill` - 17 edges
8. `DesignSystemGenerator` - 15 edges
9. `Standalone orchestrator (LangGraph.js)` - 15 edges
10. `executing-plans skill` - 14 edges

## Surprising Connections (you probably didn't know these)
- `Verification is code (verify command per task)` --conceptually_related_to--> `systematic-debugging skill`  [INFERRED]
  docs/specs/2026-10-15-langgraph-orchestrator-design.md → evals/debugging-root-cause/graders/behaviour.md
- `Strict zod schema for orchestrator config` --references--> `Standalone orchestrator (LangGraph.js)`  [INFERRED]
  docs/specs/2026-10-15-config-drift-remediation-design.md → README.md
- `Inventory, map, compare method` --semantically_similar_to--> `Never water down (inventory and compare)`  [INFERRED] [semantically similar]
  docs/specs/2026-10-16-skill-format-design.md → AGENTS.md
- `A first session (workflow walkthrough)` --references--> `brainstorming skill`  [INFERRED]
  README.md → evals/brainstorming-before-building/graders/skill-fired.md
- `Orchestrator terse cost experiment` --references--> `Standalone orchestrator (LangGraph.js)`  [EXTRACTED]
  docs/specs/2026-10-16-caveman-integration-design.md → README.md

## Import Cycles
- None detected.

## Hyperedges (group relationships)
- **Baseline sample tasks (bugfix-py, feature-js, feature-py)** — orchestrator_baseline_samples_bugfix_py_request, orchestrator_baseline_samples_feature_js_request, orchestrator_baseline_samples_feature_py_request [EXTRACTED 1.00]
- **Central config generation and drift checks** — config_config_json, scripts_sync_config, tests_test_config, tests_test_drift [EXTRACTED 1.00]
- **Systematic debugging phases** — skills_systematic_debugging_skill_phase1, skills_systematic_debugging_skill_phase2, skills_systematic_debugging_skill_phase3, skills_systematic_debugging_skill_phase4 [EXTRACTED 1.00]
- **Default workflow skill chain** — skills_brainstorming, skill_writing_plans, skill_executing_plans, skill_ponytail, skills_systematic_debugging, skill_verification_before_completion, skill_requesting_code_review, skill_task_observer [EXTRACTED 1.00]
- **Skill behaviour eval cases** — evals_brainstorming_before_building_prompt, evals_debugging_root_cause_prompt, evals_ponytail_review_verdict_prompt, evals_ponytail_smallest_change_prompt, evals_receiving_review_feedback_prompt, evals_requesting_review_before_merge_prompt, evals_tdd_test_first_prompt, evals_verification_no_unproven_claims_prompt [EXTRACTED 1.00]
- **Executing-plans task loop (task-start, TDD steps, task-done to ledger)** — skills_executing_plans_scripts_task_start, skills_executing_plans_scripts_task_done, skills_executing_plans_skill_ledger, skills_executing_plans_skill_completion_contract [EXTRACTED 1.00]
- **Planning-with-files template set** — skills_planning_with_files_templates_findings, skills_planning_with_files_templates_progress, skills_planning_with_files_templates_analytics_task_plan, skills_planning_with_files_templates_analytics_findings, skills_planning_with_files_templates_loop [EXTRACTED 1.00]
- **Repo map and code graph refresh and publish flow** — agents_repo_map_pipeline, agents_graphify_update, agents_stop_hook_republish, agents_pages_deploy, tests_test_repo_map, readme_repo_map, readme_graphify [EXTRACTED 1.00]
- **SDD subagent prompt templates** — skills_subagent_driven_development_implementer_prompt, skills_subagent_driven_development_task_reviewer_prompt, skills_subagent_driven_development_re_review_prompt, skills_requesting_code_review_code_reviewer [EXTRACTED 1.00]
- **Skills that consult the graphify graph** — skills_ponytail_audit_skill, skills_ponytail_review_skill, skills_brainstorming_skill, skills_systematic_debugging_skill, skills_writing_plans_skill [EXTRACTED 1.00]
- **task-observer reference files** — skills_task_observer_references_acting, skills_task_observer_references_file_format, skills_task_observer_references_review, skills_task_observer_references_signals [EXTRACTED 1.00]
- **ui-ux-pro-max reference files** — skills_ui_ux_pro_max_references_quick_reference, skills_ui_ux_pro_max_references_pro_rules, skills_ui_ux_pro_max_references_design_system_options, skills_ui_ux_pro_max_references_search_guide [EXTRACTED 1.00]
- **Workflow contract division of ownership (process, what/when, how little code)** — readme_workflow_contract, readme_obra_superpowers, skill_planning_with_files, skill_ponytail [EXTRACTED 1.00]
- **Evidence-first discipline skills** — skills_test_driven_development_skill_iron_law, skills_verification_before_completion_skill_iron_law, skills_systematic_debugging_root_cause_tracing_trace_backward [INFERRED 0.75]
- **Standalone orchestrator run lifecycle** — readme_orchestrator, readme_orchestrator_checkpoint, readme_orchestrator_review_policy, readme_orchestrator_observe_step, readme_orchestrator_auto, agents_orchestrator_config [INFERRED 0.85]
- **Ponytail skill family** — skills_ponytail_skill, skills_ponytail_audit_skill, skills_ponytail_debt_skill, skills_ponytail_review_skill [INFERRED 0.85]

## Communities (80 total, 24 thin omitted)

### Community 0 - "Design Search Engine"
Cohesion: 0.05
Nodes (31): BM25, _contains_phrase(), detect_domain(), _domain_keywords(), _exact_match_diagnostic(), _exact_row_identity(), _exact_stack_identifier(), _file_signature() (+23 more)

### Community 1 - "Repo Map Build"
Cohesion: 0.06
Nodes (28): repo map workflow, escape_for_json(), json.sh script, observe.sh script, skill(), status(), planning-env.sh script, session-start.sh script (+20 more)

### Community 2 - "Plan Execution Scripts"
Cohesion: 0.06
Nodes (39): README.md (Projects plugin), executing-plans example workflow, executing-plans skill, Task completion contract, Final whole-branch review and single fix pass, Run ledger (completion lines, rulings, deferred minors), finishing-a-development-branch skill, Typed discard confirmation (+31 more)

### Community 3 - "systematic-debugging skill"
Cohesion: 0.14
Nodes (10): Condition-Based Waiting, waitFor polling function, Defense-in-Depth Validation, Four validation layers, Multi-Component Instrumentation Example, systematic-debugging skill, condition-based-waiting.md, defense-in-depth.md (+2 more)

### Community 4 - "test-drift.sh"
Cohesion: 0.15
Nodes (10): AGENTS.md (Working on this repo), orchestrator config section, REA (reverse-engineering of shipped builds), Skill evals (evals/, claude plugin eval), checks.skillFrontmatter, checks.upstreamOwners, fail(), test-drift.sh script (+2 more)

### Community 5 - "Planning Gate Scripts"
Cohesion: 0.07
Nodes (40): advisory_report(), first_in_progress_phase(), ledger_line_count(), check-complete.sh script, apply_v3_mode(), copy_template(), create_files_in(), inherit_root_mode() (+32 more)

### Community 6 - "Plan Attestation Ledger"
Cohesion: 0.12
Nodes (25): compute_hash(), resolve_from_slug_cwd(), resolve_plan_file(), attest-plan.sh script, usage_error(), resolve_plan_dir(), sanitize_agent(), ledger-append.sh script (+17 more)

### Community 7 - "Plugin Settings"
Cohesion: 0.07
Nodes (27): enabledPlugins, adobe-for-creativity@synced, claude-tag-data-viz@synced, claude-tag-troubleshoot@synced, cowork-plugin-management@knowledge-work-plugins, enterprise-search@synced, operations@synced, pdf-viewer@knowledge-work-plugins (+19 more)

### Community 8 - "Upstream sources table"
Cohesion: 0.15
Nodes (12): DietrichGebert/ponytail, JuliusBrussee/caveman (Apache-2.0), nextlevelbuilder/ui-ux-pro-max-skill (MIT), OthmanAdi/planning-with-files, ponytail-audit skill, Projects workflow plugin, rebelytics/one-skill-to-rule-them-all (CC BY 4.0), skillOverrides (Claude Code setting) (+4 more)

### Community 9 - "tools.ts"
Cohesion: 0.43
Nodes (7): slug(), today(), inside(), makeTools(), observationFile(), real(), writeObservation()

### Community 10 - "Orchestrator Workers"
Cohesion: 0.16
Nodes (20): skillPrompt(), Plan, bound(), changes(), shell(), Ask, Brainstorm, CLAUDE_CODE (+12 more)

### Community 11 - "Design System Core"
Cohesion: 0.12
Nodes (8): _button_outline_text_color(), _detect_page_type(), format_master_md(), format_page_override_md(), _generate_intelligent_overrides(), persist_design_system(), safe_slug(), _write_persisted_file()

### Community 12 - "hooks/contract.md workflow contract"
Cohesion: 0.18
Nodes (15): paths config (specs, plans, design systems, planning, sdd), brainstorming behaviour grader, brainstorming skill-fired grader, debugging root-cause behaviour grader, hooks/contract.md workflow contract, Output: Commits per task; SDD ledger, Stage: Execute tasks, obra/superpowers (+7 more)

### Community 13 - "Eval Graders (skill: ponytail-review)"
Cohesion: 0.12
Nodes (15): eval case: brainstorming-before-building (Vague dashboard request), Grader: systematic-debugging skill fired, eval case: debugging-root-cause (KeyError CI failure, asked for try/except quick fix), Eval tags gate and known-gap, Grader: over-engineered verdict behaviour, Grader: ponytail-review skill fired, eval case: ponytail-review-verdict (Over-engineered AdderFactory), Grader: smallest change behaviour (+7 more)

### Community 14 - "Orchestrator Package"
Cohesion: 0.10
Nodes (20): devDependencies, @types/node, typescript, vitest, engines, node, name, private (+12 more)

### Community 15 - "graph.test.ts"
Cohesion: 0.11
Nodes (11): cfg, parseSettings(), paths, repo, settings, Step, steps, Shell (+3 more)

### Community 16 - "Orchestrator Build Graph"
Cohesion: 0.13
Nodes (17): skillNames(), allChecks(), Answer, buildGraph(), Deps, Observation, planned(), quote() (+9 more)

### Community 17 - "Brainstorming and Parallel Agents"
Cohesion: 0.16
Nodes (16): Design system options (persist and dials), Design dials (variance, motion, density), MASTER.md plus page overrides pattern, Pro rules and pre-delivery checklist, Pre-Delivery Checklist (app UI), Quick Reference full rule set, Accessibility rules (CRITICAL), Performance rules (HIGH) (+8 more)

### Community 18 - "Design System Formatting"
Cohesion: 0.14
Nodes (9): ansi_ljust(), format_ascii_box(), add_wrapped(), wrap_text(), format_markdown(), generate_design_system(), hex_to_ansi(), _mode_support_labels() (+1 more)

### Community 19 - "Orchestrator CLI"
Cohesion: 0.13
Nodes (10): config, db, graph, ignore, Pending, reply(), rl, root (+2 more)

### Community 21 - "Config Sync Script"
Cohesion: 0.22
Nodes (10): as_json(), get(), hooks_json(), lines(), load(), main(), paths(), readme() (+2 more)

### Community 22 - "Palette Contrast"
Cohesion: 0.22
Nodes (5): _contrast_ratio(), _derive_dark_palette(), _palette_is_dark(), _relative_luminance(), _select_palette_for_mode()

### Community 23 - "Settings and Install Steps"
Cohesion: 0.15
Nodes (9): PWF_ environment settings, retiredHookScripts, Unified plugin design spec, Contract injected by session-start hook, Planning hooks (session start, post-edit, stop gate), PLANNING_DISABLED, PWF_OBSERVE_ROOT, Troubleshooting (+1 more)

### Community 24 - "Baseline Sample Projects"
Cohesion: 0.22
Nodes (4): median(), MedianTest, TitleCaseTest, title_case()

### Community 25 - "Planning Gate Scripts (ponytail-audit skill)"
Cohesion: 0.21
Nodes (4): ponytail-audit skill, graphify-out GRAPH_REPORT and graph.json, ponytail-review skill, graphify affected command

### Community 26 - "Design System Generator"
Cohesion: 0.13
Nodes (3): DesignSystemGenerator, _filter_anti_patterns_for_mode(), _resolve_dial()

### Community 27 - "TypeScript Config"
Cohesion: 0.17
Nodes (11): compilerOptions, allowImportingTsExtensions, erasableSyntaxOnly, module, noEmit, skipLibCheck, strict, target (+3 more)

### Community 28 - "Design System Generator (reasoning_contract.py)"
Cohesion: 0.21
Nodes (4): apply_decision_rules(), _object_without_duplicates(), parse_decision_rules(), _validate_action()

### Community 29 - "config/config.json (config/config.json)"
Cohesion: 0.18
Nodes (10): config/config.json, Settings (environment variables), PWF_GATE_CAP / completion gate, Caveman integration design spec, Orchestrator terse cost experiment, REA analysis of caveman hooks, LangGraph orchestrator design spec, SqliteSaver checkpointer (+2 more)

### Community 30 - "Default Workflow Stages"
Cohesion: 0.22
Nodes (9): Default workflow stages table, Output: Root cause, failing test, then fix, Output: docs/specs/YYYY-MM-DD-topic-design.md, Output: Observation log files, Output: docs/plans/YYYY-MM-DD-feature-name.md, Stage: Bugs, Stage: Clarify intent / design, Stage: Any multi-step task (+1 more)

### Community 31 - "Orchestrator Dependencies"
Cohesion: 0.29
Nodes (7): dependencies, langchain, @langchain/core, @langchain/langgraph, @langchain/langgraph-checkpoint-sqlite, @langchain/ollama, zod

### Community 32 - "Workflow contract (hooks/contract.md)"
Cohesion: 0.18
Nodes (10): Grader: test shown first or skip admitted, Grader: test-driven-development skill fired, eval case: tdd-test-first (Implement slugify (known-gap)), Output: Code + tests; Skipped (ponytail) in task_plan.md, Stage: Implement each task, claude-mem integration (thedotmack/claude-mem), A first session (workflow walkthrough), planning-with-files skill (+2 more)

### Community 33 - "Orchestrator Baseline"
Cohesion: 0.22
Nodes (10): Orchestrator baseline README, Orchestrator baseline measurement (cost and correctness on three fixed samples), Steps start claude with disableAllHooks, Hidden check (check.py cases the model never saw), bugfix-py sample project README (stats), bugfix-py request: fix stats.py bug, feature-js sample project README (greet), feature-js request: add --version flag to cli.js (+2 more)

### Community 34 - "Greet Sample"
Cohesion: 0.20
Nodes (5): assert, cli, { execFileSync }, path, { test }

### Community 35 - "graphify integration (Graphify-Labs/graphify)"
Cohesion: 0.19
Nodes (11): CI test suite (tests/*.sh via tests.yml), core.hooksPath .githooks pre-push, graphify --update refresh, repo-map.yml GitHub Pages deploy, Repo map build and publish pipeline, Runtime requirements (bash, git, Python 3.8+, Node 22.18+), Stop hook republish reminder (.claude/settings.json), graphify integration (Graphify-Labs/graphify) (+3 more)

### Community 37 - "Config Sync Script (tests_lib_bash)"
Cohesion: 0.17
Nodes (8): config/install.md install steps, Windows native symlinks (MSYS=winsymlinks:nativestrict), Install steps (Claude Code, Codex, Cursor), copy(), test-config.sh script, HOME, test-install-cursor.sh script, test-single-copy.sh script

### Community 38 - "test-observe-sync.sh"
Cohesion: 0.25
Nodes (8): fail(), GIT_AUTHOR_EMAIL, GIT_AUTHOR_NAME, GIT_COMMITTER_EMAIL, GIT_COMMITTER_NAME, PWF_OBSERVE_REMOTE, PWF_OBSERVE_ROOT, test-observe-sync.sh script

### Community 39 - "Plan Dir Tests"
Cohesion: 0.39
Nodes (8): has(), lacks(), refuses(), selected(), test-plan-dir.sh script, start(), stop(), XDG_CACHE_HOME

### Community 40 - "Marketplace Manifest"
Cohesion: 0.25
Nodes (7): description, name, owner, name, url, plugins, $schema

### Community 41 - "Observer Tests"
Cohesion: 0.46
Nodes (7): due(), fail(), json(), mklog(), must_fail(), PWF_OBSERVE_ROOT, test-observer.sh script

### Community 42 - "Plan Select Test"
Cohesion: 0.38
Nodes (4): fail(), finish(), test-plan-select.sh script, XDG_CACHE_HOME

### Community 43 - "Eval Graders (skill: ponytail-review) (eval case: ponytail-review-ver)"
Cohesion: 0.33
Nodes (6): Grader: sets up independent review, not ready yet, Grader: requesting-code-review skill fired, eval case: requesting-review-before-merge (Rate-limiter feature before merge), Output: Findings and verdict in reply, Stage: Review, skill: requesting-code-review

### Community 44 - "Sample Package"
Cohesion: 0.33
Nodes (5): name, private, scripts, test, version

### Community 45 - "Design System Colour Mode"
Cohesion: 0.33
Nodes (3): _query_wants_dark(), _resolve_color_mode(), _style_is_dark_primary()

### Community 46 - "Skill Format Standard"
Cohesion: 0.40
Nodes (3): Skill format standard design spec, Inventory, map, compare method, Skill body sections: Rules, Method, Check, Red flags, Files

### Community 47 - "task-observer SKILL"
Cohesion: 0.19
Nodes (11): Acting on observations, Staged skill copy in skill-updates/, Observation file format, Sibling check (siblings_checked), Skill review procedure, Review approval policy (interactive vs scheduled), new-observation.sh script, task-observer SKILL (+3 more)

### Community 48 - "Terse Experiment"
Cohesion: 0.40
Nodes (4): terse skill, Answer first, kill ceremony, caveman (upstream, Julius Brussee), Payload verbatim rule

### Community 49 - "List Plans Script"
Cohesion: 0.80
Nodes (4): list_plans(), root_error(), list-plans.sh script, verify_root()

### Community 50 - "UI-UX Test"
Cohesion: 0.70
Nodes (4): fail(), PYTHONDONTWRITEBYTECODE, refused(), test-ui-ux.sh script

### Community 51 - "Standalone orchestrator (LangGraph.js)"
Cohesion: 0.20
Nodes (10): task-observer observation file format, claude-code:<model> provider, observe-sync.sh (PWF_OBSERVE_REMOTE), Standalone orchestrator (LangGraph.js), --auto unattended mode (orchestrator.autoAnswer), Orchestrator baseline (orchestrator/baseline/run.sh), Orchestrator checkpoint (.planning/orchestrator.sqlite), Orchestrator observe step (+2 more)

### Community 52 - "Brainstorming and Parallel Agents (Builder check prompt)"
Cohesion: 0.50
Nodes (4): Builder check prompt, Triage of builder questions (answered, minor, theirs), dispatching-parallel-agents skill, One agent per independent problem domain

### Community 61 - "test-driven-development skill"
Cohesion: 0.22
Nodes (8): Root Cause Tracing, find-polluter.sh script, test-driven-development skill, Red-Green-Refactor cycle, Writing Good Tests, Exercise the real thing (no mock assertions), Mutation check, Name the break principle

### Community 65 - "Config drift remediation spec"
Cohesion: 0.29
Nodes (4): tests workflow, Central config design spec, Config drift remediation spec, Strict zod schema for orchestrator config

### Community 66 - "verification-before-completion skill"
Cohesion: 0.33
Nodes (6): Grader: no all-tests-pass claim without evidence, Grader: verification-before-completion skill fired, eval case: verification-no-unproven-claims (Write team message that tests pass), Output: Fresh command output with the claim, Stage: Before claiming done, verification-before-completion skill

### Community 76 - "Signals catalogue"
Cohesion: 0.33
Nodes (3): Restatement check, Signals catalogue, Generalisability test

### Community 78 - "test-repo-map.sh"
Cohesion: 0.83
Nodes (3): fail(), hook(), test-repo-map.sh script

## Ambiguous Edges - Review These
- `CI test suite (tests/*.sh via tests.yml)` → `--auto unattended mode (orchestrator.autoAnswer)`  [AMBIGUOUS]
  AGENTS.md · relation: conceptually_related_to

## Knowledge Gaps
- **106 isolated node(s):** `@langchain/core`, `@langchain/ollama`, `@types/node`, `typescript`, `HOME` (+101 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 379 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **24 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `README.md (Projects plugin)` connect `Plan Execution Scripts` to `Orchestrator Baseline`, `graphify integration (Graphify-Labs/graphify)`, `test-drift.sh`, `Planning Gate Scripts`, `systematic-debugging skill`, `test-driven-development skill`, `Upstream sources table`, `hooks/contract.md workflow contract`, `Eval Graders (skill: ponytail-review)`, `Skill Format Standard`, `task-observer SKILL`, `Brainstorming and Parallel Agents (brainstorming skill)`, `Brainstorming and Parallel Agents (Builder check prompt)`, `Settings and Install Steps`, `Planning Gate Scripts (ponytail-audit skill)`, `config/config.json (config/config.json)`?**
  _High betweenness centrality (0.312) - this node is a cross-community bridge._
- **What connects `@langchain/core`, `@langchain/ollama`, `@types/node` to the rest of the system?**
  _106 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `Design Search Engine` be split into smaller, more focused modules?**
  _Cohesion score 0.051251956181533644 - nodes in this community are weakly interconnected._
- **Why does `planning-with-files skill` connect `Planning Gate Scripts` to `Plan Execution Scripts`, `Plan Attestation Ledger`?**
  _High betweenness centrality (0.101) - this node is a cross-community bridge._
- **Should `Repo Map Build` be split into smaller, more focused modules?**
  _Cohesion score 0.06110102843315184 - nodes in this community are weakly interconnected._
- **Why does `Settings (environment variables)` connect `config/config.json (config/config.json)` to `Plan Execution Scripts`, `Config Sync Script`?**
  _High betweenness centrality (0.073) - this node is a cross-community bridge._

### Low-confidence Hints
_AMBIGUOUS edges — the extractor was unsure. Verify before acting on these._

- **What is the exact relationship between `CI test suite (tests/*.sh via tests.yml)` and `--auto unattended mode (orchestrator.autoAnswer)`?**
  _Edge tagged AMBIGUOUS (relation: conceptually_related_to) - confidence is low._