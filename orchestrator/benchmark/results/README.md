# Benchmark results

This folder is a suggested destination for benchmark outputs when running:

```bash
bash orchestrator/benchmark/run.sh orchestrator/benchmark/results
```

The `run.sh` script will:

- Create the output directory if needed.
- Place orchestrator baseline logs under `results/orchestrator/`.
- Print timings and statuses for hook/skill and tooling tests to stdout.

You can also point `run.sh` at any other writable directory (for example, under `/tmp/` or another workspace-specific location) to avoid committing benchmark artefacts.
