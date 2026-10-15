#!/usr/bin/env bash
# The task-observer scripts resolve one log root (PWF_OBSERVE_ROOT), create and read the observation log, and refuse a relative root.
set -e
cd "$(dirname "$0")/.."
unset CLAUDE_CODE_REMOTE
R=$PWD; S=$R/skills/task-observer/scripts
T=$(mktemp -d); trap 'rm -rf "$T"' EXIT
export PWF_OBSERVE_ROOT="$T/obs root"   # a space: every script must quote the root
d="$PWF_OBSERVE_ROOT/skill-observations"
fail() { echo "FAIL: $*"; exit 1; }
must_fail() { if "$@" >/dev/null 2>&1; then fail "expected non-zero: $*"; fi; }

# init-workspace.sh is idempotent and writes the "never" review date.
bash "$S/init-workspace.sh" >/dev/null
bash "$S/init-workspace.sh" >/dev/null
[ "$(cat "$d/last-review-date.txt")" = never ] || fail "last-review-date.txt is not 'never'"
[ -d "$d/observation-log/archive" ] || fail "no observation-log/archive"
[ "$(grep -c 'workspace: created=' "$d/checkpoints.log")" = 2 ] || fail "checkpoints.log lacks a workspace line per run"

# new-observation.sh hands out the next id and refuses a bad slug.
p1=$(bash "$S/new-observation.sh" first-one); case $p1 in */0001-first-one.md) ;; *) fail "first path: $p1" ;; esac
p2=$(bash "$S/new-observation.sh" second); case $p2 in */0002-second.md) ;; *) fail "second path: $p2" ;; esac
must_fail bash "$S/new-observation.sh" Bad_Slug

# The files are created empty; the scan and the skill lookup read headers only.
printf -- '---\nid: 0001\ntitle: first\nstatus: open\nskill: [ponytail]\nsiblings_checked: "none"\n---\n' > "$p1"
printf -- '---\nid: 0002\ntitle: second\nstatus: open\nskill: [other]\nsiblings_checked: "none"\n---\n' > "$p2"
[ "$(bash "$S/skill-load.sh" projects:ponytail)" = "$(printf 'projects:ponytail: 1 open observations\n0001-first-one.md')" ] || fail "skill-load.sh output"
bash "$S/session-start-scan.sh" | grep -q 'parsed: 2' || fail "scan did not parse 2 headers"

# A missing log is exit 2 and names the script that creates it.
out=$(PWF_OBSERVE_ROOT="$T/none" bash "$S/skill-load.sh" x 2>&1) && fail "skill-load.sh ran without a log"
case $out in *init-workspace.sh*) ;; *) fail "missing-log message: $out" ;; esac

# A relative root is refused by every script and creates nothing in the cwd.
cd "$T"
for cmd in init-workspace.sh "new-observation.sh x" session-start-scan.sh "skill-load.sh x"; do
  set -- $cmd; s=$1; shift
  PWF_OBSERVE_ROOT=rel must_fail bash "$S/$s" "$@"
done
[ ! -e rel ] || fail "a relative root created a folder"
# With a log present under the cwd, only the absolute-path guard stops new-observation.sh and skill-load.sh.
mkdir -p rel/skill-observations/observation-log/archive
PWF_OBSERVE_ROOT=rel must_fail bash "$S/new-observation.sh" x
PWF_OBSERVE_ROOT=rel must_fail bash "$S/skill-load.sh" x
[ -z "$(find rel -name '[0-9]*.md')" ] || fail "a relative root wrote an observation"
[ ! -e rel/skill-observations/checkpoints.log ] || fail "a relative root wrote a checkpoint"
cd "$R"

# One default for the root across skills and hooks.
[ "$(grep -rhoE 'PWF_OBSERVE_ROOT:-[^}]*' skills hooks | sort -u)" = 'PWF_OBSERVE_ROOT:-$HOME/.projects' ] || fail "PWF_OBSERVE_ROOT default is not a single \$HOME/.projects"

# The skill text names every script and reference, keeps the upstream template, fits its budget and points at nothing left upstream.
k=skills/task-observer
for p in scripts/init-workspace.sh scripts/new-observation.sh scripts/session-start-scan.sh scripts/skill-load.sh references/signals.md references/review.md; do
  grep -qF "$p" "$k/SKILL.md" || fail "SKILL.md does not name $p"
done
grep -qxF 'status: open            # open | actioned | declined | superseded | parked' "$k/SKILL.md" || fail "SKILL.md lacks the upstream status line"
grep -q '^siblings_checked:' "$k/SKILL.md" || fail "SKILL.md lacks siblings_checked:"
[ "$(wc -c < "$k/SKILL.md")" -le 16000 ] || fail "SKILL.md is over 16000 chars"
[ "$(wc -c < "$k/references/review.md")" -le 9000 ] || fail "references/review.md is over 9000 chars"
if grep -rnE 'curl|skill-authoring\.md|environments\.md|weekly-review\.md|observation-log\.md|\.skill bundle' "$k"; then fail "the lines above point at upstream-only files or fetch"; fi
echo PASS
