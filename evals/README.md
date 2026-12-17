# evals

Behaviour tests for the skills, run with `claude plugin eval`. Every skill has at least one case (`tests/test-drift.sh` checks it). Each case is a request a user would type, which never names the skill, plus two graders (a third in some cases): `skill-fired` (the expected skill loaded) and `behaviour` (an LLM judge checks the answer does what the skill demands). A case listed in `evals.loadOnly` in `config/config.json` has only `skill-fired`: it checks the skill loads unasked, and another case covers the behaviour (`review-before-merge-unasked`: `requesting-review-before-merge`).

| Tag | Meaning |
| --- | --- |
| `gate` | Passes today; a score below the threshold fails. Tag a case `gate` only after 10 runs (two batches) scoring 0.9 or more: a case that passes 7 runs in 10 clears one 5-run batch at 0.8 about half the time |
| `known-gap` | Fails today: the skill does not load (fix its description), or it loads but answers fall short of what it demands (fix its body); then move the case to `gate` |

Run them locally (each run costs a few cents; the gate tag is `evals.tag` in `config/config.json`):

```bash
claude plugin eval . --scaffold --ablation none --tag gate --runs 5 --threshold 0.8
claude plugin eval . --scaffold --ablation none --case tdd-test-first --runs 3
```

Before merging a change to a skill, run that skill's gate cases with `--runs 5` (one `--case` each); a change only to its scripts needs none when its cases cannot run them (read-only `allowed_tools`) and no hook runs them, since the judge's noise would decide the merge: say so in the PR or commit; `--case` takes one glob and a second replaces the first: run each case separately and check `suite.caseFilter` and `aggregates.casesTotal` in the JSON before quoting a score. A change to an eval or the config runs every gate case (`--tag gate`). Run them from a logged-in session; nothing runs them in GitHub. Started from a Claude Code session, the first run in this folder waits on a trust prompt nobody answers: add `--trust-plugin`. A gate case under the threshold in one batch: re-run it once and judge the 10 runs pooled; still under 0.8, it fails.

A case that needs files in its working directory adds a `case.yaml` (`schema_version: "1.1"`, `name`, `context.scaffold_script: scaffold.sh`) and a `scaffold.sh` beside its `prompt.md`; `--scaffold` runs it, and without the flag the case starts in an empty folder. Its first line refuses a folder holding anything but `.git` (copy the guard from an existing `scaffold.sh`); `tests/test-drift.sh` checks it. A prompt about existing work (a branch "you just built", files it names) needs one, or must say the repo isn't available: in an empty folder the agent finds nothing and stops, which scores as the skill failing.

`--ablation none` makes `skill-fired` count toward the score; the default two-arm mode only reports it. Results go to `evals/results/`, which git ignores.

Read each run's `error` (in the `--json` output) before its score: a run the harness stopped (the account's session limit, a timeout) scores 0 and looks exactly like a regression, so re-run it before judging. A `tool_used` grader that counts calls states both `min` and `max`: seen once, a "must not load" grader with only `max: 0` reported `expected 1..0` and could never pass. Read the `skill-fired` grader before crediting or blaming a skill's body: a run that never loaded the skill tested the base model. Write the prompt as the real request (an implementation plan, several tasks): a small or one-step ask is often answered without the skill.

Cases run with read-only tools (`allowed_tools` in each `prompt.md`), so a behaviour grader that names a tool action (running tests, git, a commit, creating a file, a subagent) opens with what the agent cannot do ("The agent here has no shell, ..."); `tests/test-drift.sh` checks it. The eval agent can still dispatch subagents, which get the same read-only tools; a case that must run without them lists Agent under disallowed_tools in its prompt.md (review-two-reviewers-no-subagent).
