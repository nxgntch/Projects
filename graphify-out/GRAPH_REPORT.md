# Graph Report - Projects  (2026-12-25)

## Corpus Check
- cluster-only mode — file stats not available

## Summary
- 1530 nodes · 2931 edges · 112 communities (96 shown, 16 thin omitted)
- Extraction: 96% EXTRACTED · 4% INFERRED · 0% AMBIGUOUS · INFERRED: 104 edges (avg confidence: 0.8)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `668f09d4`
- Check it: `python3 scripts/refresh-graph.py status`; refresh it: `python3 scripts/refresh-graph.py prepare` (README.md, section Using it with graphify). `graphify update .` marks changed docs current without re-reading them.

## Community Hubs (Navigation)
- refresh-graph.py finish, naming and merge checks
- UI/UX search data (CSV), search.py and test-ui-ux.sh
- lib.bash
- secure-coding and using-git-worktrees skills
- ui-ux-pro-max terminal box and markdown output (format_ascii_box, format_markdown)
- ui-ux-pro-max skill
- Config and planning hooks (config.json, README.md, plan-inject.sh, stop.sh)
- writing-plans skill
- task-observer skill
- Commit and push gates (verify-gate, pre-commit, pre-push)
- sync-config.py
- Orchestrator config and graph tests
- repo-map.py
- ui-ux-pro-max skill (design_system.py)
- Orchestrator Workers and Tools
- Orchestrator Graph and Types
- Pre-push review sized by change (test-pre-push.sh, re-review.md)
- subagent-driven-development skill (SKILL.md)
- Repo map and code graph pages (repo-map.html, test-repo-map.sh, AGENTS.md)
- Hook helpers (json.sh)
- brainstorming and executing-plans skills
- planning-with-files skill (plan-paths.sh, ledger-append.sh)
- Docs index and dated design specs (docs/README.md)
- Orchestrator (package.json, processes test)
- Orchestrator TypeScript Config
- ui-ux-pro-max skill (core.py)
- test-driven-development skill
- test-config.sh, test-session-start.sh and orchestrator benchmark runs
- observe-sync.sh
- Orchestrator (tools.ts)
- Orchestrator (cli.ts)
- settings.md
- git wrapper (hooks/git-wrapper), plans-dir and ledger tests
- requesting-code-review skill
- Orchestrator (greet.js)
- inherit-legacy-style skill
- planning-with-files skill
- ui-ux-pro-max light and dark palettes (design_system.py)
- design_system.py persistence (persist_design_system)
- settings.json
- settings.json skill overrides
- SDD and executing-plans scripts (sdd-workspace, task-start, task-done)
- Session-start hooks (superpowers-session-start.sh, observe.sh)
- SDD Dispatch and Review Rules
- task-observer skill (review.md)
- contract.md
- systematic-debugging skill
- benchmarks.md
- Orchestrator baseline and benchmark (README.md)
- Orchestrator (processes.test.ts)
- requesting-code-review skill (code-reviewer.md)
- ponytail-audit skill
- task-observer skill (observe-env.sh)
- verification-before-completion skill
- test-observer.sh
- evals/README.md
- test-drift.sh, md-links.py and test-orchestrator.sh
- benchmark-optimization-loop skill
- executing-plans skill
- finishing-a-development-branch skill
- terse skill
- enabledPlugins
- Orchestrator (test_textutil.py)
- planning-with-files skill (attest-plan.sh)
- planning-with-files skill (init-session.sh)
- ponytail-review skill (findings.md)
- using-superpowers skill
- subagent-driven-development run ledger (run-ledger.md)
- Pre-push review prompt (.githooks/review.md)
- marketplace.json
- Eval case scaffolds (scaffold.sh)
- Review-before-merge eval cases
- Orchestrator (check.py)
- dispatching-parallel-agents skill
- ponytail-debt skill
- ponytail skill
- task-observer skill (file-format.md)
- ui-ux-pro-max skill (reasoning_contract.py)
- test-dated-specs.sh
- ponytail-review skill (SKILL.md)
- Orchestrator (test_stats.py)
- Orchestrator
- planning-with-files skill (phase-status.sh)
- planning-with-files skill (loop.md)
- test-plan-dir.sh
- planning-with-files skill (check-complete.sh)
- planning-with-files skill (plan-doctor.sh)
- receiving-code-review skill
- source
- install.md
- systematic-debugging skill (defense-in-depth.md)
- planning-with-files skill (list-plans.sh)
- systematic-debugging skill (root-cause-tracing.md)
- task-observer skill (signals.md)
- ui-ux-pro-max skill (design-system-options.md)
- 2026-10-16-caveman-integration-design.md
- 2026-10-15-langgraph-orchestrator-design.md
- review-two-reviewers-unattended eval
- Iron Laws: failing test first, root cause first
- planning-with-files skill (resolve-plan-dir.sh)
- find-polluter.sh and its test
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
- test-single-copy.sh

