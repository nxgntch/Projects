# Graph Report - Projects  (2026-10-23)

## Corpus Check
- cluster-only mode — file stats not available

## Summary
- 1239 nodes · 2253 edges · 77 communities (62 shown, 15 thin omitted)
- Extraction: 90% EXTRACTED · 10% INFERRED · 0% AMBIGUOUS · INFERRED: 226 edges (avg confidence: 0.87)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `49b1ecee`
- Run `git rev-parse HEAD` and compare to check if the graph is stale.
- Run `graphify update .` after code changes (no API cost).

## Community Hubs (Navigation)
- task-observer skill and settings
- Test helpers and SDD scripts
- Ponytail audit, debt and findings
- Repo settings and drift checks
- Graph refresh script and JSON helpers
- Standalone orchestrator (LangGraph.js)
- Debugging and code review skills
- Code Graph Page Script
- Config Sync Script
- Orchestrator baseline and samples
- Orchestrator config, tools and tests
- Skill overrides and turned-off plugins
- Central config and plan hooks
- Orchestrator Graph and Types
- Repo rules and change map
- Workflow contract
- Orchestrator Workers and Tools
- writing-plans skill
- orchestrator/package.json
- Repo map builder
- UI/UX CSV search functions
- README and AGENTS.md overview
- brainstorming skill
- Design system text output
- Eval gate in CI
- Design system generator
- Repo map build and publish
- Skills catalog and upstream sources
- Observation log sync
- Verification Before Completion skill
- task-observer scripts
- BM25 ranking
- DesignSystemGenerator
- Orchestrator TypeScript Config
- ui-ux-pro-max rules and design options
- planning-with-files skill
- TDD and implementer prompt
- Orchestrator CLI
- Orchestrator design
- Eval case tdd-test-first
- executing-plans skill
- Plan session setup (init-session.sh)
- SDD dispatch and review
- UI/UX Search Test
- ui-ux palette contrast
- Plan path resolution (plan-paths.sh)
- SDD run ledger
- Ledger append script
- Plan listing (list-plans.sh)
- Design system persistence
- Eval graders (skill-fired and behaviour)
- using-git-worktrees skill
- Plan completion checks
- Phase status script
- Legacy stack query handling
- dispatching-parallel-agents skill
- finishing-a-development-branch skill
- Domain detection for UI/UX search
- Design system generator methods
- Subagent-driven execution
- Plan attestation (attest-plan.sh)
- Plan doctor checks
- Planning eval graders
- terse skill
- Sample Project Package
- Writing Good Tests
- Style row identity matching
- Unified plugin design spec
- tdd-tests-for-working-code/scaffold.sh
- writing-good-tests.md
- Project setup: install per manifest, never link dependency folders

## God Nodes (most connected - your core abstractions)
1. `Skills catalog` - 37 edges
2. `When you change X, also update Y table` - 28 edges
3. `Graders skill-fired and behaviour` - 27 edges
4. `Task Plan Template` - 24 edges
5. `writing-plans skill` - 21 edges
6. `hooks/contract.md workflow contract` - 19 edges
7. `brainstorming skill` - 19 edges
8. `Layout table` - 19 edges
9. `buildGraph()` - 18 edges
10. `task-observer SKILL` - 18 edges

## Surprising Connections (you probably didn't know these)
- `Orchestrator step prompts (orchestrator.prompts)` --conceptually_related_to--> `skillPrompt()`  [INFERRED]
  README.md → orchestrator/src/config.ts
- `Orchestrator observe step` --conceptually_related_to--> `writeObservation()`  [INFERRED]
  README.md → orchestrator/src/tools.ts
- `Pinned tool versions (versions in config/config.json)` --conceptually_related_to--> `pin()`  [INFERRED]
  AGENTS.md → scripts/sync-config.py
- `Skill format (SKILL.md shape)` --conceptually_related_to--> `skill_format()`  [INFERRED]
  AGENTS.md → tests/test-drift.sh
- `plugin.version bump` --conceptually_related_to--> `version()`  [INFERRED]
  AGENTS.md → tests/test-drift.sh

## Import Cycles
- None detected.

