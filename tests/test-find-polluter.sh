#!/usr/bin/env bash
# find-polluter.sh refuses to run when the path it watches for already exists, instead of reporting every test clean.
set -e
cd "$(dirname "$0")/.."
SCRIPT="$PWD/skills/systematic-debugging/scripts/find-polluter.sh"
tmp=$(mktemp -d); trap 'rm -rf "$tmp"' EXIT
mkdir -p "$tmp/src" "$tmp/polluted" && touch "$tmp/src/a.test.ts"
cd "$tmp"
if out=$(bash "$SCRIPT" polluted 'src/**/*.test.ts' 2>&1); then echo "FAIL: exited 0 with the path already present: $out"; exit 1; fi
echo "$out" | grep -q "already exists" || { echo "FAIL: no 'already exists' message: $out"; exit 1; }
echo "$out" | grep -q "all tests clean" && { echo "FAIL: reported clean: $out"; exit 1; }
echo PASS
