# Benchmarks

The living record of the orchestrator baseline ([`orchestrator/baseline/README.md`](../../orchestrator/baseline/README.md)): the first run, kept for reference, the last kept run before the latest, and the latest. Unlike the dated specs beside it, this file is updated after every recorded run.

## Updating it

1. Run the baseline as its README says, three runs per sample, and compare the per-sample medians, not single runs.
2. Move the Previous section into Earlier runs, keeping them newest first, and the Current section to Previous.
3. Put the new run under Current: its date and what changed in the heading, then the commit it ran on, the model, the runs per sample and its table. The runs before this file existed recorded no commit.
4. Never change Initial. A reverted experiment goes to Earlier runs, not Current.

The timing runner ([`orchestrator/benchmark/README.md`](../../orchestrator/benchmark/README.md)) has its own runs under Timing runner, kept the same way.

## Initial: 2026-10-16, before refused steps were retried

Default model (`claude-code:claude-sonnet-5-5`), one run per sample. Tokens in include cache reads; refused calls are not in the totals.

| Sample | Hidden check | Run | Calls | Tokens in | Tokens out | At API prices | Time |
| --- | --- | --- | --- | --- | --- | --- | --- |
| bugfix-py | pass | done | 5 | 181,551 | 6,474 | $0.20 | 82 s |
| feature-js | pass | review refused; done after `--thread` resume | 7 | 251,177 | 10,594 | $0.32 | 131 s |
| feature-py | pass | review refused; the run crashed | 4 | 207,529 | 8,091 | $0.16 | 117 s |

## Previous: 2026-12-25, after fixing what the run on `efd14f3` showed

Commit `6cce0cf`, default model (`claude-code:claude-sonnet-5-5`), three runs per sample. Debug may add a file its check needs to start, a stopped run says what debug reported, brainstorm gets the project's top-level files and folders and hands on the documented test command, steps that change no files are told so, and edit steps replace whole lines.

| Sample | Hidden check | Done | Median cost (range) | Median calls |
| --- | --- | --- | --- | --- |
| bugfix-py | 3/3 | 3/3 | $0.08 ($0.08-$0.10) | 4 |
| feature-js | 3/3 | 3/3 | $0.12 ($0.12-$0.13) | 5 |
| feature-py | 3/3 | 3/3 | $0.14 ($0.12-$0.14) | 5 |

The nine runs cost $1.03. Every plan used a test command the project documents, and no run needed a debug step (4 calls before). Brainstorm asked its one question in 6 of 9 runs (2 before); none asked a second.

## Current: 2026-12-25, with what the last run left open fixed

Commit `4c5ca22`, default model (`claude-code:claude-sonnet-5-5`), three runs per sample. The test-first check sets the project back exactly after its run without the task's code, plans are told that checks run in the project's root folder, steps that only read are told not to change files or ask for the tools, and the review is told what the run met on the way.

| Sample | Hidden check | Done | Median cost (range) | Median calls |
| --- | --- | --- | --- | --- |
| bugfix-py | 3/3 | 3/3 | $0.09 ($0.08-$0.10) | 4 |
| feature-js | 3/3 | 3/3 | $0.12 ($0.12-$0.12) | 5 |
| feature-py | 3/3 | 3/3 | $0.13 ($0.13-$0.13) | 5 |

The nine runs cost $1.02, the same as the run before within the noise. Every plan marked its task test-first and used a test command the project documents, without an absolute path; no run needed a debug step. Brainstorm asked its one question in 6 of 9 runs, none a second. Every run left a clean checkout, an empty stash list and none of the check's own files in the git folder.

## Earlier runs

Newest first.

### 2026-12-25, with pytest installed and the skill and orchestrator changes since 2026-10-27

Commit `efd14f3`, default model (`claude-code:claude-sonnet-5-5`), three runs per sample.

| Sample | Hidden check | Done | Median cost (range) | Median calls |
| --- | --- | --- | --- | --- |
| bugfix-py | 3/3 | 3/3 | $0.10 ($0.09-$0.21) | 4 |
| feature-js | 3/3 | 3/3 | $0.13 ($0.12-$0.14) | 5 |
| feature-py | 3/3 | 2/3 (one stopped: its check could not start) | $0.17 ($0.16-$0.26) | 6 |

