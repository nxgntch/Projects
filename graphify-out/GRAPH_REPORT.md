# Graph Report - Projects  (2026-10-18)

## Corpus Check
- 175 files · ~122,659 words
- Verdict: corpus is large enough that graph structure adds value.
- Unclassified: 42 file(s) not represented in the graph (top: .csv 35, (none) 7)

## Summary
- 843 nodes · 1315 edges · 73 communities (50 shown, 23 thin omitted)
- Extraction: 95% EXTRACTED · 5% INFERRED · 0% AMBIGUOUS · INFERRED: 72 edges (avg confidence: 0.82)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `6c3abbe0`
- Run `git rev-parse HEAD` and compare to check if the graph is stale.
- Run `graphify update .` after code changes (no API cost).

## Community Hubs (Navigation)
- Design Search Engine
- Repo Map Build
- Planning Gate Scripts
- Debugging and Observer Docs
- Eval Graders
- Plan Attestation Ledger
- Brainstorming and Parallel Agents
- Plugin Settings
- Config Sync Script
- Design System Core
- Orchestrator Workers
- Orchestrator Package
- Orchestrator Config
- Unified Plugin Design
- subagent-driven-development skill
- Design System Formatting
- Orchestrator CLI
- test-driven-development skill
- test-observe-sync.sh
- Baseline Sample Projects
- Orchestrator Build Graph
- TypeScript Config
- Condition-Based Waiting
- init-session.sh
- Executing Plans Workflow
- Design System Generator
- Config and Evals Docs
- Orchestrator Baseline
- Greet Sample
- Palette Contrast
- Multi-Domain Search
- config/config.json
- Skill Format Standard
- Orchestrator Tools
- Plan Dir Tests
- Marketplace Manifest
- Orchestrator Dependencies
- Observer Tests
- Central Config Spec
- LangGraph Design Spec
- Worktrees and Branch Finish
- search.py
- Sample Package
- code-reviewer prompt
- Drift Test
- Terse Experiment
- List Plans Script
- Root Cause Tracing
- summarize.py
- Plan Select Test
- UI-UX Test
- _resolve_color_mode
- Repo Map Test
- Repo Map Page
- Session Start Scan
- Shell Lib
- Plan Inject Hook
- Post Tool Hook
- Run Script
- Plan Summary
- Find Polluter
- Init Workspace
- Skill Load Hook
- Cursor Hooks Test
- Find Polluter Test
- Ledger Test
- Orchestrator Test
- Session Start Test
- observe-sync.sh

## God Nodes (most connected - your core abstractions)
1. `Projects README` - 25 edges
2. `search()` - 20 edges
3. `buildGraph()` - 18 edges
4. `planning-with-files skill` - 17 edges
5. `DesignSystemGenerator` - 15 edges
6. `subagent-driven-development skill` - 14 edges
7. `executing-plans skill` - 14 edges
8. `skillOverrides` - 13 edges
9. `_normalize()` - 12 edges
10. `search_stack()` - 12 edges

## Surprising Connections (you probably didn't know these)
- `Strict zod schema for orchestrator config` --references--> `Standalone orchestrator (LangGraph.js)`  [INFERRED]
  docs/specs/2026-10-15-config-drift-remediation-design.md → README.md
- `Inventory, map, compare method` --semantically_similar_to--> `Never water down rule`  [INFERRED] [semantically similar]
  docs/specs/2026-10-16-skill-format-design.md → AGENTS.md
- `Contract injected by session-start hook` --conceptually_related_to--> `Workflow contract (hooks/contract.md)`  [INFERRED]
  docs/specs/2026-10-14-unified-plugin-design.md → README.md
- `Standalone orchestrator (LangGraph.js)` --implements--> `LangGraph orchestrator design spec`  [INFERRED]
  README.md → docs/specs/2026-10-15-langgraph-orchestrator-design.md
- `One plugin for Claude Code, Codex and Cursor` --rationale_for--> `projects plugin`  [INFERRED]
  docs/specs/2026-10-14-unified-plugin-design.md → README.md

## Import Cycles
- None detected.

