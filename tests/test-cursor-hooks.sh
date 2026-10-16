#!/usr/bin/env bash
# Cursor-format session-start and post-tool-use hooks: plan context and edit reminder, found via CURSOR_PROJECT_DIR.
set -e
TMP=$(mktemp -d); trap 'rm -rf "$TMP"' EXIT
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
P="$(mktemp -d "$TMP/XXXXXX")"; printf '### Phase 1\n**Status:** pending\n' > "$P/task_plan.md"
E="$(mktemp -d "$TMP/XXXXXX")"
cd /
CURSOR_PROJECT_DIR="$P" bash "$ROOT/hooks/session-start.sh" | python3 -I -c 'import json,sys; assert "ACTIVE PLAN" in json.load(sys.stdin)["additional_context"]'
PWF_REMIND_MINUTES=0 CURSOR_PROJECT_DIR="$P" bash "$ROOT/hooks/post-tool-use.sh" </dev/null | python3 -I -c 'import json,sys; assert "progress.md" in json.load(sys.stdin)["additional_context"]'
[ "$(CURSOR_PROJECT_DIR="$E" bash "$ROOT/hooks/session-start.sh")" = "{}" ]
[ "$(CURSOR_PROJECT_DIR="$E" bash "$ROOT/hooks/post-tool-use.sh" </dev/null)" = "{}" ]
PY="$(command -v python3)"; B="$(mktemp -d "$TMP/XXXXXX")"
for c in /usr/bin/* /bin/*; do case "${c##*/}" in python*|py) ;; *) ln -sf "$c" "$B/" ;; esac; done
CURSOR_PROJECT_DIR="$P" PATH="$B" bash "$ROOT/hooks/session-start.sh" | "$PY" -I -c 'import json,sys; assert "ACTIVE PLAN" in json.load(sys.stdin)["additional_context"]'
printf '# T\001itle\n### Phase 1\n**Status:** pending\n' > "$P/task_plan.md"
CURSOR_PROJECT_DIR="$P" bash "$ROOT/hooks/session-start.sh" | "$PY" -I -c 'import json,sys; json.load(sys.stdin)'
echo PASS
