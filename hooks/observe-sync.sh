#!/usr/bin/env bash
# Keep the task-observer log in a git repo so it outlives a cloud container (tests/test-observe-sync.sh).
# The plugin's own SessionStart and Stop hooks run it, so it syncs whatever folder a session starts in.
#   observe-sync.sh start   clone PWF_OBSERVE_REMOTE into PWF_OBSERVE_CLONE (unset: the log root), or pull it if already there
#   observe-sync.sh stop    commit new observations and push them
# Unset PWF_OBSERVE_REMOTE: does nothing. Always exits 0: a hook must never stop a session.
remote="${PWF_OBSERVE_REMOTE:-}"
root="${PWF_OBSERVE_ROOT:-$HOME/.projects}"
clone="${PWF_OBSERVE_CLONE:-$root}"
[ -n "$remote" ] || exit 0
# stdout: a SessionStart hook that exits 0 shows the agent its stdout, never its stderr.
warn() { echo "observe-sync: $*"; exit 0; }
# The remote's default branch, not the checked-out one: a cloud session puts each repo on its own branch. An empty remote has none yet: the current one.
branch() { b=$(git -C "$clone" ls-remote --symref origin HEAD 2>/dev/null | awk '$1 == "ref:" && $3 == "HEAD" { sub("refs/heads/", "", $2); print $2 }'); echo "${b:-$(git -C "$clone" branch --show-current)}"; }
case "$1" in
  start)
    if [ -d "$clone/.git" ]; then
      err=$(git -C "$clone" pull -q --rebase origin "$(branch)" 2>&1) || warn "could not pull $remote ($(echo "$err" | tail -1)); working from the local copy"
    elif [ -e "$clone" ] && [ -n "$(ls -A "$clone" 2>/dev/null)" ]; then
      warn "$clone exists and is not a clone of $remote; leaving it alone"
    else
      # git's last error line says why, e.g. a cloud session refusing a repo not attached to it.
      err=$(git clone -q "$remote" "$clone" 2>&1) || warn "could not clone $remote ($(echo "$err" | tail -1)); observations stay local this session"
    fi
    # Older versions kept the stop hook's per-session state here and pushed it; the next stop pushes its removal.
    rm -f "$root/skill-observations/.stop-asked" ;;
  stop)
    # Only a root inside the clone: git run from a root in any other repo would commit and push that repo.
    top=$(git -C "$clone" rev-parse --show-toplevel 2>/dev/null)
    [ -d "$clone/.git" ] && [ -n "$top" ] && [ "$(git -C "$root" rev-parse --show-toplevel 2>/dev/null)" = "$top" ] || exit 0
    # "-- ." keeps the commit to the log root when it is a folder inside the clone; a PWF_PLANS_ROOT inside the same clone rides along.
    spec=(.)
    [ -n "${PWF_PLANS_ROOT:-}" ] && [ "$(git -C "$PWF_PLANS_ROOT" rev-parse --show-toplevel 2>/dev/null)" = "$top" ] && spec+=("$PWF_PLANS_ROOT")
    # Unpushed commits count too, so a failed push is retried; a checkpoint line alone is not worth a push.
    [ -n "$(git -C "$root" status --porcelain -- "${spec[@]}" ':!skill-observations/checkpoints.log')$(git -C "$root" log --branches --not --remotes --oneline)" ] || exit 0
    [ -z "$(git -C "$root" status --porcelain -- "${spec[@]}")" ] \
      || { git -C "$root" add -A -- "${spec[@]}" && git -C "$root" commit -q -m "observations $(date -u +%F)" -- "${spec[@]}"; } || warn "could not commit in $root"
    b=$(branch)
    git -C "$root" push -q -u origin "HEAD:$b" >/dev/null 2>&1 && exit 0
    git -C "$root" pull -q --rebase origin "$b" >/dev/null 2>&1 && git -C "$root" push -q -u origin "HEAD:$b" >/dev/null 2>&1 \
      || warn "could not push to $remote; the commit stays in $root" ;;
esac
exit 0
