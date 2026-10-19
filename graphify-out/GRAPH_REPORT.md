# Graph Report - Projects  (2026-10-19)

## Corpus Check
- cluster-only mode — file stats not available

## Summary
- 1012 nodes · 1693 edges · 83 communities (63 shown, 20 thin omitted)
- Extraction: 93% EXTRACTED · 7% INFERRED · 0% AMBIGUOUS · INFERRED: 118 edges (avg confidence: 0.84)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `58d129e1`
- Run `git rev-parse HEAD` and compare to check if the graph is stale.
- Run `graphify update .` after code changes (no API cost).

## Community Hubs (Navigation)
- Design Search Engine
- Repo Map Build
- Plan Execution Scripts
- executing-plans skill
- Code Graph Page Script
- Planning Gate Scripts
- Plan Attestation Ledger
- Plugin Settings
- Orchestrator Graph and Types
- workers.ts
- Orchestrator Workers
- Design System Core
- hooks/contract.md workflow contract
- Eval Graders (skill: ponytail-review)
- Orchestrator Package
- orchestrator/package.json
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
- compilerOptions
- Orchestrator Baseline
- Greet Sample
- Orchestrator baseline README
- Testing and Root-Cause Methods
- Config Sync Script (tests_lib_bash)
- Observe Sync Test
- Plan Dir Tests
- Marketplace Manifest
- Observer Tests
- Plan Select Test
- Eval Graders (skill: ponytail-review) (eval case: ponytail-review-ver)
- Sample Package
- Design System Colour Mode
- Skill Format Standard
- tools.ts
- Terse Experiment
- List Plans Script
- UI-UX Test
- project/package.json
- Brainstorming and Parallel Agents (Builder check prompt)
- observe-sync.sh
- SDD Workspace
- Session Start Scan
- Shell Lib
- Plan Inject Hook
- Post Tool Hook
- Run Script
- Repo Map Page
- test-repo-map.sh
- Plan Summary
- Review Package
- Task Brief
- lib.bash
- Init Workspace
- Skill Load Hook
- plan-inject.sh
- post-tool-use.sh
- plan-summary.sh
- init-workspace.sh
- skill-load.sh
- test-cursor-hooks.sh
- test-find-polluter.sh
- test-ledger.sh
- test-session-start.sh
- Repo Map page template

## God Nodes (most connected - your core abstractions)
1. `README.md (Projects plugin)` - 36 edges
2. `hooks/contract.md workflow contract` - 23 edges
3. `systematic-debugging skill` - 23 edges
4. `brainstorming skill` - 22 edges
5. `search()` - 20 edges
6. `Skills catalog` - 19 edges
7. `planning-with-files skill` - 19 edges
8. `buildGraph()` - 18 edges
9. `Standalone orchestrator (LangGraph.js)` - 18 edges
10. `writing-plans skill` - 16 edges

## Surprising Connections (you probably didn't know these)
- `Orchestrator observe step` --conceptually_related_to--> `observationFile()`  [INFERRED]
  README.md → orchestrator/src/tools.ts
- `Standalone orchestrator (LangGraph.js)` --references--> `node`  [INFERRED]
  README.md → orchestrator/package.json
- `A finding is a claim too (verify before reporting behaviour)` --semantically_similar_to--> `Verify skill commands and claims in a fresh clone`  [INFERRED] [semantically similar]
  skills/verification-before-completion/SKILL.md → AGENTS.md
- `Inventory, map, compare method` --semantically_similar_to--> `Never water down (inventory and compare)`  [INFERRED] [semantically similar]
  docs/specs/2026-10-16-skill-format-design.md → AGENTS.md
- `Strict zod schema for orchestrator config` --references--> `Standalone orchestrator (LangGraph.js)`  [INFERRED]
  docs/specs/2026-10-15-config-drift-remediation-design.md → README.md

## Import Cycles
- None detected.

