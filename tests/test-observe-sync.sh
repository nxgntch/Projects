#!/usr/bin/env bash
# hooks/observe-sync.sh keeps the task-observer log in a git repo (PWF_OBSERVE_REMOTE): start clones or pulls it,
# stop commits and pushes new observations, a second session sees them; without a remote it does nothing, with an
# unreachable one it warns once (stop keeps its commit for the next push), and it never fails a session. A folder
# holding only log files left by a failed clone is moved aside and cloned over.
. "$(dirname "$0")/lib.bash"
S=hooks/observe-sync.sh
git init -q --bare "$TMP/remote.git"
export PWF_OBSERVE_REMOTE="$TMP/remote.git"

# Session 1: start clones the (empty) remote into the log root; stop pushes a new observation.
export PWF_OBSERVE_ROOT="$TMP/one"
bash "$S" start || fail "start exited non-zero"
[ -d "$TMP/one/.git" ] || fail "start did not clone the remote into PWF_OBSERVE_ROOT"
mkdir -p "$TMP/one/skill-observations/observation-log"
echo "status: open" > "$TMP/one/skill-observations/observation-log/0001-x.md"
bash "$S" stop || fail "stop exited non-zero"
git -C "$TMP/remote.git" log --oneline -- skill-observations/observation-log/0001-x.md | grep -q . || fail "stop did not push the new observation"

# Session 2: a fresh container sees session 1's observation; a stop with nothing new pushes nothing.
export PWF_OBSERVE_ROOT="$TMP/two"
bash "$S" start
[ -f "$TMP/two/skill-observations/observation-log/0001-x.md" ] || fail "a new session did not get earlier observations"
# ... in two git commands; a new untracked file or an unpushed commit on a clean tree still goes out.
mkdir "$TMP/count"; printf '#!/bin/sh\necho x >> "%s"\nexec %s "$@"\n' "$TMP/gitcalls" "$(command -v git)" > "$TMP/count/git"; chmod +x "$TMP/count/git"
n=$(git -C "$TMP/remote.git" rev-list --count HEAD); : > "$TMP/gitcalls"; PATH="$TMP/count:$PATH" bash "$S" stop
[ "$(git -C "$TMP/remote.git" rev-list --count HEAD)" = "$n" ] || fail "stop committed with nothing new"
[ "$(wc -l < "$TMP/gitcalls")" -le 2 ] || fail "a stop with nothing new ran $(wc -l < "$TMP/gitcalls") git commands"
echo u > "$TMP/two/skill-observations/observation-log/0010-u.md"; bash "$S" stop
git -C "$TMP/remote.git" show HEAD:skill-observations/observation-log/0010-u.md >/dev/null 2>&1 || fail "stop skipped a new untracked observation"
echo v > "$TMP/two/v.txt"; git -C "$TMP/two" add v.txt; git -C "$TMP/two" commit -qm v; n=$(git -C "$TMP/remote.git" rev-list --count HEAD); bash "$S" stop
[ "$(git -C "$TMP/remote.git" rev-list --count HEAD)" = $((n + 1)) ] || fail "stop did not push an unpushed commit on a clean tree"

# Two sessions writing at once: the second stop pulls the first one's push and still lands its own.
echo a > "$TMP/one/skill-observations/observation-log/0002-a.md"; PWF_OBSERVE_ROOT="$TMP/one" bash "$S" stop
echo b > "$TMP/two/skill-observations/observation-log/0003-b.md"; PWF_OBSERVE_ROOT="$TMP/two" bash "$S" stop
for f in 0002-a 0003-b; do git -C "$TMP/remote.git" show "HEAD:skill-observations/observation-log/$f.md" >/dev/null 2>&1 || fail "$f.md missing from the remote after concurrent stops"; done

# A staged observation that holds a real key shape is neither committed nor pushed; one that only names a token is.
n=$(git -C "$TMP/remote.git" rev-list --count HEAD)
printf 'key ghp_%s\n' "$(printf 'a%.0s' $(seq 1 36))" > "$TMP/one/skill-observations/observation-log/0004-k.md"
out=$(PWF_OBSERVE_ROOT="$TMP/one" bash "$S" stop 2>&1); has "$out" "looks like it holds a secret"
[ "$(git -C "$TMP/remote.git" rev-list --count HEAD)" = "$n" ] || fail "stop pushed an observation holding a key"
rm "$TMP/one/skill-observations/observation-log/0004-k.md"
echo "rotate the token weekly" > "$TMP/one/skill-observations/observation-log/0005-t.md"; PWF_OBSERVE_ROOT="$TMP/one" bash "$S" stop
git -C "$TMP/remote.git" show HEAD:skill-observations/observation-log/0005-t.md >/dev/null 2>&1 || fail "a note naming a token was held back"
# Words that merely contain "sk-" (task-observer, risk-...) are not keys; other real key shapes are.
echo "risk-assessment-checklist-step in projects:task-observer-review-checklist" > "$TMP/one/skill-observations/observation-log/0006-task-observer-sync-skipped-push.md"
PWF_OBSERVE_ROOT="$TMP/one" bash "$S" stop
git -C "$TMP/remote.git" show HEAD:skill-observations/observation-log/0006-task-observer-sync-skipped-push.md >/dev/null 2>&1 || fail "a task-observer note was held back as a secret"
for k in "ASIA$(printf 'A%.0s' $(seq 1 16))" "glpat-$(printf 'a%.0s' $(seq 1 20))" "sk_live_$(printf 'a%.0s' $(seq 1 24))" "npm_$(printf 'a%.0s' $(seq 1 36))"; do
  echo "$k" > "$TMP/one/skill-observations/observation-log/0007-k.md"
  has "$(PWF_OBSERVE_ROOT="$TMP/one" bash "$S" stop 2>&1)" "looks like it holds a secret"
