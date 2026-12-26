# Graph Report - Projects  (2026-12-26)

## Corpus Check
- cluster-only mode — file stats not available

## Summary
- 1540 nodes · 3080 edges · 117 communities (101 shown, 16 thin omitted)
- Extraction: 97% EXTRACTED · 3% INFERRED · 0% AMBIGUOUS · INFERRED: 104 edges (avg confidence: 0.8)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `d4469676`
- Check it: `python3 scripts/refresh-graph.py status`; refresh it: `python3 scripts/refresh-graph.py prepare` (README.md, section Using it with graphify). `graphify update .` marks changed docs current without re-reading them.

## Community Hubs (Navigation)
- Config sync and what it writes (sync-config.py, marketplace.json, install.md)
- Code review skills and secure-coding cloud checklist
- Ponytail skills: audit, shared findings, debt (ponytail-audit, ponytail, ponytail-debt)
- UI/UX search data (CSV), search.py and test-ui-ux.sh
- Config, planning hooks and their tests (config.json, hooks.json, plan-inject.sh)
- writing-plans skill
- Repo map pages, workflow contract and tests (README.md, test-repo-map.sh, contract.md)
- Pre-push hook, session start and verify gate, with their tests (pre-push, verify-gate.sh)
- secure-coding skill
- Shared test helpers (lib.bash)
- Orchestrator config and graph tests
- task-observer skill
- Git wrapper and plan-run scripts (sdd-workspace, task-start, task-done)
- Orchestrator Workers and Tools
- Orchestrator Graph and Types
- repo-map.py
- Pre-push review sized by change (test-pre-push.sh, re-review.md)
- planning-with-files skill (plan-paths.sh, attest-plan.sh)
- Hook helpers (json.sh)
- Drift and dated-specs tests, skill trigger hook (test-drift.sh, skill-trigger.sh)
- ui-ux-pro-max skill (design_system.py)
- refresh-graph.py finish and merge checks (lost_links, missing_nodes)
- UI/UX search tests and data (test-ui-ux.sh)
- ui-ux-pro-max CSV search and stack search (search, search_stack)
- ui-ux-pro-max color mode detection (design_system.py)
- Pre-commit hook and its tests, session settings (pre-commit, test-pre-commit.sh, settings.json)
- Docs index, dated design specs and Cursor installer (docs/README.md, install-cursor.sh)
- Orchestrator (package.json, processes test)
- Orchestrator TypeScript Config
- brainstorming skill
- finishing-a-development-branch and using-git-worktrees skills
- subagent-driven-development skill
- ui-ux-pro-max query wording and domain detection (_normalize, detect_domain)
- observe-sync.sh
- Orchestrator (tools.ts)
- ui-ux-pro-max terminal box and markdown output (format_ascii_box, format_markdown)
- Orchestrator (cli.ts)
- refresh-graph.py prepare and re-read prompt (prepare, extraction_prompt)
- systematic-debugging skill
- test-observer.sh
- ui-ux-pro-max skill (core.py)
- settings.md
- Orchestrator sample project (feature-js, greet.js)
- refresh-graph.py path and spine links (path_links, spine_links)
- task-observer skill (review.md)
- ui-ux-pro-max palettes and contrast (_select_palette_for_mode, _contrast_ratio)
- ui-ux-pro-max saved design files (persist_design_system, format_master_md)
- Skill overrides (.claude/settings.json)
- test-driven-development skill
- inherit-legacy-style skill
- SDD Dispatch and Review Rules
- Config and benchmark tests, plugin manifests (test-config.sh, test-benchmark.sh, plugin.json)
- executing-plans skill
- subagent-driven-development run ledger (run-ledger.md)
- planning-with-files skill
- benchmarks.md
- Orchestrator baseline and benchmark (README.md)
- Orchestrator (processes.test.ts)
- refresh-graph.py community naming (name_communities, auto_names)
- planning-with-files skill (init-session.sh)
- verification-before-completion skill
- evals/README.md
- contract.md
- requesting-code-review skill (code-reviewer.md)
- terse skill
- Enabled plugins (.claude/settings.json)
- Orchestrator (test_textutil.py)
- Pre-push review prompt (.githooks/review.md)
- Eval case scaffolds (scaffold.sh)
- Review-before-merge eval cases
- Orchestrator baseline run and check (run.sh, check.py, summarize.py)
- benchmark-optimization-loop skill
- dispatching-parallel-agents skill
- systematic-debugging skill (root-cause-tracing.md)
- task-observer skill (file-format.md)
- ui-ux-pro-max design system output (generate_design_system, format_markdown)
- ui-ux-pro-max skill (reasoning_contract.py)
- test-code-gate.sh
- observe.sh
- Orchestrator (test_stats.py)
- Orchestrator
- refresh-graph.py status check (status, last_refresh)
- planning-with-files skill (ledger-append.sh)
- planning-with-files skill (phase-status.sh)
- planning-with-files skill (loop.md)
- task-observer skill (observe-env.sh)
- test-git-wrapper.sh
- superpowers-session-start.sh
- planning-with-files skill (check-complete.sh)
- planning-with-files skill (plan-doctor.sh)
- ui-ux-pro-max row identities (_row_identities, _style_identity)
- Plugin marketplace entry (.claude/settings.json)
- TDD and debugging Iron Laws (contract.md bugs stage)
- planning-with-files skill (list-plans.sh)
- task-observer skill (signals.md)
- task-observer skill (SKILL.md)
- test-driven-development skill (writing-good-tests.md)
- ui-ux-pro-max skill (search.py)
- ui-ux-pro-max skill (design-system-options.md)
- test-skill-trigger.sh
- 2026-10-16-caveman-integration-design.md
- 2026-10-15-langgraph-orchestrator-design.md
- review-two-reviewers-unattended eval
- planning-with-files skill (resolve-plan-dir.sh)
- Test polluter finder and its test (find-polluter.sh)
- ui-ux-pro-max skill (pro-rules.md)
- ui-ux-pro-max skill (quick-reference.md)
- test-review-gate.sh
- legacy-style-onboarding eval
- README.md (evals)
- sdd-dispatch-per-task eval
- small-task-no-legacy-style eval
- tdd-tests-for-working-code eval
- verification-budget-headroom eval
- verification-gate-unmodified eval
- ui-ux-pro-max identity lookup (_identity_lookup)
- unextracted

