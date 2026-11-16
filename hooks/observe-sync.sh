#!/usr/bin/env bash
# Keep the task-observer log in a git repo so it outlives a cloud container (tests/test-observe-sync.sh).
# The plugin's own SessionStart and Stop hooks run it, so it syncs whatever folder a session starts in.
#   observe-sync.sh start   clone PWF_OBSERVE_REMOTE into PWF_OBSERVE_CLONE (unset: the log root), or pull it if already there;
#                           a folder holding only log and plan files (left by a failed clone) is moved aside first
#   observe-sync.sh stop    commit new observations and push them
# Unset PWF_OBSERVE_REMOTE: does nothing. Always exits 0: a hook must never stop a session.
remote="${PWF_OBSERVE_REMOTE:-}"
. "$(dirname "$0")/../skills/task-observer/scripts/observe-env.sh"
[ -n "$remote" ] || exit 0
observe_root || exit 0   # a relative root must not clone into the cwd
clone="${PWF_OBSERVE_CLONE:-$root}"
# stdout at start: a SessionStart hook that exits 0 shows the agent its stdout, never its stderr. At stop stdout must stay empty or JSON (Cursor).
[ "${1:-}" = stop ] && out=2 || out=1
warn() { echo "observe-sync: $*" >&"$out"; exit 0; }
case $clone in (/*|[A-Za-z]:[/\\]*) ;; (*) warn "PWF_OBSERVE_CLONE must be an absolute path, got '$clone'" ;; esac
# A clone of another origin is never pulled from, committed to or pushed. Compared as stored: `remote get-url` applies url.<base>.insteadOf rewrites, which the raw setting never matches.
# One trailing / and .git are spelling (a cloud attaches github.com/o/r for the setting's github.com/o/r.git), not another repo.
same_origin() { local o r=${remote%/}; o=$(git -C "$clone" config --get remote.origin.url 2>/dev/null); o=${o%/}; [ "${o%.git}" = "${r%.git}" ] || warn "$clone syncs with another origin than PWF_OBSERVE_REMOTE ($remote); leaving it alone"; }
# The remote's default branch, not the checked-out one: a cloud session puts each repo on its own branch. An empty remote has none yet: the current one.
branch() { b=$(git -C "$clone" ls-remote --symref origin HEAD 2>/dev/null | awk '$1 == "ref:" && $3 == "HEAD" { sub("refs/heads/", "", $2); print $2 }'); echo "${b:-$(git -C "$clone" branch --show-current)}"; }
# The per-clone id allocation files (hooks never share them: two clones issue ids from their own copy).
id_glob='skill-observations/observation-log/archive/.id-*'; id_dir="$root/skill-observations/observation-log/archive"
# A pull that stopped on a conflict leaves unmerged files and no error: say so.
conflicts() { u=$(git -C "$1" diff --name-only --diff-filter=U 2>/dev/null | tr '\n' ' '); [ -z "$u" ] || warn "a pull left unmerged files in $1: $u; resolve them before the log syncs again"; }
# Add a line once to one of the clone's own info files (never committed); git-path is relative to the clone, and info/ may be missing.
info_add() { f=$(git -C "$clone" rev-parse --git-path "info/$1") || return 0; case $f in /*) ;; *) f="$clone/$f" ;; esac; mkdir -p "${f%/*}"; grep -qxF "$2" "$f" 2>/dev/null || echo "$2" >> "$f"; }
# save_ids: copies the per-clone id files to a temp folder ($keep) before a pull or commit that may overwrite or delete them.
save_ids() { keep=$(mktemp -d); cp -R "$id_dir"/.id-* "$keep" 2>/dev/null; }
# restore_ids: puts back the id files save_ids set aside, then forgets them; the folder may be
# gone (git removes archive/ once its tracked id files are its last ones).
restore_ids() { [ -n "${keep:-}" ] || return 0; [ -z "$(ls -A "$keep")" ] || { mkdir -p "$id_dir" && cp -R "$keep/." "$id_dir"; }; rm -rf "$keep"; keep=; }
# Both clones append to checkpoints.log, which a remote may track: keep both sides' lines on every merge. The path is the log root's,
# relative to the clone ("?" stands for a space, which a pattern cannot hold).
rel=${root#"$clone"}; rel=${rel#/}; rel=${rel:+$rel/}; union="${rel// /?}skill-observations/checkpoints.log merge=union"
case "$1" in
  start)
    if [ -d "$clone/.git" ]; then
      same_origin
      # The id counter is per-clone state a remote may still track: set it aside so an upstream change cannot conflict with it, put it back after.
      info_add attributes "$union"
      save_ids; git -C "$root" checkout -q -- "$id_glob" 2>/dev/null
      # The pull line keeps its own copy of restore_ids: its exact text is on checks.authorizedUpstream (config/config.json).
      err=$(git -C "$clone" pull -q --rebase --autostash origin "$(branch)" 2>&1) || { git -C "$clone" rebase --abort >/dev/null 2>&1; cp -R "$keep/." "$id_dir" 2>/dev/null; rm -rf "$keep"; warn "could not pull $remote ($(echo "$err" | tail -1)); working from the local copy"; }
      restore_ids
      conflicts "$clone"
    else
      if [ -e "$clone" ] && [ -n "$(ls -A "$clone" 2>/dev/null)" ]; then
        # Only log and plan files is what the log scripts leave after a failed clone; anything else is not ours to move.
        other=$(find "$clone" -type f | A="$OBS_DIR/" B="${PWF_PLANS_ROOT:+$PWF_PLANS_ROOT/}" awk 'index($0, ENVIRON["A"]) != 1 && (ENVIRON["B"] == "" || index($0, ENVIRON["B"]) != 1)' | head -1)
        [ -z "$other" ] || warn "$clone exists and is not a clone of $remote; leaving it alone"
        aside="$clone.unsynced-$(date -u +%Y%m%d%H%M%S)"
        mv "$clone" "$aside" || warn "could not move $clone aside for a clone of $remote; observations stay local this session"
        trap '[ -e "$clone" ] || mv "$aside" "$clone"' EXIT   # a failed clone puts the local files back
      fi
      # git's last error line says why, e.g. a cloud session refusing a repo not attached to it.
      err=$(git clone -q "$remote" "$clone" 2>&1) || warn "could not clone $remote ($(echo "$err" | tail -1)); observations stay local this session"
      [ -z "${aside:-}" ] || warn "$clone held only log files from a failed clone; it is now a clone of $remote and those files are in $aside: copy any observation the log lacks with new-observation.sh"
    fi ;;
  stop)
    # Nothing new and nothing unpushed: the checks below guard a commit or push, and none will happen. A remote-tracked id
    # counter that has not changed is then untracked at the next stop with a change, not this one; nothing is lost.
    [ -n "${PWF_PLANS_ROOT:-}" ] || [ -n "$(git -C "$root" status --porcelain -- . ':!skill-observations/checkpoints.log' 2>/dev/null)$(git -C "$root" log --branches --not --remotes --oneline 2>/dev/null)" ] || exit 0
    # Only a root inside the clone: git run from a root in any other repo would commit and push that repo.
    in_clone "$clone" "$root" || exit 0
    same_origin
    top=$(git -C "$clone" rev-parse --show-toplevel)
    conflicts "$root"   # never commit conflict markers
    # "-- ." keeps the commit to the log root when it is a folder inside the clone; a PWF_PLANS_ROOT inside the same clone rides along.
    # The id counter is per-clone state: untracked and ignored, so two clones never commit or conflict on it.
    spec=(.)
    # A remote that tracks the counter stops tracking it, once. It leaves the working tree for the commit, so a pathspec commit records the removal, and comes back after.
    keep=
    if [ -n "$(git -C "$root" ls-files -- "$id_glob")" ]; then
      save_ids; git -C "$root" rm -r -q -f --ignore-unmatch -- "$id_glob" >/dev/null 2>&1
    fi
    info_add exclude '**/archive/.id-*'; info_add attributes "$union"
    [ -n "${PWF_PLANS_ROOT:-}" ] && [ "$(git -C "$PWF_PLANS_ROOT" rev-parse --show-toplevel 2>/dev/null)" = "$top" ] && spec+=("$PWF_PLANS_ROOT")
    # Unpushed commits count too, so a failed push is retried; a checkpoint line alone is not worth a push.
    [ -n "$(git -C "$root" status --porcelain -- "${spec[@]}" ':!skill-observations/checkpoints.log')$(git -C "$root" log --branches --not --remotes --oneline)" ] || exit 0
    # Nothing that looks like a real key leaves the machine: hold the whole change back and say so.
    if [ -n "$(git -C "$root" status --porcelain -- "${spec[@]}")" ] && git -C "$root" add -A -- "${spec[@]}" &&
       git -C "$root" diff --cached -U0 -- "${spec[@]}" | grep -E '^\+[^+]' | grep -qE "$SECRET_RE"; then   # added lines: removing an old key never blocks
      git -C "$root" reset -q -- "${spec[@]}"; restore_ids
      warn "a staged observation or plan looks like it holds a secret; nothing committed or pushed: remove it, and the next stop pushes"
    fi
    [ -z "$(git -C "$root" status --porcelain -- "${spec[@]}")" ] \
      || { git -C "$root" add -A -- "${spec[@]}" && git -C "$root" commit -q -m "observations $(date -u +%F)" -- "${spec[@]}"; r=$?; restore_ids; [ "$r" = 0 ]; } || warn "could not commit in $root"
    # Commits already made (by hand, past the staging check) are scanned too before anything leaves.
    ! git -C "$root" log -p --format= --branches --not --remotes -- "${spec[@]}" | grep -E '^\+[^+]' | grep -qE "$SECRET_RE" ||
      warn "an unpushed commit holds what looks like a secret; nothing pushed: drop or rewrite that commit in $root"
    b=$(branch)
    git -C "$root" push -q -u origin "HEAD:$b" >/dev/null 2>&1 && exit 0
    # A remote that still tracks the id counter: the pull writes its copy over this clone's ignored one, and the commit replayed on it deletes the file. Set aside as at start.
    save_ids
    { git -C "$root" pull -q --rebase --autostash origin "$b" >/dev/null 2>&1 || { git -C "$root" rebase --abort >/dev/null 2>&1; false; }; } \
      && { restore_ids; conflicts "$root"; true; } \
      && git -C "$root" push -q -u origin "HEAD:$b" >/dev/null 2>&1 \
      || { restore_ids; warn "could not push to $remote; the commit stays in $root"; } ;;
esac
exit 0
