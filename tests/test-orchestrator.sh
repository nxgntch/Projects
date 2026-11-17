#!/usr/bin/env bash
# The LangGraph.js orchestrator typechecks and its graph tests pass, the baseline summary gives one line per sample, and the
# baseline's hidden check fails each untouched sample; needs the Node in orchestrator/package.json engines.
set -e
cd "$(dirname "$0")/../orchestrator"
export TMPDIR; TMPDIR=$(mktemp -d); trap 'rm -rf "$TMPDIR"' EXIT   # the folders the tests make go with it
# The git hooks run this test, so it installs nothing itself: npm ci fetches over the network (better-sqlite3's binary unhashed).
[ node_modules/.package-lock.json -nt package-lock.json ] || { echo "test-orchestrator: orchestrator/node_modules is missing or older than package-lock.json; run npm ci in orchestrator/ (it downloads better-sqlite3's prebuilt binary, which no lockfile hash covers)." >&2; exit 1; }
npm run --silent check
# The baseline groups a sample's runs (<sample>-<n>.log) into one line, so runs compare by their median, not one noisy run.
d=$(mktemp -d)
printf '  implement: 100 tokens in, 10 out, about $0.10\nDone: every check passed.\nexit=0 seconds=5\nACCEPT pass\n' > "$d/bugfix-py-1.log"
printf '  implement: 100 tokens in, 10 out, about $0.30\nStopped: x\nexit=1 seconds=5\nACCEPT fail\n' > "$d/bugfix-py-2.log"
printf '  implement: 100 tokens in, 10 out, about $0.20\nDone: every check passed.\nexit=0 seconds=5\nACCEPT pass\n' > "$d/bugfix-py-3.log"
out=$(python3 -I baseline/summarize.py "$d")
case $out in *'bugfix-py: 3 runs | acceptance 2/3 | done 2/3 | median $0.20 ($0.10-$0.30) | median calls 1'*) ;; *) echo "test-orchestrator: the baseline summary has no per-sample line: $out" >&2; exit 1 ;; esac
# The hidden check tells a finished sample from an untouched one: on each sample as shipped it fails at its first real case.
for pair in 'bugfix-py:median([1, 2]) = 2, want 1.5' "feature-py:cannot import name 'slugify'" 'feature-js:--version printed'; do
  s=${pair%%:*}; cp -R "baseline/samples/$s/project" "$d/$s"
  if out=$(python3 -I baseline/check.py "$s" "$d/$s" 2>&1); then echo "test-orchestrator: baseline/check.py accepts the untouched $s sample" >&2; exit 1; fi
  case $out in *"${pair#*:}"*) ;; *) echo "test-orchestrator: baseline/check.py failed on the untouched $s sample for another reason: $out" >&2; exit 1 ;; esac
done
