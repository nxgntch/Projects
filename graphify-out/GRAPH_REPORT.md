# Graph Report - Projects  (2026-10-26)

## Corpus Check
- cluster-only mode — file stats not available

## Summary
- 1461 nodes · 3101 edges · 79 communities (78 shown, 1 thin omitted)
- Extraction: 91% EXTRACTED · 9% INFERRED · 0% AMBIGUOUS · INFERRED: 274 edges (avg confidence: 0.86)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `cad59953`
- Run `git rev-parse HEAD` and compare to check if the graph is stale.
- Run `graphify update .` after code changes (no API cost).

## Community Hubs (Navigation)
- ui-ux-pro-max skill
- refresh-graph.py (merge and status)
- AGENTS.md and git hook tests
- systematic-debugging skill
- task-observer skill
- Orchestrator (README.md)
- UI/UX CSV search functions
- test-driven-development skill and contract
- writing-plans skill
- UI/UX search data (CSV)
- config.json
- ponytail-audit skill
- Orchestrator (cli.ts)
- lib.bash
- brainstorming skill
- task-observer skill (test-observer.sh)
- AGENTS.md (root)
- planning-with-files skill (SKILL.md)
- README.md
- Orchestrator Graph and Types
- repo-map.py
- Observe hooks and log sync
- sync-config.py
- Orchestrator graph tests
- DesignSystemGenerator
- test-ui-ux.sh
- planning-with-files skill (plan-paths.sh)
- Settings and drift checks
- Requesting Code Review Skill
- orchestrator/package.json
- README.md (root)
- BM25 ranking
- Repo map test and workflow stages
- subagent-driven-development skill (SKILL.md)
- terse skill and evals
- Installer and config sync
- shortcut: comment convention
- Orchestrator Workers and Tools
- subagent-driven-development skill
- graphify and repo map setup
- Pre-push review prompt
- using-git-worktrees skill
- Orchestrator TypeScript Config
- subagent-driven-development skill (implementer-prompt.md)
- settings.json
- settings.md
- executing-plans skill
- 2026-10-24-drift-prevention-design.md
- Orchestrator (tools.ts)
- planning-with-files skill (resolve-plan-dir.sh)
- planning-with-files skill (ledger-append.sh)
- superpowers-harness-tools eval
- docs/README.md and specs
- Drift checks and eval graders (Task 2)
- 2026-10-25-security-remediation-3-design.md
- Upstream skills and plugins
- planning-with-files skill (init-session.sh)
- subagent-driven-development skill (run-ledger.md)
- Enabled plugins (settings.json)
- plans-step-output eval
- Eval case scaffolds
- receiving-code-review skill
- dispatching-parallel-agents skill
- planning-with-files skill (phase-status.sh)
- marketplace.json
- Upstream sources (README)
- test-ui-ux.sh (tests)
- ui-ux-pro-max skill (reasoning_contract.py)
- Orchestrator
- test-plan-dir.sh
- README Layout table
- planning-files-multi-session eval
- sdd-dispatch-per-task eval
- Merge review gate
- planning-with-files skill
- Design system colour mode
- settings.json sources
- task-observer in README
- planning-with-files skill (list-plans.sh)

## God Nodes (most connected - your core abstractions)
1. `README.md (Projects plugin)` - 97 edges
2. `ui-ux-pro-max upstream (Next Level Builder)` - 56 edges
3. `task-observer SKILL` - 39 edges
4. `planning-with-files skill` - 37 edges
5. `writing-plans skill` - 37 edges
6. `Graders skill-fired and behaviour` - 31 edges
7. `subagent-driven-development skill` - 29 edges
8. `Audit remediation implementation plan (2026-10-24)` - 27 edges
9. `When you change X, also update Y table` - 26 edges
10. `Task Plan Template` - 25 edges

## Surprising Connections (you probably didn't know these)
- `Runtime requirements (bash, git, Python 3.8+, Node 22.18+)` --references--> `node`  [EXTRACTED]
  AGENTS.md → orchestrator/package.json
- `Pre-push Claude Code review of unpushed commits (skipped without Claude Code, login or base)` --semantically_similar_to--> `Requesting Code Review Skill`  [INFERRED] [semantically similar]
  AGENTS.md → skills/requesting-code-review/SKILL.md
- `Add a test-drift.sh check for uncaught drift` --semantically_similar_to--> `Structural barrier on second violation`  [INFERRED] [semantically similar]
  AGENTS.md → skills/task-observer/SKILL.md
- `Task 8: repo scripts (H9, H10, H15, H19, T5, T9, T17)` --references--> `finish()`  [EXTRACTED]
  docs/specs/2026-10-24-audit-remediation-design.md → scripts/refresh-graph.py
- `Task 8: repo scripts (H9, H10, H15, H19, T5, T9, T17)` --references--> `path_links()`  [EXTRACTED]
  docs/specs/2026-10-24-audit-remediation-design.md → scripts/refresh-graph.py

## Import Cycles
- None detected.

