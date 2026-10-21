#!/usr/bin/env bash
# .githooks/pre-push, the one copy of the test loop CI runs: it passes when every test passes, fails and prints the
# output of any test that fails, and refuses to run over uncommitted changes.
. "$(dirname "$0")/lib.bash"
mkdir -p "$TMP/repo/tests"; cd "$TMP/repo"; git init -q
echo 'echo fine' > tests/a.sh; git add -A; git commit -qm pass
out=$(bash "$ROOT/.githooks/pre-push" 2>&1) || fail "pre-push failed with every test passing: $out"
echo 'echo broken; exit 1' > tests/b.sh; git add -A; git commit -qm fail
st=0; out=$(bash "$ROOT/.githooks/pre-push" 2>&1) || st=$?
[ "$st" = 1 ] && has "$out" broken && has "$out" "tests/b.sh failed" || fail "pre-push let a failing test through (exit $st): $out"
git rm -q tests/b.sh; git commit -qm fixed; echo x > untracked
refuses bash "$ROOT/.githooks/pre-push"
echo PASS
