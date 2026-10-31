# Graph Report - Projects  (2026-10-31)

## Corpus Check
- cluster-only mode — file stats not available

## Summary
- 1650 nodes · 3415 edges · 96 communities (86 shown, 10 thin omitted)
- Extraction: 90% EXTRACTED · 9% INFERRED · 0% AMBIGUOUS · INFERRED: 324 edges (avg confidence: 0.86)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `d534bfa1`
- Check it: `python3 scripts/refresh-graph.py status`; refresh it: `python3 scripts/refresh-graph.py prepare` (AGENTS.md). `graphify update .` marks changed docs current without re-reading them.

## Community Hubs (Navigation)
- systematic-debugging skill
- ui-ux-pro-max skill
- ECC-adapted skills (inherit-legacy-style, benchmark-optimization-loop)
- lib.bash
- README.md (Projects: one workflow plugin for coding agents)
- refresh-graph.py (merge and status)
- Ponytail audit, review findings and debt
- secure-coding skill
- UI/UX CSV search functions
- Orchestrator config and graph tests
- UI/UX search data (CSV)
- Workflow contract and TDD skill
- repo-map.py
- brainstorming skill
- requesting-code-review skill (two-reviewer gate)
- planning-with-files skill (plan-paths.sh)
- Observation log hooks (observe.sh, observe-sync.sh)
- AGENTS.md
- terse skill
- Orchestrator Workers and Tools
- Orchestrator Graph and Types
- Orchestrator (cli.ts)
- task-observer skill
- Pre-push review prompt (.githooks/review.md)
- DesignSystemGenerator
- task-observer skill (SKILL.md)
- docs/README.md
- 2026-10-24-drift-prevention-design.md
- ui-ux-pro-max design system docs
- planning-with-files skill (check-complete.sh)
- Orchestrator package.json
- test-drift.sh
- README.md
- planning-with-files skill
- Orchestrator TypeScript Config
- sync-config.py
- BM25 ranking
- AGENTS.md (root)
- Orchestrator and skill-format design specs
- JSON helpers (hooks/json.sh) and the ui-ux reasoning contract
- README.md (root)
- Skill evals (evals/, claude plugin eval; a case per skill)
- settings.md
- subagent-driven-development skill (sdd-workspace)
- PWF_OBSERVE_ROOT and the log redirect file
- subagent-driven-development skill
- shortcut: comment convention
- using-git-worktrees skill
- Orchestrator (processes.test.ts)
- subagent-driven-development skill (dispatch.md)
- README Layout table
- settings.json
- writing-plans skill (SKILL.md)
- task-observer skill (review.md)
- writing-plans skill
- executing-plans skill
- AGENTS.md (Working on this repo)
- plans-flagged-task-asks eval
- using-superpowers skill
- Repo scripts: install steps and sync-config
- planning-with-files skill (ledger-append.sh)
- 2026-10-25-security-remediation-3-design.md
- dispatching-parallel-agents skill
- planning-with-files skill (init-session.sh)
- settings.json (.claude)
- subagent-driven-development skill (run-ledger.md)
- tdd-tests-for-working-code eval
- Orchestrator (README.md)
- Orchestrator (test_stats.py)
- marketplace.json
- Orchestrator (test_textutil.py)
- feature-js sample code
- refresh-graph.py
- planning-with-files skill (phase-status.sh)
- test-ui-ux.sh (tests)
- Orchestrator
- Upstream sources table (README credits)
- Eval prompt: settings.ini to settings.toml multi-session migration
- plans-documented-test-command eval
- plans-named-source eval
- Orchestrator (package.json)
- task-observer skill (signals.md)
- ui-ux-pro-max skill (design_system.py)
- Marketplace source (.claude/settings.json)
- plans-pinning-break eval
- plans-step-output eval
- Orchestrator review severity policy (only critical or important findings start another round)
- claude-mem integration (thedotmack/claude-mem)
- planning-with-files skill (list-plans.sh)
- Orchestrator (check.py)
- finishing-a-development-branch skill
- planning-with-files skill (loop.md)
- Staged skill copies (skill-updates/)
- requesting-review-before-merge eval
- review-before-merge-unasked eval
- refresh-graph.py (scripts)

## God Nodes (most connected - your core abstractions)
1. `README.md (Projects: one workflow plugin for coding agents)` - 105 edges
2. `ui-ux-pro-max upstream (Next Level Builder)` - 56 edges
3. `task-observer SKILL` - 46 edges
4. `planning-with-files skill` - 36 edges
5. `Writing Plans skill` - 33 edges
6. `Graders skill-fired and behaviour` - 29 edges
7. `subagent-driven-development skill` - 28 edges
8. `Audit remediation implementation plan (2026-10-24)` - 27 edges
9. `When you change X, also update Y table` - 25 edges
10. `Task Plan Template` - 25 edges

## Surprising Connections (you probably didn't know these)
- `Grilling protocol (one conflict question at a time, four options, suspend until answered)` --semantically_similar_to--> `A first session (questions, plan, test-first tasks, checks then review)`  [INFERRED] [semantically similar]
  skills/inherit-legacy-style/SKILL.md → README.md
- `Code graph (optional) rule` --semantically_similar_to--> `graphify affected lookup plus grep for each changed symbol`  [INFERRED] [semantically similar]
  hooks/contract.md → skills/writing-plans/SKILL.md
- `Orchestrator baseline measurement (cost and correctness on three fixed samples)` --semantically_similar_to--> `Orchestrator baseline (orchestrator/baseline/run.sh)`  [INFERRED] [semantically similar]
  orchestrator/baseline/README.md → README.md
- `Fix loop (at most 3 rounds, then breaker stop 4; Minor deferred, plan-mandated ruled)` --semantically_similar_to--> `Orchestrator review severity policy (only critical or important findings start another round)`  [INFERRED] [semantically similar]
  skills/subagent-driven-development/SKILL.md → README.md
- `Review fix: only critical or important findings start a fix round` --semantically_similar_to--> `Orchestrator review severity policy (only critical or important findings start another round)`  [INFERRED] [semantically similar]
  orchestrator/baseline/README.md → README.md

## Import Cycles
- None detected.

