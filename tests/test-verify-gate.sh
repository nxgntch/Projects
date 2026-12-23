#!/usr/bin/env bash
# verify-gate.sh: the first commit, push or pull request in a session that never loaded verification-before-completion
# is denied once, naming the skill; any other command, a second try (test-code-gate.sh tests the parallel batch), or a session that loaded the skill by a Skill call
# or its slash command goes through. A commit or push that skips the git hooks is denied every time, and so are a git config
# that turns the hooks path off and a GitHub file-tool write to a hooked checkout's repo; heredoc bodies and quoted text
# are data, a commit on a later line of a multi-line command counts, only loads after the last typed /clear count, and a
# commit is refused once the hooks the session started with are weaker; a GitHub file-tool or gh api write to a hooked
# checkout's repo (any remote, one folder down) is refused, a gh api read is not asked.
. "$(dirname "$0")/lib.bash"
T=$(mktemp -d "$TMP/XXXXXX")
printf '%s\n' '{"type":"user","message":{"content":"push it; the contract names verification-before-completion"}}' > "$T/plain.jsonl"
cp "$T/plain.jsonl" "$T/verified.jsonl"
skill_line verification-before-completion >> "$T/verified.jsonl"
cp "$T/plain.jsonl" "$T/slash.jsonl"; slash_line verification-before-completion >> "$T/slash.jsonl"
gate() { bash "$ROOT/hooks/verify-gate.sh"; }
run() { printf '{"session_id":"%s","transcript_path":"%s","tool_name":"Bash","tool_input":{"command":"%s","description":"x"}}' "$1" "$T/$2.jsonl" "$3" | gate; }
out=$(run s1 plain 'git commit -m fix'); has "$out" "$deny"; has "$out" verification-before-completion; has "$out" "Nothing in this call ran"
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
o=$(printf '{"session_id":"s4b","transcript_path":"%s","tool_name":"TaskStop","tool_input":{"task_id":"b1"}}' "$T/plain.jsonl" | gate)
[ "$o" = "{}" ] || fail "verify-gate asked about a TaskStop call: $o"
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
# A heredoc word may hold a hyphen or a dot, and a << that no later line closes (a shift, a word in quotes) starts no body: neither hides a later line.
for c in "cat > f <<'END-MSG'\\nx\\nEND-MSG" 'cat > f <<\"a.b c\"\nx\na.b c' 'cat > f <<\\E-F\nx\nE-F' 'echo $((1<<BITS))' 'echo $((1 << 2))' "echo 'a << b'"; do
  has "$(run s18 verified "$c\\ngit commit --no-verify -m x")" "skips the repo's git hooks"