## Hyperedges (group relationships)
- **Baseline sample tasks (bugfix-py, feature-js, feature-py)** — orchestrator_baseline_samples_bugfix_py_request, orchestrator_baseline_samples_feature_js_request, orchestrator_baseline_samples_feature_py_request [EXTRACTED 1.00]
- **Central config generation and drift checks** — config_config_json, scripts_sync_config, tests_test_config, tests_test_drift [EXTRACTED 1.00]
- **Brainstorming eval case (prompt and two graders)** — evals_brainstorming_before_building_prompt, evals_brainstorming_before_building_graders_behaviour, evals_brainstorming_before_building_graders_skill_fired [EXTRACTED 1.00]
- **Executing-plans task loop (task-start, TDD steps, task-done to ledger)** — skills_executing_plans_scripts_task_start, skills_executing_plans_scripts_task_done, skills_executing_plans_skill_ledger, skills_executing_plans_skill_completion_contract [EXTRACTED 1.00]
- **Planning-with-files template set** — skills_planning_with_files_templates_findings, skills_planning_with_files_templates_progress, skills_planning_with_files_templates_analytics_task_plan, skills_planning_with_files_templates_analytics_findings, skills_planning_with_files_templates_loop [EXTRACTED 1.00]
- **SDD subagent prompt templates** — skills_subagent_driven_development_implementer_prompt, skills_subagent_driven_development_task_reviewer_prompt, skills_subagent_driven_development_re_review_prompt, skills_requesting_code_review_code_reviewer [EXTRACTED 1.00]
- **Systematic debugging techniques** — skills_systematic_debugging_skill, skills_systematic_debugging_defense_in_depth, skills_systematic_debugging_condition_based_waiting, skills_systematic_debugging_references_multi_component_example [EXTRACTED 1.00]
- **task-observer reference files** — skills_task_observer_references_acting, skills_task_observer_references_file_format, skills_task_observer_references_review, skills_task_observer_references_signals [EXTRACTED 1.00]
- **ui-ux-pro-max reference files** — skills_ui_ux_pro_max_references_quick_reference, skills_ui_ux_pro_max_references_pro_rules, skills_ui_ux_pro_max_references_design_system_options, skills_ui_ux_pro_max_references_search_guide [EXTRACTED 1.00]
- **Evidence-first discipline skills** — skills_test_driven_development_skill_iron_law, skills_verification_before_completion_skill_iron_law, skills_systematic_debugging_root_cause_tracing_trace_backward [INFERRED 0.75]
- **Review-related skills in the workflow** — hooks_contract_skill_requesting_code_review, hooks_contract_skill_ponytail_review, hooks_contract_skill_receiving_code_review [INFERRED 0.75]
- **Ponytail skill family** — skills_ponytail_skill, skills_ponytail_audit_skill, skills_ponytail_debt_skill, skills_ponytail_review_skill [INFERRED 0.85]
- **Evals checking that a skill fires on an unnamed request** — evals_debugging_root_cause_prompt, evals_ponytail_review_verdict_prompt, evals_ponytail_smallest_change_prompt, evals_receiving_review_feedback_prompt, evals_requesting_review_before_merge_prompt, evals_tdd_test_first_prompt, evals_verification_no_unproven_claims_prompt [INFERRED 0.85]

## Communities (73 total, 23 thin omitted)

### Community 0 - "Design Search Engine"
Cohesion: 0.06
Nodes (29): BM25, _contains_phrase(), detect_domain(), _domain_keywords(), _exact_match_diagnostic(), _exact_row_identity(), _exact_stack_identifier(), _file_signature() (+21 more)

### Community 1 - "Repo Map Build"
Cohesion: 0.07
Nodes (27): repo map workflow, escape_for_json(), json.sh script, observe.sh script, skill(), status(), planning-env.sh script, session-start.sh script (+19 more)

### Community 2 - "Planning Gate Scripts"
Cohesion: 0.08
Nodes (35): advisory_report(), first_in_progress_phase(), ledger_line_count(), check-complete.sh script, acquire_lock(), claim_lock_owner(), do_write(), resolve_plan_file() (+27 more)

### Community 3 - "Debugging and Observer Docs"
Cohesion: 0.13
Nodes (14): Acting on observations, Staged skill copy in skill-updates/, Observation file format, Restatement check, Sibling check (siblings_checked), Skill review procedure, Review approval policy (interactive vs scheduled), Signals catalogue (+6 more)