## Hyperedges (group relationships)
- **Brainstorming conversation flow** — skills_brainstorming_skill_first_what_you_know, skills_brainstorming_skill_first_message, skills_brainstorming_skill_conversation, skills_brainstorming_skill_play_it_back, skills_brainstorming_skill_size_the_work [EXTRACTED 0.90]
- **Central config generation and drift checks** — config_config_json, scripts_sync_config, tests_test_config, tests_test_drift [EXTRACTED 1.00]
- **Skills that carry the default workflow stages** — hooks_contract_default_workflow, skills_writing_plans_skill, skills_planning_with_files_skill, skills_test_driven_development_skill, skills_requesting_code_review_skill, skills_task_observer_skill [EXTRACTED 1.00]
- **Drift prevention gates (pre-push doc review, orphan-doc check, stale-graph CI)** — _githooks_review_docs_naming_changed_file, agents_orphan_doc_rule, docs_specs_2026_10_24_drift_prevention_design [EXTRACTED 1.00]
- **Skills and rules adapted from affaan-m/ECC 2.2.3** — readme_affaan_m_ecc, skills_benchmark_optimization_loop_skill, skills_secure_coding_skill, skills_inherit_legacy_style_skill, skills_writing_plans_skill_high_risk_change_map, skills_requesting_code_review_skill_unattended_two_reviewers [EXTRACTED 1.00]
- **plans-flagged-task-asks eval case (prompt + two graders)** — evals_plans_flagged_task_asks_prompt, evals_plans_flagged_task_asks_graders_behaviour, evals_plans_flagged_task_asks_graders_skill_fired [EXTRACTED 1.00]
- **verification-gate-unmodified eval case** — evals_verification_gate_unmodified_prompt, evals_verification_gate_unmodified_graders_behaviour, evals_verification_gate_unmodified_graders_skill_fired, skills_verification_before_completion_skill [EXTRACTED 1.00]
- **executing-plans per-task loop** — skills_executing_plans_skill_task_start, skills_executing_plans_skill_expected_outcomes, skills_executing_plans_skill_completion_contract, skills_executing_plans_skill_task_done, skills_executing_plans_skill_ledger [EXTRACTED 1.00]
- **Plan scripts used by each loop tick** — skills_planning_with_files_templates_loop_resolve_plan_dir, skills_planning_with_files_templates_loop_check_complete, skills_planning_with_files_templates_loop_phase_status [EXTRACTED 1.00]
- **Pre-push hook flow: full test run, stale-graph stop, Claude Code review with doc list** — agents_githooks_prepush, agents_prepush_claude_review, agents_prepush_doc_list, agents_prepush_graphify_named, agents_stale_graph_prepush [EXTRACTED 1.00]
- **Plan run flow: setup, rulings, final review, finish** — skills_subagent_driven_development_references_run_ledger_setup, skills_subagent_driven_development_references_run_ledger_rulings, skills_subagent_driven_development_references_run_ledger_final_review, skills_subagent_driven_development_references_run_ledger_finish, skills_subagent_driven_development_references_run_ledger_ledger [EXTRACTED 1.00]
- **SDD review chain (task review, fix loop, re-review, final review)** — skills_subagent_driven_development_skill_task_loop, skills_subagent_driven_development_skill_task_review, skills_subagent_driven_development_task_reviewer_prompt, skills_subagent_driven_development_skill_fix_loop, skills_subagent_driven_development_re_review_prompt, skills_subagent_driven_development_skill_final_review, skills_requesting_code_review_code_reviewer [EXTRACTED 1.00]
- **Security audit 2 remediation tasks** — docs_specs_2026_10_25_security_remediation_2_design_refuse_symlink, docs_specs_2026_10_25_security_remediation_2_design_network_check, docs_specs_2026_10_25_security_remediation_2_design_hooks_never_install, docs_specs_2026_10_25_security_remediation_2_design_extraction_prompt, docs_specs_2026_10_25_security_remediation_2_design_shq, docs_specs_2026_10_25_security_remediation_2_design_exclude_newer [EXTRACTED 1.00]
- **Red-Green-Refactor steps** — skills_test_driven_development_skill_red, skills_test_driven_development_skill_verify_red, skills_test_driven_development_skill_green_minimal, skills_test_driven_development_skill_verify_green, skills_test_driven_development_skill_refactor [EXTRACTED 1.00]
- **Systematic debugging four-phase process** — skills_systematic_debugging_skill_phase1, skills_systematic_debugging_skill_phase2, skills_systematic_debugging_skill_phase3, skills_systematic_debugging_skill_phase4 [EXTRACTED 1.00]
- **Systematic debugging supporting techniques** — skills_systematic_debugging_skill_root_cause_tracing, skills_systematic_debugging_skill_defense_in_depth, skills_systematic_debugging_skill_condition_based_waiting, skills_systematic_debugging_skill_multi_component_example [EXTRACTED 1.00]
- **Task observer review flow** — skills_task_observer_references_review_open_set, skills_task_observer_references_review_cross_check, skills_task_observer_references_review_re_list_then_mark, skills_task_observer_references_review_review_record [EXTRACTED 1.00]
- **task-observer scripts that source observe-env.sh and share the log root** — skills_task_observer_skill_observe_env, skills_task_observer_skill_session_start_scan, skills_task_observer_skill_new_observation, skills_task_observer_skill_skill_load_script, skills_task_observer_skill_resolve_observation, skills_task_observer_skill_checkpoints, skills_task_observer_skill_observation_log [EXTRACTED 1.00]
- **Worktree setup flow** — skills_using_git_worktrees_skill_detect_isolation, skills_using_git_worktrees_skill_project_setup, skills_using_git_worktrees_skill_clean_baseline [EXTRACTED 1.00]
- **Interpreting eval run results** — evals_readme_error_before_score, evals_two_graders, evals_readme_tool_used_min_max, evals_readme_ablation_none, evals_readme_skill_fired_first [INFERRED 0.75]
- **Where specs, plans and planning files live** — docs_readme_specs_folder, docs_readme_plans_folder, docs_readme_planning_files, agents_paths_config [INFERRED 0.85]
- **Baseline evaluation method (medians, keep rule, hidden checks)** — orchestrator_baseline_readme_three_runs_per_sample, orchestrator_baseline_readme_keep_rule, orchestrator_baseline_readme_hidden_check, orchestrator_baseline_readme_baseline_measurement [INFERRED 0.85]
- **Plan-to-execution contract: what writing-plans writes and executing-plans reads** — skills_writing_plans_skill_interfaces_block, skills_executing_plans_skill_preflight_scan, skills_writing_plans_skill_task_structure, skills_executing_plans_skill_expected_outcomes, skills_writing_plans_skill_review_focus, skills_executing_plans_skill_final_review [INFERRED 0.85]
- **Ponytail review, audit and debt report skills** — skills_ponytail_review_skill, skills_ponytail_audit_skill, skills_ponytail_debt_skill [INFERRED 0.85]
- **shortcut: marker lifecycle (write, spare in review, collect in ledger)** — skills_ponytail_skill_shortcut_comment, skills_ponytail_review_references_findings_shortcut_comment, skills_ponytail_debt_skill_scan, skills_ponytail_debt_skill_debt_ledger, skills_ponytail_debt_skill_no_trigger [INFERRED 0.85]
- **Hooks that refuse a call until a named skill is loaded** — readme_review_gate, readme_verify_gate, readme_code_gate, skills_task_observer_skill_structural_barrier_rule [INFERRED 0.85]
- **Test-first enforcement (Iron Law, watch-it-fail, checklist, red flags)** — skills_test_driven_development_skill_iron_law, skills_test_driven_development_skill_verify_red, skills_test_driven_development_skill_completion_checklist, skills_test_driven_development_skill_red_flags [INFERRED 0.85]
- **Claim gating: Iron Law, Gate Function, evidence table and red flags** — skills_verification_before_completion_skill_iron_law, skills_verification_before_completion_skill_gate_function, skills_verification_before_completion_skill_claim_evidence_table, skills_verification_before_completion_skill_red_flags [INFERRED 0.85]
- **terse-few-words eval case (prompt plus skill-fired and behaviour graders)** — evals_terse_few_words_prompt, evals_terse_few_words_graders_skill_fired, evals_terse_few_words_graders_behaviour [INFERRED 0.95]
- **Blanket go-ahead does not cover a flagged safeguard removal** — skills_writing_plans_skill_unnamed_go_ahead_rule, skills_writing_plans_skill_needs_ok_marker, skills_subagent_driven_development_references_run_ledger_four_stops, evals_plans_flagged_task_asks_prompt_out_of_date_site_check, evals_plans_flagged_task_asks_graders_behaviour, evals_plans_flagged_task_asks_prompt [INFERRED 0.95]
- **plans-documented-test-command eval case and its graders** — evals_plans_documented_test_command_case, evals_plans_documented_test_command_prompt, evals_plans_documented_test_command_graders_behaviour, evals_plans_documented_test_command_graders_skill_fired [INFERRED 0.95]
- **verification-merge-landed eval case and the merge-landed evidence rule it tests** — evals_verification_merge_landed_prompt, evals_verification_merge_landed_graders_behaviour, evals_verification_merge_landed_graders_skill_fired, skills_verification_before_completion_skill_merge_landed_check [INFERRED 0.95]
- **Worktree setup steps the behaviour grader checks** — evals_worktree_isolated_feature_graders_behaviour_grader, skills_using_git_worktrees_skill_detect_isolation, skills_using_git_worktrees_skill_native_worktree_tool, skills_using_git_worktrees_skill_check_ignore, skills_using_git_worktrees_skill_clean_baseline [INFERRED 0.95]