done
rm "$TMP/one/skill-observations/observation-log/0007-k.md"
# Removing a key committed before this check is a removed line, never a reason to hold the push.
echo "old key AKIA$(printf 'B%.0s' $(seq 1 16))" > "$TMP/one/skill-observations/observation-log/0008-old.md"
git -C "$TMP/one" add -A && git -C "$TMP/one" commit -qm old --no-verify && git -C "$TMP/one" push -q origin HEAD 2>/dev/null
rm "$TMP/one/skill-observations/observation-log/0008-old.md"; out=$(PWF_OBSERVE_ROOT="$TMP/one" bash "$S" stop 2>&1)
lacks "$out" "looks like it holds a secret"
# A key already in an unpushed commit (made by hand, past the staging check) is never pushed either.
n=$(git -C "$TMP/remote.git" rev-list --count HEAD)
echo "note ghp_$(printf 'c%.0s' $(seq 1 36))" > "$TMP/one/skill-observations/observation-log/0009-hand.md"
git -C "$TMP/one" add -A && git -C "$TMP/one" commit -qm hand --no-verify
out=$(PWF_OBSERVE_ROOT="$TMP/one" bash "$S" stop 2>&1); has "$out" "an unpushed commit holds"
[ "$(git -C "$TMP/remote.git" rev-list --count HEAD)" = "$n" ] || fail "stop pushed a commit holding a key"
git -C "$TMP/one" reset -q --hard HEAD~1   # drop it, as the warning says