## God Nodes (most connected - your core abstractions)
1. `task-observer SKILL` - 46 edges
2. `Writing Plans skill` - 39 edges
3. `subagent-driven-development skill` - 31 edges
4. `planning-with-files skill` - 30 edges
5. `Task Plan Template` - 28 edges
6. `buildGraph()` - 27 edges
7. `executing-plans skill` - 25 edges
8. `test-driven-development skill` - 24 edges
9. `finish()` - 23 edges
10. `docs/README.md (specs/plans index, historical specs, settings link)` - 21 edges

## Surprising Connections (you probably didn't know these)
- `Code graph (optional) rule` --semantically_similar_to--> `graphify affected lookup plus grep`  [INFERRED] [semantically similar]
  hooks/contract.md → skills/writing-plans/SKILL.md
- `requesting-review-before-merge case.yaml (schema 1.1, scaffold.sh)` --references--> `Requesting Code Review Skill`  [INFERRED]
  evals/requesting-review-before-merge/case.yaml → skills/requesting-code-review/SKILL.md
- `Output: Observation log files` --shares_data_with--> `Observation log (PWF_OBSERVE_ROOT)`  [INFERRED]
  hooks/contract.md → skills/task-observer/SKILL.md
- `Stage: Before claiming done` --conceptually_related_to--> `Other tests means the project's whole suite`  [INFERRED]
  hooks/contract.md → skills/test-driven-development/SKILL.md
- `Stage: Execute tasks` --conceptually_related_to--> `Execution handoff`  [INFERRED]
  hooks/contract.md → skills/writing-plans/SKILL.md

## Import Cycles
- None detected.

## Hyperedges (group relationships)
- **Persisted design system flow (generation, MASTER overrides, dials)** — skills_ui_ux_pro_max_skill_design_system_generation, skills_ui_ux_pro_max_references_design_system_options_master_overrides, skills_ui_ux_pro_max_references_design_system_options_design_dials [EXTRACTED 0.95]
- **Run record rotation: Initial, Previous, Current, Earlier** — docs_specs_benchmarks_initial_run, docs_specs_benchmarks_previous_run, docs_specs_benchmarks_current_run, docs_specs_benchmarks_earlier_runs [EXTRACTED 1.00]
- **Central config generation and drift checks** — config_config_json, scripts_sync_config, tests_test_config, tests_test_drift [EXTRACTED 1.00]
- **Skills that carry the default workflow stages** — hooks_contract_default_workflow, skills_writing_plans_skill, skills_planning_with_files_skill, skills_test_driven_development_skill, skills_requesting_code_review_skill, skills_task_observer_skill [EXTRACTED 1.00]
- **Pre-push review finding classes and verdict** — _githooks_review_blocking_finding, _githooks_review_nit_finding, _githooks_review_verdict_line [EXTRACTED 1.00]
- **Rules combined in the login endpoint** — skills_secure_coding_references_patterns_secrets_management, skills_secure_coding_references_patterns_input_validation, skills_secure_coding_references_patterns_sql_injection_prevention, skills_secure_coding_references_patterns_password_storage, skills_secure_coding_references_patterns_csrf_tokens, skills_secure_coding_references_patterns_rate_limiting, skills_secure_coding_references_patterns_sensitive_data_exposure [EXTRACTED 1.00]
- **Plan to merge pipeline** — skills_writing_plans_skill, skills_executing_plans_skill, skills_subagent_driven_development_skill, skills_requesting_code_review_skill, skills_finishing_a_development_branch_skill [EXTRACTED 1.00]
- **ponytail-review and ponytail-audit share one findings text** — skills_ponytail_review_skill, skills_ponytail_audit_skill, skills_ponytail_review_references_findings [EXTRACTED 1.00]
- **Red-Green-Refactor flow** — skills_test_driven_development_skill_red, skills_test_driven_development_skill_verify_red, skills_test_driven_development_skill_green_minimal, skills_test_driven_development_skill_verify_green, skills_test_driven_development_skill_refactor [EXTRACTED 1.00]
- **Size-based review tiering** — docs_specs_2026_12_18_review_cost_by_size_design_review_config_section, docs_specs_2026_12_18_review_cost_by_size_design_whole_branch_size, docs_specs_2026_12_18_review_cost_by_size_design_largepaths_override, docs_specs_2026_12_18_review_cost_by_size_design_pre_push_review, docs_specs_2026_12_18_review_cost_by_size_design_merge_gate_rule_6 [EXTRACTED 1.00]
- **Shared run ledger and final review** — skills_subagent_driven_development_references_run_ledger, skills_executing_plans_skill, skills_subagent_driven_development_skill, skills_requesting_code_review_code_reviewer [EXTRACTED 1.00]
- **Task-observer log location and sync settings** — docs_settings_pwf_observe_root, docs_settings_pwf_observe_remote, docs_settings_pwf_observe_clone, docs_settings_pwf_review_days [EXTRACTED 1.00]
- **Claim-evidence checks in the verification table** — skills_verification_before_completion_skill_claim_evidence_table, skills_verification_before_completion_skill_mutation_coverage, skills_verification_before_completion_skill_merge_landed_check [EXTRACTED 1.00]
- **Terse core rules applied every reply** — skills_terse_skill_answer_first, skills_terse_skill_ste100_floor, skills_terse_skill_payload_verbatim, skills_terse_skill_pre_send_check [INFERRED 0.75]
- **Plan selection and injection settings** — docs_settings_planning_disabled, docs_settings_plan_id, docs_settings_pwf_plan_root, docs_settings_pwf_inject, docs_settings_pwf_remind_minutes [INFERRED 0.85]
- **Task plan template variants** — skills_planning_with_files_templates_task_plan, skills_planning_with_files_templates_task_plan_autonomous, skills_planning_with_files_templates_analytics_task_plan [INFERRED 0.85]
- **Reviewer subagent prompt templates** — skills_requesting_code_review_code_reviewer, skills_subagent_driven_development_task_reviewer_prompt, skills_subagent_driven_development_re_review_prompt [INFERRED 0.85]
- **shortcut: marker lifecycle (write, spare in review, collect in ledger)** — skills_ponytail_skill_shortcut_comment, skills_ponytail_review_references_findings_shortcut_comment, skills_ponytail_debt_skill_scan, skills_ponytail_debt_skill_debt_ledger, skills_ponytail_debt_skill_no_trigger [INFERRED 0.85]
- **plans-documented-test-command eval case and its graders** — evals_plans_documented_test_command_case [INFERRED 0.95]

