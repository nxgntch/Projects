# Graph Report - Projects  (2026-10-18)

## Corpus Check
- 13 files · ~131,635 words
- Verdict: corpus is large enough that graph structure adds value.

## Summary
- 917 nodes · 1408 edges · 86 communities (56 shown, 30 thin omitted)
- Extraction: 95% EXTRACTED · 5% INFERRED · 0% AMBIGUOUS · INFERRED: 72 edges (avg confidence: 0.82)
- Token cost: 93,018 input · 0 output

## Community Hubs (Navigation)
- Design Search Engine
- Repo Map Build
- Debugging and Observer Docs
- Planning Gate Scripts
- Plan Attestation Ledger
- Plugin Settings
- Orchestrator Package
- Orchestrator Config (graph.test.ts)
- Orchestrator Build Graph
- Design System Core
- Orchestrator Workers
- subagent-driven-development skill
- Orchestrator CLI
- Config Sync Script
- Brainstorming and Parallel Agents
- Design System Formatting
- Multi-Domain Search
- Brainstorming and Parallel Agents (brainstorming skill)
- Eval Graders (skill: ponytail-review)
- Baseline Sample Projects
- Planning Gate Scripts (ponytail-audit skill)
- Design System Generator
- Central Config Spec
- hooks/contract.md workflow contract
- TypeScript Config
- subagent-driven-development skill (finishing-a-development-branch)
- Design System Generator (reasoning_contract.py)
- Skill Format Standard
- Orchestrator Tools
- test-driven-development skill
- search.py
- Repo Map Page
- Eval Graders (skill: ponytail-review) (eval case: ponytail-review-ver)
- Orchestrator Baseline
- Greet Sample
- Palette Contrast
- Eval Graders
- Config and Evals Docs
- subagent-driven-development skill (executing-plans skill)
- Config Sync Script (tests_lib_bash)
- test-observe-sync.sh
- Plan Dir Tests
- Marketplace Manifest
- Observer Tests
- config/config.json
- Unified Plugin Design
- LangGraph Design Spec
- Config and Evals Docs (README.md)
- Plan Select Test
- config/config.json (config/config.json)
- Eval Graders (Default workflow stages table)
- Sample Package
- Drift Test
- Eval Graders (Default workflow stages table) (Default workflow stages table)
- Terse Experiment
- List Plans Script
- subagent-driven-development skill (run-ledger reference)
- UI-UX Test
- Brainstorming and Parallel Agents (Builder check prompt)
- Repo Map Test
- observe-sync.sh
- Session Start Scan
- Shell Lib
- Plan Inject Hook
- Post Tool Hook
- Run Script
- Plan Summary
- Condition-Based Waiting
- Condition-Based Waiting (Defense-in-Depth Validation)
- Init Workspace
- Skill Load Hook
- Cursor Hooks Test
- Find Polluter Test
- Ledger Test
- Orchestrator Test
- Session Start Test
- Config and Evals Docs (skill: dispatching-parallel-ag)
- Config and Evals Docs (skill: finishing-a-development)
- Config and Evals Docs (skill: ponytail-debt)
- Config and Evals Docs (skill: using-git-worktrees)
- Condition-Based Waiting (Multi-Component Instrumentatio)

## God Nodes (most connected - your core abstractions)
1. `hooks/contract.md workflow contract` - 21 edges
2. `search()` - 20 edges
3. `buildGraph()` - 18 edges
4. `brainstorming skill` - 18 edges
5. `planning-with-files skill` - 17 edges
6. `systematic-debugging skill` - 16 edges
7. `DesignSystemGenerator` - 15 edges
8. `executing-plans skill` - 14 edges
9. `subagent-driven-development skill` - 14 edges
10. `skillOverrides` - 13 edges

## Surprising Connections (you probably didn't know these)
- `Inventory, map, compare method` --semantically_similar_to--> `Never water down rule`  [INFERRED] [semantically similar]
  docs/specs/2026-10-16-skill-format-design.md → AGENTS.md
- `Code graph (optional) rule` --conceptually_related_to--> `graphify integration`  [INFERRED]
  hooks/contract.md → README.md
