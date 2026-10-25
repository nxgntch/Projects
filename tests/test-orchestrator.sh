#!/usr/bin/env bash
# The LangGraph.js orchestrator typechecks and its graph tests pass; needs the Node in orchestrator/package.json engines.
set -e
cd "$(dirname "$0")/../orchestrator"
export TMPDIR; TMPDIR=$(mktemp -d); trap 'rm -rf "$TMPDIR"' EXIT   # the folders the tests make go with it
# The git hooks run this test, so it installs nothing itself: npm ci fetches over the network (better-sqlite3's binary unhashed).
[ node_modules/.package-lock.json -nt package-lock.json ] || { echo "test-orchestrator: orchestrator/node_modules is missing or older than package-lock.json; run npm ci in orchestrator/ (it downloads better-sqlite3's prebuilt binary, which no lockfile hash covers)." >&2; exit 1; }
npm run --silent check