## Communities (117 total, 16 thin omitted)

### Community 0 - "Config sync and what it writes (sync-config.py, marketplace.json, install.md)"
Cohesion: 0.07
Nodes (27): description, name, owner, name, url, plugins, $schema, Codex hooks trust (/hooks; on by default from Codex 0.131) (+19 more)

### Community 1 - "Code review skills and secure-coding cloud checklist"
Cohesion: 0.07
Nodes (37): review-small-change-pre-push-pass case (scaffold.sh), g(), scaffold.sh script, Output: Findings and verdict in reply, Stage: Review (requesting-code-review / ponytail-review), Receiving Code Review Skill, Stop on any unclear item, clarify first, No performative agreement (+29 more)

### Community 2 - "Ponytail skills: audit, shared findings, debt (ponytail-audit, ponytail, ponytail-debt)"
Cohesion: 0.06
Nodes (23): ponytail-audit skill, Audit the tip the user means (detached worktree on origin/HEAD), Check: concrete case per finding, grep before calling code unused, graphify-out GRAPH_REPORT and graph.json, Look for: bug, risk, scale, missing test, speed, lean, Map first: scope, graph report, load assumption, Missing test: one good test, not coverage, Rule: one-shot report, changes no code (+15 more)

### Community 3 - "UI/UX search data (CSV), search.py and test-ui-ux.sh"
Cohesion: 0.10
Nodes (8): Rule 4: a handed-over design states its accessibility numbers, Design system generation (--design-system), ui-ux-pro-max upstream (Next Level Builder), Pre-delivery checklists (app UI pro-rules, web UI --design-system), Rule categories by priority (10), Query contract: one intent, 2-5 terms, retry once, never persist unverified output, scripts/search.py design search tool, Never assume a stack (detect it from project files)

### Community 4 - "Config, planning hooks and their tests (config.json, hooks.json, plan-inject.sh)"
Cohesion: 0.12
Nodes (16): code-gate.sh script, plan-inject.sh script, planning-env.sh script, post-tool-use.sh script, review-gate.sh script, stop.sh script, plan-summary.sh script, progress template (+8 more)

### Community 5 - "writing-plans skill"
Cohesion: 0.09
Nodes (29): plans-flagged-task-asks case.yaml (schema 1.1, scaffold.sh), Output: docs/plans/YYYY-MM-DD-feature-name.md, Stage: Implementation plan, task_plan.md, findings.md, progress.md planning files, graphify affected command, Writing Plans skill, Assertions check, Containment check (+21 more)

### Community 6 - "Repo map pages, workflow contract and tests (README.md, test-repo-map.sh, contract.md)"
Cohesion: 0.13
Nodes (13): hooks/contract.md workflow contract, default_agent, instructions, $schema, snapshot, ponytail-review skill, Understand first: diff, callers, flow, load, test-refresh-graph.sh script (+5 more)

### Community 7 - "Pre-push hook, session start and verify gate, with their tests (pre-push, verify-gate.sh)"
Cohesion: 0.10
Nodes (19): scaffold.sh script, api_commit(), LC_ALL, verify-gate.sh script, old(), PWF_OBSERVE_REMOTE, test-session-start.sh script, api() (+11 more)

### Community 8 - "secure-coding skill"
Cohesion: 0.11
Nodes (6): Secure coding patterns (FAIL and PASS code per area), Secure Coding skill, secure-coding LICENSE (MIT, ECC 2.2.3), No literal dollar-sign-N placeholder in the skill file (argument substitution would render concatenated SQL), Pre-production deployment security checklist (secrets, validation, SQL, XSS, CSRF, passwords, auth, rate limits, HTTPS, headers, RLS, CORS, uploads), Project setup: install per manifest, never link dependency folders

### Community 9 - "Shared test helpers (lib.bash)"
Cohesion: 0.09
Nodes (20): lib.bash script, default_of(), defaults(), exits(), fail(), finish_plan(), get(), GIT_AUTHOR_EMAIL (+12 more)

### Community 10 - "Orchestrator config and graph tests"
Cohesion: 0.10
Nodes (18): cfg, parsePaths(), parsePlugin(), parseSettings(), Plugin, repo, skillNames(), { skillsDir } (+10 more)

### Community 11 - "task-observer skill"
Cohesion: 0.14
Nodes (25): Output: Observation log files, Stage: Any multi-step task, task-observer SKILL, references/acting.md (partly applied entries, where changes go), Checkpoints are writes (checkpoint.sh), findings.md holds task facts; the observation log holds how a skill worked, Log and defer principle, new-observation.sh only way to create an observation (+17 more)

