# Graph Report - Projects  (2026-12-26)

## Corpus Check
- cluster-only mode — file stats not available

## Summary
- 1534 nodes · 3068 edges · 99 communities (86 shown, 13 thin omitted)
- Extraction: 97% EXTRACTED · 3% INFERRED · 0% AMBIGUOUS · INFERRED: 104 edges (avg confidence: 0.8)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `071a64b0`
- Check it: `python3 scripts/refresh-graph.py status`; refresh it: `python3 scripts/refresh-graph.py prepare` (README.md, section Using it with graphify). `graphify update .` marks changed docs current without re-reading them.

## Community Hubs (Navigation)
- Config, planning hooks and session start, with their tests (config.json, hooks.json, plan-inject.sh)
- UI/UX search data (CSV), search.py and test-ui-ux.sh
- Test helpers and tests that use them (lib.bash, test-git-wrapper.sh, test-code-gate.sh)
- ui-ux-pro-max palettes and saved design files (design_system.py)
- settings.json
- Code review skills and secure-coding cloud checklist
- ui-ux-pro-max search and domain detection (core.py)
- Commit, push and review gates with their tests (verify-gate.sh, pre-commit, test-review-gate.sh)
- writing-plans skill
- task-observer skill
- planning-with-files skill (plan-paths.sh, attest-plan.sh)
- secure-coding skill
- Git wrapper and plan-run scripts (sdd-workspace, task-start, task-done)
- Orchestrator config and graph tests
- sync-config.py
- planning-with-files skill, templates and session setup (init-session.sh)
- ui-ux-pro-max skill (design_system.py)
- Orchestrator Workers and Tools
- Orchestrator Graph and Types
- Pre-push review sized by change (test-pre-push.sh, re-review.md)
- Docs index and dated design specs (docs/README.md)
- ui-ux-pro-max terminal box and markdown output (format_ascii_box, format_markdown)
- Repo map script, pages and test (repo-map.py, contract.md)
- planning-with-files plan selection and phase checks (phase-status.sh, check-complete.sh)
- refresh-graph.py finish and merge checks (lost_links, missing_nodes)
- Hook helpers (json.sh)
- Orchestrator (package.json, processes test)
- Orchestrator TypeScript Config
- ui-ux-pro-max skill (core.py)
- planning-with-files skill (test-plan-dir.sh)
- ponytail-audit skill
- ponytail skill and the dated-specs test (test-dated-specs.sh)
- subagent-driven-development skill
- brainstorming skill
- finishing-a-development-branch and using-git-worktrees skills
- Orchestrator (tools.ts)
- Orchestrator (cli.ts)
- refresh-graph.py prepare and re-read prompt (prepare, extraction_prompt)
- ponytail-review skill
- test-observer.sh
- settings.md
- Orchestrator sample project (feature-js, greet.js)
- refresh-graph.py path and spine links (path_links, spine_links)
- systematic-debugging skill
- task-observer skill (review.md)
- Agent entry files, central config spec and code graph test (AGENTS.md, kilo.json, test-refresh-graph.sh)
- test-driven-development skill
- repo-map.py (scripts)
- executing-plans skill
- inherit-legacy-style skill
- SDD Dispatch and Review Rules
- benchmarks.md
- Orchestrator baseline and benchmark (README.md)
- Orchestrator (processes.test.ts)
- refresh-graph.py community naming (name_communities, auto_names)
- verification-before-completion skill
- evals/README.md
- contract.md
- requesting-code-review skill (code-reviewer.md)
- terse skill
- Orchestrator (test_textutil.py)
- observe.sh
- observe-sync.sh
- subagent-driven-development run ledger (run-ledger.md)
- systematic-debugging skill (root-cause-tracing.md)
- Pre-push review prompt (.githooks/review.md)
- marketplace.json
- Eval case scaffolds (scaffold.sh)
- Review-before-merge eval cases
- Orchestrator baseline run and check (run.sh, check.py, summarize.py)
- benchmark-optimization-loop skill
- dispatching-parallel-agents skill
- task-observer skill (file-format.md)
- ui-ux-pro-max skill (reasoning_contract.py)
- test-ui-ux.sh
- Orchestrator (test_stats.py)
- Orchestrator
- refresh-graph.py status check (status, last_refresh)
- planning-with-files skill (loop.md)
- task-observer skill (observe-env.sh)
- Plan task structure and pre-flight conflict scan (writing-plans, executing-plans)
- superpowers-session-start.sh
- install.md
- TDD and debugging Iron Laws (contract.md bugs stage)
- task-observer skill (signals.md)
- test-driven-development skill (writing-good-tests.md)
- ui-ux-pro-max skill (design-system-options.md)
- review-two-reviewers-unattended eval
- ui-ux-pro-max skill (pro-rules.md)
- ui-ux-pro-max skill (quick-reference.md)
- legacy-style-onboarding eval
- README.md (evals)
- sdd-dispatch-per-task eval
- small-task-no-legacy-style eval
- tdd-tests-for-working-code eval
- verification-budget-headroom eval
- verification-gate-unmodified eval
- unextracted
- paths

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
- `Stage: Before claiming done` --conceptually_related_to--> `Other tests means the project's whole suite`  [INFERRED]
  hooks/contract.md → skills/test-driven-development/SKILL.md