## Hyperedges (group relationships)
- **Brainstorming conversation flow** — skills_brainstorming_skill_first_what_you_know, skills_brainstorming_skill_first_message, skills_brainstorming_skill_conversation, skills_brainstorming_skill_play_it_back, skills_brainstorming_skill_size_the_work [EXTRACTED 0.90]
- **Upstream reach controls** — agents_authorized_upstream, agents_upstream_owners, agents_trademark_credit, agents_pinned_versions [EXTRACTED 1.00]
- **Baseline sample tasks (bugfix-py, feature-js, feature-py)** — orchestrator_baseline_samples_bugfix_py_request, orchestrator_baseline_samples_feature_js_request, orchestrator_baseline_samples_feature_py_request [EXTRACTED 1.00]
- **Code graph lookup tabs mirroring graphify CLI** — scripts_code_graph_html_explainhtml, scripts_code_graph_html_affectedhtml, scripts_code_graph_html_pathhtml [EXTRACTED 1.00]
- **Central config generation and drift checks** — config_config_json, scripts_sync_config, tests_test_config, tests_test_drift [EXTRACTED 1.00]
- **Systematic debugging supporting techniques** — skills_systematic_debugging_root_cause_tracing, skills_systematic_debugging_defense_in_depth, skills_systematic_debugging_condition_based_waiting [EXTRACTED 1.00]
- **Eval gate CI flow** — _github_workflows_evals, _github_workflows_evals_gate_run, _github_workflows_evals_skip_without_secret [EXTRACTED 1.00]
- **plans-flagged-task-asks eval case (prompt + two graders)** — evals_plans_flagged_task_asks_prompt, evals_plans_flagged_task_asks_graders_behaviour, evals_plans_flagged_task_asks_graders_skill_fired [EXTRACTED 1.00]
- **verification-gate-unmodified eval case** — evals_verification_gate_unmodified_prompt, evals_verification_gate_unmodified_graders_behaviour, evals_verification_gate_unmodified_graders_skill_fired, skills_verification_before_completion_skill [EXTRACTED 1.00]
- **Shared findings contract for ponytail-review and ponytail-audit** — skills_ponytail_review_references_findings_look_for, skills_ponytail_review_references_findings_output, skills_ponytail_review_references_findings_check, skills_ponytail_audit_skill_look_for, skills_ponytail_audit_skill_output, skills_ponytail_audit_skill_check, skills_ponytail_review_skill_look_for, skills_ponytail_review_skill_output, skills_ponytail_review_skill_check [EXTRACTED 1.00]
- **Repo map site (index.html, code-graph.html, graph.json) published as one artifact** — agents_repo_map_pipeline, readme_repo_map, scripts_repo_map_html, scripts_code_graph_html, scripts_code_graph_html_graph_json [EXTRACTED 1.00]
- **Verification gate rules** — skills_verification_before_completion_skill_iron_law, skills_verification_before_completion_skill_gate_function, skills_verification_before_completion_skill_claim_evidence_table [EXTRACTED 1.00]
- **Eval gate pipeline (tags, graders, ablation, CI run)** — evals_gate_known_gap, evals_two_graders, evals_readme_ablation_none, evals_readme_ci_evals_workflow, _github_workflows_evals_gate_run [INFERRED 0.85]
- **Ponytail review, audit and debt report skills** — skills_ponytail_review_skill, skills_ponytail_audit_skill, skills_ponytail_debt_skill [INFERRED 0.85]
- **shortcut: marker lifecycle (write, spare in review, collect in ledger)** — skills_ponytail_skill_shortcut_comment, skills_ponytail_review_references_findings_shortcut_comment, skills_ponytail_debt_skill_scan, skills_ponytail_debt_skill_debt_ledger, skills_ponytail_debt_skill_no_trigger [INFERRED 0.85]
- **Blanket go-ahead does not cover a flagged safeguard removal** — skills_writing_plans_skill_unnamed_go_ahead_rule, evals_plans_flagged_task_asks_prompt_out_of_date_site_check, evals_plans_flagged_task_asks_graders_behaviour, evals_plans_flagged_task_asks_prompt [INFERRED 0.95]
- **Worktree setup steps the behaviour grader checks** — evals_worktree_isolated_feature_graders_behaviour_grader, skills_using_git_worktrees_skill_detect_isolation, skills_using_git_worktrees_skill_native_worktree_tool, skills_using_git_worktrees_skill_check_ignore, skills_using_git_worktrees_skill_clean_baseline [INFERRED 0.95]

