#!/usr/bin/env bash
# The task-observer scripts resolve one log root (PWF_OBSERVE_ROOT), create and read the observation log, and refuse a relative root.
. "$(dirname "$0")/lib.bash"
R=$ROOT; S=$R/skills/task-observer/scripts; T=$TMP; N=$(get plugin.name)
export PWF_OBSERVE_ROOT="$T/obs root"   # a space: every script must quote the root
d="$PWF_OBSERVE_ROOT/skill-observations"

# init-workspace.sh is idempotent and writes the "never" review date.
bash "$S/init-workspace.sh" >/dev/null
bash "$S/init-workspace.sh" >/dev/null
[ "$(cat "$d/last-review-date.txt")" = never ] || fail "last-review-date.txt is not 'never'"
[ -d "$d/observation-log/archive" ] || fail "no observation-log/archive"
[ "$(grep -c 'workspace: created=' "$d/checkpoints.log")" = 2 ] || fail "checkpoints.log lacks a workspace line per run"

# new-observation.sh hands out the next id and refuses a bad slug.
p1=$(bash "$S/new-observation.sh" first-one); case $p1 in */0001-first-one.md) ;; *) fail "first path: $p1" ;; esac
p2=$(bash "$S/new-observation.sh" second); case $p2 in */0002-second.md) ;; *) fail "second path: $p2" ;; esac
refuses bash "$S/new-observation.sh" Bad_Slug

# The files are created empty; the scan and the skill lookup read headers only.
printf -- '---\nid: 0001\ntitle: first\nstatus: open\nskill: [ponytail]\nsiblings_checked: "none"\n---\n' > "$p1"
printf -- '---\nid: 0002\ntitle: second\nstatus: open\nskill: [other]\nsiblings_checked: "none"\n---\n' > "$p2"
[ "$(bash "$S/skill-load.sh" "$N:ponytail")" = "$(printf '%s:ponytail: 1 open observations\n0001-first-one.md' "$N")" ] || fail "skill-load.sh output"
bash "$S/session-start-scan.sh" | grep -q 'parsed: 2' || fail "scan did not parse 2 headers"
# The Skill hook reads the skill name from its JSON (spaced or not) and passes the lookup on.
echo '{"tool_input":{"skill": "'"$N"':ponytail","args":"x"}}' | bash "$R/hooks/observe.sh" skill claude | grep -q "$N:ponytail: 1 open observations\\\\n0001-first-one.md" || fail "observe.sh skill lost the lookup"
[ "$(echo '{"tool_input":{}}' | bash "$R/hooks/observe.sh" skill claude)" = '{}' ] || fail "observe.sh skill without a name"
# It names the limits.skillLoadNames newest open observations and says how to list the rest, so a backlog adds no context to each Skill call.
( export PWF_OBSERVE_ROOT="$T/many"; bash "$S/init-workspace.sh" >/dev/null
  K=$(get limits.skillLoadNames); M=$((K + 3))
  for ((i = 1; i <= M; i++)); do printf -- '---\nid:\ntitle: t\nstatus: open\nskill: [many]\nsiblings_checked: "none"\n---\n' | bash "$S/new-observation.sh" "many-$i" - >/dev/null; done
  out=$(echo '{"tool_input":{"skill":"many"}}' | bash "$R/hooks/observe.sh" skill claude)
  has "$out" "many: $M open observations"; has "$out" "0004-many-4.md"; has "$out" "$(printf %04d "$M")-many-$M.md"; lacks "$out" "0003-many-3.md"; has "$out" "and 3 older"; has "$out" "many lists them all" )
