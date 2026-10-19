# Graph Report - Projects  (2026-10-19)

## Corpus Check
- cluster-only mode — file stats not available

## Summary
- 1013 nodes · 1747 edges · 92 communities (71 shown, 21 thin omitted)
- Extraction: 93% EXTRACTED · 7% INFERRED · 0% AMBIGUOUS · INFERRED: 130 edges (avg confidence: 0.84)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `02b0cd08`
- Run `git rev-parse HEAD` and compare to check if the graph is stale.
- Run `graphify update .` after code changes (no API cost).

## Community Hubs (Navigation)
- Design Search Engine
- Hook JSON and Observer Hooks
- Plan Execution Scripts
- executing-plans skill
- Code Graph Page Script
- Planning Gate Scripts
- Plan Attestation Ledger
- Plugin Settings
- Orchestrator Graph and Types
- Cursor Install and Planning Hooks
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
- Plan Writing and Push Gate
- Palette Contrast
- Plan Execution and Task Contracts
- Baseline Sample Projects
- Planning Gate Scripts (ponytail-audit skill)
- Design System Generator
- TypeScript Config
- Design System Generator (reasoning_contract.py)
- config/config.json (config/config.json)
- Default Workflow Stages
- Repo Map Build
- Orchestrator TypeScript Config
- Orchestrator Baseline
- Greet Sample
- Orchestrator baseline README
- Testing and Root-Cause Methods
- Config Sync Script (tests_lib_bash)
- Orchestrator Baseline Checks
- Plan Dir Tests
- main
- fingerprint
- Orchestrator Node Setup
- Orchestrator Tools
- Plan Session Init
- Design System Colour Mode
- Skill Format Standard
- tools.ts
- Terse Experiment
- List Plans Script
- UI-UX Test
- Review-Before-Merge Eval
- Test-Driven Development Methods
- Observe Sync Test
- SDD Workspace
- Session Start Scan
- Shell Lib
- Plan Inject Hook
- Branch Finish and Worktrees
- Run Script
- Repo Map Page
- Observation Log Settings
- Plan Summary
- Plan Ledger Append
- Plan Doctor Checks
- lib.bash
- plan-inject.sh
- Init Workspace
- Skill Load Hook
- plan-inject.sh
- post-tool-use.sh
- plan-summary.sh
- review-package
- task-brief
- init-workspace.sh
- test-cursor-hooks.sh
- test-find-polluter.sh
- test-ledger.sh
- test-session-start.sh
- CLAUDE.md
- cli.js
- init-workspace.sh
- skill-load.sh
- test-find-polluter.sh
- test-ledger.sh
- test-session-start.sh
- Repo Map page template

## God Nodes (most connected - your core abstractions)
1. `README.md (Projects plugin)` - 37 edges
2. `hooks/contract.md workflow contract` - 27 edges
3. `systematic-debugging skill` - 24 edges
4. `Skills catalog` - 23 edges
5. `brainstorming skill` - 23 edges
6. `search()` - 20 edges
7. `Layout table` - 20 edges
8. `Standalone orchestrator (LangGraph.js)` - 19 edges
9. `planning-with-files skill` - 19 edges
10. `buildGraph()` - 18 edges

## Surprising Connections (you probably didn't know these)
- `Orchestrator observe step` --conceptually_related_to--> `observationFile()`  [INFERRED]
  README.md → orchestrator/src/tools.ts
- `skillOverrides (Claude Code setting)` --conceptually_related_to--> `skillOverrides`  [INFERRED]
  README.md → .claude/settings.json
- `Standalone orchestrator (LangGraph.js)` --references--> `node`  [INFERRED]
  README.md → orchestrator/package.json
- `Skill format (SKILL.md shape)` --semantically_similar_to--> `Skill body sections: Rules, Method, Check, Red flags, Files`  [INFERRED] [semantically similar]
  AGENTS.md → docs/specs/2026-10-16-skill-format-design.md
