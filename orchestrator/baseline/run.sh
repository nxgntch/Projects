#!/usr/bin/env bash
# Token and accuracy baseline: runs each sample three times through the orchestrator unattended (--auto), each run then its hidden check;
# the samples run side by side, a sample's runs one after another.
#   bash orchestrator/baseline/run.sh <out-dir> [sample ...]    (default: every folder in samples/)
set -u
here=$(cd "$(dirname "$0")" && pwd)
out=${1:?usage: run.sh <out-dir> [sample ...]}
shift
[ $# -gt 0 ] || set -- $(ls "$here/samples")
mkdir -p "$out" && out=$(cd "$out" && pwd)
for s in "$@"; do
  (
    for n in 1 2 3; do
      repo=$out/$s-$n/repo log=$out/$s-$n.log observe=$out/$s-$n/observe
      rm -rf "${out:?}/$s-$n" && mkdir -p "$repo" && cp -R "$here/samples/$s/project/." "$repo"
      git -C "$repo" init -q -b main && git -C "$repo" config user.name Baseline && git -C "$repo" config user.email baseline@example.invalid
      git -C "$repo" add -A && git -C "$repo" commit -qm "Sample project"
      start=$(date +%s)
      (cd "$repo" && PWF_OBSERVE_ROOT=$observe node "$here/../src/cli.ts" --auto "$(cat "$here/samples/$s/request.txt")") >"$log" 2>&1
      echo "exit=$? seconds=$(($(date +%s) - start))" >>"$log"
      if python3 -I "$here/check.py" "$s" "$repo" >>"$log" 2>&1; then echo "ACCEPT pass" >>"$log"; else echo "ACCEPT fail" >>"$log"; fi
    done
  ) &
done
wait
python3 -I "$here/summarize.py" "$out"