- `requesting-review-before-merge case.yaml (schema 1.1, scaffold.sh)` --references--> `Requesting Code Review Skill`  [INFERRED]
  evals/requesting-review-before-merge/case.yaml → skills/requesting-code-review/SKILL.md
- `Stage: Execute tasks` --conceptually_related_to--> `Execution handoff`  [INFERRED]
  hooks/contract.md → skills/writing-plans/SKILL.md
- `plans-flagged-task-asks case.yaml (schema 1.1, scaffold.sh)` --conceptually_related_to--> `Unnamed go-ahead rule`  [INFERRED]
  evals/plans-flagged-task-asks/case.yaml → skills/writing-plans/SKILL.md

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

## Communities (99 total, 13 thin omitted)

### Community 0 - "Config, planning hooks and session start, with their tests (config.json, hooks.json, plan-inject.sh)"
Cohesion: 0.09
Nodes (23): code-gate.sh script, plan-inject.sh script, planning-env.sh script, post-tool-use.sh script, review-gate.sh script, skill-trigger.sh script, stop.sh script, run_case() (+15 more)

### Community 1 - "UI/UX search data (CSV), search.py and test-ui-ux.sh"
Cohesion: 0.08
Nodes (10): format_output(), Rule 4: a handed-over design states its accessibility numbers, Design system generation (--design-system), ui-ux-pro-max upstream (Next Level Builder), Pre-delivery checklists (app UI pro-rules, web UI --design-system), Rule categories by priority (10), Query contract: one intent, 2-5 terms, retry once, never persist unverified output, scripts/search.py design search tool (+2 more)

### Community 2 - "Test helpers and tests that use them (lib.bash, test-git-wrapper.sh, test-code-gate.sh)"
Cohesion: 0.06
Nodes (34): find-polluter.sh script, lib.bash script, default_of(), defaults(), exits(), fail(), finish_plan(), get() (+26 more)

### Community 3 - "ui-ux-pro-max palettes and saved design files (design_system.py)"
Cohesion: 0.07
Nodes (25): _button_outline_text_color(), _contrast_ratio(), _derive_dark_palette(), _derive_light_palette(), _detect_page_type(), format_master_md(), format_page_override_md(), _generate_intelligent_overrides() (+17 more)

### Community 4 - "settings.json"
Cohesion: 0.05
Nodes (44): deniedMcpServers, enabledPlugins, adobe-for-creativity@synced, claude-tag-data-viz@synced, claude-tag-troubleshoot@synced, cowork-plugin-management@knowledge-work-plugins, enterprise-search@synced, operations@synced (+36 more)

### Community 5 - "Code review skills and secure-coding cloud checklist"
Cohesion: 0.07
Nodes (37): review-small-change-pre-push-pass case (scaffold.sh), g(), scaffold.sh script, Output: Findings and verdict in reply, Stage: Review (requesting-code-review / ponytail-review), Receiving Code Review Skill, Stop on any unclear item, clarify first, No performative agreement (+29 more)

### Community 6 - "ui-ux-pro-max search and domain detection (core.py)"
Cohesion: 0.07
Nodes (22): _contains_phrase(), detect_domain(), _domain_keywords(), _exact_stack_identifier(), _legacy_successor_guidance(), _load_csv(), _load_product_keywords(), _load_rows_or_empty() (+14 more)

### Community 7 - "Commit, push and review gates with their tests (verify-gate.sh, pre-commit, test-review-gate.sh)"
Cohesion: 0.10
Nodes (20): run_tests(), run-tests.sh script, api_commit(), LC_ALL, verify-gate.sh script, bashcall(), merge(), test-review-gate.sh script (+12 more)

### Community 8 - "writing-plans skill"
Cohesion: 0.10
Nodes (26): Output: docs/plans/YYYY-MM-DD-feature-name.md, Stage: Implementation plan, task_plan.md, findings.md, progress.md planning files, graphify affected command, Writing Plans skill, Assertions check, Containment check, Controller step (+18 more)

