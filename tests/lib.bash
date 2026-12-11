# Sourced first by every test but test-orchestrator.sh (npm needs the real HOME): stops at the first failed check and
# names its line, works from the repo root with one temp dir, keeps the developer's environment away from the scripts
# under test, and reads config/config.json values (one line per item, from one config read).
set -eE   # E: a check failing inside a helper function is named too
# The failed command's first line (a heredoc's body is noise), once: a subshell's failure is the caller's to judge.
on_err() { [ "$BASH_SUBSHELL" != 0 ] || echo "FAIL: ${0##*/}:$1: ${2%%$'\n'*}"; }
trap 'on_err "$LINENO" "$BASH_COMMAND"' ERR
ROOT=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd); cd "$ROOT"
# The session's git wrapper (hooks/git-wrapper) leaves PATH: tests commit with --no-verify in throwaway copies; test-git-wrapper.sh puts it back.
IFS=: read -ra ps <<< "$PATH"; PATH=; for d in "${ps[@]}"; do [ "${d##*/}" = git-wrapper ] || PATH+=${PATH:+:}$d; done
TMP=$(mktemp -d); trap 'rm -rf "$TMP"' EXIT
CONFIG_DUMP="$(python3 -I scripts/sync-config.py --dump)"
get() { printf '%s\n' "$CONFIG_DUMP" | awk -F'\t' -v k="$1" '$1 == k { f = 1; sub(/^[^\t]*\t/, ""); print } END { exit !f }'; }
PLANNING=$(get paths.planning)   # the plan folder most tests make plans in
PWF="$ROOT/skills/planning-with-files/scripts"
init_plan() { bash "$PWF/init-session.sh" "$@" >/dev/null 2>&1; }   # init-session.sh, quietly
repo() { cd "$(mktemp -d "$TMP/${1-}XXXXXX")"; git init -q; }   # a new git repo in TMP as the cwd; $1 prefixes its name
# Every setting config/config.json lists, the host's markers, the real log and caches under HOME, and a global git
# config (a signing or hooks setting) would make a result depend on whose machine runs it. A python3 shim (pyenv,
# asdf, mise: it reads HOME) gives way to the interpreter it runs, and git trusts any owner, as a global safe.directory did.
unset $(get settings.hooks) $(get settings.scripts) $(get settings.internal) CLAUDE_CODE_REMOTE CURSOR_PROJECT_DIR CLAUDE_PROJECT_DIR
py=$(python3 -I -c 'import sys; print(sys.executable)'); [ "$py" = "$(command -v python3)" ] || PATH="${py%/*}:$PATH"
export HOME="$TMP/home" XDG_CACHE_HOME="$TMP/cache" GIT_AUTHOR_NAME=t GIT_AUTHOR_EMAIL=t@t GIT_COMMITTER_NAME=t GIT_COMMITTER_EMAIL=t@t
mkdir "$HOME"; printf '[safe]\n\tdirectory = *\n' > "$HOME/.gitconfig"
fail() { echo "FAIL: $*"; exit 1; }
refuses() { if "$@" >/dev/null 2>&1; then fail "accepted: $*"; fi; }   # `! cmd` never trips set -e
has() { case "$1" in *"$2"*) ;; *) fail "want '$2' in: $1" ;; esac; }
lacks() { case "$1" in *"$2"*) fail "unwanted '$2' in: $1" ;; esac; }
json() { python3 -I -c "import json,sys; print(json.load(sys.stdin)$1)"; }   # json '["key"]' < file.json
exits() { local want=$1 st=0; shift; out=$("$@" 2>&1) || st=$?; [ "$st" = "$want" ] || fail "'$*' exited $st, not $want: $out"; }   # stdout and stderr together, in $out
copy_repo() {   # a fresh copy of the repo (no node_modules, plans, SDD workspace or merge in progress) as the cwd
  cd "$(mktemp -d "$TMP/copy.XXXXXX")"
  tar -C "$ROOT" --exclude=node_modules --exclude="$PLANNING" --exclude="$(get paths.sdd | cut -d/ -f1)" -cf - . | tar -xf -
  # A linked worktree's .git is a file naming the real git dir: copy that dir, with this worktree's HEAD and index, or
  # the copy's commits land on the real branch.
  if [ -f .git ]; then
    rm .git; cp -R "$(git -C "$ROOT" rev-parse --path-format=absolute --git-common-dir)" .git
    cp "$(git -C "$ROOT" rev-parse --path-format=absolute --git-dir)/HEAD" "$(git -C "$ROOT" rev-parse --path-format=absolute --git-dir)/index" .git/
  fi
  rm -rf .git/worktrees   # the real repo's linked worktrees are not this copy's
  git merge --quit   # committing a merge runs these tests mid-merge: a test's own commit must not finish that merge
}
defaults() { sed -n 's/^| `\([A-Z_]*\)` |.*default \([^ ;,]*[^ ;,.]\).*/\1 \2/p' "$ROOT/docs/settings.md"; }   # "NAME default", one per setting
default_of() { defaults | awk -v n="$1" '$1 == n { print $2 }'; }   # default_of PWF_REVIEW_DAYS
# Claude Code transcript lines as the gates read them (hooks/json.sh): a Skill tool call, a slash command; and a gate's denial.
skill_line() { printf '{"type":"assistant","message":{"content":[{"type":"tool_use","name":"Skill","input":{"skill":"%s:%s"}}]}}\n' "$(get plugin.name)" "$1"; }
slash_line() { printf '{"type":"user","message":{"content":"<command-name>/%s:%s</command-name>"}}\n' "$(get plugin.name)" "$1"; }
clear_line() { printf '%s\n' '{"type":"user","message":{"role":"user","content":"<command-name>/clear</command-name>\n <command-message>clear</command-message>"}}'; }   # a /clear, as the transcript records it
deny='"permissionDecision":"deny"'
phase_plan() { printf '### Phase 1\n**Status:** %s\n' "$1"; }   # a one-phase plan with that status
plan_in() { local d; d=$(mktemp -d "$TMP/XXXXXX"); phase_plan "$1" > "$d/task_plan.md"; echo "$d"; }   # its folder
finish_plan() { sed 's/\*\*Status:\*\* [a-z_]*/**Status:** complete/' "$1" > "$1.new" && mv "$1.new" "$1" && tick "$1"; }   # every phase complete, its items ticked
tick() { for f; do sed -E 's/^([[:space:]]*([-*+]|[0-9]+[.)])[[:space:]]+)\[ \]/\1[x]/' "$f" > "$f.new" && mv "$f.new" "$f"; done; }   # tick every unchecked list item (bullet or numbered), as finishing a phase does
