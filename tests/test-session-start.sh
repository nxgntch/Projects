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
lacks "$c" "## Code graph"; has "$c" "## Implementation (ponytail)"; has "$c" "## Planning on disk"
echo PASS