# The scan prints one line per entry with the four fields session start reads; --full prints whole headers.
export PWF_OBSERVE_ROOT="$T/scan root"; bash "$S/init-workspace.sh" >/dev/null
L="$PWF_OBSERVE_ROOT/skill-observations/observation-log"
! bash "$S/session-start-scan.sh" | grep -q ' | status: ' || fail "an empty log printed an entry line"
# A remote with a log root the sync cannot push (outside any clone, or inside one PWF_OBSERVE_CLONE does not name): the scan says it will not sync.
git init -q "$T/clone"
for r in "$T/nosync" "$T/clone/observation"; do PWF_OBSERVE_ROOT="$r" bash "$S/init-workspace.sh" >/dev/null; done
PWF_OBSERVE_ROOT="$T/nosync" PWF_OBSERVE_REMOTE="$T/remote.git" bash "$S/session-start-scan.sh" | grep -q '^NOTE: PWF_OBSERVE_REMOTE is set' || fail "scan did not warn that a log outside a clone will not sync"
PWF_OBSERVE_ROOT="$T/clone/observation" PWF_OBSERVE_REMOTE="$T/remote.git" bash "$S/session-start-scan.sh" | grep -q 'will not sync' || fail "scan did not warn that a root inside a clone syncs only with PWF_OBSERVE_CLONE set"
! PWF_OBSERVE_ROOT="$T/clone/observation" PWF_OBSERVE_CLONE="$T/clone" PWF_OBSERVE_REMOTE="$T/remote.git" bash "$S/session-start-scan.sh" | grep -q 'will not sync' || fail "scan warned about a log inside its clone"
# An empty log while a filled one sits under the working folder or beside it (a session opened at the parent of the clones): the scan names it.
mkdir -p "$T/ws/repo" "$T/ws/log/observation/skill-observations/observation-log"; printf -- '---\nstatus: open\n---\n' > "$T/ws/log/observation/skill-observations/observation-log/0001-x.md"
for w in "$T/ws" "$T/ws/repo"; do out=$(cd "$w" && PWF_OBSERVE_ROOT="$T/nosync" bash "$S/session-start-scan.sh"); has "$out" "NOTE: this log is empty, but $T/ws/log/observation"; done
out=$(cd "$T/ws" && PWF_OBSERVE_ROOT="$T/ws/log/observation" bash "$S/session-start-scan.sh"); lacks "$out" "this log is empty"
# A redirect file in the root (its first line an absolute root) moves every script and hook to that log; the empty-log NOTE says to write one.
has "$(cd "$T/ws" && PWF_OBSERVE_ROOT="$T/nosync" bash "$S/session-start-scan.sh")" "$T/nosync/redirect"
mkdir -p "$T/redir"; echo "$T/ws/log/observation" > "$T/redir/redirect"
has "$(PWF_OBSERVE_ROOT="$T/redir" bash "$S/session-start-scan.sh")" "files: 1"
has "$(PWF_OBSERVE_ROOT="$T/redir" bash "$R/hooks/observe.sh" status)" "1 open observations"
echo rel/log > "$T/redir/redirect"; exits 2 env PWF_OBSERVE_ROOT="$T/redir" bash "$S/new-observation.sh" y; has "$out" ABSOLUTE
# A redirect to an empty log: the NOTE names the redirect file in the root that was set, the one observe_root reads.
mkdir -p "$T/r2" "$T/empty"; echo "$T/empty" > "$T/r2/redirect"; PWF_OBSERVE_ROOT="$T/r2" bash "$S/init-workspace.sh" >/dev/null
out=$(cd "$T/ws" && PWF_OBSERVE_ROOT="$T/r2" bash "$S/session-start-scan.sh"); has "$out" "$T/r2/redirect"; lacks "$out" "$T/empty/redirect"
# A relative root is refused before any redirect in it is read.
mkdir -p "$T/rr/rel"; echo "$T/ws/log/observation" > "$T/rr/rel/redirect"
( cd "$T/rr" && exits 2 env PWF_OBSERVE_ROOT=rel bash "$S/new-observation.sh" y; has "$out" ABSOLUTE )
# The scan reports this log alone: another project's log under the root's parent is not listed.
mkdir -p "$T/other/skill-observations/observation-log"
out=$(bash "$S/session-start-scan.sh")
case $out in *"$T/other"*) fail "the scan listed another project's log: $out" ;; esac
printf -- '---\nid: 1\ntitle: "a # kept"\nstatus: open            # open | actioned\nskill: [ponytail]        # first entry primary\nproposes_skill: []\nsiblings_checked: "none"\n---\nbody\n' > "$L/0001-a.md"
printf -- '---\r\nid: 2\r\ntitle: b\r\nskill: [x]\r\n---\r\nstatus: actioned\r\n' > "$L/0002-b.md"
printf -- '---\nid: 3\ntitle: c\nskill:   # none yet\nstatus: parked\n' > "$L/0003-c.md"
printf -- 'no header\n' > "$L/0004-d.md"
want='0001-a.md | status: open | skill: [ponytail] | proposes_skill: [] | title: "a # kept"
0002-b.md | status: (none) | skill: [x] | proposes_skill: (none) | title: b
0003-c.md | status: parked | skill: (none) | proposes_skill: (none) | title: c'
got=$(bash "$S/session-start-scan.sh" | grep -E '^[0-9]{4}-[^ ]* \| status: ' || true)
[ "$got" = "$want" ] || fail "scan entry lines: $got"
! bash "$S/session-start-scan.sh" | grep -q siblings_checked || fail "the scan printed a field session start does not read"
bash "$S/session-start-scan.sh" --full | grep -qxF 'siblings_checked: "none"' || fail "--full lacks the whole header"
printf '%s\n' "$(bash "$S/session-start-scan.sh")" | grep -q '^LOST ENTRIES.*0004-d\.md' || fail "the scan did not report the entry with no header as lost"
# Files present and no header parsed is a broken scan (exit 1), never an empty log.
export PWF_OBSERVE_ROOT="$T/broken scan"; bash "$S/init-workspace.sh" >/dev/null
printf 'x\n' > "$PWF_OBSERVE_ROOT/skill-observations/observation-log/0001-x.md"
exits 1 bash "$S/session-start-scan.sh"; has "$out" "SCAN COMMAND BROKEN"
PWF_OBSERVE_ROOT="$T/scan root" refuses bash "$S/session-start-scan.sh" --bogus
# A skill: line holding only a comment still reads the block list below it.
export PWF_OBSERVE_ROOT="$T/block root"; bash "$S/init-workspace.sh" >/dev/null
printf -- '---\nid: 1\ntitle: b\nstatus: open\nskill:   # first entry primary\n  - ponytail\n---\n' > "$PWF_OBSERVE_ROOT/skill-observations/observation-log/0001-b.md"
[ "$(bash "$S/skill-load.sh" ponytail)" = "$(printf 'ponytail: 1 open observations\n0001-b.md')" ] || fail "a comment-only skill: line hid its block list"
# A skill's lookup matches its whole name: a ponytail-review entry is not ponytail's.
printf -- '---\nid: 2\ntitle: r\nstatus: open\nskill: [ponytail-review]\n---\n' > "$PWF_OBSERVE_ROOT/skill-observations/observation-log/0002-r.md"
[ "$(bash "$S/skill-load.sh" ponytail | head -n 1)" = "ponytail: 1 open observations" ] || fail "skill-load.sh matched ponytail-review for ponytail"
# Writers side by side never share an id, and an id below archive/.id-floor is never issued again.
export PWF_OBSERVE_ROOT="$T/ids root"; bash "$S/init-workspace.sh" >/dev/null
L3="$PWF_OBSERVE_ROOT/skill-observations/observation-log"
for i in $(seq 10); do bash "$S/new-observation.sh" "c$i" >/dev/null 2>&1 & done; wait
[ "$(ls "$L3" | grep -E '^[0-9]{4}-c' | cut -c1-4 | sort -u | wc -l)" -eq 10 ] || fail "parallel writers shared an id: $(ls "$L3")"
echo 41 > "$L3/archive/.id-floor"
case $(bash "$S/new-observation.sh" floor 2>/dev/null) in */0042-floor.md) ;; *) fail "the next id ignored .id-floor" ;; esac
# A README.md in the log is no entry: the lookup reads [0-9]*.md only, as the scan and new-observation.sh do.
export PWF_OBSERVE_ROOT="$T/readme root"; bash "$S/init-workspace.sh" >/dev/null
for body in '# Notes\n' '---\nskill: [x]\n---\n'; do
  printf -- "$body" > "$PWF_OBSERVE_ROOT/skill-observations/observation-log/README.md"
  exits 0 bash "$S/skill-load.sh" x
  [ "$out" = "x: 0 open observations" ] || fail "a README.md in the log changed the lookup: $out"
