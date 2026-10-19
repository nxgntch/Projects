#!/usr/bin/env bash
# Hooks find a plan created the skill's default way: .planning/<date>-<slug>/ via init-session.sh.
# All three hooks pick the same plan: a broken PLAN_ID or PWF_PLAN_ROOT selects none, a valid absolute pin its root plan.
set -e
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
TMP=$(mktemp -d); trap 'rm -rf "$TMP"' EXIT
export XDG_CACHE_HOME="$TMP/cache"  # stop.sh stall-guard state
T=$(mktemp -d "$TMP/XXXXXX"); cd "$T"; git init -q
bash "$ROOT/skills/planning-with-files/scripts/init-session.sh" "Demo Task" >/dev/null 2>&1
[ ! -f task_plan.md ] && ls .planning/*/task_plan.md >/dev/null || { echo "FAIL: a named plan must live only in .planning/<slug>/, not at the root"; exit 1; }
bash "$ROOT/hooks/plan-inject.sh" | grep -q "ACTIVE PLAN"
PWF_REMIND_MINUTES=0 bash "$ROOT/hooks/post-tool-use.sh" claude </dev/null | grep -q additionalContext
# No reminder for an edit to a plan file, or while progress.md was just updated.
[ "$(echo '{"tool_input":{"file_path":"x/progress.md"}}' | PWF_REMIND_MINUTES=0 bash "$ROOT/hooks/post-tool-use.sh" claude)" = "{}" ]
[ "$(echo '{"tool_input":{"file_path":"src/a.py"}}' | bash "$ROOT/hooks/post-tool-use.sh" claude)" = "{}" ]
[ "$(echo '{"tool_input":{"file_path":"README.md","new_string":"see progress.md"}}' | PWF_REMIND_MINUTES=0 bash "$ROOT/hooks/post-tool-use.sh" claude)" != "{}" ]
[ "$(echo '{"tool_input":{"file_path":"docs/old-progress.md"}}' | PWF_REMIND_MINUTES=0 bash "$ROOT/hooks/post-tool-use.sh" claude)" != "{}" ]
# A Windows path (backslashes, as JSON escapes them) to the plan file is still the plan file; to old-progress.md it is not.
out=$(printf '%s\n' '{"tool_input":{"file_path":"C:\\Users\\me\\proj\\progress.md"}}' | PWF_REMIND_MINUTES=0 bash "$ROOT/hooks/post-tool-use.sh" claude)
[ "$out" = "{}" ] || { echo "FAIL: edit to a Windows-path progress.md still reminds: $out"; exit 1; }
out=$(printf '%s\n' '{"tool_input":{"file_path":"C:\\Users\\me\\old-progress.md"}}' | PWF_REMIND_MINUTES=0 bash "$ROOT/hooks/post-tool-use.sh" claude)
[ "$out" != "{}" ] || { echo "FAIL: edit to a Windows-path old-progress.md was treated as the plan file"; exit 1; }
# The session-start injection is the compact summary unless PWF_INJECT=full.
[ "$(bash "$ROOT/hooks/plan-inject.sh" | wc -c)" -lt "$(PWF_INJECT=full bash "$ROOT/hooks/plan-inject.sh" | wc -c)" ]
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
  case "$out" in *decision*|*additionalContext*|*"ACTIVE PLAN"*) echo "FAIL: $pin selected a plan: $out"; exit 1 ;; esac
done
cd "$(mktemp -d "$TMP/XXXXXX")"
out=$(selected PWF_PLAN_ROOT="$R")
for want in '"decision": "block"' additionalContext "ACTIVE PLAN"; do
  case "$out" in *"$want"*) ;; *) echo "FAIL: pinned root plan missing $want: $out"; exit 1 ;; esac
done

# SessionStart refuses an autonomous plan that is unattested or changed since it was attested.
A=$(mktemp -d "$TMP/with space.XXXXXX"); cd "$A"; git init -q
bash "$P/init-session.sh" --autonomous "Auto" >/dev/null 2>&1
start() { bash "$ROOT/hooks/plan-inject.sh"; }
has() { case "$1" in *"$2"*) ;; *) echo "FAIL: want '$2' in: $1"; exit 1 ;; esac; }
lacks() { case "$1" in *"$2"*) echo "FAIL: unwanted '$2' in: $1"; exit 1 ;; esac; }
has "$(start)" "ACTIVE PLAN"
echo "edit" >> .planning/*/task_plan.md
out=$(start); has "$out" "PLAN TAMPERED"; lacks "$out" "ACTIVE PLAN"
sh "$P/attest-plan.sh" >/dev/null; has "$(start)" "ACTIVE PLAN"
rm .planning/*/.attestation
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
[ -z "$(stop '{"stop_hook_active": true}' claude)" ] || { echo "FAIL: gate ignored stop_hook_active"; exit 1; }
out=$(stop '{}' claude); lacks "$out" "Task incomplete"; [ -z "$out" ] || { echo "FAIL: gate re-blocked with no ledger change: $out"; exit 1; }
# A changed plan would re-arm the plain stall guard, so the gate's stall guard alone decides: still silent.
echo "edit" >> .planning/*/task_plan.md
out=$(stop '{}' claude); [ -z "$out" ] || { echo "FAIL: plain stall guard blocked a gated plan: $out"; exit 1; }
echo 0 > .planning/*/.stop_blocks
out=$(stop '{}'); case "$out" in '{"followup_message":'*) ;; *) echo "FAIL: Cursor gate reply: $out"; exit 1 ;; esac; has "$out" "Gated plan incomplete"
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
echo "edit" >> .planning/*/task_plan.md
has "$(sh "$P/plan-doctor.sh")" "re-approve"
cd "$(mktemp -d "$TMP/XXXXXX")"
PWF_PLAN_ROOT="$R" sh "$P/phase-status.sh" 1 complete
grep -q '^\*\*Status:\*\* complete' "$R/task_plan.md"
# A lock left by a dead phase-status run is taken over; a live owner's lock is not.
mkdir -p "$R/.pwf-locks/phase-status.lock"; echo phase-status-999999-0 > "$R/.pwf-locks/phase-status.lock/.owner"
PWF_PLAN_ROOT="$R" sh "$P/phase-status.sh" 1 complete || { echo "FAIL: phase-status did not reclaim a dead run's lock"; exit 1; }
mkdir -p "$R/.pwf-locks/phase-status.lock"; echo "phase-status-$$-0" > "$R/.pwf-locks/phase-status.lock/.owner"
rc=0; err=$(PWF_PLAN_ROOT="$R" sh "$P/phase-status.sh" 1 complete 2>&1) || rc=$?
[ "$rc" = 75 ] && has "$err" ".owner" || { echo "FAIL: a live owner's lock gave rc $rc: $err"; exit 1; }
# Another waiter mid-reclaim (.reclaim held) wins: this run must not also take the lock.
mkdir -p "$R/.pwf-locks/phase-status.lock/.reclaim"; echo phase-status-999999-0 > "$R/.pwf-locks/phase-status.lock/.owner"
rc=0; PWF_PLAN_ROOT="$R" sh "$P/phase-status.sh" 1 complete 2>/dev/null || rc=$?
[ "$rc" = 75 ] || { echo "FAIL: phase-status reclaimed a lock another waiter was reclaiming (rc $rc)"; exit 1; }
rm -rf "$R/.pwf-locks"
PWF_PLAN_ROOT="$R" sh "$P/ledger-append.sh" note "pinned" && [ -s "$R/ledger-main.jsonl" ]
python3 -I -c 'import json,sys; [json.loads(l) for l in open(sys.argv[1])]' "$R/ledger-main.jsonl"
PWF_PLAN_ROOT="$R" sh "$P/attest-plan.sh" >/dev/null && [ -f "$R/.plan-attestation" ] || { echo "FAIL: a pinned root plan is not attested in .plan-attestation"; exit 1; }
# A root plan has one attestation, pinned or not: re-attesting from its folder unlocks the pinned session.
echo autonomous > "$R/.mode"; echo "edit" >> "$R/task_plan.md"; (cd "$R" && sh "$P/attest-plan.sh" >/dev/null)
has "$(PWF_PLAN_ROOT="$R" bash "$ROOT/hooks/plan-inject.sh")" "ACTIVE PLAN"
has "$(PWF_PLAN_ROOT="$R" sh "$P/plan-doctor.sh")" "attestation present: $R/.plan-attestation"
# phase-status edits only the named phase, and refuses bad input and ambiguity.
# (`! cmd` never trips set -e, so refusals use this helper.)
refuses() { if "$@" 2>/dev/null; then echo "FAIL: accepted: $*"; exit 1; fi; }
S=$(mktemp -d "$TMP/with space.XXXXXX"); cd "$S"; git init -q
bash "$P/init-session.sh" "Edit" >/dev/null 2>&1
sh "$P/phase-status.sh" 2 in_progress
[ "$(grep -c '\*\*Status:\*\* in_progress' .planning/*/task_plan.md)" = 2 ]
refuses sh "$P/phase-status.sh" 9 complete
refuses sh "$P/phase-status.sh" 1 done
bash "$P/init-session.sh" "Other" >/dev/null 2>&1
printf '### Phase 1\n**Status:** pending\n' > task_plan.md
refuses sh "$P/phase-status.sh" 1 complete
grep -q 'pending' task_plan.md
echo PASS
