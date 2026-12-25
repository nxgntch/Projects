#!/usr/bin/env bash
# Runs test files one by one to find which one creates unwanted files/state
# Run from the project root: it finds and runs tests from the current directory.
# Usage: bash find-polluter.sh <file_or_dir_to_check> <test_pattern>
# Example: bash find-polluter.sh 'packages/core/.git' 'src/**/*.test.ts'

set -e

if [ $# -ne 2 ]; then
  echo "Usage: $0 <file_to_check> <test_pattern>"
  echo "Example: $0 'packages/core/.git' 'src/**/*.test.ts'"
  exit 1
fi

POLLUTION_CHECK="$1"
TEST_PATTERN="$2"

echo "🔍 Searching for test that creates: $POLLUTION_CHECK"
echo "Test pattern: $TEST_PATTERN"
echo ""

# Get list of test files (find . emits ./-prefixed paths, so accept the
# pattern written with or without a leading ./)
TEST_PATTERN="${TEST_PATTERN#./}"
# find -path can't match '**/' against zero directory levels, so a pattern
# like src/**/*.test.ts would skip src/top.test.ts; also try the pattern
# with '**/' collapsed to cover files directly under the base directory.
TEST_FILES=$(find . -name node_modules -prune -o \( -path "./$TEST_PATTERN" -o -path "./${TEST_PATTERN//\*\*\//}" \) -print | sort -u)
if [ -z "$TEST_FILES" ]; then
  TOTAL=0
else
  TOTAL=$(printf '%s\n' "$TEST_FILES" | wc -l | tr -d ' ')
fi

echo "Found $TOTAL test files"
echo ""
if [ -e "$POLLUTION_CHECK" ] || [ -L "$POLLUTION_CHECK" ]; then
  echo "❌ $POLLUTION_CHECK already exists, so no test can be shown to create it. Remove it, or watch a path only a test would create."
  exit 1
fi

[ "$TOTAL" -gt 0 ] || { echo "No test file matches the pattern, so nothing was checked."; exit 0; }

[ -f package.json ] && command -v npm >/dev/null || { echo "Run from the npm project root (package.json, npm on PATH)" >&2; exit 2; }

COUNT=0
FAILED=0
while IFS= read -r TEST_FILE; do
  COUNT=$((COUNT + 1))

  echo "[$COUNT/$TOTAL] Testing: $TEST_FILE"

  # Run the test
  npm test "$TEST_FILE" > /dev/null 2>&1 < /dev/null || FAILED=$((FAILED + 1))

  # Check if pollution appeared
  if [ -e "$POLLUTION_CHECK" ] || [ -L "$POLLUTION_CHECK" ]; then
    echo ""
    echo "🎯 FOUND POLLUTER!"
    echo "   Test: $TEST_FILE"
    echo "   Created: $POLLUTION_CHECK"
    echo ""
    echo "Pollution details:"
    ls -la "$POLLUTION_CHECK"
    echo ""
    echo "To investigate:"
    echo "  npm test \"$TEST_FILE\"    # Run just this test"
    echo "  cat \"$TEST_FILE\"         # Review test code"
    exit 1
  fi
done <<EOF
$TEST_FILES
EOF

echo ""
[ "$FAILED" -lt "$COUNT" ] || { echo "No test run passed, so this result proves nothing. Run npm test on one of these files to see why." >&2; exit 2; }
[ "$FAILED" -eq 0 ] || { echo "No polluter found, but $FAILED of $COUNT test runs failed, and a failed run may stop before the part that pollutes."; exit 0; }
echo "✅ No polluter found - all tests clean!"
exit 0
