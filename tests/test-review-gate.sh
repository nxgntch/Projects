#!/usr/bin/env bash
# review-gate.sh: a merge tool call in a session that never loaded requesting-code-review is denied once per pull
# request (by owner, repo and number), naming the skill; a second call for that pull request, or a session that loaded the
# skill by a Skill call or its slash command, goes through.
. "$(dirname "$0")/lib.bash"
T=$(mktemp -d "$TMP/XXXXXX")
printf '%s\n' '{"type":"user","message":{"content":"merge it; the contract names requesting-code-review"}}' > "$T/plain.jsonl"
cp "$T/plain.jsonl" "$T/reviewed.jsonl"
printf '%s\n' '{"type":"assistant","message":{"content":[{"type":"tool_use","name":"Skill","input":{"skill":"projects:requesting-code-review"}}]}}' >> "$T/reviewed.jsonl"
merge() { printf '{"session_id":"%s","transcript_path":"%s","tool_name":"mcp__github__merge_pull_request","tool_input":{"owner":"%s","repo":"%s","%s":%s}}' "$1" "$T/$2.jsonl" "${6:-o}" "${4:-r}" "${5:-pullNumber}" "$3" \
  | bash "$ROOT/hooks/review-gate.sh" claude; }
out=$(merge s1 plain 7); has "$out" '"permissionDecision":"deny"'; has "$out" requesting-code-review
[ "$(merge s1 plain 7)" = "{}" ] || fail "the gate denied the same pull request twice"
has "$(merge s1 plain 8)" '"permissionDecision":"deny"'
has "$(merge s1 plain 7 other)" '"permissionDecision":"deny"'
has "$(merge s1 plain 7 r pullNumber other)" '"permissionDecision":"deny"'   # same repo and number, another owner
has "$(merge s1 plain 9 r pull_number)" '"permissionDecision":"deny"'; [ "$(merge s1 plain 9 r pull_number)" = "{}" ] || fail "pull_number was not remembered"
cp "$T/plain.jsonl" "$T/slash.jsonl"; printf '%s\n' '{"type":"user","message":{"content":"<command-name>/projects:requesting-code-review</command-name>"}}' >> "$T/slash.jsonl"
[ "$(merge s3 slash 7)" = "{}" ] || fail "the gate denied a merge after the slash command loaded the skill"
[ "$(merge s2 reviewed 7)" = "{}" ] || fail "the gate denied a merge after requesting-code-review loaded"
[ "$(echo '{}' | bash "$ROOT/hooks/review-gate.sh" claude)" = "{}" ] || fail "the gate denied a call with no session or transcript"
# The deny reply is valid JSON naming the skill; a Windows transcript path (\\ in JSON) is still read.
has "$(merge s8 plain 9 | json '["hookSpecificOutput"]["permissionDecisionReason"]')" requesting-code-review
cp "$T/reviewed.jsonl" "$T/"'win\path.jsonl'
[ "$(merge s9 'win\\path' 7)" = "{}" ] || fail "a transcript path with an escaped backslash was not read"
echo PASS