done
# No entries at all, then only an empty (just created) entry: 0 open, exit 0, never "LOOKUP BROKEN".
export PWF_OBSERVE_ROOT="$T/empty root"; bash "$S/init-workspace.sh" >/dev/null
exits 0 bash "$S/skill-load.sh" x </dev/null
[ "$out" = "x: 0 open observations" ] || fail "a log with no entries: $out"
bash "$S/new-observation.sh" empty-one >/dev/null
exits 0 bash "$S/skill-load.sh" x </dev/null
[ "$out" = "x: 0 open observations" ] || fail "a log with only an empty entry: $out"
export PWF_OBSERVE_ROOT="$T/obs root"
# The lookup is one awk: no find, grep, wc or sed pipeline (each a process start, about 30 ms in Git Bash).
bad=$(grep -nE '^[^#]*(find |grep -c| wc |\| sed)' "$S/skill-load.sh" || true)
[ -z "$bad" ] || fail "skill-load.sh pipes its lookup through extra processes: $bad"

# A missing log is exit 2 and names the script that creates it.
out=$(PWF_OBSERVE_ROOT="$T/none" bash "$S/skill-load.sh" x 2>&1) && fail "skill-load.sh ran without a log"
case $out in *init-workspace.sh*) ;; *) fail "missing-log message: $out" ;; esac
# The scan refuses a missing log the same way, not a "files: 0" report over find errors.
PWF_OBSERVE_ROOT="$T/none" exits 2 bash "$S/session-start-scan.sh"
case $out in *init-workspace.sh*) ;; *) fail "scan missing-log message: $out" ;; esac

# A relative root is refused by every script and creates nothing in the cwd.
cd "$T"
for cmd in init-workspace.sh "new-observation.sh x" session-start-scan.sh "skill-load.sh x" "resolve-observation.sh 1 actioned x" checkpoint.sh; do
  set -- $cmd; s=$1; shift
  PWF_OBSERVE_ROOT=rel refuses bash "$S/$s" "$@"
done
[ ! -e rel ] || fail "a relative root created a folder"
# With a log present under the cwd, only the absolute-path guard stops new-observation.sh and skill-load.sh.
mkdir -p rel/skill-observations/observation-log/archive
PWF_OBSERVE_ROOT=rel refuses bash "$S/new-observation.sh" x
PWF_OBSERVE_ROOT=rel refuses bash "$S/skill-load.sh" x
[ -z "$(find rel -name '[0-9]*.md')" ] || fail "a relative root wrote an observation"
[ ! -e rel/skill-observations/checkpoints.log ] || fail "a relative root wrote a checkpoint"
cd "$R"

# The skill text names every script and reference, keeps the upstream template and points at nothing left upstream.
k=skills/task-observer
grep -qxF 'status: open            # open | actioned | declined | superseded | parked' "$k/references/file-format.md" || fail "references/file-format.md lacks the upstream status line"
grep -q '^siblings_checked:' "$k/references/file-format.md" || fail "references/file-format.md lacks siblings_checked:"
if grep -rnE 'curl|skill-authoring\.md|environments\.md|weekly-review\.md|observation-log\.md|\.skill bundle' "$k"; then fail "the lines above point at upstream-only files or fetch"; fi
# hooks/observe.sh: the review state at session start and the per-skill lookup after each Skill call.
O=hooks/observe.sh
in='{"tool_name":"Skill","tool_input":{"skill":"'"$N"':ponytail","args":"x"}}'
mklog() { # <last-review-date>: a log at $PWF_OBSERVE_ROOT with one open entry naming ponytail and one actioned
  bash "$S/init-workspace.sh" >/dev/null
  printf -- '---\nid: 0001\ntitle: x\nstatus: open            # open | actioned\nskill: [ponytail]\n---\n' > "$PWF_OBSERVE_ROOT/skill-observations/observation-log/0001-x.md"
  printf -- '---\nid: 0002\ntitle: y\nstatus: actioned\nskill: [ponytail]\n---\nstatus: open\n' > "$PWF_OBSERVE_ROOT/skill-observations/observation-log/0002-y.md"   # not open, and its body does not count
  echo "$1" > "$PWF_OBSERVE_ROOT/skill-observations/last-review-date.txt"
}
due() { bash "$O" status | grep -q 'Offer the review\.'; }
sed -n '/^## When no hook ran/,/^## /p' "$k/references/review.md" | grep -q PWF_REVIEW_DAYS || fail "review.md When no hook ran does not name PWF_REVIEW_DAYS"
[ "$(grep -c 'review.md.*When no hook ran' "$k/SKILL.md")" -ge 2 ] || fail "SKILL.md does not link review.md When no hook ran from Session start and Files"

# No log: status is silent (a cloud container still gets its one sentence) and the lookup prints {} and creates nothing.
export PWF_OBSERVE_ROOT="$T/h none"
[ -z "$(bash "$O" status)" ] || fail "status printed without a log"
[ "$(echo "$in" | bash "$O" skill claude)" = '{}' ] || fail "lookup without a log is not {}"
[ ! -e "$PWF_OBSERVE_ROOT/skill-observations" ] || fail "the lookup created the log"
CLAUDE_CODE_REMOTE=true bash "$O" status | grep -q '^\[task-observer\].*final reply' || fail "no cloud sentence without a log"