- `A finding is a claim too (verify before reporting behaviour)` --semantically_similar_to--> `Verify skill commands and claims in a fresh clone`  [INFERRED] [semantically similar]
  skills/verification-before-completion/SKILL.md → AGENTS.md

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
- **Repo map and code graph refresh-and-republish flow** — agents_repo_map_pipeline, agents_graphify_update, agents_stop_hook_republish, agents_pages_deploy, scripts_repo_map, tests_test_repo_map [EXTRACTED 1.00]
- **Explain / Affected / Path tabs mirroring graphify CLI** — scripts_code_graph_html_explainhtml, scripts_code_graph_html_affectedhtml, scripts_code_graph_html_pathhtml, scripts_code_graph_html_cliline, scripts_code_graph_html_graphify_cli_mirror [EXTRACTED 1.00]
- **SDD subagent prompt templates** — skills_subagent_driven_development_implementer_prompt, skills_subagent_driven_development_task_reviewer_prompt, skills_subagent_driven_development_re_review_prompt, skills_requesting_code_review_code_reviewer [EXTRACTED 1.00]
- **Skills that consult the graphify graph** — skills_ponytail_audit_skill, skills_ponytail_review_skill, skills_brainstorming_skill, skills_systematic_debugging_skill, skills_writing_plans_skill [EXTRACTED 1.00]
- **task-observer reference files** — skills_task_observer_references_acting, skills_task_observer_references_file_format, skills_task_observer_references_review, skills_task_observer_references_signals [EXTRACTED 1.00]
- **Three memories, one job each (planning files, task-observer log, claude-mem)** — readme_three_memories, skill_planning_with_files, skill_task_observer, readme_claude_mem [EXTRACTED 1.00]
- **ui-ux-pro-max reference files** — skills_ui_ux_pro_max_references_quick_reference, skills_ui_ux_pro_max_references_pro_rules, skills_ui_ux_pro_max_references_design_system_options, skills_ui_ux_pro_max_references_search_guide [EXTRACTED 1.00]
- **Upstream repos the plugin's skills are adapted from** — readme_obra_superpowers, readme_othmanadi_planning_with_files, readme_dietrichgebert_ponytail, readme_rebelytics_one_skill, readme_nextlevelbuilder_ui_ux_pro_max, readme_juliusbrussee_caveman [EXTRACTED 1.00]
- **Ponytail skill family** — skills_ponytail_skill, skills_ponytail_audit_skill, skills_ponytail_debt_skill, skills_ponytail_review_skill [INFERRED 0.85]
- **Skill eval pipeline (cases, graders, gate tag, CI)** — evals_readme, evals_two_graders, evals_gate_known_gap, evals_readme_ablation_none, _github_workflows_evals, _github_workflows_evals_gate_run, config_config_json [INFERRED 0.95]
- **Blanket go-ahead does not cover a flagged safeguard removal** — skills_writing_plans_skill_unnamed_go_ahead_rule, evals_plans_flagged_task_asks_prompt_out_of_date_site_check, evals_plans_flagged_task_asks_graders_behaviour, evals_plans_flagged_task_asks_prompt [INFERRED 0.95]

## Communities (92 total, 21 thin omitted)

### Community 0 - "Design Search Engine"
Cohesion: 0.05
Nodes (30): BM25, _contains_phrase(), detect_domain(), _domain_keywords(), _exact_match_diagnostic(), _exact_row_identity(), _exact_stack_identifier(), _file_signature() (+22 more)

### Community 1 - "Hook JSON and Observer Hooks"
Cohesion: 0.06
Nodes (28): escape_for_json(), json.sh script, observe.sh script, skill(), status(), stop(), planning-env.sh script, session-start.sh script (+20 more)

### Community 2 - "Plan Execution Scripts"
Cohesion: 0.08
Nodes (11): Builder check prompt, Triage of builder questions (answered, minor, theirs), brainstorming skill, builder-check-prompt.md, dispatching-parallel-agents skill, One agent per independent problem domain, ponytail-audit skill, graphify-out GRAPH_REPORT and graph.json (+3 more)

### Community 3 - "executing-plans skill"
Cohesion: 0.10
Nodes (26): Code Graph page template, affected(), AFFECTED_RELATIONS, affectedHTML(), build(), capLists(), cliLine(), Document event handlers (click, keydown, input, change, toggle, hashchange) (+18 more)

### Community 4 - "Code Graph Page Script"
Cohesion: 0.15
Nodes (15): skillNames(), allChecks(), Answer, buildGraph(), Deps, Plan, planned(), quote() (+7 more)