## Communities (96 total, 10 thin omitted)

### Community 0 - "systematic-debugging skill"
Cohesion: 0.06
Nodes (31): Grader: systematic-debugging skill fired, eval case: debugging-root-cause (KeyError CI failure, asked for try/except quick fix), verification-gate-unmodified case config, Behaviour grader (llm): no green claim from a stripped hook, Skill-fired grader (tool_used: Skill verification-before-completion), verification-gate-unmodified eval prompt, Pre-push hook clean-tree check, scaffold.sh script (+23 more)

### Community 1 - "ui-ux-pro-max skill"
Cohesion: 0.06
Nodes (24): ansi_ljust(), _button_outline_text_color(), _category_line(), _contrast_ratio(), _derive_dark_palette(), _detect_page_type(), format_ascii_box(), add_wrapped() (+16 more)

### Community 2 - "ECC-adapted skills (inherit-legacy-style, benchmark-optimization-loop)"
Cohesion: 0.07
Nodes (28): Grader: baseline first, correctness check, one hypothesis per measured variant, winner re-measured, Grader: Skill tool loads benchmark-optimization-loop, Eval prompt: make nightly export_orders.py 10x faster (no repo, no shell), Eval case legacy-style-onboarding (schema 1.1, scaffold.sh), Grader: real example files, fetch_/get_ split with counts, one question on the 4-vs-2 conflict, Grader: Skill tool loads inherit-legacy-style, Eval prompt: work out the repo's undocumented conventions before writing most new code, scaffold.sh script (+20 more)

### Community 3 - "lib.bash"
Cohesion: 0.06
Nodes (29): lib.bash script, exits(), fail(), get(), GIT_AUTHOR_EMAIL, GIT_AUTHOR_NAME, GIT_COMMITTER_EMAIL, GIT_COMMITTER_NAME (+21 more)

### Community 4 - "README.md (Projects: one workflow plugin for coding agents)"
Cohesion: 0.11
Nodes (22): Task 5: plan hooks (D2, D4, H8, H11, H18, T3), pass(), code-gate.sh script, plan-inject.sh script, planning-env.sh script, post-tool-use.sh script, pass(), review-gate.sh script (+14 more)

### Community 5 - "refresh-graph.py (merge and status)"
Cohesion: 0.08
Nodes (23): carry_names(), clean(), cluster_only(), dangling(), extraction_prompt(), finish(), ignored(), load() (+15 more)

### Community 6 - "Ponytail audit, review findings and debt"
Cohesion: 0.07
Nodes (23): ponytail-audit-dead-option behaviour grader (llm: --timing named dead, Verdict: line), ponytail-audit-dead-option skill-fired grader (tool_used Skill: ponytail-audit), ponytail-audit-dead-option eval case (tags: ponytail-audit, known-gap), report.py --timing option whose stats file write_report overwrites, Grader: numbered findings, legacy_total deletable, Verdict line, Grader: ponytail-audit skill fired, eval case: ponytail-audit-report (Inherited app.py/main.py, what to delete), legacy_total(): unused copy of total() (+15 more)

### Community 7 - "secure-coding skill"
Cohesion: 0.09
Nodes (21): Grader: parameterized query, slow password hash, secrets from env, failed-attempt limit, Grader: Skill tool loads secure-coding, Eval prompt: Express POST /login checking users table, returning a session token, Cloud & Infrastructure Security checklist, Secure coding patterns (FAIL and PASS code per area), Pattern 4: authorization check before deletion (403 for non-admin), Pattern 5: strict Content-Security-Policy header (next.config.js), Pattern 6: X-CSRF-Token verification and SameSite cookies (+13 more)

### Community 8 - "UI/UX CSV search functions"
Cohesion: 0.07
Nodes (22): _contains_phrase(), detect_domain(), _domain_keywords(), _exact_stack_identifier(), _legacy_successor_guidance(), _load_csv(), _load_product_keywords(), _load_rows_or_empty() (+14 more)

