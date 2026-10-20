#!/usr/bin/env bash
# Cursor-format session-start and post-tool-use hooks: plan context and edit reminder, found via CURSOR_PROJECT_DIR.
. "$(dirname "$0")/lib.bash"
P="$(mktemp -d "$TMP/XXXXXX")"; printf '### Phase 1\n**Status:** pending\n' > "$P/task_plan.md"
E="$(mktemp -d "$TMP/XXXXXX")"
cd /
has "$(CURSOR_PROJECT_DIR="$P" bash "$ROOT/hooks/session-start.sh" | json '["additional_context"]')" "ACTIVE PLAN"
has "$(PWF_REMIND_MINUTES=0 CURSOR_PROJECT_DIR="$P" bash "$ROOT/hooks/post-tool-use.sh" </dev/null | json '["additional_context"]')" progress.md
[ "$(CURSOR_PROJECT_DIR="$E" bash "$ROOT/hooks/session-start.sh")" = "{}" ]
[ "$(CURSOR_PROJECT_DIR="$E" bash "$ROOT/hooks/post-tool-use.sh" </dev/null)" = "{}" ]
# With no python on PATH the hook still prints valid JSON, even for a plan holding a control character.
B="$(mktemp -d "$TMP/XXXXXX")"
for d in /usr/bin /bin; do ln -sf "$d"/* "$B/"; done; rm -f "$B"/python* "$B"/py
has "$(CURSOR_PROJECT_DIR="$P" PATH="$B" bash "$ROOT/hooks/session-start.sh" | json '["additional_context"]')" "ACTIVE PLAN"
printf '# T\001itle\n### Phase 1\n**Status:** pending\n' > "$P/task_plan.md"
CURSOR_PROJECT_DIR="$P" PATH="$B" bash "$ROOT/hooks/session-start.sh" | json '' >/dev/null
echo PASS
