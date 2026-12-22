#!/usr/bin/env bash
# review-gate.sh: a merge tool call, gh pr merge or a gh api pulls/<n>/merge write in a session that never loaded requesting-code-review is denied once per pull
# request (by owner, repo and number), naming the skill; a second call for that pull request, or a session that loaded the
# skill by a Skill call or its slash command, goes through.
. "$(dirname "$0")/lib.bash"
T=$(mktemp -d "$TMP/XXXXXX")
printf '%s\n' '{"type":"user","message":{"content":"merge it; the contract names requesting-code-review"}}' > "$T/plain.jsonl"
cp "$T/plain.jsonl" "$T/reviewed.jsonl"
skill_line requesting-code-review >> "$T/reviewed.jsonl"
merge() { printf '{"session_id":"%s","transcript_path":"%s","tool_name":"mcp__github__merge_pull_request","tool_input":{"owner":"%s","repo":"%s","%s":%s}}' "$1" "$T/$2.jsonl" "${6:-o}" "${4:-r}" "${5:-pullNumber}" "$3" \
  | bash "$ROOT/hooks/review-gate.sh"; }
out=$(merge s1 plain 7); has "$out" "$deny"; has "$out" requesting-code-review
[ "$(merge s1 plain 7)" = "{}" ] || fail "the gate denied the same pull request twice"
has "$(merge s1 plain 8)" "$deny"
has "$(merge s1 plain 7 other)" "$deny"
has "$(merge s1 plain 7 r pullNumber other)" "$deny"   # same repo and number, another owner
# A tool that is no merge passes, whatever reaches the hook (a TaskStop call did).
o=$(printf '{"session_id":"t1","transcript_path":"%s","tool_name":"TaskStop","tool_input":{"task_id":"b1"}}' "$T/plain.jsonl" | bash "$ROOT/hooks/review-gate.sh")
[ "$o" = "{}" ] || fail "review-gate asked about a TaskStop call: $o"
has "$(merge s1 plain 9 r pull_number)" "$deny"; [ "$(merge s1 plain 9 r pull_number)" = "{}" ] || fail "pull_number was not remembered"
cp "$T/plain.jsonl" "$T/slash.jsonl"; slash_line requesting-code-review >> "$T/slash.jsonl"
[ "$(merge s3 slash 7)" = "{}" ] || fail "the gate denied a merge after the slash command loaded the skill"
[ "$(merge s2 reviewed 7)" = "{}" ] || fail "the gate denied a merge after requesting-code-review loaded"
[ "$(echo '{}' | bash "$ROOT/hooks/review-gate.sh")" = "{}" ] || fail "the gate denied a call with no session or transcript"
# The deny reply is valid JSON naming the skill (a Windows transcript path: json.sh, covered in test-verify-gate.sh).
has "$(merge s8 plain 9 | json '["hookSpecificOutput"]["permissionDecisionReason"]')" requesting-code-review
# A merge from Bash (gh pr merge, or gh api's pulls/<n>/merge) is asked like a merge tool call; other gh commands are not.
bashcall() { printf '{"session_id":"%s","transcript_path":"%s","tool_name":"Bash","tool_input":{"command":"%s"}}' "$1" "$T/$2.jsonl" "$3" | bash "$ROOT/hooks/review-gate.sh"; }
out=$(bashcall b1 plain 'gh pr merge 7 --squash'); has "$out" "$deny"; has "$out" requesting-code-review
[ "$(bashcall b1 plain 'gh pr merge 7 --squash')" = "{}" ] || fail "the gate asked twice about the same pull request from Bash"
has "$(bashcall b1 plain 'gh pr merge --auto 8')" "$deny"
has "$(bashcall b2 plain 'gh api -X PUT repos/o/r/pulls/9/merge')" "$deny"
for c in 'gh pr view 7' 'gh pr merge --help' 'git merge main'; do [ "$(bashcall b3 plain "$c")" = "{}" ] || fail "the gate asked about: $c"; done
[ "$(bashcall b4 reviewed 'gh pr merge 7')" = "{}" ] || fail "the gate asked after requesting-code-review loaded"
get hooks.matcher | grep -qxF 'Bash|mcp__.*(merge_pull_request|enable_pr_auto_merge)' || fail "no hook row sends Bash to review-gate.sh"
has "$(bashcall b5 plain 'gh -R o/r pr merge 7')" "$deny"   # gh's own options before pr
[ "$(bashcall b6 plain 'gh api repos/o/r/pulls/9/merge')" = "{}" ] || fail "a read of a pull request's merge state was asked about"
[ "$(bashcall b7 plain 'echo gh pr merge 7')" = "{}" ] || fail "text naming gh pr merge was asked about"
has "$(bashcall b8 plain 'git fetch\ngh pr merge 7')" "$deny"   # on a later line of the command
has "$(bashcall b9 plain 'GH_REPO=o/r gh pr merge 7')" "$deny"
[ "$(bashcall b10 plain 'echo gh api -X PUT repos/o/r/pulls/9/merge')" = "{}" ] || fail "text naming a merge path was asked about"
[ "$(bashcall b11 plain 'gh api repos/o/r/pulls/9/merge; curl -X POST x')" = "{}" ] || fail "another command's method made a gh api read a merge"
has "$(bashcall b12 plain 'gh api repos/o/r/pulls/9/merge -X PUT')" "$deny"   # flags after the path
has "$(bashcall b13 plain 'gh api repos/o/r/pulls/8/merge -f merge_method=squash')" "$deny"
[ "$(bashcall b14 plain 'gh pr mergeX 7')" = "{}" ] || fail "gh pr mergeX was read as a merge"
# However gh takes the flag (json.sh gh_writes, its other forms in test-verify-gate.sh): on a continued line, stuck, quoted, lower case.
n=20; for c in 'gh api repos/o/r/pulls/9/merge \\\n  -X PUT' 'gh api repos/o/r/pulls/9/merge -fmerge_method=squash' 'gh api -X \"PUT\" repos/o/r/pulls/9/merge' 'gh api -X put repos/o/r/pulls/9/merge' 'gh pr \\\n  merge 9'; do
  n=$((n + 1)); has "$(bashcall b$n plain "$c")" "$deny"