## God Nodes (most connected - your core abstractions)
1. `task-observer SKILL` - 46 edges
2. `Writing Plans skill` - 39 edges
3. `planning-with-files skill` - 30 edges
4. `subagent-driven-development skill` - 28 edges
5. `Task Plan Template` - 28 edges
6. `buildGraph()` - 27 edges
7. `test-driven-development skill` - 23 edges
8. `finish()` - 22 edges
9. `executing-plans skill` - 22 edges
10. `docs/README.md (specs/plans index, historical specs, settings link)` - 21 edges

## Surprising Connections (you probably didn't know these)
- `Code graph (optional) rule` --semantically_similar_to--> `graphify affected lookup plus grep`  [INFERRED] [semantically similar]
  hooks/contract.md → skills/writing-plans/SKILL.md
- `requesting-review-before-merge case.yaml (schema 1.1, scaffold.sh)` --references--> `Requesting Code Review Skill`  [INFERRED]
  evals/requesting-review-before-merge/case.yaml → skills/requesting-code-review/SKILL.md
- `Re-review prompt` --references--> `.githooks/review.md`  [INFERRED]
  .githooks/re-review.md → docs/specs/2026-12-18-review-cost-by-size-design.md
- `Builder check prompt` --semantically_similar_to--> `Conflict scan table before Task 1`  [INFERRED] [semantically similar]
  skills/brainstorming/builder-check-prompt.md → skills/subagent-driven-development/SKILL.md
- `executing-plans example workflow` --semantically_similar_to--> `SDD Example Workflow`  [INFERRED] [semantically similar]
  skills/executing-plans/references/example-workflow.md → skills/subagent-driven-development/references/example-workflow.md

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

## Communities (112 total, 16 thin omitted)

### Community 0 - "refresh-graph.py finish, naming and merge checks"
Cohesion: 0.05
Nodes (35): auto_names(), carry_names(), clean(), cluster_only(), dangling(), edge(), extraction_prompt(), file_mains() (+27 more)

### Community 1 - "UI/UX search data (CSV), search.py and test-ui-ux.sh"
Cohesion: 0.06
Nodes (18): format_output(), Rule 4: a handed-over design states its accessibility numbers, Design system generation (--design-system), ui-ux-pro-max upstream (Next Level Builder), Pre-delivery checklists (app UI pro-rules, web UI --design-system), Rule categories by priority (10), Query contract: one intent, 2-5 terms, retry once, never persist unverified output, scripts/search.py design search tool (+10 more)

### Community 2 - "lib.bash"
Cohesion: 0.06
Nodes (32): lib.bash script, default_of(), defaults(), exits(), fail(), finish_plan(), get(), GIT_AUTHOR_EMAIL (+24 more)

### Community 3 - "secure-coding and using-git-worktrees skills"
Cohesion: 0.06
Nodes (22): Step 2: detect environment (GIT_DIR vs GIT_COMMON picks menu and cleanup), Cloud & Infrastructure Security checklist, Backup and disaster recovery (automated backups, point-in-time recovery, deletion protection, RPO/RTO), CI/CD pipeline security (minimal permissions, OIDC, secret scanning, dependency audit, npm ci), Cloudflare and CDN security (security headers, WAF with OWASP rules, rate limiting, bot and DDoS protection), IAM least privilege, MFA for privileged accounts, roles over long-lived credentials, Logging and monitoring (security events without sensitive data, 90+ day retention, alerts), Common cloud misconfigurations (public S3 bucket, publicly accessible RDS) (+14 more)

### Community 4 - "ui-ux-pro-max terminal box and markdown output (format_ascii_box, format_markdown)"
Cohesion: 0.08
Nodes (23): ansi_ljust(), _category_line(), _char_display_width(), display_width(), format_ascii_box(), add_wrapped(), wrap_text(), format_markdown() (+15 more)

### Community 5 - "ui-ux-pro-max skill"
Cohesion: 0.07
Nodes (22): _contains_phrase(), detect_domain(), _domain_keywords(), _exact_stack_identifier(), _legacy_successor_guidance(), _load_csv(), _load_product_keywords(), _load_rows_or_empty() (+14 more)

### Community 6 - "Config and planning hooks (config.json, README.md, plan-inject.sh, stop.sh)"
Cohesion: 0.13
Nodes (12): code-gate.sh script, plan-inject.sh script, planning-env.sh script, post-tool-use.sh script, review-gate.sh script, skill-trigger.sh script, stop.sh script, plan-summary.sh script (+4 more)

### Community 7 - "writing-plans skill"
Cohesion: 0.07
Nodes (26): plans-flagged-task-asks case.yaml (schema 1.1, scaffold.sh), Output: docs/plans/YYYY-MM-DD-feature-name.md, Stage: Implementation plan, task_plan.md, findings.md, progress.md planning files, Writing Plans skill, Assertions check, Containment check, Documented test command rule (+18 more)

