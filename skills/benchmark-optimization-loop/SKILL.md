---
name: benchmark-optimization-loop
description: "Use when asked to make something faster, try many variants, or benchmark latency, throughput, memory or cost: a measured loop (baseline, one-hypothesis variants, a correctness gate) that promotes the fastest safe variant with its commands."
---

# Benchmark Optimization Loop

Turn "make it 20x faster" or "try 50 recursive optimizations" into a bounded, measured loop that can actually improve a system.

## Rules

1. Do not optimize until these exist:
   - the operation being optimized;
   - the correctness gate that must stay green;
   - the metric: wall time, p95 latency, rows/sec, cost/run, memory, error rate;
   - the current baseline;
   - the search budget: max variants, max time, max spend, max data impact.
2. If the user asks for an unrealistic target, keep the ambition but make the loop bounded and measurable.
3. Each variant tests one hypothesis, on the same input shape as the baseline.
4. Reject any variant that fails correctness, safety or reproducibility.
5. Stop when the improvement is within noise, correctness fails, cost exceeds the budget, or the search starts changing more variables than it can explain.
6. Say "best measured safe variant", not "global optimum", unless the search space was actually exhaustive.

## Method

### Loop

1. Measure the baseline.
2. Identify bottlenecks from evidence.
3. Generate variants that test one hypothesis each.
4. Run variants with the same input shape.
5. Reject variants that fail correctness, safety, or reproducibility.
6. Promote the fastest safe variant.
7. Codify the winning path in a script, command, test, config, or doc.
8. Rerun the baseline and winner to confirm the delta.

### Variant table

Track every variant in a table like this one (the commands are an example):

```text
Variant | Hypothesis | Command | Time | Correct? | Notes
baseline | current path | npm run job | 120s | yes | stable
batch-500 | fewer round trips | npm run job -- --batch 500 | 42s | yes | winner
parallel-8 | more workers | npm run job -- --workers 8 | 31s | no | rate limited
```

### Recursive search

For recursive or hyperparameter work:

- persist every run to a ledger;
- compare against the prior accepted winner, not only the previous run;
- keep a holdout or replay check;
- stop as Rule 5 says.

## Check

A variant cannot become the new default until:

- correctness tests pass;
- the performance delta is repeated or explained;
- rollback is obvious;
- the change is encoded in source control or a durable runbook;
- the final summary includes exact commands and measurements.

## Files

- `LICENSE`: the upstream license named in the credit below.

Adapted from benchmark-optimization-loop in ECC 2.2.3 by Affaan Mustafa (affaan-m/ECC), MIT licensed (see LICENSE); reshaped into this plugin's skill format.
