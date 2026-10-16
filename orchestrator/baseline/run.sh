#!/usr/bin/env bash
# Token and accuracy baseline: runs each sample through the orchestrator unattended (--auto), then its hidden check.
#   bash orchestrator/baseline/run.sh <out-dir> [sample ...]    (default: every folder in samples/)
set -u
here=$(cd "$(dirname "$0")" && pwd)
out=${1:?usage: run.sh <out-dir> [sample ...]}
shift
[ $# -gt 0 ] || set -- $(ls "$here/samples")
mkdir -p "$out" && out=$(cd "$out" && pwd)
for s in "$@"; do
  (
    repo=$out/$s/repo log=$out/$s.log observe=$out/$s/observe
    rm -rf "${out:?}/$s" && mkdir -p "$repo" && cp -R "$here/samples/$s/project/." "$repo"
    git -C "$repo" init -q -b main && git -C "$repo" config user.name Baseline && git -C "$repo" config user.email baseline@example.invalid
    git -C "$repo" add -A && git -C "$repo" commit -qm "Sample project"
    # An empty observer log changes the session-start hook's text, which got every brainstorm step refused.
    PWF_OBSERVE_ROOT=$observe bash "$here/../../skills/task-observer/scripts/init-workspace.sh" >/dev/null
    start=$(date +%s)
    (cd "$repo" && PWF_OBSERVE_ROOT=$observe node "$here/../src/cli.ts" --auto "$(cat "$here/samples/$s/request.txt")") >"$log" 2>&1
    echo "exit=$? seconds=$(($(date +%s) - start))" >>"$log"
    if python3 -I "$here/check.py" "$s" "$repo" >>"$log" 2>&1; then echo "ACCEPT pass" >>"$log"; else echo "ACCEPT fail" >>"$log"; fi
  ) &
done
wait
python3 -I "$here/summarize.py" "$out"