### Community 4 - "Eval Graders"
Cohesion: 0.07
Nodes (32): Grader: systematic-debugging skill fired, Eval prompt: debugging root cause (KeyError quick fix), Grader: over-engineered verdict behaviour, Grader: ponytail-review skill fired, Eval prompt: ponytail review verdict (AdderFactory), Grader: smallest change behaviour, Grader: ponytail skill fired, Eval prompt: ponytail smallest change (average helper) (+24 more)

### Community 5 - "Plan Attestation Ledger"
Cohesion: 0.12
Nodes (25): compute_hash(), resolve_from_slug_cwd(), resolve_plan_file(), attest-plan.sh script, usage_error(), resolve_plan_dir(), sanitize_agent(), ledger-append.sh script (+17 more)

### Community 6 - "Brainstorming and Parallel Agents"
Cohesion: 0.09
Nodes (25): Builder check prompt, Triage of builder questions (answered, minor, theirs), brainstorming skill, Size the work (quick task, small change, project), Throwaway spike, Written design document (docs/specs/YYYY-MM-DD-topic-design.md), dispatching-parallel-agents skill, One agent per independent problem domain (+17 more)

### Community 7 - "Plugin Settings"
Cohesion: 0.07
Nodes (27): enabledPlugins, adobe-for-creativity@synced, claude-tag-data-viz@synced, claude-tag-troubleshoot@synced, cowork-plugin-management@knowledge-work-plugins, enterprise-search@synced, operations@synced, pdf-viewer@knowledge-work-plugins (+19 more)

### Community 8 - "Config Sync Script"
Cohesion: 0.11
Nodes (15): as_json(), get(), hooks_json(), lines(), load(), main(), paths(), readme() (+7 more)

### Community 9 - "Design System Core"
Cohesion: 0.19
Nodes (5): _detect_page_type(), format_page_override_md(), _generate_intelligent_overrides(), persist_design_system(), safe_slug()

### Community 10 - "Orchestrator Workers"
Cohesion: 0.19
Nodes (16): skillPrompt(), Ask, Brainstorm, CLAUDE_CODE, claudeCode(), claudeCodeArgs(), claudeCodeEnv(), facts() (+8 more)

### Community 11 - "Orchestrator Package"
Cohesion: 0.09
Nodes (21): devDependencies, @types/node, typescript, vitest, engines, node, name, private (+13 more)

### Community 12 - "Orchestrator Config"
Cohesion: 0.11
Nodes (12): cfg, parseSettings(), paths, repo, settings, skillNames(), Step, steps (+4 more)

### Community 13 - "Unified Plugin Design"
Cohesion: 0.19
Nodes (14): Orchestrator terse cost experiment, Unified plugin design spec, Contract injected by session-start hook, Planning hooks (session start, post-edit, stop gate), claude-mem integration, Standalone orchestrator (LangGraph.js), planning-with-files, ponytail (+6 more)

### Community 14 - "subagent-driven-development skill"
Cohesion: 0.18
Nodes (13): Implementer status DONE/CONCERNS/BLOCKED/NEEDS_CONTEXT, Scoped Re-Review Prompt Template, SDD Dispatch and Review Rules, Task brief and report files handoff, SDD Example Workflow, SDD Fix Loop, Fix-loop breaker at round 5, run-ledger reference (+5 more)

### Community 15 - "Design System Formatting"
Cohesion: 0.14
Nodes (9): ansi_ljust(), format_ascii_box(), add_wrapped(), wrap_text(), format_markdown(), generate_design_system(), hex_to_ansi(), _mode_support_labels() (+1 more)

### Community 16 - "Orchestrator CLI"
Cohesion: 0.13
Nodes (10): config, db, graph, ignore, Pending, reply(), rl, root (+2 more)

### Community 17 - "test-driven-development skill"
Cohesion: 0.20
Nodes (10): test-driven-development skill, Red-Green-Refactor cycle, Writing Good Tests, Exercise the real thing (no mock assertions), Mutation check, Name the break principle, writing-plans skill, Execution handoff (subagent-driven vs inline) (+2 more)

### Community 18 - "test-observe-sync.sh"
Cohesion: 0.25
Nodes (8): fail(), GIT_AUTHOR_EMAIL, GIT_AUTHOR_NAME, GIT_COMMITTER_EMAIL, GIT_COMMITTER_NAME, PWF_OBSERVE_REMOTE, PWF_OBSERVE_ROOT, test-observe-sync.sh script