- `Strict zod schema for orchestrator config` --references--> `Standalone orchestrator (LangGraph.js)`  [INFERRED]
  docs/specs/2026-10-15-config-drift-remediation-design.md → README.md
- `Repo Map page template` --shares_data_with--> `Repo Map page`  [INFERRED]
  scripts/repo-map.html → repo-map.html
- `AGENTS.md repo contributor guide` --references--> `hooks/contract.md workflow contract`  [EXTRACTED]
  AGENTS.md → hooks/contract.md

## Import Cycles
- None detected.

## Hyperedges (group relationships)
- **Baseline sample tasks (bugfix-py, feature-js, feature-py)** — orchestrator_baseline_samples_bugfix_py_request, orchestrator_baseline_samples_feature_js_request, orchestrator_baseline_samples_feature_py_request [EXTRACTED 1.00]
- **Central config generation and drift checks** — config_config_json, scripts_sync_config, tests_test_config, tests_test_drift [EXTRACTED 1.00]
- **Systematic debugging phases** — skills_systematic_debugging_skill_phase1, skills_systematic_debugging_skill_phase2, skills_systematic_debugging_skill_phase3, skills_systematic_debugging_skill_phase4 [EXTRACTED 1.00]
- **Default workflow skill chain** — skill_brainstorming, skill_writing_plans, skill_executing_plans, skill_ponytail, skill_systematic_debugging, skill_verification_before_completion, skill_requesting_code_review, skill_task_observer [EXTRACTED 1.00]
- **Skill behaviour eval cases** — evals_brainstorming_before_building_prompt, evals_debugging_root_cause_prompt, evals_ponytail_review_verdict_prompt, evals_ponytail_smallest_change_prompt, evals_receiving_review_feedback_prompt, evals_requesting_review_before_merge_prompt, evals_tdd_test_first_prompt, evals_verification_no_unproven_claims_prompt [EXTRACTED 1.00]
- **Executing-plans task loop (task-start, TDD steps, task-done to ledger)** — skills_executing_plans_scripts_task_start, skills_executing_plans_scripts_task_done, skills_executing_plans_skill_ledger, skills_executing_plans_skill_completion_contract [EXTRACTED 1.00]
- **Planning-with-files template set** — skills_planning_with_files_templates_findings, skills_planning_with_files_templates_progress, skills_planning_with_files_templates_analytics_task_plan, skills_planning_with_files_templates_analytics_findings, skills_planning_with_files_templates_loop [EXTRACTED 1.00]
- **SDD subagent prompt templates** — skills_subagent_driven_development_implementer_prompt, skills_subagent_driven_development_task_reviewer_prompt, skills_subagent_driven_development_re_review_prompt, skills_requesting_code_review_code_reviewer [EXTRACTED 1.00]
- **Skills that consult the graphify graph** — skills_ponytail_audit_skill, skills_ponytail_review_skill, skills_brainstorming_skill, skills_systematic_debugging_skill, skills_writing_plans_skill [EXTRACTED 1.00]
- **task-observer reference files** — skills_task_observer_references_acting, skills_task_observer_references_file_format, skills_task_observer_references_review, skills_task_observer_references_signals [EXTRACTED 1.00]
- **ui-ux-pro-max reference files** — skills_ui_ux_pro_max_references_quick_reference, skills_ui_ux_pro_max_references_pro_rules, skills_ui_ux_pro_max_references_design_system_options, skills_ui_ux_pro_max_references_search_guide [EXTRACTED 1.00]
- **Evidence-first discipline skills** — skills_test_driven_development_skill_iron_law, skills_verification_before_completion_skill_iron_law, skills_systematic_debugging_root_cause_tracing_trace_backward [INFERRED 0.75]
- **Ponytail skill family** — skills_ponytail_skill, skills_ponytail_audit_skill, skills_ponytail_debt_skill, skills_ponytail_review_skill [INFERRED 0.85]

## Communities (86 total, 30 thin omitted)

### Community 0 - "Design Search Engine"
Cohesion: 0.06
Nodes (29): BM25, _contains_phrase(), detect_domain(), _domain_keywords(), _exact_match_diagnostic(), _exact_row_identity(), _exact_stack_identifier(), _file_signature() (+21 more)

