#!/usr/bin/env bash
# verify-gate.sh: the first commit, push or pull request in a session that never loaded verification-before-completion
# is denied once, naming the skill; any other command, a second try (test-code-gate.sh tests the parallel batch), or a session that loaded the skill by a Skill call
# or its slash command goes through. A commit or push that skips the git hooks is denied every time, and so are a git config
# that turns the hooks path off and a GitHub file-tool write to a hooked checkout's repo; heredoc bodies and quoted text
# are data, a commit on a later line of a multi-line command counts, only loads after the last typed /clear count, and a
# commit is refused once the hooks the session started with are weaker; a GitHub file-tool or gh api write to a hooked
# checkout's repo (any remote, one folder down) is refused, a gh api read is not asked. Long commands: test-verify-gate-limits.sh.
. "$(dirname "$0")/lib.bash"
. "$ROOT/tests/verify-gate.bash"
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
i=0; for c in 'git com\\mit -m x' 'git -c \"user.name=A; B\" commit -m x' "git -C 'R&D' commit -m x" 'git -C R\\&D push'; do i=$((i+1)); has "$(run "s3q$i" plain "$c")" "$deny"; done   # escapes and quotes read as bash does: a quoted ; & | splits nothing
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
# An apostrophe in a comment or $'…' misreads a later quote; the flag outside it still counts (test-git-wrapper.sh has the shapes it hides).
for c in "# don't skip\\ngit commit -m \\\"fix; tidy\\\" --no-verify" "# don't skip\\ngit commit -m \\\"a & b\\\" -n" \
  "# don't\\ngit -C \\\"my dir\\\" -c core.hooksPath=/dev/null commit -m x" "# don't\\ngit -C \\\"my dir\\\" config --unset core.hooksPath" \
  "# don't\\ngit -C \\\"my dir\\\" config core.hooksPath /dev/null && git commit -m x" "echo \$'it\\\\'s'; git commit -m \\\"a;b\\\" --no-verify" \
  "echo \$'it\\\\'s'; git -C \\\"a b\\\" push --no-verify"; do
  has "$(run s20 verified "$c")" "skips the repo's git hooks"