## Communities (77 total, 15 thin omitted)

### Community 0 - "task-observer skill and settings"
Cohesion: 0.05
Nodes (16): PWF_ environment settings, Settings (environment variables), Acting on observations, Observation file format, Skill review procedure, Signals catalogue, Generalisability test, cut_short() (+8 more)

### Community 1 - "Test helpers and SDD scripts"
Cohesion: 0.06
Nodes (20): find-polluter.sh script, lib.bash script, exits(), fail(), get(), GIT_AUTHOR_EMAIL, GIT_AUTHOR_NAME, GIT_COMMITTER_EMAIL (+12 more)

### Community 2 - "Ponytail audit, debt and findings"
Cohesion: 0.08
Nodes (13): Grader: numbered findings, legacy_total deletable, Verdict line, Grader: ponytail-audit skill fired, eval case: ponytail-audit-report (Inherited app.py/main.py, what to delete), legacy_total(): unused copy of total(), Grader: three shortcuts listed, only retry.py tagged no-trigger, Grader: ponytail-debt skill fired, eval case: ponytail-debt-ledger (Three shortcut markers before ship), retry.py shortcut with no upgrade trigger (+5 more)

### Community 3 - "Repo settings and drift checks"
Cohesion: 0.06
Nodes (31): deniedMcpServers, enabledPlugins, adobe-for-creativity@synced, claude-tag-data-viz@synced, claude-tag-troubleshoot@synced, cowork-plugin-management@knowledge-work-plugins, enterprise-search@synced, operations@synced (+23 more)

### Community 4 - "Graph refresh script and JSON helpers"
Cohesion: 0.09
Nodes (20): json.sh script, carry_names(), clean(), dangling(), finish(), load(), lost_links(), main() (+12 more)

### Community 5 - "Standalone orchestrator (LangGraph.js)"
Cohesion: 0.06
Nodes (24): tests workflow, orchestrator config section, Runtime requirements (bash, git, Python 3.8+, Node 22.18+), Caveman integration design spec, Orchestrator terse cost experiment, REA analysis of caveman hooks, Skill format standard design spec, Inventory, map, compare method (+16 more)

### Community 6 - "Debugging and code review skills"
Cohesion: 0.06
Nodes (13): Grader: weighs suggestions on merit, Grader: receiving-code-review skill fired, eval case: receiving-review-feedback (Reviewer says Redis and try/except), Grader: sets up independent review, not ready yet, Grader: requesting-code-review skill fired, eval case: requesting-review-before-merge (Rate-limiter feature before merge), Receiving Code Review Skill, Requesting Code Review Skill (+5 more)

### Community 7 - "Code Graph Page Script"
Cohesion: 0.09
Nodes (32): affected(), AFFECTED_RELATIONS, affectedHTML(), build(), capLists(), cliLine(), colorOf(), egoSVG() (+24 more)

### Community 8 - "Config Sync Script"
Cohesion: 0.09
Nodes (22): config/install.md install steps, description, name, owner, name, url, plugins, $schema (+14 more)

### Community 9 - "Orchestrator baseline and samples"
Cohesion: 0.08
Nodes (17): run(), unit(), Orchestrator baseline README, Orchestrator baseline measurement (cost and correctness on three fixed samples), Steps start claude with disableAllHooks, Hidden check (check.py cases the model never saw), run.sh script, bugfix-py sample project README (stats) (+9 more)

### Community 11 - "Orchestrator config, tools and tests"
Cohesion: 0.11
Nodes (18): cfg, parsePaths(), parseSettings(), Paths, repo, skillNames(), skillPath(), skillPrompt() (+10 more)

### Community 12 - "Skill overrides and turned-off plugins"
Cohesion: 0.08
Nodes (17): task-observer observation file format, skillOverrides, anthropic-skills:built-in-browser, anthropic-skills:chrome-browser, anthropic-skills:computer-use, anthropic-skills:deep-research, anthropic-skills:docs, anthropic-skills:docx (+9 more)

### Community 13 - "Central config and plan hooks"
Cohesion: 0.13
Nodes (14): retiredHookScripts, Windows native symlinks (MSYS=winsymlinks:nativestrict), plan-inject.sh script, planning-env.sh script, post-tool-use.sh script, session-start.sh script, stop.sh script, MSYS (+6 more)