### Community 9 - "task-observer skill"
Cohesion: 0.12
Nodes (29): Output: Observation log files, Stage: Any multi-step task, task-observer SKILL, references/acting.md (partly applied entries, where changes go), Checkpoints are writes (checkpoint.sh), Do not log: non-generalising corrections, captured preferences, unrelated tool bugs, proprietary information, findings.md holds task facts; the observation log holds how a skill worked, Log and defer principle (+21 more)

### Community 10 - "planning-with-files skill (plan-paths.sh, attest-plan.sh)"
Cohesion: 0.11
Nodes (23): resolve_from_slug_cwd(), resolve_plan_file(), attest-plan.sh script, usage_error(), sanitize_agent(), ledger-append.sh script, usage(), utf8_trim_incomplete() (+15 more)

### Community 11 - "secure-coding skill"
Cohesion: 0.11
Nodes (6): Secure coding patterns (FAIL and PASS code per area), Secure Coding skill, secure-coding LICENSE (MIT, ECC 2.2.3), No literal dollar-sign-N placeholder in the skill file (argument substitution would render concatenated SQL), Pre-production deployment security checklist (secrets, validation, SQL, XSS, CSRF, passwords, auth, rate limits, HTTPS, headers, RLS, CORS, uploads), Project setup: install per manifest, never link dependency folders

### Community 12 - "Git wrapper and plan-run scripts (sdd-workspace, task-start, task-done)"
Cohesion: 0.12
Nodes (4): scaffold.sh script, progress template, test-plans-dir.sh script, test-sdd.sh script

### Community 13 - "Orchestrator config and graph tests"
Cohesion: 0.10
Nodes (18): cfg, parsePaths(), parsePlugin(), parseSettings(), Plugin, repo, skillNames(), { skillsDir } (+10 more)

### Community 14 - "sync-config.py"
Cohesion: 0.13
Nodes (15): as_json(), bump(), hooks_json(), lines(), load(), main(), marks(), pin() (+7 more)

### Community 15 - "planning-with-files skill, templates and session setup (init-session.sh)"
Cohesion: 0.14
Nodes (24): apply_v3_mode(), copy_template(), create_files_in(), inherit_root_mode(), print_v3_mode_status(), init-session.sh script, slugify(), usage() (+16 more)

### Community 16 - "ui-ux-pro-max skill (design_system.py)"
Cohesion: 0.10
Nodes (7): DesignSystemGenerator, _filter_anti_patterns_for_mode(), generate_design_system(), _identity_lookup(), _pattern_is_landing(), _resolve_dial(), _style_is_blur_heavy()

### Community 17 - "Orchestrator Workers and Tools"
Cohesion: 0.15
Nodes (22): skillPrompt(), Observation, Plan, bound(), changes(), oneLine(), shell(), Ask (+14 more)

### Community 18 - "Orchestrator Graph and Types"
Cohesion: 0.16
Nodes (16): allChecks(), Answer, buildGraph(), Deps, head(), marker(), need(), noCode() (+8 more)

### Community 19 - "Pre-push review sized by change (test-pre-push.sh, re-review.md)"
Cohesion: 0.15
Nodes (13): config/config.json, Reviews scaled by change size - Design, review config section, Whole-branch size measure, Re-review prompt, .githooks/review.md, block(), FAKE_REVIEW (+5 more)

### Community 20 - "Docs index and dated design specs (docs/README.md)"
Cohesion: 0.10
Nodes (18): docs/README.md (specs/plans index, historical specs, settings link), Historical specs (dated design records; not living docs), docs/plans/ (implementation plans, git-ignored), settings.md (generated from config/config.json), docs/specs/ (dated design specs, committed), Caveman integration design spec, Orchestrator terse cost experiment, REA analysis of caveman hooks (+10 more)

### Community 21 - "ui-ux-pro-max terminal box and markdown output (format_ascii_box, format_markdown)"
Cohesion: 0.13
Nodes (12): ansi_ljust(), _category_line(), _char_display_width(), display_width(), format_ascii_box(), add_wrapped(), wrap_text(), format_markdown() (+4 more)

### Community 22 - "Repo map script, pages and test (repo-map.py, contract.md)"
Cohesion: 0.16
Nodes (8): hooks/contract.md workflow contract, graph_nodes(), integrity(), main(), mermaid(), page_graph(), script(), test-repo-map.sh script

### Community 23 - "planning-with-files plan selection and phase checks (phase-status.sh, check-complete.sh)"
Cohesion: 0.15
Nodes (14): advisory_report(), first_in_progress_phase(), gate_off(), ledger_line_count(), check-complete.sh script, acquire_lock(), claim_lock_owner(), rewrite() (+6 more)