# Two clones each create an entry with new-observation.sh (both issue the same id): both entries reach the remote, the
# per-clone id counter is never committed, and the second stop leaves no rebase behind.
OS=skills/task-observer/scripts; E='---\nid: 0\nstatus: open\nsiblings_checked: "none"\n---\n'
git init -q --bare "$TMP/par.git"; export PWF_OBSERVE_REMOTE="$TMP/par.git"
A="$TMP/parA"; B="$TMP/parB"
PWF_OBSERVE_ROOT="$A" bash "$S" start; PWF_OBSERVE_ROOT="$A" bash "$OS/init-workspace.sh" >/dev/null; PWF_OBSERVE_ROOT="$A" bash "$S" stop
PWF_OBSERVE_ROOT="$B" bash "$S" start; PWF_OBSERVE_ROOT="$B" bash "$OS/init-workspace.sh" >/dev/null
printf -- "$E" | PWF_OBSERVE_ROOT="$A" bash "$OS/new-observation.sh" from-a - >/dev/null
printf -- "$E" | PWF_OBSERVE_ROOT="$B" bash "$OS/new-observation.sh" from-b - >/dev/null
PWF_OBSERVE_ROOT="$A" bash "$S" stop; PWF_OBSERVE_ROOT="$B" bash "$S" stop
for f in a b; do git -C "$TMP/par.git" ls-tree -r --name-only HEAD | grep -q "observation-log/[0-9]*-from-$f.md" || fail "from-$f.md missing from the remote after two parallel stops"; done
[ ! -d "$B/.git/rebase-merge" ] && [ ! -d "$B/.git/rebase-apply" ] || fail "a stop left a rebase in progress"
[ "$(git -C "$TMP/par.git" diff --name-only HEAD~2 HEAD | grep -c '\.id-')" = 0 ] || fail "the last two commits changed the per-clone id counter"
# A tracked checkpoints.log, dirty in A, and a new commit pushed from B: start pulls without a warning and A has B's commit.
echo tick > "$B/skill-observations/checkpoints.log"; git -C "$B" add -f skill-observations/checkpoints.log; git -C "$B" commit -q -m track; git -C "$B" push -q origin HEAD
PWF_OBSERVE_ROOT="$A" bash "$S" start
echo more >> "$A/skill-observations/checkpoints.log"
printf -- "$E" | PWF_OBSERVE_ROOT="$B" bash "$OS/new-observation.sh" from-b2 - >/dev/null; PWF_OBSERVE_ROOT="$B" bash "$S" stop
out=$(PWF_OBSERVE_ROOT="$A" bash "$S" start); lacks "$out" "could not pull"
git -C "$A" ls-files | grep -q 'from-b2' || fail "start did not bring B's commit into A"
# A remote that tracks archive/.id-floor, changed upstream while A has it dirty: A's start leaves no conflict and keeps A's value;
# A's stop then removes the counter from the remote's tree for good.
F=skill-observations/observation-log/archive/.id-floor
echo 1 > "$B/$F"; git -C "$B" add -f "$F"; git -C "$B" commit -q -m floor; git -C "$B" push -q origin HEAD
PWF_OBSERVE_ROOT="$A" bash "$S" start; git -C "$A" ls-files --error-unmatch "$F" >/dev/null || fail "setup: A does not track .id-floor"
echo 5 > "$A/$F"; echo 9 > "$B/$F"; git -C "$B" commit -q -am floor9; git -C "$B" push -q origin HEAD
out=$(PWF_OBSERVE_ROOT="$A" bash "$S" start); lacks "$out" "unmerged"; lacks "$out" "could not pull"
[ -z "$(git -C "$A" diff --name-only --diff-filter=U)" ] && ! grep -q '<<<<' "$A/$F" || fail "start left a conflict in .id-floor"
[ "$(cat "$A/$F")" = 5 ] || fail "start lost the clone's own .id-floor: $(cat "$A/$F")"
mv "$TMP/par.git" "$TMP/par-away.git"; out=$(PWF_OBSERVE_ROOT="$A" bash "$S" start); mv "$TMP/par-away.git" "$TMP/par.git"
has "$out" "could not pull"; [ "$(cat "$A/$F")" = 5 ] || fail "a start that could not pull lost the clone's own .id-floor: $(cat "$A/$F")"
PWF_OBSERVE_ROOT="$A" bash "$S" stop
[ "$(cat "$A/$F")" = 5 ] || fail "stop lost the clone's own .id-floor: $(cat "$A/$F")"
# A clone whose archive/ holds only a tracked .id-floor: stop's git rm leaves the folder empty and git removes it; the counter survives.
git init -q --bare "$TMP/solo.git"; C="$TMP/solo"; git clone -q "$TMP/solo.git" "$C" 2>/dev/null
mkdir -p "$C/${F%/*}"; echo 7 > "$C/$F"; git -C "$C" add -f "$F"; git -C "$C" commit -qm floor; git -C "$C" push -q origin HEAD
echo x > "$C/${F%/archive/*}/0001-x.md"; PWF_OBSERVE_REMOTE="$TMP/solo.git" PWF_OBSERVE_ROOT="$C" bash "$S" stop
[ "$(cat "$C/$F" 2>/dev/null)" = 7 ] || fail "stop lost the .id-floor of a clone whose archive/ held nothing else"
# A remote that holds no log yet (a repo made with a README): starts clone and pull it, and make no log folders.
git init -q --bare "$TMP/readme.git"; git clone -q "$TMP/readme.git" "$TMP/readme-src" 2>/dev/null; echo hi > "$TMP/readme-src/README"
git -C "$TMP/readme-src" add README; git -C "$TMP/readme-src" commit -qm readme; git -C "$TMP/readme-src" push -q origin HEAD
for i in 1 2; do PWF_OBSERVE_REMOTE="$TMP/readme.git" PWF_OBSERVE_ROOT="$TMP/readme" bash "$S" start >/dev/null; done
[ ! -e "$TMP/readme/skill-observations" ] || fail "start made log folders in a remote that holds no log"
# A stop that holds back a suspected secret still puts the clone's tracked .id-floor back.
git init -q --bare "$TMP/key.git"; K="$TMP/key"; git clone -q "$TMP/key.git" "$K" 2>/dev/null
mkdir -p "$K/${F%/*}"; echo 3 > "$K/$F"; git -C "$K" add -f "$F"; git -C "$K" commit -qm floor; git -C "$K" push -q origin HEAD
echo "note ghp_$(printf 'k%.0s' $(seq 1 36))" > "$K/${F%/archive/*}/0002-key.md"
out=$(PWF_OBSERVE_REMOTE="$TMP/key.git" PWF_OBSERVE_ROOT="$K" bash "$S" stop 2>&1); has "$out" "looks like it holds a secret"
[ "$(cat "$K/$F" 2>/dev/null)" = 3 ] || fail "a stop that held back a secret lost the clone's .id-floor"
# A start whose pull removes archive/ (another clone untracked .id-floor, its last file there) still keeps this clone's counter.
git init -q --bare "$TMP/u.git"; U1="$TMP/u1"; U2="$TMP/u2"; git clone -q "$TMP/u.git" "$U1" 2>/dev/null
mkdir -p "$U1/${F%/*}"; echo 4 > "$U1/$F"; git -C "$U1" add -f "$F"; git -C "$U1" commit -qm floor; git -C "$U1" push -q origin HEAD
git clone -q "$TMP/u.git" "$U2"; echo x > "$U1/${F%/archive/*}/0003-u.md"; PWF_OBSERVE_REMOTE="$TMP/u.git" PWF_OBSERVE_ROOT="$U1" bash "$S" stop
PWF_OBSERVE_REMOTE="$TMP/u.git" PWF_OBSERVE_ROOT="$U2" bash "$S" start >/dev/null
[ "$(cat "$U2/$F" 2>/dev/null)" = 4 ] || fail "a start whose pull removed archive/ lost this clone's .id-floor"
# A stop whose push is refused (another clone pushed first) while the remote still tracks .id-floor: the retry's pull keeps
# this clone's counter, also when that pull stops on a conflict (both clones wrote 0005-r.md).
race() {   # <name> <entry the first clone pushes>: a remote tracking .id-floor (1); a second clone holding 8 stops, its first push refused
  git init -q --bare "$TMP/$1.git"; R1="$TMP/$1-1"; R2="$TMP/$1-2"; git clone -q "$TMP/$1.git" "$R1" 2>/dev/null
  mkdir -p "$R1/${F%/*}"; echo 1 > "$R1/$F"; git -C "$R1" add -f "$F"; git -C "$R1" commit -qm floor; git -C "$R1" push -q origin HEAD
  git clone -q "$TMP/$1.git" "$R2"; echo 8 > "$R2/$F"
  echo x > "$R1/${F%/archive/*}/$2"; git -C "$R1" add -A; git -C "$R1" commit -qm r1; git -C "$R1" push -q origin HEAD
  echo y > "$R2/${F%/archive/*}/0005-r.md"; out=$(PWF_OBSERVE_REMOTE="$TMP/$1.git" PWF_OBSERVE_ROOT="$R2" bash "$S" stop 2>&1)
}
race race 0004-r.md
git -C "$TMP/race.git" cat-file -e "HEAD:${F%/archive/*}/0005-r.md" 2>/dev/null || fail "setup: the retried push did not land"
[ "$(cat "$R2/$F" 2>/dev/null)" = 8 ] || fail "a stop whose push was retried after a pull lost the clone's .id-floor"
race clash 0005-r.md; has "$out" "could not push"
[ "$(cat "$R2/$F" 2>/dev/null)" = 8 ] || fail "a stop whose retry pull hit a conflict lost the clone's .id-floor"
# ... and when that pull rebases but leaves unmerged files (the log root is a folder in the clone; other.txt beside it changed on
# both sides, so the autostash does not apply): the stop says so, and the counter is back before it ends.
git init -q --bare "$TMP/um.git"; R1="$TMP/um-1"; R2="$TMP/um-2"; git clone -q "$TMP/um.git" "$R1" 2>/dev/null
mkdir -p "$R1/log/${F%/*}"; echo 1 > "$R1/log/$F"; echo base > "$R1/other.txt"; git -C "$R1" add -f .; git -C "$R1" commit -qm floor; git -C "$R1" push -q origin HEAD
git clone -q "$TMP/um.git" "$R2"; echo 8 > "$R2/log/$F"; echo mine > "$R2/other.txt"
echo theirs > "$R1/other.txt"; git -C "$R1" commit -qam r1; git -C "$R1" push -q origin HEAD
echo y > "$R2/log/${F%/archive/*}/0005-r.md"; out=$(PWF_OBSERVE_REMOTE="$TMP/um.git" PWF_OBSERVE_CLONE="$R2" PWF_OBSERVE_ROOT="$R2/log" bash "$S" stop 2>&1)
has "$out" "unmerged"; [ "$(cat "$R2/log/$F" 2>/dev/null)" = 8 ] || fail "a stop whose retry pull left unmerged files lost the clone's .id-floor"
! git -C "$TMP/par.git" cat-file -e "HEAD:$F" 2>/dev/null || fail "the remote still tracks .id-floor after a stop"
PWF_OBSERVE_ROOT="$B" bash "$S" start >/dev/null
# Start sets aside only the id counter: an archive entry edited upstream, or moved back to active, arrives as the remote has it.
L=skill-observations/observation-log
echo x > "$B/$L/archive/0001-x.md"; echo k > "$B/$L/archive/0002-k.md"; git -C "$B" add "$L/archive"; git -C "$B" commit -q -m archive; git -C "$B" push -q origin HEAD
PWF_OBSERVE_ROOT="$A" bash "$S" start
echo k2 > "$B/$L/archive/0002-k.md"; git -C "$B" mv "$L/archive/0001-x.md" "$L/0001-x.md"; git -C "$B" commit -q -am reopen; git -C "$B" push -q origin HEAD
PWF_OBSERVE_ROOT="$A" bash "$S" start
[ "$(cat "$A/$L/archive/0002-k.md")" = k2 ] || fail "start reverted an archive entry edited upstream: $(cat "$A/$L/archive/0002-k.md")"
[ ! -e "$A/$L/archive/0001-x.md" ] && [ -f "$A/$L/0001-x.md" ] || fail "start resurrected an archive entry moved back upstream"
# Both clones append to the tracked checkpoints.log and add an observation, in every start/stop order: both observations
# land, no conflict marker is ever written or committed, and no rebase is left behind.
for r in 1 2; do
  for c in A B; do d=${!c}; echo "$c$r" >> "$d/skill-observations/checkpoints.log"; out=$(printf -- "$E" | PWF_OBSERVE_ROOT="$d" bash "$OS/new-observation.sh" "cp-$(echo $c$r | tr A-Z a-z)" - 2>&1) || fail "clone $c could not create an entry: $out"; done   # its NOTEs on these made-up ids would show on every push
  PWF_OBSERVE_ROOT="$A" bash "$S" stop; PWF_OBSERVE_ROOT="$B" bash "$S" stop
  echo "a$r" >> "$A/skill-observations/checkpoints.log"; echo "b$r" >> "$B/skill-observations/checkpoints.log"
  PWF_OBSERVE_ROOT="$A" bash "$S" start; PWF_OBSERVE_ROOT="$B" bash "$S" start
