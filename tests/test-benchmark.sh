#!/usr/bin/env bash
# orchestrator/benchmark/run.sh runs the orchestrator baseline into <out-dir>/orchestrator, then the hook and tooling tests
# it lists, each timed; --full adds every tests/test-*.sh, and a listed test that no longer exists fails the run.
. "$(dirname "$0")/lib.bash"
B=$TMP/repo; mkdir -p "$B/orchestrator/benchmark" "$B/orchestrator/baseline" "$B/tests"
cp orchestrator/benchmark/run.sh "$B/orchestrator/benchmark/"
printf '#!/usr/bin/env bash\necho "baseline ran into $1"\n' > "$B/orchestrator/baseline/run.sh"
for t in session-start observer drift config repo-map refresh-graph install-cursor other; do printf '#!/usr/bin/env bash\necho "ran %s"\n' "$t" > "$B/tests/test-$t.sh"; done
printf '#!/usr/bin/env bash\necho "ran config"; exit 3\n' > "$B/tests/test-config.sh"   # a failing case is reported, and the next one runs
chmod +x "$B"/orchestrator/baseline/run.sh "$B"/tests/*.sh
out=$(bash "$B/orchestrator/benchmark/run.sh" "$TMP/out" 2>&1) || fail "the benchmark failed: $out"
has "$out" "baseline ran into $TMP/out/orchestrator"; has "$out" "ran drift"; has "$out" "ran install-cursor"; lacks "$out" "ran other"
has "$out" "status=ok seconds="; has "$out" "status=fail"; has "$out" "ran repo-map"
exits 2 bash "$B/orchestrator/benchmark/run.sh" "$TMP/out" --ful
out=$(bash "$B/orchestrator/benchmark/run.sh" "$TMP/out" --full 2>&1) || fail "the full benchmark failed: $out"
has "$out" "ran other"
rm "$B/tests/test-observer.sh"
exits 1 bash "$B/orchestrator/benchmark/run.sh" "$TMP/out"; has "$out" "test-observer.sh"; lacks "$out" "baseline ran"   # before the costly baseline
echo PASS
