#!/usr/bin/env bash
# Hooks find a plan created the skill's default way: <paths.planning>/<date>-<slug>/ via init-session.sh.
# All three hooks pick the same plan: a broken PLAN_ID or PWF_PLAN_ROOT selects none, a valid absolute pin its root plan.
. "$(dirname "$0")/lib.bash"
T=$(mktemp -d "$TMP/XXXXXX"); cd "$T"; git init -q
bash "$ROOT/skills/planning-with-files/scripts/init-session.sh" "Demo Task" >/dev/null 2>&1
[ ! -f task_plan.md ] && ls "$PLANNING"/*/task_plan.md >/dev/null || fail "a named plan must live only in $PLANNING/<slug>/, not at the root"
bash "$ROOT/hooks/plan-inject.sh" | grep -q "ACTIVE PLAN"
PWF_REMIND_MINUTES=0 bash "$ROOT/hooks/post-tool-use.sh" claude </dev/null | grep -q additionalContext
# No reminder for an edit to a plan file, or while progress.md was just updated.
[ "$(echo '{"tool_input":{"file_path":"x/progress.md"}}' | PWF_REMIND_MINUTES=0 bash "$ROOT/hooks/post-tool-use.sh" claude)" = "{}" ]
[ "$(echo '{"tool_input":{"file_path":"src/a.py"}}' | bash "$ROOT/hooks/post-tool-use.sh" claude)" = "{}" ]
[ "$(echo '{"tool_input":{"file_path":"README.md","new_string":"see progress.md"}}' | PWF_REMIND_MINUTES=0 bash "$ROOT/hooks/post-tool-use.sh" claude)" != "{}" ]
[ "$(echo '{"tool_input":{"file_path":"docs/old-progress.md"}}' | PWF_REMIND_MINUTES=0 bash "$ROOT/hooks/post-tool-use.sh" claude)" != "{}" ]
# A Windows path (backslashes, as JSON escapes them) to the plan file is still the plan file; to old-progress.md it is not.
out=$(printf '%s\n' '{"tool_input":{"file_path":"C:\\Users\\me\\proj\\progress.md"}}' | PWF_REMIND_MINUTES=0 bash "$ROOT/hooks/post-tool-use.sh" claude)
[ "$out" = "{}" ] || fail "edit to a Windows-path progress.md still reminds: $out"
out=$(printf '%s\n' '{"tool_input":{"file_path":"C:\\Users\\me\\old-progress.md"}}' | PWF_REMIND_MINUTES=0 bash "$ROOT/hooks/post-tool-use.sh" claude)
[ "$out" != "{}" ] || fail "edit to a Windows-path old-progress.md was treated as the plan file"
# The session-start injection is the compact summary unless PWF_INJECT=full.
[ "$(bash "$ROOT/hooks/plan-inject.sh" | wc -c)" -lt "$(PWF_INJECT=full bash "$ROOT/hooks/plan-inject.sh" | wc -c)" ]
# PLANNING_DISABLED=1 turns every planning hook off, each with its no-plan reply (checked before a stop blocks once).
a=$(PLANNING_DISABLED=1 bash "$ROOT/hooks/plan-inject.sh"); b=$(PLANNING_DISABLED=1 bash "$ROOT/hooks/session-start.sh")
c=$(PLANNING_DISABLED=1 PWF_REMIND_MINUTES=0 bash "$ROOT/hooks/post-tool-use.sh" claude </dev/null); d=$(echo '{}' | PLANNING_DISABLED=1 bash "$ROOT/hooks/stop.sh" claude)
[ "$a|$b|$c|$d" = '|{}|{}|' ] || fail "PLANNING_DISABLED=1 left a planning hook on: $a|$b|$c|$d"
echo '{}' | bash "$ROOT/hooks/stop.sh" claude | grep -q '"decision": "block"'
P="$ROOT/skills/planning-with-files/scripts"

R=$(mktemp -d "$TMP/XXXXXX"); printf '### Phase 1\n**Status:** in_progress\n' > "$R/task_plan.md"; cd "$R"
selected() {
  echo '{}' | env "$@" bash "$ROOT/hooks/stop.sh" claude
  env "$@" bash "$ROOT/hooks/post-tool-use.sh" claude </dev/null
  env "$@" bash "$ROOT/hooks/plan-inject.sh"
}
for pin in PLAN_ID=typo PWF_PLAN_ROOT=/nonexistent PWF_PLAN_ROOT=.; do
  out=$(selected "$pin")
  case "$out" in *decision*|*additionalContext*|*"ACTIVE PLAN"*) fail "$pin selected a plan: $out" ;; esac
done
cd "$(mktemp -d "$TMP/XXXXXX")"
out=$(selected PWF_PLAN_ROOT="$R")
for want in '"decision": "block"' additionalContext "ACTIVE PLAN"; do
  case "$out" in *"$want"*) ;; *) fail "pinned root plan missing $want: $out" ;; esac
done

# SessionStart refuses an autonomous plan that is unattested or changed since it was attested.
A=$(mktemp -d "$TMP/with space.XXXXXX"); cd "$A"; git init -q
bash "$P/init-session.sh" --autonomous "Auto" >/dev/null 2>&1
start() { bash "$ROOT/hooks/plan-inject.sh"; }
has "$(start)" "ACTIVE PLAN"
echo "edit" >> "$PLANNING"/*/task_plan.md
out=$(start); has "$out" "PLAN TAMPERED"; lacks "$out" "ACTIVE PLAN"
sh "$P/attest-plan.sh" >/dev/null; has "$(start)" "ACTIVE PLAN"
rm "$PLANNING"/*/.attestation
out=$(start); has "$out" "not attested"; lacks "$out" "ACTIVE PLAN"
# A project-root .mode makes a plain plan autonomous, so it needs an attestation too.
B=$(mktemp -d "$TMP/with space.XXXXXX"); cd "$B"; git init -q
bash "$P/init-session.sh" "Plain" >/dev/null 2>&1
has "$(start)" "ACTIVE PLAN"
echo autonomous > .mode
out=$(start); has "$out" "not attested"; lacks "$out" "ACTIVE PLAN"
# A gated plan's Stop runs the completion gate: it alone decides (block, loop guard, one block per ledger change).
G=$(mktemp -d "$TMP/XXXXXX"); cd "$G"; git init -q
bash "$P/init-session.sh" --gated "Gate" >/dev/null 2>&1
stop() { echo "$1" | bash "$ROOT/hooks/stop.sh" ${2:+"$2"}; }
out=$(stop '{}' claude); has "$out" '"decision":"block"'; has "$out" "Gated plan incomplete"; lacks "$out" "Task incomplete"
[ -z "$(stop '{"stop_hook_active": true}' claude)" ] || fail "gate ignored stop_hook_active"
out=$(stop '{}' claude); lacks "$out" "Task incomplete"; [ -z "$out" ] || fail "gate re-blocked with no ledger change: $out"
# A changed plan would re-arm the plain stall guard, so the gate's stall guard alone decides: still silent.
echo "edit" >> "$PLANNING"/*/task_plan.md
out=$(stop '{}' claude); [ -z "$out" ] || fail "plain stall guard blocked a gated plan: $out"
echo 0 > "$PLANNING"/*/.stop_blocks
out=$(stop '{}'); case "$out" in '{"followup_message":'*) ;; *) fail "Cursor gate reply: $out" ;; esac; has "$out" "Gated plan incomplete"
# A worker's ledger line re-arms the gate, a stop_hook_active of false is no loop whatever else is true, and the
# block cap (PWF_GATE_CAP) lets the stop through: two blocks so far, so a cap of 2 allows it and 3 does not.
sh "$P/ledger-append.sh" progress x >/dev/null
has "$(stop '{"stop_hook_active": false, "x": true}' claude)" '"decision":"block"'
sh "$P/ledger-append.sh" progress y >/dev/null
out=$(echo '{}' | PWF_GATE_CAP=2 bash "$ROOT/hooks/stop.sh" claude); [ -z "$out" ] || fail "the gate blocked past PWF_GATE_CAP: $out"
has "$(echo '{}' | PWF_GATE_CAP=3 bash "$ROOT/hooks/stop.sh" claude)" '"decision":"block"'
# plan-doctor runs the plugin's own SessionStart hook, found beside the skill even through a Cursor-style symlink.
D=$(mktemp -d "$TMP/with space.XXXXXX"); cd "$D"; git init -q
bash "$P/init-session.sh" "Doc" >/dev/null 2>&1
ln -s "$ROOT/skills/planning-with-files" "$TMP/linked"
for doctor in "$P" "$TMP/linked/scripts"; do
  out=$(sh "$doctor/plan-doctor.sh"); has "$out" "emits plan context"
done
# A skill copied without its hooks/ says so.
cp -r "$ROOT/skills/planning-with-files" "$TMP/lone"
has "$(sh "$TMP/lone/scripts/plan-doctor.sh")" "hooks/ not found beside this skill"
# A tampered autonomous plan is reported with the way out.
E=$(mktemp -d "$TMP/with space.XXXXXX"); cd "$E"; git init -q
bash "$P/init-session.sh" --autonomous "Auto" >/dev/null 2>&1
echo "edit" >> "$PLANNING"/*/task_plan.md
has "$(sh "$P/plan-doctor.sh")" "re-approve"
cd "$(mktemp -d "$TMP/XXXXXX")"
PWF_PLAN_ROOT="$R" sh "$P/phase-status.sh" 1 complete
grep -q '^\*\*Status:\*\* complete' "$R/task_plan.md"
# Each lock case waits out the lock timeout, so the three run side by side on copies of the plan: a lock left by a
# dead phase-status run is taken over; a live owner's lock is not; another waiter mid-reclaim (.reclaim held) wins,
# so this run must not also take the lock.
R2=$(mktemp -d "$TMP/XXXXXX"); R3=$(mktemp -d "$TMP/XXXXXX"); cp "$R/task_plan.md" "$R2/"; cp "$R/task_plan.md" "$R3/"
for r in "$R" "$R2" "$R3"; do mkdir -p "$r/.pwf-locks/phase-status.lock"; echo phase-status-999999-0 > "$r/.pwf-locks/phase-status.lock/.owner"; done
echo "phase-status-$$-0" > "$R2/.pwf-locks/phase-status.lock/.owner"; mkdir "$R3/.pwf-locks/phase-status.lock/.reclaim"
(PWF_PLAN_ROOT="$R" sh "$P/phase-status.sh" 1 complete >/dev/null || fail "phase-status did not reclaim a dead run's lock") & dead=$!
(rc=0; err=$(PWF_PLAN_ROOT="$R2" sh "$P/phase-status.sh" 1 complete 2>&1) || rc=$?
  [ "$rc" = 75 ] && has "$err" ".owner" || fail "a live owner's lock gave rc $rc: $err") & live=$!