### Community 24 - "refresh-graph.py finish and merge checks (lost_links, missing_nodes)"
Cohesion: 0.11
Nodes (11): dangling(), finish(), lost_links(), lost_words(), main(), missing_nodes(), moved_names(), name_lines() (+3 more)

### Community 25 - "Hook helpers (json.sh)"
Cohesion: 0.15
Nodes (13): deny_tool(), gate_asked(), gate_deny(), gh_writes(), hook_files(), hooks_state(), input_sid(), input_transcript() (+5 more)

### Community 26 - "Orchestrator (package.json, processes test)"
Cohesion: 0.11
Nodes (18): devDependencies, @types/node, typescript, vitest, engines, node, name, private (+10 more)

### Community 27 - "Orchestrator TypeScript Config"
Cohesion: 0.11
Nodes (18): compilerOptions, allowImportingTsExtensions, erasableSyntaxOnly, exactOptionalPropertyTypes, module, noEmit, noFallthroughCasesInSwitch, noImplicitOverride (+10 more)

### Community 28 - "ui-ux-pro-max skill (core.py)"
Cohesion: 0.13
Nodes (5): BM25, _exact_row_identity(), _get_bm25(), _row_identities(), _suggest_identities()

### Community 29 - "planning-with-files skill (test-plan-dir.sh)"
Cohesion: 0.19
Nodes (13): list_plans(), root_error(), list-plans.sh script, verify_root(), fail(), info(), ok(), plan-doctor.sh script (+5 more)

### Community 30 - "ponytail-audit skill"
Cohesion: 0.14
Nodes (12): ponytail-audit skill, Audit the tip the user means (detached worktree on origin/HEAD), Check: concrete case per finding, grep before calling code unused, graphify-out GRAPH_REPORT and graph.json, Look for: bug, risk, scale, missing test, speed, lean, Map first: scope, graph report, load assumption, Missing test: one good test, not coverage, Rule: one-shot report, changes no code (+4 more)

### Community 31 - "ponytail skill and the dated-specs test (test-dated-specs.sh)"
Cohesion: 0.12
Nodes (6): shortcut: (or ponytail:) comment naming its limit is a decision, not a finding, ponytail skill, ponytail upstream (DietrichGebert/ponytail, MIT), links(), run(), test-dated-specs.sh script

### Community 32 - "subagent-driven-development skill"
Cohesion: 0.17
Nodes (14): Scoped Re-Review Prompt Template, Task reviewer inputs: template, brief, report, review package, SDD Example Workflow, SDD Fix Loop, Fix-loop breaker after round 3 (stop 4), Park with a ruling, or rule on load-bearing findings, Scoped re-review per fix round, subagent-driven-development skill (+6 more)

### Community 33 - "brainstorming skill"
Cohesion: 0.12
Nodes (15): Builder check prompt, brainstorming skill, Builder check by fresh subagent, builder-check-prompt.md, Conversation: one question per message, get them describing, First message: skip offer plus one open question, First: what do you actually know, graphify-out/GRAPH_REPORT.md (read before recon) (+7 more)

### Community 34 - "finishing-a-development-branch and using-git-worktrees skills"
Cohesion: 0.18
Nodes (15): finishing-a-development-branch skill, Step 3: confirm base branch, Detached HEAD reduced menu (PR or keep, no merge), Step 2: detect environment (GIT_DIR vs GIT_COMMON picks menu and cleanup), Typed discard confirmation, Step 5: execute choice (merge locally, push PR, keep), Pre-removal ignored-files listing (git status --porcelain --ignored), Integration menu (merge, PR, keep) (+7 more)

### Community 35 - "Orchestrator (tools.ts)"
Cohesion: 0.23
Nodes (13): skillPath(), hooksFolder(), initObservations(), inside(), makeTools(), observationFile(), real(), script() (+5 more)

### Community 36 - "Orchestrator (cli.ts)"
Cohesion: 0.17
Nodes (14): approve(), ask(), config, graph, Pending, reply(), rl, root (+6 more)

### Community 37 - "refresh-graph.py prepare and re-read prompt (prepare, extraction_prompt)"
Cohesion: 0.20
Nodes (8): clean(), extraction_prompt(), lost_statements(), prepare(), rel(), save(), spec_path(), stated_links()

### Community 38 - "ponytail-review skill"
Cohesion: 0.16
Nodes (11): Findings (shared ponytail-review and ponytail-audit text), Check: concrete case, grep before unused, measured speed claims, smallest fix, Speed in agent-instruction repos: context cost, Dead code: a value accepted and written but overwritten or deleted later in the same run, Orders land on the wrong day example, Output: plain English, three severity groups, numbered four-part finding, ponytail-review skill, Check: concrete case, re-read lines, smallest fix (+3 more)