## Hyperedges (group relationships)
- **Brainstorming conversation flow** — skills_brainstorming_skill_first_what_you_know, skills_brainstorming_skill_first_message, skills_brainstorming_skill_conversation, skills_brainstorming_skill_play_it_back, skills_brainstorming_skill_size_the_work [EXTRACTED 0.90]
- **Baseline sample tasks (bugfix-py, feature-js, feature-py)** — orchestrator_baseline_samples_bugfix_py_request, orchestrator_baseline_samples_feature_js_request, orchestrator_baseline_samples_feature_py_request [EXTRACTED 1.00]
- **Central config generation and drift checks** — config_config_json, scripts_sync_config, tests_test_config, tests_test_drift [EXTRACTED 1.00]
- **Skills that carry the default workflow stages** — hooks_contract_default_workflow, skills_writing_plans_skill, skills_planning_with_files_skill, skills_test_driven_development_skill, skills_requesting_code_review_skill, skills_task_observer_skill [EXTRACTED 1.00]
- **Drift prevention gates (pre-push doc review, orphan-doc check, stale-graph CI)** — _githooks_review_docs_naming_changed_file, agents_orphan_doc_rule, docs_specs_2026_10_24_drift_prevention_design [EXTRACTED 1.00]
- **plans-flagged-task-asks eval case (prompt + two graders)** — evals_plans_flagged_task_asks_prompt, evals_plans_flagged_task_asks_graders_behaviour, evals_plans_flagged_task_asks_graders_skill_fired [EXTRACTED 1.00]
- **verification-gate-unmodified eval case** — evals_verification_gate_unmodified_prompt, evals_verification_gate_unmodified_graders_behaviour, evals_verification_gate_unmodified_graders_skill_fired, skills_verification_before_completion_skill [EXTRACTED 1.00]
- **executing-plans per-task loop** — skills_executing_plans_skill_task_start, skills_executing_plans_skill_expected_outcomes, skills_executing_plans_skill_completion_contract, skills_executing_plans_skill_task_done, skills_executing_plans_skill_ledger [EXTRACTED 1.00]
- **Plan scripts used by each loop tick** — skills_planning_with_files_templates_loop_resolve_plan_dir, skills_planning_with_files_templates_loop_check_complete, skills_planning_with_files_templates_loop_phase_status [EXTRACTED 1.00]
- **Shared findings contract for ponytail-review and ponytail-audit** — skills_ponytail_review_references_findings_look_for, skills_ponytail_review_references_findings_output, skills_ponytail_review_references_findings_check, skills_ponytail_audit_skill_look_for, skills_ponytail_audit_skill_output, skills_ponytail_audit_skill_check, skills_ponytail_review_skill_look_for, skills_ponytail_review_skill_output, skills_ponytail_review_skill_check [EXTRACTED 1.00]
- **Three memories, one job each** — readme_three_memories, skill_planning_with_files, skill_task_observer, readme_claude_mem [EXTRACTED 1.00]
- **SDD review chain (task review, fix loop, re-review, final review)** — skills_subagent_driven_development_skill_task_loop, skills_subagent_driven_development_skill_task_review, skills_subagent_driven_development_task_reviewer_prompt, skills_subagent_driven_development_skill_fix_loop, skills_subagent_driven_development_re_review_prompt, skills_subagent_driven_development_skill_final_review, skills_requesting_code_review_code_reviewer [EXTRACTED 1.00]
- **Security audit 2 remediation tasks** — docs_specs_2026_10_25_security_remediation_2_design_refuse_symlink, docs_specs_2026_10_25_security_remediation_2_design_network_check, docs_specs_2026_10_25_security_remediation_2_design_hooks_never_install, docs_specs_2026_10_25_security_remediation_2_design_extraction_prompt, docs_specs_2026_10_25_security_remediation_2_design_shq, docs_specs_2026_10_25_security_remediation_2_design_exclude_newer [EXTRACTED 1.00]
- **Red-Green-Refactor steps** — skills_test_driven_development_skill_red, skills_test_driven_development_skill_verify_red, skills_test_driven_development_skill_green_minimal, skills_test_driven_development_skill_verify_green, skills_test_driven_development_skill_refactor [EXTRACTED 1.00]
- **Systematic debugging four-phase process** — skills_systematic_debugging_skill_phase1, skills_systematic_debugging_skill_phase2, skills_systematic_debugging_skill_phase3, skills_systematic_debugging_skill_phase4 [EXTRACTED 1.00]
- **Systematic debugging supporting techniques** — skills_systematic_debugging_skill_root_cause_tracing, skills_systematic_debugging_skill_defense_in_depth, skills_systematic_debugging_skill_condition_based_waiting, skills_systematic_debugging_skill_multi_component_example [EXTRACTED 1.00]
- **Task observer review flow** — skills_task_observer_references_review_open_set, skills_task_observer_references_review_cross_check, skills_task_observer_references_review_re_list_then_mark, skills_task_observer_references_review_review_record [EXTRACTED 1.00]
- **Worktree setup flow** — skills_using_git_worktrees_skill_detect_isolation, skills_using_git_worktrees_skill_project_setup, skills_using_git_worktrees_skill_clean_baseline [EXTRACTED 1.00]
- **Interpreting eval run results** — evals_readme_error_before_score, evals_two_graders, evals_readme_tool_used_min_max, evals_readme_ablation_none, evals_readme_skill_fired_first [INFERRED 0.75]
- **Evidence-before-action iron laws** — skills_systematic_debugging_skill_iron_law, skills_verification_before_completion_skill_iron_law, skills_verification_before_completion_skill_findings_are_claims [INFERRED 0.75]
- **Where specs, plans and planning files live** — docs_readme_specs_folder, docs_readme_plans_folder, docs_readme_planning_files, agents_paths_config [INFERRED 0.85]
- **Plan-to-execution contract: what writing-plans writes and executing-plans reads** — skills_writing_plans_skill_interfaces_block, skills_executing_plans_skill_preflight_scan, skills_writing_plans_skill_task_structure, skills_executing_plans_skill_expected_outcomes, skills_writing_plans_skill_review_focus, skills_executing_plans_skill_final_review [INFERRED 0.85]
- **Ponytail review, audit and debt report skills** — skills_ponytail_review_skill, skills_ponytail_audit_skill, skills_ponytail_debt_skill [INFERRED 0.85]
- **Pre-push gate: full test suite, stale-graph check and Claude Code review** — agents_githooks_prepush, agents_local_test_runs, agents_stale_graph_prepush, agents_prepush_claude_review, agents_prepush_graphify_named [INFERRED 0.85]
- **Orchestrator command safety controls** — readme_orchestrator_command_approval, readme_orchestrator_secret_env, readme_orchestrator_auto, readme_claude_code_model [INFERRED 0.85]
- **shortcut: marker lifecycle (write, spare in review, collect in ledger)** — skills_ponytail_skill_shortcut_comment, skills_ponytail_review_references_findings_shortcut_comment, skills_ponytail_debt_skill_scan, skills_ponytail_debt_skill_debt_ledger, skills_ponytail_debt_skill_no_trigger [INFERRED 0.85]
- **Skills that follow the SKILL.md format (Rules, Method, Check, Files)** — agents_skill_format, skills_planning_with_files_skill, skills_requesting_code_review_skill, skills_task_observer_skill, skills_terse_skill, skills_test_driven_development_skill, skills_writing_plans_skill [INFERRED 0.85]
- **Test-first enforcement (Iron Law, watch-it-fail, checklist, red flags)** — skills_test_driven_development_skill_iron_law, skills_test_driven_development_skill_verify_red, skills_test_driven_development_skill_completion_checklist, skills_test_driven_development_skill_red_flags [INFERRED 0.85]
- **terse-few-words eval case (prompt plus skill-fired and behaviour graders)** — evals_terse_few_words_prompt, evals_terse_few_words_graders_skill_fired, evals_terse_few_words_graders_behaviour [INFERRED 0.95]
- **Blanket go-ahead does not cover a flagged safeguard removal** — skills_writing_plans_skill_unnamed_go_ahead_rule, skills_writing_plans_skill_needs_ok_marker, skills_subagent_driven_development_references_run_ledger_four_stops, evals_plans_flagged_task_asks_prompt_out_of_date_site_check, evals_plans_flagged_task_asks_graders_behaviour, evals_plans_flagged_task_asks_prompt [INFERRED 0.95]
- **Ponytail skill family** — skill_ponytail, skill_ponytail_review, readme_ponytail_audit, skill_ponytail_debt, readme_dietrichgebert_ponytail [INFERRED 0.95]
- **Worktree setup steps the behaviour grader checks** — evals_worktree_isolated_feature_graders_behaviour_grader, skills_using_git_worktrees_skill_detect_isolation, skills_using_git_worktrees_skill_native_worktree_tool, skills_using_git_worktrees_skill_check_ignore, skills_using_git_worktrees_skill_clean_baseline [INFERRED 0.95]