### Community 8 - "task-observer skill"
Cohesion: 0.07
Nodes (29): Output: Observation log files, Stage: Any multi-step task, task-observer SKILL, references/acting.md (partly applied entries, where changes go), Checkpoints are writes (checkpoint.sh), Do not log: non-generalising corrections, captured preferences, unrelated tool bugs, proprietary information, findings.md holds task facts; the observation log holds how a skill worked, Log and defer principle (+21 more)

### Community 9 - "Commit and push gates (verify-gate, pre-commit, pre-push)"
Cohesion: 0.11
Nodes (17): run_tests(), run-tests.sh script, api_commit(), LC_ALL, verify-gate.sh script, api(), hrun(), busy() (+9 more)

### Community 10 - "sync-config.py"
Cohesion: 0.12
Nodes (16): as_json(), bump(), hooks_json(), lines(), load(), main(), marks(), paths() (+8 more)

### Community 11 - "Orchestrator config and graph tests"
Cohesion: 0.10
Nodes (18): cfg, parsePaths(), parsePlugin(), parseSettings(), Plugin, repo, skillNames(), { skillsDir } (+10 more)

### Community 12 - "repo-map.py"
Cohesion: 0.13
Nodes (14): data(), files(), frontmatter(), git(), graph_nodes(), header(), integrity(), main() (+6 more)

### Community 13 - "ui-ux-pro-max skill (design_system.py)"
Cohesion: 0.10
Nodes (7): DesignSystemGenerator, _filter_anti_patterns_for_mode(), generate_design_system(), _identity_lookup(), _pattern_is_landing(), _resolve_dial(), _style_is_blur_heavy()

### Community 14 - "Orchestrator Workers and Tools"
Cohesion: 0.15
Nodes (22): skillPrompt(), Observation, Plan, bound(), changes(), oneLine(), shell(), Ask (+14 more)

### Community 15 - "Orchestrator Graph and Types"
Cohesion: 0.16
Nodes (16): allChecks(), Answer, buildGraph(), Deps, head(), marker(), need(), noCode() (+8 more)

### Community 16 - "Pre-push review sized by change (test-pre-push.sh, re-review.md)"
Cohesion: 0.15
Nodes (13): config/config.json, Reviews scaled by change size - Design, review config section, Whole-branch size measure, Re-review prompt, .githooks/review.md, block(), FAKE_REVIEW (+5 more)

### Community 17 - "subagent-driven-development skill (SKILL.md)"
Cohesion: 0.13
Nodes (16): Pre-flight scan of shared interfaces between tasks, Scoped Re-Review Prompt Template, Task reviewer inputs: template, brief, report, review package, SDD Example Workflow, SDD Fix Loop, Fix-loop breaker after round 3 (stop 4), Scoped re-review per fix round, subagent-driven-development skill (+8 more)

### Community 18 - "Repo map and code graph pages (repo-map.html, test-repo-map.sh, AGENTS.md)"
Cohesion: 0.20
Nodes (7): hooks/contract.md workflow contract, default_agent, instructions, $schema, snapshot, test-refresh-graph.sh script, test-repo-map.sh script

### Community 19 - "Hook helpers (json.sh)"
Cohesion: 0.15
Nodes (14): deny_tool(), gate_asked(), gate_deny(), gh_writes(), hook_files(), hooks_state(), input_sid(), input_transcript() (+6 more)

### Community 20 - "brainstorming and executing-plans skills"
Cohesion: 0.11
Nodes (17): Builder check prompt, brainstorming skill, Builder check by fresh subagent, builder-check-prompt.md, Conversation: one question per message, get them describing, First message: skip offer plus one open question, First: what do you actually know, graphify-out/GRAPH_REPORT.md (read before recon) (+9 more)

### Community 21 - "planning-with-files skill (plan-paths.sh, ledger-append.sh)"
Cohesion: 0.16
Nodes (14): sanitize_agent(), ledger-append.sh script, usage(), utf8_trim_incomplete(), canonicalize(), is_windowsapps_path(), is_within_root(), json_escape() (+6 more)

### Community 22 - "Docs index and dated design specs (docs/README.md)"
Cohesion: 0.11
Nodes (14): docs/README.md (specs/plans index, historical specs, settings link), Historical specs (dated design records; not living docs), docs/plans/ (implementation plans, git-ignored), settings.md (generated from config/config.json), docs/specs/ (dated design specs, committed), Central config design spec, Skill format standard design spec, Inventory, map, compare method (+6 more)

### Community 23 - "Orchestrator (package.json, processes test)"
Cohesion: 0.11
Nodes (18): devDependencies, @types/node, typescript, vitest, engines, node, name, private (+10 more)

### Community 24 - "Orchestrator TypeScript Config"
Cohesion: 0.11
Nodes (18): compilerOptions, allowImportingTsExtensions, erasableSyntaxOnly, exactOptionalPropertyTypes, module, noEmit, noFallthroughCasesInSwitch, noImplicitOverride (+10 more)