The nine runs cost $1.38. Every feature-py plan chose `python -m unittest discover -s tests -t .`, not the sample README's `python3 -m unittest discover -s tests`. With `-t .` it cannot start until `tests/__init__.py` exists, which the sample lacks: two runs added that file in one debug call, the third named it in both its debug calls but left it out, since its plan said only two files change, and stopped. Every finished run committed its work to its own branch; the stopped one left its work uncommitted there. Every stash list was empty.

### 2026-10-27, with the workflow-gap checks

Each run on its own branch with the finishing menu (`--auto` keeps), the test-first check, fix rounds on receiving-code-review and the UI review set. Default model, three runs per sample; this environment had no pytest.

| Sample | Hidden check | Done | Median cost (range) | Median calls |
| --- | --- | --- | --- | --- |
| bugfix-py | 3/3 | 2/3 (one stopped: no pytest) | $0.18 ($0.10-$0.18) | 5 |
| feature-js | 3/3 | 3/3 | $0.11 ($0.10-$0.21) | 4 |
| feature-py | 2/3 | 2/3 (one stopped: brainstorm asked a second question in `--auto`) | $0.14 ($0.04-$0.15) | 4 |

Within the noise of the earlier runs (bugfix-py $0.11, feature-js $0.13, feature-py $0.19 with every hook off). Every run left its work on `orchestrator/<request>-<sha7>` with an empty stash list. No run reported a test-first failure, but the logs don't show which tasks the plan marked `red`, so this baseline doesn't measure the check's cost on its own.

### 2026-10-16, with every hook off in steps

Steps now start `claude` with `disableAllHooks`. No call was refused. One run per sample; its model is not recorded (Initial and the run after it used the default).

| Sample | Hidden check | Run | Calls | Tokens in | Tokens out | At API prices | Time |
| --- | --- | --- | --- | --- | --- | --- | --- |
| bugfix-py | pass | done | 5 | 113,129 | 4,858 | $0.11 | 55 s |
| feature-js | pass | done | 4 | 140,584 | 6,069 | $0.13 | 63 s |
| feature-py | pass | done | 6 | 210,253 | 8,162 | $0.19 | 82 s |

### 2026-10-16, terse in implement, debug and review (reverted)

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

### 2026-10-16, after the review fix

Only critical or important review findings start a fix round, and the review diff leaves out the saved spec and plan. One implement call was refused and passed on its retry.

| Sample | Hidden check | Run | Calls | Tokens in | Tokens out | At API prices | Time |
| --- | --- | --- | --- | --- | --- | --- | --- |
| bugfix-py | pass | done, 1 review round | 5 | 149,809 | 5,902 | $0.17 | 72 s |
| feature-js | pass | done, 1 review round | 4 | 153,922 | 6,306 | $0.13 | 92 s |
| feature-py | pass | done, 1 review round | 7 | 307,615 | 11,767 | $0.28 | 134 s |

### 2026-10-16, after refused steps are retried once

Same samples and model as Initial, one run per sample.

| Sample | Hidden check | Run | Calls | Tokens in | Tokens out | At API prices | Time |
| --- | --- | --- | --- | --- | --- | --- | --- |
| bugfix-py | pass | done | 5 | 163,449 | 6,280 | $0.16 | 77 s |
| feature-js | pass | done | 8 | 296,584 | 11,613 | $0.31 | 134 s |
| feature-py | pass | review refused twice, both retries passed; stopped at the review-round limit over one removed blank line | 9 | 489,463 | 21,807 | $0.43 | 262 s |

## Timing runner

One run each, whole seconds, one test after another, so compare only runs from a similar machine.

### Initial: 2026-12-25, with `--full`

Commit `efd14f3`, in a Linux cloud container (4 CPUs, 16 GB). Every case passed, 370 s in all.

| Track | Cases | Seconds | Slowest |
| --- | --- | --- | --- |
| orchestrator | 1 | 196 | the baseline run on `efd14f3` |
| hooks | 3 | 14 | test-session-start.sh 5, test-drift.sh 5, test-observer.sh 4 |
| tooling | 4 | 22 | test-refresh-graph.sh 12, test-config.sh 7, test-install-cursor.sh 2 |
| suite | 28 | 138 | test-orchestrator.sh 13, test-refresh-graph.sh 13, test-verify-gate-limits.sh 13 |
