---
name: benchmark-optimization-loop
description: "You MUST use this when asked to speed something up, even just to say how, try many variants, run recursive optimization, benchmark latency, throughput or cost, or pick the best implementation by repeated measured tests: a measured loop (baseline, one-hypothesis variants, a correctness gate) that promotes the best safe variant with reproducible commands."
license: MIT
---

# Benchmark Optimization Loop

Turn the user's goal ("make it 20x faster", "try 50 recursive optimizations", "get the totals right") into a bounded, measured loop that can actually improve a system.

## Rules

1. Start with what the user needs to accomplish, then choose the benchmark. A request to improve correctness or quality need not become a speed optimization. Reuse an existing adequate regression check for a one-off fix; do not add a search loop without a reason.
2. Do not optimize until these exist:
   - the user task, the operation being optimized, and the desired outcome;
   - the success threshold, and the correctness gate with any other quality, safety or behavior constraints, all of which must stay green;
   - the primary metric, its direction and definition: for example wall time, p95 latency, rows/sec, cost/run (or per resolved task), memory, error rate, task completion rate, discrepancy amount, rubric score;
   - representative inputs, with independent expected results or a calibrated rubric;
   - the current baseline, with the implementation, input, evaluator and environment versions needed to rerun it;
   - the search budget: max variants, max time, max spend, max data impact.
3. Reuse confirmed requirements and authorization. If a material success threshold or tradeoff is missing, propose a concrete choice and get the user's decision. A plan-only request stays a plan; paid calls, production load and deployment keep their existing authorization boundaries.
4. If the user asks for an unrealistic target, keep the ambition but make the loop bounded and measurable.
5. Freeze the metric, sample set, expected results and evaluator for the comparison. Expected results must never be copied from the candidate implementation. Judge hard constraints separately from aggregate scores. For subjective quality, calibrate the rubric against accepted examples and record reviewer disagreement: the optimizing agent's self-score alone is not acceptance evidence.
6. Record why the metric represents the user outcome. A proxy may help diagnosis, but improving it does not by itself prove the user's task improved.
7. Optimize the implementation, never quietly lower the standard. If a sample or evaluator is wrong, document the evidence; a change to what success means needs the user's confirmation, gets a version, and reruns both baseline and candidate under the new rules, keeping the original evidence.

## Method

### Loop

1. Measure the baseline, reusing reliable prior evidence only when it is comparable.
2. Identify the gap (bottlenecks, failures) from evidence relevant to the user goal.
3. Generate variants that test one hypothesis each.
4. Run variants with the same input shape and evaluation rules, under comparable conditions; record failures, timeouts, retries and their costs.
5. Reject variants that fail correctness, another hard constraint, safety, or reproducibility.
6. Promote the best measured safe variant against the agreed objective.
7. Codify the winning path in a script, command, test, config, or doc.
8. Rerun the baseline and winner to confirm the delta, then run the agreed independent acceptance check before declaring the goal met.

Keep a ledger line per run: hypothesis, exact command, implementation and benchmark versions, case counts, primary result, hard-constraint results, failures and retries, where the evidence is, and the keep/reject decision. Failures stay in task-level denominators: a statistic over successes only is reported beside the failure and timeout rates, and single attempts are kept apart from complete tasks.

### Variant tables

The values are illustrative, not measured evidence or default targets. For a speed goal:

```text
Variant | Hypothesis | Command | Time | Correct? | Notes
baseline | current path | npm run job | 120s | yes | stable
batch-500 | fewer round trips | npm run job -- --batch 500 | 42s | yes | winner
parallel-8 | more workers | npm run job -- --workers 8 | 31s | no | rate limited
```

For a correctness goal (here independently supplied reconciliation totals define the measure; a faster run never excuses wrong totals):

```text
Variant | Hypothesis | Critical mismatches | All periods processed? | Decision
baseline | current mapping | 4 | yes | baseline
mapping-fix | handle missing category | 0 | yes | candidate for acceptance
skip-errors | omit failing periods | 0 | no | reject: incomplete task
```

### Recursive search

For recursive or hyperparameter work:

- persist every run to a ledger;
- compare against the prior accepted winner, not only the previous run;
- keep a holdout or replay check; a known replay check is regression evidence, not an independent generalization check, so also keep independent acceptance cases where feasible, with their answers hidden from the search;
- once acceptance feedback informs further tuning, those cases become development evidence: get fresh independent cases for final acceptance;
- stop when improvement is within noise, the accepted winner fails correctness or another hard constraint, cost exceeds the budget, or the search starts changing more variables than it can explain; keep the last winner that passes every hard constraint and report the gap;
- stop optional search once the requested goal is met.

Use phrases like "best measured safe variant" instead of "global optimum" unless the search space was actually exhaustive. With no independent cases, say so instead of claiming independent acceptance.

## Check

A variant cannot become the new default until:

- correctness tests and every other hard constraint pass;
- the objective's measured delta is repeated or explained;
- the agreed acceptance check supports the user goal, with untested paths and proxy-only results named;
- rollback is obvious;
- the change is encoded in source control or a durable runbook;
- the final summary includes exact commands, versions, measurements and limits.

Report benchmark success, independent acceptance, and deployed user outcomes separately. With deployment authorized, follow the project's release process and check the deployed version against the same user-outcome definition; otherwise report the candidate's pre-deployment status. This skill installs no scheduler and grants no release authority.

## Files

- `LICENSE`: the upstream license named in the credit below.

Adapted from benchmark-optimization-loop in ECC 2.2.3 by Affaan Mustafa (affaan-m/ECC, main at 3bb22fd3, with the outcome-first rework from ceddd88f and 845f0a01), MIT licensed (see LICENSE); reshaped into this plugin's skill format, its tool, related-skill and source sections left out.
