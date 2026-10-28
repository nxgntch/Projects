#!/usr/bin/env bash
# verify-gate.sh: the first commit, push or pull request in a session that never loaded verification-before-completion
# is denied once, naming the skill; any other command, a second try, or a session that loaded the skill by a Skill call
# or its slash command goes through.
. "$(dirname "$0")/lib.bash"
T=$(mktemp -d "$TMP/XXXXXX")
printf '%s\n' '{"type":"user","message":{"content":"push it; the contract names verification-before-completion"}}' > "$T/plain.jsonl"
cp "$T/plain.jsonl" "$T/verified.jsonl"
printf '%s\n' '{"type":"assistant","message":{"content":[{"type":"tool_use","name":"Skill","input":{"skill":"projects:verification-before-completion"}}]}}' >> "$T/verified.jsonl"
cp "$T/plain.jsonl" "$T/slash.jsonl"; printf '%s\n' '{"type":"user","message":{"content":"<command-name>/projects:verification-before-completion</command-name>"}}' >> "$T/slash.jsonl"
gate() { bash "$ROOT/hooks/verify-gate.sh" claude; }
run() { printf '{"session_id":"%s","transcript_path":"%s","tool_name":"Bash","tool_input":{"command":"%s","description":"x"}}' "$1" "$T/$2.jsonl" "$3" | gate; }
deny='"permissionDecision":"deny"'
out=$(run s1 plain 'git commit -m fix'); has "$out" "$deny"; has "$out" verification-before-completion; has "$out" "Nothing in this command ran"
[ "$(run s1 plain 'git push -u origin b')" = "{}" ] || fail "the gate denied twice in one session"
[ "$(run s2 plain 'ls -la')" = "{}" ] || fail "the gate denied a command that is no commit, push or pull request"
[ "$(printf '{"session_id":"s2","transcript_path":"%s","tool_name":"Bash","tool_input":{"command":"ls","description":"git push"}}' "$T/plain.jsonl" | gate)" = "{}" ] || fail "the gate read the description, not the command"
has "$(run s2 plain 'git -C \"/a b\" push')" "$deny"
has "$(run s3 plain 'npm test && gh pr create --draft')" "$deny"
has "$(printf '{"session_id":"s4","transcript_path":"%s","tool_name":"mcp__github__create_pull_request","tool_input":{"owner":"o","repo":"r"}}' "$T/plain.jsonl" | gate)" "$deny"
[ "$(run s5 verified 'git commit -m fix')" = "{}" ] || fail "the gate denied a commit after verification-before-completion loaded"
[ "$(run s6 slash 'git commit -m fix')" = "{}" ] || fail "the gate denied a commit after the slash command loaded the skill"
[ "$(echo '{}' | gate)" = "{}" ] || fail "the gate denied a call with no session or transcript"
# The deny reply is valid JSON naming the skill; a Windows transcript path (\\ in JSON) is still read.
has "$(run s8 plain 'git commit -m x' | json '["hookSpecificOutput"]["permissionDecisionReason"]')" verification-before-completion
cp "$T/verified.jsonl" "$T/"'win\path.jsonl'
[ "$(run s9 'win\\path' 'git commit -m x')" = "{}" ] || fail "a transcript path with an escaped backslash was not read"
echo PASS