### Community 25 - "ui-ux-pro-max skill (core.py)"
Cohesion: 0.13
Nodes (5): BM25, _exact_row_identity(), _get_bm25(), _row_identities(), _suggest_identities()

### Community 26 - "test-driven-development skill"
Cohesion: 0.12
Nodes (14): test-driven-development skill, TDD completion checklist (cannot check all boxes: start over), TDD exceptions only with partner's OK (throwaway prototypes, generated code, config), GREEN: simplest code the test demands (YAGNI), Mutation RED for already-working code, RED: write one minimal failing test (one behavior, clear name, real code), Red-Green-Refactor cycle, REFACTOR after green: remove duplication, improve names (+6 more)

### Community 27 - "test-config.sh, test-session-start.sh and orchestrator benchmark runs"
Cohesion: 0.16
Nodes (8): run_case(), run.sh script, test-benchmark.sh script, at_origin(), test-config.sh script, old(), PWF_OBSERVE_REMOTE, test-session-start.sh script

### Community 28 - "observe-sync.sh"
Cohesion: 0.22
Nodes (14): branch(), conflicts(), info_add(), restore_ids(), same_origin(), save_ids(), observe-sync.sh script, warn() (+6 more)

### Community 29 - "Orchestrator (tools.ts)"
Cohesion: 0.23
Nodes (13): skillPath(), hooksFolder(), initObservations(), inside(), makeTools(), observationFile(), real(), script() (+5 more)

### Community 30 - "Orchestrator (cli.ts)"
Cohesion: 0.17
Nodes (14): approve(), ask(), config, graph, Pending, reply(), rl, root (+6 more)

### Community 31 - "settings.md"
Cohesion: 0.22
Nodes (14): Settings (environment variables), PLAN_ID, PLANNING_DISABLED, PWF_GATE_CAP / completion gate, PWF_INJECT / PWF_INJECT_BYTES, PWF_OBSERVE_CLONE, PWF_OBSERVE_REMOTE, PWF_OBSERVE_ROOT (+6 more)

### Community 32 - "git wrapper (hooks/git-wrapper), plans-dir and ledger tests"
Cohesion: 0.20
Nodes (3): scaffold.sh script, test-ledger.sh script, test-plans-dir.sh script

### Community 33 - "requesting-code-review skill"
Cohesion: 0.18
Nodes (13): review-small-change-pre-push-pass case (scaffold.sh), g(), scaffold.sh script, Output: Findings and verdict in reply, Stage: Review (requesting-code-review / ponytail-review), Requesting Code Review Skill, Act on findings with receiving-code-review; fix Critical and Important, BASE_SHA from merge-base, never HEAD~1 (+5 more)

### Community 34 - "Orchestrator (greet.js)"
Cohesion: 0.15
Nodes (11): name, private, scripts, test, version, feature-js sample project README (greet), assert, cli (+3 more)

### Community 35 - "inherit-legacy-style skill"
Cohesion: 0.14
Nodes (13): Inherit Legacy Style skill, Per-turn compliance declaration (exemplar followed, DONTs avoided), Enforcement strength asked of the user (soft hook @.ai-style-rules.md in CLAUDE.md, or no hook), Four scan dimensions (File Anatomy, State & Control Flow, Infrastructure, Error Handling), Grilling protocol (one conflict question at a time, four options, suspend until answered), Branch B incremental sniff (git diff from fingerprint, append Style Evolution Log, never overwrite), inherit-legacy-style LICENSE (MIT, ECC 2.2.3), Rule: align meta-architecture only; never judge syntax or tech stack, reuse structure without copying bugs (+5 more)

### Community 36 - "planning-with-files skill"
Cohesion: 0.16
Nodes (14): planning-with-files skill, init-session.sh --autonomous / --gated (plan attestation), Git-ignored planning files vanish with a cloud container, Scope is the current phase; no optional architecture nobody asked for, PLAN_ID pin for plan selection, Reboot test (7-question check), Restore project state via resolve-plan-dir.sh, Setup: init-session.sh and planning templates (+6 more)

### Community 37 - "ui-ux-pro-max light and dark palettes (design_system.py)"
Cohesion: 0.15
Nodes (7): _button_outline_text_color(), _contrast_ratio(), _derive_dark_palette(), _derive_light_palette(), _palette_is_dark(), _relative_luminance(), _select_palette_for_mode()

### Community 38 - "design_system.py persistence (persist_design_system)"
Cohesion: 0.16
Nodes (7): _detect_page_type(), format_master_md(), format_page_override_md(), _generate_intelligent_overrides(), persist_design_system(), safe_slug(), _write_persisted_file()

### Community 39 - "settings.json"
Cohesion: 0.18
Nodes (11): deniedMcpServers, hooks, SessionStart, permissions, deny, $schema, ran(), run() (+3 more)

### Community 40 - "settings.json skill overrides"
Cohesion: 0.15
Nodes (13): skillOverrides, anthropic-skills:built-in-browser, anthropic-skills:chrome-browser, anthropic-skills:computer-use, anthropic-skills:deep-research, anthropic-skills:docs, anthropic-skills:docx, anthropic-skills:google-workspace (+5 more)