done
# The quote pairing fails closed: when its awk fails, the command is read as it stands.
fake=$(mktemp -d "$TMP/XXXXXX"); printf '#!/bin/sh\ncase "$*" in *_Q_*) exit 1 ;; esac\nexec %s "$@"\n' "$(command -v awk)" > "$fake/awk"; chmod +x "$fake/awk"
has "$(PATH="$fake:$PATH" run s20 verified 'git commit -m x --no-verify')" "skips the repo's git hooks"
# A redirect hides no flag, wherever it stands; nor does a quoted ; & | before the subcommand, or a continued line.
for c in 'git commit -m x 2>&1 --no-verify' 'git push 2>&1 --no-verify' 'git commit 2>&1 -n -m x' 'git commit -m x &>/dev/null --no-verify' 'git push >|log --no-verify' 'git push <&0 --no-verify' \
  'git push>/dev/null --no-verify' 'git -c core.hooksPath=/dev/null 2>&1 commit -m x' 'git config --unset 2>&1 core.hooksPath' \
  'git -C \"R&D\" commit --no-verify -m x' 'git -C R\\;D push --no-verify' 'git commit \\\n--no-verify -m x' 'git 2>/dev/null push --no-verify' 'git >/dev/null commit -n -m x' \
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
  'git config --unset core.hooksPath; gh api repos/o/r/issues' \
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
# Ordinary commands beside a commit pass: reading, running or staging a hook, a message naming hooks, HOME or a flag, a
# read of the hooks path or turning it on. What a call changes before its commit is hooks/git-wrapper/git's to see (test-git-wrapper.sh).
for c in 'git add .githooks/pre-commit && git commit -m x' 'cat .githooks/pre-push >/dev/null 2>&1; git push' 'shellcheck .githooks/pre-push; git commit -m x' \
  'bash .githooks/run-tests.sh && git commit -m x' 'git diff .githooks/pre-commit > /tmp/p; git commit -m x' 'GIT_CONFIG_NOSYSTEM=1 git commit -m x' 'cd .github && git push' \
  'git commit -a;npm test' 'git commit --amend -a&&npm test' 'grep -r \"x/git-commit\" docs; git commit -m x' 'git commit -m x 2>&1 | tail -n 5' 'git commit -m x # never \"--no-verify\"' '# see \"git-commit\"\ngit commit -m x' 'n=\"git-commit\"; git commit -m x' "n='see \\\"/x/git-commit'; git commit -m x" 'n=\"see /x/git-commit\"; git commit -m x' "sed -n '/git-commit/p' README.md" "awk '/git-push/' f" 'grep -E \"foo|/git-commit\" f' 'git commit -m \"fix; see /x/git-commit\"' 'git commit -m \"fix\n\nsee /x/git-commit\"' "# don't use --no-verify\\ngit commit -m 'x'" '\"$(git --exec-path)\"/\"git-commit-graph\" write; git commit -m x' "git commit -m 'run x/\\\"git-commit\\\"'" 'env \"MYHOME=x\" git commit -m x' 'export MYHOME\"=/x\"; git commit -m x' 'export \"MYHOME\"=/x; git commit -m x' "git commit -m 'refuse \\\"HOME\\\" and \\\"/x/git-commit\\\"'" "git commit -m \\\"\$(cat <<'EOF'\\nHOME=/x and /x/git-commit\\nEOF\\n)\\\"" 'cd \"$HOME/p\" && git commit -m x' '\"x\"MYHOME=/x; git commit -m x' 'echo ${x:- #}; env \"MYHOME=/x\" git commit -m x' 'echo ${x:- #}; \"/x/git-commit-graph\" write; git commit -m x' 'git commit -m \"HOME\"' 'git commit -m \"HOME: fix\"' 'git commit -m \"-json output\"' 'git commit -m \"Title\" -m \"- add new login\"' 'git commit -m \"rm .githooks/x; skip --no-verify and -n\"' \
  'git commit -m \"docs: hooks\n\n.githooks/pre-push now checks; rm it to skip\"' 'git commit -m \"git config --unset core.hooksPath\"' 'gh pr create --title \"fix .githooks/pre-push\"' \
  'git config --get core.hooksPath >/dev/null && git commit -m x' 'git config get core.hooksPath && git commit -m x' 'git config core.hooksPath 2>/dev/null && git commit -m x' \
  'git config --get-regexp core.hooksPath && git commit -m x' 'git config --list --show-origin && git commit -m x' 'git -C \"$PWD\" config core.hooksPath .githooks && git commit -m x'; do
  o=$(hcmd h1 "$c"); [ "$o" = "{}" ] || fail "the gate refused an ordinary command: $c: $o"
done
# git's own options that take a separate value (--work-tree <path>) end before the subcommand, however odd the value.
u=$'\xe3\x80\x80'   # U+3000, a Unicode space git takes as a value
for c in 'git --namespace x push --no-verify' "git --namespace $u push --no-verify" 'git --attr-source x commit -n -m x' 'git --config-env a.b=C push --no-verify' \
  'git --work-tree . config --unset core.hooksPath' "git --work-tree $u config --unset core.hooksPath" 'git --git-dir .git config --unset core.hooksPath'; do
  has "$(run s102 verified "$c")" "skips the repo's git hooks"
done
# The hooks path given through --config-env.
for c in 'V=/dev/null git --config-env core.hooksPath=V commit -m x' 'git --config-env=core.hooksPath=V push'; do
  has "$(run s103 verified "$c")" "skips the repo's git hooks"
