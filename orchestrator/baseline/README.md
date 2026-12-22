# Orchestrator baseline

Measures what a run costs and whether its code is right, on three fixed sample tasks, so a change to the skills or the orchestrator can be compared against the same work.

```bash
bash orchestrator/baseline/run.sh /tmp/baseline              # every sample, three runs each
bash orchestrator/baseline/run.sh /tmp/baseline bugfix-py    # one sample, three runs
```

Each sample in `samples/<name>/` has a `project/` (copied into a fresh git repo under the out-dir for each run) and a `request.txt` (passed to `src/cli.ts --auto`). After each run, `check.py` tests the result with cases the model never saw; `summarize.py` then totals the per-call token lines from each `<name>-<n>.log` and gives one line per sample: acceptance, done, median cost with its range, and median calls.

- **Cost:** it runs the orchestrator's default model on your Claude plan, three runs per sample, the samples side by side (three at a time with all three samples).
- **Observer log:** each run gets its own `PWF_OBSERVE_ROOT` under the out-dir, so the runs' observations stay out of your log.
- **Three runs per sample**, because one run is noisy (the same controls cost $0.43 and $0.87 on 2026-10-16: see Results); compare the per-sample medians, not single runs.

## Results

Every recorded run is in [`docs/specs/benchmarks.md`](../../docs/specs/benchmarks.md): its Initial, Previous and Current runs, with the others under Earlier runs. Add each new run there, as that file says.