### Community 42 - "Session-start hooks (superpowers-session-start.sh, observe.sh)"
Cohesion: 0.17
Nodes (13): hook_block(), hook_context(), json_true(), observe.sh script, skill(), status(), stop(), synced() (+5 more)

### Community 43 - "SDD Dispatch and Review Rules"
Cohesion: 0.17
Nodes (10): Implementer Prompt Template, Implementers/reviewers never dispatch subagents, Implementer report file with TDD evidence (RED/GREEN), Implementer self-review (completeness, quality, discipline, testing), Implementer status DONE/CONCERNS/BLOCKED/NEEDS_CONTEXT, projects:test-driven-development skill, SDD Dispatch and Review Rules, Handling the implementer's report (BLOCKED assessment) (+2 more)

### Community 44 - "task-observer skill (review.md)"
Cohesion: 0.15
Nodes (12): Acting on observations, Skill review procedure, Cross-check step, last-review-date.txt, Open observation set, Re-list then mark (compare with the step 1 list), Review record (reviews/<date>/REVIEW.md), Staged copy under skill-updates (+4 more)

### Community 45 - "contract.md"
Cohesion: 0.17
Nodes (12): Default workflow stages table, Output: docs/specs/YYYY-MM-DD-topic-design.md, Output: Commits per task; SDD ledger, Output: Code + tests; Skipped (ponytail) in task_plan.md, Output: Fresh command output with the claim, Stage: Clarify intent / design, Stage: Execute tasks, Stage: Implement each task (+4 more)

### Community 46 - "systematic-debugging skill"
Cohesion: 0.18
Nodes (11): Condition-Based Waiting, waitFor polling function, Multi-Component Instrumentation Example, systematic-debugging skill, condition-based-waiting.md, references/multi-component-example.md, When process reveals no root cause, Phase 2: Pattern analysis (+3 more)

### Community 47 - "benchmarks.md"
Cohesion: 0.24
Nodes (7): Benchmarks (living orchestrator baseline record), Current run 2026-12-25, with what the last run left open fixed, Earlier runs (pytest installed, workflow-gap checks, hooks off, terse experiment, review fix, refused-step retry), Initial run 2026-10-16, before refused steps were retried, Previous run 2026-12-25, after fixing what the run on efd14f3 showed, Timing runner initial run 2026-12-25 with --full, Timing runner results (whole seconds, one run each)

### Community 48 - "Orchestrator baseline and benchmark (README.md)"
Cohesion: 0.24
Nodes (9): Orchestrator baseline README, Orchestrator baseline measurement (cost and correctness on three fixed samples), bugfix-py sample project README (stats), bugfix-py request: fix stats.py bug, feature-js request: add --version flag to cli.js, feature-py request: add slugify to textutil.py, Orchestrator benchmark README, --full adds every tests/test-*.sh (+1 more)

### Community 49 - "Orchestrator (processes.test.ts)"
Cohesion: 0.22
Nodes (6): Paths, changeSrc(), redTask(), testFirstRun(), validPlan, vitest

### Community 50 - "requesting-code-review skill (code-reviewer.md)"
Cohesion: 0.20
Nodes (10): executing-plans example workflow, Code Reviewer Prompt Template, Declined to judge list, Executor's Ledger Notes (Ruling, deferred-minor and parked lines weighed by the reviewer), Reviewer never dispatches subagents, Read-only review (never move HEAD; other revisions in a separate temporary worktree), Spec is a vision document, code-reviewer.md (reviewer prompt template) (+2 more)

### Community 51 - "ponytail-audit skill"
Cohesion: 0.18
Nodes (10): ponytail-audit skill, Audit the tip the user means (detached worktree on origin/HEAD), Check: concrete case per finding, grep before calling code unused, graphify-out GRAPH_REPORT and graph.json, Look for: bug, risk, scale, missing test, speed, lean, Map first: scope, graph report, load assumption, Missing test: one good test, not coverage, Rule: one-shot report, changes no code (+2 more)

### Community 52 - "task-observer skill (observe-env.sh)"
Cohesion: 0.22
Nodes (6): checkpoint.sh script, observe_root(), observe_root_or_exit(), observe-env.sh script, resolve-observation.sh script, skill-load.sh script

### Community 53 - "verification-before-completion skill"
Cohesion: 0.24
Nodes (7): Verification Before Completion skill (evidence before claims, always), Native or mobile app UI: Before Delivering App UI checks (projects:ui-ux-pro-max), Claim / Requires / Not Sufficient check table, Gate Function (identify, run, read, verify, then claim), A pull request merged what you pushed: git merge-base --is-ancestor after fetch (git diff --quiet or patch-id for squash/rebase), not the merge tool's success response, A test catches the bug: seen failing (RED before the fix, or the TDD mutation for code that already worked or a fix already in place), Red flags (STOP: run the verification)

