# Sourced by the hooks. run_tests <hook> <action> <test>...: runs the tests side by side (each writes only to its own temp
# dirs), prints each failing test's output and "<hook>: <test> failed; <action> stopped.", and returns 1 if any failed.
run_tests() {
  local hook=$1 action=$2 out i t failed=0 pids=(); shift 2
  out=$(mktemp -d)
  trap 'kill "${pids[@]}" 2>/dev/null; wait "${pids[@]}" || :; rm -rf "$out"; exit 130' INT TERM   # stopped mid-run: end and reap the tests (an orphan can linger as a zombie), then clean up
  for t in "$@"; do bash "$t" >"$out/${t##*/}" 2>&1 & pids+=($!); done
  for i in "${!pids[@]}"; do
    wait "${pids[i]}" || { t=("$@"); cat "$out/${t[i]##*/}"; echo "$hook: ${t[i]} failed; $action stopped."; failed=1; }
  done
  trap - INT TERM; rm -rf "$out"; return "$failed"
}
