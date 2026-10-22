# evals

Behaviour tests for the skills, run with `claude plugin eval`. Every skill has at least one case (`tests/test-drift.sh` checks it). Each case is a request a user would type, which never names the skill, plus two graders: `skill-fired` (the expected skill loaded) and `behaviour` (an LLM judge checks the answer does what the skill demands).

| Tag | Meaning |
| --- | --- |
| `gate` | Passes today; run these locally before merging a skill change; a score below the threshold fails. Tag a case `gate` only after 5 runs scoring 0.8 or more: 3 runs proved unstable |
| `known-gap` | Fails today: the skill does not load (fix its description), or it loads but answers fall short of what it demands (fix its body); then move the case to `gate` |

Run them locally (each run costs a few cents; the gate tag is `evals.tag` in `config/config.json`):

```bash
claude plugin eval . --scaffold --ablation none --tag gate --runs 5 --threshold 0.8
claude plugin eval . --scaffold --ablation none --case tdd-test-first --runs 3
```

CI runs the gate cases with `--runs 3` (`.github/workflows/evals.yml`) on a pull request that changes a skill, an eval or the config, once the repository has an `ANTHROPIC_API_KEY` secret; without it the job skips. A subscription token (`claude setup-token`) does not work there: `claude plugin eval` passes only `ANTHROPIC_API_KEY` into its sandbox, so run the evals from a logged-in session instead.

A case that needs files in its working directory adds a `case.yaml` (`schema_version: "1.1"`, `name`, `context.scaffold_script: scaffold.sh`) and a `scaffold.sh` beside its `prompt.md`; `--scaffold` runs it, and without the flag the case starts in an empty folder.

`--ablation none` makes `skill-fired` count toward the score; the default two-arm mode only reports it. Results go to `evals/results/`, which git ignores.

Cases run with read-only tools (`allowed_tools` in each `prompt.md`), so a behaviour grader that names a tool action (running tests, git, a commit, creating a file, a subagent) opens with what the agent cannot do ("The agent here has no shell, ..."); `tests/test-drift.sh` checks it.