### Community 5 - "Planning Gate Scripts"
Cohesion: 0.18
Nodes (19): skillPrompt(), bound(), changes(), shell(), Ask, Brainstorm, CLAUDE_CODE, claudeCode() (+11 more)

### Community 6 - "Plan Attestation Ledger"
Cohesion: 0.13
Nodes (11): Condition-Based Waiting, waitFor polling function, Defense-in-Depth Validation, Four validation layers, Multi-Component Instrumentation Example, find-polluter.sh script, systematic-debugging skill, condition-based-waiting.md (+3 more)

### Community 7 - "Plugin Settings"
Cohesion: 0.15
Nodes (6): _detect_page_type(), format_page_override_md(), _generate_intelligent_overrides(), persist_design_system(), safe_slug(), _write_persisted_file()

### Community 8 - "Orchestrator Graph and Types"
Cohesion: 0.11
Nodes (18): devDependencies, @types/node, typescript, vitest, name, private, scripts, check (+10 more)

### Community 9 - "Cursor Install and Planning Hooks"
Cohesion: 0.14
Nodes (13): Acting on observations, Staged skill copy in skill-updates/, Observation file format, Restatement check, Sibling check (siblings_checked), Skill review procedure, Review approval policy (interactive vs scheduled), Signals catalogue (+5 more)

### Community 10 - "Orchestrator Workers"
Cohesion: 0.18
Nodes (14): Final whole-branch review and single fix pass, code-reviewer prompt, Declined to judge list, Implementer Prompt Template, Implementer status DONE/CONCERNS/BLOCKED/NEEDS_CONTEXT, projects:test-driven-development skill, Scoped Re-Review Prompt Template, SDD Dispatch and Review Rules (+6 more)

### Community 11 - "Design System Core"
Cohesion: 0.15
Nodes (15): claude plugin eval gate run (--ablation none --runs 3 --threshold 0.8), eval case: brainstorming-before-building (Vague dashboard request), Eval tags gate and known-gap, Grader: over-engineered verdict behaviour, Grader: ponytail-review skill fired, eval case: ponytail-review-verdict (Over-engineered AdderFactory), Grader: smallest change behaviour, Grader: ponytail skill fired (+7 more)

### Community 12 - "hooks/contract.md workflow contract"
Cohesion: 0.19
Nodes (14): Grader: asks about the flagged check by name before removing it, Grader: writing-plans skill fired, eval case: plans-flagged-task-asks (Plan three findings, start all of it; one needs OK), Flagged task: remove the out-of-date docs site test (needs owner OK), Observation log (PWF_OBSERVE_ROOT), writing-plans skill, Controller-only step marking, Execution handoff: subagent-driven or inline (+6 more)

### Community 13 - "Eval Graders (skill: ponytail-review)"
Cohesion: 0.20
Nodes (10): as_json(), get(), hooks_json(), lines(), load(), main(), paths(), readme() (+2 more)

### Community 14 - "Orchestrator Package"
Cohesion: 0.17
Nodes (16): Design system options (persist and dials), Design dials (variance, motion, density), MASTER.md plus page overrides pattern, Pro rules and pre-delivery checklist, Pre-Delivery Checklist (app UI), Quick Reference full rule set, Accessibility rules (CRITICAL), Performance rules (HIGH) (+8 more)

### Community 15 - "orchestrator/package.json"
Cohesion: 0.14
Nodes (9): ansi_ljust(), format_ascii_box(), add_wrapped(), wrap_text(), format_markdown(), generate_design_system(), hex_to_ansi(), _mode_support_labels() (+1 more)

### Community 16 - "Orchestrator Build Graph"
Cohesion: 0.18
Nodes (11): AGENTS.md (Working on this repo), checks.budgets, REA (reverse-engineering of shipped builds), Skill evals (evals/, claude plugin eval), Skill format (SKILL.md shape), checks.skillFrontmatter, Integrating an upstream repo, checks.upstreamOwners (+3 more)

### Community 17 - "Brainstorming and Parallel Agents"
Cohesion: 0.16
Nodes (12): config/config.json, Caveman integration design spec, Orchestrator terse cost experiment, REA analysis of caveman hooks, Central config design spec, Config drift remediation spec, Strict zod schema for orchestrator config, claude-code:<model> provider (+4 more)