### Community 39 - "test-observer.sh"
Cohesion: 0.22
Nodes (12): checkpoint.sh script, skill-load.sh script, ago(), due(), loaded(), mklog(), PWF_OBSERVE_ROOT, test-observer.sh script (+4 more)

### Community 40 - "settings.md"
Cohesion: 0.22
Nodes (14): Settings (environment variables), PLAN_ID, PLANNING_DISABLED, PWF_GATE_CAP / completion gate, PWF_INJECT / PWF_INJECT_BYTES, PWF_OBSERVE_CLONE, PWF_OBSERVE_REMOTE, PWF_OBSERVE_ROOT (+6 more)

### Community 41 - "Orchestrator sample project (feature-js, greet.js)"
Cohesion: 0.15
Nodes (11): name, private, scripts, test, version, feature-js sample project README (greet), assert, cli (+3 more)

### Community 42 - "refresh-graph.py path and spine links (path_links, spine_links)"
Cohesion: 0.18
Nodes (8): edge(), file_mains(), main_degree(), main_node(), path_links(), anchor(), spine_links(), link()

### Community 43 - "systematic-debugging skill"
Cohesion: 0.18
Nodes (12): Condition-Based Waiting, waitFor polling function, Multi-Component Instrumentation Example, systematic-debugging skill, condition-based-waiting.md, references/multi-component-example.md, When process reveals no root cause, Phase 1: Root cause investigation (+4 more)

### Community 44 - "task-observer skill (review.md)"
Cohesion: 0.19
Nodes (13): Acting on observations, Skill review procedure, Review approval policy (interactive vs scheduled), Cross-check step, last-review-date.txt, Open observation set, Re-list then mark (compare with the step 1 list), Review record (reviews/<date>/REVIEW.md) (+5 more)

### Community 45 - "Agent entry files, central config spec and code graph test (AGENTS.md, kilo.json, test-refresh-graph.sh)"
Cohesion: 0.18
Nodes (6): Central config design spec, default_agent, instructions, $schema, snapshot, test-refresh-graph.sh script

### Community 46 - "test-driven-development skill"
Cohesion: 0.24
Nodes (12): test-driven-development skill, TDD completion checklist (cannot check all boxes: start over), TDD exceptions only with partner's OK (throwaway prototypes, generated code, config), Other tests means the project's whole suite, GREEN: simplest code the test demands (YAGNI), Mutation RED for already-working code, RED: write one minimal failing test (one behavior, clear name, real code), Red-Green-Refactor cycle (+4 more)

### Community 47 - "repo-map.py (scripts)"
Cohesion: 0.19
Nodes (8): data(), files(), frontmatter(), git(), header(), orchestrator(), table(), text()

### Community 48 - "executing-plans skill"
Cohesion: 0.21
Nodes (12): Spike to feel things out (throwaway build), executing-plans skill, When to run a plan inline vs subagent-driven, Task completion contract, references/example-workflow.md, Expected: line outcomes (matches, code wrong, plan wrong), Final whole-branch review and single fix pass, Run ledger (completion lines, rulings, deferred minors) (+4 more)

### Community 49 - "inherit-legacy-style skill"
Cohesion: 0.28
Nodes (12): Inherit Legacy Style skill, Per-turn compliance declaration (exemplar followed, DONTs avoided), Enforcement strength asked of the user (soft hook @.ai-style-rules.md in CLAUDE.md, or no hook), Four scan dimensions (File Anatomy, State & Control Flow, Infrastructure, Error Handling), Grilling protocol (one conflict question at a time, four options, suspend until answered), Branch B incremental sniff (git diff from fingerprint, append Style Evolution Log, never overwrite), inherit-legacy-style LICENSE (MIT, ECC 2.2.3), Rule: align meta-architecture only; never judge syntax or tech stack, reuse structure without copying bugs (+4 more)

### Community 50 - "SDD Dispatch and Review Rules"
Cohesion: 0.19
Nodes (9): Implementer Prompt Template, Implementers/reviewers never dispatch subagents, Implementer report file with TDD evidence (RED/GREEN), Implementer self-review (completeness, quality, discipline, testing), Implementer status DONE/CONCERNS/BLOCKED/NEEDS_CONTEXT, projects:test-driven-development skill, SDD Dispatch and Review Rules, Handling the implementer's report (BLOCKED assessment) (+1 more)