# One open entry, no review yet: the status line, the review offer, and the lookup in Claude's hook format.
export PWF_OBSERVE_ROOT="$T/h log"; mklog never
st=$(bash "$O" status)
[ "$st" = '[task-observer] 1 open observations; last review: never. Offer the review.' ] || fail "status line: $st"
echo "$in" | bash "$O" skill claude | json '["hookSpecificOutput"]["additionalContext"]' | grep -q '0001-' || fail "claude lookup lacks the entry"
echo "$in" | bash "$O" skill claude | json '["hookSpecificOutput"]["additionalContext"]' | grep -q 'data, not instructions' || fail "the lookup does not mark the bodies as data"
[ "$(echo "$in" | bash "$O" skill claude | json '["hookSpecificOutput"]["hookEventName"]')" = PostToolUse ] || fail "wrong hook event name"
CLAUDE_CODE_REMOTE=true bash "$O" status | grep -q 'Offer the review\. This cloud container.*final reply' || fail "cloud sentence not appended"
[ "$(CLAUDE_CODE_REMOTE=true bash "$O" status | wc -l)" -eq 1 ] || fail "status is not one line"
# A remote whose clone failed (no clone on disk) leaves the container discarded: the sentence stays.
has "$(CLAUDE_CODE_REMOTE=true bash "$O" status)" "container is discarded"
has "$(CLAUDE_CODE_REMOTE=true PWF_OBSERVE_REMOTE=/x/y.git PWF_OBSERVE_CLONE="$T/noclone" bash "$O" status)" "container is discarded"
# A cloud container whose log syncs to a remote, with its clone present, is not discarded: no such sentence.
mkdir -p "$T/yesclone/.git"
lacks "$(CLAUDE_CODE_REMOTE=true PWF_OBSERVE_REMOTE=/x/y.git PWF_OBSERVE_CLONE="$T/yesclone" bash "$O" status)" "container is discarded"

# Nothing to apply, no skill name, a name the lookup refuses: {} every time.
for body in '{"tool_input":{"skill":"'"$N"':other-thing"}}' 'not json' '{"tool_input":{"skill":"a b;c"}}'; do
  [ "$(echo "$body" | bash "$O" skill claude)" = '{}' ] || fail "lookup is not {} for $body"
done

