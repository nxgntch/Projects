#!/usr/bin/env bash
# Benchmark runner for nxgntch/Projects.
#
# This script is designed to be a thin wrapper around existing baselines and
# tests. It does not change how the plugin behaves; it only runs the existing
# checks in a structured way and prints per-case timings.
#
# Usage (from the repository root):
#   bash orchestrator/benchmark/run.sh <out-dir>
#
# Example:
#   bash orchestrator/benchmark/run.sh /tmp/projects-benchmark
#
# Tracks:
#   - orchestrator: runs orchestrator/baseline/run.sh on its samples.
#   - hooks:       runs focused hook/observer tests.
#   - tooling:     runs representative repository tooling tests.
#   - suite:       (optional) runs all tests/test-*.sh when PROJECTS_BENCHMARK_FULL=1.

set -euo pipefail

here=$(cd "$(dirname "$0")" && pwd)
orchestrator_dir="$here/.."
repo_dir="$here/../.."

out_dir=${1:?usage: run.sh <out-dir>}
mkdir -p "$out_dir"
out_dir=$(cd "$out_dir" && pwd)

run_case() {
  local track=$1; shift
  local case=$1; shift
  local start end status

  printf '== [%s] %s\n' "$track" "$case"
  start=$(date +%s)
  if "$@"; then
    status=ok
  else
    status=fail
  fi
  end=$(date +%s)
  printf '   status=%s seconds=%s\n' "$status" "$((end - start))"
}

# 1. Orchestrator execution: reuse the existing baseline on its samples.
#    This script already enforces a three-runs-per-sample pattern.
if [ -x "$orchestrator_dir/baseline/run.sh" ]; then
  run_case orchestrator baseline bash "$orchestrator_dir/baseline/run.sh" "$out_dir/orchestrator"
else
  printf '!! [orchestrator] baseline/run.sh is missing or not executable; skipping orchestrator track.\n' >&2
fi

# 2. Workflow hooks and skills: focused tests.
for t in \
  "$repo_dir/tests/test-session-start.sh" \
  "$repo_dir/tests/test-observer.sh" \
  "$repo_dir/tests/test-drift.sh"
do
  if [ -x "$t" ]; then
    run_case hooks "$(basename "$t")" bash "$t"
  elif [ -f "$t" ]; then
    printf '!! [hooks] %s exists but is not executable; skipping.\n' "$t" >&2
  fi
done

# 3. Repository tooling: representative checks.
for t in \
  "$repo_dir/tests/test-config.sh" \
  "$repo_dir/tests/test-repo-map.sh" \
  "$repo_dir/tests/test-refresh-graph.sh" \
  "$repo_dir/tests/test-install-cursor.sh"
do
  if [ -x "$t" ]; then
    run_case tooling "$(basename "$t")" bash "$t"
  elif [ -f "$t" ]; then
    printf '!! [tooling] %s exists but is not executable; skipping.\n' "$t" >&2
  fi
done

# 4. Optional full suite: all tests/test-*.sh, gated by PROJECTS_BENCHMARK_FULL.
if [ "${PROJECTS_BENCHMARK_FULL:-0}" = "1" ]; then
  for t in "$repo_dir/tests"/test-*.sh; do
    [ -f "$t" ] || continue
    if [ -x "$t" ]; then
      run_case suite "$(basename "$t")" bash "$t"
    else
      printf '!! [suite] %s exists but is not executable; skipping.\n' "$t" >&2
    fi
  done
fi

printf '== benchmark complete; logs are under %s (or the directory you passed).\n' "$out_dir"