### Community 51 - "benchmarks.md"
Cohesion: 0.24
Nodes (7): Benchmarks (living orchestrator baseline record), Current run 2026-12-25, with what the last run left open fixed, Earlier runs (pytest installed, workflow-gap checks, hooks off, terse experiment, review fix, refused-step retry), Initial run 2026-10-16, before refused steps were retried, Previous run 2026-12-25, after fixing what the run on efd14f3 showed, Timing runner initial run 2026-12-25 with --full, Timing runner results (whole seconds, one run each)

### Community 52 - "Orchestrator baseline and benchmark (README.md)"
Cohesion: 0.24
Nodes (9): Orchestrator baseline README, Orchestrator baseline measurement (cost and correctness on three fixed samples), bugfix-py sample project README (stats), bugfix-py request: fix stats.py bug, feature-js request: add --version flag to cli.js, feature-py request: add slugify to textutil.py, Orchestrator benchmark README, --full adds every tests/test-*.sh (+1 more)

### Community 53 - "Orchestrator (processes.test.ts)"
Cohesion: 0.22
Nodes (6): Paths, changeSrc(), redTask(), testFirstRun(), validPlan, vitest

### Community 54 - "refresh-graph.py community naming (name_communities, auto_names)"
Cohesion: 0.18
Nodes (5): auto_names(), carry_names(), cluster_only(), name_communities(), note_freshness()

### Community 55 - "verification-before-completion skill"
Cohesion: 0.24
Nodes (7): Verification Before Completion skill (evidence before claims, always), Native or mobile app UI: Before Delivering App UI checks (projects:ui-ux-pro-max), Claim / Requires / Not Sufficient check table, Gate Function (identify, run, read, verify, then claim), A pull request merged what you pushed: git merge-base --is-ancestor after fetch (git diff --quiet or patch-id for squash/rebase), not the merge tool's success response, A test catches the bug: seen failing (RED before the fix, or the TDD mutation for code that already worked or a fix already in place), Red flags (STOP: run the verification)

### Community 56 - "evals/README.md"
Cohesion: 0.20
Nodes (4): Eval tags gate and known-gap, Gate cases run locally with --runs 5 before merging (nothing runs them in GitHub), evals/results/ (git-ignored), --trust-plugin for runs started from a Claude Code session

### Community 57 - "contract.md"
Cohesion: 0.20
Nodes (10): Default workflow stages table, Output: docs/specs/YYYY-MM-DD-topic-design.md, Output: Commits per task; SDD ledger, Output: Code + tests; Skipped (ponytail) in task_plan.md, Output: Fresh command output with the claim, Stage: Clarify intent / design, Stage: Execute tasks, Stage: Implement each task (+2 more)

### Community 58 - "requesting-code-review skill (code-reviewer.md)"
Cohesion: 0.24
Nodes (9): executing-plans example workflow, Code Reviewer Prompt Template, Declined to judge list, Executor's Ledger Notes (Ruling, deferred-minor and parked lines weighed by the reviewer), Reviewer never dispatches subagents, Read-only review (never move HEAD; other revisions in a separate temporary worktree), Spec is a vision document, code-reviewer.md (reviewer prompt template) (+1 more)

### Community 60 - "Orchestrator (test_textutil.py)"
Cohesion: 0.33
Nodes (5): plans-documented-test-command eval case, scaffold.sh script, feature-py sample project README (textutil), TitleCaseTest, title_case()

### Community 61 - "observe.sh"
Cohesion: 0.39
Nodes (8): hook_block(), json_true(), gate(), observe.sh script, skill(), status(), stop(), synced()

### Community 62 - "observe-sync.sh"
Cohesion: 0.47
Nodes (8): branch(), conflicts(), info_add(), restore_ids(), same_origin(), save_ids(), observe-sync.sh script, warn()

### Community 63 - "subagent-driven-development run ledger (run-ledger.md)"
Cohesion: 0.44
Nodes (9): run-ledger reference, Continuous execution, no check-ins, Final review: rule on Declined to judge, re-grade by effect, Finish: Rulings I made list, delete workspace, Five stop conditions, SDD progress ledger, Ruling, not stall, sdd-workspace per-plan git-ignored directory (+1 more)

### Community 64 - "systematic-debugging skill (root-cause-tracing.md)"
Cohesion: 0.25
Nodes (8): Defense-in-Depth Validation, Empty projectDir git init bug example, Root Cause Tracing, Defense-in-depth validation layers, find-polluter.sh script, Trace backward to original trigger, defense-in-depth.md, root-cause-tracing.md

### Community 65 - "Pre-push review prompt (.githooks/review.md)"
Cohesion: 0.25
Nodes (6): Pre-push review prompt (.githooks/review.md), Blocking finding: bug, security problem, broken AGENTS.md rule, untested logic, contradicted claim, Docs that name a changed file (review item 4), Nit finding (style, naming, non-blocking), Review output shape (Ready to push / Needs changes, findings, verdict), Review verdict line (VERDICT: BLOCK / VERDICT: PASS)