### Community 13 - "Orchestrator Workers and Tools"
Cohesion: 0.15
Nodes (22): skillPrompt(), Observation, Plan, bound(), changes(), oneLine(), shell(), Ask (+14 more)

### Community 14 - "Orchestrator Graph and Types"
Cohesion: 0.16
Nodes (16): allChecks(), Answer, buildGraph(), Deps, head(), marker(), need(), noCode() (+8 more)

### Community 15 - "repo-map.py"
Cohesion: 0.10
Nodes (14): data(), files(), frontmatter(), git(), graph_nodes(), header(), integrity(), main() (+6 more)

### Community 16 - "Pre-push review sized by change (test-pre-push.sh, re-review.md)"
Cohesion: 0.15
Nodes (13): config/config.json, Reviews scaled by change size - Design, review config section, Whole-branch size measure, Re-review prompt, .githooks/review.md, block(), FAKE_REVIEW (+5 more)

### Community 17 - "planning-with-files skill (plan-paths.sh, attest-plan.sh)"
Cohesion: 0.16
Nodes (16): resolve_from_slug_cwd(), resolve_plan_file(), attest-plan.sh script, usage_error(), attestation_path(), canonicalize(), is_windowsapps_path(), is_within_root() (+8 more)

### Community 18 - "Hook helpers (json.sh)"
Cohesion: 0.13
Nodes (15): deny_tool(), gate_asked(), gate_deny(), gh_writes(), hook_block(), hook_files(), hooks_state(), input_sid() (+7 more)

### Community 19 - "Drift and dated-specs tests, skill trigger hook (test-drift.sh, skill-trigger.sh)"
Cohesion: 0.13
Nodes (8): skill-trigger.sh script, links(), run(), test-dated-specs.sh script, test-drift.sh script, skill_format(), skill_fx(), test-orchestrator.sh script

### Community 20 - "ui-ux-pro-max skill (design_system.py)"
Cohesion: 0.13
Nodes (5): DesignSystemGenerator, _filter_anti_patterns_for_mode(), _pattern_is_landing(), _resolve_dial(), _style_is_blur_heavy()

### Community 21 - "refresh-graph.py finish and merge checks (lost_links, missing_nodes)"
Cohesion: 0.11
Nodes (11): dangling(), finish(), lost_links(), lost_words(), main(), missing_nodes(), moved_names(), name_lines() (+3 more)

### Community 22 - "UI/UX search tests and data (test-ui-ux.sh)"
Cohesion: 0.15
Nodes (9): dark(), ds(), dsj(), light(), PYTHONDONTWRITEBYTECODE, refused(), test-ui-ux.sh script, shell() (+1 more)

### Community 23 - "ui-ux-pro-max CSV search and stack search (search, search_stack)"
Cohesion: 0.13
Nodes (12): _exact_stack_identifier(), _load_csv(), _load_rows_or_empty(), _passes_threshold(), _project_row(), _query_coverage(), search(), _search_csv_detailed() (+4 more)

### Community 24 - "ui-ux-pro-max color mode detection (design_system.py)"
Cohesion: 0.16
Nodes (11): _is_negated(), _is_negated_dark(), _light_mode_search_query(), _matches_phrase(), _query_wants_app_shell(), _query_wants_dark(), _resolve_color_mode(), _strip_negated_dark() (+3 more)

### Community 25 - "Pre-commit hook and its tests, session settings (pre-commit, test-pre-commit.sh, settings.json)"
Cohesion: 0.13
Nodes (13): deniedMcpServers, hooks, SessionStart, permissions, deny, $schema, run_tests(), run-tests.sh script (+5 more)

### Community 26 - "Docs index, dated design specs and Cursor installer (docs/README.md, install-cursor.sh)"
Cohesion: 0.11
Nodes (14): docs/README.md (specs/plans index, historical specs, settings link), Historical specs (dated design records; not living docs), docs/plans/ (implementation plans, git-ignored), settings.md (generated from config/config.json), docs/specs/ (dated design specs, committed), Central config design spec, Skill format standard design spec, Inventory, map, compare method (+6 more)

### Community 27 - "Orchestrator (package.json, processes test)"
Cohesion: 0.11
Nodes (18): devDependencies, @types/node, typescript, vitest, engines, node, name, private (+10 more)

### Community 28 - "Orchestrator TypeScript Config"
Cohesion: 0.11
Nodes (18): compilerOptions, allowImportingTsExtensions, erasableSyntaxOnly, exactOptionalPropertyTypes, module, noEmit, noFallthroughCasesInSwitch, noImplicitOverride (+10 more)

### Community 29 - "brainstorming skill"
Cohesion: 0.11
Nodes (16): Builder check prompt, brainstorming skill, Builder check by fresh subagent, builder-check-prompt.md, Conversation: one question per message, get them describing, First message: skip offer plus one open question, First: what do you actually know, graphify-out/GRAPH_REPORT.md (read before recon) (+8 more)

### Community 30 - "finishing-a-development-branch and using-git-worktrees skills"
Cohesion: 0.18
Nodes (15): finishing-a-development-branch skill, Step 3: confirm base branch, Detached HEAD reduced menu (PR or keep, no merge), Step 2: detect environment (GIT_DIR vs GIT_COMMON picks menu and cleanup), Typed discard confirmation, Step 5: execute choice (merge locally, push PR, keep), Pre-removal ignored-files listing (git status --porcelain --ignored), Integration menu (merge, PR, keep) (+7 more)

### Community 31 - "subagent-driven-development skill"
Cohesion: 0.18
Nodes (13): Scoped Re-Review Prompt Template, Task reviewer inputs: template, brief, report, review package, SDD Example Workflow, SDD Fix Loop, Fix-loop breaker after round 3 (stop 4), Park with a ruling, or rule on load-bearing findings, Scoped re-review per fix round, subagent-driven-development skill (+5 more)

