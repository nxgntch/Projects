#!/usr/bin/env bash
# Hooks pick the one open plan, refuse clearly when several are open, cap what
# they inject, and the stop gate blocks only while a phase is in progress and
# the plan has changed since its last block.
set -e
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
INIT="$ROOT/skills/planning-with-files/scripts/init-session.sh"
H="$ROOT/hooks"
TMP=$(mktemp -d); trap 'rm -rf "$TMP"' EXIT
export XDG_CACHE_HOME="$TMP/cache"
finish() { sed 's/\*\*Status:\*\* [a-z_]*/**Status:** complete/' "$1" > "$1.new" && mv "$1.new" "$1"; }
fail() { echo "FAIL: $*"; exit 1; }

# New plans are git-ignored, titled with the task name, and link the writing-plans doc.
T=$(mktemp -d "$TMP/XXXXXX"); cd "$T"; git init -q
bash "$INIT" "Alpha Task" >/dev/null 2>&1
[ -z "$(git status --porcelain)" ]
grep -q "^# Task Plan: Alpha Task$" .planning/*-alpha-task/task_plan.md
bash "$H/plan-inject.sh" | grep -q "^Plan file:"
# Cursor's session-start.sh wraps the same plan context (planning-env.sh sets SCRIPT_DIR for pwf_resolve).
bash "$H/session-start.sh" 2>&1 | grep -q '"additional_context":.*Plan file:' || fail "Cursor's session-start.sh lost the plan context"

# An in-progress phase blocks once and names the plan; the loop guard then lets it stop.
echo '{}' | bash "$H/stop.sh" claude | grep -q '"decision": "block".*plan: .planning/'
[ -z "$(echo '{"stop_hook_active": true}' | bash "$H/stop.sh" claude)" ]
# Stall guard: an unchanged plan doesn't block again; a changed one does.
[ -z "$(echo '{}' | bash "$H/stop.sh" claude)" ]
echo "- note" >> .planning/*-alpha-task/task_plan.md
echo '{}' | bash "$H/stop.sh" claude | grep -q '"decision": "block"'

# A project path with a space still blocks with the plan's phase counts.
SP="$TMP/with space"; mkdir -p "$SP"; (cd "$SP" && git init -q && bash "$INIT" "Spaced" >/dev/null 2>&1
  set -- $(bash "$ROOT/skills/planning-with-files/scripts/check-complete.sh" --counts .planning/*-spaced/task_plan.md)
  echo '{}' | bash "$H/stop.sh" claude | grep -q "\"decision\": \"block\".*($2/$1 phases done") || fail "stop.sh lost the counts under a spaced path"

# A huge progress line stays capped.
python3 -I -c 'print("x" * 200000)' >> .planning/*-alpha-task/progress.md
[ "$(bash "$H/plan-inject.sh" | wc -c)" -lt 40000 ]

# A finished plan doesn't compete with a new one.
finish .planning/*-alpha-task/task_plan.md
bash "$INIT" "Beta Task" >/dev/null 2>&1
bash "$H/plan-inject.sh" | grep -q "Task Plan: Beta Task"
# A BASH_ENV that prints must not leak into the plan lookup the hooks start.
printf 'echo FROM_BASH_ENV\n' > "$TMP/bash_env"
BASH_ENV="$TMP/bash_env" bash "$H/plan-inject.sh" | grep -q "Task Plan: Beta Task" || fail "a printing BASH_ENV hid the plan"
# A canonicalize command on PATH must not stop the lookup from loading its own helpers.
mkdir -p "$TMP/fakebin"; printf '#!/bin/sh\nexit 0\n' > "$TMP/fakebin/canonicalize"; chmod +x "$TMP/fakebin/canonicalize"
PATH="$TMP/fakebin:$PATH" sh "$ROOT/skills/planning-with-files/scripts/resolve-plan-dir.sh" --plan-file | grep -q 'beta-task/task_plan\.md$' || fail "a canonicalize command on PATH broke the plan lookup"

# Two open plans and no PLAN_ID: a notice, no injection, no gate, even beside a root plan.
cd "$(mktemp -d "$TMP/XXXXXX")"; git init -q
bash "$INIT" "One" >/dev/null 2>&1; bash "$INIT" "Two" >/dev/null 2>&1
cp .planning/*-one/task_plan.md task_plan.md
OUT="$(bash "$H/plan-inject.sh")"
echo "$OUT" | grep -q "Multiple plans are available"; [[ $OUT != *"ACTIVE PLAN"* ]] || fail "ACTIVE PLAN injected while several plans are open: $OUT"
[ -z "$(echo '{}' | bash "$H/stop.sh" claude)" ]
# pwf_resolve answers exactly like the resolve-plan-dir.sh script, in every mode.
K="$ROOT/skills/planning-with-files/scripts"
inproc() { sh -c 'SCRIPT_DIR="$1"; shift; . "$SCRIPT_DIR/plan-paths.sh"; pwf_resolve "$@"' _ "$K" "$@"; }
# The hooks call it from bash, so it must answer the same there too.
inbash() { bash -c 'SCRIPT_DIR="$1"; shift; . "$SCRIPT_DIR/plan-paths.sh"; pwf_resolve "$@"' _ "$K" "$@"; }
for args in "" "--plan-file" "--check-ambiguity"; do
  [ "$(inproc $args)" = "$(sh "$K/resolve-plan-dir.sh" $args)" ] || fail "pwf_resolve $args differs (two plans open)"
  [ "$(PLAN_ID="$(ls .planning | grep -- -one$)" inproc $args)" = "$(PLAN_ID="$(ls .planning | grep -- -one$)" sh "$K/resolve-plan-dir.sh" $args)" ] || fail "pwf_resolve $args differs (PLAN_ID set)"
  [ "$(PLAN_ID=nope inproc $args)" = "$(PLAN_ID=nope sh "$K/resolve-plan-dir.sh" $args)" ] || fail "pwf_resolve $args differs (bad PLAN_ID)"
  [ "$(inbash $args)" = "$(sh "$K/resolve-plan-dir.sh" $args)" ] || fail "pwf_resolve $args differs under bash (two plans open)"
  [ "$(PLAN_ID=nope inbash $args)" = "$(PLAN_ID=nope sh "$K/resolve-plan-dir.sh" $args)" ] || fail "pwf_resolve $args differs under bash (bad PLAN_ID)"
done
PLAN_ID="$(ls .planning | grep -- -one$)" bash "$H/plan-inject.sh" | grep -q "Task Plan: One"
PLAN_ID=nope bash "$H/plan-inject.sh" | grep -q "PLAN_ID does not name a plan directory under .planning: nope" || fail "plan-inject lost the bad PLAN_ID's name"
PWF_PLAN_ROOT=rel bash "$H/plan-inject.sh" | grep -q "PWF_PLAN_ROOT is not a supported absolute local directory: rel" || fail "plan-inject lost the bad PWF_PLAN_ROOT's name"

# Only pending phases (not started or abandoned): no block.
cd "$(mktemp -d "$TMP/XXXXXX")"
sed 's/in_progress/pending/' "$T"/.planning/*-beta-task/task_plan.md > task_plan.md
[ -z "$(echo '{}' | bash "$H/stop.sh" claude)" ]
# A leftover .planning/sessions/ folder does not make the root plan ambiguous.
bash "$ROOT/skills/planning-with-files/scripts/init-session.sh" "Named Task" >/dev/null 2>&1
mkdir -p .planning/sessions
bash "$H/plan-inject.sh" | grep -q "Task Plan: Named Task"

CC="$ROOT/skills/planning-with-files/scripts/check-complete.sh"
# A finished plan with a fenced status example is finished: no block, and a new plan is injected.
F=$(mktemp -d "$TMP/with space.XXXXXX"); cd "$F"; git init -q
bash "$INIT" "Done" >/dev/null 2>&1; finish .planning/*-done/task_plan.md
printf '# Done\n## Phases\n### Phase 1: One\n```\n**Status:** in_progress\n```\n**Status:** complete\n' > .planning/*-done/task_plan.md
set -- $(bash "$CC" --counts .planning/*-done/task_plan.md); [ "$1" = "$2" ] && [ "$3" = 0 ] || fail "a finished plan with a fenced status example counts as unfinished: $*"
[ -z "$(echo '{}' | bash "$H/stop.sh" claude)" ]
# A finished plan is not selected: no edit reminder and nothing injected.
[ "$(PWF_REMIND_MINUTES=0 bash "$H/post-tool-use.sh" claude </dev/null)" = "{}" ] || { echo "FAIL: edit reminder for a finished plan"; exit 1; }
[ -z "$(bash "$H/plan-inject.sh")" ] || { echo "FAIL: finished plan injected: $(bash "$H/plan-inject.sh" | tail -1)"; exit 1; }
bash "$INIT" "Next" >/dev/null 2>&1; bash "$H/plan-inject.sh" | grep -q "Task Plan: Next"
# Heading statuses, CRLF and a non-English heading count once per phase.
printf '# T\r\n## Phases\r\n### Phase 1: A [complete]\r\n### Phase 2: B [in_progress]\r\n### Fase 3: C\r\n- **Status:** pending\r\n' > "$F/crlf.md"
[ "$(bash "$CC" --counts "$F/crlf.md")" = "3 1 1 1" ]
sh "$ROOT/skills/planning-with-files/scripts/plan-summary.sh" "$F/crlf.md" | grep -q "phases: 1/3 complete"
sh "$ROOT/skills/planning-with-files/scripts/plan-summary.sh" "$F/crlf.md" | grep -q "Phase 2: B"
# A fenced Status example is not a status: the summary, the gate and phase-status all skip it.
S="$ROOT/skills/planning-with-files/scripts"; FP="$F/fenced"; mkdir "$FP"; echo gate > "$FP/.mode"
printf '# T\n## Phases\n### Phase 1: One\n```\n**Status:** in_progress\n```\n**Status:** complete\n### Phase 2: Two\n**Status:** in_progress\n' > "$FP/task_plan.md"
out=$(sh "$S/plan-summary.sh" "$FP/task_plan.md" || true); case "$out" in *"Phase 2: Two"*) ;; *) echo "FAIL: summary names the wrong phase: $out"; exit 1 ;; esac
out=$(echo '{}' | bash "$CC" --gate "$FP/task_plan.md"); case "$out" in *"phase 'Phase 2: Two'"*) ;; *) echo "FAIL: gate names the wrong phase: $out"; exit 1 ;; esac
PWF_PLAN_ROOT="$FP" sh "$S/phase-status.sh" 1 pending >/dev/null || { echo "FAIL: phase-status refused Phase 1"; exit 1; }
[ "$(sed -n '5p;7p' "$FP/task_plan.md")" = "$(printf '**Status:** in_progress\n**Status:** pending')" ] || { echo "FAIL: phase-status edited the fenced example: $(cat "$FP/task_plan.md")"; exit 1; }

# A phase whose status is misspelled or missing keeps its plan open (only all-complete is finished).
for st in '**Status:** in-progress' ''; do
  cd "$(mktemp -d "$TMP/XXXXXX")"; git init -q
  bash "$INIT" "Odd Status" >/dev/null 2>&1; P=$(echo .planning/*-odd-status/task_plan.md)
  finish "$P"; python3 -I -c 'import sys; p=sys.argv[1]; s=open(p).read(); open(p,"w").write(s.replace("**Status:** complete", sys.argv[2], 1))' "$P" "$st"
  [ -n "$(sh "$S/resolve-plan-dir.sh")" ] || fail "a plan with phase status '$st' was treated as finished"
done

# Root-mode --autonomous attests the root plan, not another open plan.
cd "$(mktemp -d "$TMP/XXXXXX")"; git init -q
bash "$INIT" "Open One" >/dev/null 2>&1
bash "$INIT" --autonomous >/dev/null 2>&1 || true
[ -f .plan-attestation ] || fail "root --autonomous left the root plan unattested"
[ ! -e .planning/*-open-one/.attestation ] || fail "root --autonomous attested the open slug plan"
# ...and not another project's root plan named by an inherited PWF_PLAN_ROOT.
OTHER=$(mktemp -d "$TMP/XXXXXX"); (cd "$OTHER" && git init -q && bash "$INIT" >/dev/null 2>&1)
cd "$(mktemp -d "$TMP/XXXXXX")"; git init -q
PWF_PLAN_ROOT="$OTHER" bash "$INIT" --autonomous >/dev/null 2>&1 || true
[ -f .plan-attestation ] && [ ! -e "$OTHER/.plan-attestation" ] || fail "an inherited PWF_PLAN_ROOT redirected root --autonomous attestation"

# No shared pointer: list-plans.sh lists every plan and checks the root.
L="$ROOT/skills/planning-with-files/scripts/list-plans.sh"
cd "$(mktemp -d "$TMP/XXXXXX")"; git init -q
bash "$INIT" "One" >/dev/null 2>&1; bash "$INIT" "Two" >/dev/null 2>&1
[ ! -e .planning/.active_plan ]
out=$(sh "$L"); echo "$out" | grep -q -- "-one - " && echo "$out" | grep -q -- "-two - " || fail "list-plans.sh does not list both plans: $out"
sh "$L" --verify-root
echo PASS
