#!/usr/bin/env bash
# Session start injects the workflow contract in both formats, even with no plan; test-drift.sh checks its size budget.
set -e
TMP=$(mktemp -d); trap 'rm -rf "$TMP"' EXIT
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
T=$(mktemp -d "$TMP/XXXXXX"); cd "$T"
bash "$ROOT/hooks/superpowers-session-start.sh" claude | python3 -I -c 'import json,sys; c=json.load(sys.stdin)["hookSpecificOutput"]["additionalContext"]; assert "Default workflow" in c, "no contract"; assert "using-superpowers" in c'
bash "$ROOT/hooks/superpowers-session-start.sh" | python3 -I -c 'import json,sys; c=json.load(sys.stdin)["additional_context"]; assert "Default workflow" in c, "no contract"'
# A broken PATH (no bash, no cat to find) still injects the contract.
PY="$(command -v python3)"
PATH=/nonexistent "$BASH" "$ROOT/hooks/superpowers-session-start.sh" claude 2>/dev/null | "$PY" -I -c 'import json,sys; assert "Default workflow" in json.load(sys.stdin)["hookSpecificOutput"]["additionalContext"]'
# The code-graph rule is injected only where a graph exists.
G=$(mktemp -d "$TMP/XXXXXX"); mkdir -p "$G/graphify-out"; touch "$G/graphify-out/graph.json"
(cd "$G" && bash "$ROOT/hooks/superpowers-session-start.sh" claude) | python3 -I -c 'import json,sys; c=json.load(sys.stdin)["hookSpecificOutput"]["additionalContext"]; assert "## Code graph" in c and "## Implementation" in c'
N=$(mktemp -d "$TMP/XXXXXX")
(cd "$N" && bash "$ROOT/hooks/superpowers-session-start.sh" claude) | python3 -I -c 'import json,sys; c=json.load(sys.stdin)["hookSpecificOutput"]["additionalContext"]; assert "## Code graph" not in c, "code-graph rule without a graph"; assert "## Implementation (ponytail)" in c and "## Planning on disk" in c'
echo PASS