### Community 32 - "ui-ux-pro-max query wording and domain detection (_normalize, detect_domain)"
Cohesion: 0.14
Nodes (9): _contains_phrase(), detect_domain(), _domain_keywords(), _legacy_successor_guidance(), _load_product_keywords(), _normalize(), _rewrite_query_for_domain(), _stack_query_requests_legacy() (+1 more)

### Community 33 - "observe-sync.sh"
Cohesion: 0.22
Nodes (14): branch(), conflicts(), info_add(), restore_ids(), same_origin(), save_ids(), observe-sync.sh script, warn() (+6 more)

### Community 34 - "Orchestrator (tools.ts)"
Cohesion: 0.23
Nodes (13): skillPath(), hooksFolder(), initObservations(), inside(), makeTools(), observationFile(), real(), script() (+5 more)

### Community 35 - "ui-ux-pro-max terminal box and markdown output (format_ascii_box, format_markdown)"
Cohesion: 0.18
Nodes (9): ansi_ljust(), _char_display_width(), display_width(), format_ascii_box(), add_wrapped(), wrap_text(), hex_to_ansi(), section_header() (+1 more)

### Community 36 - "Orchestrator (cli.ts)"
Cohesion: 0.17
Nodes (14): approve(), ask(), config, graph, Pending, reply(), rl, root (+6 more)

### Community 37 - "refresh-graph.py prepare and re-read prompt (prepare, extraction_prompt)"
Cohesion: 0.20
Nodes (8): clean(), extraction_prompt(), lost_statements(), prepare(), rel(), save(), spec_path(), stated_links()

### Community 38 - "systematic-debugging skill"
Cohesion: 0.17
Nodes (13): Condition-Based Waiting, waitFor polling function, Multi-Component Instrumentation Example, systematic-debugging skill, condition-based-waiting.md, references/multi-component-example.md, When process reveals no root cause, Phase 1: Root cause investigation (+5 more)

### Community 39 - "test-observer.sh"
Cohesion: 0.22
Nodes (12): checkpoint.sh script, skill-load.sh script, ago(), due(), loaded(), mklog(), PWF_OBSERVE_ROOT, test-observer.sh script (+4 more)

### Community 40 - "ui-ux-pro-max skill (core.py)"
Cohesion: 0.17
Nodes (3): BM25, _get_bm25(), _suggest_identities()

### Community 41 - "settings.md"
Cohesion: 0.22
Nodes (14): Settings (environment variables), PLAN_ID, PLANNING_DISABLED, PWF_GATE_CAP / completion gate, PWF_INJECT / PWF_INJECT_BYTES, PWF_OBSERVE_CLONE, PWF_OBSERVE_REMOTE, PWF_OBSERVE_ROOT (+6 more)

### Community 42 - "Orchestrator sample project (feature-js, greet.js)"
Cohesion: 0.15
Nodes (11): name, private, scripts, test, version, feature-js sample project README (greet), assert, cli (+3 more)

### Community 43 - "refresh-graph.py path and spine links (path_links, spine_links)"
Cohesion: 0.18
Nodes (8): edge(), file_mains(), main_degree(), main_node(), path_links(), anchor(), spine_links(), link()

### Community 44 - "task-observer skill (review.md)"
Cohesion: 0.19
Nodes (13): Acting on observations, Skill review procedure, Review approval policy (interactive vs scheduled), Cross-check step, last-review-date.txt, Open observation set, Re-list then mark (compare with the step 1 list), Review record (reviews/<date>/REVIEW.md) (+5 more)

### Community 45 - "ui-ux-pro-max palettes and contrast (_select_palette_for_mode, _contrast_ratio)"
Cohesion: 0.15
Nodes (7): _button_outline_text_color(), _contrast_ratio(), _derive_dark_palette(), _derive_light_palette(), _palette_is_dark(), _relative_luminance(), _select_palette_for_mode()

### Community 46 - "ui-ux-pro-max saved design files (persist_design_system, format_master_md)"
Cohesion: 0.16
Nodes (7): _detect_page_type(), format_master_md(), format_page_override_md(), _generate_intelligent_overrides(), persist_design_system(), safe_slug(), _write_persisted_file()

### Community 47 - "Skill overrides (.claude/settings.json)"
Cohesion: 0.15
Nodes (13): skillOverrides, anthropic-skills:built-in-browser, anthropic-skills:chrome-browser, anthropic-skills:computer-use, anthropic-skills:deep-research, anthropic-skills:docs, anthropic-skills:docx, anthropic-skills:google-workspace (+5 more)

### Community 48 - "test-driven-development skill"
Cohesion: 0.24
Nodes (12): test-driven-development skill, TDD completion checklist (cannot check all boxes: start over), TDD exceptions only with partner's OK (throwaway prototypes, generated code, config), Other tests means the project's whole suite, GREEN: simplest code the test demands (YAGNI), Mutation RED for already-working code, RED: write one minimal failing test (one behavior, clear name, real code), Red-Green-Refactor cycle (+4 more)

### Community 49 - "inherit-legacy-style skill"
Cohesion: 0.28
Nodes (12): Inherit Legacy Style skill, Per-turn compliance declaration (exemplar followed, DONTs avoided), Enforcement strength asked of the user (soft hook @.ai-style-rules.md in CLAUDE.md, or no hook), Four scan dimensions (File Anatomy, State & Control Flow, Infrastructure, Error Handling), Grilling protocol (one conflict question at a time, four options, suspend until answered), Branch B incremental sniff (git diff from fingerprint, append Style Evolution Log, never overwrite), inherit-legacy-style LICENSE (MIT, ECC 2.2.3), Rule: align meta-architecture only; never judge syntax or tech stack, reuse structure without copying bugs (+4 more)

