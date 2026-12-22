# Projects benchmark runner

Runs the existing orchestrator baseline and tests as one timed benchmark; it changes nothing the plugin ships.

`run.sh` has four tracks:

1. **Orchestrator:** `orchestrator/baseline/run.sh` on its three samples, three runs each, summarised by its `summarize.py`. This spends your Claude plan: see [`../baseline/README.md`](../baseline/README.md).
2. **Hooks and skills:** focused hook and observer tests.
3. **Repository tooling:** representative repository tests.
4. **Full suite (optional):** every `tests/test-*.sh`, with `--full`.

It needs what the tests need ([`AGENTS.md`](../../AGENTS.md)), and for the orchestrator track Node per `orchestrator/package.json` engines and `npm ci` in `orchestrator/`. From the repository root:

```bash
bash orchestrator/benchmark/run.sh /tmp/projects-benchmark
bash orchestrator/benchmark/run.sh /tmp/projects-benchmark --full   # adds the full suite
```

Each case prints its status and seconds; the baseline writes its logs under `<out-dir>/orchestrator/`. A listed test that no longer exists stops the run before the baseline starts. Use an out-dir outside the repo so the logs are not committed, and record the results in [`docs/specs/benchmarks.md`](../../docs/specs/benchmarks.md).