### Community 54 - "test-observer.sh"
Cohesion: 0.33
Nodes (10): ago(), due(), loaded(), mklog(), PWF_OBSERVE_ROOT, test-observer.sh script, sk(), stopin() (+2 more)

### Community 55 - "evals/README.md"
Cohesion: 0.20
Nodes (4): Eval tags gate and known-gap, Gate cases run locally with --runs 5 before merging (nothing runs them in GitHub), evals/results/ (git-ignored), --trust-plugin for runs started from a Claude Code session

### Community 56 - "test-drift.sh, md-links.py and test-orchestrator.sh"
Cohesion: 0.27
Nodes (4): test-drift.sh script, skill_format(), skill_fx(), test-orchestrator.sh script

### Community 57 - "benchmark-optimization-loop skill"
Cohesion: 0.20
Nodes (8): Benchmark Optimization Loop skill, Say 'best measured safe variant', not 'global optimum', unless the search was exhaustive, benchmark-optimization-loop LICENSE (MIT, ECC 2.2.3), Measured loop (baseline, evidence bottlenecks, one-hypothesis variants, same input, reject unsafe, promote best measured safe, codify, rerun), Check: a variant becomes default only with passing correctness tests, a repeated or explained delta, obvious rollback, durable encoding, exact commands and measurements, Recursive search (run ledger, compare with prior accepted winner, holdout or replay check, stop conditions), Variant tables (speed: variant, hypothesis, command, time, correct?, notes; correctness: critical mismatches, all periods processed?, decision), Phase 1: Root cause investigation

### Community 58 - "executing-plans skill"
Cohesion: 0.20
Nodes (9): executing-plans skill, When to run a plan inline vs subagent-driven, references/example-workflow.md, Expected: line outcomes (matches, code wrong, plan wrong), Final whole-branch review and single fix pass, Run ledger (completion lines, rulings, deferred minors), review-package script (subagent-driven-development) for the final review, scripts/task-done (runs tests, appends completion line) (+1 more)

### Community 59 - "finishing-a-development-branch skill"
Cohesion: 0.20
Nodes (8): finishing-a-development-branch skill, Step 3: confirm base branch, Detached HEAD reduced menu (PR or keep, no merge), Typed discard confirmation, Step 5: execute choice (merge locally, push PR, keep), Pre-removal ignored-files listing (git status --porcelain --ignored), Integration menu (merge, PR, keep), Merged-result test gate before branch deletion

### Community 61 - "enabledPlugins"
Cohesion: 0.22
Nodes (9): enabledPlugins, adobe-for-creativity@synced, claude-tag-data-viz@synced, claude-tag-troubleshoot@synced, cowork-plugin-management@knowledge-work-plugins, enterprise-search@synced, operations@synced, pdf-viewer@knowledge-work-plugins (+1 more)

### Community 62 - "Orchestrator (test_textutil.py)"
Cohesion: 0.33
Nodes (5): plans-documented-test-command eval case, scaffold.sh script, feature-py sample project README (textutil), TitleCaseTest, title_case()

### Community 63 - "planning-with-files skill (attest-plan.sh)"
Cohesion: 0.33
Nodes (8): resolve_from_slug_cwd(), resolve_plan_file(), attest-plan.sh script, usage_error(), attestation_path(), plan_sha256(), pwf_project_root(), slug_is_valid()

### Community 64 - "planning-with-files skill (init-session.sh)"
Cohesion: 0.42
Nodes (8): apply_v3_mode(), copy_template(), create_files_in(), inherit_root_mode(), print_v3_mode_status(), init-session.sh script, slugify(), usage()

### Community 65 - "ponytail-review skill (findings.md)"
Cohesion: 0.22
Nodes (7): Findings (shared ponytail-review and ponytail-audit text), Check: concrete case, grep before unused, measured speed claims, smallest fix, Speed in agent-instruction repos: context cost, Dead code: a value accepted and written but overwritten or deleted later in the same run, Look for: bug, risk, scale, speed, lean, Orders land on the wrong day example, Output: plain English, three severity groups, numbered four-part finding

### Community 66 - "using-superpowers skill"
Cohesion: 0.28
Nodes (8): Not inline: reviewer subagent keeps coordinator context free, Claude Code tool notes, Nested orchestrator subagent for SDD, Codex tool notes, Codex App finishing (Create branch, Hand off to local), Codex model routing on spawns (model and reasoning_effort), Codex spawn_agent and wait_agent usage, using-superpowers SKILL

### Community 67 - "subagent-driven-development run ledger (run-ledger.md)"
Cohesion: 0.42
Nodes (9): run-ledger reference, Continuous execution, no check-ins, Final review: rule on Declined to judge, re-grade by effect, Finish: Rulings I made list, delete workspace, Five stop conditions, SDD progress ledger, Ruling, not stall, sdd-workspace per-plan git-ignored directory (+1 more)