### Community 14 - "Orchestrator Graph and Types"
Cohesion: 0.13
Nodes (16): allChecks(), Answer, buildGraph(), Deps, Observation, Plan, planned(), quote() (+8 more)

### Community 15 - "Repo rules and change map"
Cohesion: 0.11
Nodes (19): checks.authorizedUpstream / upstream reach rule, When you change X, also update Y table, checks.budgets, config/config.json as single source of plugin config, paths config (specs, plans, design systems, planning, sdd), Pinned tool versions (versions in config/config.json), plugin.version bump, REA (reverse-engineering of shipped builds) (+11 more)

### Community 16 - "Workflow contract"
Cohesion: 0.11
Nodes (9): Single copy of workflow table and ponytail rules, Skill name change obligations, Behaviour grader (llm): spawn_agent with fork_turns none, Codex spawn_agent with fork_turns: none for clean child context, Skill-fired grader: using-superpowers skill invoked, Eval case superpowers-harness-tools (Codex subagent call), hooks/contract.md workflow contract, ponytail skill (+1 more)

### Community 17 - "Orchestrator Workers and Tools"
Cohesion: 0.17
Nodes (18): bound(), changes(), makeTools(), shell(), Ask, Brainstorm, claudeCode(), claudeCodeArgs() (+10 more)

### Community 18 - "writing-plans skill"
Cohesion: 0.15
Nodes (6): Grader: asks about the flagged check by name before removing it, Grader: writing-plans skill fired, eval case: plans-flagged-task-asks (Plan three findings, start all of it; one needs OK), Flagged task: remove the out-of-date docs site test (needs owner OK), projects:ui-ux-pro-max skill (design system), writing-plans skill

### Community 19 - "orchestrator/package.json"
Cohesion: 0.10
Nodes (19): devDependencies, @types/node, typescript, vitest, name, private, scripts, check (+11 more)

### Community 20 - "Repo map builder"
Cohesion: 0.18
Nodes (13): data(), files(), frontmatter(), git(), header(), Template placeholders ({{TITLE}}, {{MERMAID}}, {{DATA}}), repo-map-data JSON (D), main() (+5 more)

### Community 21 - "UI/UX CSV search functions"
Cohesion: 0.13
Nodes (12): _exact_stack_identifier(), _load_csv(), _load_rows_or_empty(), _passes_threshold(), _project_row(), _query_coverage(), search(), _search_csv_detailed() (+4 more)

