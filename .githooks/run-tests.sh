# Sourced by the hooks. run_tests <hook> <action> <test>...: runs the tests side by side (each writes only to its own temp
# dirs), prints each failing test's output (of a passing one only its NOTE: lines) and "<hook>: <test> failed; <action> stopped.", and returns 1 if any failed.
run_tests() {
  local hook=$1 action=$2 out i t failed=0 pids=(); shift 2
  # git gives a hook the repo it runs for (a linked worktree's absolute GIT_DIR; commit -a's index), so a test's own
  # temp repo would write to it; GIT_AUTHOR_DATE would date every commit a test makes.
  unset $(git rev-parse --local-env-vars) GIT_AUTHOR_DATE
  out=$(mktemp -d)
  trap 'kill "${pids[@]}" 2>/dev/null; wait "${pids[@]}" || :; rm -rf "$out"; exit 130' INT TERM   # stopped mid-run: end and reap the tests (an orphan can linger as a zombie), then clean up
  for t in "$@"; do bash "$t" >"$out/${t##*/}" 2>&1 & pids+=($!); done
  t=("$@")
  for i in "${!pids[@]}"; do
    if wait "${pids[i]}"; then grep '^NOTE: ' "$out/${t[i]##*/}" || :; else cat "$out/${t[i]##*/}"; echo "$hook: ${t[i]} failed; $action stopped."; failed=1; fi
  done
  trap - INT TERM; rm -rf "$out"; return "$failed"
}

