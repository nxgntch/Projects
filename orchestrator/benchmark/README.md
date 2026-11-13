# Projects benchmark runner

This directory holds a lightweight benchmark harness for the `nxgntch/Projects` repository. It does **not** change the plugin's shipped behaviour; it only runs existing baselines and tests in a structured way.

The harness is organised into four tracks, matching the plan:

1. **Orchestrator execution** – reuse `orchestrator/baseline/run.sh` on the three sample tasks, three runs each, and summarise cost and correctness with the existing `summarize.py`.
2. **Workflow hooks and skills** – run the focused hook/observer tests.
3. **Repository tooling** – run representative repository tests and checks.
4. **Full suite (optional)** – run every `tests/test-*.sh` as a heavier benchmark.

## Requirements

- A POSIX shell with `bash` (the same requirement as the rest of the repository).
- Python 3.8+ for the orchestrator baseline scripts.
- Node satisfying `orchestrator/package.json` engines, with `npm ci` already run in `orchestrator/`.

## Usage

From the repository root (`C:\nxgntch\Projects` in this environment):

```bash
bash orchestrator/benchmark/run.sh /tmp/projects-benchmark
```

This will:

- Run the orchestrator baseline on its three samples (nine runs total) and write logs under `/tmp/projects-benchmark/orchestrator/`.
- Run focused hook/skill tests and a subset of repository tooling tests, printing per-case timings.
- Print a high-level textual summary to stdout.

To opt into a heavier run that executes **all** `tests/test-*.sh` as a "full suite" track, set `PROJECTS_BENCHMARK_FULL=1`:

```bash
PROJECTS_BENCHMARK_FULL=1 bash orchestrator/benchmark/run.sh /tmp/projects-benchmark
```

Results are currently textual; they reuse the existing baseline summary and test outputs. A future extension can add a JSON schema and machine-readable ledger without breaking this interface.
