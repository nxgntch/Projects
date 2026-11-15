#!/usr/bin/env bash
# Benchmark runner for this repo: times the orchestrator baseline and the tests below; it changes nothing the plugin ships.
#   bash orchestrator/benchmark/run.sh <out-dir> [--full]
# Tracks: orchestrator (baseline/run.sh on its samples, logs in <out-dir>/orchestrator), hooks (hook and observer tests),
# tooling (repository tooling tests); --full adds every tests/test-*.sh as the suite track.
set -euo pipefail
usage="usage: run.sh <out-dir> [--full]"
here=$(cd "$(dirname "$0")" && pwd)
tests_dir="$here/../../tests"
out_dir=${1:?$usage}
[ -z "${2:-}" ] || [ "$2" = --full ] || { echo "$usage" >&2; exit 2; }
hooks=(test-session-start.sh test-observer.sh test-drift.sh)
tooling=(test-config.sh test-repo-map.sh test-refresh-graph.sh test-install-cursor.sh)
# Before the baseline's nine model runs: a renamed test must not drop out of the benchmark unnoticed.
for t in "${hooks[@]}" "${tooling[@]}"; do
  [ -f "$tests_dir/$t" ] || { echo "run.sh: tests/$t no longer exists; update its track in this script." >&2; exit 1; }
done
mkdir -p "$out_dir"
out_dir=$(cd "$out_dir" && pwd)

# run_case <track> <case> <command...>: runs the command and prints its status and seconds.
run_case() {
  local track=$1 case=$2 start status=ok; shift 2
  printf '== [%s] %s\n' "$track" "$case"
  start=$(date +%s)
  "$@" || status=fail
  printf '   status=%s seconds=%s\n' "$status" "$(($(date +%s) - start))"
}

run_case orchestrator baseline bash "$here/../baseline/run.sh" "$out_dir/orchestrator"
for t in "${hooks[@]}"; do run_case hooks "$t" bash "$tests_dir/$t"; done
for t in "${tooling[@]}"; do run_case tooling "$t" bash "$tests_dir/$t"; done
if [ "${2:-}" = --full ]; then
  for t in "$tests_dir"/test-*.sh; do run_case suite "${t##*/}" bash "$t"; done
fi
printf '== benchmark complete; the baseline logs are in %s\n' "$out_dir/orchestrator"