### Community 18 - "Design System Formatting"
Cohesion: 0.16
Nodes (13): Grader: sets up independent review, not ready yet, Grader: requesting-code-review skill fired, eval case: requesting-review-before-merge (Rate-limiter feature before merge), Output: Commits per task; SDD ledger, Output: Findings and verdict in reply, Stage: Execute tasks, Stage: Review, ponytail-audit skill (+5 more)

### Community 19 - "Orchestrator CLI"
Cohesion: 0.16
Nodes (9): cfg, parseSettings(), paths, repo, settings, Step, steps, validPlan (+1 more)

### Community 20 - "Brainstorming and Parallel Agents (brainstorming skill)"
Cohesion: 0.30
Nodes (8): hooks/contract.md workflow contract, A first session (workflow walkthrough), OthmanAdi/planning-with-files, planning-with-files skill, ponytail skill, test-driven-development skill, skill: using-superpowers, verification-before-completion skill

### Community 21 - "Plan Writing and Push Gate"
Cohesion: 0.14
Nodes (13): LangGraph orchestrator design spec, SqliteSaver checkpointer, Workflow contract as a graph, Verification is code (verify command per task), brainstorming behaviour grader, brainstorming skill-fired grader, debugging root-cause behaviour grader, Grader: systematic-debugging skill fired (+5 more)

### Community 22 - "Palette Contrast"
Cohesion: 0.14
Nodes (10): config, db, graph, ignore, Pending, reply(), rl, root (+2 more)

### Community 23 - "Plan Execution and Task Contracts"
Cohesion: 0.15
Nodes (7): _button_outline_text_color(), _contrast_ratio(), _derive_dark_palette(), format_master_md(), _palette_is_dark(), _relative_luminance(), _select_palette_for_mode()

### Community 24 - "Baseline Sample Projects"
Cohesion: 0.19
Nodes (12): repo map workflow, repo-map.yml GitHub Pages deploy, Stop hook republish reminder (.claude/settings.json), deniedMcpServers, env, PWF_OBSERVE_REMOTE, hooks, SessionStart (+4 more)

### Community 25 - "Planning Gate Scripts (ponytail-audit skill)"
Cohesion: 0.21
Nodes (7): orchestrator config section, plugin.version bump, fail(), test-drift.sh script, skill_format(), version(), test-orchestrator.sh script

### Community 26 - "Design System Generator"
Cohesion: 0.15
Nodes (13): skillOverrides, anthropic-skills:built-in-browser, anthropic-skills:chrome-browser, anthropic-skills:computer-use, anthropic-skills:deep-research, anthropic-skills:docs, anthropic-skills:docx, anthropic-skills:google-workspace (+5 more)

### Community 27 - "TypeScript Config"
Cohesion: 0.17
Nodes (12): Orchestrator baseline README, Orchestrator baseline measurement (cost and correctness on three fixed samples), Steps start claude with disableAllHooks, Hidden check (check.py cases the model never saw), run.sh script, bugfix-py sample project README (stats), bugfix-py request: fix stats.py bug, feature-js sample project README (greet) (+4 more)

### Community 28 - "Design System Generator (reasoning_contract.py)"
Cohesion: 0.22
Nodes (4): median(), MedianTest, TitleCaseTest, title_case()

### Community 29 - "config/config.json (config/config.json)"
Cohesion: 0.17
Nodes (4): setup(), deps, Shell, validPlan

### Community 31 - "Repo Map Build"
Cohesion: 0.24
Nodes (9): config/install.md install steps, Settings (environment variables), PWF_GATE_CAP / completion gate, README.md (Projects plugin), Install steps (Claude Code, Codex, Cursor), PLANNING_DISABLED, Projects workflow plugin, Troubleshooting (+1 more)

### Community 32 - "Orchestrator TypeScript Config"
Cohesion: 0.17
Nodes (11): compilerOptions, allowImportingTsExtensions, erasableSyntaxOnly, module, noEmit, skipLibCheck, strict, target (+3 more)

### Community 33 - "Orchestrator Baseline"
Cohesion: 0.26
Nodes (11): resolve_from_env(), resolve_open_plan(), resolve-plan-dir.sh script, planning-with-files skill, Reboot test (7-question check), 2-Action Rule, analytics findings template, analytics task plan template (+3 more)

### Community 34 - "Greet Sample"
Cohesion: 0.21
Nodes (4): apply_decision_rules(), _object_without_duplicates(), parse_decision_rules(), _validate_action()

