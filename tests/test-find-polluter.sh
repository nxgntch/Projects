#!/usr/bin/env bash
# find-polluter.sh refuses to run when the path it watches for already exists, instead of reporting every test clean.
. "$(dirname "$0")/lib.bash"
SCRIPT="$ROOT/skills/systematic-debugging/scripts/find-polluter.sh"
mkdir -p "$TMP/src" "$TMP/polluted" && touch "$TMP/src/a.test.ts"
cd "$TMP"
if out=$(bash "$SCRIPT" polluted 'src/**/*.test.ts' 2>&1); then fail "exited 0 with the path already present: $out"; fi
echo "$out" | grep -q "already exists" || fail "no 'already exists' message: $out"
echo "$out" | grep -q "all tests clean" && fail "reported clean: $out"
# The same when the pattern matches no test, and when the path is a symlink whose target is gone.
exits 1 bash "$SCRIPT" polluted 'nomatch/*.test.ts'
has "$out" "already exists"
ln -s gone "$TMP/dangling"
exits 1 bash "$SCRIPT" dangling 'src/**/*.test.ts'
has "$out" "already exists"
# A test path with a space reaches npm whole, and a test that reads stdin cannot eat the rest of the list: the last one (fake npm) is the polluter.
mkdir -p "$TMP/sp/src/my tests" "$TMP/sp/bin" && touch "$TMP/sp/src/a.test.ts" "$TMP/sp/src/my tests/b.test.ts"
printf '#!/bin/sh\ncat >/dev/null\ncase "$2" in *"my tests"*) mkdir -p polluted ;; esac\n' > "$TMP/sp/bin/npm" && chmod +x "$TMP/sp/bin/npm"
echo '{}' > "$TMP/sp/package.json"
cd "$TMP/sp"
if out=$(PATH="$TMP/sp/bin:$PATH" bash "$SCRIPT" polluted 'src/**/*.test.ts' 2>&1 </dev/null); then fail "no polluter found among tests, one with a space in its path: $out"; fi
echo "$out" | grep -qF "Test: ./src/my tests/b.test.ts" || fail "the spaced test is not named as the polluter: $out"
# A test that leaves a symlink to a folder it deleted is a polluter too.
mkdir "$TMP/sp/linkbin" && printf '#!/bin/sh\ncase "$2" in *"my tests"*) ln -s gone leftover ;; esac\n' > "$TMP/sp/linkbin/npm" && chmod +x "$TMP/sp/linkbin/npm"
PATH="$TMP/sp/linkbin:$PATH" exits 1 bash "$SCRIPT" leftover 'src/**/*.test.ts'
has "$out" "Test: ./src/my tests/b.test.ts"
# Dependencies' tests under node_modules are not the project's.
mkdir -p "$TMP/sp/node_modules/dep" "$TMP/sp/src/pkg/node_modules/dep" && touch "$TMP/sp/node_modules/dep/c.test.ts" "$TMP/sp/src/pkg/node_modules/dep/d.test.ts"
out=$(PATH="$TMP/sp/bin:$PATH" bash "$SCRIPT" none '**/*.test.ts' 2>&1 </dev/null) || true
echo "$out" | grep -q "Found 2 test files" || fail "node_modules tests were included: $out"
# No matching test file: nothing runs.
out=$(PATH="$TMP/sp/bin:$PATH" bash "$SCRIPT" none 'nomatch/*.test.ts' 2>&1 </dev/null) || fail "no test files should be a clean run: $out"
echo "$out" | grep -q "Testing:" && fail "ran a test with no test files: $out"
lacks "$out" "all tests clean"
# Where npm cannot run a test (no package.json), refuse: running anyway would report every test clean.
mkdir -p "$TMP/nopkg/src" && touch "$TMP/nopkg/src/a.test.ts" "$TMP/nopkg/src/b.test.ts"
cd "$TMP/nopkg"
PATH="$TMP/sp/bin:$PATH" exits 2 bash "$SCRIPT" polluted 'src/*.test.ts'
has "$out" "npm project root"
lacks "$out" "all tests clean"
# The same where every test run fails (no test script, a runner that is not installed): the result proves nothing.
mkdir -p "$TMP/fails/bin" && touch "$TMP/fails/a.test.ts" && echo '{}' > "$TMP/fails/package.json"
printf '#!/bin/sh\nexit 1\n' > "$TMP/fails/bin/npm" && chmod +x "$TMP/fails/bin/npm"
cd "$TMP/fails"
PATH="$TMP/fails/bin:$PATH" exits 2 bash "$SCRIPT" polluted '*.test.ts'
has "$out" "proves nothing"
lacks "$out" "all tests clean"
# Some runs fail: the answer counts them and does not call every test clean.
touch "$TMP/fails/b.test.ts"
printf '#!/bin/sh\n[ "$2" = ./b.test.ts ]\n' > "$TMP/fails/bin/npm"
PATH="$TMP/fails/bin:$PATH" exits 0 bash "$SCRIPT" polluted '*.test.ts'
has "$out" "1 of 2 test runs failed"
lacks "$out" "all tests clean"
echo PASS