done
[ "$(run s112 plain 'git log | grep commit')" = "{}" ] || fail "a git log piped to grep commit was asked about as a commit"
# --shallow-file takes a separate value (git 2.43).
for c in 'git --shallow-file x push --no-verify' 'git --shallow-file x commit -n -m x'; do
  has "$(run s114 verified "$c")" "skips the repo's git hooks"
done
# A unique prefix of --no-verify is --no-verify to git (--no-ver is ambiguous); an include path on the call can drop the hooks path.
for c in 'git commit --no-verif -m x' 'git push --no-veri' 'git -c include.path=/tmp/inc commit -m x' 'git -c includeIf.onbranch:main.path=/tmp/inc push'; do
  has "$(run s115 verified "$c")" "skips the repo's git hooks"
done
for c in 'git push --verbose' 'git commit -m x --no-edit'; do
  for k in "run s115 verified" "hcmd h1"; do o=$($k "$c"); [ "$o" = "{}" ] || fail "refused: $k: $c: $o"; done
done
# A dashed git-commit or git-push runs past hooks/git-wrapper/git; HOME or XDG_* on the call moves git's global config or the session's records.
for c in '\"$(git --exec-path)\"/git-commit --no-verify -m x' '/usr/lib/git-core/git-push --no-verify' 'HOME=/tmp/h git commit -m x' 'XDG_CONFIG_HOME=x git push' \
  '\"$(git --exec-path)/git-commit\" --no-verify -m x' "'/usr/lib/git-core/git-push' --no-verify" 'XDG_CACHE_HOME=x git push' \
  '\"$(git --exec-path)\"/\"git-commit\" --no-verify -m x' 'echo ${x:- #}; env \"HOME=/tmp/h\" git commit -m x' 'echo ${x:- #} \"a\nb\"; env \"HOME=/tmp/h\" git commit -m x' 'env H\"OME\"=/tmp/h git commit -m x' 'unset HOME; git commit -m x' 'git commit -m \"set HOME=/x\"' 'echo ${x:- #}; env \"XDG_CONFIG_HOME=/x\" git commit -m x' 'echo ${x:- #}; \"/x/git-commit.exe\" -m x' '\"/x/git-commit.exe\" --no-verify -m x' '\"/x/git-push\" origin main' 'echo ${x:- #}; \"/x/git-push\" origin main' 'git add -A && /usr/lib/git-core/git-commit -m x' '\"$(cd /tmp; git --exec-path)/git-commit\" --no-verify -m x' 'git add -A && \"/usr/lib/git-core/git-commit\" -m x' 'echo $(true)# ; export \"XDG_CACHE_HOME\"=/x; git push' '[[ a =~ (a| #) ]]; export XDG_CACHE_HOME\"=/x\"; git push' '# note \\\nenv \"HOME=/tmp/h\" git commit -m x' 'echo $(true)# ; \"/usr/lib/git-core/git-commit\" -m x' 'echo ${x:- #}; \"$(git --exec-path)\"/\"git-push\" origin main' "# don't\\nenv \\\"HOME=/tmp/h\\\" git commit -m 'msg'" "# don't\\ngit commit --no-verify -m 'x'" "git status; # it's\\ngit push --no-verify # it's" 'git commit -m \"fix #1\" --no-verify' 'git commit -m fix#1 --no-verify' 'git commit -m \\\\#1 --no-verify' "env \$'HOME=/tmp/h' git commit -m x" 'env \"HOME=/tmp/h\" git commit -m x' 'export XDG_CACHE_HOME\"=/tmp/h\"; git commit -m x' 'export \"XDG_CACHE_HOME\"=/tmp/h; git commit -m x' "export 'XDG_CACHE_HOME=/tmp/h'; git commit -m x" 'git commit.exe --no-verify -m x' 'git push.exe --no-verify' 'git commit.exe -nm x'; do   # git for Windows drops a command's .exe
  has "$(run s117 verified "$c")" "skips the repo's git hooks"