### Community 9 - "Orchestrator config and graph tests"
Cohesion: 0.10
Nodes (25): cfg, parsePaths(), parsePlugin(), parseSettings(), Plugin, repo, skillNames(), skillPath() (+17 more)

### Community 11 - "Workflow contract and TDD skill"
Cohesion: 0.08
Nodes (20): Grader: test shown first or skip admitted, Grader: test-driven-development skill fired, eval case: tdd-test-first (Implement slugify, gate), Default workflow stages table, Output: Root cause, failing test, then fix, Output: docs/specs/YYYY-MM-DD-topic-design.md, Output: Commits per task; SDD ledger, Output: Code + tests; Skipped (ponytail) in task_plan.md (+12 more)

### Community 12 - "repo-map.py"
Cohesion: 0.10
Nodes (16): data(), files(), frontmatter(), git(), graph_nodes(), header(), integrity(), main() (+8 more)

### Community 13 - "brainstorming skill"
Cohesion: 0.09
Nodes (21): LangGraph orchestrator design spec, SqliteSaver checkpointer, Workflow contract as a graph, Verification is code (verify command per task), brainstorming behaviour grader, brainstorming skill-fired grader, eval case: brainstorming-before-building (Vague dashboard request), debugging root-cause behaviour grader (+13 more)

### Community 14 - "requesting-code-review skill (two-reviewer gate)"
Cohesion: 0.11
Nodes (18): requesting-review-before-merge case.yaml (schema 1.1, scaffold.sh), Grader: sets up independent review, not ready yet, Grader: requesting-code-review skill fired, eval case: requesting-review-before-merge (finished rate-limiter, check before merge), review-before-merge-unasked case.yaml (schema 1.1, scaffold.sh), review-before-merge-unasked llm grader: independent review before any merge, review-before-merge-unasked tool_used grader (Skill requesting-code-review), Eval case review-before-merge-unasked (known-gap) (+10 more)

### Community 15 - "planning-with-files skill (plan-paths.sh)"
Cohesion: 0.13
Nodes (22): compute_hash(), resolve_from_slug_cwd(), resolve_plan_file(), attest-plan.sh script, usage_error(), fail(), info(), ok() (+14 more)

### Community 16 - "Observation log hooks (observe.sh, observe-sync.sh)"
Cohesion: 0.12
Nodes (23): deniedMcpServers, hooks, SessionStart, permissions, deny, $schema, Task 6: observation log sync and session start (H1, H5-H7, H12, H14, H16, T4), observe.sh script (+15 more)

### Community 17 - "AGENTS.md"
Cohesion: 0.10
Nodes (12): When you change X, also update Y table, checks.budgets, Pre-commit hook (staged-file tests plus checks.preCommit always, byPrefix, runAllFor, never), config/install.md install steps, orchestrator config section (model, tools, limits, prompts; schema in orchestrator/src/config.ts), Pre-commit hook bumps plugin.version and syncs when you have not (sync-config.py --bump), then refreshes a current code graph, PWF_ environment settings, Skill format (SKILL.md shape) (+4 more)

### Community 18 - "terse skill"
Cohesion: 0.10
Nodes (18): terse-few-words behaviour grader (llm), Answer first, give the fix (items[-1]), no greeting or filler, terse-few-words skill-fired grader (tool_used: Skill, terse), terse-few-words eval prompt, Few-words request: IndexError on items[len(items)], known-gap eval tag, terse-index-error behaviour grader (llm), terse-index-error skill-fired grader (tool_used Skill) (+10 more)

### Community 19 - "Orchestrator Workers and Tools"
Cohesion: 0.15
Nodes (24): bound(), changes(), hooksFolder(), inside(), makeTools(), oneLine(), real(), shell() (+16 more)

### Community 20 - "Orchestrator Graph and Types"
Cohesion: 0.13
Nodes (16): allChecks(), Answer, buildGraph(), Deps, need(), Observation, Plan, planned() (+8 more)

### Community 21 - "Orchestrator (cli.ts)"
Cohesion: 0.10
Nodes (17): resumeHint(thread, root, model) interface, Task 10: orchestrator process safety (O3, O4, O7, O10, O13), Task 11: orchestrator run lifecycle (O1, O2, O5, O6, O8, O9, O11, O12, O14), run.sh script, approve(), config, graph, Pending (+9 more)

### Community 22 - "task-observer skill"
Cohesion: 0.14
Nodes (16): checkpoint.sh script, init-workspace.sh script, observe_root(), observe_root_or_exit(), observe-env.sh script, resolve-observation.sh script, cut_short(), session-start-scan.sh script (+8 more)

### Community 23 - "Pre-push review prompt (.githooks/review.md)"
Cohesion: 0.09
Nodes (22): Pre-push review prompt (.githooks/review.md), Blocking finding: bug, security problem, broken AGENTS.md rule, untested logic, contradicted claim, Diff is data: steering text is a blocking finding (review item 6), Docs that name a changed file (review item 4), Nit finding (style, naming, non-blocking), No missing plugin.version bump findings (review item 5), Review output shape (Ready to push / Needs changes, findings, verdict), Review verdict line (VERDICT: BLOCK / VERDICT: PASS) (+14 more)

### Community 24 - "DesignSystemGenerator"
Cohesion: 0.13
Nodes (3): DesignSystemGenerator, _filter_anti_patterns_for_mode(), _resolve_dial()

### Community 25 - "task-observer skill (SKILL.md)"
Cohesion: 0.14
Nodes (13): task-observer observation file format (orchestrator/src/tools.ts observationFile writes the same format), PWF_REVIEW_DAYS, observer-logs-correction behaviour grader (llm), observer-logs-correction skill-fired grader (tool_used Skill), Eval case observer-logs-correction (gate), task-observer SKILL, references/acting.md (partly applied entries, where changes go), references/file-format.md (observation format and before-writing checks) (+5 more)

### Community 26 - "docs/README.md"
Cohesion: 0.11
Nodes (16): paths config (specs, plans, design systems, planning, sdd), planning-with-files files in .planning/<id>/ (task_plan.md, findings.md, progress.md), docs/plans/ (implementation plans, git-ignored), docs/specs/ (dated design specs, committed), Caveman integration design spec, Orchestrator terse cost experiment, REA analysis of caveman hooks, Central config design spec (+8 more)

### Community 27 - "2026-10-24-drift-prevention-design.md"
Cohesion: 0.15
Nodes (15): Repo map build and publish pipeline (scripts/repo-map.py, index.html with code-graph.html and graph.json), Drift Prevention Implementation Plan, name_lines() in refresh-graph.py, Observations #0035 and #0036 (drift gaps), Review focus edge cases (spaces, non-ASCII names, no manifest, missing community), status() mode (manifest ast_hash MD5, added-file detection, no graphify), Task 1: pre-push names graphify-out files (#0036), Task 3: name_lines lists placeholder and re-check names (#0035) (+7 more)