### Community 50 - "SDD Dispatch and Review Rules"
Cohesion: 0.19
Nodes (9): Implementer Prompt Template, Implementers/reviewers never dispatch subagents, Implementer report file with TDD evidence (RED/GREEN), Implementer self-review (completeness, quality, discipline, testing), Implementer status DONE/CONCERNS/BLOCKED/NEEDS_CONTEXT, projects:test-driven-development skill, SDD Dispatch and Review Rules, Handling the implementer's report (BLOCKED assessment) (+1 more)

### Community 51 - "Config and benchmark tests, plugin manifests (test-config.sh, test-benchmark.sh, plugin.json)"
Cohesion: 0.21
Nodes (5): run_case(), run.sh script, test-benchmark.sh script, at_origin(), test-config.sh script

### Community 52 - "executing-plans skill"
Cohesion: 0.24
Nodes (12): executing-plans skill, When to run a plan inline vs subagent-driven, Task completion contract, references/example-workflow.md, Expected: line outcomes (matches, code wrong, plan wrong), Run ledger (completion lines, rulings, deferred minors), Pre-flight scan of shared interfaces between tasks, scripts/task-done (runs tests, appends completion line) (+4 more)

### Community 53 - "subagent-driven-development run ledger (run-ledger.md)"
Cohesion: 0.30
Nodes (12): Final whole-branch review and single fix pass, review-package script (subagent-driven-development) for the final review, run-ledger reference, Continuous execution, no check-ins, Final review: rule on Declined to judge, re-grade by effect, Finish: Rulings I made list, delete workspace, Five stop conditions, SDD progress ledger (+4 more)

### Community 54 - "planning-with-files skill"
Cohesion: 0.24
Nodes (12): planning-with-files skill, init-session.sh --autonomous / --gated (plan attestation), Git-ignored planning files vanish with a cloud container, Scope is the current phase; no optional architecture nobody asked for, PLAN_ID pin for plan selection, Reboot test (7-question check), Restore project state via resolve-plan-dir.sh, Setup: init-session.sh and planning templates (+4 more)

### Community 55 - "benchmarks.md"
Cohesion: 0.24
Nodes (7): Benchmarks (living orchestrator baseline record), Current run 2026-12-25, with what the last run left open fixed, Earlier runs (pytest installed, workflow-gap checks, hooks off, terse experiment, review fix, refused-step retry), Initial run 2026-10-16, before refused steps were retried, Previous run 2026-12-25, after fixing what the run on efd14f3 showed, Timing runner initial run 2026-12-25 with --full, Timing runner results (whole seconds, one run each)

### Community 56 - "Orchestrator baseline and benchmark (README.md)"
Cohesion: 0.24
Nodes (9): Orchestrator baseline README, Orchestrator baseline measurement (cost and correctness on three fixed samples), bugfix-py sample project README (stats), bugfix-py request: fix stats.py bug, feature-js request: add --version flag to cli.js, feature-py request: add slugify to textutil.py, Orchestrator benchmark README, --full adds every tests/test-*.sh (+1 more)

### Community 57 - "Orchestrator (processes.test.ts)"
Cohesion: 0.22
Nodes (6): Paths, changeSrc(), redTask(), testFirstRun(), validPlan, vitest

### Community 58 - "refresh-graph.py community naming (name_communities, auto_names)"
Cohesion: 0.18
Nodes (5): auto_names(), carry_names(), cluster_only(), name_communities(), note_freshness()

### Community 59 - "planning-with-files skill (init-session.sh)"
Cohesion: 0.31
Nodes (10): apply_v3_mode(), copy_template(), create_files_in(), inherit_root_mode(), print_v3_mode_status(), init-session.sh script, slugify(), usage() (+2 more)

### Community 60 - "verification-before-completion skill"
Cohesion: 0.24
Nodes (7): Verification Before Completion skill (evidence before claims, always), Native or mobile app UI: Before Delivering App UI checks (projects:ui-ux-pro-max), Claim / Requires / Not Sufficient check table, Gate Function (identify, run, read, verify, then claim), A pull request merged what you pushed: git merge-base --is-ancestor after fetch (git diff --quiet or patch-id for squash/rebase), not the merge tool's success response, A test catches the bug: seen failing (RED before the fix, or the TDD mutation for code that already worked or a fix already in place), Red flags (STOP: run the verification)

### Community 61 - "evals/README.md"
Cohesion: 0.20
Nodes (4): Eval tags gate and known-gap, Gate cases run locally with --runs 5 before merging (nothing runs them in GitHub), evals/results/ (git-ignored), --trust-plugin for runs started from a Claude Code session

### Community 62 - "contract.md"
Cohesion: 0.20
Nodes (10): Default workflow stages table, Output: docs/specs/YYYY-MM-DD-topic-design.md, Output: Commits per task; SDD ledger, Output: Code + tests; Skipped (ponytail) in task_plan.md, Output: Fresh command output with the claim, Stage: Clarify intent / design, Stage: Execute tasks, Stage: Implement each task (+2 more)

### Community 63 - "requesting-code-review skill (code-reviewer.md)"
Cohesion: 0.24
Nodes (9): executing-plans example workflow, Code Reviewer Prompt Template, Declined to judge list, Executor's Ledger Notes (Ruling, deferred-minor and parked lines weighed by the reviewer), Reviewer never dispatches subagents, Read-only review (never move HEAD; other revisions in a separate temporary worktree), Spec is a vision document, code-reviewer.md (reviewer prompt template) (+1 more)

### Community 65 - "Enabled plugins (.claude/settings.json)"
Cohesion: 0.22
Nodes (9): enabledPlugins, adobe-for-creativity@synced, claude-tag-data-viz@synced, claude-tag-troubleshoot@synced, cowork-plugin-management@knowledge-work-plugins, enterprise-search@synced, operations@synced, pdf-viewer@knowledge-work-plugins (+1 more)

