#!/usr/bin/env bash
# code-gate.sh: the first Write or Edit of a file that is not Markdown, in a session that never loaded both ponytail and
# test-driven-development, is denied once, naming both; a Markdown file, a second try, or a session that loaded both
# goes through.
. "$(dirname "$0")/lib.bash"
T=$(mktemp -d "$TMP/XXXXXX")
printf '%s\n' '{"type":"user","message":{"content":"add it"}}' > "$T/plain.jsonl"
load() { printf '{"type":"assistant","message":{"content":[{"type":"tool_use","name":"Skill","input":{"skill":"projects:%s"}}]}}\n' "$1"; }
{ cat "$T/plain.jsonl"; load ponytail; } > "$T/ponytail.jsonl"
{ cat "$T/ponytail.jsonl"; load test-driven-development; } > "$T/both.jsonl"
edit() { printf '{"session_id":"%s","transcript_path":"%s","tool_name":"%s","tool_input":{"file_path":"%s"}}' "$1" "$T/$2.jsonl" "${4:-Edit}" "$3" | bash "$ROOT/hooks/code-gate.sh" claude; }
deny='"permissionDecision":"deny"'
out=$(edit s1 plain src/app.py); has "$out" "$deny"; has "$out" projects:ponytail; has "$out" projects:test-driven-development
[ "$(edit s1 plain src/app.py)" = "{}" ] || fail "the gate denied twice in one session"
# Once asked, the gate reads no transcript: a read of this FIFO would block 5 s.
mkfifo "$T/fifo.jsonl"; s=$SECONDS; ( sleep 5; : > "$T/fifo.jsonl" ) & w=$!
out=$(edit s1 fifo src/app.py); kill "$w" 2>/dev/null || :
[ "$out" = "{}" ] && [ $((SECONDS - s)) -lt 4 ] || fail "code-gate read the transcript after it had asked: $out"
[ "$(edit s2 plain docs/specs/x.md Write)" = "{}" ] || fail "the gate denied a Markdown file"
for f in README.MD docs/page.mdx notes.markdown; do [ "$(edit s2 plain "$f")" = "{}" ] || fail "the gate denied a Markdown file: $f"; done
has "$(edit s2 plain src/app.py Write)" "$deny"
has "$(edit s3 ponytail src/app.py)" "$deny"
[ "$(edit s4 both src/app.py)" = "{}" ] || fail "the gate denied an edit after both skills loaded"
[ "$(echo '{}' | bash "$ROOT/hooks/code-gate.sh" claude)" = "{}" ] || fail "the gate denied a call with no session or transcript"
echo PASS