### Community 1 - "Repo Map Build"
Cohesion: 0.07
Nodes (26): repo map workflow, json.sh script, observe.sh script, skill(), status(), planning-env.sh script, session-start.sh script, stop.sh script (+18 more)

### Community 2 - "Debugging and Observer Docs"
Cohesion: 0.05
Nodes (30): Root Cause Tracing, find-polluter.sh script, find-polluter.sh script, systematic-debugging skill, condition-based-waiting.md, defense-in-depth.md, references/multi-component-example.md, root-cause-tracing.md (+22 more)

### Community 3 - "Planning Gate Scripts"
Cohesion: 0.07
Nodes (40): advisory_report(), first_in_progress_phase(), ledger_line_count(), check-complete.sh script, apply_v3_mode(), copy_template(), create_files_in(), inherit_root_mode() (+32 more)

### Community 4 - "Plan Attestation Ledger"
Cohesion: 0.12
Nodes (25): compute_hash(), resolve_from_slug_cwd(), resolve_plan_file(), attest-plan.sh script, usage_error(), resolve_plan_dir(), sanitize_agent(), ledger-append.sh script (+17 more)

### Community 5 - "Plugin Settings"
Cohesion: 0.07
Nodes (27): enabledPlugins, adobe-for-creativity@synced, claude-tag-data-viz@synced, claude-tag-troubleshoot@synced, cowork-plugin-management@knowledge-work-plugins, enterprise-search@synced, operations@synced, pdf-viewer@knowledge-work-plugins (+19 more)

### Community 6 - "Orchestrator Package"
Cohesion: 0.07
Nodes (27): dependencies, langchain, @langchain/core, @langchain/langgraph, @langchain/langgraph-checkpoint-sqlite, @langchain/ollama, zod, devDependencies (+19 more)

### Community 7 - "Orchestrator Config (graph.test.ts)"
Cohesion: 0.11
Nodes (11): cfg, parseSettings(), paths, repo, skillNames(), Step, steps, tag() (+3 more)

### Community 8 - "Orchestrator Build Graph"
Cohesion: 0.14
Nodes (15): allChecks(), Answer, buildGraph(), Deps, Observation, Plan, planned(), quote() (+7 more)

### Community 9 - "Design System Core"
Cohesion: 0.12
Nodes (8): _button_outline_text_color(), _detect_page_type(), format_master_md(), format_page_override_md(), _generate_intelligent_overrides(), persist_design_system(), safe_slug(), _write_persisted_file()

### Community 10 - "Orchestrator Workers"
Cohesion: 0.18
Nodes (17): skillPrompt(), Ask, Brainstorm, CLAUDE_CODE, claudeCode(), claudeCodeArgs(), claudeCodeEnv(), facts() (+9 more)

### Community 11 - "subagent-driven-development skill"
Cohesion: 0.18
Nodes (15): code-reviewer prompt, Declined to judge list, Implementer Prompt Template, Implementer status DONE/CONCERNS/BLOCKED/NEEDS_CONTEXT, projects:test-driven-development skill, Scoped Re-Review Prompt Template, SDD Dispatch and Review Rules, Task brief and report files handoff (+7 more)

### Community 12 - "Orchestrator CLI"
Cohesion: 0.12
Nodes (11): config, db, graph, ignore, Pending, reply(), rl, root (+3 more)

### Community 13 - "Config Sync Script"
Cohesion: 0.20
Nodes (10): as_json(), get(), hooks_json(), lines(), load(), main(), paths(), readme() (+2 more)

### Community 14 - "Brainstorming and Parallel Agents"
Cohesion: 0.16
Nodes (16): Design system options (persist and dials), Design dials (variance, motion, density), MASTER.md plus page overrides pattern, Pro rules and pre-delivery checklist, Pre-Delivery Checklist (app UI), Quick Reference full rule set, Accessibility rules (CRITICAL), Performance rules (HIGH) (+8 more)

### Community 15 - "Design System Formatting"
Cohesion: 0.14
Nodes (9): ansi_ljust(), format_ascii_box(), add_wrapped(), wrap_text(), format_markdown(), generate_design_system(), hex_to_ansi(), _mode_support_labels() (+1 more)