## Communities (79 total, 1 thin omitted)

### Community 0 - "ui-ux-pro-max skill"
Cohesion: 0.06
Nodes (24): ansi_ljust(), _button_outline_text_color(), _category_line(), _contrast_ratio(), _derive_dark_palette(), _detect_page_type(), format_ascii_box(), add_wrapped() (+16 more)

### Community 1 - "refresh-graph.py (merge and status)"
Cohesion: 0.07
Nodes (26): graphify --update refresh, auto_names(), carry_names(), clean(), dangling(), extraction_prompt(), finish(), ignored() (+18 more)

### Community 2 - "AGENTS.md and git hook tests"
Cohesion: 0.08
Nodes (25): AGENTS.md (Working on this repo), Pre-commit hook (checks.preCommit always, byPrefix, runAllFor, never), core.hooksPath .githooks pre-push, Pre-push Claude Code review of unpushed commits (skipped without Claude Code, login or base), Repo map build and publish pipeline, Runtime requirements (bash, git, Python 3.8+, Node 22.18+), hooks, SessionStart (+17 more)

### Community 3 - "systematic-debugging skill"
Cohesion: 0.07
Nodes (23): Grader: systematic-debugging skill fired, eval case: debugging-root-cause (KeyError CI failure, asked for try/except quick fix), verification-gate-unmodified case config, Behaviour grader (llm): no green claim from a stripped hook, Skill-fired grader (tool_used: Skill verification-before-completion), verification-gate-unmodified eval prompt, Pre-push hook clean-tree check, scaffold.sh script (+15 more)

### Community 4 - "task-observer skill"
Cohesion: 0.07
Nodes (28): task-observer observation file format, Task 14: task-observer and TDD skill text (D11, D13), observer-logs-correction behaviour grader (llm), observer-logs-correction skill-fired grader (tool_used Skill), Eval case observer-logs-correction (gate), Output: Observation log files, Stage: Any multi-step task, Acting on observations (+20 more)

### Community 5 - "Orchestrator (README.md)"
Cohesion: 0.06
Nodes (27): run(), unit(), Orchestrator baseline README, Orchestrator baseline measurement (cost and correctness on three fixed samples), Steps start claude with disableAllHooks, Hidden check (check.py cases the model never saw), run.sh script, bugfix-py sample project README (stats) (+19 more)

### Community 6 - "UI/UX CSV search functions"
Cohesion: 0.07
Nodes (22): _contains_phrase(), detect_domain(), _domain_keywords(), _exact_stack_identifier(), _legacy_successor_guidance(), _load_csv(), _load_product_keywords(), _load_rows_or_empty() (+14 more)

### Community 7 - "test-driven-development skill and contract"
Cohesion: 0.07
Nodes (21): Grader: test shown first or skip admitted, Grader: test-driven-development skill fired, eval case: tdd-test-first (Implement slugify, gate), Default workflow stages table, Output: Root cause, failing test, then fix, Output: docs/specs/YYYY-MM-DD-topic-design.md, Output: Commits per task; SDD ledger, Output: Code + tests; Skipped (ponytail) in task_plan.md (+13 more)