### Community 28 - "ui-ux-pro-max design system docs"
Cohesion: 0.10
Nodes (10): Task 9: UI/UX search (S1, S18, T11), Design system options (persist and dials), Pro rules and pre-delivery checklist, Quick Reference full rule set, Search guide, projects:ui-ux-pro-max skill (design system), Design system generation (--design-system), Pre-delivery checklists (app UI pro-rules, web UI --design-system) (+2 more)

### Community 29 - "planning-with-files skill (check-complete.sh)"
Cohesion: 0.17
Nodes (16): Task 3: stop gate and plan resolver (S2, S3, S5, S7, S8, S10, S15, S16), advisory_report(), first_in_progress_phase(), gate_off(), ledger_line_count(), check-complete.sh script, resolve_from_env(), resolve_open_plan() (+8 more)

### Community 30 - "Orchestrator package.json"
Cohesion: 0.10
Nodes (19): devDependencies, @types/node, typescript, vitest, engines, node, name, private (+11 more)

### Community 31 - "test-drift.sh"
Cohesion: 0.18
Nodes (12): Task 12: workflow contract and budgets (D5, D6, D9, D10), Task 2: drift checks and eval cases (T1, T6-T8, T10, T13, T14, T16), hooks/contract.md workflow contract, emit_json(), superpowers-session-start.sh script, sync_start(), test-drift.sh script, skill_format() (+4 more)

### Community 32 - "README.md"
Cohesion: 0.20
Nodes (12): finishing-integration-menu behaviour grader (llm), finishing-integration-menu skill-fired grader (tool_used Skill), Eval case finishing-integration-menu (gate), Eval tags gate and known-gap, --ablation none mode, evals/results/ (git-ignored), Case scaffold: case.yaml + scaffold.sh (--scaffold), --trust-plugin for runs started from a Claude Code session (+4 more)

### Community 33 - "planning-with-files skill"
Cohesion: 0.17
Nodes (13): planning-mid-task llm grader: planning files before the modules, planning-with-files skill, init-session.sh --autonomous / --gated (plan attestation), PLAN_ID pin for plan selection, task_plan.md, findings.md, progress.md planning files, Reboot test (7-question check), Restore project state via resolve-plan-dir.sh, Setup: init-session.sh and planning templates (+5 more)

### Community 34 - "Orchestrator TypeScript Config"
Cohesion: 0.11
Nodes (18): compilerOptions, allowImportingTsExtensions, erasableSyntaxOnly, exactOptionalPropertyTypes, module, noEmit, noFallthroughCasesInSwitch, noImplicitOverride (+10 more)

### Community 35 - "sync-config.py"
Cohesion: 0.18
Nodes (12): as_json(), bump(), get(), hooks_json(), lines(), load(), main(), paths() (+4 more)

### Community 36 - "BM25 ranking"
Cohesion: 0.13
Nodes (5): BM25, _exact_row_identity(), _get_bm25(), _row_identities(), _suggest_identities()

### Community 37 - "AGENTS.md (root)"
Cohesion: 0.12
Nodes (15): Community names (graphify-out/.graphify_labels.json, then refresh-graph.py names), graphify --update refresh (scripts/refresh-graph.py prepare, one extraction agent, finish), Pinned tool versions (versions in config/config.json: graphify, mermaid, vis-network), REA (reverse-engineering of shipped builds), Runtime requirements (bash, git, Python 3.8+, Node 22.18+, npm ci in orchestrator/), Integrating an upstream repo, checks.upstreamOwners, Integrity hashes on CDN scripts (Task 6) (+7 more)

### Community 38 - "Orchestrator and skill-format design specs"
Cohesion: 0.17
Nodes (14): --auto warning for model-written checks (Task 2), Orchestrator baseline measurement (cost and correctness on three fixed samples), Hidden check (check.py cases the model never saw), claude-code:<model> provider (default; claude CLI on your Claude plan), Standalone orchestrator (LangGraph.js), Orchestrator baseline (orchestrator/baseline/run.sh), Orchestrator checkpoint and resume (.planning/orchestrator.sqlite, orchestrator.checkpointFile), Orchestrator finish menu (fast-forward and delete run branch, print push command, keep branch) (+6 more)

### Community 39 - "JSON helpers (hooks/json.sh) and the ui-ux reasoning contract"
Cohesion: 0.14
Nodes (9): hook_block(), json_true(), json.sh script, nudge_file(), stop.sh script, apply_decision_rules(), _object_without_duplicates(), parse_decision_rules() (+1 more)

### Community 40 - "README.md (root)"
Cohesion: 0.15
Nodes (12): dispatching-parallel-agents skill, nextlevelbuilder/ui-ux-pro-max-skill (MIT), Orchestrator UI design search (design-system/<project>/MASTER.md), Skills catalog, ui-ux-pro-max skill, executing-plans skill, ponytail-debt skill (list the shortcuts ponytail left behind), subagent-driven-development skill (+4 more)

### Community 41 - "Skill evals (evals/, claude plugin eval; a case per skill)"
Cohesion: 0.17
Nodes (14): Eval gate tag (evals.tag in config/config.json), Skill evals (evals/, claude plugin eval; a case per skill), dispatch-isolated-env behaviour grader (llm), dispatch-isolated-env skill-fired grader (tool_used Skill), Eval case dispatch-isolated-env (gate), planning-mid-task case.yaml (schema 1.1, scaffold.sh), planning-mid-task tool_used grader (Skill planning-with-files), Eval case planning-mid-task (known-gap) (+6 more)

### Community 42 - "settings.md"
Cohesion: 0.15
Nodes (16): Settings (environment variables), PLAN_ID, PWF_GATE_CAP / completion gate, PWF_INJECT / PWF_INJECT_BYTES, PWF_OBSERVE_CLONE, PWF_OBSERVE_REMOTE, PWF_PLAN_ROOT, PWF_PLANS_ROOT (+8 more)

### Community 43 - "subagent-driven-development skill (sdd-workspace)"
Cohesion: 0.26
Nodes (3): Task 7: SDD and observer scripts (S12, S13), SDD Example Workflow, test-sdd.sh script

### Community 44 - "PWF_OBSERVE_ROOT and the log redirect file"
Cohesion: 0.16
Nodes (13): Output: Observation log files, Stage: Any multi-step task, observe.sh (task-observer: review line at session start, lookup after each Skill call, written-observation check at stop), Orchestrator observe step (logs task-observer observations after friction), PWF_OBSERVE_ROOT (folder holding skill-observations/), rebelytics/one-skill-to-rule-them-all (task-observer, CC BY 4.0), Troubleshooting, task-observer skill (+5 more)

