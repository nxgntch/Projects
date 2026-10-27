# Orchestrator baseline

Measures what a run costs and whether its code is right, on three fixed sample tasks, so a change to the skills or the orchestrator can be compared against the same work.

```bash
bash orchestrator/baseline/run.sh /tmp/baseline              # every sample, three runs each
bash orchestrator/baseline/run.sh /tmp/baseline bugfix-py    # one sample, three runs
```

Each sample in `samples/<name>/` has a `project/` (copied into a fresh git repo under the out-dir for each run) and a `request.txt` (passed to `src/cli.ts --auto`). After each run, `check.py` tests the result with cases the model never saw; `summarize.py` then totals the per-call token lines from each `<name>-<n>.log` and gives one line per sample: acceptance, done, median cost with its range, and median calls.

- **Cost:** it runs the orchestrator's default model on your Claude plan, three runs per sample, the samples side by side (three at a time with all three samples).
- **Observer log:** each run gets its own `PWF_OBSERVE_ROOT` under the out-dir, so the runs' observations stay out of your log.
- **Three runs per sample**, because one run is noisy (the same controls cost $0.43 and $0.87 on 2026-10-16, below); compare the per-sample medians, not single runs.

## 2026-10-16, before refused steps were retried

Default model (`claude-code:claude-sonnet-5-5`), one run per sample. Tokens in include cache reads; refused calls are not in the totals.

| Sample | Hidden check | Run | Calls | Tokens in | Tokens out | At API prices | Time |
| --- | --- | --- | --- | --- | --- | --- | --- |
| bugfix-py | pass | done | 5 | 181,551 | 6,474 | $0.20 | 82 s |
| feature-js | pass | review refused; done after `--thread` resume | 7 | 251,177 | 10,594 | $0.32 | 131 s |
| feature-py | pass | review refused; the run crashed | 4 | 207,529 | 8,091 | $0.16 | 117 s |

## 2026-10-16, after refused steps are retried once

Same samples and model, one run per sample.

| Sample | Hidden check | Run | Calls | Tokens in | Tokens out | At API prices | Time |
| --- | --- | --- | --- | --- | --- | --- | --- |
| bugfix-py | pass | done | 5 | 163,449 | 6,280 | $0.16 | 77 s |
| feature-js | pass | done | 8 | 296,584 | 11,613 | $0.31 | 134 s |
| feature-py | pass | review refused twice, both retries passed; stopped at the review-round limit over one removed blank line | 9 | 489,463 | 21,807 | $0.43 | 262 s |

## 2026-10-16, after the review fix

Only critical or important review findings start a fix round, and the review diff leaves out the saved spec and plan. One implement call was refused and passed on its retry.

| Sample | Hidden check | Run | Calls | Tokens in | Tokens out | At API prices | Time |
| --- | --- | --- | --- | --- | --- | --- | --- |
| bugfix-py | pass | done, 1 review round | 5 | 149,809 | 5,902 | $0.17 | 72 s |
| feature-js | pass | done, 1 review round | 4 | 153,922 | 6,306 | $0.13 | 92 s |
| feature-py | pass | done, 1 review round | 7 | 307,615 | 11,767 | $0.28 | 134 s |

## 2026-10-16, with every hook off in steps

Steps now start `claude` with `disableAllHooks`. No call was refused.

| Sample | Hidden check | Run | Calls | Tokens in | Tokens out | At API prices | Time |
| --- | --- | --- | --- | --- | --- | --- | --- |
| bugfix-py | pass | done | 5 | 113,129 | 4,858 | $0.11 | 55 s |
| feature-js | pass | done | 4 | 140,584 | 6,069 | $0.13 | 63 s |
| feature-py | pass | done | 6 | 210,253 | 8,162 | $0.19 | 82 s |

## 2026-10-16, terse in implement, debug and review

`skills/terse/SKILL.md` added to the implement, debug and review prompts, against fresh controls run the same day without it. Python had no pytest in this environment, so some runs stopped when a planned `pytest` check could not start; the hidden checks still passed.

Controls (without terse):

| Run | bugfix-py | feature-js | feature-py | Total |
| --- | --- | --- | --- | --- |
| 1 | pass, done, 4 calls, $0.27 | pass, done, 4 calls, $0.17 | pass, done, 10 calls, $0.43 | $0.87 |
| 2 | pass, stopped (no pytest), 7 calls, $0.17 | pass, done, 5 calls, $0.13 | pass, done, 4 calls, $0.13 | $0.43 |

With terse:

| Run | bugfix-py | feature-js | feature-py | Total |
| --- | --- | --- | --- | --- |
| 1 | pass, stopped (no pytest), 7 calls, $0.19 | pass, done, 8 calls, $0.23 | pass, done, 6 calls, $0.20 | $0.62 |
| 2 | pass, stopped (no pytest), 7 calls, $0.16 | pass, done, 5 calls, $0.14 | pass, done, 8 calls, $0.25 | $0.55 |

Reverted: every hidden check passed, but the second pair cost more with terse ($0.55 against $0.43), so it fails the keep rule (each run with it cheaper than its control). Run-to-run noise ($0.43 to $0.87 for the same controls) is larger than any effect seen.

## 2026-10-27, with the workflow-gap checks

Each run on its own branch with the finishing menu (`--auto` keeps), the test-first check, fix rounds on receiving-code-review and the UI review set. Default model, three runs per sample; this environment had no pytest.

| Sample | Hidden check | Done | Median cost (range) | Median calls |
| --- | --- | --- | --- | --- |
| bugfix-py | 3/3 | 2/3 (one stopped: no pytest) | $0.18 ($0.10-$0.18) | 5 |
| feature-js | 3/3 | 3/3 | $0.11 ($0.10-$0.21) | 4 |
| feature-py | 2/3 | 2/3 (one stopped: brainstorm asked a second question in `--auto`) | $0.14 ($0.04-$0.15) | 4 |

Within the noise of the earlier runs (bugfix-py $0.11, feature-js $0.13, feature-py $0.19 with every hook off). Every run left its work on `orchestrator/<request>-<sha7>` with an empty stash list. No run reported a test-first failure, but the logs don't show which tasks the plan marked `red`, so this baseline doesn't measure the check's cost on its own.