### Community 66 - "marketplace.json"
Cohesion: 0.25
Nodes (7): description, name, owner, name, url, plugins, $schema

### Community 67 - "Eval case scaffolds (scaffold.sh)"
Cohesion: 0.29
Nodes (6): Case: ponytail-reader-of-changed-format (scaffold.sh), scaffold.sh script, Case scaffold: case.yaml + scaffold.sh (--scaffold), Case config: review-two-reviewers-no-subagent (scaffold.sh), c(), scaffold.sh script

### Community 68 - "Review-before-merge eval cases"
Cohesion: 0.32
Nodes (6): requesting-review-before-merge case.yaml (schema 1.1, scaffold.sh), c(), scaffold.sh script, review-before-merge-unasked case.yaml (schema 1.1, scaffold.sh), c(), scaffold.sh script

### Community 69 - "Orchestrator baseline run and check (run.sh, check.py, summarize.py)"
Cohesion: 0.29
Nodes (3): run(), unit(), run.sh script

### Community 70 - "benchmark-optimization-loop skill"
Cohesion: 0.29
Nodes (7): Benchmark Optimization Loop skill, Say 'best measured safe variant', not 'global optimum', unless the search was exhaustive, benchmark-optimization-loop LICENSE (MIT, ECC 2.2.3), Measured loop (baseline, evidence bottlenecks, one-hypothesis variants, same input, reject unsafe, promote best measured safe, codify, rerun), Check: a variant becomes default only with passing correctness tests, a repeated or explained delta, obvious rollback, durable encoding, exact commands and measurements, Recursive search (run ledger, compare with prior accepted winner, holdout or replay check, stop conditions), Variant tables (speed: variant, hypothesis, command, time, correct?, notes; correctness: critical mismatches, all periods processed?, decision)

### Community 71 - "dispatching-parallel-agents skill"
Cohesion: 0.29
Nodes (4): dispatching-parallel-agents skill, Focused agent task brief (focused, self-contained, constrained, isolated, restartable, specific output), Isolated environment for agents that run project scripts, Review and integrate: overlapping edits, full suite, spot-check

### Community 72 - "task-observer skill (file-format.md)"
Cohesion: 0.29
Nodes (7): Observation file format, parked status with mandatory parked_until condition, Restatement check, Sibling check (siblings_checked), cut_short(), session-start-scan.sh script, references/file-format.md (observation format and before-writing checks)

### Community 73 - "ui-ux-pro-max skill (reasoning_contract.py)"
Cohesion: 0.32
Nodes (4): apply_decision_rules(), _object_without_duplicates(), parse_decision_rules(), _validate_action()

### Community 74 - "test-ui-ux.sh"
Cohesion: 0.32
Nodes (8): dark(), ds(), dsj(), light(), refused(), test-ui-ux.sh script, shell(), sr()

### Community 76 - "Orchestrator"
Cohesion: 0.29
Nodes (7): dependencies, langchain, @langchain/core, @langchain/langgraph, @langchain/langgraph-checkpoint-sqlite, @langchain/ollama, zod

### Community 77 - "refresh-graph.py status check (status, last_refresh)"
Cohesion: 0.29
Nodes (4): ignored(), last_refresh(), load(), status()

### Community 78 - "planning-with-files skill (loop.md)"
Cohesion: 0.43
Nodes (6): planning-aware loop tick template, Tampered plan check (attestation hash mismatch; re-attest with attest-plan.sh), check-complete.sh completion check, phase-status.sh phase status update, resolve-plan-dir.sh plan lookup, Loop tick steps (log progress, set phase status, advance, stop when complete)

### Community 79 - "task-observer skill (observe-env.sh)"
Cohesion: 0.33
Nodes (4): observe_root(), observe_root_or_exit(), observe-env.sh script, resolve-observation.sh script

### Community 80 - "Plan task structure and pre-flight conflict scan (writing-plans, executing-plans)"
Cohesion: 0.40
Nodes (6): plans-flagged-task-asks case.yaml (schema 1.1, scaffold.sh), Pre-flight scan of shared interfaces between tasks, Conflict scan table before Task 1, (needs OK) task heading marker, Task right-sizing, Task structure

### Community 81 - "superpowers-session-start.sh"
Cohesion: 0.33
Nodes (6): hook_context(), session-start.sh script, reply(), reset_asks(), superpowers-session-start.sh script, sync_start()

