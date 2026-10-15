#!/usr/bin/env bash
# Hooks find a plan created the skill's default way: .planning/<date>-<slug>/ via init-session.sh.
# All three hooks pick the same plan: a broken PLAN_ID or PWF_PLAN_ROOT selects none, a valid absolute pin its root plan.
set -e
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
TMP=$(mktemp -d); trap 'rm -rf "$TMP"' EXIT
export XDG_CACHE_HOME="$TMP/cache"  # stop.sh stall-guard state
T=$(mktemp -d "$TMP/XXXXXX"); cd "$T"; git init -q
bash "$ROOT/skills/planning-with-files/scripts/init-session.sh" "Demo Task" >/dev/null 2>&1
[ ! -f task_plan.md ] && ls .planning/*/task_plan.md >/dev/null
bash "$ROOT/hooks/user-prompt-submit.sh" | grep -q "ACTIVE PLAN"
PWF_REMIND_MINUTES=0 bash "$ROOT/hooks/post-tool-use.sh" claude </dev/null | grep -q additionalContext
# No reminder for an edit to a plan file, or while progress.md was just updated.
[ "$(echo '{"tool_input":{"file_path":"x/progress.md"}}' | PWF_REMIND_MINUTES=0 bash "$ROOT/hooks/post-tool-use.sh" claude)" = "{}" ]
[ "$(echo '{"tool_input":{"file_path":"src/a.py"}}' | bash "$ROOT/hooks/post-tool-use.sh" claude)" = "{}" ]
# The session-start injection is the compact summary unless PWF_INJECT=full.
[ "$(bash "$ROOT/hooks/user-prompt-submit.sh" | wc -c)" -lt "$(PWF_INJECT=full bash "$ROOT/hooks/user-prompt-submit.sh" | wc -c)" ]
echo '{}' | bash "$ROOT/hooks/stop.sh" claude | grep -q '"decision": "block"'
# skill-hook.sh runs the Python injector first; it prints exactly what the shell one does.
P="$ROOT/skills/planning-with-files/scripts"
for i in "" smart; do for c in userprompt pretool precompact; do
  [ "$(PWF_INJECT=$i XDG_CACHE_HOME="$TMP/sh-$c$i" sh "$P/inject-plan.sh" --context=$c)" = \
    "$(PWF_INJECT=$i XDG_CACHE_HOME="$TMP/py-$c$i" PWF_SHELL_PWD="$PWD" python3 -I -B "$P/inject-plan.py" --context=$c)" ] ||
    { echo "FAIL: inject-plan.py differs from inject-plan.sh ($c ${i:-default})"; exit 1; }
done; done

R=$(mktemp -d "$TMP/XXXXXX"); printf '### Phase 1\n**Status:** in_progress\n' > "$R/task_plan.md"; cd "$R"
selected() {
  echo '{}' | env "$@" bash "$ROOT/hooks/stop.sh" claude
  env "$@" bash "$ROOT/hooks/post-tool-use.sh" claude </dev/null
  env "$@" bash "$ROOT/hooks/user-prompt-submit.sh"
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
start() { bash "$ROOT/hooks/user-prompt-submit.sh"; }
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
out=$(stop '{}' claude); has "$out" '"decision":"block"'; has "$out" "Gated plan incomplete"
[ -z "$(stop '{"stop_hook_active": true}' claude)" ] || { echo "FAIL: gate ignored stop_hook_active"; exit 1; }
out=$(stop '{}' claude); lacks "$out" "Task incomplete"; [ -z "$out" ] || { echo "FAIL: gate re-blocked with no ledger change: $out"; exit 1; }
echo 0 > .planning/*/.stop_blocks
out=$(stop '{}'); case "$out" in '{"followup_message":'*) ;; *) echo "FAIL: Cursor gate reply: $out"; exit 1 ;; esac; has "$out" "Gated plan incomplete"
# plan-doctor runs the plugin's own SessionStart hook, found beside the skill even through a Cursor-style symlink.
D=$(mktemp -d "$TMP/with space.XXXXXX"); cd "$D"; git init -q
bash "$P/init-session.sh" "Doc" >/dev/null 2>&1
ln -s "$ROOT/skills/planning-with-files" "$TMP/linked"
for doctor in "$P" "$TMP/linked/scripts"; do
  out=$(sh "$doctor/plan-doctor.sh"); has "$out" "emits plan context"; lacks "$out" "inject-plan.sh"
done
# A skill copied without its hooks/ says so.
cp -r "$ROOT/skills/planning-with-files" "$TMP/lone"
has "$(sh "$TMP/lone/scripts/plan-doctor.sh")" "hooks/ not found beside this skill"
# A tampered autonomous plan is reported with the way out.
E=$(mktemp -d "$TMP/with space.XXXXXX"); cd "$E"; git init -q
bash "$P/init-session.sh" --autonomous "Auto" >/dev/null 2>&1
echo "edit" >> .planning/*/task_plan.md
has "$(sh "$P/plan-doctor.sh")" "re-approve"
echo PASS
