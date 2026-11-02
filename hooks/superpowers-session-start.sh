#!/usr/bin/env bash
# Inject the workflow contract at session start (Cursor, or Claude Code/Codex with `claude`).
# Lives beside planning-with-files hooks; does not replace plan injection.

set -euo pipefail

case "$0" in
  */*|*\\*) SCRIPT_DIR="$(cd "${0%[/\\]*}" && pwd)" ;;
  *) SCRIPT_DIR="$(pwd)" ;;
esac

contract_md="${SCRIPT_DIR}/contract.md"

if [ -r "$contract_md" ]; then
  contract_content="$(<"$contract_md")"
else
  contract_content="Error reading workflow contract at ${contract_md}"
fi

# The code-graph rule only helps where graphify built a graph; elsewhere it is wasted context.
graph_head='## Code graph (optional)'
if [ ! -f "${CURSOR_PROJECT_DIR:-.}/graphify-out/graph.json" ] && [[ "$contract_content" == *"$graph_head"* ]]; then
  graph_rest="${contract_content#*"$graph_head"}"
  [[ "$graph_rest" == *$'\n## '* ]] && graph_rest="## ${graph_rest#*$'\n## '}" || graph_rest=""
  contract_content="${contract_content%%"$graph_head"*}${graph_rest}"
fi

# Sync the log first, so the status line counts what the remote holds; clear and compact keep the same log. $BASH: no PATH lookup.
# A stalled sync must not cost the contract (the hook has a timeout): stop waiting after sync_limit seconds, under that timeout.
sync_limit=${PWF_SYNC_LIMIT:-40}; case $sync_limit in ""|*[!0-9]*) sync_limit=40 ;; esac
sync_start() {
  local f p w; f=$(mktemp) || return 0
  # Own process groups (set -m): the timer stops the sync and the git it started; the sync's end stops the timer and its sleep.
  set -m; "$BASH" "$SCRIPT_DIR/observe-sync.sh" start >"$f" 2>&1 & p=$!
  { sleep "$sync_limit" && kill -- "-$p"; } >/dev/null 2>&1 & w=$!; set +m
  wait "$p" || [ $? -lt 128 ] || echo "[observe-sync] sync still running after ${sync_limit}s; skipped this session."   # observe-sync.sh exits 0 unless killed
  kill -- "-$w" 2>/dev/null || :
  cat "$f"; rm -f "$f"
}
input=; IFS= read -r -t 1 -d '' input || true
observe_status="$({ [[ $input =~ \"source\"[[:space:]]*:[[:space:]]*\"(clear|compact)\" ]] || sync_start; "$BASH" "$SCRIPT_DIR/observe.sh" status 2>/dev/null; })" || observe_status=""
[ -z "$observe_status" ] || contract_content="${contract_content}"$'\n\n'"${observe_status}"

# A session opened at the parent of this plugin's repo skips the repo's own SessionStart setup, so its tests would never run.
for g in "${CURSOR_PROJECT_DIR:-.}"/*/.githooks/pre-push; do
  r=${g%/.githooks/pre-push}
  [ -f "$r/hooks/contract.md" ] && ! git -C "$r" config core.hooksPath >/dev/null 2>&1 &&
    contract_content="${contract_content}"$'\n'"[setup] $r: git hooks are off (its own session setup did not run): git -C $r config core.hooksPath .githooks; install graphify per its README section \"Using it with graphify\""
done

. "$SCRIPT_DIR/json.sh"

contract_escaped=$(escape_for_json "$contract_content")
session_context="<EXTREMELY_IMPORTANT>\n${contract_escaped}\n</EXTREMELY_IMPORTANT>"

# Through cat when there is one: on Windows + Git Bash the host can close stdout before printf
# finishes, and printf's EPIPE then shows as a write error every session.
emit_json() {
  # shellcheck disable=SC2059 # every caller passes a literal format string
  if command -v cat >/dev/null 2>&1; then printf "$@" | cat; else printf "$@"; fi
}

if [ "${1:-}" = "claude" ]; then
  emit_json '{"hookSpecificOutput":{"hookEventName":"SessionStart","additionalContext":"%s"}}\n' "$session_context"
  exit 0
fi

# Cursor workspace hooks expect additional_context
emit_json '{\n  "additional_context": "%s"\n}\n' "$session_context"
exit 0
