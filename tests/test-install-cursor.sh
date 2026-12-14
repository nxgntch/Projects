#!/usr/bin/env bash
# Cursor installer: merges our hooks once, keeps foreign hooks (even another plugin's stop.sh), links skills, uninstalls cleanly;
# installed stop hook finds the project via CURSOR_PROJECT_DIR from any cwd; a moved clone's
# old entries and broken skill links are cleaned up on re-run.
. "$(dirname "$0")/lib.bash"
mkdir -p "$HOME/.cursor" "$HOME/other-plugin/hooks"; touch "$HOME/other-plugin/hooks/stop.sh"
OTHER="bash \"$HOME/other-plugin/hooks/stop.sh\""
echo '{"version":1,"hooks":{"stop":[{"command":"echo foreign"},{"command":"bash \"'"$HOME"'/other-plugin/hooks/stop.sh\""},{"command":"bash \"/old/clone/hooks/stop.sh\""}],"postToolUse":[{"command":"bash \"'"$ROOT"'/hooks/observe.sh\" skill","matcher":"Skill"}]}}' > "$HOME/.cursor/hooks.json"
mkdir -p "$HOME/.cursor/skills"; ln -s /old/clone/skills/gone "$HOME/.cursor/skills/gone"
mkdir -p "$HOME/other/brainstorming"; ln -s "$HOME/other/brainstorming" "$HOME/.cursor/skills/brainstorming"
ln -s /nonexistent/myskill "$HOME/.cursor/skills/myskill"
bash "$ROOT/scripts/install-cursor.sh" >/dev/null
bash "$ROOT/scripts/install-cursor.sh" >/dev/null
[ "$(readlink "$HOME/.cursor/skills/brainstorming")" = "$HOME/other/brainstorming" ]
[ -L "$HOME/.cursor/skills/myskill" ]
python3 -I - "$HOME/.cursor/hooks.json" "$ROOT" "$OTHER" $(get hooks.cursorRun | cut -d" " -f1) <<'PY'
import json,sys
h=json.load(open(sys.argv[1]))["hooks"]; root=sys.argv[2]
cmds=[e["command"] for v in h.values() for e in v]
assert "echo foreign" in cmds and sys.argv[3] in cmds, cmds
for s in set(sys.argv[4:]):  # one entry per config row, so a script with two rows (observe.sh) has two
    assert sum(f"{root}/hooks/{s}" in c for c in cmds)==sys.argv[4:].count(s), (s,cmds)
