#!/usr/bin/env bash
# review-gate.sh: a merge tool call in a session that never loaded requesting-code-review is denied once per pull
# request, naming the skill; a second call for that pull request, or a session that loaded the skill, goes through.
. "$(dirname "$0")/lib.bash"
T=$(mktemp -d "$TMP/XXXXXX")
printf '%s\n' '{"type":"user","message":{"content":"merge it; the contract names requesting-code-review"}}' > "$T/plain.jsonl"
cp "$T/plain.jsonl" "$T/reviewed.jsonl"
printf '%s\n' '{"type":"assistant","message":{"content":[{"type":"tool_use","name":"Skill","input":{"skill":"projects:requesting-code-review"}}]}}' >> "$T/reviewed.jsonl"
merge() { printf '{"session_id":"%s","transcript_path":"%s","tool_name":"mcp__github__merge_pull_request","tool_input":{"owner":"o","repo":"r","pullNumber":%s}}' "$1" "$T/$2.jsonl" "$3" \
  | bash "$ROOT/hooks/review-gate.sh" claude; }
out=$(merge s1 plain 7); has "$out" '"permissionDecision":"deny"'; has "$out" requesting-code-review
[ "$(merge s1 plain 7)" = "{}" ] || fail "the gate denied the same pull request twice"
has "$(merge s1 plain 8)" '"permissionDecision":"deny"'
[ "$(merge s2 reviewed 7)" = "{}" ] || fail "the gate denied a merge after requesting-code-review loaded"
[ "$(echo '{}' | bash "$ROOT/hooks/review-gate.sh" claude)" = "{}" ] || fail "the gate denied a call with no session or transcript"
echo PASS