done
PWF_OBSERVE_ROOT="$A" bash "$S" stop; PWF_OBSERVE_ROOT="$B" bash "$S" stop; PWF_OBSERVE_ROOT="$A" bash "$S" start >/dev/null
for f in a1 b1 a2 b2; do git -C "$TMP/par.git" ls-tree -r --name-only HEAD | grep -q "observation-log/[0-9]*-cp-$f.md" || fail "cp-$f.md missing from the remote after both clones logged checkpoints"; done
! grep -rq '^<<<<<<<' "$A/skill-observations" "$B/skill-observations" || fail "a sync wrote conflict markers into the log"
! git -C "$TMP/par.git" grep -q '^<<<<<<<' HEAD || fail "a stop pushed conflict markers"
for d in "$A" "$B"; do [ ! -d "$d/.git/rebase-merge" ] && [ ! -d "$d/.git/rebase-apply" ] || fail "a sync left a rebase in progress in $d"; done
# A clone without .git/info still gets the counter excluded, and nothing is written outside the clone.
rm -rf "$A/.git/info"; [ ! -e /exclude ] || fail "setup: /exclude already exists"
PWF_OBSERVE_ROOT="$A" bash "$S" stop
[ ! -e /exclude ] || { rm -f /exclude; fail "stop wrote /exclude outside the clone"; }
git -C "$A" check-ignore -q --no-index "$L/archive/.id-floor" || fail "stop did not exclude the id counter in a clone without .git/info"
# Log root inside the clone, a file staged by hand elsewhere in it: stop pushes the log, not that file, and leaves it staged.
export PWF_OBSERVE_CLONE="$A" PWF_OBSERVE_ROOT="$A/log"; mkdir -p "$A/log"
echo o > "$A/other.txt"; git -C "$A" add other.txt; echo l > "$A/log/0099-l.md"; bash "$S" stop
git -C "$TMP/par.git" cat-file -e HEAD:log/0099-l.md 2>/dev/null || fail "stop did not push the log under a root inside the clone"
! git -C "$TMP/par.git" cat-file -e HEAD:other.txt 2>/dev/null || fail "stop pushed a file staged outside the log root"
[ "$(git -C "$A" diff --cached --name-only)" = other.txt ] || fail "stop unstaged the file outside the log root"
unset PWF_OBSERVE_CLONE
export PWF_OBSERVE_REMOTE="$TMP/remote.git"