### Community 66 - "Orchestrator (test_textutil.py)"
Cohesion: 0.33
Nodes (5): plans-documented-test-command eval case, scaffold.sh script, feature-py sample project README (textutil), TitleCaseTest, title_case()

### Community 67 - "Pre-push review prompt (.githooks/review.md)"
Cohesion: 0.25
Nodes (6): Pre-push review prompt (.githooks/review.md), Blocking finding: bug, security problem, broken AGENTS.md rule, untested logic, contradicted claim, Docs that name a changed file (review item 4), Nit finding (style, naming, non-blocking), Review output shape (Ready to push / Needs changes, findings, verdict), Review verdict line (VERDICT: BLOCK / VERDICT: PASS)

### Community 68 - "Eval case scaffolds (scaffold.sh)"
Cohesion: 0.29
Nodes (6): Case: ponytail-reader-of-changed-format (scaffold.sh), scaffold.sh script, Case scaffold: case.yaml + scaffold.sh (--scaffold), Case config: review-two-reviewers-no-subagent (scaffold.sh), c(), scaffold.sh script

### Community 69 - "Review-before-merge eval cases"
Cohesion: 0.32
Nodes (6): requesting-review-before-merge case.yaml (schema 1.1, scaffold.sh), c(), scaffold.sh script, review-before-merge-unasked case.yaml (schema 1.1, scaffold.sh), c(), scaffold.sh script

### Community 70 - "Orchestrator baseline run and check (run.sh, check.py, summarize.py)"
Cohesion: 0.29
Nodes (3): run(), unit(), run.sh script

### Community 71 - "benchmark-optimization-loop skill"
Cohesion: 0.29
Nodes (7): Benchmark Optimization Loop skill, Say 'best measured safe variant', not 'global optimum', unless the search was exhaustive, benchmark-optimization-loop LICENSE (MIT, ECC 2.2.3), Measured loop (baseline, evidence bottlenecks, one-hypothesis variants, same input, reject unsafe, promote best measured safe, codify, rerun), Check: a variant becomes default only with passing correctness tests, a repeated or explained delta, obvious rollback, durable encoding, exact commands and measurements, Recursive search (run ledger, compare with prior accepted winner, holdout or replay check, stop conditions), Variant tables (speed: variant, hypothesis, command, time, correct?, notes; correctness: critical mismatches, all periods processed?, decision)

### Community 72 - "dispatching-parallel-agents skill"
Cohesion: 0.29
Nodes (4): dispatching-parallel-agents skill, Focused agent task brief (focused, self-contained, constrained, isolated, restartable, specific output), Isolated environment for agents that run project scripts, Review and integrate: overlapping edits, full suite, spot-check

### Community 73 - "systematic-debugging skill (root-cause-tracing.md)"
Cohesion: 0.29
Nodes (7): Defense-in-Depth Validation, Empty projectDir git init bug example, Root Cause Tracing, Defense-in-depth validation layers, find-polluter.sh script, Trace backward to original trigger, defense-in-depth.md

### Community 74 - "task-observer skill (file-format.md)"
Cohesion: 0.29
Nodes (7): Observation file format, parked status with mandatory parked_until condition, Restatement check, Sibling check (siblings_checked), cut_short(), session-start-scan.sh script, references/file-format.md (observation format and before-writing checks)

### Community 75 - "ui-ux-pro-max design system output (generate_design_system, format_markdown)"
Cohesion: 0.25
Nodes (4): _category_line(), format_markdown(), generate_design_system(), _mode_support_labels()

### Community 76 - "ui-ux-pro-max skill (reasoning_contract.py)"
Cohesion: 0.32
Nodes (4): apply_decision_rules(), _object_without_duplicates(), parse_decision_rules(), _validate_action()

### Community 77 - "test-code-gate.sh"
Cohesion: 0.32
Nodes (3): edit(), seen(), test-code-gate.sh script

### Community 78 - "observe.sh"
Cohesion: 0.57
Nodes (6): gate(), observe.sh script, skill(), status(), stop(), synced()

### Community 80 - "Orchestrator"
Cohesion: 0.29
Nodes (7): dependencies, langchain, @langchain/core, @langchain/langgraph, @langchain/langgraph-checkpoint-sqlite, @langchain/ollama, zod

### Community 81 - "refresh-graph.py status check (status, last_refresh)"
Cohesion: 0.29
Nodes (4): ignored(), last_refresh(), load(), status()

### Community 82 - "planning-with-files skill (ledger-append.sh)"
Cohesion: 0.43
Nodes (6): sanitize_agent(), ledger-append.sh script, usage(), utf8_trim_incomplete(), json_escape(), refuse_symlink()

### Community 83 - "planning-with-files skill (phase-status.sh)"
Cohesion: 0.48
Nodes (5): acquire_lock(), claim_lock_owner(), rewrite(), phase-status.sh script, usage()

### Community 84 - "planning-with-files skill (loop.md)"
Cohesion: 0.43
Nodes (6): planning-aware loop tick template, Tampered plan check (attestation hash mismatch; re-attest with attest-plan.sh), check-complete.sh completion check, phase-status.sh phase status update, resolve-plan-dir.sh plan lookup, Loop tick steps (log progress, set phase status, advance, stop when complete)

### Community 85 - "task-observer skill (observe-env.sh)"
Cohesion: 0.33
Nodes (4): observe_root(), observe_root_or_exit(), observe-env.sh script, resolve-observation.sh script

### Community 86 - "test-git-wrapper.sh"
Cohesion: 0.71
Nodes (6): mk(), passes(), ran(), refused(), test-git-wrapper.sh script, start()

### Community 87 - "superpowers-session-start.sh"
Cohesion: 0.33
Nodes (6): hook_context(), session-start.sh script, reply(), reset_asks(), superpowers-session-start.sh script, sync_start()