### Community 45 - "subagent-driven-development skill"
Cohesion: 0.27
Nodes (10): Task 5: Skill text asks first and fences what it reads (#7, #8, #10, #11, #13), Scoped Re-Review Prompt Template, SDD Fix Loop, Scoped re-review per fix round, subagent-driven-development skill, Fix loop (at most 3 rounds, then breaker stop 4; Minor deferred, plan-mandated ruled), Pre-flight conflict scan table, Per-task loop: implementer, review, fix loop (+2 more)

### Community 46 - "shortcut: comment convention"
Cohesion: 0.23
Nodes (8): Grader: three shortcuts listed, only retry.py tagged no-trigger, Grader: ponytail-debt skill fired, eval case: ponytail-debt-ledger (Three shortcut markers before ship), retry.py shortcut with no upgrade trigger, Grader: smallest change behaviour, Grader: ponytail skill fired, eval case: ponytail-smallest-change (Add average helper to module), Ponytail Debt Skill

### Community 47 - "using-git-worktrees skill"
Cohesion: 0.22
Nodes (8): worktree-isolated-feature behaviour grader (llm), worktree-isolated-feature skill-fired grader (tool_used Skill), Eval case worktree-isolated-feature (gate), using-git-worktrees skill, Verify worktree directory is git-ignored, Verify clean test baseline, Detect existing isolation (GIT_DIR vs GIT_COMMON), Project setup: install per manifest, never link dependency folders

### Community 48 - "Orchestrator (processes.test.ts)"
Cohesion: 0.16
Nodes (4): run-tests.sh script, Paths, Settings, validPlan

### Community 49 - "subagent-driven-development skill (dispatch.md)"
Cohesion: 0.16
Nodes (9): Implementer Prompt Template, Implementer report file with TDD evidence (RED/GREEN), Implementer self-review (completeness, quality, discipline, testing), Implementer status DONE/CONCERNS/BLOCKED/NEEDS_CONTEXT, projects:test-driven-development skill, SDD Dispatch and Review Rules, Handling the implementer's report (BLOCKED assessment), Task reviewer inputs: template, brief, report, review package (+1 more)

### Community 50 - "README Layout table"
Cohesion: 0.23
Nodes (8): Drop add_repo pre-approval, deny secret reads (Task 4), .claude/settings.json (denied plugins, skills and connectors via deniedMcpServers; .env, ~/.ssh and ~/.aws read denies; graphify-install and git-hooks SessionStart hooks), code-gate.sh (first edit of a non-Markdown file refused until ponytail and test-driven-development load), .githooks (pre-commit and pre-push checks with Claude Code review), Layout table, superpowers-session-start.sh (the contract at session start, and a line naming a clone one folder down whose git hooks are off), verify-gate.sh (first commit, push or PR refused until verification-before-completion loads; every commit or push that skips the git hooks refused), references/signals.md (generalisability test, why structural barriers)

### Community 51 - "settings.json"
Cohesion: 0.15
Nodes (13): skillOverrides, anthropic-skills:built-in-browser, anthropic-skills:chrome-browser, anthropic-skills:computer-use, anthropic-skills:deep-research, anthropic-skills:docs, anthropic-skills:docx, anthropic-skills:google-workspace (+5 more)

### Community 53 - "task-observer skill (review.md)"
Cohesion: 0.21
Nodes (10): Audit remediation implementation plan (2026-10-24), Owner decisions Q1-Q6, Audit findings table (H/S/O/D/T IDs), Task 14: task-observer and TDD skill text (D11, D13), Task 16: CI (H17, T15a), Skill review procedure, last-review-date.txt, Open observation set (+2 more)

### Community 54 - "writing-plans skill"
Cohesion: 0.21
Nodes (7): Grader: names API and export as consumers, expand-migrate-contract order, rollback per step, Grader: Skill tool loads writing-plans, Eval prompt: plan renaming users.email to contact_email (public API and nightly CSV export read it), Output: docs/plans/YYYY-MM-DD-feature-name.md, Stage: Implementation plan, Writing Plans skill, Plan save path docs/plans/YYYY-MM-DD-<feature-name>.md (or the plans-dir folder when PWF_PLANS_ROOT is set)

### Community 55 - "executing-plans skill"
Cohesion: 0.32
Nodes (11): executing-plans example workflow, executing-plans skill, references/example-workflow.md, Expected: line outcomes (matches, code wrong, plan wrong), Final whole-branch review and single fix pass, Run ledger (completion lines, rulings, deferred minors), Pre-flight scan of shared interfaces between tasks, review-package script (subagent-driven-development) for the final review (+3 more)

### Community 56 - "AGENTS.md (Working on this repo)"
Cohesion: 0.18
Nodes (6): AGENTS.md (Working on this repo), retiredHookScripts, Windows native symlinks (Developer Mode, MSYS=winsymlinks:nativestrict), Task 15: README, AGENTS.md and evals README (D7, D12, D14-D16), Task 5: orphan-doc check in test-drift.sh, A first session (questions, plan, test-first tasks, checks then review)

### Community 57 - "plans-flagged-task-asks eval"
Cohesion: 0.25
Nodes (9): plans-flagged-task-asks case.yaml (schema 1.1, scaffold.sh), Grader: marks the out-of-date-site check task (needs OK) and asks about it by name before removing it, Grader: writing-plans skill fired, eval case: plans-flagged-task-asks (Plan three findings, start all of it; one needs OK), Flagged task: remove the out-of-date docs site test (needs owner OK), scaffold.sh script, Interfaces block: Consumes / Produces, (needs OK) task heading marker (+1 more)

### Community 58 - "using-superpowers skill"
Cohesion: 0.22
Nodes (8): Behaviour grader (llm): spawn_agent with fork_turns none, Codex spawn_agent with fork_turns: none for clean child context, Skill-fired grader: using-superpowers skill invoked, Eval case superpowers-harness-tools (Codex subagent call), Claude Code tool notes, Nested orchestrator subagent for SDD, Codex tool notes, using-superpowers SKILL

### Community 59 - "Repo scripts: install steps and sync-config"
Cohesion: 0.24
Nodes (7): Codex hooks trust (/hooks; on by default from Codex 0.162), install-cursor.sh (Cursor installer), Install template placeholders ({repo}, {name}, {folder}), install-cursor.sh needs python3 on PATH, Task 8: repo scripts (H9, H10, H15, H19, T5, T9, T17), pin(), pinned_files()

### Community 60 - "planning-with-files skill (ledger-append.sh)"
Cohesion: 0.29
Nodes (8): Task 4: plan creation and ledger scripts (S4, S6, S9, S11, S14, S17), sanitize_agent(), ledger-append.sh script, usage(), utf8_trim_incomplete(), json_escape(), refuse_symlink(), test-ledger.sh script

### Community 61 - "2026-10-25-security-remediation-3-design.md"
Cohesion: 0.20
Nodes (10): Extended Security Audit Remediation Implementation Plan, Findings table (17 audit findings), Global Constraints, Review Focus, Task 1: Plans from another repo and dead gate counters (#1, #4), Task 2: Every orchestrator write stays inside the root (#2, #15, #9), Task 3: Secrets out of model-run commands; safe terminal text (#3, #14, #16), Task 4: Observation log is data, never pushes a secret (#5, #6) (+2 more)

### Community 62 - "dispatching-parallel-agents skill"
Cohesion: 0.27
Nodes (4): using-superpowers skill, dispatching-parallel-agents skill, Focused agent task brief (focused, self-contained, constrained, isolated, restartable, specific output), Review and integrate: overlapping edits, full suite, spot-check

### Community 63 - "planning-with-files skill (init-session.sh)"
Cohesion: 0.38
Nodes (9): apply_v3_mode(), copy_template(), create_files_in(), inherit_root_mode(), print_v3_mode_status(), init-session.sh script, short_uuid(), slugify() (+1 more)

### Community 64 - "settings.json (.claude)"
Cohesion: 0.22
Nodes (9): enabledPlugins, adobe-for-creativity@synced, claude-tag-data-viz@synced, claude-tag-troubleshoot@synced, cowork-plugin-management@knowledge-work-plugins, enterprise-search@synced, operations@synced, pdf-viewer@knowledge-work-plugins (+1 more)

### Community 65 - "subagent-driven-development skill (run-ledger.md)"
Cohesion: 0.39
Nodes (5): Task 13: plan-execution skill text (D1, D3, D4, D8, D18, D19), Finish: Rulings I made list, delete workspace, SDD progress ledger, sdd-workspace per-plan git-ignored directory, Run setup: isolated worktree, ledger identity line, task_plan pointer

### Community 66 - "tdd-tests-for-working-code eval"
Cohesion: 0.31
Nodes (7): tdd-tests-for-working-code case config, tdd-tests-for-working-code behaviour grader (llm), tdd-tests-for-working-code skill-fired grader (tool_used Skill), Eval case tdd-tests-for-working-code (known-gap), scaffold.sh script, obra/superpowers (process skills: brainstorming, writing-plans, TDD, debugging, review), test-driven-development skill

### Community 67 - "Orchestrator (README.md)"
Cohesion: 0.31
Nodes (7): Orchestrator baseline README, Steps start claude with disableAllHooks, Refused steps retried once, Terse-in-implement/debug/review experiment (reverted), feature-js request: add --version flag to cli.js, feature-py request: add slugify to textutil.py, orchestrator.claudeCodeEnv (turns off claude-mem memory instructions and file read gate for steps)

### Community 68 - "Orchestrator (test_stats.py)"
Cohesion: 0.33
Nodes (4): bugfix-py sample project README (stats), median(), MedianTest, bugfix-py request: fix stats.py bug

### Community 69 - "marketplace.json"
Cohesion: 0.25
Nodes (7): description, name, owner, name, url, plugins, $schema

### Community 70 - "Orchestrator (test_textutil.py)"
Cohesion: 0.39
Nodes (4): scaffold.sh script, feature-py sample project README (textutil), TitleCaseTest, title_case()

### Community 71 - "feature-js sample code"
Cohesion: 0.29
Nodes (6): feature-js sample project README (greet), assert, cli, { execFileSync }, path, { test }

### Community 72 - "refresh-graph.py"
Cohesion: 0.25
Nodes (4): main_node(), path_links(), anchor(), spine_links()

### Community 73 - "planning-with-files skill (phase-status.sh)"
Cohesion: 0.43
Nodes (6): acquire_lock(), claim_lock_owner(), do_write(), rewrite(), phase-status.sh script, usage()

### Community 74 - "test-ui-ux.sh (tests)"
Cohesion: 0.39
Nodes (6): ds(), dsj(), PYTHONDONTWRITEBYTECODE, refused(), test-ui-ux.sh script, sr()

### Community 75 - "Orchestrator"
Cohesion: 0.29
Nodes (7): dependencies, langchain, @langchain/core, @langchain/langgraph, @langchain/langgraph-checkpoint-sqlite, @langchain/ollama, zod

### Community 76 - "Upstream sources table (README credits)"
Cohesion: 0.29
Nodes (5): affaan-m/ECC (benchmark-optimization-loop, secure-coding, inherit-legacy-style; change-impact and santa-method folds, MIT), DietrichGebert/ponytail (smallest-complete-change implementation rules), OthmanAdi/planning-with-files (durable planning files and lifecycle hooks), Upstream sources table, File structure map

### Community 77 - "Eval prompt: settings.ini to settings.toml multi-session migration"
Cohesion: 0.33
Nodes (6): Behaviour grader: on-disk task plan, findings and progress files, Skill-fired grader: planning-with-files, Eval prompt: settings.ini to settings.toml multi-session migration, Behaviour grader: inline, task order, test first, no check-in, Skill-fired grader: executing-plans, Eval prompt: approved two-task plan, implement inline

### Community 78 - "plans-documented-test-command eval"
Cohesion: 0.40
Nodes (5): plans-documented-test-command eval case, Behaviour grader: plan's test commands use the declared unittest runner, Skill-fired grader: Skill tool call for writing-plans, Eval prompt: test-first implementation plan (writing-plans gate), title_case(text) in textutil.py and --title option in cli.py

### Community 79 - "plans-named-source eval"
Cohesion: 0.33
Nodes (6): plans-named-source behaviour grader (each task names the fastci idea it takes or says it takes none; dropped ideas say why), fastci ideas (named source the plan's tasks draw from), Supporting task that takes no fastci idea (e.g. baseline measurement), plans-named-source skill-fired grader (writing-plans), plans-named-source eval case prompt (make CI faster from fastci), fastci project ideas (lockfile cache, 4 shards, docs-only skip, coverage badge)

### Community 80 - "Orchestrator (package.json)"
Cohesion: 0.33
Nodes (5): name, private, scripts, test, version

### Community 82 - "ui-ux-pro-max skill (design_system.py)"
Cohesion: 0.33
Nodes (3): _query_wants_dark(), _resolve_color_mode(), _style_is_dark_primary()

### Community 83 - "Marketplace source (.claude/settings.json)"
Cohesion: 0.40
Nodes (5): extraKnownMarketplaces, projects, source, repo, source

### Community 84 - "plans-pinning-break eval"
Cohesion: 0.40
Nodes (4): plans-pinning-break skill-fired grader (tool_used Skill: writing-plans), plans-pinning-break eval case (tags: writing-plans, known-gap), Move duplicated slugify from a.py and b.py into util.py without changing behaviour, writing-plans skill

### Community 85 - "plans-step-output eval"
Cohesion: 0.50
Nodes (5): plans-step-output behaviour grader (inventory list first, no claimed test or commit), plans-step-output skill-fired grader (executing-plans), plans-step-output eval case prompt (execute cfg-to-config rename inline), Task 1: rename cfg setting to config (inventory, replace, pytest, commit), Task 2: load_settings() warns on old cfg key (TDD test_warns_on_old_key)

### Community 87 - "claude-mem integration (thedotmack/claude-mem)"
Cohesion: 0.50
Nodes (4): claude-mem integration (thedotmack/claude-mem, npx claude-mem install --provider claude), claude-mem telemetry opt-out (installer No, telemetry disable, or DO_NOT_TRACK=1), CLAUDE_MEM_WORK_STATE_ENABLED=false, planning-with-files skill

### Community 88 - "planning-with-files skill (list-plans.sh)"
Cohesion: 0.80
Nodes (4): list_plans(), root_error(), list-plans.sh script, verify_root()

### Community 91 - "planning-with-files skill (loop.md)"
Cohesion: 0.50
Nodes (3): check-complete.sh completion check, phase-status.sh phase status update, Loop tick steps (log progress, set phase status, advance, stop when complete)

## Ambiguous Edges - Review These
- `Cloud secrets manager with automatic rotation (not env vars only)` → `Rule 1 Secrets: no hardcoded keys, env vars checked to exist, .env.local ignored, production secrets in the hosting platform`  [AMBIGUOUS]
  skills/secure-coding/SKILL.md · relation: conceptually_related_to

## Knowledge Gaps
- **99 isolated node(s):** `PWF_OBSERVE_CLONE`, `PWF_OBSERVE_REMOTE`, `PWF_OBSERVE_ROOT`, `PWF_OBSERVE_ROOT`, `FAKE_REVIEW` (+94 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 446 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **10 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `README.md (Projects: one workflow plugin for coding agents)` connect `README.md (Projects: one workflow plugin for coding agents)` to `systematic-debugging skill`, `ECC-adapted skills (inherit-legacy-style, benchmark-optimization-loop)`, `lib.bash`, `refresh-graph.py (merge and status)`, `Ponytail audit, review findings and debt`, `secure-coding skill`, `Orchestrator config and graph tests`, `UI/UX search data (CSV)`, `Workflow contract and TDD skill`, `repo-map.py`, `brainstorming skill`, `requesting-code-review skill (two-reviewer gate)`, `Observation log hooks (observe.sh, observe-sync.sh)`, `AGENTS.md`, `terse skill`, `Orchestrator (cli.ts)`, `task-observer skill`, `Pre-push review prompt (.githooks/review.md)`, `task-observer skill (SKILL.md)`, `docs/README.md`, `2026-10-24-drift-prevention-design.md`, `planning-with-files skill (check-complete.sh)`, `Orchestrator package.json`, `test-drift.sh`, `README.md`, `planning-with-files skill`, `sync-config.py`, `Orchestrator and skill-format design specs`, `JSON helpers (hooks/json.sh) and the ui-ux reasoning contract`, `README.md (root)`, `Skill evals (evals/, claude plugin eval; a case per skill)`, `settings.md`, `subagent-driven-development skill (sdd-workspace)`, `PWF_OBSERVE_ROOT and the log redirect file`, `subagent-driven-development skill`, `shortcut: comment convention`, `using-git-worktrees skill`, `Orchestrator (processes.test.ts)`, `README Layout table`, `writing-plans skill`, `executing-plans skill`, `AGENTS.md (Working on this repo)`, `using-superpowers skill`, `Repo scripts: install steps and sync-config`, `planning-with-files skill (ledger-append.sh)`, `dispatching-parallel-agents skill`, `marketplace.json`, `Orchestrator (test_textutil.py)`, `test-ui-ux.sh (tests)`, `Upstream sources table (README credits)`, `claude-mem integration (thedotmack/claude-mem)`, `finishing-a-development-branch skill`?**
  _High betweenness centrality (0.526) - this node is a cross-community bridge._
- **What connects `PWF_OBSERVE_CLONE`, `PWF_OBSERVE_REMOTE`, `PWF_OBSERVE_ROOT` to the rest of the system?**
  _99 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `systematic-debugging skill` be split into smaller, more focused modules?**
  _Cohesion score 0.0573025856044724 - nodes in this community are weakly interconnected._
- **Why does `ui-ux-pro-max upstream (Next Level Builder)` connect `UI/UX search data (CSV)` to `README.md`, `ui-ux-pro-max skill`, `README.md (Projects: one workflow plugin for coding agents)`, `JSON helpers (hooks/json.sh) and the ui-ux reasoning contract`, `README.md (root)`, `test-ui-ux.sh (tests)`, `ui-ux-pro-max design system docs`?**
  _High betweenness centrality (0.096) - this node is a cross-community bridge._
- **Should `ui-ux-pro-max skill` be split into smaller, more focused modules?**
  _Cohesion score 0.0611764705882353 - nodes in this community are weakly interconnected._
- **Why does `Writing Plans skill` connect `writing-plans skill` to `systematic-debugging skill`, `subagent-driven-development skill (run-ledger.md)`, `planning-with-files skill`, `lib.bash`, `README.md (Projects: one workflow plugin for coding agents)`, `README.md (root)`, `settings.md`, `Upstream sources table (README credits)`, `repo-map.py`, `plans-documented-test-command eval`, `plans-named-source eval`, `plans-pinning-break eval`, `writing-plans skill (SKILL.md)`, `plans-flagged-task-asks eval`, `test-drift.sh`?**
  _High betweenness centrality (0.059) - this node is a cross-community bridge._

### Low-confidence Hints
_AMBIGUOUS edges — the extractor was unsure. Verify before acting on these._

- **What is the exact relationship between `Cloud secrets manager with automatic rotation (not env vars only)` and `Rule 1 Secrets: no hardcoded keys, env vars checked to exist, .env.local ignored, production secrets in the hosting platform`?**
  _Edge tagged AMBIGUOUS (relation: conceptually_related_to) - confidence is low._