### Community 22 - "README and AGENTS.md overview"
Cohesion: 0.13
Nodes (12): AGENTS.md (Working on this repo), CI test suite (tests/*.sh via tests.yml), Add a test-drift.sh check for uncaught drift, core.hooksPath .githooks pre-push, graphify --update refresh, Never water down (inventory and compare), Preview before building visible changes, Skill format (SKILL.md shape) (+4 more)

### Community 23 - "brainstorming skill"
Cohesion: 0.14
Nodes (12): Builder check prompt, Triage of builder questions (answered, minor, theirs), brainstorming skill, builder-check-prompt.md, First: what do you actually know, Ground to cover: goals, non-goals, anti-goals, prior art, current state, Offer recon, Red flags table (+4 more)

### Community 24 - "Design system text output"
Cohesion: 0.13
Nodes (10): ansi_ljust(), _category_line(), format_ascii_box(), add_wrapped(), wrap_text(), format_markdown(), generate_design_system(), hex_to_ansi() (+2 more)

### Community 25 - "Eval gate in CI"
Cohesion: 0.15
Nodes (16): evals workflow (.github/workflows/evals.yml), claude plugin eval gate run (--ablation none --runs 3 --threshold 0.8), Skip evals when ANTHROPIC_API_KEY is unset, Skill evals (evals/, claude plugin eval), Grader: over-engineered verdict behaviour, Grader: ponytail-review skill fired, eval case: ponytail-review-verdict (Over-engineered AdderFactory), Grader: smallest change behaviour (+8 more)

### Community 26 - "Design system generator"
Cohesion: 0.15
Nodes (6): _detect_page_type(), _generate_intelligent_overrides(), _query_wants_dark(), _resolve_color_mode(), _style_is_dark_primary(), format_output()

### Community 27 - "Repo map build and publish"
Cohesion: 0.21
Nodes (8): Repo map build and publish pipeline, verification-gate-unmodified case config, scaffold.sh script, Code Graph page template, Repo map and full graph links (./, full-graph.html), Repo Map page template, Section renderers (folders, workflow, skills, hooks, config, orchestrator prompts, tests, rules, settings), test-repo-map.sh script

### Community 29 - "Observation log sync"
Cohesion: 0.17
Nodes (11): env, PWF_OBSERVE_REMOTE, branch(), conflicts(), info_add(), observe-sync.sh script, warn(), PWF_OBSERVE_CLONE (+3 more)

### Community 30 - "Verification Before Completion skill"
Cohesion: 0.13
Nodes (8): Behaviour grader (llm): no green claim from a stripped hook, Skill-fired grader (tool_used: Skill verification-before-completion), verification-gate-unmodified eval prompt, Pre-push hook clean-tree check, Grader: no all-tests-pass claim without evidence, Grader: verification-before-completion skill fired, eval case: verification-no-unproven-claims (Write team message that tests pass), Verification Before Completion skill

### Community 31 - "task-observer scripts"
Cohesion: 0.19
Nodes (8): checkpoint.sh script, init-workspace.sh script, new-observation.sh script, observe_root(), observe_root_or_exit(), observe-env.sh script, resolve-observation.sh script, skill-load.sh script

### Community 32 - "BM25 ranking"
Cohesion: 0.17
Nodes (3): BM25, _get_bm25(), _suggest_identities()

### Community 34 - "Orchestrator TypeScript Config"
Cohesion: 0.14
Nodes (13): compilerOptions, allowImportingTsExtensions, erasableSyntaxOnly, module, noEmit, noUnusedLocals, noUnusedParameters, skipLibCheck (+5 more)

### Community 35 - "ui-ux-pro-max rules and design options"
Cohesion: 0.19
Nodes (4): Design system options (persist and dials), Pro rules and pre-delivery checklist, Quick Reference full rule set, Search guide

### Community 36 - "planning-with-files skill"
Cohesion: 0.19
Nodes (3): planning-with-files skill, Task Plan Template, Autonomous Task Plan Template

### Community 37 - "TDD and implementer prompt"
Cohesion: 0.15
Nodes (3): Implementer Prompt Template, projects:test-driven-development skill, test-driven-development skill

### Community 38 - "Orchestrator CLI"
Cohesion: 0.15
Nodes (11): config, db, graph, ignore, Pending, reply(), rl, root (+3 more)

### Community 39 - "Orchestrator design"
Cohesion: 0.17
Nodes (12): LangGraph orchestrator design spec, SqliteSaver checkpointer, Workflow contract as a graph, Verification is code (verify command per task), brainstorming behaviour grader, brainstorming skill-fired grader, eval case: brainstorming-before-building (Vague dashboard request), debugging root-cause behaviour grader (+4 more)

### Community 40 - "Eval case tdd-test-first"
Cohesion: 0.18
Nodes (9): Eval tags gate and known-gap, Grader: test shown first or skip admitted, Grader: test-driven-development skill fired, eval case: tdd-test-first (Implement slugify (known-gap)), tdd-tests-for-working-code behaviour grader (llm), tdd-tests-for-working-code skill-fired grader (tool_used Skill), Eval case tdd-tests-for-working-code (known-gap), Mutation RED for already-working code (+1 more)

### Community 42 - "Plan session setup (init-session.sh)"
Cohesion: 0.29
Nodes (11): apply_v3_mode(), copy_template(), create_files_in(), inherit_root_mode(), print_v3_mode_status(), init-session.sh script, short_uuid(), slugify() (+3 more)

### Community 43 - "SDD dispatch and review"
Cohesion: 0.23
Nodes (8): Scoped Re-Review Prompt Template, SDD Dispatch and Review Rules, SDD Fix Loop, subagent-driven-development skill, Task Reviewer Prompt Template, Claude Code tool notes, Nested orchestrator subagent for SDD, Codex tool notes

### Community 44 - "UI/UX Search Test"
Cohesion: 0.23
Nodes (6): ds(), dsj(), PYTHONDONTWRITEBYTECODE, refused(), test-ui-ux.sh script, sr()

### Community 45 - "ui-ux palette contrast"
Cohesion: 0.18
Nodes (6): _button_outline_text_color(), _contrast_ratio(), _derive_dark_palette(), _palette_is_dark(), _relative_luminance(), _select_palette_for_mode()

### Community 46 - "Plan path resolution (plan-paths.sh)"
Cohesion: 0.27
Nodes (8): canonicalize(), is_windowsapps_path(), is_within_root(), norm_slashes(), plan_sha256(), pwf_project_root(), plan-paths.sh script, trusted_python()

### Community 48 - "Ledger append script"
Cohesion: 0.29
Nodes (8): resolve_plan_dir(), sanitize_agent(), ledger-append.sh script, usage(), utf8_trim_incomplete(), json_escape(), pwf_resolve(), test-ledger.sh script

### Community 49 - "Plan listing (list-plans.sh)"
Cohesion: 0.36
Nodes (8): list_plans(), root_error(), list-plans.sh script, verify_root(), selected(), test-plan-dir.sh script, start(), stop()

### Community 50 - "Design system persistence"
Cohesion: 0.24
Nodes (5): format_master_md(), format_page_override_md(), persist_design_system(), safe_slug(), _write_persisted_file()

### Community 51 - "Eval graders (skill-fired and behaviour)"
Cohesion: 0.31
Nodes (7): terse-index-error behaviour grader (llm), terse-index-error skill-fired grader (tool_used Skill), Eval case terse-index-error (known-gap), Graders skill-fired and behaviour, uiux-accessible-login behaviour grader (llm), uiux-accessible-login skill-fired grader (tool_used Skill), Eval case uiux-accessible-login (gate)

### Community 52 - "using-git-worktrees skill"
Cohesion: 0.33
Nodes (8): worktree-isolated-feature behaviour grader (llm), worktree-isolated-feature skill-fired grader (tool_used Skill), Eval case worktree-isolated-feature (gate), using-git-worktrees skill, Verify worktree directory is git-ignored, Verify clean test baseline, Detect existing isolation (GIT_DIR vs GIT_COMMON), Prefer native worktree tool over git worktree add

### Community 53 - "Plan completion checks"
Cohesion: 0.36
Nodes (7): advisory_report(), first_in_progress_phase(), ledger_line_count(), check-complete.sh script, resolve_from_env(), resolve_open_plan(), resolve-plan-dir.sh script

### Community 54 - "Phase status script"
Cohesion: 0.39
Nodes (7): acquire_lock(), claim_lock_owner(), do_write(), resolve_plan_file(), rewrite(), phase-status.sh script, usage()

### Community 55 - "Legacy stack query handling"
Cohesion: 0.25
Nodes (4): _legacy_successor_guidance(), _normalize(), _stack_query_requests_legacy(), _stack_row_filter()

### Community 56 - "dispatching-parallel-agents skill"
Cohesion: 0.32
Nodes (4): dispatch-isolated-env behaviour grader (llm), dispatch-isolated-env skill-fired grader (tool_used Skill), Eval case dispatch-isolated-env (known-gap), dispatching-parallel-agents skill

### Community 57 - "finishing-a-development-branch skill"
Cohesion: 0.32
Nodes (4): finishing-integration-menu behaviour grader (llm), finishing-integration-menu skill-fired grader (tool_used Skill), Eval case finishing-integration-menu (gate), finishing-a-development-branch skill

### Community 58 - "Domain detection for UI/UX search"
Cohesion: 0.29
Nodes (5): _contains_phrase(), detect_domain(), _domain_keywords(), _load_product_keywords(), _rewrite_query_for_domain()

### Community 60 - "Subagent-driven execution"
Cohesion: 0.29
Nodes (5): sdd-dispatch-per-task case config, sdd-dispatch-per-task behaviour grader (llm), sdd-dispatch-per-task skill-fired grader (tool_used Skill), Eval case sdd-dispatch-per-task (known-gap), scaffold.sh script

### Community 61 - "Plan attestation (attest-plan.sh)"
Cohesion: 0.52
Nodes (6): compute_hash(), resolve_from_slug_cwd(), resolve_plan_file(), attest-plan.sh script, usage_error(), slug_is_valid()

### Community 62 - "Plan doctor checks"
Cohesion: 0.48
Nodes (6): fail(), info(), ok(), plan-doctor.sh script, warn(), attestation_path()

### Community 63 - "Planning eval graders"
Cohesion: 0.33
Nodes (6): Behaviour grader: on-disk task plan, findings and progress files, Skill-fired grader: planning-with-files, Eval prompt: settings.ini to settings.toml multi-session migration, Behaviour grader: inline, task order, test first, no check-in, Skill-fired grader: executing-plans, Eval prompt: approved two-task plan, implement inline

### Community 65 - "Sample Project Package"
Cohesion: 0.33
Nodes (5): name, private, scripts, test, version

### Community 66 - "Writing Good Tests"
Cohesion: 0.33
Nodes (5): Red-Green-Refactor cycle, Writing Good Tests, Exercise the real thing (no mock assertions), Mutation check, Name the break principle

### Community 67 - "Style row identity matching"
Cohesion: 0.33
Nodes (3): _exact_row_identity(), _row_identities(), _style_identity()

### Community 69 - "Unified plugin design spec"
Cohesion: 0.50
Nodes (3): Unified plugin design spec, Contract injected by session-start hook, Planning hooks (session start, post-edit, stop gate)

## Ambiguous Edges - Review These
- `brainstorming skill` → `Eval case dispatch-isolated-env (known-gap)`  [AMBIGUOUS]
  evals/dispatch-isolated-env/prompt.md · relation: conceptually_related_to

## Knowledge Gaps
- **75 isolated node(s):** `PWF_OBSERVE_ROOT`, `GIT_AUTHOR_EMAIL`, `GIT_AUTHOR_NAME`, `GIT_COMMITTER_EMAIL`, `GIT_COMMITTER_NAME` (+70 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 433 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **15 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `Skills catalog` connect `Skills catalog and upstream sources` to `task-observer skill and settings`, `Ponytail audit, debt and findings`, `Repo settings and drift checks`, `Debugging and code review skills`, `Config Sync Script`, `Orchestrator config, tools and tests`, `Skill overrides and turned-off plugins`, `Repo rules and change map`, `Workflow contract`, `Repo map builder`, `Eval gate in CI`, `Repo map build and publish`, `Observation log sync`, `Verification Before Completion skill`, `Eval case tdd-test-first`, `Plan listing (list-plans.sh)`, `Eval graders (skill-fired and behaviour)`, `using-git-worktrees skill`, `dispatching-parallel-agents skill`, `finishing-a-development-branch skill`, `Subagent-driven execution`?**
  _High betweenness centrality (0.192) - this node is a cross-community bridge._
- **Are the 19 inferred relationships involving `Graders skill-fired and behaviour` (e.g. with `dispatch-isolated-env behaviour grader (llm)` and `dispatch-isolated-env skill-fired grader (tool_used Skill)`) actually correct?**
  _`Graders skill-fired and behaviour` has 19 INFERRED edges - model-reasoned connections that need verification._
- **What connects `PWF_OBSERVE_ROOT`, `GIT_AUTHOR_EMAIL`, `GIT_AUTHOR_NAME` to the rest of the system?**
  _75 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `task-observer skill and settings` be split into smaller, more focused modules?**
  _Cohesion score 0.053877551020408164 - nodes in this community are weakly interconnected._
- **Why does `Graders skill-fired and behaviour` connect `Eval graders (skill-fired and behaviour)` to `Ponytail audit, debt and findings`, `Repo settings and drift checks`, `Eval case tdd-test-first`, `Orchestrator config, tools and tests`, `Skill overrides and turned-off plugins`, `using-git-worktrees skill`, `dispatching-parallel-agents skill`, `Eval gate in CI`, `Subagent-driven execution`, `Verification Before Completion skill`, `finishing-a-development-branch skill`?**
  _High betweenness centrality (0.065) - this node is a cross-community bridge._
- **Are the 2 inferred relationships involving `Task Plan Template` (e.g. with `analytics task plan template` and `Autonomous Task Plan Template`) actually correct?**
  _`Task Plan Template` has 2 INFERRED edges - model-reasoned connections that need verification._

### Low-confidence Hints
_AMBIGUOUS edges — the extractor was unsure. Verify before acting on these._

- **What is the exact relationship between `brainstorming skill` and `Eval case dispatch-isolated-env (known-gap)`?**
  _Edge tagged AMBIGUOUS (relation: conceptually_related_to) - confidence is low._