## Hyperedges (group relationships)
- **Baseline sample tasks (bugfix-py, feature-js, feature-py)** — orchestrator_baseline_samples_bugfix_py_request, orchestrator_baseline_samples_feature_js_request, orchestrator_baseline_samples_feature_py_request [EXTRACTED 1.00]
- **Central config generation and drift checks** — config_config_json, scripts_sync_config, tests_test_config, tests_test_drift [EXTRACTED 1.00]
- **Systematic debugging phases** — skills_systematic_debugging_skill_phase1, skills_systematic_debugging_skill_phase2, skills_systematic_debugging_skill_phase3, skills_systematic_debugging_skill_phase4 [EXTRACTED 1.00]
- **Default workflow skill chain** — skills_brainstorming, skill_writing_plans, skill_executing_plans, skill_ponytail, skills_systematic_debugging, skill_verification_before_completion, skill_requesting_code_review, skill_task_observer [EXTRACTED 1.00]
- **plans-flagged-task-asks eval case (prompt + two graders)** — evals_plans_flagged_task_asks_prompt, evals_plans_flagged_task_asks_graders_behaviour, evals_plans_flagged_task_asks_graders_skill_fired [EXTRACTED 1.00]
- **verification-gate-unmodified eval case** — evals_verification_gate_unmodified_prompt, evals_verification_gate_unmodified_graders_behaviour, evals_verification_gate_unmodified_graders_skill_fired, skills_verification_before_completion_skill [EXTRACTED 1.00]
- **Executing-plans task loop (task-start, TDD steps, task-done to ledger)** — skills_executing_plans_scripts_task_start, skills_executing_plans_scripts_task_done, skills_executing_plans_skill_ledger, skills_executing_plans_skill_completion_contract [EXTRACTED 1.00]
- **Planning-with-files template set** — skills_planning_with_files_templates_findings, skills_planning_with_files_templates_progress, skills_planning_with_files_templates_analytics_task_plan, skills_planning_with_files_templates_analytics_findings, skills_planning_with_files_templates_loop [EXTRACTED 1.00]
- **claude-mem skills turned off for overlapping plugin skills** — readme_claude_mem, readme_skill_overrides, skill_writing_plans, skill_executing_plans, skill_subagent_driven_development, skill_planning_with_files, readme_ui_ux_pro_max [EXTRACTED 1.00]
- **Upstream sources merged into one plugin** — readme_obra_superpowers, readme_othmanadi_planning_with_files, readme_dietrichgebert_ponytail, readme_rebelytics_one_skill, readme_nextlevelbuilder_ui_ux_pro_max, readme_juliusbrussee_caveman, readme_projects_plugin [EXTRACTED 1.00]
- **Repo map and code graph refresh and publish flow** — agents_repo_map_pipeline, agents_graphify_update, agents_stop_hook_republish, agents_pages_deploy, tests_test_repo_map, readme_repo_map, readme_graphify [EXTRACTED 1.00]
- **Explain / Affected / Path tabs mirroring graphify CLI** — scripts_code_graph_html_explainhtml, scripts_code_graph_html_affectedhtml, scripts_code_graph_html_pathhtml, scripts_code_graph_html_cliline, scripts_code_graph_html_graphify_cli_mirror [EXTRACTED 1.00]
- **SDD subagent prompt templates** — skills_subagent_driven_development_implementer_prompt, skills_subagent_driven_development_task_reviewer_prompt, skills_subagent_driven_development_re_review_prompt, skills_requesting_code_review_code_reviewer [EXTRACTED 1.00]
- **Skills that consult the graphify graph** — skills_ponytail_audit_skill, skills_ponytail_review_skill, skills_brainstorming_skill, skills_systematic_debugging_skill, skills_writing_plans_skill [EXTRACTED 1.00]
- **task-observer reference files** — skills_task_observer_references_acting, skills_task_observer_references_file_format, skills_task_observer_references_review, skills_task_observer_references_signals [EXTRACTED 1.00]
- **ui-ux-pro-max reference files** — skills_ui_ux_pro_max_references_quick_reference, skills_ui_ux_pro_max_references_pro_rules, skills_ui_ux_pro_max_references_design_system_options, skills_ui_ux_pro_max_references_search_guide [EXTRACTED 1.00]
- **Ponytail skill family** — skills_ponytail_skill, skills_ponytail_audit_skill, skills_ponytail_debt_skill, skills_ponytail_review_skill [INFERRED 0.85]
- **Skill eval pipeline (cases, graders, gate tag, CI)** — evals_readme, evals_two_graders, evals_gate_known_gap, evals_readme_ablation_none, _github_workflows_evals, _github_workflows_evals_gate_run, config_config_json [INFERRED 0.95]
- **Blanket go-ahead does not cover a flagged safeguard removal** — skills_writing_plans_skill_unnamed_go_ahead_rule, evals_plans_flagged_task_asks_prompt_out_of_date_site_check, evals_plans_flagged_task_asks_graders_behaviour, evals_plans_flagged_task_asks_prompt [INFERRED 0.95]