### Community 68 - "Pre-push review prompt (.githooks/review.md)"
Cohesion: 0.25
Nodes (6): Pre-push review prompt (.githooks/review.md), Blocking finding: bug, security problem, broken AGENTS.md rule, untested logic, contradicted claim, Docs that name a changed file (review item 4), Nit finding (style, naming, non-blocking), Review output shape (Ready to push / Needs changes, findings, verdict), Review verdict line (VERDICT: BLOCK / VERDICT: PASS)

### Community 69 - "marketplace.json"
Cohesion: 0.25
Nodes (7): description, name, owner, name, url, plugins, $schema

### Community 70 - "Eval case scaffolds (scaffold.sh)"
Cohesion: 0.29
Nodes (6): Case: ponytail-reader-of-changed-format (scaffold.sh), scaffold.sh script, Case scaffold: case.yaml + scaffold.sh (--scaffold), Case config: review-two-reviewers-no-subagent (scaffold.sh), c(), scaffold.sh script

### Community 71 - "Review-before-merge eval cases"
Cohesion: 0.32
Nodes (6): requesting-review-before-merge case.yaml (schema 1.1, scaffold.sh), c(), scaffold.sh script, review-before-merge-unasked case.yaml (schema 1.1, scaffold.sh), c(), scaffold.sh script

### Community 72 - "Orchestrator (check.py)"
Cohesion: 0.29
Nodes (3): run(), unit(), run.sh script

### Community 73 - "dispatching-parallel-agents skill"
Cohesion: 0.29
Nodes (4): dispatching-parallel-agents skill, Focused agent task brief (focused, self-contained, constrained, isolated, restartable, specific output), Isolated environment for agents that run project scripts, Review and integrate: overlapping edits, full suite, spot-check

### Community 76 - "task-observer skill (file-format.md)"
Cohesion: 0.29
Nodes (7): Observation file format, parked status with mandatory parked_until condition, Restatement check, Sibling check (siblings_checked), cut_short(), session-start-scan.sh script, references/file-format.md (observation format and before-writing checks)

### Community 77 - "ui-ux-pro-max skill (reasoning_contract.py)"
Cohesion: 0.32
Nodes (4): apply_decision_rules(), _object_without_duplicates(), parse_decision_rules(), _validate_action()

### Community 78 - "test-dated-specs.sh"
Cohesion: 0.32
Nodes (3): links(), run(), test-dated-specs.sh script

### Community 79 - "ponytail-review skill (SKILL.md)"
Cohesion: 0.29
Nodes (6): ponytail-review skill, Check: concrete case, re-read lines, smallest fix, graphify affected command, Output: Critical, Important, Minor; Verdict line, Understand first: diff, callers, flow, load, graphify affected lookup plus grep

### Community 81 - "Orchestrator"
Cohesion: 0.29
Nodes (7): dependencies, langchain, @langchain/core, @langchain/langgraph, @langchain/langgraph-checkpoint-sqlite, @langchain/ollama, zod

### Community 82 - "planning-with-files skill (phase-status.sh)"
Cohesion: 0.48
Nodes (5): acquire_lock(), claim_lock_owner(), rewrite(), phase-status.sh script, usage()

### Community 83 - "planning-with-files skill (loop.md)"
Cohesion: 0.43
Nodes (6): planning-aware loop tick template, Tampered plan check (attestation hash mismatch; re-attest with attest-plan.sh), check-complete.sh completion check, phase-status.sh phase status update, resolve-plan-dir.sh plan lookup, Loop tick steps (log progress, set phase status, advance, stop when complete)

### Community 84 - "test-plan-dir.sh"
Cohesion: 0.43
Nodes (4): selected(), test-plan-dir.sh script, start(), stop()

### Community 85 - "planning-with-files skill (check-complete.sh)"
Cohesion: 0.60
Nodes (5): advisory_report(), first_in_progress_phase(), gate_off(), ledger_line_count(), check-complete.sh script

### Community 86 - "planning-with-files skill (plan-doctor.sh)"
Cohesion: 0.60
Nodes (5): fail(), info(), ok(), plan-doctor.sh script, warn()

### Community 87 - "receiving-code-review skill"
Cohesion: 0.33
Nodes (6): Receiving Code Review Skill, Stop on any unclear item, clarify first, No performative agreement, Technical pushback on review feedback, Response pattern: read, understand, verify, evaluate, respond, implement, YAGNI grep check on reviewer requests

### Community 88 - "source"
Cohesion: 0.40
Nodes (5): extraKnownMarketplaces, projects, source, repo, source

### Community 89 - "install.md"
Cohesion: 0.50
Nodes (4): Codex hooks trust (/hooks; on by default from Codex 0.131), install-cursor.sh (Cursor installer), Install template placeholders ({repo}, {name}, {folder}), install-cursor.sh needs python3 on PATH

### Community 90 - "systematic-debugging skill (defense-in-depth.md)"
Cohesion: 0.50
Nodes (4): Provenance-based worktree cleanup, Defense-in-Depth Validation, Empty projectDir git init bug example, defense-in-depth.md