done
for c in 'git commit -m \"fix git-commit docs\"' 'man git-push' 'cd $HOME && git commit -m x' 'echo \"${HOME}\"; git commit -m x'; do
  for k in "run s117 verified" "hcmd h1"; do o=$($k "$c"); [ "$o" = "{}" ] || fail "refused: $k: $c: $o"; done
done
# An empty hooks path (git cannot resolve it, and runs no hook) reads as changed hooks.
git -C "$H/p" config core.hooksPath ''; has "$(hcmd h1 'git commit -m x')" "git hooks changed"; hooks_on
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
git -C "$H/p" config --unset core.hooksPath; start "$H/p" h5; hooks_on   # so does a commit behind a quoted &
[ "$(hcmd h5 'git -C \"R&D\" commit -m x')" = "{}" ] || fail "a commit from a folder named with an & was refused"
git -C "$H/p" config --unset core.hooksPath; has "$(hrun h5)" "git hooks changed"; hooks_on
# Every gh api call in a command counts, not only the first.
has "$(CLAUDE_PROJECT_DIR="$P" run s70 verified 'gh api repos/O/r/contents/a.txt; gh api -X PUT repos/O/r/contents/a.txt -f message=x')" "git hooks never run"
git -C "$H/p" config --unset core.hooksPath; start "$H/p" h6; hooks_on; git -C "$H/p" config --unset core.hooksPath
[ "$(hcmd h6 'git config core.hooksPath .githooks && git commit -m x')" = "{}" ] || fail "turning the hooks on and committing in one call was refused"
hooks_on
has "$(HOME="$H/p" hcmd h1 "export HOME=$H/x; git config core.hooksPath ~/.githooks && git commit -m x")" "skips the repo's git hooks"   # HOME on the call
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
printf 'mutation { createCommitOnBranch(input: {}) { commit { oid } } }\n' > "$P/m.graphql"; printf 'query { viewer { login } }\n' > "$P/q.graphql"
has "$(CLAUDE_PROJECT_DIR="$P" run s82 verified 'gh api graphql -F query=@m.graphql')" "git hooks never run"
[ "$(CLAUDE_PROJECT_DIR="$P" run s83 verified 'gh api graphql -F query=@q.graphql')" = "{}" ] || fail "a GraphQL query file was refused"
# A hook emptied or turned into a no-op is weaker, and a push is refused too.
printf '#!/bin/sh\nexit 0\n' > "$H/p/.githooks/pre-commit"; has "$(hrun h1)" "git hooks changed"
printf '#!/bin/sh\nexit 0\n' > "$H/p/.githooks/pre-push"; git -C "$H/p" add .githooks; has "$(hcmd h1 'git push')" "git hooks changed"
git -C "$H/p" rm -q -r --cached .githooks; hooks_on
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
# The API URL in a message or a grep is no API call.
[ "$(CLAUDE_PROJECT_DIR="$P" run s90 verified 'grep -r api.github.com/repos/O/r/contents/ docs')" = "{}" ] || fail "a grep naming the API URL was refused"
# git before 2.31 echoes --path-format (a fake git here): hooks_state falls back, and a Windows drive path (C:/hooks, what Git Bash's git prints for one) is absolute too.
W=$(mktemp -d "$TMP/XXXXXX"); git init -q "$W/r"; git -C "$W/r" config core.hooksPath 'C:/hooks'
printf '#!/bin/bash\na=(); for x; do if [ "$x" = --path-format=absolute ]; then echo "$x"; else a+=("$x"); fi; done\nexec %s "${a[@]}"\n' "$(command -v git)" > "$W/git"; chmod +x "$W/git"
[ "$(cd / && PATH="$W:$PATH" && . "$ROOT/hooks/json.sh" && hooks_state "$W/r" | head -n 1)" = "C:/hooks" ] || fail "hooks_state made a drive path relative, or missed git before 2.31"
echo PASS