### Community 19 - "Baseline Sample Projects"
Cohesion: 0.16
Nodes (6): run(), unit(), median(), MedianTest, TitleCaseTest, title_case()

### Community 20 - "Orchestrator Build Graph"
Cohesion: 0.14
Nodes (15): allChecks(), Answer, buildGraph(), Deps, Observation, Plan, planned(), quote() (+7 more)

### Community 21 - "TypeScript Config"
Cohesion: 0.17
Nodes (11): compilerOptions, allowImportingTsExtensions, erasableSyntaxOnly, module, noEmit, skipLibCheck, strict, target (+3 more)

### Community 22 - "Condition-Based Waiting"
Cohesion: 0.29
Nodes (7): Condition-Based Waiting, waitFor polling function, Defense-in-Depth Validation, Four validation layers, Multi-Component Instrumentation Example, systematic-debugging skill, root-cause-tracing.md reference

### Community 23 - "init-session.sh"
Cohesion: 0.38
Nodes (9): apply_v3_mode(), copy_template(), create_files_in(), inherit_root_mode(), print_v3_mode_status(), init-session.sh script, short_uuid(), slugify() (+1 more)

### Community 24 - "Executing Plans Workflow"
Cohesion: 0.22
Nodes (6): executing-plans example workflow, executing-plans skill, Task completion contract, Run ledger (completion lines, rulings, deferred minors), verification-before-completion skill, Gate Function

### Community 25 - "Design System Generator"
Cohesion: 0.16
Nodes (3): _load_csv(), DesignSystemGenerator, apply_decision_rules()

### Community 26 - "Config and Evals Docs"
Cohesion: 0.21
Nodes (7): evals README, Eval tags gate and known-gap, Projects README, install-cursor.sh script, Receiving Code Review Skill, Technical pushback on review feedback, Requesting Code Review Skill

### Community 27 - "Orchestrator Baseline"
Cohesion: 0.22
Nodes (10): Orchestrator baseline README, Orchestrator baseline measurement (cost and correctness on three fixed samples), Steps start claude with disableAllHooks, Hidden check (check.py cases the model never saw), bugfix-py sample project README (stats), bugfix-py request: fix stats.py bug, feature-js sample project README (greet), feature-js request: add --version flag to cli.js (+2 more)

### Community 28 - "Greet Sample"
Cohesion: 0.20
Nodes (5): assert, cli, { execFileSync }, path, { test }

### Community 29 - "Palette Contrast"
Cohesion: 0.15
Nodes (7): _button_outline_text_color(), _contrast_ratio(), _derive_dark_palette(), format_master_md(), _palette_is_dark(), _relative_luminance(), _select_palette_for_mode()

### Community 31 - "config/config.json"
Cohesion: 0.18
Nodes (9): When you change X, also update Y table, Integrating an upstream repo procedure, config/config.json, Settings (environment variables), PWF_GATE_CAP / completion gate, Caveman integration design spec, REA analysis of caveman hooks, Caveman (JuliusBrussee/caveman) (+1 more)

### Community 32 - "Skill Format Standard"
Cohesion: 0.50
Nodes (3): Skill format standard design spec, Inventory, map, compare method, Skill body sections: Rules, Method, Check, Red flags, Files

### Community 33 - "Orchestrator Tools"
Cohesion: 0.33
Nodes (10): slug(), today(), bound(), changes(), inside(), makeTools(), observationFile(), real() (+2 more)

### Community 34 - "Plan Dir Tests"
Cohesion: 0.39
Nodes (8): has(), lacks(), refuses(), selected(), test-plan-dir.sh script, start(), stop(), XDG_CACHE_HOME

### Community 35 - "Marketplace Manifest"
Cohesion: 0.25
Nodes (7): description, name, owner, name, url, plugins, $schema

### Community 36 - "Orchestrator Dependencies"
Cohesion: 0.29
Nodes (7): dependencies, langchain, @langchain/core, @langchain/langgraph, @langchain/langgraph-checkpoint-sqlite, @langchain/ollama, zod

### Community 37 - "Observer Tests"
Cohesion: 0.46
Nodes (7): due(), fail(), json(), mklog(), must_fail(), PWF_OBSERVE_ROOT, test-observer.sh script