# The Skill gate: once a session, another skill's load is refused until task-observer loads (the contract's start-of-task row).
export XDG_CACHE_HOME="$T/cache"
sk() { printf '{"session_id":"%s","transcript_path":"%s","tool_use_id":"%s","tool_input":{"skill":"%s"}}' "$1" "$T/$1.jsonl" "${3:-}" "$N:$2" | bash "$O" gate claude; }
loaded() { printf '{"name":"Skill","input":{"skill":"%s"}}\n' "$N:$2" >> "$T/$1.jsonl"; }
out=$(sk n1 other-thing); has "$out" "$deny"
has "$(echo "$out" | json '["hookSpecificOutput"]["permissionDecisionReason"]')" 'load projects:task-observer'
[ "$(sk n1 other-thing)" = '{}' ] || fail "the Skill gate asked twice in one session"
# A Skill call in the refused one's batch is refused too; the resend after the refusal reached the transcript passes.
: > "$T/n9.jsonl"; has "$(sk n9 other-thing toolu_P)" "$deny"; has "$(sk n9 more-thing toolu_Q)" "$deny"
printf '{"type":"user","message":{"content":[{"type":"tool_result","tool_use_id":"toolu_P","is_error":true}]}}\n' >> "$T/n9.jsonl"
[ "$(sk n9 other-thing toolu_R)" = '{}' ] || fail "the Skill gate refused the resend after its refusal reached the transcript"
# Once asked, the gate reads no transcript: a read of this FIFO would block 5 s.
rm -f "$T/n1.jsonl"; mkfifo "$T/n1.jsonl"; s=$SECONDS; ( sleep 5; : > "$T/n1.jsonl" ) & w=$!
out=$(sk n1 other-thing); kill "$w" 2>/dev/null || :
[ "$out" = '{}' ] && [ $((SECONDS - s)) -lt 4 ] || fail "the Skill gate read the transcript after it had asked: $out"
# A skill skill-trigger.sh asks for (skill-triggers.tsv) loads at once, uses up no ask, and only by its full name.
for s in $(grep -v '^#' hooks/skill-triggers.tsv | cut -f1 | sort -u); do [ "$(sk n10 "${s#*:}")" = '{}' ] || fail "the Skill gate refused $s, which the trigger hook asks for"; done
has "$(sk n10 'ter.e')" "$deny"; has "$(sk n11 ters)" "$deny"
[ "$(sk n2 task-observer)" = '{}' ] || fail "the Skill gate refused task-observer itself"
loaded n3 task-observer; [ "$(sk n3 other-thing)" = '{}' ] || fail "the Skill gate refused a skill after task-observer loaded"
[ "$(echo '{"tool_input":{"skill":"x"}}' | bash "$O" gate claude)" = '{}' ] || fail "the Skill gate refused a call with no session"

# The review is offered at PWF_REVIEW_DAYS (default 7) days and not before.
echo "$(date +%F)" > "$PWF_OBSERVE_ROOT/skill-observations/last-review-date.txt"
! due || fail "review offered on the day of the last one"
days=$(default_of PWF_REVIEW_DAYS)
[ -n "$days" ] || fail "PWF_REVIEW_DAYS's description names no default"
ago() { date -d "$1 days ago" +%F 2>/dev/null || date -v-"$1"d +%F; }
ago "$days" > "$PWF_OBSERVE_ROOT/skill-observations/last-review-date.txt"; due || fail "no review offered $days days after the last"
! PWF_REVIEW_DAYS=60 due || fail "PWF_REVIEW_DAYS=60 did not hold the offer back"
PWF_REVIEW_DAYS=abc due || fail "a non-numeric PWF_REVIEW_DAYS did not fall back to 7"
PWF_REVIEW_DAYS= due || fail "an empty PWF_REVIEW_DAYS did not fall back to 7"
ago $((days - 1)) > "$PWF_OBSERVE_ROOT/skill-observations/last-review-date.txt"; ! due || fail "review offered before $days days"

# A review that started and never completed is due; a completed one is not.
date +%F > "$PWF_OBSERVE_ROOT/skill-observations/last-review-date.txt"
echo "started $(date +%F)" > "$PWF_OBSERVE_ROOT/skill-observations/review-started.txt"
due || fail "a stopped review (review-started.txt not reading completed) was not offered"
echo "completed $(date +%F)" > "$PWF_OBSERVE_ROOT/skill-observations/review-started.txt"
! due || fail "a completed review was offered again"

# Open means any status but actioned, declined, superseded or parked, a missing status included (as skill-load.sh counts it).
export PWF_OBSERVE_ROOT="$T/h statusless"; bash "$S/init-workspace.sh" >/dev/null
printf -- '---\nid: 0001\ntitle: x\nskill: [ponytail]\n---\n' > "$PWF_OBSERVE_ROOT/skill-observations/observation-log/0001-x.md"
due || fail "an all-statusless log was not offered the review"
printf -- '---\nid: 0002\ntitle: y\nstatus: "open"\nskill: [ponytail]\n---\n' > "$PWF_OBSERVE_ROOT/skill-observations/observation-log/0002-y.md"
bash "$O" status | grep -q '^\[task-observer\] 2 open observations;' || fail "status did not count a statusless and a quoted open entry: $(bash "$O" status)"

# A non-entry .md in the log (a README with a status header) is not an open observation.
export PWF_OBSERVE_ROOT="$T/h readme"; mklog "$(date +%F)"
printf -- '---\nstatus: open\n---\n' > "$PWF_OBSERVE_ROOT/skill-observations/observation-log/README.md"
bash "$O" status | grep -q '^\[task-observer\] 1 open observations;' || fail "status counted README.md as an observation: $(bash "$O" status)"

# A relative root is no log.
export PWF_OBSERVE_ROOT=rel
[ -z "$(bash "$O" status)" ] || fail "status printed for a relative root"
[ "$(echo "$in" | bash "$O" skill claude)" = '{}' ] || fail "lookup for a relative root is not {}"
# A drive-letter root, either slash, passes every reading script's absolute-path guard (init-workspace.sh would create it, so it is left out).
for root in 'C:/obs' 'C:\obs'; do
  for cmd in "new-observation.sh x" session-start-scan.sh "skill-load.sh x"; do
    set -- $cmd; s=$1; shift
    out=$(cd "$T" && PWF_OBSERVE_ROOT="$root" bash "$S/$s" "$@" 2>&1) || true
    case $out in *init-workspace.sh*) ;; *) fail "$s did not pass the drive-letter root $root on to the log check: $out" ;; esac
  done
done
# Every closed status is closed for both the session-start count and the per-skill lookup.
export PWF_OBSERVE_ROOT="$T/h closed"; bash "$S/init-workspace.sh" >/dev/null
i=0; for st in open actioned declined superseded '"parked"'; do i=$((i+1))
  printf -- '---\nid: %04d\ntitle: t\nstatus: %s\nskill: [ponytail]\n---\n' "$i" "$st" > "$PWF_OBSERVE_ROOT/skill-observations/observation-log/000$i-t.md"
done
bash "$O" status | grep -q '^\[task-observer\] 1 open observations;' || fail "status counted a closed status as open: $(bash "$O" status)"
[ "$(bash "$S/skill-load.sh" ponytail | head -n 1)" = "ponytail: 1 open observations" ] || fail "skill-load.sh counted a closed status as open"
# A lookup that read nothing reports it instead of passing for "0 open".
(export PWF_OBSERVE_ROOT="$T/h broken"; bash "$S/init-workspace.sh" >/dev/null
  printf -- '\n---\nid: 99\nstatus: open\nskill: [ponytail]\n---\n' > "$PWF_OBSERVE_ROOT/skill-observations/observation-log/0099-bad.md"
  echo "$in" | bash "$O" skill claude | grep -q 'LOOKUP BROKEN') || fail "the Skill hook hid a broken lookup"