rc=0; PWF_PLAN_ROOT="$R3" sh "$P/phase-status.sh" 1 complete 2>/dev/null || rc=$?
[ "$rc" = 75 ] || fail "phase-status reclaimed a lock another waiter was reclaiming (rc $rc)"
wait "$dead"; wait "$live"
rm -rf "$R/.pwf-locks"
PWF_PLAN_ROOT="$R" sh "$P/ledger-append.sh" note "pinned" && [ -s "$R/ledger-main.jsonl" ] || fail "a pinned root plan got no ledger line"
python3 -I -c 'import json,sys; [json.loads(l) for l in open(sys.argv[1])]' "$R/ledger-main.jsonl"
PWF_PLAN_ROOT="$R" sh "$P/attest-plan.sh" >/dev/null && [ -f "$R/.plan-attestation" ] || fail "a pinned root plan is not attested in .plan-attestation"
# A root plan has one attestation, pinned or not: re-attesting from its folder unlocks the pinned session.
echo autonomous > "$R/.mode"; echo "edit" >> "$R/task_plan.md"; (cd "$R" && sh "$P/attest-plan.sh" >/dev/null)
has "$(PWF_PLAN_ROOT="$R" bash "$ROOT/hooks/plan-inject.sh")" "ACTIVE PLAN"
has "$(PWF_PLAN_ROOT="$R" sh "$P/plan-doctor.sh")" "attestation present: $R/.plan-attestation"
# phase-status edits only the named phase, and refuses bad input and ambiguity.
S=$(mktemp -d "$TMP/with space.XXXXXX"); cd "$S"; git init -q
bash "$P/init-session.sh" "Edit" >/dev/null 2>&1
sh "$P/phase-status.sh" 2 in_progress
[ "$(grep -c '\*\*Status:\*\* in_progress' "$PLANNING"/*/task_plan.md)" = 2 ]
refuses sh "$P/phase-status.sh" 9 complete
refuses sh "$P/phase-status.sh" 1 done
bash "$P/init-session.sh" "Other" >/dev/null 2>&1
printf '### Phase 1\n**Status:** pending\n' > task_plan.md
refuses sh "$P/phase-status.sh" 1 complete
grep -q 'pending' task_plan.md
# A mistyped PLAN_ID attests nothing, even beside the one plan it could fall back to (it once locked that plan and exited 0).
cd "$(mktemp -d "$TMP/XXXXXX")"; git init -q; bash "$P/init-session.sh" "Only" >/dev/null 2>&1
rc=0; err=$(PLAN_ID=typo sh "$P/attest-plan.sh" 2>&1) || rc=$?
[ "$rc" != 0 ] && has "$err" "PLAN_ID=typo" && [ -z "$(find . -name '*attestation')" ] || fail "a mistyped PLAN_ID attested a plan (exit $rc): $err"
echo PASS