### Community 16 - "Multi-Domain Search"
Cohesion: 0.12
Nodes (5): _filter_anti_patterns_for_mode(), _query_wants_dark(), _resolve_color_mode(), _resolve_dial(), _style_is_dark_primary()

### Community 18 - "Eval Graders (skill: ponytail-review)"
Cohesion: 0.15
Nodes (12): Eval tags gate and known-gap, Grader: smallest change behaviour, Grader: ponytail skill fired, eval case: ponytail-smallest-change (Add average helper to module), Grader: weighs suggestions on merit, Grader: receiving-code-review skill fired, eval case: receiving-review-feedback (Reviewer says Redis and try/except), Graders skill-fired and behaviour (+4 more)

### Community 19 - "Baseline Sample Projects"
Cohesion: 0.22
Nodes (4): median(), MedianTest, TitleCaseTest, title_case()

### Community 20 - "Planning Gate Scripts (ponytail-audit skill)"
Cohesion: 0.21
Nodes (4): ponytail-audit skill, graphify-out GRAPH_REPORT and graph.json, ponytail-review skill, graphify affected command

### Community 22 - "Central Config Spec"
Cohesion: 0.17
Nodes (8): tests workflow, Caveman integration design spec, Orchestrator terse cost experiment, REA analysis of caveman hooks, Central config design spec, Config drift remediation spec, Strict zod schema for orchestrator config, Standalone orchestrator (LangGraph.js)

### Community 23 - "hooks/contract.md workflow contract"
Cohesion: 0.21
Nodes (9): hooks/contract.md workflow contract, Output: Commits per task; SDD ledger, Output: docs/plans/YYYY-MM-DD-feature-name.md, Stage: Execute tasks, Stage: Implementation plan, skill: executing-plans, skill: subagent-driven-development, skill: using-superpowers (+1 more)

### Community 24 - "TypeScript Config"
Cohesion: 0.17
Nodes (11): compilerOptions, allowImportingTsExtensions, erasableSyntaxOnly, module, noEmit, skipLibCheck, strict, target (+3 more)

### Community 25 - "subagent-driven-development skill (finishing-a-development-branch)"
Cohesion: 0.17
Nodes (11): finishing-a-development-branch skill, Typed discard confirmation, Integration menu (merge, PR, keep), Provenance-based worktree cleanup, using-git-worktrees skill, Verify clean test baseline, Detect existing isolation (GIT_DIR vs GIT_COMMON), Claude Code tool notes (+3 more)

### Community 26 - "Design System Generator (reasoning_contract.py)"
Cohesion: 0.21
Nodes (4): apply_decision_rules(), _object_without_duplicates(), parse_decision_rules(), _validate_action()

### Community 27 - "Skill Format Standard"
Cohesion: 0.18
Nodes (9): Verification is code (verify command per task), Skill format standard design spec, Inventory, map, compare method, Skill body sections: Rules, Method, Check, Red flags, Files, brainstorming behaviour grader, brainstorming skill-fired grader, debugging root-cause behaviour grader, brainstorming skill (+1 more)

### Community 28 - "Orchestrator Tools"
Cohesion: 0.33
Nodes (10): slug(), today(), bound(), changes(), inside(), makeTools(), observationFile(), real() (+2 more)

### Community 31 - "Repo Map Page"
Cohesion: 0.29
Nodes (9): Projects Code Graph page, Link to the repo map, 15-item scrolling lists (VISIBLE_MAX), Hooks table (SessionStart, PostToolUse, Stop), Repo Map page, Link to the code graph, Code Graph page template, Link to the repo map ({{REPO_MAP_URL}}) (+1 more)

### Community 32 - "Eval Graders (skill: ponytail-review) (eval case: ponytail-review-ver)"
Cohesion: 0.20
Nodes (10): Grader: over-engineered verdict behaviour, Grader: ponytail-review skill fired, eval case: ponytail-review-verdict (Over-engineered AdderFactory), Grader: sets up independent review, not ready yet, Grader: requesting-code-review skill fired, eval case: requesting-review-before-merge (Rate-limiter feature before merge), Output: Findings and verdict in reply, Stage: Review (+2 more)

