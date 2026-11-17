#!/usr/bin/env bash
# verify-gate.sh: the first commit, push or pull request in a session that never loaded verification-before-completion
# is denied once, naming the skill; any other command, a second try, or a session that loaded the skill by a Skill call
# or its slash command goes through. A commit or push that skips the git hooks is denied every time; heredoc bodies
# and quoted text are data, and a commit on a later line of a multi-line command counts.
. "$(dirname "$0")/lib.bash"
T=$(mktemp -d "$TMP/XXXXXX")
printf '%s\n' '{"type":"user","message":{"content":"push it; the contract names verification-before-completion"}}' > "$T/plain.jsonl"
cp "$T/plain.jsonl" "$T/verified.jsonl"
skill_line verification-before-completion >> "$T/verified.jsonl"
cp "$T/plain.jsonl" "$T/slash.jsonl"; slash_line verification-before-completion >> "$T/slash.jsonl"
gate() { bash "$ROOT/hooks/verify-gate.sh"; }
run() { printf '{"session_id":"%s","transcript_path":"%s","tool_name":"Bash","tool_input":{"command":"%s","description":"x"}}' "$1" "$T/$2.jsonl" "$3" | gate; }
out=$(run s1 plain 'git commit -m fix'); has "$out" "$deny"; has "$out" verification-before-completion; has "$out" "Nothing in this command ran"
[ "$(run s1 plain 'git push -u origin b')" = "{}" ] || fail "the gate denied twice in one session"
# Once asked, the gate reads no transcript: a read of this FIFO would block 5 s.
mkfifo "$T/fifo.jsonl"; s=$SECONDS; ( sleep 5; : > "$T/fifo.jsonl" ) & w=$!
out=$(run s1 fifo 'git push -u origin b'); kill "$w" 2>/dev/null || :
[ "$out" = "{}" ] && [ $((SECONDS - s)) -lt 4 ] || fail "verify-gate read the transcript after it had asked: $out"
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
# A commit or push that starts a later line is a commit too; a heredoc's body is data, and reading it uses up no ask.
has "$(run s10 plain 'npm test\ngit commit -m x')" "$deny"
[ "$(run s11 plain "cat >> f <<'EOF'\n  see git commit docs\nEOF")" = "{}" ] || fail "the gate read a heredoc body as a command"
has "$(run s11 plain 'git commit -m x')" "$deny"
has "$(run s12 plain 'cat > f <<EOF\nx\nEOF\ngit push')" "$deny"
[ "$(run s13 plain 'cat > f <<-EOF\n\tgit push\n\tEOF')" = "{}" ] || fail "the gate read a <<- heredoc body as a command"
has "$(run s15 plain 'cat > f <<-EOF\n\tx\n\tEOF\ngit push')" "$deny"   # a tab-indented terminator ends a <<- body
has "$(run s14 plain 'cat <<< x\ngit push')" "$deny"
# Skipping the git hooks is refused every time, even after the skill loaded; text inside quotes is a message, not a flag.
for c in 'git push --no-verify origin b' 'git commit -an -m wip' 'git commit -n' 'git -c core.hooksPath=/dev/null push' 'git -c CORE.HOOKSPATH=x commit -m y'; do
  out=$(run s20 verified "$c"); has "$out" "$deny"; has "$out" "skips the repo's git hooks"
done
for c in 'git commit -m \"explain --no-verify\"' 'git commit -uno -m x' "git commit -m 'fix -n flag'" 'git push -n origin b' 'git commit -mn' 'git log --grep commit -n 5'; do
  [ "$(run s21 verified "$c")" = "{}" ] || fail "the gate called this a hook bypass: $c"
done
# A multi-line command: a message's later lines and a later command's -n are not this commit's flags; a continued line is.
for c in 'git commit -m \"feat: x\n\nDo not use --no-verify here\"' 'git commit -m \"add the\n-json flag\"' 'git commit -m \"x\n\nnever pass -c core.hooksPath\"' 'git add -A\ngit commit -m x\nhead -n 5 out.txt' "git commit -F - <<'EOF'\nmsg\nEOF\ngit log -n 1"; do
  [ "$(run s22 verified "$c")" = "{}" ] || fail "the gate called this a hook bypass: $c"
done
has "$(run s23 verified 'git commit -m x \\\n  --no-verify')" "$deny"
for c in 'git commit -m x --no-verify\ngit push' 'git commit -m x --no-verify; echo ok' 'git push --no-verify&&echo ok'; do
  has "$(run s25 verified "$c")" "$deny"   # a flag right before the next command still counts
done
[ "$(run s26 verified 'git -c core.hooksPath=.githooks log; git commit -m x')" = "{}" ] || fail "a hooks path on another git command refused this commit"
[ "$(run s27 verified 'git -c core.hooksPath=.githooks log --grep commit')" = "{}" ] || fail "a hooks path on git log was called a commit"
[ "$(run s24 plain 'echo a\\ngit push')" = "{}" ] || fail "an escaped backslash before n was read as a newline"
# A /clear empties the context: a load before it no longer counts, one after it does; text that only quotes the tag is no clear.
cp "$T/verified.jsonl" "$T/cleared.jsonl"; clear_line >> "$T/cleared.jsonl"
has "$(run s30 cleared 'git commit -m x')" "$deny"
cp "$T/cleared.jsonl" "$T/reloaded.jsonl"; skill_line verification-before-completion >> "$T/reloaded.jsonl"
[ "$(run s31 reloaded 'git commit -m x')" = "{}" ] || fail "the gate denied a commit after the skill loaded again past a /clear"
cp "$T/verified.jsonl" "$T/quoted.jsonl"; printf '%s\n' '{"type":"user","message":{"content":"grep found <command-name>/clear</command-name>"}}' >> "$T/quoted.jsonl"
[ "$(run s32 quoted 'git commit -m x')" = "{}" ] || fail "text quoting the /clear tag counted as a clear"
has "$(run s33 missing 'git commit -m x')" "$deny"   # no transcript file: asked once, as before
echo PASS