done
has "$(bashcall b28 plain "gh api repos/o/r/pulls/9/merge --jq '.a | .b' -X PUT")" "$deny"   # after a quoted |
has "$(bashcall b31 plain 'out=\"$(gh api -X PUT repos/o/r/pulls/9/merge)\"')" "$deny"   # inside a quoted $(…)
has "$(bashcall b32 plain "out=\\\"\$(gh api repos/o/r/pulls/9/merge --jq '.a | .b' -X PUT)\\\"")" "$deny"   # and after a quoted | in it
has "$(bashcall b33 plain "git commit -m \\\"\$(cat <<'EOF'\\nDon't wait\\nEOF\\n)\\\"; gh api repos/o/r/pulls/9/merge --jq '.a | .b' -X PUT")" "$deny"   # after an apostrophe in a quoted heredoc message
has "$(bashcall b29 plain 'gh api repos/o/r/pulls/9/merge; gh api -X PUT repos/o/r/pulls/9/merge')" "$deny"   # a read first
[ "$(bashcall b30 plain 'gh api -X get repos/o/r/pulls/9/merge -f a=b')" = "{}" ] || fail "a gh api GET of a pull request's merge state was asked about"
# gh's own options may come before api; a merge after an apostrophe (in a message or a heredoc) is still one.
has "$(bashcall b16 plain 'gh --hostname github.com api -X PUT repos/o/r/pulls/7/merge')" "$deny"
has "$(bashcall b17 plain 'gh -X PUT api repos/o/r/pulls/8/merge')" "$deny"
has "$(bashcall b18 plain "git commit -m \\\"it's; fine\\\"; gh pr merge 7; echo 'ok'")" "$deny"
has "$(bashcall b19 plain "git commit -F - <<'EOF'\\nDon't merge yet\\nEOF\\ngh pr merge 7 --squash --subject 'x'")" "$deny"   # an apostrophe in a heredoc body
echo PASS