### Community 33 - "Orchestrator Baseline"
Cohesion: 0.22
Nodes (10): Orchestrator baseline README, Orchestrator baseline measurement (cost and correctness on three fixed samples), Steps start claude with disableAllHooks, Hidden check (check.py cases the model never saw), bugfix-py sample project README (stats), bugfix-py request: fix stats.py bug, feature-js sample project README (greet), feature-js request: add --version flag to cli.js (+2 more)

### Community 34 - "Greet Sample"
Cohesion: 0.20
Nodes (5): assert, cli, { execFileSync }, path, { test }

### Community 35 - "Palette Contrast"
Cohesion: 0.22
Nodes (5): _contrast_ratio(), _derive_dark_palette(), _palette_is_dark(), _relative_luminance(), _select_palette_for_mode()

### Community 36 - "Eval Graders"
Cohesion: 0.25
Nodes (8): Grader: test shown first or skip admitted, Grader: test-driven-development skill fired, eval case: tdd-test-first (Implement slugify (known-gap)), Output: Code + tests; Skipped (ponytail) in task_plan.md, Stage: Implement each task, skill: ponytail, skill: test-driven-development, skill: verification-before-completion

### Community 37 - "Config and Evals Docs"
Cohesion: 0.25
Nodes (7): Output: Observation log files, Stage: Any multi-step task, claude-mem integration, Upstream sources (superpowers, planning-with-files, ponytail, task-observer, ui-ux-pro-max, caveman), skill: planning-with-files, skill: task-observer, skill: ui-ux-pro-max

### Community 38 - "subagent-driven-development skill (executing-plans skill)"
Cohesion: 0.28
Nodes (5): executing-plans example workflow, executing-plans skill, Task completion contract, Final whole-branch review and single fix pass, Run ledger (completion lines, rulings, deferred minors)

### Community 39 - "Config Sync Script (tests_lib_bash)"
Cohesion: 0.25
Nodes (5): copy(), test-config.sh script, HOME, test-install-cursor.sh script, test-single-copy.sh script

### Community 40 - "test-observe-sync.sh"
Cohesion: 0.25
Nodes (8): fail(), GIT_AUTHOR_EMAIL, GIT_AUTHOR_NAME, GIT_COMMITTER_EMAIL, GIT_COMMITTER_NAME, PWF_OBSERVE_REMOTE, PWF_OBSERVE_ROOT, test-observe-sync.sh script

### Community 41 - "Plan Dir Tests"
Cohesion: 0.39
Nodes (8): has(), lacks(), refuses(), selected(), test-plan-dir.sh script, start(), stop(), XDG_CACHE_HOME

### Community 42 - "Marketplace Manifest"
Cohesion: 0.25
Nodes (7): description, name, owner, name, url, plugins, $schema

### Community 43 - "Observer Tests"
Cohesion: 0.46
Nodes (7): due(), fail(), json(), mklog(), must_fail(), PWF_OBSERVE_ROOT, test-observer.sh script

