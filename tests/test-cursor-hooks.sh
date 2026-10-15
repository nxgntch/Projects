#!/usr/bin/env bash
# Cursor-format session-start and post-tool-use hooks: plan context and edit reminder, found via CURSOR_PROJECT_DIR.
set -e
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
P="$(mktemp -d)"; printf '### Phase 1\n**Status:** pending\n' > "$P/task_plan.md"
E="$(mktemp -d)"
cd /
CURSOR_PROJECT_DIR="$P" bash "$ROOT/hooks/session-start.sh" | python3 -I -c 'import json,sys; assert "ACTIVE PLAN" in json.load(sys.stdin)["additional_context"]'
PWF_REMIND_MINUTES=0 CURSOR_PROJECT_DIR="$P" bash "$ROOT/hooks/post-tool-use.sh" </dev/null | python3 -I -c 'import json,sys; assert "progress.md" in json.load(sys.stdin)["additional_context"]'
[ "$(CURSOR_PROJECT_DIR="$E" bash "$ROOT/hooks/session-start.sh")" = "{}" ]
[ "$(CURSOR_PROJECT_DIR="$E" bash "$ROOT/hooks/post-tool-use.sh" </dev/null)" = "{}" ]
echo PASS
