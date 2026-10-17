# evals

Behaviour tests for the skills, run with `claude plugin eval`. Each case is a request a user would type, which never names the skill, plus two graders: `skill-fired` (the expected skill loaded) and `behaviour` (an LLM judge checks the answer does what the skill demands).

| Tag | Meaning |
| --- | --- |
| `gate` | Passes today; `.github/workflows/evals.yml` runs these on pull requests and fails below the threshold |
| `known-gap` | Fails today: the skill does not load (fix its description), or it loads but answers fall short of what it demands (fix its body); then move the case to `gate` |

Run them locally (each run costs a few cents; settings are in the `evals` block of `config/config.json`):

```bash
claude plugin eval . --ablation none --tag gate --runs 5 --threshold 0.8
claude plugin eval . --ablation none --case tdd-test-first --runs 3
```

`--ablation none` makes `skill-fired` count toward the score; the default two-arm mode only reports it. Results go to `evals/results/`, which git ignores.
