#!/usr/bin/env bash
# The LangGraph.js orchestrator typechecks and its graph tests pass; needs the Node in orchestrator/package.json engines.
set -e
cd "$(dirname "$0")/../orchestrator"
export TMPDIR; TMPDIR=$(mktemp -d); trap 'rm -rf "$TMPDIR"' EXIT   # the folders the tests make go with it
[ node_modules/.package-lock.json -nt package-lock.json ] || npm ci --no-audit --no-fund
npm run --silent check