assert not any("/old/clone/" in c for c in cmds), cmds
assert not any(e.get("matcher") == "Skill" for v in h.values() for e in v), h  # Cursor has no Skill tool: an old Skill hook goes too
PY
[ ! -L "$HOME/.cursor/skills/gone" ]
[ "$(readlink -f "$HOME/.cursor/skills/ponytail")" = "$ROOT/skills/ponytail" ]
P="$(mktemp -d "$TMP/XXXXXX")"; printf '### Phase 1\n**Status:** complete\n### Phase 2\n**Status:** in_progress\n' > "$P/task_plan.md"
STOP_CMD=$(python3 -I -c 'import json,sys; print([e["command"] for e in json.load(open(sys.argv[1]))["hooks"]["stop"] if sys.argv[2] + "/hooks/stop.sh" in e["command"]][0])' "$HOME/.cursor/hooks.json" "$ROOT")
(cd / && CURSOR_PROJECT_DIR="$P" bash -c "$STOP_CMD" </dev/null) | grep -q followup_message
bash "$ROOT/scripts/install-cursor.sh" --uninstall >/dev/null
[ "$(readlink "$HOME/.cursor/skills/brainstorming")" = "$HOME/other/brainstorming" ]
[ -L "$HOME/.cursor/skills/myskill" ]
python3 -I -c 'import json,sys; h=json.load(open(sys.argv[1]))["hooks"]; assert [e["command"] for v in h.values() for e in v]==["echo foreign",sys.argv[2]], h' "$HOME/.cursor/hooks.json" "$OTHER"
[ ! -e "$HOME/.cursor/skills/ponytail" ]
# --project installs into ./.cursor, the stop hook keeps the config's loop limit, and a malformed hooks.json is left as it is.
mkdir "$TMP/pp"; (cd "$TMP/pp" && bash "$ROOT/scripts/install-cursor.sh" --project >/dev/null)
[ -L "$TMP/pp/.cursor/skills/ponytail" ] || fail "--project did not install into ./.cursor"
[ "$(json '["hooks"]["stop"]' < "$TMP/pp/.cursor/hooks.json" | grep -o "'loop_limit': [0-9]*")" = "'loop_limit': $(get hooks.cursorLoopLimit)" ] || fail "the Cursor stop hook lost its loop_limit"
echo '{' > "$HOME/.cursor/hooks.json"; refuses bash "$ROOT/scripts/install-cursor.sh"
[ "$(cat "$HOME/.cursor/hooks.json")" = '{' ] || fail "a malformed hooks.json was overwritten"
# A hook dropped from the config but listed in retiredHookScripts is still cleaned up.
copy_repo; C=$PWD; cd "$ROOT"
python3 -I -c 'import json,sys; p=sys.argv[1]; c=json.load(open(p)); c["retiredHookScripts"]=["old-hook.sh"]; json.dump(c,open(p,"w"))' "$C/config/config.json"
echo '{"version":1,"hooks":{"stop":[{"command":"bash \"/old/clone/hooks/old-hook.sh\""}]}}' > "$HOME/.cursor/hooks.json"
bash "$C/scripts/install-cursor.sh" >/dev/null
refuses grep -q old-hook "$HOME/.cursor/hooks.json"
# A reinstall over an old config holding an observe-sync.sh start row removes it and keeps the stop row.
echo '{"version":1,"hooks":{"sessionStart":[{"command":"bash \"/old/clone/hooks/observe-sync.sh\" start"}],"stop":[{"command":"bash \"/old/clone/hooks/observe-sync.sh\" stop"}]}}' > "$HOME/.cursor/hooks.json"
bash "$C/scripts/install-cursor.sh" >/dev/null
refuses grep -q 'observe-sync.sh.* start' "$HOME/.cursor/hooks.json"; grep -q 'observe-sync.sh.* stop' "$HOME/.cursor/hooks.json"
# --project --uninstall in a folder with no .cursor removes nothing and creates nothing.
mkdir "$TMP/empty"; out=$(cd "$TMP/empty" && bash "$ROOT/scripts/install-cursor.sh" --project --uninstall 2>&1)
has "$out" "nothing to remove"
[ ! -e "$TMP/empty/.cursor" ] || fail "--uninstall created .cursor in an empty folder"
# A clone path holding quotes or $(...) stays one word in every hook command, and uninstall still finds our entries.
W="$TMP/a\"\$(touch $TMP/pwned)\"b"; mkdir -p "$W" "$TMP/h2"
tar -C "$ROOT" --exclude=node_modules --exclude=.git -cf - . | tar -xf - -C "$W"
HOME="$TMP/h2" bash "$W/scripts/install-cursor.sh" >/dev/null
while IFS= read -r cmd; do (cd "$TMP" && sh -c "$cmd" </dev/null >/dev/null 2>&1) || true; done < <(python3 -I -c 'import json,sys; [print(e["command"]) for v in json.load(open(sys.argv[1]))["hooks"].values() for e in v]' "$TMP/h2/.cursor/hooks.json")
[ ! -e "$TMP/pwned" ] || fail "the Cursor hook command ran code from the clone path"
HOME="$TMP/h2" bash "$W/scripts/install-cursor.sh" --uninstall >/dev/null
python3 -I -c 'import json,sys; h=json.load(open(sys.argv[1])).get("hooks",{}); sys.exit(any("/hooks/" in e["command"] for v in h.values() for e in v))' "$TMP/h2/.cursor/hooks.json" || fail "uninstall left a quoted-path entry"

# The script runs python3, so the README's Cursor steps say so.
grep -A12 '^\*\*Cursor\*\*' README.md | grep -q python3 || fail "README's Cursor steps do not mention python3"
echo PASS