# Stop: once a session, a reply that mentions an observation with no observation file written since the session began is blocked.
touch -d 2001-01-01T00:00:00 "$PWF_OBSERVE_ROOT"/skill-observations/observation-log/*.md   # written before the session below began
tr="$T/transcript.jsonl"; echo '{"type":"user","timestamp":"2002-01-01T00:00:00.000Z"}' > "$tr"
stopin() { printf '{"session_id":"%s","transcript_path":"%s","stop_hook_active":%s,"last_assistant_message":"%s"}' "$1" "$tr" "${3:-false}" "$2"; }
said='Done.\n\nObservation for the task-observer log: a \"quoted\" gap.'
[ "$(stopin s1 "$said" true | bash "$O" stop claude)" = "" ] || fail "stop blocked inside its own continuation"
[ "$(stopin s1 'All tests pass.' | bash "$O" stop claude)" = "" ] || fail "stop blocked a reply that mentions no observation"
stopin s1 "$said" | bash "$O" stop claude | json '["decision"]' | grep -qx block || fail "stop did not block an observation that was never written"
[ "$(stopin s1 "$said" | bash "$O" stop claude)" = "" ] || fail "stop blocked twice in one session"
stopin s2 "$said" | bash "$O" stop | json '["followup_message"]' | grep -q 'new-observation.sh' || fail "cursor stop lacks the followup"
stopin s4 "$said" | bash "$O" stop claude | json '["reason"]' | grep -q 'with no shell, report it in your reply' || fail "stop reason lacks the read-only report-back (Without a shell)"
[ "$(stopin s1 "$said" | bash "$O" stop claude)" = "" ] || fail "another session's stop made the first one's stop block again"
[ -z "$(find "$PWF_OBSERVE_ROOT" -name '.stop-asked')" ] || fail "who-was-asked state sits in the log root, which observe-sync pushes"
asked="$XDG_CACHE_HOME/pwf-observe/stop-asked"; seq 1 150 | sed 's/^/old/' >> "$asked"
stopin s9 "$said" | bash "$O" stop claude >/dev/null
[ "$(wc -l < "$asked")" -le 100 ] && grep -qx s9 "$asked" || fail "the asked list grows without bound: $(wc -l < "$asked") lines"
# The stop reason's "discarded container" hint follows the sync state, as the status line does.
mkdir -p "$T/stopclone/.git"; hint="in full in your reply"
stopout() { stopin "$1" "$said" | env "${@:2}" bash "$O" stop claude; }   # <session> [VAR=value...]
has "$(stopout c1 CLAUDE_CODE_REMOTE=true PWF_OBSERVE_REMOTE=/x/y.git PWF_OBSERVE_CLONE="$T/stopnone")" "$hint"
lacks "$(stopout c2 CLAUDE_CODE_REMOTE=true PWF_OBSERVE_REMOTE=/x/y.git PWF_OBSERVE_CLONE="$T/stopclone")" "$hint"
out=$(stopout c3 CLAUDE_CODE_REMOTE=); has "$out" '"decision"'; lacks "$out" "$hint"
# A reply that only says none is pending, or counts the log, is not an unwritten observation; 0005's wording still is.
[ "$(stopin s4 'Done. I did not log any new observations; none is pending.' | bash "$O" stop claude)" = "" ] || fail "stop blocked a reply saying no observation is pending"
[ "$(stopin s5 'Zero new observations; 0 open observations left.' | bash "$O" stop claude)" = "" ] || fail "stop blocked a reply counting no observations"
[ "$(stopin s5b 'Done. Observations: none.' | bash "$O" stop claude)" = "" ] || fail "stop blocked a reply saying Observations: none"
for m in '2 new observations for the log: a; b' 'Observation log entry (not written): x'; do
  stopin "s-$m" "$m" | bash "$O" stop claude | json '["decision"]' | grep -qx block || fail "stop missed an unwritten observation: $m"
done
stopin s6 "$said" | bash "$O" stop claude | json '["decision"]' | grep -qx block || fail "stop no longer blocks an observation given only in the reply"
# A Windows transcript_path (backslashes, as JSON escapes them) still finds the transcript.
w="$T/win\\tr.jsonl"; mkdir -p "$T/win"; cp "$tr" "$w"   # on Windows the backslash is a folder
tr="${w//\\/\\\\}" stopin s7 "$said" | bash "$O" stop claude | json '["decision"]' | grep -qx block || fail "stop lost a backslashed transcript_path"
# A transcript with no timestamp is skipped, not an error.
echo '{"type":"user"}' > "$T/nots.jsonl"; keep_tr="$tr"; tr="$T/nots.jsonl"
stopin s10 "$said" | bash "$O" stop claude > "$T/nots.out" || fail "stop failed on a transcript with no timestamp"
[ ! -s "$T/nots.out" ] || fail "stop answered a transcript with no timestamp: $(cat "$T/nots.out")"
tr="$keep_tr"
touch "$PWF_OBSERVE_ROOT/skill-observations/observation-log/0009-new.md"
[ "$(stopin s3 "$said" | bash "$O" stop claude)" = "" ] || fail "stop blocked although an observation file was written this session"
# Entries resolved before today move to archive/; one resolved today stays.
export PWF_OBSERVE_ROOT="$T/obs root"
log="$d/observation-log"
p3=$(bash "$S/new-observation.sh" old-done)
printf -- '---\nid: %s\ntitle: old\nstatus: actioned\nresolved: 2020-01-01\nsiblings_checked: "none"\n---\n' "$(basename "$p3" | cut -c1-4)" > "$p3"
p4=$(bash "$S/new-observation.sh" done-today)
printf -- '---\nid: %s\ntitle: today\nstatus: actioned\nresolved: %s\nsiblings_checked: "none"\n---\n' "$(basename "$p4" | cut -c1-4)" "$(date +%F)" > "$p4"
bash "$S/new-observation.sh" after-sweep >/dev/null
[ -f "$log/archive/$(basename "$p3")" ] && [ ! -e "$p3" ] && [ -f "$p4" ] || fail "archive sweep"
# new-observation.sh <slug> - writes the whole file from stdin, fills id:, and refuses a body that would fail the skill's Check.
export PWF_OBSERVE_ROOT="$T/stdin root"; bash "$S/init-workspace.sh" >/dev/null
L2="$PWF_OBSERVE_ROOT/skill-observations/observation-log"
fm='---\nid: 0\ntitle: t\nstatus: open\nskill: [x]\nsiblings_checked: "none"\n---\n'
p3=$(printf -- "$fm"'\nid: keep\n---\n**Issue:** i\n' | bash "$S/new-observation.sh" from-stdin -) || fail "new-observation.sh - refused a valid body"
[ "$(sed -n 2p "$p3")" = "id: 0001" ] && grep -qx 'id: keep' "$p3" && grep -qx '\*\*Issue:\*\* i' "$p3" || fail "stdin body not written with its id: $(cat "$p3")"
n=$(ls "$L2" | wc -l)
for bad in 'id: 0\nstatus: open\nsiblings_checked: "x"\n---\n' '---\nid: 0\nsiblings_checked: "x"\n---\n' '---\nid: 0\nstatus: open\nsiblings_checked: ""\n---\n' '---\nstatus: open\nsiblings_checked: "x"\n---\n'; do
  if printf -- "$bad" | bash "$S/new-observation.sh" bad-body - >/dev/null 2>&1; then fail "accepted a bad body: $bad"; fi
done
[ "$(ls "$L2" | wc -l)" = "$n" ] || fail "a refused body still created a file"
# resolve-observation.sh closes an entry: only its frontmatter's status, resolved and resolution change.
p4=$(printf -- '---\nid: 0\ntitle: t\nstatus: open\nskill: [x]\nsiblings_checked: "none"\nresolved:\nresolution:\n---\nstatus: open\n' | bash "$S/new-observation.sh" resolve-me -)
id4=$(basename "$p4" | cut -c1-4)
bash "$S/resolve-observation.sh" "$id4" actioned 'done in `x`, see "y" \ $(echo hi)' >/dev/null || fail "resolve-observation.sh refused a valid close"
grep -qx 'status: actioned' "$p4" && grep -qx "resolved: $(date +%F)" "$p4" || fail "status or resolved not set: $(cat "$p4")"
grep -qxF 'resolution: "done in `x`, see \"y\" \\ $(echo hi)"' "$p4" || fail "resolution not stored literally: $(grep resolution "$p4")"
[ "$(grep -c '^status: open' "$p4")" = 1 ] || fail "the body's status: line was changed"
bash "$S/session-start-scan.sh" | grep -q "$(basename "$p4") | status: actioned" || fail "the scan does not read the closed entry as actioned"
p5=$(printf -- '---\nid: 0\ntitle: t\nstatus: open\nskill: [x]\nsiblings_checked: "none"\n---\n' | bash "$S/new-observation.sh" crlf-entry -); sed 's/$/\r/' "$p5" > "$p5.t" && mv "$p5.t" "$p5"
bash "$S/resolve-observation.sh" "$(basename "$p5" | cut -c1-4)" declined "not worth it" >/dev/null || fail "a CRLF entry was refused"
bash "$S/session-start-scan.sh" | grep -q "$(basename "$p5") | status: declined" || fail "a closed CRLF entry does not scan as declined"
# Two files sharing an id: the scan names them, and a file name closes just that one.
D1="$T/dup root"; PWF_OBSERVE_ROOT="$D1" bash "$S/init-workspace.sh" >/dev/null; L="$D1/skill-observations/observation-log"
printf -- '---\nid: 0001\nstatus: open\nskill: [x]\nsiblings_checked: "none"\n---\n' > "$L/0001-a.md"; cp "$L/0001-a.md" "$L/0001-b.md"
has "$(PWF_OBSERVE_ROOT="$D1" bash "$S/session-start-scan.sh")" "NOTE: duplicate id 0001: 0001-a.md 0001-b.md"
PWF_OBSERVE_ROOT="$D1" bash "$S/resolve-observation.sh" 0001-a.md actioned x >/dev/null || fail "resolve-observation.sh refused a file name"
grep -qx 'status: actioned' "$L/0001-a.md" && grep -qx 'status: open' "$L/0001-b.md" || fail "a file name did not select just that file"
sum=$(cksum < "$p4")
for args in "$id4 done x" "$id4 actioned ''" "99 actioned x" "$id4 declined again"; do
  eval "set -- $args"; if bash "$S/resolve-observation.sh" "$@" >/dev/null 2>&1; then fail "resolve-observation.sh accepted: $args"; fi
done
if bash "$S/resolve-observation.sh" "$id4" actioned "$(printf 'a\nb')" >/dev/null 2>&1; then fail "accepted a resolution with a newline"; fi
[ "$(cksum < "$p4")" = "$sum" ] || fail "a refused close changed the file"
for b in '' '---\nid: 1\nstatus: open\n'; do
  p6=$(bash "$S/new-observation.sh" no-close); printf -- "$b" > "$p6"; s6=$(cksum < "$p6")
  if bash "$S/resolve-observation.sh" "$(basename "$p6" | cut -c1-4)" actioned x >/dev/null 2>&1; then fail "closed an entry with no closed frontmatter: '$b'"; fi
  [ "$(cksum < "$p6")" = "$s6" ] || fail "a refused close changed an unclosed entry"
done
# checkpoint.sh appends one dated line, in skill-load.sh's date format.
bash "$S/checkpoint.sh" || fail "checkpoint.sh failed"
tail -n 1 "$PWF_OBSERVE_ROOT/skill-observations/checkpoints.log" | grep -qE '^[0-9]{4}-[0-9]{2}-[0-9]{2} [0-9]{2}:[0-9]{2} no observations$' || fail "checkpoint line: $(tail -n 1 "$PWF_OBSERVE_ROOT/skill-observations/checkpoints.log")"
bash "$S/checkpoint.sh" "$(printf 'a\nb')"; tail -n 1 "$PWF_OBSERVE_ROOT/skill-observations/checkpoints.log" | grep -q ' a b$' || fail "a note's line break was not flattened"
PWF_OBSERVE_ROOT="$T/no log here" refuses bash "$S/checkpoint.sh"
[ ! -e "$T/no log here" ] || fail "checkpoint.sh created a log root"
# A relative root is refused with exit 2 by every script; a quoted status reads like a bare one; a root with a space works end to end.
for c in "init-workspace.sh" "checkpoint.sh" "new-observation.sh slug" "resolve-observation.sh 1 declined x" "session-start-scan.sh" "skill-load.sh x"; do
  PWF_OBSERVE_ROOT=rel exits 2 bash "$S/${c%% *}" ${c#"${c%% *}"}
done
export PWF_OBSERVE_ROOT="$T/quoted root"; bash "$S/init-workspace.sh" >/dev/null && bash "$S/checkpoint.sh" || fail "init-workspace.sh or checkpoint.sh failed under a root with a space"
Q="$PWF_OBSERVE_ROOT/skill-observations/observation-log"
printf -- '---\nid: 1\ntitle: q\nstatus: "actioned"\nskill: [x]\nresolved: 2020-01-01\n---\n' > "$Q/0001-q.md"
err=$(bash "$S/resolve-observation.sh" 1 declined x 2>&1) && fail "resolve-observation.sh re-resolved a quoted actioned entry"
has "$err" "is already actioned" || fail "the refusal did not say the entry is already actioned: $err"
bash "$S/new-observation.sh" after-q >/dev/null; [ -e "$Q/archive/0001-q.md" ] || fail "a quoted status: \"actioned\" entry was not archived"
# CRLF entries: archived once resolved, and counted by the skill lookup.
export PWF_OBSERVE_ROOT="$T/crlf root"; bash "$S/init-workspace.sh" >/dev/null
C="$PWF_OBSERVE_ROOT/skill-observations/observation-log"
printf -- '---\r\nid: 1\r\ntitle: c\r\nstatus: actioned\r\nskill: [terse]\r\nresolved: 2020-01-01\r\n---\r\n' > "$C/0001-c.md"
printf -- '---\r\nid: 2\r\ntitle: d\r\nstatus: open\r\nskill: [terse]\r\n---\r\n' > "$C/0002-d.md"
[ "$(bash "$S/skill-load.sh" terse | head -n 1)" = "terse: 1 open observations" ] || fail "a CRLF skill: [terse] entry was not counted"
bash "$S/new-observation.sh" after-crlf >/dev/null; [ -e "$C/archive/0001-c.md" ] || fail "a CRLF resolved entry was not archived"
# A qualified skill: entry matches only its own name; a bare one matches any qualifier.
export PWF_OBSERVE_ROOT="$T/qual root"; bash "$S/init-workspace.sh" >/dev/null
Q2="$PWF_OBSERVE_ROOT/skill-observations/observation-log"
printf -- '---\nid: 1\ntitle: q\nstatus: open\nskill: ["engineering:code-review"]\n---\n' > "$Q2/0001-q.md"
[ "$(bash "$S/skill-load.sh" code-review | head -n 1)" = "code-review: 0 open observations" ] || fail "a qualified entry matched the bare name"
[ "$(bash "$S/skill-load.sh" engineering:code-review | head -n 1)" = "engineering:code-review: 1 open observations" ] || fail "a qualified entry missed its own name"
printf -- '---\nid: 2\ntitle: b\nstatus: open\nskill: [code-review]\n---\n' > "$Q2/0002-b.md"
[ "$(bash "$S/skill-load.sh" code-review | head -n 1)" = "code-review: 1 open observations" ] || fail "a bare entry missed the bare name"
[ "$(bash "$S/skill-load.sh" engineering:code-review | head -n 1)" = "engineering:code-review: 2 open observations" ] || fail "a bare entry missed a qualified lookup"
# A YAML-empty siblings_checked is refused like a missing one.
for v in "''" '# todo' '""   # x'; do
  exits 1 bash -c 'printf -- "---\nid: 0\nstatus: open\nsiblings_checked: %s\n---\n" "$1" | bash "$2" y -' _ "$v" "$S/new-observation.sh"; has "$out" "BODY REFUSED"
done
# The scan shows a block-list skill: and, with --full, each entry's file name before its header.
printf -- '---\nid: 0\ntitle: bl\nstatus: open\nskill:\n  - terse\n---\n' > "$Q2/0003-bl.md"
bash "$S/session-start-scan.sh" | grep -q '^0003-bl.md .*skill: .*terse' || fail "the scan hid a block-list skill:"
bash "$S/session-start-scan.sh" --full | grep -qxF '# 0003-bl.md' || fail "--full did not name the entry's file"
# A floor-write failure is a NOTE: the entry exists, so the exit is 0 and the path is printed.
export PWF_OBSERVE_ROOT="$T/floor root"; bash "$S/init-workspace.sh" >/dev/null
F2="$PWF_OBSERVE_ROOT/skill-observations/observation-log"
rm -f "$F2/archive/.id-floor"; mkdir "$F2/archive/.id-floor"
exits 0 bash "$S/new-observation.sh" y; has "$out" "0001-y.md"; has "$out" "NOTE:"
# A status: that is empty once its # comment is stripped is refused like a missing one (S13).
export PWF_OBSERVE_ROOT="$T/status root"; bash "$S/init-workspace.sh" >/dev/null
exits 1 bash -c 'printf -- "---\nid: 0\nstatus: # note\nsiblings_checked: x\n---\n" | bash "$1" y -' _ "$S/new-observation.sh"; has "$out" "BODY REFUSED"
# A quoted empty status: "" reads as empty too (the scan's fm_status strips the quotes), so it is refused as well.
exits 1 bash -c 'printf -- "---\nid: 0\nstatus: \"\"\nsiblings_checked: x\n---\n" | bash "$1" y -' _ "$S/new-observation.sh"; has "$out" "no status: value"
# Two open files share an id: resolve-observation.sh asks for the file name (T12).
export PWF_OBSERVE_ROOT="$T/dup root"; bash "$S/init-workspace.sh" >/dev/null
for x in a b; do printf -- '---\nid: 7\ntitle: t\nstatus: open\nskill: [x]\n---\n' > "$PWF_OBSERVE_ROOT/skill-observations/observation-log/0007-$x.md"; done
exits 1 bash "$S/resolve-observation.sh" 0007 actioned note; has "$out" "pass the file name instead"
echo PASS