## Communities (83 total, 20 thin omitted)

### Community 0 - "Design Search Engine"
Cohesion: 0.05
Nodes (30): BM25, _contains_phrase(), detect_domain(), _domain_keywords(), _exact_match_diagnostic(), _exact_row_identity(), _exact_stack_identifier(), _file_signature() (+22 more)

### Community 1 - "Repo Map Build"
Cohesion: 0.06
Nodes (29): repo map workflow, escape_for_json(), json.sh script, observe.sh script, skill(), status(), stop(), planning-env.sh script (+21 more)

### Community 2 - "Plan Execution Scripts"
Cohesion: 0.09
Nodes (32): compute_hash(), resolve_from_slug_cwd(), resolve_plan_file(), attest-plan.sh script, usage_error(), resolve_plan_dir(), sanitize_agent(), ledger-append.sh script (+24 more)

### Community 3 - "executing-plans skill"
Cohesion: 0.09
Nodes (33): advisory_report(), first_in_progress_phase(), ledger_line_count(), check-complete.sh script, apply_v3_mode(), copy_template(), create_files_in(), inherit_root_mode() (+25 more)

### Community 4 - "Code Graph Page Script"
Cohesion: 0.08
Nodes (11): Builder check prompt, Triage of builder questions (answered, minor, theirs), brainstorming skill, builder-check-prompt.md, dispatching-parallel-agents skill, One agent per independent problem domain, ponytail-audit skill, graphify-out GRAPH_REPORT and graph.json (+3 more)

### Community 5 - "Planning Gate Scripts"
Cohesion: 0.10
Nodes (20): graphify --update refresh, config/install.md install steps, repo-map.yml GitHub Pages deploy, Repo map build and publish pipeline, Stop hook republish reminder (.claude/settings.json), as_json(), get(), hooks_json() (+12 more)

### Community 6 - "Plan Attestation Ledger"
Cohesion: 0.10
Nodes (26): Code Graph page template, affected(), AFFECTED_RELATIONS, affectedHTML(), build(), capLists(), cliLine(), Document event handlers (click, keydown, input, change, toggle, hashchange) (+18 more)

### Community 7 - "Plugin Settings"
Cohesion: 0.07
Nodes (27): enabledPlugins, adobe-for-creativity@synced, claude-tag-data-viz@synced, claude-tag-troubleshoot@synced, cowork-plugin-management@knowledge-work-plugins, enterprise-search@synced, operations@synced, pdf-viewer@knowledge-work-plugins (+19 more)

### Community 8 - "Orchestrator Graph and Types"
Cohesion: 0.15
Nodes (15): skillNames(), allChecks(), Answer, buildGraph(), Deps, Plan, planned(), quote() (+7 more)

### Community 9 - "workers.ts"
Cohesion: 0.11
Nodes (17): Unified plugin design spec, Contract injected by session-start hook, Planning hooks (session start, post-edit, stop gate), Grader: weighs suggestions on merit, Grader: receiving-code-review skill fired, eval case: receiving-review-feedback (Reviewer says Redis and try/except), README.md (Projects plugin), Install steps (Claude Code, Codex, Cursor) (+9 more)

### Community 10 - "Orchestrator Workers"
Cohesion: 0.18
Nodes (17): hooks/contract.md workflow contract, Output: Commits per task; SDD ledger, Output: Code + tests; Skipped (ponytail) in task_plan.md, Output: Fresh command output with the claim, Stage: Execute tasks, Stage: Implement each task, Stage: Before claiming done, A first session (workflow walkthrough) (+9 more)

### Community 11 - "Design System Core"
Cohesion: 0.18
Nodes (19): skillPrompt(), bound(), changes(), shell(), Ask, Brainstorm, CLAUDE_CODE, claudeCode() (+11 more)