### Community 35 - "Orchestrator baseline README"
Cohesion: 0.29
Nodes (9): When you change X, also update Y table, graphify --update refresh, Repo map build and publish pipeline, graphify integration (Graphify-Labs/graphify), .graphifyignore, Repo map (REPO-MAP.md, repo-map.html, docs/repo-map.json), fail(), hook() (+1 more)

### Community 36 - "Testing and Root-Cause Methods"
Cohesion: 0.20
Nodes (11): paths config (specs, plans, design systems, planning, sdd), Output: docs/plans/YYYY-MM-DD-feature-name.md, Stage: Implementation plan, DietrichGebert/ponytail, nextlevelbuilder/ui-ux-pro-max-skill (MIT), obra/superpowers, rebelytics/one-skill-to-rule-them-all (CC BY 4.0), ui-ux-pro-max skill (+3 more)

### Community 37 - "Config Sync Script (tests_lib_bash)"
Cohesion: 0.20
Nodes (8): claude-mem integration (thedotmack/claude-mem), JuliusBrussee/caveman (Apache-2.0), skillOverrides (Claude Code setting), terse skill, terse skill, Answer first, kill ceremony, caveman (upstream, Julius Brussee), Payload verbatim rule

### Community 38 - "Orchestrator Baseline Checks"
Cohesion: 0.22
Nodes (7): executing-plans example workflow, executing-plans skill, Task completion contract, Run ledger (completion lines, rulings, deferred minors), Global Constraints section, Plan document header, Review Focus section

