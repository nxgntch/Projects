#!/usr/bin/env bash
# Session start injects the workflow contract, lean, in both formats, even with no plan.
set -e
TMP=$(mktemp -d); trap 'rm -rf "$TMP"' EXIT
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
T=$(mktemp -d "$TMP/XXXXXX"); cd "$T"
bash "$ROOT/hooks/superpowers-session-start.sh" claude | python3 -I -c 'import json,sys; c=json.load(sys.stdin)["hookSpecificOutput"]["additionalContext"]; assert "Default workflow" in c, "no contract"; assert len(c.encode())<4000, len(c.encode()); assert "using-superpowers" in c'
bash "$ROOT/hooks/superpowers-session-start.sh" | python3 -I -c 'import json,sys; c=json.load(sys.stdin)["additional_context"]; assert "Default workflow" in c, "no contract"; assert len(c.encode())<4000, len(c.encode())'
# A broken PATH (no bash, no cat to find) still injects the contract.
PY="$(command -v python3)"
PATH=/nonexistent "$BASH" "$ROOT/hooks/superpowers-session-start.sh" claude 2>/dev/null | "$PY" -I -c 'import json,sys; assert "Default workflow" in json.load(sys.stdin)["hookSpecificOutput"]["additionalContext"]'
echo PASS