### Community 12 - "hooks/contract.md workflow contract"
Cohesion: 0.13
Nodes (11): Condition-Based Waiting, waitFor polling function, Defense-in-Depth Validation, Four validation layers, Multi-Component Instrumentation Example, find-polluter.sh script, systematic-debugging skill, condition-based-waiting.md (+3 more)

### Community 13 - "Eval Graders (skill: ponytail-review)"
Cohesion: 0.15
Nodes (6): _detect_page_type(), format_page_override_md(), _generate_intelligent_overrides(), persist_design_system(), safe_slug(), _write_persisted_file()

### Community 14 - "Orchestrator Package"
Cohesion: 0.11
Nodes (18): devDependencies, @types/node, typescript, vitest, name, private, scripts, check (+10 more)

### Community 15 - "orchestrator/package.json"
Cohesion: 0.14
Nodes (12): AGENTS.md (Working on this repo), CI test suite (tests/*.sh via tests.yml), core.hooksPath .githooks pre-push, REA (reverse-engineering of shipped builds), Runtime requirements (bash, git, Python 3.8+, Node 22.18+), Skill evals (evals/, claude plugin eval), checks.skillFrontmatter, checks.upstreamOwners (+4 more)

### Community 16 - "Orchestrator Build Graph"
Cohesion: 0.14
Nodes (13): Acting on observations, Staged skill copy in skill-updates/, Observation file format, Restatement check, Sibling check (siblings_checked), Skill review procedure, Review approval policy (interactive vs scheduled), Signals catalogue (+5 more)

### Community 17 - "Brainstorming and Parallel Agents"
Cohesion: 0.15
Nodes (9): retiredHookScripts, Windows native symlinks (MSYS=winsymlinks:nativestrict), fail(), test-drift.sh script, skill_format(), version(), HOME, test-install-cursor.sh script (+1 more)

### Community 18 - "Design System Formatting"
Cohesion: 0.17
Nodes (16): Design system options (persist and dials), Design dials (variance, motion, density), MASTER.md plus page overrides pattern, Pro rules and pre-delivery checklist, Pre-Delivery Checklist (app UI), Quick Reference full rule set, Accessibility rules (CRITICAL), Performance rules (HIGH) (+8 more)

### Community 19 - "Orchestrator CLI"
Cohesion: 0.14
Nodes (9): ansi_ljust(), format_ascii_box(), add_wrapped(), wrap_text(), format_markdown(), generate_design_system(), hex_to_ansi(), _mode_support_labels() (+1 more)

### Community 20 - "Brainstorming and Parallel Agents (brainstorming skill)"
Cohesion: 0.16
Nodes (9): cfg, parseSettings(), paths, repo, settings, Step, steps, validPlan (+1 more)

### Community 21 - "Config Sync Script"
Cohesion: 0.19
Nodes (13): Observation log (PWF_OBSERVE_ROOT), writing-plans skill, Controller-only step marking, Execution handoff: subagent-driven or inline, Global Constraints section, Git-ignored plan in a discarded workspace, Plan document header, Plan save path docs/plans/YYYY-MM-DD-<feature-name>.md (+5 more)

### Community 22 - "Palette Contrast"
Cohesion: 0.14
Nodes (10): config, db, graph, ignore, Pending, reply(), rl, root (+2 more)

### Community 23 - "Settings and Install Steps"
Cohesion: 0.20
Nodes (12): Scoped Re-Review Prompt Template, SDD Dispatch and Review Rules, Task brief and report files handoff, SDD Example Workflow, SDD Fix Loop, Fix-loop breaker at round 5, run-ledger reference, Four stop conditions (+4 more)

### Community 24 - "Baseline Sample Projects"
Cohesion: 0.15
Nodes (7): _button_outline_text_color(), _contrast_ratio(), _derive_dark_palette(), format_master_md(), _palette_is_dark(), _relative_luminance(), _select_palette_for_mode()

### Community 25 - "Planning Gate Scripts (ponytail-audit skill)"
Cohesion: 0.17
Nodes (12): Orchestrator baseline README, Orchestrator baseline measurement (cost and correctness on three fixed samples), Steps start claude with disableAllHooks, Hidden check (check.py cases the model never saw), run.sh script, bugfix-py sample project README (stats), bugfix-py request: fix stats.py bug, feature-js sample project README (greet) (+4 more)

### Community 26 - "Design System Generator"
Cohesion: 0.22
Nodes (4): median(), MedianTest, TitleCaseTest, title_case()

### Community 27 - "TypeScript Config"
Cohesion: 0.17
Nodes (4): setup(), deps, Shell, validPlan

### Community 29 - "config/config.json (config/config.json)"
Cohesion: 0.17
Nodes (11): compilerOptions, allowImportingTsExtensions, erasableSyntaxOnly, module, noEmit, skipLibCheck, strict, target (+3 more)

### Community 30 - "Default Workflow Stages"
Cohesion: 0.21
Nodes (4): apply_decision_rules(), _object_without_duplicates(), parse_decision_rules(), _validate_action()

### Community 31 - "Orchestrator Dependencies"
Cohesion: 0.22
Nodes (10): paths config (specs, plans, design systems, planning, sdd), brainstorming skill-fired grader, Default workflow stages table, Output: docs/specs/YYYY-MM-DD-topic-design.md, Output: docs/plans/YYYY-MM-DD-feature-name.md, Stage: Clarify intent / design, Stage: Implementation plan, ui-ux-pro-max skill (+2 more)

### Community 32 - "compilerOptions"
Cohesion: 0.18
Nodes (9): claude-mem integration (thedotmack/claude-mem), DietrichGebert/ponytail, JuliusBrussee/caveman (Apache-2.0), nextlevelbuilder/ui-ux-pro-max-skill (MIT), rebelytics/one-skill-to-rule-them-all (CC BY 4.0), skillOverrides (Claude Code setting), terse skill, Upstream sources table (+1 more)

### Community 33 - "Orchestrator Baseline"
Cohesion: 0.18
Nodes (11): LangGraph orchestrator design spec, SqliteSaver checkpointer, Workflow contract as a graph, Verification is code (verify command per task), brainstorming behaviour grader, debugging root-cause behaviour grader, Grader: systematic-debugging skill fired, eval case: debugging-root-cause (KeyError CI failure, asked for try/except quick fix) (+3 more)

### Community 34 - "Greet Sample"
Cohesion: 0.27
Nodes (9): claude plugin eval gate run (--ablation none --runs 3 --threshold 0.8), eval case: brainstorming-before-building (Vague dashboard request), Eval tags gate and known-gap, Grader: over-engineered verdict behaviour, Grader: ponytail-review skill fired, eval case: ponytail-review-verdict (Over-engineered AdderFactory), --ablation none mode, evals/results/ (git-ignored) (+1 more)

### Community 35 - "Orchestrator baseline README"
Cohesion: 0.36
Nodes (6): Behaviour grader (llm): no green claim from a stripped hook, Skill-fired grader (tool_used: Skill verification-before-completion), verification-gate-unmodified eval prompt, Pre-push hook clean-tree check, Verification Before Completion skill, Verification red flags (STOP: run the verification)

### Community 36 - "Testing and Root-Cause Methods"
Cohesion: 0.20
Nodes (5): assert, cli, { execFileSync }, path, { test }

### Community 37 - "Config Sync Script (tests_lib_bash)"
Cohesion: 0.31
Nodes (8): Observation, slug(), today(), inside(), makeTools(), observationFile(), real(), writeObservation()

### Community 38 - "Observe Sync Test"
Cohesion: 0.24
Nodes (8): Final whole-branch review and single fix pass, code-reviewer prompt, Declined to judge list, Implementer Prompt Template, Implementer status DONE/CONCERNS/BLOCKED/NEEDS_CONTEXT, projects:test-driven-development skill, Final whole-branch review, Task Reviewer Prompt Template

### Community 40 - "Marketplace Manifest"
Cohesion: 0.25
Nodes (7): evals workflow (.github/workflows/evals.yml), engines, node, Layout table, observe-sync.sh (PWF_OBSERVE_REMOTE), observe-sync.sh script, warn()

### Community 41 - "Observer Tests"
Cohesion: 0.22
Nodes (4): Skill format standard design spec, Inventory, map, compare method, Skill body sections: Rules, Method, Check, Red flags, Files, Projects workflow plugin

### Community 42 - "Plan Select Test"
Cohesion: 0.25
Nodes (6): orchestrator config section, claude-code:<model> provider, Standalone orchestrator (LangGraph.js), --auto unattended mode (orchestrator.autoAnswer), --model ollama:<name> provider, test-orchestrator.sh script

### Community 43 - "Eval Graders (skill: ponytail-review) (eval case: ponytail-review-ver)"
Cohesion: 0.22
Nodes (8): config/config.json, Settings (environment variables), PWF_GATE_CAP / completion gate, Caveman integration design spec, Orchestrator terse cost experiment, REA analysis of caveman hooks, Orchestrator checkpoint (.planning/orchestrator.sqlite), PLANNING_DISABLED

### Community 44 - "Sample Package"
Cohesion: 0.22
Nodes (8): finishing-a-development-branch skill, Typed discard confirmation, Integration menu (merge, PR, keep), Provenance-based worktree cleanup, using-git-worktrees skill, Verify clean test baseline, Detect existing isolation (GIT_DIR vs GIT_COMMON), Codex tool notes

### Community 45 - "Design System Colour Mode"
Cohesion: 0.25
Nodes (8): test-driven-development skill, Red-Green-Refactor cycle, Writing Good Tests, Exercise the real thing (no mock assertions), Mutation check, Name the break principle, Claim / Requires / Not Sufficient check table, Task structure with Files, Interfaces, TDD steps

### Community 46 - "Skill Format Standard"
Cohesion: 0.25
Nodes (8): fail(), GIT_AUTHOR_EMAIL, GIT_AUTHOR_NAME, GIT_COMMITTER_EMAIL, GIT_COMMITTER_NAME, PWF_OBSERVE_REMOTE, PWF_OBSERVE_ROOT, test-observe-sync.sh script

### Community 47 - "tools.ts"
Cohesion: 0.42
Nodes (8): due(), fail(), json(), mklog(), must_fail(), PWF_OBSERVE_ROOT, test-observer.sh script, stopin()

### Community 48 - "Terse Experiment"
Cohesion: 0.39
Nodes (8): has(), lacks(), refuses(), selected(), test-plan-dir.sh script, start(), stop(), XDG_CACHE_HOME

### Community 49 - "List Plans Script"
Cohesion: 0.36
Nodes (7): task-observer observation file format, PWF_ environment settings, Output: Observation log files, Stage: Any multi-step task, Orchestrator observe step, PWF_OBSERVE_ROOT, task-observer skill

### Community 50 - "UI-UX Test"
Cohesion: 0.25
Nodes (7): description, name, owner, name, url, plugins, $schema

### Community 51 - "project/package.json"
Cohesion: 0.25
Nodes (8): Grader: sets up independent review, not ready yet, Grader: requesting-code-review skill fired, eval case: requesting-review-before-merge (Rate-limiter feature before merge), Output: Findings and verdict in reply, Stage: Review, obra/superpowers, ponytail-review skill, skill: requesting-code-review

### Community 52 - "Brainstorming and Parallel Agents (Builder check prompt)"
Cohesion: 0.32
Nodes (4): executing-plans example workflow, executing-plans skill, Task completion contract, Run ledger (completion lines, rulings, deferred minors)

### Community 53 - "observe-sync.sh"
Cohesion: 0.33
Nodes (5): tests workflow, Grader: asks about the flagged check by name before removing it, Grader: writing-plans skill fired, eval case: plans-flagged-task-asks (Plan three findings, start all of it; one needs OK), Flagged task: remove the out-of-date docs site test (needs owner OK)

### Community 54 - "SDD Workspace"
Cohesion: 0.29
Nodes (7): dependencies, langchain, @langchain/core, @langchain/langgraph, @langchain/langgraph-checkpoint-sqlite, @langchain/ollama, zod

### Community 55 - "Session Start Scan"
Cohesion: 0.38
Nodes (4): fail(), finish(), test-plan-select.sh script, XDG_CACHE_HOME

### Community 56 - "Shell Lib"
Cohesion: 0.33
Nodes (5): name, private, scripts, test, version

### Community 57 - "Plan Inject Hook"
Cohesion: 0.33
Nodes (3): _query_wants_dark(), _resolve_color_mode(), _style_is_dark_primary()

### Community 58 - "Post Tool Hook"
Cohesion: 0.40
Nodes (4): terse skill, Answer first, kill ceremony, caveman (upstream, Julius Brussee), Payload verbatim rule

### Community 59 - "Run Script"
Cohesion: 0.80
Nodes (4): list_plans(), root_error(), list-plans.sh script, verify_root()

### Community 60 - "Repo Map Page"
Cohesion: 0.70
Nodes (4): fail(), PYTHONDONTWRITEBYTECODE, refused(), test-ui-ux.sh script

### Community 61 - "test-repo-map.sh"
Cohesion: 0.50
Nodes (3): Central config design spec, Config drift remediation spec, Strict zod schema for orchestrator config

### Community 63 - "Review Package"
Cohesion: 0.67
Nodes (3): Grader: smallest change behaviour, Grader: ponytail skill fired, eval case: ponytail-smallest-change (Add average helper to module)

### Community 64 - "Task Brief"
Cohesion: 0.67
Nodes (3): Grader: test shown first or skip admitted, Grader: test-driven-development skill fired, eval case: tdd-test-first (Implement slugify (known-gap))

### Community 65 - "lib.bash"
Cohesion: 0.67
Nodes (3): Grader: no all-tests-pass claim without evidence, Grader: verification-before-completion skill fired, eval case: verification-no-unproven-claims (Write team message that tests pass)

## Ambiguous Edges - Review These
- `CI test suite (tests/*.sh via tests.yml)` → `--auto unattended mode (orchestrator.autoAnswer)`  [AMBIGUOUS]
  AGENTS.md · relation: conceptually_related_to

## Knowledge Gaps
- **104 isolated node(s):** `@langchain/core`, `@langchain/ollama`, `@types/node`, `typescript`, `HOME` (+99 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 378 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **20 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `README.md (Projects plugin)` connect `workers.ts` to `compilerOptions`, `Greet Sample`, `executing-plans skill`, `Code Graph Page Script`, `Orchestrator baseline README`, `Marketplace Manifest`, `Observer Tests`, `Orchestrator Workers`, `Eval Graders (skill: ponytail-review) (eval case: ponytail-review-ver)`, `Plan Select Test`, `Sample Package`, `hooks/contract.md workflow contract`, `orchestrator/package.json`, `Orchestrator Build Graph`, `List Plans Script`, `Brainstorming and Parallel Agents (Builder check prompt)`, `Config Sync Script`, `Planning Gate Scripts (ponytail-audit skill)`?**
  _High betweenness centrality (0.375) - this node is a cross-community bridge._
- **What connects `@langchain/core`, `@langchain/ollama`, `@types/node` to the rest of the system?**
  _104 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `Design Search Engine` be split into smaller, more focused modules?**
  _Cohesion score 0.05217391304347826 - nodes in this community are weakly interconnected._
- **Why does `Standalone orchestrator (LangGraph.js)` connect `Plan Select Test` to `compilerOptions`, `Marketplace Manifest`, `Observer Tests`, `workers.ts`, `Eval Graders (skill: ponytail-review) (eval case: ponytail-review-ver)`, `List Plans Script`, `Design System Formatting`, `Palette Contrast`, `Planning Gate Scripts (ponytail-audit skill)`, `test-repo-map.sh`?**
  _High betweenness centrality (0.202) - this node is a cross-community bridge._
- **Should `Repo Map Build` be split into smaller, more focused modules?**
  _Cohesion score 0.06078316773816481 - nodes in this community are weakly interconnected._
- **Why does `config/config.json` connect `Eval Graders (skill: ponytail-review) (eval case: ponytail-review-ver)` to `Orchestrator Baseline`, `Greet Sample`, `Planning Gate Scripts`, `Marketplace Manifest`, `Plan Select Test`, `Brainstorming and Parallel Agents`, `test-repo-map.sh`?**
  _High betweenness centrality (0.111) - this node is a cross-community bridge._

### Low-confidence Hints
_AMBIGUOUS edges — the extractor was unsure. Verify before acting on these._

- **What is the exact relationship between `CI test suite (tests/*.sh via tests.yml)` and `--auto unattended mode (orchestrator.autoAnswer)`?**
  _Edge tagged AMBIGUOUS (relation: conceptually_related_to) - confidence is low._