### Community 38 - "Central Config Spec"
Cohesion: 0.33
Nodes (4): tests workflow, Central config design spec, Config drift remediation spec, Strict zod schema for orchestrator config

### Community 39 - "LangGraph Design Spec"
Cohesion: 0.20
Nodes (10): LangGraph orchestrator design spec, SqliteSaver checkpointer, Workflow contract as a graph, Verification is code (verify command per task), brainstorming behaviour grader, brainstorming skill-fired grader, brainstorming-before-building eval prompt, debugging root-cause behaviour grader (+2 more)

### Community 40 - "Worktrees and Branch Finish"
Cohesion: 0.17
Nodes (11): finishing-a-development-branch skill, Typed discard confirmation, Integration menu (merge, PR, keep), Provenance-based worktree cleanup, using-git-worktrees skill, Verify clean test baseline, Detect existing isolation (GIT_DIR vs GIT_COMMON), Claude Code tool notes (+3 more)

### Community 42 - "Sample Package"
Cohesion: 0.33
Nodes (5): name, private, scripts, test, version

### Community 43 - "code-reviewer prompt"
Cohesion: 0.24
Nodes (7): Final whole-branch review and single fix pass, code-reviewer prompt, Declined to judge list, Implementer Prompt Template, projects:test-driven-development skill, Final whole-branch review, Task Reviewer Prompt Template

### Community 44 - "Drift Test"
Cohesion: 0.53
Nodes (4): fail(), test-drift.sh script, skill_format(), version()

### Community 45 - "Terse Experiment"
Cohesion: 0.40
Nodes (4): terse skill, Answer first, kill ceremony, caveman (upstream, Julius Brussee), Payload verbatim rule

### Community 46 - "List Plans Script"
Cohesion: 0.80
Nodes (4): list_plans(), root_error(), list-plans.sh script, verify_root()

### Community 49 - "Plan Select Test"
Cohesion: 0.38
Nodes (4): fail(), finish(), test-plan-select.sh script, XDG_CACHE_HOME

### Community 50 - "UI-UX Test"
Cohesion: 0.70
Nodes (4): fail(), PYTHONDONTWRITEBYTECODE, refused(), test-ui-ux.sh script

### Community 51 - "_resolve_color_mode"
Cohesion: 0.33
Nodes (3): _query_wants_dark(), _resolve_color_mode(), _style_is_dark_primary()

### Community 52 - "Repo Map Test"
Cohesion: 0.83
Nodes (3): fail(), hook(), test-repo-map.sh script

### Community 53 - "Repo Map Page"
Cohesion: 0.67
Nodes (3): Projects Repo Map page (repo-map.html), repo-map.html template (scripts/repo-map.html), Transit-map layout in earth tones

## Knowledge Gaps
- **80 isolated node(s):** `@langchain/core`, `@langchain/ollama`, `@types/node`, `typescript`, `HOME` (+75 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 335 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **23 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `Projects README` connect `Config and Evals Docs` to `Planning Gate Scripts`, `Debugging and Observer Docs`, `Eval Graders`, `Brainstorming and Parallel Agents`, `Worktrees and Branch Finish`, `Unified Plugin Design`, `Condition-Based Waiting`, `Executing Plans Workflow`, `Orchestrator Baseline`, `config/config.json`?**
  _High betweenness centrality (0.285) - this node is a cross-community bridge._
- **What connects `@langchain/core`, `@langchain/ollama`, `@types/node` to the rest of the system?**
  _80 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `Design Search Engine` be split into smaller, more focused modules?**
  _Cohesion score 0.05721153846153846 - nodes in this community are weakly interconnected._
- **Why does `planning-with-files skill` connect `Planning Gate Scripts` to `Executing Plans Workflow`, `Config and Evals Docs`, `Plan Attestation Ledger`, `init-session.sh`?**
  _High betweenness centrality (0.102) - this node is a cross-community bridge._
- **Should `Repo Map Build` be split into smaller, more focused modules?**
  _Cohesion score 0.07102040816326531 - nodes in this community are weakly interconnected._
- **Why does `Settings (environment variables)` connect `config/config.json` to `Config Sync Script`, `Config and Evals Docs`?**
  _High betweenness centrality (0.052) - this node is a cross-community bridge._
- **Should `Planning Gate Scripts` be split into smaller, more focused modules?**
  _Cohesion score 0.08076923076923077 - nodes in this community are weakly interconnected._