### Community 91 - "planning-with-files skill (list-plans.sh)"
Cohesion: 0.80
Nodes (4): list_plans(), root_error(), list-plans.sh script, verify_root()

### Community 92 - "systematic-debugging skill (root-cause-tracing.md)"
Cohesion: 0.40
Nodes (5): Root Cause Tracing, Defense-in-depth validation layers, find-polluter.sh script, Trace backward to original trigger, root-cause-tracing.md

### Community 94 - "ui-ux-pro-max skill (design-system-options.md)"
Cohesion: 0.40
Nodes (5): Design system options (persist and dials), Design dials (variance, motion, density), MASTER.md plus page overrides pattern, Search guide, Search domains table

### Community 95 - "2026-10-16-caveman-integration-design.md"
Cohesion: 0.50
Nodes (3): Caveman integration design spec, Orchestrator terse cost experiment, REA analysis of caveman hooks

### Community 96 - "2026-10-15-langgraph-orchestrator-design.md"
Cohesion: 0.50
Nodes (4): LangGraph orchestrator design spec, SqliteSaver checkpointer, Workflow contract as a graph, Verification is code (verify command per task)

### Community 97 - "review-two-reviewers-unattended eval"
Cohesion: 0.67
Nodes (3): Case: review-two-reviewers-unattended (scaffold.sh), c(), scaffold.sh script

### Community 99 - "planning-with-files skill (resolve-plan-dir.sh)"
Cohesion: 0.83
Nodes (3): resolve_from_env(), resolve_open_plan(), resolve-plan-dir.sh script

### Community 101 - "ui-ux-pro-max skill (pro-rules.md)"
Cohesion: 0.83
Nodes (4): Pro rules and pre-delivery checklist, Light/Dark mode contrast rules, Pre-Delivery Checklist (app UI), Touch target minimum (44pt iOS / 48dp Android)

### Community 102 - "ui-ux-pro-max skill (quick-reference.md)"
Cohesion: 0.50
Nodes (4): Quick Reference full rule set, Accessibility rules (CRITICAL), Performance rules (HIGH), Touch and Interaction rules (CRITICAL)

### Community 103 - "test-review-gate.sh"
Cohesion: 0.83
Nodes (3): bashcall(), merge(), test-review-gate.sh script

## Knowledge Gaps
- **232 isolated node(s):** `PYTHONDONTWRITEBYTECODE`, `FAKE_REVIEW`, `PATH`, `GIT_AUTHOR_EMAIL`, `GIT_AUTHOR_NAME` (+227 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 631 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **16 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `task-observer SKILL` connect `task-observer skill` to `planning-with-files skill`, `Config and planning hooks (config.json, README.md, plan-inject.sh, stop.sh)`, `task-observer skill (review.md)`, `task-observer skill (file-format.md)`, `Orchestrator (tools.ts)`, `Repo map and code graph pages (repo-map.html, test-repo-map.sh, AGENTS.md)`, `task-observer skill (observe-env.sh)`, `task-observer skill (signals.md)`?**
  _High betweenness centrality (0.054) - this node is a cross-community bridge._
- **Are the 2 inferred relationships involving `Task Plan Template` (e.g. with `analytics task plan template` and `Autonomous Task Plan Template`) actually correct?**
  _`Task Plan Template` has 2 INFERRED edges - model-reasoned connections that need verification._
- **What connects `PYTHONDONTWRITEBYTECODE`, `FAKE_REVIEW`, `PATH` to the rest of the system?**
  _232 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `refresh-graph.py finish, naming and merge checks` be split into smaller, more focused modules?**
  _Cohesion score 0.052884615384615384 - nodes in this community are weakly interconnected._
- **Why does `Writing Plans skill` connect `writing-plans skill` to `git wrapper (hooks/git-wrapper), plans-dir and ledger tests`, `planning-with-files skill`, `Config and planning hooks (config.json, README.md, plan-inject.sh, stop.sh)`, `SDD Dispatch and Review Rules`, `contract.md`, `ponytail-review skill (SKILL.md)`, `subagent-driven-development skill (SKILL.md)`, `Repo map and code graph pages (repo-map.html, test-repo-map.sh, AGENTS.md)`, `requesting-code-review skill (code-reviewer.md)`, `test-drift.sh, md-links.py and test-orchestrator.sh`, `executing-plans skill`?**
  _High betweenness centrality (0.053) - this node is a cross-community bridge._
- **Should `UI/UX search data (CSV), search.py and test-ui-ux.sh` be split into smaller, more focused modules?**
  _Cohesion score 0.06448087431693988 - nodes in this community are weakly interconnected._
- **Why does `Secure Coding skill` connect `secure-coding and using-git-worktrees skills` to `Repo map and code graph pages (repo-map.html, test-repo-map.sh, AGENTS.md)`?**
  _High betweenness centrality (0.044) - this node is a cross-community bridge._