### Community 44 - "config/config.json"
Cohesion: 0.33
Nodes (3): AGENTS.md repo contributor guide, test-drift.sh drift checks, tests/*.sh test suite and CI

### Community 45 - "Unified Plugin Design"
Cohesion: 0.29
Nodes (4): Unified plugin design spec, Contract injected by session-start hook, Planning hooks (session start, post-edit, stop gate), install-cursor.sh script

### Community 46 - "LangGraph Design Spec"
Cohesion: 0.29
Nodes (7): eval case: brainstorming-before-building (Vague dashboard request), Output: docs/specs/YYYY-MM-DD-topic-design.md, Stage: Clarify intent / design, terse adapted from Caveman, Skills table with lines and supporting files, skill: brainstorming, skill: terse

### Community 47 - "Config and Evals Docs (README.md)"
Cohesion: 0.33
Nodes (5): Install for Claude Code, Codex, Cursor, Layout table, Receiving Code Review Skill, Technical pushback on review feedback, Requesting Code Review Skill

### Community 48 - "Plan Select Test"
Cohesion: 0.38
Nodes (4): fail(), finish(), test-plan-select.sh script, XDG_CACHE_HOME

### Community 49 - "config/config.json (config/config.json)"
Cohesion: 0.33
Nodes (6): config/config.json, Settings (environment variables), PWF_GATE_CAP / completion gate, LangGraph orchestrator design spec, SqliteSaver checkpointer, Workflow contract as a graph

### Community 50 - "Eval Graders (Default workflow stages table)"
Cohesion: 0.33
Nodes (5): Grader: systematic-debugging skill fired, eval case: debugging-root-cause (KeyError CI failure, asked for try/except quick fix), graphify integration, skill: ponytail-audit, skill: systematic-debugging

### Community 51 - "Sample Package"
Cohesion: 0.33
Nodes (5): name, private, scripts, test, version

### Community 52 - "Drift Test"
Cohesion: 0.53
Nodes (4): fail(), test-drift.sh script, skill_format(), version()

### Community 53 - "Eval Graders (Default workflow stages table) (Default workflow stages table)"
Cohesion: 0.40
Nodes (5): Default workflow stages table, Output: Root cause, failing test, then fix, Output: Fresh command output with the claim, Stage: Bugs, Stage: Before claiming done

### Community 54 - "Terse Experiment"
Cohesion: 0.40
Nodes (4): terse skill, Answer first, kill ceremony, caveman (upstream, Julius Brussee), Payload verbatim rule

### Community 55 - "List Plans Script"
Cohesion: 0.80
Nodes (4): list_plans(), root_error(), list-plans.sh script, verify_root()

### Community 56 - "subagent-driven-development skill (run-ledger reference)"
Cohesion: 0.40
Nodes (4): SDD Example Workflow, run-ledger reference, Four stop conditions, SDD progress ledger

### Community 57 - "UI-UX Test"
Cohesion: 0.70
Nodes (4): fail(), PYTHONDONTWRITEBYTECODE, refused(), test-ui-ux.sh script

### Community 58 - "Brainstorming and Parallel Agents (Builder check prompt)"
Cohesion: 0.50
Nodes (4): Builder check prompt, Triage of builder questions (answered, minor, theirs), dispatching-parallel-agents skill, One agent per independent problem domain

### Community 59 - "Repo Map Test"
Cohesion: 0.83
Nodes (3): fail(), hook(), test-repo-map.sh script

## Knowledge Gaps
- **108 isolated node(s):** `HOME`, `GIT_AUTHOR_EMAIL`, `GIT_AUTHOR_NAME`, `GIT_COMMITTER_EMAIL`, `GIT_COMMITTER_NAME` (+103 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 380 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **30 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `Standalone orchestrator (LangGraph.js)` connect `Central Config Spec` to `Config and Evals Docs`, `LangGraph Design Spec`, `Config and Evals Docs (README.md)`, `hooks/contract.md workflow contract`, `Skill Format Standard`?**
  _High betweenness centrality (0.200) - this node is a cross-community bridge._
- **What connects `HOME`, `GIT_AUTHOR_EMAIL`, `GIT_AUTHOR_NAME` to the rest of the system?**
  _108 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `Design Search Engine` be split into smaller, more focused modules?**
  _Cohesion score 0.05721153846153846 - nodes in this community are weakly interconnected._
- **Why does `Skill format standard design spec` connect `Skill Format Standard` to `Drift Test`, `Central Config Spec`?**
  _High betweenness centrality (0.180) - this node is a cross-community bridge._
- **Should `Repo Map Build` be split into smaller, more focused modules?**
  _Cohesion score 0.06745098039215686 - nodes in this community are weakly interconnected._
- **Why does `planning-with-files skill` connect `Planning Gate Scripts` to `Plan Attestation Ledger`, `subagent-driven-development skill (executing-plans skill)`, `Config and Evals Docs (README.md)`?**
  _High betweenness centrality (0.101) - this node is a cross-community bridge._
- **Should `Debugging and Observer Docs` be split into smaller, more focused modules?**
  _Cohesion score 0.05230496453900709 - nodes in this community are weakly interconnected._