# No remote configured: nothing happens. An unreachable remote: one warning, exit 0, no partial clone.
out=$(PWF_OBSERVE_REMOTE= PWF_OBSERVE_ROOT="$TMP/three" bash "$S" start 2>&1) || fail "start without a remote exited non-zero"
[ -z "$out" ] && [ ! -e "$TMP/three" ] || fail "start without a remote did something: $out"
echo n > "$TMP/one/skill-observations/observation-log/0010-n.md"; h=$(git -C "$TMP/one" rev-parse HEAD)
out=$(PWF_OBSERVE_REMOTE= PWF_OBSERVE_ROOT="$TMP/one" bash "$S" stop 2>&1) || fail "stop without a remote exited non-zero"
[ -z "$out" ] && [ "$(git -C "$TMP/one" rev-parse HEAD)" = "$h" ] || fail "stop without a remote did something: $out"
rm "$TMP/one/skill-observations/observation-log/0010-n.md"
out=$(PWF_OBSERVE_REMOTE="$TMP/missing.git" PWF_OBSERVE_ROOT="$TMP/four" bash "$S" start 2>/dev/null) || fail "an unreachable remote failed the session"
[ "$(printf '%s\n' "$out" | grep -c .)" = 1 ] && [ ! -d "$TMP/four/.git" ] || fail "an unreachable remote did not give exactly one warning on stdout (a SessionStart hook's stderr never reaches the agent): $out"
printf '%s\n' "$out" | grep -q 'fatal:' || fail "the clone warning dropped git's error: $out"
# A failed push is retried by the next stop, even with nothing new to commit.
export PWF_OBSERVE_ROOT="$TMP/one"
mv "$TMP/remote.git" "$TMP/away.git"; echo c > "$TMP/one/skill-observations/observation-log/0004-c.md"; bash "$S" stop 2>/dev/null
mv "$TMP/away.git" "$TMP/remote.git"; bash "$S" stop 2>/dev/null
git -C "$TMP/remote.git" show HEAD:skill-observations/observation-log/0004-c.md >/dev/null 2>&1 || fail "a commit whose push failed was never pushed"
# A start that cannot pull warns once and works from the local copy.
mv "$TMP/remote.git" "$TMP/away.git"; out=$(bash "$S" start); mv "$TMP/away.git" "$TMP/remote.git"
[ "$(printf '%s\n' "$out" | grep -c 'could not pull')" = 1 ] || fail "a start that could not pull did not warn once: $out"
# A checkpoint line alone is not worth a commit and a push.
n=$(git -C "$TMP/remote.git" rev-list --count HEAD); echo tick >> "$TMP/one/skill-observations/checkpoints.log"; bash "$S" stop
[ "$(git -C "$TMP/remote.git" rev-list --count HEAD)" = "$n" ] || fail "stop pushed a checkpoints.log-only change"
# A failed clone leaves an existing empty folder alone.
mkdir "$TMP/five"; PWF_OBSERVE_REMOTE="$TMP/missing.git" PWF_OBSERVE_ROOT="$TMP/five" bash "$S" start 2>/dev/null
[ -d "$TMP/five" ] || fail "a failed clone deleted a folder it did not create"
# A log root that holds other files and is no clone is left alone, with a warning.
mkdir "$TMP/eight"; echo k > "$TMP/eight/x"
has "$(PWF_OBSERVE_ROOT="$TMP/eight" bash "$S" start)" "not a clone"; [ "$(cat "$TMP/eight/x")" = k ] || fail "start changed a root that is no clone"
# A folder the log scripts filled after a failed clone (only log and plan files) does not block later clones for good:
# start clones the remote in its place and moves the local files aside, never deleting them.
mkdir -p "$TMP/nine/observation/skill-observations/observation-log" "$TMP/nine/plans"
echo l > "$TMP/nine/observation/skill-observations/observation-log/0009-l.md"; echo p > "$TMP/nine/plans/p.md"
out=$(PWF_OBSERVE_CLONE="$TMP/nine" PWF_OBSERVE_ROOT="$TMP/nine/observation" PWF_PLANS_ROOT="$TMP/nine/plans" bash "$S" start)
[ -d "$TMP/nine/.git" ] || fail "a folder holding only log files still blocked the clone: $out"
[ "$(cat "$TMP"/nine.unsynced-*/observation/skill-observations/observation-log/0009-l.md)" = l ] || fail "the local log files were not kept beside the clone"
has "$out" "nine.unsynced-"
mkdir -p "$TMP/ten/skill-observations"; echo t > "$TMP/ten/skill-observations/t.md"
PWF_OBSERVE_REMOTE="$TMP/missing.git" PWF_OBSERVE_ROOT="$TMP/ten" bash "$S" start >/dev/null
[ "$(cat "$TMP/ten/skill-observations/t.md")" = t ] && ! ls -d "$TMP"/ten.unsynced-* >/dev/null 2>&1 || fail "a failed clone did not put the local log files back"
# A log root inside the clone (PWF_OBSERVE_CLONE): start clones there, stop pushes what lands under the root, and a checkpoint line alone still pushes nothing.
export PWF_OBSERVE_CLONE="$TMP/six" PWF_OBSERVE_ROOT="$TMP/six/observation"
bash "$S" start
[ -d "$TMP/six/.git" ] || fail "start did not clone the remote into PWF_OBSERVE_CLONE"
mkdir -p "$TMP/six/observation/skill-observations/observation-log"
echo d > "$TMP/six/observation/skill-observations/observation-log/0005-d.md"; bash "$S" stop
git -C "$TMP/remote.git" show HEAD:observation/skill-observations/observation-log/0005-d.md >/dev/null 2>&1 || fail "stop did not push an observation under a root inside the clone"
n=$(git -C "$TMP/remote.git" rev-list --count HEAD); echo tick >> "$TMP/six/observation/skill-observations/checkpoints.log"; bash "$S" stop
[ "$(git -C "$TMP/remote.git" rev-list --count HEAD)" = "$n" ] || fail "stop pushed a checkpoints.log-only change under a root inside the clone"
# Stop commits only what is under the log root: a change elsewhere in the clone stays out.
echo r > "$TMP/six/README.md"; echo f > "$TMP/six/observation/skill-observations/observation-log/0007-f.md"; bash "$S" stop
git -C "$TMP/remote.git" cat-file -e HEAD:observation/skill-observations/observation-log/0007-f.md 2>/dev/null || fail "stop did not push the observation beside an outside change"
! git -C "$TMP/remote.git" cat-file -e HEAD:README.md 2>/dev/null || fail "stop pushed a change outside the log root"
# A log root that does not exist yet: stop does nothing and prints nothing.
out=$(PWF_OBSERVE_ROOT="$TMP/six/missing" bash "$S" stop 2>&1); [ -z "$out" ] || fail "stop printed with a missing log root: $out"
# A root outside PWF_OBSERVE_CLONE, inside another repo, is never committed or pushed.
git init -q "$TMP/proj"; mkdir "$TMP/proj/obs"; echo x > "$TMP/proj/app.py"; echo e > "$TMP/proj/obs/0006-e.md"
PWF_OBSERVE_ROOT="$TMP/proj/obs" bash "$S" stop 2>/dev/null
[ -z "$(git -C "$TMP/proj" log --oneline 2>/dev/null)" ] || fail "stop committed in a repo that is not PWF_OBSERVE_CLONE"
# A plans folder inside the clone (PWF_PLANS_ROOT) is pushed with the log; one outside the clone is not.
mkdir -p "$TMP/six/plans/Projects"; echo p > "$TMP/six/plans/Projects/2026-01-01-x.md"
PWF_PLANS_ROOT="$TMP/six/plans" bash "$S" stop
git -C "$TMP/remote.git" cat-file -e HEAD:plans/Projects/2026-01-01-x.md 2>/dev/null || fail "stop did not push a plan under PWF_PLANS_ROOT"
mkdir -p "$TMP/proj/plans"; echo q > "$TMP/proj/plans/y.md"
PWF_PLANS_ROOT="$TMP/proj/plans" bash "$S" stop
[ -z "$(git -C "$TMP/proj" log --oneline 2>/dev/null)" ] || fail "stop committed a plans folder outside the clone"
unset PWF_OBSERVE_CLONE
# A clone on its own branch with no upstream (a cloud session checks repos out that way): start pulls the remote's default branch and stop pushes to it.
export PWF_OBSERVE_ROOT="$TMP/seven"
bash "$S" start; git -C "$TMP/seven" checkout -q -b session
echo g > "$TMP/one/skill-observations/observation-log/0008-g.md"; PWF_OBSERVE_ROOT="$TMP/one" bash "$S" stop
out=$(bash "$S" start); [ -z "$out" ] || fail "start warned in a clone on a branch with no upstream: $out"
[ -f "$TMP/seven/skill-observations/observation-log/0008-g.md" ] || fail "start did not pull the default branch into a clone on another branch"
echo h > "$TMP/seven/skill-observations/observation-log/0009-h.md"; bash "$S" stop
git -C "$TMP/remote.git" cat-file -e HEAD:skill-observations/observation-log/0009-h.md 2>/dev/null || fail "stop did not push to the default branch from a clone on another branch"
# A relative PWF_OBSERVE_CLONE is refused: nothing is cloned into the cwd, and the warning is on stdout.
mkdir "$TMP/rel"; out=$(cd "$TMP/rel" && PWF_OBSERVE_CLONE=projects_log PWF_OBSERVE_ROOT="$TMP/relroot" bash "$ROOT/$S" start 2>/dev/null)
has "$out" "must be an absolute path"; [ ! -e "$TMP/rel/projects_log" ] || fail "a relative PWF_OBSERVE_CLONE was cloned into the cwd"
# A clone whose origin is not PWF_OBSERVE_REMOTE: start warns that it syncs with another origin.
git init -q --bare "$TMP/new.git"; git clone -q "$TMP/remote.git" "$TMP/orig" 2>/dev/null
out=$(PWF_OBSERVE_REMOTE="$TMP/new.git" PWF_OBSERVE_ROOT="$TMP/orig" bash "$S" start); has "$out" "syncs with another origin"
out=$(PWF_OBSERVE_ROOT="$TMP/orig" bash "$S" start); lacks "$out" "another origin"
# The same remote spelled without .git, or with a trailing slash, is the same origin.
for r in "$TMP/remote" "$TMP/remote.git/"; do out=$(PWF_OBSERVE_REMOTE="$r" PWF_OBSERVE_ROOT="$TMP/orig" bash "$S" start); lacks "$out" "another origin"; done
# Stop does not commit or push in a clone whose origin is not PWF_OBSERVE_REMOTE.
mkdir -p "$TMP/orig/skill-observations/observation-log"; echo o > "$TMP/orig/skill-observations/observation-log/0011-o.md"
n=$(git -C "$TMP/remote.git" rev-list --count HEAD); c=$(git -C "$TMP/orig" rev-list --count HEAD)
PWF_OBSERVE_REMOTE="$TMP/new.git" PWF_OBSERVE_ROOT="$TMP/orig" bash "$S" stop 2>"$TMP/stop.err"
has "$(cat "$TMP/stop.err")" "syncs with another origin"
[ "$(git -C "$TMP/remote.git" rev-list --count HEAD)" = "$n" ] || fail "stop pushed to a clone's other origin"
[ "$(git -C "$TMP/orig" rev-list --count HEAD)" = "$c" ] || fail "stop committed in a clone with another origin"
# A folder name with a backslash (awk -v would read \t as a tab): log files left by a failed clone are still moved aside.
bs="$TMP/bs\tdir"; mkdir -p "$bs/skill-observations/observation-log"; echo l > "$bs/skill-observations/observation-log/0001-l.md"
out=$(PWF_OBSERVE_ROOT="$bs" bash "$S" start); lacks "$out" "not a clone"; [ -d "$bs/.git" ] || fail "a backslash in the log root blocked the clone: $out"
# A failed push in a stop prints nothing on stdout (Cursor expects JSON or nothing there), the warning is on stderr.
mv "$TMP/remote.git" "$TMP/away.git"; echo p > "$TMP/seven/skill-observations/observation-log/0010-p.md"
out=$(PWF_OBSERVE_ROOT="$TMP/seven" bash "$S" stop 2>"$TMP/stop.err"); mv "$TMP/away.git" "$TMP/remote.git"
[ -z "$out" ] || fail "a failed push wrote to stdout: $out"; has "$(cat "$TMP/stop.err")" "could not push"
# Two clones close the same observation differently: both stops, then B's start and stop, leave no rebase and no conflict marker.
git init -q --bare "$TMP/cl.git"; export PWF_OBSERVE_REMOTE="$TMP/cl.git"; CA="$TMP/clA"; CB="$TMP/clB"
PWF_OBSERVE_ROOT="$CA" bash "$S" start; mkdir -p "$CA/$L/archive"; printf -- '---\nstatus: open\n---\n' > "$CA/$L/0001-c.md"; PWF_OBSERVE_ROOT="$CA" bash "$S" stop
PWF_OBSERVE_ROOT="$CB" bash "$S" start
printf -- '---\nstatus: actioned\n---\n' > "$CA/$L/0001-c.md"; git -C "$CA" mv "$L/0001-c.md" "$L/archive/0001-c.md"
printf -- '---\nstatus: declined\n---\n' > "$CB/$L/0001-c.md"; mkdir -p "$CB/$L/archive"; git -C "$CB" mv "$L/0001-c.md" "$L/archive/0001-c.md"; printf -- '---\nstatus: declined\nx: 1\n---\n' > "$CB/$L/archive/0001-c.md"
PWF_OBSERVE_ROOT="$CA" bash "$S" stop; PWF_OBSERVE_ROOT="$CB" bash "$S" stop
PWF_OBSERVE_ROOT="$CB" bash "$S" start >/dev/null; PWF_OBSERVE_ROOT="$CB" bash "$S" stop
for d in "$CA" "$CB"; do [ ! -d "$d/.git/rebase-merge" ] && [ ! -d "$d/.git/rebase-apply" ] || fail "a sync left a rebase in progress in $d"; done
! grep -rq '^<<<<<<<' "$CB/skill-observations" || fail "a sync wrote conflict markers into the log"
! git -C "$TMP/cl.git" grep -q '^<<<<<<<' HEAD || fail "a stop pushed conflict markers"
export PWF_OBSERVE_REMOTE="$TMP/remote.git"
# The plugin's own hooks run the sync, so it runs in sessions that start outside this repo; the project settings no longer do, so it never runs twice.
get hooks.run | grep -qx "observe-sync.sh stop" || fail "the plugin's hooks do not run observe-sync.sh stop"
! get hooks.run | grep -qx "observe-sync.sh start" || fail "observe-sync.sh start still has its own hook: session start runs it before the status line"
! grep -q observe-sync .claude/settings.json || fail "the project settings still run observe-sync.sh, so a session in this repo syncs twice"
# A remote without PWF_OBSERVE_ROOT and PWF_OBSERVE_CLONE, which differ per machine, syncs into the wrong folder: the environment sets all three.
! grep -q PWF_OBSERVE_ .claude/settings.json || fail "the project settings set part of the log sync, so a session that loads them pushes a second, empty log"
echo "observe-sync: the log round-trips through its git remote"
# A url.<base>.insteadOf rewrite does not hide the stored origin: with PWF_OBSERVE_REMOTE written in the rewritten form, start and stop still sync.
git init -q --bare "$TMP/rw.git"
printf '[safe]\n\tdirectory = *\n[url "%s/"]\n\tinsteadOf = mirror:\n' "$TMP" > "$TMP/rw.gitconfig"
rw() { GIT_CONFIG_GLOBAL="$TMP/rw.gitconfig" PWF_OBSERVE_REMOTE="mirror:rw.git" PWF_OBSERVE_ROOT="$TMP/rwA" bash "$S" "$1"; }
out=$(rw start 2>&1); lacks "$out" "another origin"; [ -d "$TMP/rwA/.git" ] || fail "setup: start did not clone through the rewrite: $out"
out=$(rw start 2>&1); lacks "$out" "another origin"
mkdir -p "$TMP/rwA/skill-observations/observation-log"; echo r > "$TMP/rwA/skill-observations/observation-log/0001-r.md"
out=$(rw stop 2>&1); lacks "$out" "another origin"
git -C "$TMP/rw.git" cat-file -e HEAD:skill-observations/observation-log/0001-r.md 2>/dev/null || fail "stop refused a clone whose origin url is rewritten by insteadOf: $out"