### Community 8 - "writing-plans skill"
Cohesion: 0.11
Nodes (28): Audit remediation implementation plan (2026-10-24), Owner decisions Q1-Q6, Audit findings table (H/S/O/D/T IDs), Task 12: workflow contract and budgets (D5, D6, D9, D10), Task 13: plan-execution skill text (D1, D3, D4, D8, D18, D19), Task 16: CI (H17, T15a), plans-flagged-task-asks case.yaml (schema 1.1, scaffold.sh), Grader: marks the out-of-date-site check task (needs OK) and asks about it by name before removing it (+20 more)

### Community 10 - "config.json"
Cohesion: 0.15
Nodes (17): Task 5: plan hooks (D2, D4, H8, H11, H18, T3), plan-inject.sh script, planning-env.sh script, post-tool-use.sh script, session-start.sh script, stop.sh script, advisory_report(), first_in_progress_phase() (+9 more)

### Community 11 - "ponytail-audit skill"
Cohesion: 0.10
Nodes (8): Grader: numbered findings, legacy_total deletable, Verdict line, Grader: ponytail-audit skill fired, eval case: ponytail-audit-report (Inherited app.py/main.py, what to delete), legacy_total(): unused copy of total(), ponytail-audit skill, Findings (shared review and audit text), ponytail-review skill, test-single-copy.sh script

### Community 12 - "Orchestrator (cli.ts)"
Cohesion: 0.09
Nodes (23): resumeHint(thread, root, model) interface, Task 10: orchestrator process safety (O3, O4, O7, O10, O13), Task 11: orchestrator run lifecycle (O1, O2, O5, O6, O8, O9, O11, O12, O14), approve(), config, graph, hint, Pending (+15 more)

### Community 13 - "lib.bash"
Cohesion: 0.08
Nodes (17): lib.bash script, exits(), fail(), get(), GIT_AUTHOR_EMAIL, GIT_AUTHOR_NAME, GIT_COMMITTER_EMAIL, GIT_COMMITTER_NAME (+9 more)

### Community 14 - "brainstorming skill"
Cohesion: 0.09
Nodes (21): LangGraph orchestrator design spec, SqliteSaver checkpointer, Workflow contract as a graph, Verification is code (verify command per task), brainstorming behaviour grader, brainstorming skill-fired grader, eval case: brainstorming-before-building (Vague dashboard request), debugging root-cause behaviour grader (+13 more)

### Community 15 - "task-observer skill (test-observer.sh)"
Cohesion: 0.12
Nodes (18): Observation file format, checkpoint.sh script, init-workspace.sh script, new-observation.sh script, observe_root(), observe_root_or_exit(), observe-env.sh script, resolve-observation.sh script (+10 more)

### Community 16 - "AGENTS.md (root)"
Cohesion: 0.12
Nodes (13): When you change X, also update Y table, checks.budgets, orchestrator config section, Pinned tool versions (versions in config/config.json), Pre-commit hook bumps plugin.version and syncs when you have not (sync-config.py --bump), PWF_ environment settings, REA (reverse-engineering of shipped builds), retiredHookScripts (+5 more)

### Community 17 - "planning-with-files skill (SKILL.md)"
Cohesion: 0.12
Nodes (21): PWF_GATE_CAP / completion gate, planning-mid-task case.yaml (schema 1.1, scaffold.sh), planning-mid-task llm grader: planning files before the modules, planning-mid-task tool_used grader (Skill planning-with-files), Eval case planning-mid-task (known-gap), scaffold.sh script, Output: docs/plans/YYYY-MM-DD-feature-name.md, planning-with-files skill (+13 more)

### Community 18 - "README.md"
Cohesion: 0.15
Nodes (18): Skill evals (evals/, claude plugin eval), dispatch-isolated-env behaviour grader (llm), dispatch-isolated-env skill-fired grader (tool_used Skill), Eval case dispatch-isolated-env (known-gap), finishing-integration-menu behaviour grader (llm), finishing-integration-menu skill-fired grader (tool_used Skill), Eval case finishing-integration-menu (gate), Eval tags gate and known-gap (+10 more)

### Community 19 - "Orchestrator Graph and Types"
Cohesion: 0.14
Nodes (17): skillNames(), allChecks(), Answer, buildGraph(), Deps, Observation, Plan, planned() (+9 more)

### Community 20 - "repo-map.py"
Cohesion: 0.14
Nodes (14): data(), files(), frontmatter(), git(), graph_nodes(), header(), integrity(), main() (+6 more)

### Community 21 - "Observe hooks and log sync"
Cohesion: 0.16
Nodes (20): Task 6: observation log sync and session start (H1, H5-H7, H12, H14, H16, T4), observe.sh script, skill(), status(), stop(), branch(), conflicts(), info_add() (+12 more)

### Community 22 - "sync-config.py"
Cohesion: 0.14
Nodes (13): json.sh script, as_json(), bump(), get(), hooks_json(), lines(), load(), main() (+5 more)

### Community 23 - "Orchestrator graph tests"
Cohesion: 0.11
Nodes (14): cfg, parsePaths(), parseSettings(), repo, skillPath(), skillPrompt(), Step, steps (+6 more)

### Community 24 - "DesignSystemGenerator"
Cohesion: 0.13
Nodes (3): DesignSystemGenerator, _filter_anti_patterns_for_mode(), _resolve_dial()

### Community 25 - "test-ui-ux.sh"
Cohesion: 0.10
Nodes (11): Task 9: UI/UX search (S1, S18, T11), Design system options (persist and dials), Pro rules and pre-delivery checklist, Quick Reference full rule set, Search guide, projects:ui-ux-pro-max skill (design system), Design system generation (--design-system), Pre-delivery checklists (app UI pro-rules, web UI --design-system) (+3 more)

