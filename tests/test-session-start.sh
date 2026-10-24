#!/usr/bin/env bash
# Session start injects the workflow contract in both formats, even with no plan; test-drift.sh checks its size budget.
. "$(dirname "$0")/lib.bash"
T=$(mktemp -d "$TMP/XXXXXX"); cd "$T"
c=$(bash "$ROOT/hooks/superpowers-session-start.sh" claude | json '["hookSpecificOutput"]["additionalContext"]')
has "$c" "Default workflow"; has "$c" using-superpowers
has "$(bash "$ROOT/hooks/superpowers-session-start.sh" | json '["additional_context"]')" "Default workflow"
# A broken PATH (no bash, no cat to find) still injects the contract.
has "$(PATH=/nonexistent "$BASH" "$ROOT/hooks/superpowers-session-start.sh" claude 2>/dev/null | json '["hookSpecificOutput"]["additionalContext"]')" "Default workflow"
# The code-graph rule is injected only where a graph exists, in the cwd or (Cursor's user-level hooks) CURSOR_PROJECT_DIR.
G=$(mktemp -d "$TMP/XXXXXX"); mkdir -p "$G/graphify-out"; touch "$G/graphify-out/graph.json"
c=$(cd "$G" && bash "$ROOT/hooks/superpowers-session-start.sh" claude | json '["hookSpecificOutput"]["additionalContext"]')
has "$c" "## Code graph"; has "$c" "## Implementation"
has "$(cd / && CURSOR_PROJECT_DIR="$G" bash "$ROOT/hooks/superpowers-session-start.sh" | json '["additional_context"]')" "## Code graph"
N=$(mktemp -d "$TMP/XXXXXX")
c=$(cd "$N" && bash "$ROOT/hooks/superpowers-session-start.sh" claude | json '["hookSpecificOutput"]["additionalContext"]')
lacks "$c" "## Code graph"; has "$c" "## Implementation (ponytail)"; lacks "$c" "## Planning on disk"
# The status line comes after the sync: a first session sees the remote's open observation, and a compact or clear start does not sync.
git init -q --bare "$TMP/rem.git"; git clone -q "$TMP/rem.git" "$TMP/seed" 2>/dev/null; mkdir -p "$TMP/seed/skill-observations/observation-log"
printf -- '---\nstatus: open\n---\n' > "$TMP/seed/skill-observations/observation-log/0001-s.md"
git -C "$TMP/seed" add -A; git -C "$TMP/seed" commit -q -m seed; git -C "$TMP/seed" push -q origin HEAD
export PWF_OBSERVE_REMOTE="$TMP/rem.git"
echo '{"source":"compact"}' | PWF_OBSERVE_ROOT="$TMP/c1" bash "$ROOT/hooks/superpowers-session-start.sh" claude >/dev/null
[ ! -e "$TMP/c1/.git" ] || fail "a compact session start synced"
c=$(echo '{"source":"startup"}' | PWF_OBSERVE_ROOT="$TMP/c2" bash "$ROOT/hooks/superpowers-session-start.sh" claude | json '["hookSpecificOutput"]["additionalContext"]')
has "$c" "1 open observations"
unset PWF_OBSERVE_REMOTE
echo PASS
