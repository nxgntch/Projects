#!/usr/bin/env bash
# Inject the workflow contract at session start (Cursor, or Claude Code/Codex with `claude`).
# Lives beside planning-with-files hooks; does not replace plan injection.
# A start after /clear or a compaction removes that session's gate marks (hooks/json.sh gate_asked), no-plan nudge marks
# and observer stop ask, and records the transcript's length (pwf-cut) for skill_gate_open; every start removes those
# records and marks older than limits.hookCacheDays, and the first one records the session's git hooks for verify-gate.sh; in Claude
# Code each start also puts git-wrapper/git first on the Bash tool's PATH (CLAUDE_ENV_FILE).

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
. "$SCRIPT_DIR/json.sh"
case ${PWF_SYNC_LIMIT:-} in *[!0-9]*) PWF_SYNC_LIMIT= ;; esac; sync_limit=${PWF_SYNC_LIMIT:-$CFG_SYNC_SECONDS}
# Per-session marks of sessions long gone: a session whose mark goes this way is asked once more.
find "$HOOK_CACHE"/pwf-*-gate "$HOOK_CACHE/pwf-nudge" "$HOOK_CACHE/pwf-hooks" "$HOOK_CACHE/pwf-cut" -type f -mtime "+$CFG_CACHE_DAYS" -delete 2>/dev/null || :
find "$HOOK_CACHE/pwf-hooks" -mindepth 1 -type d -empty -delete 2>/dev/null || :   # a record folder its files left, or a session with no repo
# A /clear empties the context but can keep the session id: what the gates asked this session before it no longer holds.
INPUT=$input
# A /clear or a compaction empties or condenses the context: what the gates and reminders asked this session no longer
# holds, and a skill loaded before it is no longer in front of the model (pwf-cut: the transcript's length now, which
# skill_gate_open reads past).
reset_asks() {
  local re='"transcript_path"[[:space:]]*:[[:space:]]*"(([^"\\]|\\.)*)"' a="$HOOK_CACHE/pwf-observe/stop-asked"
  rm -f "$HOOK_CACHE"/pwf-*-gate/"$SID" "$HOOK_CACHE/pwf-nudge/$SID" "$HOOK_CACHE/pwf-nudge/$SID.asked"
  [ ! -f "$a" ] || { grep -vxF "$SID" "$a" > "$a.new"; mv "$a.new" "$a"; }
  [[ $input =~ $re ]] && mkdir -p "$HOOK_CACHE/pwf-cut" && wc -l < "${BASH_REMATCH[1]//\\\\/\\}" > "$HOOK_CACHE/pwf-cut/$SID"
}
if [[ $input =~ \"source\"[[:space:]]*:[[:space:]]*\"(clear|compact)\" ]]; then ! input_sid || reset_asks 2>/dev/null || :; fi
# The git hooks this session starts with, for the start folder's repo and each repo one folder down; written
# once a session (a start after /clear or a compaction keeps the first), so verify-gate.sh refuses a commit or push once they are weaker.
hooks_record() {
  local base d="$HOOK_CACHE/pwf-hooks/$SID" r top; base=$(project_dir); base=${base:-.}
  [ ! -d "$d" ] && mkdir -p "$d" || return 0
  set -- "$base" "$base"/*/.git; set -- "${@%/.git}"   # the start folder's repo, and every repo one folder down
  for r; do
    top=$(git -C "$r" rev-parse --show-toplevel 2>/dev/null) || continue
    { printf '%s\n' "$top"; hooks_state "$top"; } > "$d/$(printf '%s' "$top" | cksum | cut -d' ' -f1)"
  done
}
! input_sid || hooks_record 2>/dev/null || :
# Claude Code: git-wrapper/git goes first on the Bash tool's PATH, so a commit or push is checked after bash has parsed
# it, against this session's hooks record.
[ -z "${CLAUDE_ENV_FILE:-}" ] || printf 'export PATH=%q:"$PATH" PWF_SESSION_ID=%q\n' "$SCRIPT_DIR/git-wrapper" "${SID-}" >> "$CLAUDE_ENV_FILE" 2>/dev/null || :
observe_status="$({ [[ $input =~ \"source\"[[:space:]]*:[[:space:]]*\"(clear|compact)\" ]] || sync_start; "$BASH" "$SCRIPT_DIR/observe.sh" status 2>/dev/null; })" || observe_status=""
[ -z "$observe_status" ] || contract_content="${contract_content}"$'\n\n'"${observe_status}"

# A session opened at the parent of this plugin's repo skips the repo's own SessionStart setup, so its tests would never run:
# turn its hooks on here, as that setup would (an agent in auto mode may be refused the command), else name the step.
# Only for a clone whose origin has the plugin repo's owner: a repo can copy these files, not the origin its cloner chose.
cfg=$(<"$SCRIPT_DIR/../config/config.json"); re='"repo":[[:space:]]*"([^/"]+)/'; owner=
[[ $cfg =~ $re ]] && owner=${BASH_REMATCH[1]}
for g in "${CURSOR_PROJECT_DIR:-.}"/*/.githooks/pre-push; do
  r=${g%/.githooks/pre-push}
  [ -f "$r/hooks/contract.md" ] && ! git -C "$r" config core.hooksPath >/dev/null 2>&1 || continue
  o=$(git -C "$r" remote get-url origin 2>/dev/null) || o=; o=${o%/}; o=${o%.git}; o=${o%/*}; o=${o##*[/:]}
  if [ "$o" = "$owner" ] && git -C "$r" config core.hooksPath .githooks 2>/dev/null; then m="turned its git hooks on (core.hooksPath .githooks), as its own session setup did not run"
  else m="git hooks are off (its own session setup did not run): git -C $r config core.hooksPath .githooks"; fi
  contract_content="${contract_content}"$'\n'"[setup] $r: $m; install graphify per its README section \"Using it with graphify\""
done

# Through cat when there is one: on Windows + Git Bash the host can close stdout before printf
# finishes, and printf's EPIPE then shows as a write error every session.
reply() { hook_context "${1:-cursor}" SessionStart "<EXTREMELY_IMPORTANT>"$'\n'"$contract_content"$'\n'"</EXTREMELY_IMPORTANT>"; }
if command -v cat >/dev/null 2>&1; then reply "${1:-}" | cat; else reply "${1:-}"; fi
