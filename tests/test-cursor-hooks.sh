#!/usr/bin/env bash
# Cursor-format session-start and post-tool-use hooks: plan context and edit reminder, found via CURSOR_PROJECT_DIR.
. "$(dirname "$0")/lib.bash"
P=$(plan_in pending)
E="$(mktemp -d "$TMP/XXXXXX")"
cd /
has "$(CURSOR_PROJECT_DIR="$P" bash "$ROOT/hooks/session-start.sh" | json '["additional_context"]')" "ACTIVE PLAN"
has "$(PWF_REMIND_MINUTES=0 CURSOR_PROJECT_DIR="$P" bash "$ROOT/hooks/post-tool-use.sh" </dev/null | json '["additional_context"]')" progress.md
# Started by a relative path, the hook still finds its helpers after it moves to the project.
has "$(cd "$ROOT/hooks" && PWF_REMIND_MINUTES=0 CURSOR_PROJECT_DIR="$P" bash post-tool-use.sh </dev/null | json '["additional_context"]')" progress.md
[ "$(CURSOR_PROJECT_DIR="$E" bash "$ROOT/hooks/session-start.sh")" = "{}" ]
[ "$(CURSOR_PROJECT_DIR="$E" bash "$ROOT/hooks/post-tool-use.sh" </dev/null)" = "{}" ]
# With no python on PATH the hook still prints valid JSON, even for a plan holding a control character.
B="$(mktemp -d "$TMP/XXXXXX")"
for d in /usr/bin /bin; do ln -sf "$d"/* "$B/"; done; rm -f "$B"/python* "$B"/py
has "$(CURSOR_PROJECT_DIR="$P" PATH="$B" bash "$ROOT/hooks/session-start.sh" | json '["additional_context"]')" "ACTIVE PLAN"
printf '# T\001itle C:\\x\ty\r\n### Phase 1\n**Status:** pending\n' > "$P/task_plan.md"
CURSOR_PROJECT_DIR="$P" PATH="$B" bash "$ROOT/hooks/session-start.sh" | json '' >/dev/null
# Backslash, tab and CR in the plan: every hook's output still parses, with and without python.
sed -i 's/pending/in_progress/' "$P/task_plan.md"
for path in "$B" "$PATH"; do
  CURSOR_PROJECT_DIR="$P" PATH="$path" bash "$ROOT/hooks/session-start.sh" | json '' >/dev/null
  PWF_REMIND_MINUTES=0 CURSOR_PROJECT_DIR="$P" PATH="$path" bash "$ROOT/hooks/post-tool-use.sh" </dev/null | json '' >/dev/null
  echo '{}' | XDG_CACHE_HOME="$(mktemp -d "$TMP/XXXXXX")" CURSOR_PROJECT_DIR="$P" PATH="$path" bash "$ROOT/hooks/stop.sh" claude | json '' >/dev/null
done
echo PASS
