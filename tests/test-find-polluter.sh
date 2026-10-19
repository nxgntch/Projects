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
# A test path with a space reaches npm whole, and a test that reads stdin cannot eat the rest of the list: the last one (fake npm) is the polluter.
mkdir -p "$tmp/sp/src/my tests" "$tmp/sp/bin" && touch "$tmp/sp/src/a.test.ts" "$tmp/sp/src/my tests/b.test.ts"
printf '#!/bin/sh\ncat >/dev/null\ncase "$2" in *"my tests"*) mkdir -p polluted ;; esac\n' > "$tmp/sp/bin/npm" && chmod +x "$tmp/sp/bin/npm"
cd "$tmp/sp"
if out=$(PATH="$tmp/sp/bin:$PATH" bash "$SCRIPT" polluted 'src/**/*.test.ts' 2>&1 </dev/null); then echo "FAIL: no polluter found among tests, one with a space in its path: $out"; exit 1; fi
echo "$out" | grep -qF "Test: ./src/my tests/b.test.ts" || { echo "FAIL: the spaced test is not named as the polluter: $out"; exit 1; }
# Dependencies' tests under node_modules are not the project's.
mkdir -p "$tmp/sp/node_modules/dep" "$tmp/sp/src/pkg/node_modules/dep" && touch "$tmp/sp/node_modules/dep/c.test.ts" "$tmp/sp/src/pkg/node_modules/dep/d.test.ts"
out=$(PATH="$tmp/sp/bin:$PATH" bash "$SCRIPT" none '**/*.test.ts' 2>&1 </dev/null) || true
echo "$out" | grep -q "Found 2 test files" || { echo "FAIL: node_modules tests were included: $out"; exit 1; }
# No matching test file: nothing runs.
out=$(PATH="$tmp/sp/bin:$PATH" bash "$SCRIPT" none 'nomatch/*.test.ts' 2>&1 </dev/null) || { echo "FAIL: no test files should be a clean run: $out"; exit 1; }
echo "$out" | grep -q "Testing:" && { echo "FAIL: ran a test with no test files: $out"; exit 1; }
echo PASS