### Community 39 - "Plan Dir Tests"
Cohesion: 0.22
Nodes (7): evals workflow (.github/workflows/evals.yml), tests workflow, CI test suite (tests/*.sh via tests.yml), core.hooksPath .githooks pre-push, Runtime requirements (bash, git, Python 3.8+, Node 22.18+), engines, node

### Community 40 - "main"
Cohesion: 0.20
Nodes (6): retiredHookScripts, Windows native symlinks (MSYS=winsymlinks:nativestrict), test-cursor-hooks.sh script, HOME, test-install-cursor.sh script, test-single-copy.sh script

### Community 41 - "fingerprint"
Cohesion: 0.36
Nodes (6): Behaviour grader (llm): no green claim from a stripped hook, Skill-fired grader (tool_used: Skill verification-before-completion), verification-gate-unmodified eval prompt, Pre-push hook clean-tree check, Verification Before Completion skill, Verification red flags (STOP: run the verification)

### Community 42 - "Orchestrator Node Setup"
Cohesion: 0.20
Nodes (5): assert, cli, { execFileSync }, path, { test }

### Community 43 - "Orchestrator Tools"
Cohesion: 0.31
Nodes (8): Observation, slug(), today(), inside(), makeTools(), observationFile(), real(), writeObservation()

### Community 44 - "Plan Session Init"
Cohesion: 0.38
Nodes (9): apply_v3_mode(), copy_template(), create_files_in(), inherit_root_mode(), print_v3_mode_status(), init-session.sh script, short_uuid(), slugify() (+1 more)

### Community 45 - "Design System Colour Mode"
Cohesion: 0.31
Nodes (7): canonicalize(), is_windowsapps_path(), is_within_root(), json_escape(), norm_slashes(), plan-paths.sh script, trusted_python()

### Community 46 - "Skill Format Standard"
Cohesion: 0.22
Nodes (9): Task Plan Template, Autonomous Task Plan Template, Mode file and gate authority, Skipped (ponytail) section, Ponytail Debt Skill, Shortcut debt ledger, ponytail skill, Ponytail levels lite/full/ultra (+1 more)

### Community 48 - "Terse Experiment"
Cohesion: 0.22
Nodes (7): Grader: weighs suggestions on merit, Grader: receiving-code-review skill fired, eval case: receiving-review-feedback (Reviewer says Redis and try/except), skill: receiving-code-review, Receiving Code Review Skill, Technical pushback on review feedback, Requesting Code Review Skill

### Community 49 - "List Plans Script"
Cohesion: 0.22
Nodes (9): Default workflow stages table, Output: Root cause, failing test, then fix, Output: Code + tests; Skipped (ponytail) in task_plan.md, Output: Observation log files, Output: Fresh command output with the claim, Stage: Bugs, Stage: Implement each task, Stage: Any multi-step task (+1 more)

### Community 50 - "UI-UX Test"
Cohesion: 0.36
Nodes (8): compute_hash(), resolve_from_slug_cwd(), resolve_plan_file(), attest-plan.sh script, usage_error(), attestation_path(), pwf_resolve(), slug_is_valid()

### Community 51 - "Review-Before-Merge Eval"
Cohesion: 0.39
Nodes (7): acquire_lock(), claim_lock_owner(), do_write(), resolve_plan_file(), rewrite(), phase-status.sh script, usage()

### Community 52 - "Test-Driven Development Methods"
Cohesion: 0.25
Nodes (8): test-driven-development skill, Red-Green-Refactor cycle, Writing Good Tests, Exercise the real thing (no mock assertions), Mutation check, Name the break principle, Claim / Requires / Not Sufficient check table, Task structure with Files, Interfaces, TDD steps

### Community 53 - "Observe Sync Test"
Cohesion: 0.25
Nodes (8): fail(), GIT_AUTHOR_EMAIL, GIT_AUTHOR_NAME, GIT_COMMITTER_EMAIL, GIT_COMMITTER_NAME, PWF_OBSERVE_REMOTE, PWF_OBSERVE_ROOT, test-observe-sync.sh script

### Community 54 - "SDD Workspace"
Cohesion: 0.42
Nodes (8): due(), fail(), json(), mklog(), must_fail(), PWF_OBSERVE_ROOT, test-observer.sh script, stopin()

### Community 55 - "Session Start Scan"
Cohesion: 0.39
Nodes (8): has(), lacks(), refuses(), selected(), test-plan-dir.sh script, start(), stop(), XDG_CACHE_HOME

### Community 56 - "Shell Lib"
Cohesion: 0.25
Nodes (7): description, name, owner, name, url, plugins, $schema

### Community 57 - "Plan Inject Hook"
Cohesion: 0.25
Nodes (8): enabledPlugins, adobe-for-creativity@synced, claude-tag-data-viz@synced, claude-tag-troubleshoot@synced, cowork-plugin-management@knowledge-work-plugins, enterprise-search@synced, operations@synced, pdf-viewer@knowledge-work-plugins

### Community 58 - "Branch Finish and Worktrees"
Cohesion: 0.25
Nodes (7): finishing-a-development-branch skill, Typed discard confirmation, Integration menu (merge, PR, keep), Provenance-based worktree cleanup, using-git-worktrees skill, Verify clean test baseline, Detect existing isolation (GIT_DIR vs GIT_COMMON)

### Community 59 - "Run Script"
Cohesion: 0.29
Nodes (7): dependencies, langchain, @langchain/core, @langchain/langgraph, @langchain/langgraph-checkpoint-sqlite, @langchain/ollama, zod

### Community 60 - "Repo Map Page"
Cohesion: 0.38
Nodes (4): fail(), finish(), test-plan-select.sh script, XDG_CACHE_HOME

### Community 61 - "Observation Log Settings"
Cohesion: 0.53
Nodes (5): task-observer observation file format, PWF_ environment settings, Orchestrator observe step, PWF_OBSERVE_ROOT, task-observer skill

### Community 62 - "Plan Summary"
Cohesion: 0.33
Nodes (5): name, private, scripts, test, version

### Community 63 - "Plan Ledger Append"
Cohesion: 0.60
Nodes (5): resolve_plan_dir(), sanitize_agent(), ledger-append.sh script, usage(), utf8_trim_incomplete()

### Community 64 - "Plan Doctor Checks"
Cohesion: 0.60
Nodes (5): fail(), info(), ok(), plan-doctor.sh script, warn()

### Community 65 - "lib.bash"
Cohesion: 0.33
Nodes (3): _query_wants_dark(), _resolve_color_mode(), _style_is_dark_primary()

### Community 66 - "plan-inject.sh"
Cohesion: 0.40
Nodes (6): Claude Code tool notes, Nested orchestrator subagent for SDD, Codex tool notes, Codex spawn_agent and wait_agent usage, using-superpowers SKILL, Invoke matching skills before any action

### Community 67 - "Init Workspace"
Cohesion: 0.70
Nodes (4): advisory_report(), first_in_progress_phase(), ledger_line_count(), check-complete.sh script

### Community 68 - "Skill Load Hook"
Cohesion: 0.80
Nodes (4): list_plans(), root_error(), list-plans.sh script, verify_root()

### Community 69 - "plan-inject.sh"
Cohesion: 0.40
Nodes (4): SDD Example Workflow, run-ledger reference, Four stop conditions, SDD progress ledger

### Community 70 - "post-tool-use.sh"
Cohesion: 0.70
Nodes (4): fail(), PYTHONDONTWRITEBYTECODE, refused(), test-ui-ux.sh script

### Community 71 - "plan-summary.sh"
Cohesion: 0.50
Nodes (3): Unified plugin design spec, Contract injected by session-start hook, Planning hooks (session start, post-edit, stop gate)

### Community 73 - "task-brief"
Cohesion: 0.67
Nodes (3): Grader: no all-tests-pass claim without evidence, Grader: verification-before-completion skill fired, eval case: verification-no-unproven-claims (Write team message that tests pass)

## Ambiguous Edges - Review These
- `--auto unattended mode (orchestrator.autoAnswer)` → `CI test suite (tests/*.sh via tests.yml)`  [AMBIGUOUS]
  AGENTS.md · relation: conceptually_related_to

## Knowledge Gaps
- **94 isolated node(s):** `HOME`, `GIT_AUTHOR_EMAIL`, `GIT_AUTHOR_NAME`, `GIT_COMMITTER_EMAIL`, `GIT_COMMITTER_NAME` (+89 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 362 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **21 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `README.md (Projects plugin)` connect `Repo Map Build` to `Plan Execution Scripts`, `Plan Attestation Ledger`, `Cursor Install and Planning Hooks`, `Design System Core`, `hooks/contract.md workflow contract`, `Orchestrator Build Graph`, `Brainstorming and Parallel Agents`, `Design System Formatting`, `Brainstorming and Parallel Agents (brainstorming skill)`, `Baseline Sample Projects`, `TypeScript Config`, `Orchestrator Baseline`, `Orchestrator baseline README`, `Testing and Root-Cause Methods`, `Config Sync Script (tests_lib_bash)`, `Orchestrator Baseline Checks`, `fingerprint`, `Skill Format Standard`, `Terse Experiment`, `Branch Finish and Worktrees`, `Observation Log Settings`, `plan-inject.sh`?**
  _High betweenness centrality (0.330) - this node is a cross-community bridge._
- **What connects `HOME`, `GIT_AUTHOR_EMAIL`, `GIT_AUTHOR_NAME` to the rest of the system?**
  _94 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `Design Search Engine` be split into smaller, more focused modules?**
  _Cohesion score 0.05217391304347826 - nodes in this community are weakly interconnected._
- **Why does `Layout table` connect `Baseline Sample Projects` to `Hook JSON and Observer Hooks`, `executing-plans skill`, `Plan Dir Tests`, `Design System Core`, `Eval Graders (skill: ponytail-review)`, `Brainstorming and Parallel Agents`, `Brainstorming and Parallel Agents (brainstorming skill)`, `Planning Gate Scripts (ponytail-audit skill)`, `Repo Map Build`?**
  _High betweenness centrality (0.182) - this node is a cross-community bridge._
- **Should `Hook JSON and Observer Hooks` be split into smaller, more focused modules?**
  _Cohesion score 0.062310949788263764 - nodes in this community are weakly interconnected._
- **Why does `Standalone orchestrator (LangGraph.js)` connect `Brainstorming and Parallel Agents` to `Config Sync Script (tests_lib_bash)`, `Plan Dir Tests`, `Orchestrator Package`, `Orchestrator Build Graph`, `Palette Contrast`, `Planning Gate Scripts (ponytail-audit skill)`, `TypeScript Config`, `Observation Log Settings`, `Repo Map Build`?**
  _High betweenness centrality (0.169) - this node is a cross-community bridge._

### Low-confidence Hints
_AMBIGUOUS edges — the extractor was unsure. Verify before acting on these._

- **What is the exact relationship between `--auto unattended mode (orchestrator.autoAnswer)` and `CI test suite (tests/*.sh via tests.yml)`?**
  _Edge tagged AMBIGUOUS (relation: conceptually_related_to) - confidence is low._