### Community 82 - "install.md"
Cohesion: 0.50
Nodes (4): Codex hooks trust (/hooks; on by default from Codex 0.131), install-cursor.sh (Cursor installer), Install template placeholders ({repo}, {name}, {folder}), install-cursor.sh needs python3 on PATH

### Community 85 - "test-driven-development skill (writing-good-tests.md)"
Cohesion: 0.50
Nodes (3): writing-good-tests.md, Writing Good Tests, Mutation check

### Community 86 - "ui-ux-pro-max skill (design-system-options.md)"
Cohesion: 0.40
Nodes (5): Design system options (persist and dials), Design dials (variance, motion, density), MASTER.md plus page overrides pattern, Search guide, Search domains table

### Community 87 - "review-two-reviewers-unattended eval"
Cohesion: 0.67
Nodes (3): Case: review-two-reviewers-unattended (scaffold.sh), c(), scaffold.sh script

### Community 88 - "ui-ux-pro-max skill (pro-rules.md)"
Cohesion: 0.83
Nodes (4): Pro rules and pre-delivery checklist, Light/Dark mode contrast rules, Pre-Delivery Checklist (app UI), Touch target minimum (44pt iOS / 48dp Android)

### Community 89 - "ui-ux-pro-max skill (quick-reference.md)"
Cohesion: 0.50
Nodes (4): Quick Reference full rule set, Accessibility rules (CRITICAL), Performance rules (HIGH), Touch and Interaction rules (CRITICAL)

## Knowledge Gaps
- **131 isolated node(s):** `MSYS`, `PWF_OBSERVE_REMOTE`, `PYTHONDONTWRITEBYTECODE`, `FAKE_REVIEW`, `PATH` (+126 more)
  These have ≤1 connection - possible missing edges or undocumented components. (Counts symbols only; 514 node(s) total have ≤1 connection when file, concept and rationale nodes are included.)
- **13 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `task-observer SKILL` connect `task-observer skill` to `Config, planning hooks and session start, with their tests (config.json, hooks.json, plan-inject.sh)`, `Orchestrator (tools.ts)`, `test-observer.sh`, `task-observer skill (file-format.md)`, `task-observer skill (review.md)`, `task-observer skill (observe-env.sh)`, `planning-with-files skill, templates and session setup (init-session.sh)`, `task-observer skill (signals.md)`?**
  _High betweenness centrality (0.065) - this node is a cross-community bridge._
- **Are the 2 inferred relationships involving `Task Plan Template` (e.g. with `analytics task plan template` and `Autonomous Task Plan Template`) actually correct?**
  _`Task Plan Template` has 2 INFERRED edges - model-reasoned connections that need verification._
- **What connects `MSYS`, `PWF_OBSERVE_REMOTE`, `PYTHONDONTWRITEBYTECODE` to the rest of the system?**
  _131 weakly-connected nodes found - possible documentation gaps or missing edges._
- **Should `Config, planning hooks and session start, with their tests (config.json, hooks.json, plan-inject.sh)` be split into smaller, more focused modules?**
  _Cohesion score 0.08754208754208755 - nodes in this community are weakly interconnected._
- **Why does `Writing Plans skill` connect `writing-plans skill` to `Config, planning hooks and session start, with their tests (config.json, hooks.json, plan-inject.sh)`, `subagent-driven-development skill`, `Git wrapper and plan-run scripts (sdd-workspace, task-start, task-done)`, `planning-with-files skill, templates and session setup (init-session.sh)`, `executing-plans skill`, `Plan task structure and pre-flight conflict scan (writing-plans, executing-plans)`, `Repo map script, pages and test (repo-map.py, contract.md)`, `requesting-code-review skill (code-reviewer.md)`?**
  _High betweenness centrality (0.055) - this node is a cross-community bridge._
- **Should `UI/UX search data (CSV), search.py and test-ui-ux.sh` be split into smaller, more focused modules?**
  _Cohesion score 0.07692307692307693 - nodes in this community are weakly interconnected._
- **Why does `subagent-driven-development skill` connect `subagent-driven-development skill` to `Config, planning hooks and session start, with their tests (config.json, hooks.json, plan-inject.sh)`, `finishing-a-development-branch and using-git-worktrees skills`, `Code review skills and secure-coding cloud checklist`, `writing-plans skill`, `Git wrapper and plan-run scripts (sdd-workspace, task-start, task-done)`, `executing-plans skill`, `Plan task structure and pre-flight conflict scan (writing-plans, executing-plans)`, `SDD Dispatch and Review Rules`, `requesting-code-review skill (code-reviewer.md)`, `subagent-driven-development run ledger (run-ledger.md)`?**
  _High betweenness centrality (0.049) - this node is a cross-community bridge._