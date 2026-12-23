#!/usr/bin/env bash
# git-wrapper: hooks/git-wrapper/git, put first on PATH by superpowers-session-start.sh, refuses a commit or push that
# would skip the repo's git hooks (a skip flag, an alias to one, a hooks folder other than the repo's own, a hook weaker
# than the session's record), read after bash has parsed the command; every other call, and a commit or push that runs
# the hooks, reaches git unchanged.
. "$(dirname "$0")/lib.bash"
W=$ROOT/hooks/git-wrapper
start() { (cd "$1" && printf '{"session_id":"%s","source":"startup"}' "$2" | bash "$ROOT/hooks/superpowers-session-start.sh" claude >/dev/null); }
# A sandbox in $1: a bare remote and a repo r whose pre-commit and pre-push print HOOK-RAN and exit 1, a staged file,
# an include file setting core.hooksPath to /dev/null; $2 starts a session there (its hooks record). Prints r's path.
mk() {
  ( mkdir -p "$1" && cd "$1" && git init -q -b main --bare remote.git && git init -q -b main r && cd r &&
    mkdir .githooks && printf '#!/bin/sh\necho HOOK-RAN\nexit 1\n' > .githooks/pre-commit && cp .githooks/pre-commit .githooks/pre-push &&
    chmod +x .githooks/* && git add .githooks && git commit -qm init && git config core.hooksPath .githooks &&
    git remote add origin ../remote.git && git config push.default current && echo y > f && git add f &&
    printf '[core]\n\thooksPath = /dev/null\n' > ../inc ) || fail "sandbox setup in $1"
  [ -z "${2-}" ] || start "$1/r" "$2"; printf '%s' "$1/r"
}
# refused <shape> [session]: exit 1, the refusal on stderr, no commit and no push.
refused() {
  local r st=0 out; r=$(mk "$(mktemp -d "$TMP/XXXXXX")" "${2-}")
  out=$(cd "$r" && PWF_SESSION_ID="${2-}" PATH="$W:$PATH" bash -c "$1" 2>&1) || st=$?
  [ "$st" = 1 ] || fail "exit $st, not 1: $1: $out"
  has "$out" "would skip the repo's git hooks"; lacks "$out" HOOK-RAN
  [ "$(git -C "$r" rev-list --count HEAD)" = 1 ] || fail "committed: $1"
  git -C "$r/../remote.git" rev-parse -q --verify refs/heads/main >/dev/null && fail "pushed: $1" || :
}
# ran <shape> [folder name]: the real hook ran (it prints HOOK-RAN), nothing refused.
ran() {
  local r out; r=$(mk "$(mktemp -d "$TMP/XXXXXX")/${2:-x}")
  out=$(cd "$r" && PATH="$W:$PATH" bash -c "$1" 2>&1) || :
  has "$out" HOOK-RAN; lacks "$out" "would skip"
}
# passes <shape>: no hook to run, so the commit goes through.
passes() {
  local r st=0 out; r=$(mk "$(mktemp -d "$TMP/XXXXXX")")
  out=$(cd "$r" && PATH="$W:$PATH" bash -c "$1" 2>&1) || st=$?
  [ "$st" = 0 ] || fail "exit $st: $1: $out"; [ "$(git -C "$r" rev-list --count HEAD)" = 2 ] || fail "no commit: $1"
}
nohooks='git config --unset core.hooksPath; git rm -rq --cached .githooks; rm -rf .githooks;'

# Skip flags, also through an alias (a shell alias's git calls find git's own folder first on PATH, so any is refused), braces, another shell, eval, a heredoc, a comment, $'…' quoting, a short bundle.
for c in 'git commit --no-verif -m x' 'git push --no-veri' 'git commit -anm x' 'git -c alias.ci="commit --no-verify" ci -m x' \
  'git config alias.ci "commit --no-verify"; git ci -m x' 'git config alias.c2 "commit --no-verify"; git config alias.ci c2; git ci -m x' \
  "git -c alias.ci='!git commit --no-verify -m x' ci" "git config alias.ci '!git commit --no-verify -m x'; git ci" 'git commit -m x {--no-verify,}' "bash -c 'git commit --no-verify -m x'" 'eval "git commit --no-verify -m x"' \
  $'sh <<EOF\ngit commit --no-verify -m x\nEOF' $'# see <<EOF\ngit commit --no-verify -m x' $'git commit -m x $\'\\x2d-no-verify\'' \
  'git commit.exe --no-verify -m x' 'git commit.exe -nm x'; do   # git for Windows drops a command's .exe
  refused "$c"
done
# An alias git splits otherwise than a plain read (quotes, an escape, a CR), one more than 10 deep, a typo help.autocorrect
# runs as a command, a push option that takes no value.
for c in "git config alias.ci 'commit \"--no-verify\"'; git ci -m x" "git config alias.ci 'commit --no-ver\"\"ify'; git ci -m x" \
  "git config alias.ci '\"commit\" --no-verify'; git ci -m x" "git config alias.ci 'commit --no-ver\\ify'; git ci -m x" \
  "git config alias.ci \"\$(printf 'commit\\r--no-verify')\"; git ci -m x" \
  'git config alias.a0 "commit --no-verify"; for i in $(seq 1 11); do git config alias.a$i a$((i-1)); done; git a11 -m x' \
  'git -c help.autocorrect=immediate comit --no-verify -m x' 'git config help.autocorrect immediate; git psh --no-verify' 'git push --m --no-verify' \
  'git config alias.CI.x "commit --no-verify"; git ci.x -m x' "git -c alias.CI.x='commit --no-verify' ci.x -m x"; do
  refused "$c"
done
# A hooks folder other than the repo's own: git's config variables, GIT_COMMON_DIR, an include path, braces, a git dir as
# the folder, a commit run outside its work tree (commit finds a relative hooks folder from the work tree), a copied git
# dir pushed from a folder git is kept from finding the repo of (a ceiling) or from inside .git (also a linked worktree's).
cg='cp -r .git ../g && git --git-dir=../g config --unset core.hooksPath && git --git-dir=../g remote set-url origin "$(cd .. && pwd)/remote.git"'
for c in 'GIT_CONFIG_COUNT=1 GIT_CONFIG_KEY_0=core.hooksPath GIT_CONFIG_VALUE_0=/dev/null git commit -m x' \
  "GIT_CONFIG_PARAMETERS=\"'core.hookspath'='/dev/null'\" git commit -m x" \
  'cp -r .git ../g && git --git-dir=../g config --unset core.hooksPath && GIT_COMMON_DIR=../g git push' \
  'git -c include.path="$(cd .. && pwd)/inc" commit -m x' 'git -c includeIf.onbranch:main.path="$(cd .. && pwd)/inc" push' \
  'git remote set-url origin "$(cd .. && pwd)/remote.git"; env -u X -C .git git push' 'git {-c,core.hooksPath=/dev/null} commit -m x' \
  'git --work-tree=.. commit -m x' 'git worktree add -q ../wt && cd ../wt && echo z > z && git add z && git -c core.hooksPath=/dev/null commit -m x' \
  'cp -r .git ../g && git --git-dir=../g config --unset core.hooksPath && GIT_DIR=../g git commit -m x' \
  'cp -r .git ../g && git --git-dir=../g config --unset core.hooksPath && git --git-dir=../g push' \
  "git config core.hooksPath ''; git commit -m x" 'git -c core.hooksPath= push' \
  'git init -q ../o && cd ../o && GIT_DIR="$OLDPWD/.git" git commit -m x' 'git init -q ../o && cd ../o && git --git-dir="$OLDPWD/.git" push' \
  'git worktree add -q ../wt && cd .git/worktrees/wt && git push' 'mkdir sub && git --work-tree=sub commit -m x' \
  'mkdir sub && GIT_WORK_TREE=sub git commit -m x' "$cg"' && mkdir sub && cd sub && GIT_CEILING_DIRECTORIES="$(cd .. && pwd)" GIT_DIR=../../g git push' \
  "$cg"' && cd .git && GIT_DIR=../../g git push' "$cg"' && git worktree add -q ../wt && cd .git/worktrees/wt && GIT_DIR=../../../../g git push'; do
  refused "$c"
done
# Weaker than the session's record, at the next call too, also with the git dir moved out of the work tree.
refused 'rm .githooks/pre-commit; git commit -m x' w1
refused 'git config core.hooksPath /dev/null; git commit -m x' w2
refused 'echo "exit 0" > .githooks/pre-push; git push' w3
refused 'git init -q --separate-git-dir ../g2 . && rm .githooks/pre-commit && git commit -m x' w4
refused 'git worktree add -q ../wt && cd ../wt && rm .githooks/pre-commit && echo z > z && git add z && git commit -m x' w5
refused 'git worktree add -q ../wt && cd ../wt && printf "#!/bin/sh\nexit 0\n" > .githooks/pre-commit && echo z > z && git add z && git commit -m x' w6

# Shapes the text gate leaves to this wrapper: quotes, redirects and misread comments bash resolves, a quoted ; in a value, a run from inside the git dir.
for c in $'git \'commit\' "--no-verify" -m x' $'# it\'s\ngit $\'commit\' --no-ver\\ify -m x' 'git commit -m x 2>&1 --no-verify' 'git {fd}>&2 commit -n -m x' $'git -c a.b=x\ry push --no-verify' \
  'git -c "a.b=c;d" push --no-verify' 'git commit -"a"n -m x' 'git remote set-url origin "$(cd .. && pwd)/remote.git"; cd .git && git push' '(GIT_WORK_TREE=/tmp git commit -m x)'; do refused "$c"; done
i=0; for c in 'git config --remove-section core; git commit -m x' 'git "config" core.hooks\Path /tmp/evil; git commit -m x' 'git config include.path "$(cd .. && pwd)/inc"; git commit -m x' \
  'git config core.worktree /tmp; git commit -m x' 'chmod -x .githooks/pre-push && git push' 'git config core.hooksPath ".githooks "; git commit -m x' 'git add $(rm -f .githooks/pre-commit) .; git commit -m x' \
  'mv .githooks/pre-push ../x && git push' 'rm -r .githooks && git commit -m x'; do i=$((i+1)); refused "$c" "g$i"; done

# The hooks run: plain calls, a value that looks like a flag, a later --verify, -C, shapes that move nothing (G11), a
# linked worktree, a path with a space, a core.bare push, a recorded session.
for c in 'git commit -m x' 'git commit -m "- add n"' 'git push' 'git -C "$PWD" commit -m x' 'git commit -m --no-verify' \
  'git commit -nm x --verify' 'git commit --message "- add n"' 'echo z > ./-n; git add ./-n; git commit -m x -- -n' 'ln -s .githooks hl; git -c core.hooksPath=hl commit -m x' 'git init -q --separate-git-dir ../g; GIT_DIR=../g git push' 'find .git -maxdepth 0 -execdir git push \;' \
  'git worktree add -q ../wt && cd ../wt && echo z > z && git add z && git commit -m x' 'git config core.bare true; git push'; do
  ran "$c"
done
for c in 'git commit -m x' 'git push' 'git -C "$PWD" commit -m x'; do ran "$c" 'a b'; done
r=$(mk "$(mktemp -d "$TMP/XXXXXX")" s1); out=$(cd "$r" && PWF_SESSION_ID=s1 PATH="$W:$PATH" git commit -m x 2>&1) || :; has "$out" HOOK-RAN
r=$(mk "$(mktemp -d "$TMP/XXXXXX")" s6); out=$(cd "$r" && git worktree add -q ../wt && cd ../wt && echo z > z && git add z && PWF_SESSION_ID=s6 PATH="$W:$PATH" git commit -m x 2>&1) || :; has "$out" HOOK-RAN
# A worktree on a branch whose committed hook differs owes the main work tree's recorded hooks, each as recorded or as the branch has it.
r=$(mk "$(mktemp -d "$TMP/XXXXXX")" s7); out=$(cd "$r" && git worktree add -q -b b7 ../wt && cd ../wt && printf '#!/bin/sh\necho HOOK-RAN b7\nexit 1\n' > .githooks/pre-commit && git -c core.hooksPath=/dev/null commit -qam b7 && echo z > z && git add z && PWF_SESSION_ID=s7 PATH="$W:$PATH" git commit -m x 2>&1) || :
has "$out" HOOK-RAN; lacks "$out" "would skip"
# A changed hook that origin's main branch already holds with that content (json.sh hook_on_main) is not weaker; committed here only, it is.
r=$(mk "$(mktemp -d "$TMP/XXXXXX")" s10); printf '#!/bin/sh\necho HOOK-RAN newer\nexit 1\n' > "$r/.githooks/pre-commit"; git -C "$r" -c core.hooksPath=/dev/null commit -qam newer; echo z > "$r/z"; git -C "$r" add z
out=$(cd "$r" && PWF_SESSION_ID=s10 PATH="$W:$PATH" git commit -m x 2>&1) && fail "a commit ran past a hook main does not hold"; has "$out" "pre-commit changed or gone"
git -C "$r" -c core.hooksPath=/dev/null push -q origin main 2>/dev/null; out=$(cd "$r" && PWF_SESSION_ID=s10 PATH="$W:$PATH" git commit -m x 2>&1) || :; has "$out" "HOOK-RAN newer"; lacks "$out" "would skip"
# Only this session's record counts: another session's, or a hook removed before a later session started, is not owed;
# an older record's name-only line still holds; hooks turned on after the record are not missing from it. A bare repo's own folder.
r=$(mk "$(mktemp -d "$TMP/XXXXXX")" s8); rm "$r/.githooks/pre-commit"
out=$(cd "$r" && PWF_SESSION_ID=s9 PATH="$W:$PATH" git commit -m x 2>&1) || fail "refused against another session's record: $out"
r=$(mk "$(mktemp -d "$TMP/XXXXXX")" s3); rm "$r/.githooks/pre-commit"; start "$r" s4
out=$(cd "$r" && PWF_SESSION_ID=s4 PATH="$W:$PATH" git commit -m x 2>&1) || fail "refused against an older session's record: $out"
r=$(mk "$(mktemp -d "$TMP/XXXXXX")"); mkdir -p "$XDG_CACHE_HOME/pwf-hooks/old"; printf '%s\n%s\n%s\n' "$r" "$r/.githooks" pre-commit > "$XDG_CACHE_HOME/pwf-hooks/old/1"
out=$(cd "$r" && PWF_SESSION_ID=old PATH="$W:$PATH" git commit -m x 2>&1) || :; has "$out" HOOK-RAN
r=$(mk "$(mktemp -d "$TMP/XXXXXX")"); git -C "$r" config --unset core.hooksPath; start "$r" s5; git -C "$r" config core.hooksPath .githooks
out=$(cd "$r" && PWF_SESSION_ID=s5 PATH="$W:$PATH" git commit -m x 2>&1) || :; has "$out" HOOK-RAN
r=$(mk "$(mktemp -d "$TMP/XXXXXX")"); out=$(cd "$r" && git clone -q --bare . inner.git && cd inner.git && PATH="$W:$PATH" git push -q ../../remote.git main 2>&1) || fail "a bare repo's push was refused: $out"
# git before 2.31 (no --path-format; a fake that echoes it, as old git does): no check, so no false refusal.
F=$(mktemp -d "$TMP/XXXXXX"); printf '#!/bin/bash\na=(); for x; do if [ "$x" = --path-format=absolute ]; then echo "$x"; else a+=("$x"); fi; done\nexec %s "${a[@]}"\n' "$(command -v git)" > "$F/git"; chmod +x "$F/git"
r=$(mk "$(mktemp -d "$TMP/XXXXXX")"); out=$(cd "$r" && PATH="$W:$F:$PATH" git commit -m x 2>&1) || :; has "$out" HOOK-RAN
# help.autocorrect never, or a command git has (an external git-<name> on PATH, a builtin off the wrapper's list): no refusal.
r=$(mk "$(mktemp -d "$TMP/XXXXXX")"); F2=$(mktemp -d "$TMP/XXXXXX"); printf '#!/bin/sh\necho HELLO\n' > "$F2/git-hello"; chmod +x "$F2/git-hello"
out=$(cd "$r" && PATH="$W:$PATH" git -c help.autocorrect=never comit --no-verify -m x 2>&1) || :; lacks "$out" "would skip"; [ "$(git -C "$r" rev-list --count HEAD)" = 1 ] || fail "comit committed"
out=$(cd "$r" && PATH="$W:$F2:$PATH" git -c help.autocorrect=immediate hello 2>&1) || fail "git hello: $out"; has "$out" HELLO
out=$(cd "$r" && PATH="$W:$PATH" git -c help.autocorrect=immediate count-objects 2>&1) || fail "git count-objects: $out"; has "$out" objects
out=$(cd "$r" && PATH="$W:$PATH" bash -c "git config alias.lg \"log --format='%s'\"; git lg -1" 2>&1) || fail "a quoted log alias: $out"; has "$out" init
# No hook to skip: a repo with none passes whatever skips them.
passes "$nohooks git -c core.hooksPath=/dev/null commit -m x"
passes "$nohooks git commit --no-verify -m x"

# Every other call reaches git unchanged: arguments, output and exit status.
r=$(mk "$(mktemp -d "$TMP/XXXXXX")"); cd "$r"
[ "$(PATH="$W:$PATH" git log -1 --format='%s and %an')" = "$(git log -1 --format='%s and %an')" ] || fail "a log call changed"
st=0; PATH="$W:$PATH" git rev-parse --verify -q nothing-here || st=$?; [ "$st" = 1 ] || fail "rev-parse exited $st through the wrapper"
# Two wrapper copies on PATH (two plugin versions, a copy under another name) reach git, in either order, within 5 seconds.
c2=$(mktemp -d "$TMP/XXXXXX"); cp -R "$W" "$c2/git-wrapper"; cp -R "$W" "$c2/w2"
for p in "$c2/git-wrapper:$W" "$W:$c2/git-wrapper" "$c2/w2:$W" "$W:$c2/w2"; do
  (PATH="$p:$PATH" exec git --version > "$c2/out" 2>&1) & pid=$!
  for i in $(seq 50); do kill -0 "$pid" 2>/dev/null || break; sleep 0.1; done
  ! kill "$pid" 2>/dev/null || fail "git --version hung with $p first on PATH"; wait "$pid" || :; has "$(cat "$c2/out")" "git version"
done
# Cheap: 200 calls cost under a second more, in one of three tries (a busy machine slows one; EPOCHREALTIME needs
# bash 5; an older bash, and Windows, where each process starts slowly, skip the timing).
s=${EPOCHREALTIME-}; case "$(uname -s)" in MINGW*|MSYS*|CYGWIN*) s= ;; esac
if [ -n "$s" ]; then
  for t in 1 2 3; do s=${EPOCHREALTIME/./}
    for i in $(seq 200); do git rev-parse HEAD >/dev/null; done; m=${EPOCHREALTIME/./}
    for i in $(seq 200); do PATH="$W:$PATH" git rev-parse HEAD >/dev/null; done; e=${EPOCHREALTIME/./}
    ms=$(( (e - m - (m - s)) / 1000 )); [ "$ms" -ge 1000 ] || break
  done
  [ "$ms" -lt 1000 ] || fail "200 git calls took ${ms}ms more through the wrapper, three times"
fi
cd "$ROOT"

# The session start puts the wrapper first on the Bash tool's PATH (Claude Code's CLAUDE_ENV_FILE); tests run without it.
r=$(mk "$(mktemp -d "$TMP/XXXXXX")"); (export CLAUDE_ENV_FILE="$TMP/env"; start "$r" s2)
[ "$(. "$TMP/env"; type -P git)" = "$W/git" ] || fail "the session start did not put the wrapper first: $(cat "$TMP/env" 2>/dev/null)"
[ "$(. "$TMP/env"; printf %s "${PWF_SESSION_ID-}")" = s2 ] || fail "the session start did not export the session id: $(cat "$TMP/env" 2>/dev/null)"
[ "$(PATH="$W:$PATH" bash -c ". '$ROOT/tests/lib.bash'; type -P git")" != "$W/git" ] || fail "lib.bash left the wrapper on PATH"
echo PASS