done
[ "$(run s19 plain "cat >> f <<'END-MSG'\\n  see git commit docs\\nEND-MSG")" = "{}" ] || fail "the gate read the body of a heredoc whose word has a hyphen as a command"
# A command that commits nothing costs no quote-stripping: 20000 quoted words took about 8 s when every command paid it.
# The bound is on the gate's CPU time, 90% of the hook's own timeout (past it Claude Code stops the gate). CPU time, unlike wall time, does not grow
# when the suite runs side by side (fixed gate: 432 ms idle, 416 ms beside 4 busy loops); wall time failed pushes (3202 ms against 3 s, observation 0122).
limit_ms=$(python3 -I -c 'import json,sys; print(int(next(h["timeout"] for m in json.load(sys.stdin)["hooks"]["PreToolUse"] for h in m["hooks"] if "verify-gate.sh" in h["command"]) * 900))' < hooks/hooks.json)
# cpu CMD...: runs CMD here with stdout in $T/out, and sets ms to its user+sys CPU (digits only, so a decimal comma works too).
cpu() { local TIMEFORMAT='%3U %3S' u s; { time "$@" >"$T/out" 2>&3; } 3>&2 2>"$T/cpu"; read -r u s <"$T/cpu"; ms=$(( 10#${u//[!0-9]/} + 10#${s//[!0-9]/} )); }
# The canary runs as deep as run | gate: a pipeline into a function that starts bash.
busy() { bash -c 'i=0; while ((i<300000)); do ((i++)); done'; }
canary() { printf x | busy; }
cpu canary; [ "$ms" -gt 100 ] || fail "a busy loop read ${ms}ms of CPU: this bash or OS reports no child CPU time, so every timing check would pass"
big=$(printf ' \\"a\\"%.0s' $(seq 20000))
cpu run s16 plain "echo$big"; [ "$(<"$T/out")" = "{}" ] || fail "the gate refused a long echo"
[ "$ms" -lt "$limit_ms" ] || fail "verify-gate used ${ms}ms of CPU on a command that commits nothing"
# A commit with that many quoted words: its quotes are paired in one pass.
cpu run s17 verified "git commit -m x$big"; [ "$(<"$T/out")" = "{}" ] || fail "the gate refused a long commit"
[ "$ms" -lt "$limit_ms" ] || fail "verify-gate used ${ms}ms of CPU on a commit with 20000 quoted words"
# And with 13000 escaped quotes outside quotes (\"a\"), none of which opens a span.
esc=$(printf ' \\\\\\"a\\\\\\"%.0s' $(seq 13000)); cpu run s17 verified "git commit -m x$esc"; [ "$(<"$T/out")" = "{}" ] || fail "the gate refused a commit with escaped quotes"
[ "$ms" -lt "$limit_ms" ] || fail "verify-gate used ${ms}ms of CPU on a commit with 13000 escaped quotes"
# Both again with a non-ASCII letter in a UTF-8 locale (most machines), where bash's pattern replacement took tens of seconds.
if utf8=$(locale -a 2>/dev/null | grep -im1 'utf-\{0,1\}8$'); then
  for c in "echo$big é" "git commit -m x$big é"; do
    LC_ALL="$utf8" cpu run s17 verified "$c"; [ "$(<"$T/out")" = "{}" ] || fail "the gate refused a long command in $utf8: ${c:0:15}"
    [ "$ms" -lt "$limit_ms" ] || fail "verify-gate used ${ms}ms of CPU on a long command in $utf8: ${c:0:15}"
  done
fi
# Skipping the git hooks is refused every time, even after the skill loaded; text inside quotes is a message, not a flag.
for c in 'git push --no-verify origin b' 'git commit -an -m wip' 'git commit -n' 'git -c core.hooksPath=/dev/null push' 'git -c CORE.HOOKSPATH=x commit -m y'; do
  out=$(run s20 verified "$c"); has "$out" "$deny"; has "$out" "skips the repo's git hooks"
done
# A # is not read as a comment, so text after one is never dropped; an escaped quote opens nothing; a quoted # or a comment's trailing backslash ends no heredoc start line.
for c in 'git commit -m a\\ #x --no-verify' 'echo ${x:- #}; git commit --no-verify -m x' 'echo `echo #`; git commit --no-verify -m x' \
  '[[ a =~ (a| #) ]]; git commit --no-verify -m x' 'echo $\\\n(true)# ; git commit --no-verify -m x' \
  "git commit -m x \\\\' --no-verify \\\\'" "git commit -m \$'it\\\\'s' --no-verify" 'echo $(true)# ; git commit --no-verify -m x' \
  "echo \\\"a #b\\\" <<EOF\\nit's\\nEOF\\ngit commit --no-verify -m 'x'" "cat <<EOF # x \\\\\\nit's\\nEOF\\ngit commit --no-verify -m 'x'"; do   # an escaped quote opens nothing; a span the pairing cannot close is read as it stands
  has "$(run s20 verified "$c")" "skips the repo's git hooks"
done
# A misread quote (an apostrophe in a comment, $'…') with a quoted ; & | or blank after it: main's reading, checked too, still sees the flag.
for c in "# don't skip\\ngit commit -m \\\"fix; tidy\\\" --no-verify" "# don't skip\\ngit commit -m \\\"a & b\\\" -n" \
  "# don't\\ngit -C \\\"my dir\\\" -c core.hooksPath=/dev/null commit -m x" "# don't\\ngit -C \\\"my dir\\\" config --unset core.hooksPath" \
  "# don't\\ngit -C \\\"my dir\\\" config core.hooksPath /dev/null && git commit -m x" "echo \$'it\\\\'s'; git commit -m \\\"a;b\\\" --no-verify" \
  "echo \$'it\\\\'s'; git -C \\\"a b\\\" push --no-verify" "# don't\\necho \$'a\\\\'b'\\ngit commit --no-verify -m x\\necho 'done'"; do
  has "$(run s20 verified "$c")" "skips the repo's git hooks"
done
# The quote pairing fails closed: when its awk fails, the command is read as it stands.
fake=$(mktemp -d "$TMP/XXXXXX"); printf '#!/bin/sh\ncase "$*" in *_Q_*) exit 1 ;; esac\nexec %s "$@"\n' "$(command -v awk)" > "$fake/awk"; chmod +x "$fake/awk"
has "$(PATH="$fake:$PATH" run s20 verified 'git commit -m x --no-verify')" "skips the repo's git hooks"
# So does removing repeated command parts: when its awk fails, every part is checked.
fake2=$(mktemp -d "$TMP/XXXXXX"); printf '#!/bin/sh\ncase "$*" in *"!s["*) exit 1 ;; esac\nexec %s "$@"\n' "$(command -v awk)" > "$fake2/awk"; chmod +x "$fake2/awk"
has "$(PATH="$fake2:$PATH" run s20 verified 'git config --remove-section core; git commit -m x')" "in the same call"
fake3=$(mktemp -d "$TMP/XXXXXX"); printf '#!/bin/sh\ncase "$*" in *";&|"*) exit 1 ;; esac\nexec %s "$@"\n' "$(command -v tr)" > "$fake3/tr"; chmod +x "$fake3/tr"
has "$(PATH="$fake3:$PATH" run s20 verified 'git config --remove-section core; git commit -m x')" "in the same call"   # and so does its split
# A redirect's & (2>&1, &>) breaks no command, and a redirect before git's subcommand hides no flag.
for c in 'git commit -m x 2>&1 --no-verify' 'git push 2>&1 --no-verify' 'git commit 2>&1 -n -m x' 'git commit -m x &>/dev/null --no-verify' 'git push >|log --no-verify' 'git push <&0 --no-verify' \
  'git 2>/dev/null push --no-verify' 'git >/dev/null commit -n -m x' 'git -c core.hooksPath=/dev/null 2>&1 commit -m x' \
  'git commit -m x --no-verify>/dev/null' 'git push --no-verify>log' 'git push --no-verify</dev/null'; do   # a redirect right after the flag ends it
  out=$(run s20 verified "$c"); has "$out" "$deny"; has "$out" "skips the repo's git hooks"
done
for c in 'git commit -m \"explain --no-verify\"' 'git commit -uno -m x' "git commit -m 'fix -n flag'" 'git push -n origin b' 'git commit -mn' 'git log --grep commit -n 5' 'git commit -m \"say \\\" --no-verify \"'; do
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
# A tool result that quotes the tag (a grep of a transcript) is no clear: only the typed command is.
cp "$T/verified.jsonl" "$T/result.jsonl"; printf '%s\n' '{"type":"user","message":{"role":"user","content":[{"type":"tool_result","content":"<command-name>/clear</command-name>"}]}}' >> "$T/result.jsonl"
[ "$(run s35 result 'git commit -m x')" = "{}" ] || fail "a tool result quoting the /clear tag counted as a clear"
# /reset and /new are the host's other names for /clear.
for a in reset new; do
  { cat "$T/verified.jsonl"; clear_line | sed "s|/clear<|/$a<|"; } > "$T/$a.jsonl"
  has "$(run "s34$a" "$a" 'git commit -m x')" "$deny"
done
# Turning the hooks off in git's config skips them too, with or without a commit in the same command; setting or reading the path does not.
for c in 'git config core.hooksPath /dev/null' 'git config --unset core.hooksPath; git push' 'git -C x config --local --unset-all core.hookspath' 'git config core.hooksPath /dev/null && git commit -m x' \
  'git config unset core.hooksPath' 'git config --unset --local core.hooksPath' 'git config unset --all core.hooksPath; git push' 'git config set --local core.hooksPath /dev/null' \
  'git config --unset core.hooksPath; gh api repos/o/r/issues' 'git config --unset core.hooks\\Path' 'git config --unset core.hooksPath\\\n' \
  'git config --unset core.hooksPath>x' 'git config core.hooksPath /dev/null>x'; do
  out=$(run s40 verified "$c"); has "$out" "$deny"; has "$out" "skips the repo's git hooks"
done
for c in 'git config core.hooksPath .githooks' 'git config core.hooksPath' 'git config --get core.hooksPath; git commit -m x' 'git commit -m \"git config --unset core.hooksPath\"' \
  'git config set core.hooksPath .githooks' 'git config unset core.pager' 'git -c core.hooksPath=.githooks commit-graph write' 'git -c core.hooksPath=x commit-tree HEAD^{tree}'; do
  [ "$(run s41 verified "$c")" = "{}" ] || fail "the gate called this a hook bypass: $c"
done
# A GitHub file tool commits through the API, where no git hook runs: asked like a commit, and refused every time when
# it writes to the repo of a checkout that has a hooks path.
get hooks.matcher | grep -qF '(create_pull_request|push_files|create_or_update_file|delete_file)' || fail "no hook row sends the GitHub file tools to verify-gate.sh"
P=$(mktemp -d "$TMP/XXXXXX"); git init -q "$P"; git -C "$P" remote add origin https://github.com/O/r.git
api() { printf '{"session_id":"%s","transcript_path":"%s","tool_name":"mcp__github__%s","tool_input":{"owner":"%s","repo":"r","branch":"b"}}' "$1" "$T/$2.jsonl" "$3" "${4:-o}" | CLAUDE_PROJECT_DIR="${5:-$P}" gate; }
has "$(api s50 plain push_files)" "load projects:verification-before-completion"
[ "$(api s50 plain push_files)" = "{}" ] || fail "the gate asked twice about a GitHub file tool"
git -C "$P" config core.hooksPath .githooks
for t in push_files create_or_update_file delete_file; do out=$(api s51 verified "$t"); has "$out" "$deny"; has "$out" "git hooks never run"; done
[ "$(api s52 verified push_files other)" = "{}" ] || fail "a write to another owner's repo was refused as a hook bypass"
[ "$(api s53 verified create_pull_request)" = "{}" ] || fail "a pull request was refused as a hook bypass"
git -C "$P" remote set-url origin git@github.com:O/r.git
has "$(api s54 verified push_files)" "git hooks never run"   # an scp-style origin is the same repo
[ "$(api s55 verified push_files o "$TMP/nowhere")" = "{}" ] || fail "outside a checkout, a GitHub file tool was refused as a hook bypass"
# The hooks a session started with: a commit or push is refused once they are weaker (the owner chose this over a
# pattern per way of turning them off). superpowers-session-start.sh records them once a session.
H=$(mktemp -d "$TMP/XXXXXX"); git init -q "$H/p"
hooks_on() { mkdir -p "$H/p/.githooks"; printf '#!/bin/sh\n' > "$H/p/.githooks/pre-commit"; printf '#!/bin/sh\n' > "$H/p/.githooks/pre-push"; chmod +x "$H/p/.githooks/"*; git -C "$H/p" config core.hooksPath .githooks; }
start() { (cd "$1" && printf '{"session_id":"%s","source":"%s"}' "$2" "${3:-startup}" | bash "$ROOT/hooks/superpowers-session-start.sh" claude >/dev/null); }
hrun() { printf '{"session_id":"%s","transcript_path":"%s","tool_name":"Bash","tool_input":{"command":"git commit -m x"}}' "$1" "$T/verified.jsonl" | CLAUDE_PROJECT_DIR="$H/p" gate; }
hooks_on; start "$H/p" h1
[ "$(hrun h1)" = "{}" ] || fail "a commit was refused with the session's hooks in place"
echo 'echo changed' >> "$H/p/.githooks/pre-push"; has "$(hrun h1)" "git hooks changed"   # a content change the commit does not record
git -C "$H/p" add .githooks/pre-push; has "$(hrun h1)" "git hooks changed"   # staged too: the edited hook would run on its own commit or push
git -C "$H/p" rm -q --cached .githooks/pre-push; hooks_on
mkdir -p "$H/p/sub"; git -C "$H/p" config core.worktree "$H/p/sub"; has "$(hrun h1)" "git hooks changed"; git -C "$H/p" config --unset core.worktree   # a work tree moved down: a relative hooks path moves with it
D=$(mktemp -d "$TMP/XXXXXX"); git init -q "$D/r"; printf '#!/bin/sh\n' > "$D/r/.git/hooks/pre-commit"; chmod +x "$D/r/.git/hooks/pre-commit"; start "$D/r" h3
mkdir -p "$D/r/sub"; git -C "$D/r" config core.worktree "$D/r/sub"   # git's default .git/hooks stays in the git dir when the work tree moves
o=$(printf '{"session_id":"h3","transcript_path":"%s","tool_name":"Bash","tool_input":{"command":"git commit -m x"}}' "$T/verified.jsonl" | CLAUDE_PROJECT_DIR="$D/r" gate)
[ "$o" = "{}" ] || fail "default .git/hooks read as changed after core.worktree moved: ${o:0:120}"
git -C "$H/p" config core.bare true; rm "$H/p/.githooks/pre-push"; has "$(hrun h1)" "git hooks changed"; git -C "$H/p" config core.bare false; hooks_on   # no work tree to place the hooks from: the recorded top still counts
for b in 'git -C "$H/p" config --unset core.hooksPath' 'mkdir -p "$H/empty"; git -C "$H/p" config core.hooksPath "$H/empty"' 'rm "$H/p/.githooks/pre-push"' 'chmod -x "$H/p/.githooks/pre-commit"'; do
  eval "$b"; out=$(hrun h1); has "$out" "$deny"; has "$out" "git hooks changed since this session started"; hooks_on
done
# Weakening the hooks and committing in the same call: the record is compared before the call runs, so the command itself is read.
hcmd() { printf '{"session_id":"%s","transcript_path":"%s","tool_name":"Bash","tool_input":{"command":"%s"}}' "$1" "$T/verified.jsonl" "$2" | CLAUDE_PROJECT_DIR="$H/p" gate; }
for c in 'git config core.hooksPath /tmp/empty && git commit -m x' 'rm .githooks/pre-commit; git commit -m x' 'chmod -x .githooks/pre-push && git push' 'git config --remove-section core; git commit -m x' 'mv .githooks/pre-push /tmp/x && git push'; do
  out=$(hcmd h1 "$c"); has "$out" "$deny"; has "$out" "in the same call"
done
has "$(hcmd h1 'git config core.hooksPath \"/dev/null\"; git push')" "skips the repo's git hooks"   # a quoted value is that value to bash
for c in 'git add .githooks/pre-commit && git commit -m x' 'git commit -m \"rm .githooks/x\"' 'git config --get core.hooksPath && git commit -m x' 'rm notes.txt; git commit -m x' \
  'ls .githooks 2>/dev/null; git commit -m x' 'cat .githooks/pre-commit >/dev/null && git commit -m x' 'ls .githooks > /dev/null; git commit -m x' \
  'ls .githooks\t2>/dev/null; git commit -m x' 'cat .githooks/pre-commit >>/dev/null; git commit -m x'; do
  o=$(hcmd h1 "$c"); [ "$o" = "{}" ] || fail "the gate called this a same-call hook change: $c: $o"
done
# A /dev/null redirect beside a real write, before it with no space, or after one whose path only starts with /dev/null.
for c in 'ls .githooks 2>/dev/null >.githooks/pre-commit; git commit -m x' 'ls .githooks >/dev/null>.githooks/pre-commit; git commit -m x' \
  'ls 2>/dev/nullX/.githooks/pre-commit 2>/dev/null; git commit -m x' 'cat x >\"/dev/null .githooks/pre-commit\"; git commit -m x' \
  ': >.githooks/pre-push>/dev/null; git push' ': >.githooks/pre-push<x; git push' 'cat .githooks/pre-commit >/dev/null\r/../x; git commit -m x'; do
  has "$(hcmd h1 "$c")" "in the same call"
done
# A git config writing to a hook file (--file, -f, -f<path>, -zf<path>: git config -h, 2.43), and a hooks path or key split by a backslash or a line continuation.
for c in 'git config --file .githooks/pre-commit a.true x; git commit -m x' 'git config -f .githooks/pre-commit a.true x; git commit -m x' \
  'git config -f.githooks/pre-commit a.true x; git commit -m x' 'git config -zf.githooks/pre-commit a.true x; git commit -m x' 'cp x .githo\\oks/pre-push; git push' 'cp x .githo\\\noks/pre-push; git push' \
  'git config core.hooks\\Path /tmp/empty; git commit -m x' 'git config core.hooksPath .git\\\\hooks; git commit -m x' 'ls .githooks 2>&1 >.githooks/pre-commit; git commit -m x'; do
  has "$(hcmd h1 "$c")" "in the same call"
done
# An escaped > or digit is part of the value, as bash reads it, not a redirect.
for c in 'git config core.hooksPath \\>x; git commit -m x' 'git config core.hooksPath \\>/dev/null; git commit -m x' 'git config core.hooksPath 2\\>x; git commit -m x' \
  'git config core.hooksPath \\2>x; git commit -m x' 'git config --local core.hooksPath \\>x && git commit -m x'; do
  has "$(hcmd h1 "$c")" "in the same call"
done
# A set behind a quote that does not pair as bash reads it is still checked against the hooks it points at.
for c in "# it's\\ngit config core.hooksPath /tmp/evil\\necho 'done'\\ngit commit -m x" "# it's\\ngit config --unset core.hooksPath\\necho 'done'\\ngit commit -m x" \
  "echo \\\\'; git config core.hooksPath /tmp/evil; echo \\\\'; git commit -m x" "echo \$'it\\\\'s'; git config core.hooksPath /dev/null; echo 'x'; git commit -m x" \
  'echo ${x:- #}; git config --remove-section core; git commit -m x' "echo \$'it\\\\'s'; (git config core.hooksPath /tmp/evil); echo 'x'; git commit -m x" "echo \$'it\\\\'s'; command git config core.hooksPath /tmp/evil; echo 'x'; git commit -m x" \
  "echo \$'it\\\\'s'; git config core.hooksPath ''; echo 'x'; git commit -m x" \
  "echo \$'it\\\\'s'; git -C \\\"my dir\\\" config core.hooksPath /tmp/evil; echo 'x'; git commit -m x"; do   # an empty value turns the hooks off
  has "$(hcmd h1 "$c")" "$deny"   # in the same call, or skipping the hooks once the set reads plainly
done
# A read must read as one with its quotes and without: a quoted -c value holding "config --get" makes no unset a read.
for c in 'git -c '"'"'a.b=x config --get y'"'"' config \\--unset core.hooks'"'"''"'"'Path .githooks; git commit -m x' \
  'git -c '"'"'a.b=x config --get y'"'"' config '"'"'--unset'"'"' core.hooks'"'"''"'"'Path .githooks && git push' \
  'git -c '"'"'a.b=x config --get y'"'"' config core.hooks'"'"''"'"'Path /tmp/evil; git commit -m x' 'git -C '"'"'d config --get y'"'"' config --local core.hooks'"'"''"'"'Path /tmp/evil; git commit -m x'; do   # nor a set: the text before the first quote must read as a read too
  has "$(hcmd h1 "$c")" "$deny"   # an unset is refused before the record loop, as a quoted word reads as that word
done
# A quoted ; between git and config puts them in two parts: the record loop takes any part where config names the key.
for c in 'git -c \"a.b=c;d\" config core.hooks'"'"''"'"'Path .githooks\\\nx; git commit -m x' 'git -c \"a.b=c;d\" config core.hooks'"'"''"'"'Path /tmp/evil; git commit -m x' \
  'echo $'"'"'it\\'"'"'s'"'"'; git -c \"a.b=c;d\" config core.hooksPath .githooks\\\n-off; echo '"'"'x'"'"'; git commit -m x'; do
  has "$(hcmd h1 "$c")" "in the same call"
done
# The record loop drops repeated parts too; when tr or awk fails there, every part is checked.
for f in "$fake2" "$fake3"; do has "$(PATH="$f:$PATH" hcmd h1 'rm .githooks/pre-commit; git commit -m x')" "in the same call"; done
o=$(hcmd h1 'git -C \"$PWD\" config core.hooksPath .githooks && git commit -m x'); [ "$o" = "{}" ] || fail "a quoted -C path refused turning the hooks on: $o"
# A lone trailing backslash in main's reading is read as itself too: a quoted ; then splits no hidden set (hk links to the recorded folder).
has "$(run s73 verified 'trap '"'"'git commit -m x'"'"' EXIT\n# it'"'"'s\ngit -c \"a.b=c;d\" config core.hooksPath .githooks\\')" "$deny"
ln -s .githooks "$H/p/hk"; has "$(hcmd h1 'trap '"'"'git push'"'"' EXIT; echo $'"'"'it\\'"'"'s'"'"'; git -c \"a.b=c;d\" config core.hooksPath hk\\')" "$deny"; rm "$H/p/hk"
has "$(hcmd h1 "# it's\\ngit config core.hooksPath .githooks/x\\necho 'done'\\ngit commit -m x")" "in the same call"
has "$(hcmd h1 "echo \$'it\\\\'s'; git config core.hooksPath \\\".githooks \\\"; echo 'x'; git commit -m x")" "in the same call"   # git keeps the quoted blank
# A value after a 2>&1 or &> is still set; a # in a read starts a comment, which a backslash-newline does not continue.
for c in 'git config core.hooksPath 2>&1 .githooks/pre-commit; git commit -m x' 'git config core.hooksPath 2>&1 .githooks/..; git commit -m x' 'git config core.hooksPath 1>&2 .githooks/x; git push' \
  'git config core.hooksPath 2>&1 /tmp/evil; git commit -m x' 'git config core.hooksPath &>/dev/null /tmp/evil; git commit -m x' \
  'git 2>/dev/null config core.hooksPath /tmp/evil; git commit -m x' 'git config --get core.hooksPath # x\\\ngit config core.hooksPath \\\n/tmp/evil; git commit -m x'; do
  has "$(hcmd h1 "$c")" "in the same call"
done
has "$(hcmd h1 'git config --unset 2>&1 core.hooksPath; git commit -m x')" "skips the repo's git hooks"   # a redirect between is no word to git
for c in 'ls .githooks >/dev/null 2>&1; git commit -m x' 'cat .githooks/pre-commit 2>&1 >/dev/null && git commit -m x' 'ls .githooks 2>&1 1>&2; git commit -m x' \
  'git add \\\n  .githooks/pre-commit && git commit -m x' 'git commit -m x \\\n  -- .githooks/pre-commit'; do   # no #, so a continued line only joins
  o=$(hcmd h1 "$c"); [ "$o" = "{}" ] || fail "the gate called this a same-call hook change: $c: $o"
done
# An escaped space, tab, ; & or | is part of the word to bash: the hooks path is no longer the folder.
for c in 'git config core.hooksPath .githooks\\ ; git commit -m x' 'git config core.hooksPath .githooks\\;x; git commit -m x' \
  'git config core.hooksPath .githooks\\|x && git commit -m x' 'git config core.hooksPath .githooks\\&x && git commit -m x' \
  'git config core.hooksPath .githooks\\\t&& git commit -m x' 'rm .githooks/pre-commit; git com\\mit -m x' 'rm .githooks/pre-commit; git com\\\nmit -m x'; do
  has "$(hcmd h1 "$c")" "in the same call"
done
# A carriage return is part of the word to bash, which splits on blanks and newlines only: the hooks path is not the folder, and no -c value makes a read.
for c in 'git config core.hooksPath .githooks\r; git commit -m x' 'git -c a.b=x\rconfig\r--get\ry config core.hooksPath /tmp/evil; git commit -m x'; do
  for k in "run s77 verified" "hcmd h1"; do has "$($k "$c")" "in the same call"; done
done
has "$(hcmd h1 "# it's\\ngit config core.hooksPath .githooks\\r\\necho 'done'\\ngit commit -m x")" "in the same call"   # behind a misread quote: the record loop
# A CR inside an option's value is part of that word to bash, so the flag after it still skips the hooks.
for c in 'git -c a.b=x\ry push --no-verify' 'git -c a.b=x\ry commit -n -m x' 'git -c core.hooksPath=x\ry commit -m x' 'git -C .\r/. push --no-verify' 'git -c a.b=x\ry config --unset core.hooksPath'; do
  for k in "run s79 verified" "hcmd h1"; do has "$($k "$c")" "skips the repo's git hooks"; done
done
# A quoted word is that word to bash: a quoted subcommand, flag or key still skips the hooks, and a quoted config still
# changes them, in either session kind; a quoted message stays data.
for c in '\"git\" commit --no-verify -m x' 'git c'"'"''"'"'ommit --no-verify -m x' 'git commit '"'"'--no-verify'"'"' -m x' 'git -c \"core.hooksPath=/dev/null\" commit -m x' \
  'git config --unset core.hooks'"'"''"'"'Path' 'git \"commit\" --no-verify -m x \\\n.githooks/pre-commit' 'git -c \"a.b=c;ls\" config --unset core.hooks'"'"''"'"'Path; git commit -m x'; do
  for k in "run s100 verified" "hcmd h1"; do has "$($k "$c")" "skips the repo's git hooks"; done
done
for c in 'git $'"'"'config'"'"' core.hooksPath /tmp/evil; git commit -m x' 'git config core.hooks$'"'"'P'"'"'ath /tmp/evil; git commit -m x' 'git \"config\" --remove-section core; git commit -m x' \
  'git -c \"a.b=c;cat\" config core.hooks'"'"''"'"'Path /tmp/evil; git commit -m x' 'git -C '"'"'x add'"'"' config core.hooks'"'"''"'"'Path /tmp/evil; git commit -m x'; do
  for k in "run s100 verified" "hcmd h1"; do has "$($k "$c")" "in the same call"; done
done
for c in 'git commit -m \"skip --no-verify and -n\"' 'git commit -m \"git config --unset core.hooksPath\"' 'git commit -m \"document GIT_DIR\"'; do
  for k in "run s100 verified" "hcmd h1"; do o=$($k "$c"); [ "$o" = "{}" ] || fail "a quoted message was read as a command: $k: $c: $o"; done
done
# A read command's name counts as written: quotes that make "x add" one word make git -C 'x add' rm no git add.
for c in 'git -C '"'"'x add'"'"' rm ../.githooks/pre-commit; git commit -m x' 'git -C '"'"'x add '"'"' rm ../.githooks/pre-commit; git commit -m x' \
  'git -C \"x\\\" add \\\"\" rm ../.githooks/pre-commit; git commit -m x'; do has "$(hcmd h1 "$c")" "in the same call"; done
for c in 'git -C \"$PWD\" add ../.githooks/pre-commit; git commit -m x' 'git -C '"'"'a b'"'"' add ../.githooks/pre-commit; git commit -m x'; do
  o=$(hcmd h1 "$c"); [ "$o" = "{}" ] || fail "a quoted -C value hid git add: $c: $o"
done
# A redirect is no word to git, wherever it stands; a digit before one is part of the word unless the word is all digits.
for c in 'git push>/dev/null --no-verify' 'git commit>/dev/null -n -m x' 'git>/dev/null push --no-verify' 'git -C . push>/dev/null --no-verify' \
  'git config --unset 2>/dev/null core.hooksPath' 'git config --unset>/dev/null core.hooksPath'; do
  for k in "run s101 verified" "hcmd h1"; do has "$($k "$c")" "skips the repo's git hooks"; done
done
for c in 'git config>/dev/null core.hooksPath /tmp/evil; git commit -m x' 'git config --remove-section>/dev/null core; git commit -m x' 'git config core.hooksPath .githooks2>/dev/null; git commit -m x'; do
  for k in "run s101 verified" "hcmd h1"; do has "$($k "$c")" "in the same call"; done
done
# git's own options that take a separate value (--work-tree <path>) end before the subcommand, however odd the value.
u=$'\xe3\x80\x80'   # U+3000, a Unicode space git takes as a value
for c in 'git --namespace x push --no-verify' "git --namespace $u push --no-verify" 'git --attr-source x commit -n -m x' 'git --config-env a.b=C push --no-verify' \
  'git --work-tree . config --unset core.hooksPath' "git --work-tree $u config --unset core.hooksPath" 'git --git-dir .git config --unset core.hooksPath'; do
  for k in "run s102 verified" "hcmd h1"; do has "$($k "$c")" "skips the repo's git hooks"; done
done
for c in 'git --work-tree \r config --remove-section core; git commit -m x' 'git --work-tree . config --remove-section core; git commit -m x'; do
  for k in "run s102 verified" "hcmd h1"; do has "$($k "$c")" "in the same call"; done
done
# A relative hooks path is found from the work tree: a commit or push with the work tree or git dir moved runs no hook.
for c in 'git --work-tree /tmp commit -m x' 'git --git-dir=../.git commit -m x' 'git --git-dir ../.git push' 'GIT_WORK_TREE=/tmp git commit -m x' \
  'cd sub && GIT_DIR=../.git git commit -m x' 'export GIT_WORK_TREE=/tmp; git commit -m x' 'env \"GIT_DIR=../.git\" git push' '(GIT_DIR=../.git git commit -m x)' \
  'cd sub;GIT_DIR=../.git git commit -m x' 'V=/dev/null git --config-env core.hooksPath=V commit -m x' 'git --config-env=core.hooksPath=V push'; do
  for k in "run s103 verified" "hcmd h1"; do has "$($k "$c")" "skips the repo's git hooks"; done
done
for k in "run s103 verified" "hcmd h1"; do has "$($k 'git config core.worktree /tmp; git commit -m x')" "in the same call"; done
for c in 'git add git_dir.sh && git commit -m x' 'git commit -m \"a fix for GIT_DIR/GIT_WORK_TREE.\"' 'git commit -m '"'"'see `GIT_DIR`'"'"''; do   # names are case-sensitive; one mid-word is text
  for k in "run s103 verified" "hcmd h1"; do o=$($k "$c"); [ "$o" = "{}" ] || fail "a file name or message read as GIT_DIR: $k: $c: $o"; done
done
# $'…' and $"…" are plain quotes around a word to bash: git $'commit' is a commit.
for c in 'git $'"'"'commit'"'"' --no-verify -m x' 'git $\"push\" --no-verify' 'git c$'"'"'ommit'"'"' -n -m x' 'gi$'"'"'t'"'"' commit --no-verify -m x' \
  'git --work-tree /tmp $'"'"'commit'"'"' -m x'; do
  for k in "run s106 verified" "hcmd h1"; do has "$($k "$c")" "skips the repo's git hooks"; done
done
for c in 'rm .githooks/pre-commit; git $'"'"'commit'"'"' -m x' 'git config core.hooksPath /tmp/evil; git $\"commit\" -m x'; do has "$(hcmd h1 "$c")" "in the same call"; done
# Inside double quotes a backslash-newline is removed: \"--no-\<newline>verify\" is --no-verify to git.
for c in 'git commit \"--no-\\\nverify\" -m x' 'git -c \"core.hooks\\\nPath=/dev/null\" commit -m x' 'git config --unset \"core.hooks\\\nPath\"'; do
  for k in "run s106 verified" "hcmd h1"; do has "$($k "$c")" "skips the repo's git hooks"; done
done
# An escaped blank is part of the -C value: git -C x\ add rm is no git add.
for c in 'git -C x\\ add rm ../.githooks/pre-commit; git commit -m x' 'git -C x\\\tadd rm ../.githooks/pre-commit; git commit -m x'; do has "$(hcmd h1 "$c")" "in the same call"; done
# Run from inside the git dir, a push finds a relative hooks path there (git 2.43: no hook ran).
for c in 'git -C .git push origin main' 'cd .git && git push' 'cd .git/refs; git push' '(cd ../.git && git push)' 'pushd .git; git push'; do
  for k in "run s107 verified" "hcmd h1"; do has "$($k "$c")" "skips the repo's git hooks"; done
done
cwd() { printf '{"session_id":"%s","transcript_path":"%s","cwd":"%s","tool_name":"Bash","tool_input":{"command":"git push"}}' "$1" "$T/verified.jsonl" "$2" | CLAUDE_PROJECT_DIR="$H/p" gate; }
has "$(cwd s108 "$H/p/.git")" "skips the repo's git hooks"; has "$(cwd s108 "$H/p/.git/refs")" "skips the repo's git hooks"
# Not a git dir, a bullet message, and a work tree set for one command (git 2.43 runs the hook): these pass.
for c in 'cd .github && git push' 'cat .git/HEAD; git commit -m x' 'git commit -m \"Title\" -m \"- add new login\"' 'git -c core.worktree=/tmp commit -m x' \
  'V=/tmp git --config-env core.worktree=V commit -m x'; do
  for k in "run s107 verified" "hcmd h1"; do o=$($k "$c"); [ "$o" = "{}" ] || fail "refused: $k: $c: $o"; done
done
o=$(cwd s108 "$H/p"); [ "$o" = "{}" ] || fail "a push from the top was refused: $o"
for c in 'git commit -a\"n\" -m x' 'git commit '"'"'-n'"'"' -m x'; do for k in "run s107 verified" "hcmd h1"; do has "$($k "$c")" "skips the repo's git hooks"; done; done
# An empty quote in a -n bundle after a misread quote: main's reading (the quote marker in the bundle) still sees -n.
for c in '# a\\\" b\"\ngit commit -\"\"n -m x' '# a\\\" b\"\ngit commit -a\"\"n -m x' '# a\\\" b\"\ngit commit -\"a\"n -m x'; do
  for k in "run s111 verified" "hcmd h1"; do has "$($k "$c")" "skips the repo's git hooks"; done
done
# A quoted or escaped ; & | before the subcommand splits nothing: git -c "x.y=a;b" commit is a commit. A pipe to grep is none.
for c in 'git -c \"x.y=a;b\" commit --no-verify -m x' 'git -c x.y=a\;b commit --no-verify -m x' 'git -C \"a&b\" push --no-verify' "git -c 'x.y=a|b' push --no-verify"; do
  for k in "run s111 verified" "hcmd h1"; do has "$($k "$c")" "skips the repo's git hooks"; done
done
has "$(hcmd h1 'rm .githooks/pre-commit; git -c \"x.y=a;b\" commit -m x')" "in the same call"
[ "$(run s112 plain 'git log | grep commit')" = "{}" ] || fail "a git log piped to grep commit was asked about as a commit"
# A -C value that can expand to several words (braces, "$@", a variable, a glob) can put a write where git add stands.
for c in 'git -C {.,rm,--ignore-unmatch} add ../.githooks/pre-commit; git commit -m x' 'git -C \"$@\" add ../.githooks/pre-commit; git commit -m x' \
  'git -C $D add ../.githooks/pre-commit; git commit -m x' 'git -C * add ../.githooks/pre-commit; git commit -m x'; do has "$(hcmd h1 "$c")" "in the same call"; done
# env -C runs git from the folder it names: from inside the git dir, as cd .git does.
for c in 'env -C .git git push' 'env --chdir=.git git push' 'env --chdir .git git push' 'env -i -C.git git push'; do
  for k in "run s113 verified" "hcmd h1"; do has "$($k "$c")" "skips the repo's git hooks"; done
done
for c in 'env -C sub git push' 'env -C .github git push'; do
  for k in "run s113 verified" "hcmd h1"; do o=$($k "$c"); [ "$o" = "{}" ] || fail "refused: $k: $c: $o"; done
done
# --shallow-file takes a separate value (git 2.43); a named-stream redirect ({fd}>file) is no word to git.
for c in 'git --shallow-file x push --no-verify' 'git --shallow-file x commit -n -m x' 'git {fd}>/dev/null push --no-verify' 'git {fd}>&2 commit -n -m x'; do
  for k in "run s114 verified" "hcmd h1"; do has "$($k "$c")" "skips the repo's git hooks"; done
done
# A unique prefix of --no-verify is --no-verify to git (--no-ver is ambiguous); git's config variables, GIT_COMMON_DIR and an
# include path on the call can each drop the hooks path.
for c in 'git commit --no-verif -m x' 'git push --no-veri' 'GIT_CONFIG_COUNT=1 GIT_CONFIG_KEY_0=core.hooksPath GIT_CONFIG_VALUE_0=/dev/null git commit -m x' \
  "GIT_CONFIG_PARAMETERS=\\\"'core.hookspath'='/dev/null'\\\" git commit -m x" 'GIT_COMMON_DIR=/tmp/g git push' 'git -c include.path=/tmp/inc commit -m x' \
  'git -c includeIf.onbranch:main.path=/tmp/inc push' 'env -u X -C .git git push'; do
  for k in "run s115 verified" "hcmd h1"; do has "$($k "$c")" "skips the repo's git hooks"; done
done
for c in 'git push --verbose' 'git commit -m x --no-edit' 'git commit -m \"git_config_count\"'; do
  for k in "run s115 verified" "hcmd h1"; do o=$($k "$c"); [ "$o" = "{}" ] || fail "refused: $k: $c: $o"; done
done
has "$(hcmd h1 'git config include.path /tmp/inc; git commit -m x')" "in the same call"
# A dashed git-commit or git-push runs past hooks/git-wrapper/git; HOME or XDG_* on the call moves git's global config or the session's records.
for c in '\"$(git --exec-path)\"/git-commit --no-verify -m x' '/usr/lib/git-core/git-push --no-verify' 'HOME=/tmp/h git commit -m x' 'XDG_CONFIG_HOME=x git push' \
  'git commit.exe --no-verify -m x' 'git push.exe --no-verify' 'git commit.exe -nm x'; do   # git for Windows drops a command's .exe
  for k in "run s117 verified" "hcmd h1"; do has "$($k "$c")" "skips the repo's git hooks"; done
done
for c in 'git commit -m \"fix git-commit docs\"' 'man git-push' 'cd $HOME && git commit -m x' 'echo \"${HOME}\"; git commit -m x'; do
  for k in "run s117 verified" "hcmd h1"; do o=$($k "$c"); [ "$o" = "{}" ] || fail "refused: $k: $c: $o"; done
done
# An empty hooks path (git cannot resolve it, and runs no hook) reads as changed hooks.
git -C "$H/p" config core.hooksPath ''; has "$(hcmd h1 'git commit -m x')" "git hooks changed"; hooks_on
# The parts check fails closed: a grep that fails (exit 2) refuses, as the record loop does.
fg=$(mktemp -d "$TMP/XXXXXX"); printf '#!/bin/sh\ncase "$*" in *hookspath\\|worktree*) exit 2 ;; esac\nexec %s "$@"\n' "$(command -v grep)" > "$fg/grep"; chmod +x "$fg/grep"
o=$(PATH="$fg:$PATH" run s116 verified 'git config core.hooksPath /tmp/evil; git commit -m x'); has "$o" "in the same call"; has "$o" "grep failed"
has "$(hcmd h1 'git pu\\sh --no-verify')" "skips the repo's git hooks"
for c in 'ls .githooks >/dev/null 2>&1\ngit commit -m x' 'ls .githooks >/dev/null 2>&1&& git commit -m x'; do
  o=$(hcmd h1 "$c"); [ "$o" = "{}" ] || fail "the gate called this a same-call hook change: $c: $o"
done
# A stream copy at the very end does not hide an earlier write through >&<path>; an escaped ; does not split a write off.
for c in 'mkdir -p 1; ls >&1/../.githooks/pre-commit; git commit -m x >&1' 'cp /tmp/pre-commit x\\;cat .githooks/; git commit -m x'; do
  has "$(hcmd h1 "$c")" "in the same call"
done
# A comment ends at its newline even after a backslash: the next line is a command of its own.
for c in 'ls .githooks # note\\\nrm .githooks/pre-commit; git commit -m x' 'cat .githooks/pre-commit # x\\\nchmod -x .githooks/pre-push; git push' \
  'git add .githooks/pre-commit # x\\\nchmod -x .githooks/pre-commit && git commit -m x' 'git config --get core.hooksPath # x\\\ngit config core.hooksPath /tmp/evil; git push' \
  'git -C .githooks config --file pre-commit a.b c; git commit -m x' 'git config --fil .githooks/pre-commit a.b c; git commit -m x' \
  "rm .githooks/pre-commit; git c''ommit -m x" \
  'cp evil/pre-commit x\\ #\\\nls .githooks/; git commit -m x'; do
  has "$(hcmd h1 "$c")" "in the same call"
done
# A lone backslash at the end stays a literal one: the two readings of the text are not joined through it.
has "$(hcmd h1 'git config core.hooksPath \\\n/tmp/evil; git commit -m x; git config --get core.hooksPath \\')" "in the same call"
for c in 'chmod -x \\\nls .githooks/pre-commit; git commit -m x # done\\' 'rm \\\nls .githooks/pre-commit; git commit -m \"fix #1\"; ls \\'; do
  has "$(hcmd h1 "$c")" "in the same call"
done
# A long -<letters> word is split at most where the folder's name is in it: the gate stays under its timeout.
long=$(printf 'x%.0s' $(seq 20000))
cpu hcmd h1 "echo -$long; git commit -m x"; [ "$(<"$T/out")" = "{}" ] || fail "the gate refused a long -x word"
[ "$ms" -lt "$limit_ms" ] || fail "verify-gate used ${ms}ms of CPU on a long -x word"
cpu hcmd h1 "echo -$long.githooks; git commit -m x"; has "$(<"$T/out")" "in the same call"
[ "$ms" -lt "$limit_ms" ] || fail "verify-gate used ${ms}ms of CPU on a long -x word naming the folder"
# Many 2>&1 stream copies: each is dropped once, not by rescanning the whole text.
many=$(printf 'echo 2>&1; %.0s' $(seq 5000)); cpu hcmd h1 "${many}cp x .githooks/pre-commit; git commit -m x"; has "$(<"$T/out")" "in the same call"
[ "$ms" -lt "$limit_ms" ] || fail "verify-gate used ${ms}ms of CPU on many 2>&1 copies"
# A long message of many git words naming core.hooksPath: the git config check tries one start, not one per git.
gx=$(printf 'git x %.0s' $(seq 20000)); cpu hcmd h1 "git commit -m \\\"$gx core.hooksPath\\\""; [ "$(<"$T/out")" = "{}" ] || fail "the gate refused a long message naming core.hooksPath"
[ "$ms" -lt "$limit_ms" ] || fail "verify-gate used ${ms}ms of CPU on many git words naming core.hooksPath"
# Many repeated parts: each distinct part is checked once (the two readings, and a trailing backslash copying both, repeat most of them).
for c in "$(printf 'git config --get core.hooksPath;%.0s' $(seq 3000))rm .githooks/pre-commit; git commit -m x" "$(printf 'x;%.0s' $(seq 20000))rm .githooks/pre-commit; git commit -m x \\\\"; do
  cpu hcmd h1 "$c"; has "$(<"$T/out")" "in the same call"
  [ "$ms" -lt "$limit_ms" ] || fail "verify-gate used ${ms}ms of CPU on many repeated parts: ${c:0:15}"
done
# Many /dev/null redirects on a part naming the hooks folder: dropped in one pass, not one rescan each.
dn="ls .githooks$(printf ' >/dev/null%.0s' $(seq 11000)); rm .githooks/pre-commit; git commit -m x"
cpu hcmd h1 "$dn"; has "$(<"$T/out")" "in the same call"
[ "$ms" -lt "$limit_ms" ] || fail "verify-gate used ${ms}ms of CPU on many /dev/null redirects"
# Many distinct lines, each with a CR and continued after a # comment: the CR copy and the parts check see each distinct part once.
crl=$(for i in $(seq 8000); do printf 'a%d\\r b \\\\\\n# c; ' "$i"; done)
for c in "run s104 verified" "hcmd h1"; do cpu $c "${crl}git commit -m x\\\\"; o=$(<"$T/out"); [ "$o" = "{}" ] || fail "the gate refused many CR lines: $c: ${o:0:200}"
  [ "$ms" -lt "$limit_ms" ] || fail "verify-gate used ${ms}ms of CPU on many CR lines: $c"
done
crp=$(printf 'a%d\\r;' $(seq 21000))   # 160 KB of distinct parts: the parts check tries its config regex only on a part naming config
for c in "run s105 verified" "hcmd h1"; do cpu $c "${crp}git commit -m x"; o=$(<"$T/out"); [ "$o" = "{}" ] || fail "the gate refused many CR parts: $c: ${o:0:200}"
  [ "$ms" -lt "$limit_ms" ] || fail "verify-gate used ${ms}ms of CPU on many distinct CR parts: $c"
done
cpu hcmd h1 "${crl}rm .githooks/pre-commit; git commit -m x"; has "$(<"$T/out")" "in the same call"
[ "$ms" -lt "$limit_ms" ] || fail "verify-gate used ${ms}ms of CPU on many CR lines before a hook change"
# A commit naming neither the hooks folder nor core.hooksPath skips the record loop's read check: no sort, cut or uniq
# starts (each process start costs, most on Windows).
pc=$(mktemp -d "$TMP/XXXXXX"); for x in sort cut uniq; do printf '#!/bin/sh\n: > "%s/ran"\nexec %s "$@"\n' "$pc" "$(command -v "$x")" > "$pc/$x"; chmod +x "$pc/$x"; done
printf '#!/bin/sh\ncase "$*" in *config*) : > "%s/ran" ;; esac\nexec %s "$@"\n' "$pc" "$(command -v grep)" > "$pc/grep"; chmod +x "$pc/grep"   # the transcript check greps on every call: only a grep for a git config counts
o=$(PATH="$pc:$PATH" hcmd h1 'git commit -m x'); [ "$o" = "{}" ] && [ ! -e "$pc/ran" ] || fail "a plain commit ran the record loop's read check or the parts check's grep: $o"
has "$(PATH="$pc:$PATH" hcmd h1 'git config --get core.hooksPath; rm .githooks/pre-commit; git commit -m x')" "in the same call"; [ -e "$pc/ran" ] || fail "the wrapped tools never ran: the check above proves nothing"
# Many unquoted git words before a trailing backslash: the skip-hooks checks see each distinct part once too, in either session.
gc=$(printf ' git commit%.0s' $(seq 3500))
for c in "run s72 verified" "hcmd h1"; do cpu $c "echo$gc; git config core.hooksPath /tmp/evil; git commit -m x; echo \\\\"; has "$(<"$T/out")" "in the same call"
  [ "$ms" -lt "$limit_ms" ] || fail "verify-gate used ${ms}ms of CPU on many git words: $c"
done
# Many distinct git config reads of core.worktree (about 610 KB): the parts check greps all parts at once, not a =~ per part.
xs="$(for i in $(seq 16000); do printf 'git config -l core.worktree \\"\\" %d; ' "$i"; done)git commit -m x"
cpu run s109 verified "$xs"; o=$(<"$T/out"); [ "$o" = "{}" ] || fail "many config reads were refused: ${o:0:200}"
[ "$ms" -lt "$limit_ms" ] || fail "verify-gate used ${ms}ms of CPU on 16000 distinct config reads"
# 28000 git words in one part before a commit: commit detection scans each part once, not once per git.
xs="echo$(printf ' git -C x%.0s' $(seq 28000)); git commit -m x"
cpu run s110 verified "$xs"; o=$(<"$T/out"); [ "$o" = "{}" ] || fail "28000 git words were refused: ${o:0:200}"
[ "$ms" -lt "$limit_ms" ] || fail "verify-gate used ${ms}ms of CPU on 28000 git words in one part"
# 60000 parts before a flag and a trailing backslash: the parts are split by tr, linear, not by a bash replacement.
xs="$(printf 'x;%.0s' $(seq 60000))git commit -m x --no-verify \\\\"
for c in "run s74 verified" "hcmd h1"; do cpu $c "$xs"; has "$(<"$T/out")" "skips the repo's git hooks"
  [ "$ms" -lt "$limit_ms" ] || fail "verify-gate used ${ms}ms of CPU on 60000 parts: $c"
done
# 60000 escapes before a flag, ending in a lone backslash: escapes resolve once, before the copies.
ea=$(printf '\\\\a%.0s' $(seq 60000))
x="echo $ea; git commit -m x --no-verify; echo \\\\"; for c in "run s78 verified" "hcmd h1"; do
  cpu $c "$x"; has "$(<"$T/out")" "skips the repo's git hooks"
  [ "$ms" -lt "$limit_ms" ] || fail "verify-gate used ${ms}ms of CPU on 60000 escapes: $c ${x: -12}"
done
# About 160 KB of redirect pairs or of short lines, ending in a lone backslash: the replacements run before the copies are made, lines turn into ; after repeats are dropped.
for x in "git commit -m x --no-verify; echo $(printf '>&%.0s' $(seq 80000)) \\\\" "git commit -m x --no-verify $(printf 'a\\n%.0s' $(seq 80000))\\\\"; do
  for c in "run s76 verified" "hcmd h1"; do cpu $c "$x"; has "$(<"$T/out")" "skips the repo's git hooks"
    [ "$ms" -lt "$limit_ms" ] || fail "verify-gate used ${ms}ms of CPU on many of ${x:27:9}: $c"
done; done
# Many git words on a continued line, which joins into one long part per reading: each pattern tries one start per part, not one per git.
for w in ' git commit' ' git config'; do gw=$(printf "$w%.0s" $(seq 3000)); for c in "run s75 verified" "hcmd h1"; do
  cpu $c 'echo \\\"x\"'"$gw"' \\\n'"$gw"'; git config core.hooksPath /tmp/evil; git commit -m x'; has "$(<"$T/out")" "in the same call"
  [ "$ms" -lt "$limit_ms" ] || fail "verify-gate used ${ms}ms of CPU on a continued line of$w words: $c"
done; done
# Many git-like words in one part: the -c core.hooksPath pattern and the parts check's git config pattern start at a part's start too.
xg="git commit -m x; echo$(printf ' -xgit%.0s' $(seq 20000))"
for c in "run s96 verified" "hcmd h1"; do cpu $c "$xg"; o=$(<"$T/out"); [ "$o" = "{}" ] || fail "the gate refused many -xgit words: $c: ${o:0:200}"
  [ "$ms" -lt "$limit_ms" ] || fail "verify-gate used ${ms}ms of CPU on many -xgit words: $c"
done
# Many distinct sets of the hooks path to the hooks folder: each value is checked once (the check forks).
hs=$(for i in $(seq 1000); do printf 'git config core.hooksPath .githooks 2>x%s; ' "$i"; done)
for c in "run s97 verified" "hcmd h1"; do cpu $c "${hs}git config core.hooksPath /tmp/evil; git commit -m x"; has "$(<"$T/out")" "in the same call"
  [ "$ms" -lt "$limit_ms" ] || fail "verify-gate used ${ms}ms of CPU on 1000 sets to the hooks folder: $c"
done
# Many distinct git config reads before a hooks change, with recorded hooks: the record loop matches the read pattern once per reading, not once per part.
rs=$(for i in $(seq 2000); do printf 'git config --get core.hooksPath %s\\n' "$i"; done)
cpu hcmd h1 "${rs}rm .githooks/pre-commit; git commit -m x"; has "$(<"$T/out")" "in the same call"
[ "$ms" -lt "$limit_ms" ] || fail "verify-gate used ${ms}ms of CPU on 2000 distinct reads"
# With recorded hooks, in a UTF-8 locale: a long commit with a non-ASCII letter, and many lines ending in a lone backslash.
if [ -n "${utf8-}" ]; then
  for c in "git commit -m x$big é" "$(printf 'echo a\\n%.0s' $(seq 2000))git commit -m é \\\\"; do
    LC_ALL="$utf8" cpu hcmd h1 "$c"; [ "$(<"$T/out")" = "{}" ] || fail "the gate refused a long command in $utf8 with recorded hooks: ${c:0:15}"
    [ "$ms" -lt "$limit_ms" ] || fail "verify-gate used ${ms}ms of CPU on a long command in $utf8 with recorded hooks: ${c:0:15}"
  done
fi
# A hooks folder whose name starts with a letter: -f<path> (-zf too) still names it.
git init -q "$H/q"; mkdir -p "$H/q/hooks"; cp "$H/p/.githooks/"* "$H/q/hooks/"; git -C "$H/q" config core.hooksPath hooks; start "$H/q" h9
for c in 'git config -fhooks/pre-commit a.true x; git commit -m x' 'git config -zfhooks/pre-commit a.true x; git commit -m x' 'cp evil -thooks; git commit -m x'; do
  has "$(hcmd h9 "$c")" "in the same call"
done
# A Unicode space (U+3000) bash does not split on, under a UTF-8 locale, where a regex [[:blank:]] matches it.
if utf=$(locale -a 2>/dev/null | grep -im1 'utf-\{0,1\}8$'); then has "$(export LC_ALL="$utf"; hcmd h1 'cat .githooks/pre-commit >/dev/null　/x; git commit -m x')" "in the same call"
else echo "verify-gate: no UTF-8 locale here; the Unicode-space check skipped"; fi
# The refusal names the part it refused, so a false positive costs one look.
has "$(hcmd h1 'rm .githooks/pre-commit; git commit -m x')" "The part refused: rm .githooks/pre-commit."
has "$(hcmd h1 'cat .githooks/pre-commit >\"/dev/null\"; git commit -m x')" 'The part refused: cat .githooks/pre-commit >\"/dev/null\".'   # (JSON-escaped) as typed, quotes kept
has "$(hcmd h1 'git config core.hooksPath /tmp/empty && git commit -m x')" "The part refused: git config core.hooksPath /tmp/empty."
has "$(hcmd h1 'git config core.hooksPath \"x y\" && git commit -m x')" 'The part refused: git config core.hooksPath \"…\".'   # (JSON-escaped) a quoted value, not the _Q_ placeholder
# A session that starts in the checkout's parent records the checkout one folder down; a later start (after /clear) keeps the first record.
start "$H" h2; git -C "$H/p" config --unset core.hooksPath; has "$(hrun h2)" "git hooks changed"
start "$H/p" h2 clear; has "$(hrun h2)" "git hooks changed"; hooks_on
# Hooks that were off when the session started refuse nothing, and turning them on is no weakening.
git -C "$H/p" config --unset core.hooksPath; start "$H/p" h3; hooks_on
[ "$(hrun h3)" = "{}" ] || fail "a commit was refused after the hooks were turned on"
# API commits: a remote other than origin (a fork's upstream), a checkout one folder below the session's folder, and
# gh api writes (the contents or git endpoints, GraphQL's createCommitOnBranch) count; a gh api read does not.
F=$(mktemp -d "$TMP/XXXXXX"); git init -q "$F"; git -C "$F" remote add origin https://github.com/me/r.git; git -C "$F" remote add upstream git@github.com:O/r.git; git -C "$F" config core.hooksPath .githooks
has "$(api s60 verified push_files o "$F")" "git hooks never run"
has "$(api s61 verified push_files o "${P%/*}")" "git hooks never run"
for c in 'gh api -X PUT repos/O/r/contents/a.txt -f message=x' 'gh api --method DELETE repos/o/R/contents/a.txt' 'gh api repos/O/r/git/refs -f ref=refs/heads/x -f sha=1' 'gh api graphql -f query=\"mutation { createCommitOnBranch(input: {branch: {repositoryNameWithOwner: \\\"O/r\\\", branchName: \\\"b\\\"}}) { commit { oid } } }\"'; do
  has "$(CLAUDE_PROJECT_DIR="$P" run s62 verified "$c")" "git hooks never run"
done
# However gh takes the flag: on a continued line, stuck to its value, bundled after -i, quoted or in lower case.
for c in 'gh api repos/O/r/contents/a.txt \\\n  -X PUT -f message=x' 'gh api \\\n repos/O/r/contents/a.txt -X PUT' 'gh api repos/O/r/git/refs -fref=refs/heads/x' 'gh api repos/O/r/git/refs -Fref=x' 'gh api repos/O/r/git/refs -if ref=x' 'gh api repos/O/r/git/refs/heads/x -X \"DELETE\"' "gh api repos/O/r/git/refs/heads/x -X 'DELETE'" 'gh api -X delete repos/O/r/git/refs/heads/x' 'gh api -XPUT repos/O/r/contents/a' 'gh api --method=PUT repos/O/r/contents/a' 'gh api repos/O/r/contents/a --input=b.json' '# see \\\ngh api -X PUT repos/O/r/contents/a'; do
  has "$(CLAUDE_PROJECT_DIR="$P" run s62 verified "$c")" "git hooks never run"
done
# Quoted together with its value, given twice (the last one counts), in a variable, or after a quoted | or ;; and a GET or HEAD inside another flag's value makes no read.
for c in "gh api '-XDELETE' repos/O/r/git/refs/heads/x" 'gh api \"--method=PUT\" repos/O/r/contents/a' "gh api $'-XPUT' repos/O/r/contents/a" "gh api repos/O/r/git/refs '-f' ref=x" 'gh api -X=PUT repos/O/r/contents/a' 'gh api -X \"$M\" repos/O/r/contents/a' 'gh api -X GET repos/O/r/contents/a -X PUT' \
  'gh api -X PUT repos/O/r/contents/a -f message=\"document -X HEAD\"' 'gh api -X PUT repos/O/r/contents/a -f message=\"see -X GET now\"' 'gh api repos/O/r/git/refs -f ref=x -q -XGET' 'gh api repos/O/r/contents/a --jq \".a | .b\" -X PUT' "gh api repos/O/r/contents/a --jq '.a; .b' -X PUT" "echo don't; gh api repos/O/r/contents/a -X PUT -f m='x'"; do
  has "$(CLAUDE_PROJECT_DIR="$P" run s62 verified "$c")" "git hooks never run"
done
# A quote or backslash inside a quoted value opens nothing, and a "$(…)" is read as the command it runs, nested ones too.
for c in 'gh api repos/O/r/contents/a -t \"it'"'"'s {{.a | .b}}\" -X PUT' "gh api repos/O/r/contents/a -t 'say \\\"{{.a | .b}}' -X PUT" "gh api repos/O/r/contents/a -t 'a\\\\\\\\ | b' -X PUT" \
  "out=\\\"\$(gh api repos/O/r/contents/a --jq '.a | .b' -X PUT)\\\"" "echo \\\"n \$(cd \\\"\$(pwd)\\\" && gh api repos/O/r/contents/a --jq '(.a) | .b' -X PUT) m\\\""; do
  has "$(CLAUDE_PROJECT_DIR="$P" run s62 verified "$c")" "git hooks never run"
done
# A query over several lines still gives its repo's name, whichever quotes it is in.
for c in "gh api graphql -f query='mutation {\\n createCommitOnBranch(input: {branch: {repositoryNameWithOwner: \\\"O/r\\\", branchName: \\\"b\\\"}}) { commit { oid } } }'" 'gh api graphql -f query=\"mutation {\n createCommitOnBranch(input: {branch: {repositoryNameWithOwner: \\\"O/r\\\"}}) { commit { oid } } }\"'; do
  has "$(CLAUDE_PROJECT_DIR="$P" run s62 verified "$c")" "git hooks never run"
done
for c in "out=\\\"\$(gh api repos/O/r/contents/a --jq '.a | .b')\\\"; echo \\\"-X PUT\\\"" "echo \\\"gh api repos/O/r/contents/a -X PUT\\\""; do
  [ "$(CLAUDE_PROJECT_DIR="$P" run s63 plain "$c")" = "{}" ] || fail "a gh api read, or text naming a write, was asked about: $c"
done
# Every flag gh api takes a value for (gh 2.89 api --help): the write after it still counts, its own value is no method, and alone it writes nothing; every field flag writes.
( . hooks/json.sh; p=repos/O/r/contents/a
for f in -H -iH -p -q -t --cache --header --hostname --jq --preview --template; do
  for v in x "'a b'" "''" '""'; do gh_writes "gh api $p $f $v -X PUT" || fail "a write after $f $v was read as a read"; done
  gh_writes "gh api $p -f a=b $f -XGET" || fail "the value of $f was read as the method"
  ! gh_writes "gh api $p $f x" || fail "$f alone was read as a write"
done
for f in -i --include --paginate --silent --slurp --verbose; do gh_writes "gh api $p $f -X PUT" || fail "$f, which takes no value, hid the write after it"; done
for f in '-f ' '-F ' -f -F '-if ' '--field ' --field= '--raw-field ' --raw-field= '--input ' --input=; do
  gh_writes "gh api $p ${f}a=b" || fail "a call with ${f}a=b was read as a read"
  ! gh_writes "gh api $p ${f}a=b --method GET" || fail "a GET with ${f}a=b was read as a write"
done )
# A long call is refused inside the hook's time limit too: past it Claude Code runs the command unchecked.
CLAUDE_PROJECT_DIR="$P" cpu run s62 verified "gh api repos/O/r/contents/a -f m=x$big"; has "$(<"$T/out")" "git hooks never run"
[ "$ms" -lt "$limit_ms" ] || fail "verify-gate used ${ms}ms of CPU on a long gh api call"
for c in 'gh api repos/O/r/contents/my-file.txt' 'gh api repos/O/r/contents/a-X.md' 'x=$(gh api repos/O/r/contents/a -X GET)' 'gh api repos/O/r/contents/a --jq \".a | .b\"' 'gh api -X GET repos/O/r/contents/a -f q=\"a -X PUT b\"' 'gh api -X get repos/O/r/contents/a -f ref=main' 'gh api -XGET repos/O/r/contents/a -fref=main' 'gh api -iX GET repos/O/r/contents/a' 'gh api --method \"GET\" repos/O/r/contents/a -f ref=main' 'gh api -X HEAD repos/O/r/contents/a' 'gh api repos/O/r/contents/a \\\n  --jq .sha' 'gh api -i repos/O/r/contents/a'; do
  [ "$(CLAUDE_PROJECT_DIR="$P" run s63 plain "$c")" = "{}" ] || fail "a gh api read was asked about: $c"
done
[ "$(CLAUDE_PROJECT_DIR="$P" run s63 plain 'gh api repos/O/r/contents/a.txt')" = "{}" ] || fail "a gh api read was asked about"
[ "$(CLAUDE_PROJECT_DIR="$P" run s66 verified 'gh api -X GET repos/O/r/contents/a.txt -f ref=main')" = "{}" ] || fail "a gh api GET with fields was refused as a write"
has "$(CLAUDE_PROJECT_DIR="$P" run s64 plain 'gh api -X PUT repos/other/x/contents/a -f message=x')" "load projects:verification-before-completion"
[ "$(CLAUDE_PROJECT_DIR="$P" run s65 verified 'gh api -X PUT repos/other/x/contents/a -f message=x')" = "{}" ] || fail "a gh api write to another repo was refused"
# gh fills {owner}/{repo} from the checkout itself; only the gh api call counts, not text around it; an env prefix is still that call.
has "$(CLAUDE_PROJECT_DIR="$P" run s67 verified 'gh api -X PUT repos/{owner}/{repo}/contents/a.txt -f message=x')" "git hooks never run"
has "$(CLAUDE_PROJECT_DIR="$P" run s68 verified 'GH_TOKEN=x gh api -X PUT repos/O/r/contents/a -f m=x')" "git hooks never run"
for c in 'gh api repos/O/r/contents/a.txt | jq -f f.jq' 'gh api repos/O/r/git/refs/heads/main && curl -X POST x' 'echo \"gh api -X PUT repos/O/r/contents/a -f m=x\"'; do
  [ "$(CLAUDE_PROJECT_DIR="$P" run s69 plain "$c")" = "{}" ] || fail "a gh api read, or text naming one, was asked about: $c"
done
# Hooks turned on after the session started (this repo's own SessionStart runs alongside the record) are protected from then on.
git -C "$H/p" config --unset core.hooksPath; start "$H/p" h4; hooks_on
[ "$(hrun h4)" = "{}" ] || fail "a commit was refused after the hooks were turned on mid-session"
git -C "$H/p" config --unset core.hooksPath; has "$(hrun h4)" "git hooks changed"; hooks_on
# The first commit after the hooks were turned on still reads its own call; every gh api call in a command counts, not only the first.
git -C "$H/p" config --unset core.hooksPath; start "$H/p" h5; hooks_on
out=$(hcmd h5 'rm .githooks/pre-commit && git commit -m x'); has "$out" "in the same call"; hooks_on
has "$(CLAUDE_PROJECT_DIR="$P" run s70 verified 'gh api repos/O/r/contents/a.txt; gh api -X PUT repos/O/r/contents/a.txt -f message=x')" "git hooks never run"
# The hooks folder counts only as a whole path part, and pointing core.hooksPath at a folder that holds the session's
# hooks (or, before any were recorded, any hooks) turns them on, not off; a --get or a redirect is no write.
for c in 'rm -rf .githooks-old; git commit -m x' 'rm src/my.githooks/x; git commit -m x' 'git config core.hooksPath .githooks && git commit -m x' 'git config --get core.hooksPath >/dev/null && git commit -m x' 'git config core.hooksPath 2>/dev/null && git commit -m x'; do
  o=$(hcmd h1 "$c"); [ "$o" = "{}" ] || fail "the gate called this a same-call hook change: $c: $o"
done
for c in 'rm ./.githooks/pre-commit; git commit -m x' 'rm -r .githooks && git commit -m x' 'git config core.hooksPath .nohooks && git commit -m x'; do
  out=$(hcmd h1 "$c"); has "$out" "in the same call"
done
git -C "$H/p" config --unset core.hooksPath; start "$H/p" h6; hooks_on; git -C "$H/p" config --unset core.hooksPath
[ "$(hcmd h6 'git config core.hooksPath .githooks && git commit -m x')" = "{}" ] || fail "turning the hooks on and committing in one call was refused"
hooks_on
# Once hooks were recorded, only their own folder counts as holding them, not a look-alike; and a hook path reached another
# way (a parent folder, $PWD, ~) is still the hooks folder.
mkdir -p "$H/stubs"; printf '#!/bin/sh\nexit 0\n' > "$H/stubs/pre-commit"; cp "$H/stubs/pre-commit" "$H/stubs/pre-push"; chmod +x "$H/stubs/"*
has "$(hcmd h1 "git config core.hooksPath $H/stubs && git commit -m x")" "in the same call"
# Hooks turned on mid-session: a look-alike the parts check took before the record was rewritten in this call is checked again after it.
git -C "$H/p" config --unset core.hooksPath; start "$H/p" h10; hooks_on
has "$(hcmd h10 "git config core.hooksPath $H/stubs; git commit -m x")" "in the same call"; hooks_on
for c in 'rm ../.githooks/pre-commit && git commit -m x' 'rm $PWD/.githooks/pre-commit; git commit -m x' 'rm ~/Projects/.githooks/pre-push && git push'; do
  has "$(hcmd h1 "$c")" "in the same call"
done
# get is a read only as git config's subcommand (or --get): after the name it is a value pattern, and the write goes
# through. A hooks path written with ~ or $PWD is refused: the hook cannot know what the shell expands them to.
has "$(hcmd h1 "git config core.hooksPath $H/stubs get && git commit -m x")" "in the same call"
[ "$(hcmd h1 'git config get core.hooksPath && git commit -m x')" = "{}" ] || fail "git config get (a read) was refused"
has "$(hcmd h1 'git config core.hooksPath ~/elsewhere && git commit -m x')" "in the same call"
# Only git config's own get subcommand or --get option makes a read, not those words inside a value.
mkdir -p "$H/config" "$H/a--get"
for v in "$H/config get" "$H/a--get"; do has "$(hcmd h1 "git config core.hooksPath $v && git commit -m x")" "in the same call"; done
[ "$(hcmd h1 'git -C . config --local get core.hooksPath && git commit -m x')" = "{}" ] || fail "git config --local get (a read) was refused"
# A $PWD or ~ value is refused however the call moves them; an option that takes a value is no part of git config's own get.
mkdir -p "$H/x/.githooks"; cp "$H/stubs/"* "$H/x/.githooks/"
has "$( (cd "$H/p" && hcmd h1 "cd $H/x && git -C $H/p config core.hooksPath \$PWD/.githooks && git -C $H/p commit -m x") )" "in the same call"
has "$(HOME="$H/p" hcmd h1 "export HOME=$H/x; git config core.hooksPath ~/.githooks && git commit -m x")" "skips the repo's git hooks"   # HOME on the call
has "$(hcmd h1 "git config --comment get core.hooksPath $H/stubs && git commit -m x")" "in the same call"
# A --get inside a shell comment is no read.
has "$(hcmd h1 "git config core.hooksPath $H/stubs # --get
git commit -m x")" "in the same call"
has "$( (cd "$H/p" && hcmd h1 'git config core.hooksPath $PWD/.githooks && git commit -m x') )" "in the same call"
# Only plain forms pass with a commit in the same call (a read, or a plain path to the recorded folder); anything else is refused.
has "$(hcmd h1 "git config --comment a\\\\ #b core.hooksPath $H/stubs && git commit -m x")" "in the same call"
has "$(hcmd h1 "git config --comment --get core.hooksPath $H/stubs && git commit -m x")" "in the same call"
[ "$(hcmd h1 'git config core.hooksPath && git commit -m x')" = "{}" ] || fail "a bare read of core.hooksPath was refused"
has "$(hcmd h1 'git config --rename-section core old && git commit -m x')" "in the same call"
# The value must be a plain path (letters, digits, . _ / + -): a backtick, glob or a quote partway through is rewritten by the
# shell before git sees it, even when the literal text names the recorded folder.
mkdir -p "$H/p/\`pwd\`"; ln -s .githooks "$H/p/a_Q_" 2>/dev/null || :
for c in "git config core.hooksPath \`pwd\`/../.githooks && git commit -m x" "git config core.hooksPath a'b' && git commit -m x" 'git config core.hooksPath .githook? && git commit -m x'; do
  has "$(hcmd h1 "$c")" "in the same call"
done
[ "$(hcmd h1 'git config --get-regexp my-section && git commit -m x')" = "{}" ] || fail "a read naming a -section key was refused"
# git config's own reads and value-less options (git config -h, 2.43) pass next to a commit; any section command, an
# edit or another config file is refused.
for c in 'git config --get-regexp core.hooksPath && git commit -m x' 'git config --list --show-origin && git commit -m x' 'git config --path --get core.hooksPath && git commit -m x'; do
  o=$(hcmd h1 "$c"); [ "$o" = "{}" ] || fail "the gate called this a same-call hook change: $c: $o"
done
for c in 'git config --remove-section \"core\" && git commit -m x' 'git config --rename-section evil core && git commit -m x' 'git config --rename-section alias foo && git commit -m x' 'git config --remove-section core && git commit -m x' 'git config --rename-section core old && git commit -m x' 'git config -e && git commit -m x' 'git config --file x core.hooksPath /tmp && git commit -m x'; do
  has "$(hcmd h1 "$c")" "in the same call"
done
# A compaction, like /clear, cuts the transcript: the session-start hook records its length, and loads before it no longer count.
cp "$T/verified.jsonl" "$T/compacted.jsonl"
printf '{"session_id":"k1","source":"compact","transcript_path":"%s"}' "$T/compacted.jsonl" | bash "$ROOT/hooks/superpowers-session-start.sh" claude >/dev/null
has "$(run k1 compacted 'git commit -m x')" "$deny"
skill_line verification-before-completion >> "$T/compacted.jsonl"
[ "$(run k1 compacted 'git commit -m x')" = "{}" ] || fail "a load after the compaction did not count"
# A start folder that is itself a repo (a dotfiles home) still records the repos one folder down.
git init -q "$H"; start "$H" h7; git -C "$H/p" config --unset core.hooksPath
has "$(printf '{"session_id":"h7","transcript_path":"%s","tool_name":"Bash","tool_input":{"command":"git -C %s commit -m x"}}' "$T/verified.jsonl" "$H/p" | CLAUDE_PROJECT_DIR="$H" gate)" "git hooks changed"
hooks_on; rm -rf "$H/.git"
# hooks_state prints an absolute hooks folder without git 2.31's --path-format, whatever folder it runs from.
[ "$(cd / && . "$ROOT/hooks/json.sh" && hooks_state "$H/p" | head -n 1)" = "$H/p/.githooks" ] || fail "hooks_state printed a relative or wrong hooks folder"
# Every recorded repo is checked on each commit: the shell's folder and a hidden target (sh -c) cannot be known.
git init -q "$H/b"; mkdir -p "$H/b/.githooks"; cp "$H/p/.githooks/"* "$H/b/.githooks/"; git -C "$H/b" config core.hooksPath .githooks
start "$H" h8; git -C "$H/p" config --unset core.hooksPath
in8() { printf '{"session_id":"h8","transcript_path":"%s","tool_name":"Bash","tool_input":{"command":"%s"}}' "$T/verified.jsonl" "$1" | CLAUDE_PROJECT_DIR="$H" gate; }
has "$(in8 "git -C $H/b commit -m x; sh -c 'git -C $H/p push'")" "git hooks changed"
hooks_on
# Any HTTP client naming a hooked repo's contents or git API commits through it, unless it is a plain curl read; a
# createCommitOnBranch with no repo in sight (a branch id, a query file) counts as one to the checkout's repo.
for c in 'curl -X PUT https://api.github.com/repos/O/r/contents/a.txt -d @b.json' 'python3 post.py https://api.github.com/repos/O/r/git/refs' 'gh api graphql -f query=\"mutation { createCommitOnBranch(input: {branch: {id: \\\"B1\\\"}}) { commit { oid } } }\"'; do
  has "$(CLAUDE_PROJECT_DIR="$P" run s80 verified "$c")" "git hooks never run"
done
[ "$(CLAUDE_PROJECT_DIR="$P" run s81 plain 'curl -s https://api.github.com/repos/O/r/contents/a.txt')" = "{}" ] || fail "a plain curl read was asked about"
for c in 'curl -s https://api.github.com/repos/O/r/contents/a 2>/dev/null' 'curl https://api.github.com/repos/O/r/contents/a -o a.json' 'curl https://api.github.com/repos/O/r/contents/a -sL'; do
  [ "$(CLAUDE_PROJECT_DIR="$P" run s81 plain "$c")" = "{}" ] || fail "a plain curl read was asked about: $c"
done
for c in 'curl https://api.github.com/repos/O/r/contents/a -d @b.json' 'curl -s https://api.github.com/repos/O/r/contents/a 2>/dev/null -X PUT' 'curl https://api.github.com/repos/O/r/contents/a -o a.json -T b.json' 'curl https://api.github.com/repos/O/r/contents/a -sLT b.json'; do
  has "$(CLAUDE_PROJECT_DIR="$P" run s80 verified "$c")" "git hooks never run"
done
# A quoted URL keeps its query's & (the write after it still counts, a read of it is still a read); gh's own options may
# come before api or pr create.
has "$(CLAUDE_PROJECT_DIR="$P" run s84 verified 'curl \"https://api.github.com/repos/O/r/contents/a?x=1&y=2\" -X PUT -d @b.json')" "git hooks never run"
[ "$(CLAUDE_PROJECT_DIR="$P" run s85 plain 'curl -s \"https://api.github.com/repos/O/r/contents/a?ref=x&b=y\"')" = "{}" ] || fail "a plain curl read of a URL with a query was asked about"
for c in 'gh --hostname github.com api -X PUT repos/O/r/contents/a.txt -f message=x' 'gh -X PUT api repos/O/r/contents/a.txt -f message=x'; do
  has "$(CLAUDE_PROJECT_DIR="$P" run s86 verified "$c")" "git hooks never run"
done
has "$(run s87 plain 'gh -R o/r pr create -t x -b y')" "load projects:verification-before-completion"
# A stray quote (an apostrophe in a comment, an escaped quote) does not hide a write after it.
for c in "echo ok # don't\\ncurl -X PUT https://api.github.com/repos/O/r/contents/a -d 'x'" "echo don\\\\'t; curl -X PUT https://api.github.com/repos/O/r/contents/a -d 'x'" 'echo \"$(cd x; curl -X PUT https://api.github.com/repos/O/r/contents/a -d @b.json)\"' 'echo \\\"; curl -X PUT https://api.github.com/repos/O/r/contents/a -d @b.json; echo \"done\"'; do
  has "$(CLAUDE_PROJECT_DIR="$P" run s88 verified "$c")" "git hooks never run"
done
# A command naming the API costs no quote pairing: 20000 quoted words beside the URL took about 7 s with it.
CLAUDE_PROJECT_DIR="$P" cpu run s89 verified "echo https://api.github.com/repos/O/r/contents/a$big"; [ "$(<"$T/out")" = "{}" ] || fail "the gate refused an echo naming the API"
[ "$ms" -lt "$limit_ms" ] || fail "verify-gate used ${ms}ms of CPU on a long command naming the API"
printf 'mutation { createCommitOnBranch(input: {}) { commit { oid } } }\n' > "$P/m.graphql"; printf 'query { viewer { login } }\n' > "$P/q.graphql"
has "$(CLAUDE_PROJECT_DIR="$P" run s82 verified 'gh api graphql -F query=@m.graphql')" "git hooks never run"
[ "$(CLAUDE_PROJECT_DIR="$P" run s83 verified 'gh api graphql -F query=@q.graphql')" = "{}" ] || fail "a GraphQL query file was refused"
# With a commit or push in the call, a command naming the hooks folder passes only as a read (git add/status, the commit
# itself, git config, gh pr create, cat, ls, head, tail, grep, no redirect but to /dev/null; diff, log and show can write via --output): a redirect over a hook, a quoted path or a cd into the folder is refused.
for c in 'echo > .githooks/pre-commit; git commit -m x' 'rm \".githooks/pre-commit\"; git commit -m x' 'cd .githooks && rm pre-commit && cd .. && git commit -m x' 'printf x >.githooks/pre-push; git push'; do
  has "$(hcmd h1 "$c")" "in the same call"
done
for c in 'git add .githooks/pre-commit && git commit -m x' 'git status .githooks && git commit -m x' 'cat .githooks/pre-push; git push'; do
  o=$(hcmd h1 "$c"); [ "$o" = "{}" ] || fail "the gate called this a same-call hook change: $c: $o"
done
has "$(hcmd h1 'cat .githooks/pre-push > .githooks/pre-commit; git commit -m x')" "in the same call"   # a read command with a redirect
# A hook emptied or turned into a no-op is weaker, and a push is refused too.
printf '#!/bin/sh\nexit 0\n' > "$H/p/.githooks/pre-commit"; has "$(hrun h1)" "git hooks changed"
printf '#!/bin/sh\nexit 0\n' > "$H/p/.githooks/pre-push"; git -C "$H/p" add .githooks; has "$(hcmd h1 'git push')" "git hooks changed"
git -C "$H/p" rm -q -r --cached .githooks; hooks_on
# A command substitution in a command naming the hooks folder is refused, however the segment starts.
for c in 'git add $(rm -f .githooks/pre-commit) .; git commit -m x' 'git commit -m \"$(rm -f .githooks/pre-commit)\"' 'git add `rm .githooks/pre-push` .; git push'; do
  has "$(hcmd h1 "$c")" "in the same call"
done
[ "$(hcmd h1 'gh pr create --title \"fix .githooks/pre-push\"')" = "{}" ] || fail "a pull request naming the hooks folder was refused"
# A cd in a subshell hides the target: every repo counts.
git -C "$H/p" config --unset core.hooksPath
has "$(printf '{"session_id":"h8","transcript_path":"%s","tool_name":"Bash","tool_input":{"command":"(cd /x && git commit -m x)"}}' "$T/verified.jsonl" | CLAUDE_PROJECT_DIR="$H/b" gate)" "git hooks changed"
hooks_on
# A changed hook is accepted once origin's main branch holds that very content (a checkout brought up to date): not a hand
# edit, not a commit main lacks, not another content main once held. origin/HEAD names the branch when set, else main or master.
for b in main master trunk; do
  M=$(mktemp -d "$TMP/XXXXXX")/r; git init -q -b $b "$M"; git init -q --bare "$M.git"; mkdir "$M/.githooks"; printf '#!/bin/sh\n' > "$M/.githooks/pre-push"; chmod +x "$M/.githooks/pre-push"
  git -C "$M" config core.hooksPath .githooks; git -C "$M" remote add origin "$M.git"; git -C "$M" add .; git -C "$M" commit -qm one; git -C "$M" push -q origin $b --no-verify 2>/dev/null; start "$M" m1$b
  [ $b != trunk ] || git -C "$M" remote set-head origin $b
  mrun() { printf '{"session_id":"m1%s","transcript_path":"%s","tool_name":"Bash","tool_input":{"command":"git commit -m x"}}' $b "$T/verified.jsonl" | CLAUDE_PROJECT_DIR="$M" gate; }
  printf '#!/bin/sh\necho newer\n' > "$M/.githooks/pre-push"; has "$(mrun)" "git hooks changed"
  git -C "$M" commit -qam two --no-verify; has "$(mrun)" "git hooks changed"
  git -C "$M" push -q origin $b --no-verify 2>/dev/null; o=$(mrun); [ "$o" = "{}" ] || fail "a hook already on origin's $b locked the session: $o"
  git -C "$M" show HEAD~1:.githooks/pre-push > "$M/.githooks/pre-push"; has "$(mrun)" "git hooks changed"
done
# Any change to a hook's content is refused, staged or not, until a new session records the hooks afresh.
printf '#!/bin/sh\n# off\nexit 0\n' > "$H/p/.githooks/pre-push"; git -C "$H/p" add .githooks/pre-push; has "$(hrun h1)" "git hooks changed"
printf '#!/bin/sh\necho checked\n' > "$H/p/.githooks/pre-push"; git -C "$H/p" add .githooks/pre-push; has "$(hrun h1)" "git hooks changed"
git -C "$H/p" rm -q --cached .githooks/pre-push; hooks_on
# A hooks path as an option's value is still the hooks folder; the API URL in a message or a grep is no API call.
has "$(hcmd h1 'git diff --output=.githooks/pre-commit && git commit -m x')" "in the same call"
[ "$(CLAUDE_PROJECT_DIR="$P" run s90 verified 'grep -r api.github.com/repos/O/r/contents/ docs')" = "{}" ] || fail "a grep naming the API URL was refused"
has "$(hcmd h1 'git diff --output .githooks/pre-commit && git commit -m x')" "in the same call"   # diff, log and show can write through an option
# git before 2.31 echoes --path-format (a fake git here): hooks_state falls back, and a Windows drive path (C:/hooks, what Git Bash's git prints for one) is absolute too.
W=$(mktemp -d "$TMP/XXXXXX"); git init -q "$W/r"; git -C "$W/r" config core.hooksPath 'C:/hooks'
printf '#!/bin/bash\na=(); for x; do if [ "$x" = --path-format=absolute ]; then echo "$x"; else a+=("$x"); fi; done\nexec %s "${a[@]}"\n' "$(command -v git)" > "$W/git"; chmod +x "$W/git"
[ "$(cd / && PATH="$W:$PATH" && . "$ROOT/hooks/json.sh" && hooks_state "$W/r" | head -n 1)" = "C:/hooks" ] || fail "hooks_state made a drive path relative, or missed git before 2.31"
echo PASS