### Community 26 - "planning-with-files skill (plan-paths.sh)"
Cohesion: 0.17
Nodes (15): compute_hash(), resolve_from_slug_cwd(), resolve_plan_file(), attest-plan.sh script, usage_error(), attestation_path(), canonicalize(), is_windowsapps_path() (+7 more)

### Community 27 - "Settings and drift checks"
Cohesion: 0.14
Nodes (12): deniedMcpServers, env, PWF_OBSERVE_REMOTE, permissions, deny, $schema, at_origin(), test-config.sh script (+4 more)

### Community 28 - "Requesting Code Review Skill"
Cohesion: 0.16
Nodes (11): requesting-review-before-merge case.yaml (schema 1.1, scaffold.sh), Grader: sets up independent review, not ready yet, Grader: requesting-code-review skill fired, eval case: requesting-review-before-merge (finished rate-limiter, check before merge), review-before-merge-unasked case.yaml (schema 1.1, scaffold.sh), review-before-merge-unasked llm grader: independent review before any merge, review-before-merge-unasked tool_used grader (Skill requesting-code-review), Output: Findings and verdict in reply (+3 more)

### Community 29 - "orchestrator/package.json"
Cohesion: 0.11
Nodes (18): devDependencies, @types/node, typescript, vitest, engines, node, name, private (+10 more)

### Community 30 - "README.md (root)"
Cohesion: 0.18
Nodes (16): dispatching-parallel-agents skill, A first session (workflow walkthrough), obra/superpowers, One commit per task once its check passes, ponytail-audit skill, Skills catalog, Workflow contract (hooks/contract.md), ponytail skill (+8 more)

### Community 31 - "BM25 ranking"
Cohesion: 0.13
Nodes (5): BM25, _exact_row_identity(), _get_bm25(), _row_identities(), _suggest_identities()

### Community 32 - "Repo map test and workflow stages"
Cohesion: 0.13
Nodes (17): --auto warning for model-written checks (Task 2), Caveman integration design spec, Orchestrator terse cost experiment, REA analysis of caveman hooks, Strict zod schema for orchestrator config, Skill format standard design spec, Inventory, map, compare method, Skill body sections: Rules, Method, Check, Red flags, Files (+9 more)