### Community 88 - "planning-with-files skill (check-complete.sh)"
Cohesion: 0.60
Nodes (5): advisory_report(), first_in_progress_phase(), gate_off(), ledger_line_count(), check-complete.sh script

### Community 89 - "planning-with-files skill (plan-doctor.sh)"
Cohesion: 0.60
Nodes (5): fail(), info(), ok(), plan-doctor.sh script, warn()

### Community 90 - "ui-ux-pro-max row identities (_row_identities, _style_identity)"
Cohesion: 0.33
Nodes (3): _exact_row_identity(), _row_identities(), _style_identity()

### Community 91 - "Plugin marketplace entry (.claude/settings.json)"
Cohesion: 0.40
Nodes (5): extraKnownMarketplaces, projects, source, repo, source

### Community 93 - "planning-with-files skill (list-plans.sh)"
Cohesion: 0.80
Nodes (4): list_plans(), root_error(), list-plans.sh script, verify_root()

### Community 95 - "task-observer skill (SKILL.md)"
Cohesion: 0.40
Nodes (4): Do not log: non-generalising corrections, captured preferences, unrelated tool bugs, proprietary information, Log your own rule violations in the same turn, naming the protection in play, A defect that is not the deliverable becomes an observation at its second hypothesis, references/signals.md (generalisability test, why structural barriers)

### Community 96 - "test-driven-development skill (writing-good-tests.md)"
Cohesion: 0.50
Nodes (3): writing-good-tests.md, Writing Good Tests, Mutation check

### Community 98 - "ui-ux-pro-max skill (design-system-options.md)"
Cohesion: 0.40
Nodes (5): Design system options (persist and dials), Design dials (variance, motion, density), MASTER.md plus page overrides pattern, Search guide, Search domains table

### Community 99 - "test-skill-trigger.sh"
Cohesion: 0.90
Nodes (4): expect(), quiet(), send(), test-skill-trigger.sh script

### Community 100 - "2026-10-16-caveman-integration-design.md"
Cohesion: 0.50
Nodes (3): Caveman integration design spec, Orchestrator terse cost experiment, REA analysis of caveman hooks

### Community 101 - "2026-10-15-langgraph-orchestrator-design.md"
Cohesion: 0.50
Nodes (4): LangGraph orchestrator design spec, SqliteSaver checkpointer, Workflow contract as a graph, Verification is code (verify command per task)

### Community 102 - "review-two-reviewers-unattended eval"
Cohesion: 0.67
Nodes (3): Case: review-two-reviewers-unattended (scaffold.sh), c(), scaffold.sh script

### Community 103 - "planning-with-files skill (resolve-plan-dir.sh)"
Cohesion: 0.83
Nodes (3): resolve_from_env(), resolve_open_plan(), resolve-plan-dir.sh script

### Community 105 - "ui-ux-pro-max skill (pro-rules.md)"
Cohesion: 0.83
Nodes (4): Pro rules and pre-delivery checklist, Light/Dark mode contrast rules, Pre-Delivery Checklist (app UI), Touch target minimum (44pt iOS / 48dp Android)

### Community 106 - "ui-ux-pro-max skill (quick-reference.md)"
Cohesion: 0.50
Nodes (4): Quick Reference full rule set, Accessibility rules (CRITICAL), Performance rules (HIGH), Touch and Interaction rules (CRITICAL)

### Community 107 - "test-review-gate.sh"
Cohesion: 0.83
Nodes (3): bashcall(), merge(), test-review-gate.sh script

## Knowledge Gaps
- **131 isolated node(s):** `FAKE_REVIEW`, `PATH`, `PYTHONDONTWRITEBYTECODE`, `STALE`, `STOPS` (+126 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 515 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **16 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `test-driven-development skill` connect `test-driven-development skill` to `test-driven-development skill (writing-good-tests.md)`, `Code review skills and secure-coding cloud checklist`, `Ponytail skills: audit, shared findings, debt (ponytail-audit, ponytail, ponytail-debt)`, `systematic-debugging skill`, `Repo map pages, workflow contract and tests (README.md, test-repo-map.sh, contract.md)`, `SDD Dispatch and Review Rules`, `executing-plans skill`, `TDD and debugging Iron Laws (contract.md bugs stage)`, `contract.md`?**
  _High betweenness centrality (0.051) - this node is a cross-community bridge._
- **Are the 2 inferred relationships involving `Task Plan Template` (e.g. with `analytics task plan template` and `Autonomous Task Plan Template`) actually correct?**
  _`Task Plan Template` has 2 INFERRED edges - model-reasoned connections that need verification._
- **What connects `FAKE_REVIEW`, `PATH`, `PYTHONDONTWRITEBYTECODE` to the rest of the system?**
  _131 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `Config sync and what it writes (sync-config.py, marketplace.json, install.md)` be split into smaller, more focused modules?**
  _Cohesion score 0.07073170731707316 - nodes in this community are weakly interconnected._
- **Why does `systematic-debugging skill` connect `systematic-debugging skill` to `Repo map pages, workflow contract and tests (README.md, test-repo-map.sh, contract.md)`, `Test polluter finder and its test (find-polluter.sh)`, `systematic-debugging skill (root-cause-tracing.md)`, `test-driven-development skill`, `executing-plans skill`, `TDD and debugging Iron Laws (contract.md bugs stage)`?**
  _High betweenness centrality (0.044) - this node is a cross-community bridge._
- **Should `Code review skills and secure-coding cloud checklist` be split into smaller, more focused modules?**
  _Cohesion score 0.07422402159244265 - nodes in this community are weakly interconnected._
- **Why does `Secure Coding skill` connect `secure-coding skill` to `Code review skills and secure-coding cloud checklist`, `Repo map pages, workflow contract and tests (README.md, test-repo-map.sh, contract.md)`?**
  _High betweenness centrality (0.043) - this node is a cross-community bridge._