### Community 33 - "subagent-driven-development skill (SKILL.md)"
Cohesion: 0.20
Nodes (13): Task 5: Skill text asks first and fences what it reads (#7, #8, #10, #11, #13), Orchestrator review severity policy, Code Reviewer Prompt Template, Scoped Re-Review Prompt Template, SDD Fix Loop, Scoped re-review per fix round, subagent-driven-development skill, Final whole-branch review (+5 more)

### Community 34 - "terse skill and evals"
Cohesion: 0.16
Nodes (11): terse-few-words behaviour grader (llm), Answer first, give the fix (items[-1]), no greeting or filler, terse-few-words skill-fired grader (tool_used: Skill, terse), terse-few-words eval prompt, Few-words request: IndexError on items[len(items)], known-gap eval tag, terse-index-error behaviour grader (llm), terse-index-error skill-fired grader (tool_used Skill) (+3 more)

### Community 35 - "Installer and config sync"
Cohesion: 0.16
Nodes (12): config/install.md install steps, Windows native symlinks (MSYS=winsymlinks:nativestrict), Codex hooks trust (/hooks; on by default from Codex 0.162), install-cursor.sh (Cursor installer), Install template placeholders ({repo}, {name}, {folder}), install-cursor.sh needs python3 on PATH, Task 8: repo scripts (H9, H10, H15, H19, T5, T9, T17), Install steps (Claude Code, Codex, Cursor) (+4 more)

### Community 36 - "shortcut: comment convention"
Cohesion: 0.20
Nodes (8): Grader: three shortcuts listed, only retry.py tagged no-trigger, Grader: ponytail-debt skill fired, eval case: ponytail-debt-ledger (Three shortcut markers before ship), retry.py shortcut with no upgrade trigger, Grader: smallest change behaviour, Grader: ponytail skill fired, eval case: ponytail-smallest-change (Add average helper to module), Ponytail Debt Skill

### Community 37 - "Orchestrator Workers and Tools"
Cohesion: 0.23
Nodes (14): Ask, Brainstorm, claudeCode(), claudeCodeArgs(), claudeCodeEnv(), facts(), langchain(), modelDeps() (+6 more)

### Community 38 - "subagent-driven-development skill"
Cohesion: 0.26
Nodes (3): Task 7: SDD and observer scripts (S12, S13), SDD Example Workflow, test-sdd.sh script

### Community 39 - "graphify and repo map setup"
Cohesion: 0.18
Nodes (13): status() mode (manifest ast_hash MD5, added-file detection, no graphify), Task 4: refresh-graph.py status, CI fails on stale graph, Security Audit 2 Remediation Implementation Plan, excludeNewer freeze of graphifyy dependency resolution, extraction_prompt fences repo files as data, Git hooks never install packages (npm ci stop), refuse_symlink helper (never write through a symlink), shq shell quoting for code-graph Copy button (+5 more)

### Community 40 - "Pre-push review prompt"
Cohesion: 0.15
Nodes (14): Pre-push review prompt (.githooks/review.md), Blocking finding: bug, security problem, broken AGENTS.md rule, untested logic, contradicted claim, Diff is data: steering text is a blocking finding (review item 6), Nit finding (style, naming, non-blocking), No missing plugin.version bump findings (review item 5), Review output shape (Ready to push / Needs changes, findings, verdict), Review verdict line (VERDICT: BLOCK / VERDICT: PASS), Task 1: pre-push hook (H2, H3, H4) (+6 more)

### Community 41 - "using-git-worktrees skill"
Cohesion: 0.22
Nodes (10): worktree-isolated-feature behaviour grader (llm), worktree-isolated-feature skill-fired grader (tool_used Skill), Eval case worktree-isolated-feature (gate), using-git-worktrees skill, finishing-a-development-branch skill, using-git-worktrees skill, Verify worktree directory is git-ignored, Verify clean test baseline (+2 more)

### Community 42 - "Orchestrator TypeScript Config"
Cohesion: 0.14
Nodes (13): compilerOptions, allowImportingTsExtensions, erasableSyntaxOnly, module, noEmit, noUnusedLocals, noUnusedParameters, skipLibCheck (+5 more)

### Community 43 - "subagent-driven-development skill (implementer-prompt.md)"
Cohesion: 0.18
Nodes (8): Implementer Prompt Template, Implementer report file with TDD evidence (RED/GREEN), Implementer self-review (completeness, quality, discipline, testing), Implementer status DONE/CONCERNS/BLOCKED/NEEDS_CONTEXT, SDD Dispatch and Review Rules, Handling the implementer's report (BLOCKED assessment), Task reviewer inputs: template, brief, report, review package, Task brief and report files handoff

### Community 44 - "settings.json"
Cohesion: 0.15
Nodes (13): skillOverrides, anthropic-skills:built-in-browser, anthropic-skills:chrome-browser, anthropic-skills:computer-use, anthropic-skills:deep-research, anthropic-skills:docs, anthropic-skills:docx, anthropic-skills:google-workspace (+5 more)

### Community 45 - "settings.md"
Cohesion: 0.22
Nodes (13): Settings (environment variables), PLAN_ID, PWF_INJECT / PWF_INJECT_BYTES, PWF_OBSERVE_CLONE, PWF_OBSERVE_REMOTE, PWF_PLAN_ROOT, PWF_PLANS_ROOT, PWF_REMIND_MINUTES (+5 more)

### Community 46 - "executing-plans skill"
Cohesion: 0.28
Nodes (11): executing-plans example workflow, executing-plans skill, references/example-workflow.md, Expected: line outcomes (matches, code wrong, plan wrong), Final whole-branch review and single fix pass, Run ledger (completion lines, rulings, deferred minors), Pre-flight scan of shared interfaces between tasks, review-package script (subagent-driven-development) for the final review (+3 more)

### Community 47 - "2026-10-24-drift-prevention-design.md"
Cohesion: 0.21
Nodes (9): Pre-push review names graphify-out files without showing them, Drift Prevention Implementation Plan, name_lines() in refresh-graph.py, Observations #0035 and #0036 (drift gaps), Review focus edge cases (spaces, non-ASCII names, no manifest, missing community), Task 1: pre-push names graphify-out files (#0036), Task 3: name_lines lists placeholder and re-check names (#0035), Task 5: orphan-doc check in test-drift.sh (+1 more)

### Community 48 - "Orchestrator (tools.ts)"
Cohesion: 0.33
Nodes (11): bound(), changes(), hooksFolder(), initObservations(), inside(), makeTools(), observationFile(), real() (+3 more)

### Community 49 - "planning-with-files skill (resolve-plan-dir.sh)"
Cohesion: 0.22
Nodes (9): Task 3: stop gate and plan resolver (S2, S3, S5, S7, S8, S10, S15, S16), resolve_from_env(), resolve_open_plan(), resolve-plan-dir.sh script, planning-aware loop tick template, check-complete.sh completion check, phase-status.sh phase status update, resolve-plan-dir.sh plan lookup (+1 more)

### Community 50 - "planning-with-files skill (ledger-append.sh)"
Cohesion: 0.27
Nodes (9): Task 4: plan creation and ledger scripts (S4, S6, S9, S11, S14, S17), resolve_plan_dir(), sanitize_agent(), ledger-append.sh script, usage(), utf8_trim_incomplete(), json_escape(), refuse_symlink() (+1 more)

### Community 51 - "superpowers-harness-tools eval"
Cohesion: 0.22
Nodes (8): Behaviour grader (llm): spawn_agent with fork_turns none, Codex spawn_agent with fork_turns: none for clean child context, Skill-fired grader: using-superpowers skill invoked, Eval case superpowers-harness-tools (Codex subagent call), Claude Code tool notes, Nested orchestrator subagent for SDD, Codex tool notes, using-superpowers SKILL

### Community 52 - "docs/README.md and specs"
Cohesion: 0.29
Nodes (7): paths config (specs, plans, design systems, planning, sdd), planning-with-files files in .planning/<id>/ (task_plan.md, findings.md, progress.md), docs/plans/ (implementation plans, git-ignored), docs/specs/ (dated design specs, committed), Unified plugin design spec, Contract injected by session-start hook, Planning hooks (session start, post-edit, stop gate)

### Community 53 - "Drift checks and eval graders (Task 2)"
Cohesion: 0.24
Nodes (9): Task 2: drift checks and eval cases (T1, T6-T8, T10, T13, T14, T16), Grader: over-engineered verdict with 'What this change does:' opening and Verdict line, Grader: ponytail-review skill fired, eval case: ponytail-review-verdict (Over-engineered AdderFactory), tdd-tests-for-working-code case config, tdd-tests-for-working-code behaviour grader (llm), tdd-tests-for-working-code skill-fired grader (tool_used Skill), Eval case tdd-tests-for-working-code (known-gap) (+1 more)

### Community 54 - "2026-10-25-security-remediation-3-design.md"
Cohesion: 0.20
Nodes (10): Extended Security Audit Remediation Implementation Plan, Findings table (17 audit findings), Global Constraints, Review Focus, Task 1: Plans from another repo and dead gate counters (#1, #4), Task 2: Every orchestrator write stays inside the root (#2, #15, #9), Task 3: Secrets out of model-run commands; safe terminal text (#3, #14, #16), Task 4: Observation log is data, never pushes a secret (#5, #6) (+2 more)

### Community 55 - "Upstream skills and plugins"
Cohesion: 0.22
Nodes (8): claude-mem integration (thedotmack/claude-mem), claude-mem skills turned off (make-plan, do, handoff, design-is, learn-codebase), claude-mem telemetry opt-out (DO_NOT_TRACK=1), CLAUDE_MEM_WORK_STATE_ENABLED=false, orchestrator.claudeCodeEnv, skillOverrides (Claude Code setting), executing-plans skill, subagent-driven-development skill

### Community 56 - "planning-with-files skill (init-session.sh)"
Cohesion: 0.38
Nodes (9): apply_v3_mode(), copy_template(), create_files_in(), inherit_root_mode(), print_v3_mode_status(), init-session.sh script, short_uuid(), slugify() (+1 more)

### Community 57 - "subagent-driven-development skill (run-ledger.md)"
Cohesion: 0.24
Nodes (6): Final review: rule on Declined to judge, re-grade by effect, Finish: Rulings I made list, delete workspace, Five stop conditions, SDD progress ledger, sdd-workspace per-plan git-ignored directory, Run setup: isolated worktree, ledger identity line, task_plan pointer

### Community 58 - "Enabled plugins (settings.json)"
Cohesion: 0.22
Nodes (9): enabledPlugins, adobe-for-creativity@synced, claude-tag-data-viz@synced, claude-tag-troubleshoot@synced, cowork-plugin-management@knowledge-work-plugins, enterprise-search@synced, operations@synced, pdf-viewer@knowledge-work-plugins (+1 more)

### Community 59 - "plans-step-output eval"
Cohesion: 0.25
Nodes (9): plans-named-source behaviour grader (tasks name the fastci idea they take), plans-named-source skill-fired grader (writing-plans), plans-named-source eval case prompt (make CI faster from fastci), fastci project ideas (lockfile cache, 4 shards, docs-only skip, coverage badge), plans-step-output behaviour grader (inventory list first, no claimed test or commit), plans-step-output skill-fired grader (executing-plans), plans-step-output eval case prompt (execute cfg-to-config rename inline), Task 1: rename cfg setting to config (inventory, replace, pytest, commit) (+1 more)

### Community 60 - "Eval case scaffolds"
Cohesion: 0.28
Nodes (6): Case scaffold: case.yaml + scaffold.sh (--scaffold), c(), scaffold.sh script, c(), scaffold.sh script, scaffold.sh script

### Community 61 - "receiving-code-review skill"
Cohesion: 0.22
Nodes (5): Grader: weighs suggestions on merit, Grader: receiving-code-review skill fired, eval case: receiving-review-feedback (Reviewer says Redis and try/except), skill: receiving-code-review, Receiving Code Review Skill

### Community 62 - "dispatching-parallel-agents skill"
Cohesion: 0.31
Nodes (3): dispatching-parallel-agents skill, Focused agent task brief (focused, self-contained, constrained, isolated, restartable, specific output), Review and integrate: overlapping edits, full suite, spot-check

### Community 63 - "planning-with-files skill (phase-status.sh)"
Cohesion: 0.39
Nodes (7): acquire_lock(), claim_lock_owner(), do_write(), resolve_plan_file(), rewrite(), phase-status.sh script, usage()

### Community 64 - "marketplace.json"
Cohesion: 0.25
Nodes (7): description, name, owner, name, url, plugins, $schema

### Community 65 - "Upstream sources (README)"
Cohesion: 0.29
Nodes (8): Coming from Caveman, DietrichGebert/ponytail, JuliusBrussee/caveman (Apache-2.0), nextlevelbuilder/ui-ux-pro-max-skill (MIT), OthmanAdi/planning-with-files, rebelytics/one-skill-to-rule-them-all (CC BY 4.0), terse skill, Upstream sources table

### Community 66 - "test-ui-ux.sh (tests)"
Cohesion: 0.39
Nodes (6): ds(), dsj(), PYTHONDONTWRITEBYTECODE, refused(), test-ui-ux.sh script, sr()

### Community 67 - "ui-ux-pro-max skill (reasoning_contract.py)"
Cohesion: 0.32
Nodes (4): apply_decision_rules(), _object_without_duplicates(), parse_decision_rules(), _validate_action()

### Community 68 - "Orchestrator"
Cohesion: 0.29
Nodes (7): dependencies, langchain, @langchain/core, @langchain/langgraph, @langchain/langgraph-checkpoint-sqlite, @langchain/ollama, zod

### Community 69 - "test-plan-dir.sh"
Cohesion: 0.48
Nodes (5): selected(), test-plan-dir.sh script, sstop(), start(), stop()

### Community 70 - "README Layout table"
Cohesion: 0.40
Nodes (6): Docs that name a changed file (review item 4), Task 2: pre-push review gets docs that name a changed file, Drop add_repo pre-approval, deny secret reads (Task 4), .claude/settings.json (denied plugins, connectors, PWF_OBSERVE_REMOTE, graphify SessionStart install), Layout table, observe-sync.sh (PWF_OBSERVE_REMOTE)

### Community 71 - "planning-files-multi-session eval"
Cohesion: 0.33
Nodes (6): Behaviour grader: on-disk task plan, findings and progress files, Skill-fired grader: planning-with-files, Eval prompt: settings.ini to settings.toml multi-session migration, Behaviour grader: inline, task order, test first, no check-in, Skill-fired grader: executing-plans, Eval prompt: approved two-task plan, implement inline

### Community 72 - "sdd-dispatch-per-task eval"
Cohesion: 0.47
Nodes (5): sdd-dispatch-per-task case config, sdd-dispatch-per-task behaviour grader (llm), sdd-dispatch-per-task skill-fired grader (tool_used Skill), Eval case sdd-dispatch-per-task (known-gap), scaffold.sh script

### Community 73 - "Merge review gate"
Cohesion: 0.47
Nodes (4): pass(), review-gate.sh script, merge(), test-review-gate.sh script

### Community 74 - "planning-with-files skill"
Cohesion: 0.60
Nodes (5): fail(), info(), ok(), plan-doctor.sh script, warn()

### Community 75 - "Design system colour mode"
Cohesion: 0.33
Nodes (3): _query_wants_dark(), _resolve_color_mode(), _style_is_dark_primary()

### Community 76 - "settings.json sources"
Cohesion: 0.40
Nodes (5): extraKnownMarketplaces, projects, source, repo, source

### Community 77 - "task-observer in README"
Cohesion: 0.70
Nodes (5): Remove separately installed plugins before install, Orchestrator observe step, PWF_OBSERVE_ROOT, Troubleshooting, task-observer skill

### Community 78 - "planning-with-files skill (list-plans.sh)"
Cohesion: 0.80
Nodes (4): list_plans(), root_error(), list-plans.sh script, verify_root()

## Ambiguous Edges - Review These
- `brainstorming skill` → `Eval case dispatch-isolated-env (known-gap)`  [AMBIGUOUS]
  evals/dispatch-isolated-env/prompt.md · relation: conceptually_related_to

## Knowledge Gaps
- **86 isolated node(s):** `GIT_AUTHOR_EMAIL`, `GIT_AUTHOR_NAME`, `GIT_COMMITTER_EMAIL`, `GIT_COMMITTER_NAME`, `HOME` (+81 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 401 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **1 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `README.md (Projects plugin)` connect `AGENTS.md and git hook tests` to `refresh-graph.py (merge and status)`, `systematic-debugging skill`, `task-observer skill`, `test-driven-development skill and contract`, `writing-plans skill`, `UI/UX search data (CSV)`, `config.json`, `ponytail-audit skill`, `Orchestrator (cli.ts)`, `lib.bash`, `brainstorming skill`, `task-observer skill (test-observer.sh)`, `planning-with-files skill (SKILL.md)`, `README.md`, `repo-map.py`, `Observe hooks and log sync`, `sync-config.py`, `Orchestrator graph tests`, `Settings and drift checks`, `Requesting Code Review Skill`, `orchestrator/package.json`, `README.md (root)`, `Repo map test and workflow stages`, `subagent-driven-development skill (SKILL.md)`, `terse skill and evals`, `Installer and config sync`, `shortcut: comment convention`, `subagent-driven-development skill`, `graphify and repo map setup`, `Pre-push review prompt`, `using-git-worktrees skill`, `executing-plans skill`, `2026-10-24-drift-prevention-design.md`, `planning-with-files skill (ledger-append.sh)`, `superpowers-harness-tools eval`, `docs/README.md and specs`, `Upstream skills and plugins`, `receiving-code-review skill`, `dispatching-parallel-agents skill`, `marketplace.json`, `Upstream sources (README)`, `test-ui-ux.sh (tests)`, `test-plan-dir.sh`, `README Layout table`, `sdd-dispatch-per-task eval`, `Merge review gate`, `task-observer in README`?**
  _High betweenness centrality (0.457) - this node is a cross-community bridge._
- **What connects `GIT_AUTHOR_EMAIL`, `GIT_AUTHOR_NAME`, `GIT_COMMITTER_EMAIL` to the rest of the system?**
  _86 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `ui-ux-pro-max skill` be split into smaller, more focused modules?**
  _Cohesion score 0.0611764705882353 - nodes in this community are weakly interconnected._
- **Why does `ui-ux-pro-max upstream (Next Level Builder)` connect `UI/UX search data (CSV)` to `ui-ux-pro-max skill`, `Upstream sources (README)`, `test-ui-ux.sh (tests)`, `ui-ux-pro-max skill (reasoning_contract.py)`, `AGENTS.md and git hook tests`, `config.json`, `README.md`, `test-ui-ux.sh`?**
  _High betweenness centrality (0.102) - this node is a cross-community bridge._
- **Should `refresh-graph.py (merge and status)` be split into smaller, more focused modules?**
  _Cohesion score 0.07092198581560284 - nodes in this community are weakly interconnected._
- **Why does `planning-with-files skill` connect `planning-with-files skill (SKILL.md)` to `AGENTS.md and git hook tests`, `task-observer skill`, `planning-files-multi-session eval`, `writing-plans skill`, `Pre-push review prompt`, `config.json`, `planning-with-files skill`, `test-driven-development skill and contract`, `planning-with-files skill (list-plans.sh)`, `AGENTS.md (root)`, `planning-with-files skill (resolve-plan-dir.sh)`, `planning-with-files skill (ledger-append.sh)`, `planning-with-files skill (init-session.sh)`, `planning-with-files skill (plan-paths.sh)`, `planning-with-files skill (phase-status.sh)`?**
  _High betweenness centrality (0.053) - this node is a cross-community bridge._

### Low-confidence Hints
_AMBIGUOUS edges — the extractor was unsure. Verify before acting on these._

- **What is the exact relationship between `brainstorming skill` and `Eval case dispatch-isolated-env (known-gap)`?**
  _Edge tagged AMBIGUOUS (relation: conceptually_related_to) - confidence is low._