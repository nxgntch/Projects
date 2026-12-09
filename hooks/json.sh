# Sourced by hooks that print JSON: escape_for_json <text> prints it safe for a JSON string.
# HOOK_CACHE: the folder every hook keeps its per-session marks in.
HOOK_CACHE=${XDG_CACHE_HOME:-${HOME:-/tmp}/.cache}
escape_for_json() {
  local s="$1"
  s="${s//[$'\001'-$'\010'$'\013'$'\014'$'\016'-$'\037']/}"
  s="${s//\\/\\\\}"
  s="${s//\"/\\\"}"
  s="${s//$'\n'/\\n}"
  s="${s//$'\r'/\\r}"
  s="${s//$'\t'/\\t}"
  printf '%s' "$s"
}

# unescape_json <text>: prints a JSON string's body with \\ \" \/ \n \r \t decoded; \uXXXX is left as is.
# The placeholder is \002: valid JSON never holds a raw control byte, and bash keeps \001 (not \002) for its own quoting.
unescape_json() {
  local s=$1 b='\' p=$'\002' LC_ALL=C   # bytes: in a UTF-8 locale bash's pattern replacement takes seconds on a long command
  s=${s//"$b$b"/$p}; s=${s//"$b\""/\"}; s=${s//"$b/"//}; s=${s//"${b}n"/$'\n'}; s=${s//"${b}r"/$'\r'}; s=${s//"${b}t"/$'\t'}
  printf '%s' "${s//$p/$b}"
}

# GH_OPTS: gh's own options before its subcommand (gh -R o/r pr merge, gh --hostname h api, gh -X PUT api).
GH_OPTS='([[:space:]]+-[^[:space:]]+([[:space:]]+[^-[:space:];&|][^[:space:];&|]*)?)*'

# json_true <key> <json>: succeeds when "<key>": true appears in the text (any spacing).
json_true() {
  local re="\"$1\"[[:space:]]*:[[:space:]]*true"
  [[ $2 =~ $re ]]
}

# input_sid: sets SID to $INPUT's session id, parsed once per hook run; fails when $INPUT names none.
SID=
input_sid() {
  local re='"session_id"[[:space:]]*:[[:space:]]*"([^"/\\]+)"'
  [ -n "$SID" ] || { [[ $INPUT =~ $re ]] && SID=${BASH_REMATCH[1]}; }
  [ -n "$SID" ]
}

# skill_gate_open <skill>: succeeds when a PreToolUse gate has nothing to ask: $INPUT names no session or transcript,
# or the transcript shows <skill> loaded by a Skill call or its slash command (the contract's text naming it is not a
# load). Otherwise sets SID and fails. Only lines after the later of the transcript's last typed /clear (a user message's
# text, not a tool result quoting the tag) and the length a clear or compact start recorded (pwf-cut/<sid>) count: either
# empties or condenses the context while keeping the session id and transcript.
skill_gate_open() {
  local re t n c
  input_sid || return 0
  re='"transcript_path"[[:space:]]*:[[:space:]]*"(([^"\\]|\\.)*)"'; [[ $INPUT =~ $re ]] || return 0; t=${BASH_REMATCH[1]//\\\\/\\}
  n=$(grep -nF -e '"role":"user","content":"<command-name>/clear</command-name>' -e '"role":"user","content":"<command-name>/reset</command-name>' -e '"role":"user","content":"<command-name>/new</command-name>' "$t" 2>/dev/null | tail -n 1); n=${n%%:*}   # /reset and /new: the host's other names for /clear
  c=$(cat "$HOOK_CACHE/pwf-cut/$SID" 2>/dev/null); [ "${c:-0}" -le "${n:-0}" ] 2>/dev/null || n=$c   # a later clear or compact start
  tail -n "+$(( ${n:-0} + 1 ))" "$t" 2>/dev/null | grep -qE "\"name\":\"Skill\",\"input\":\\{\"skill\":\"([a-z0-9-]+:)?$1\"|<command-name>/?([a-z0-9-]+:)?$1<"
}

# hooks_state <repo>: prints the repo's hooks folder, then one line per executable hook in it (*.sample left out); fails
# outside a repo. superpowers-session-start.sh records it once a session, and verify-gate.sh compares at each commit or push.
hooks_state() {
  local d t
  t=$(git -C "$1" rev-parse --show-toplevel 2>/dev/null) || t=$1   # git runs hooks from the work tree's top (a core.worktree moved down moves it; none: $1)
  # As git resolves it there: a relative core.hooksPath from the top, the default from the git dir. Git before 2.31
  # echoes the option it does not know, and an empty or broken core.hooksPath (git runs no hook) fails it: the old
  # lookup then (./ for an empty one), which reads as changed hooks.
  d=$(git -C "$t" rev-parse --path-format=absolute --git-path hooks 2>/dev/null) && [[ $d != --path-format=* ]] || {
    d=$(git -C "$1" rev-parse --git-path hooks 2>/dev/null) || return 1
    case $d in /*|[A-Za-z]:[/\\]*) ;; *) d=${t%/}/$d ;; esac; }   # a Windows drive path is absolute too; shortcut: git's default .git/hooks moves with core.worktree here, a false refusal; upgrade git to 2.31+ if that bites.
  printf '%s\n' "$d"; hook_files "$d"
}
# hook_files <folder>: one line per executable hook in the folder, *.sample left out: its name and git hash-object.
hook_files() {
  local f
  for f in "$1"/*; do [ -f "$f" ] && [ -x "$f" ] && [ "${f%.sample}" = "$f" ] && printf '%s %s\n' "${f##*/}" "$(git hash-object --no-filters "$f" 2>/dev/null)"; done
  return 0
}

# project_dir: prints the project folder: CLAUDE_PROJECT_DIR, else CURSOR_PROJECT_DIR, else the "cwd" $INPUT carries
# (Codex sends one with every hook call), else nothing.
project_dir() {
  local re='"cwd"[[:space:]]*:[[:space:]]*"(([^"\\]|\\.)*)"'
  if [ -n "${CLAUDE_PROJECT_DIR:-${CURSOR_PROJECT_DIR:-}}" ]; then printf '%s\n' "${CLAUDE_PROJECT_DIR:-$CURSOR_PROJECT_DIR}"
  elif [[ $INPUT =~ $re ]]; then printf '%s\n' "${BASH_REMATCH[1]//\\\\/\\}"; fi
}

# gate_asked <dir>: succeeds when the gate keeping its once-a-session marks in <cache>/<dir> already asked $INPUT's session,
# so it reads no transcript (a long session's runs to tens of MB), and PWF_ASK_WINDOW seconds have passed since,
# so the calls of the batch it asked in are refused too. An empty mark (written before marks held a time) or one
# dated after now (a clock moved back) counts as passed.
gate_asked() {
  local t d
  input_sid && [ -e "$HOOK_CACHE/$1/$SID" ] || return 1
  t=$(cat "$HOOK_CACHE/$1/$SID" 2>/dev/null); d=$(( ${EPOCHSECONDS:-$(date +%s)} - ${t:-0} ))
  [ "$d" -lt 0 ] || [ "$d" -ge "${PWF_ASK_WINDOW:-5}" ]
}

# pass: prints the PreToolUse reply that lets the call through, and ends the hook.
pass() { echo '{}'; exit 0; }

# deny_tool <message>: prints the PreToolUse reply that denies the call, with <message> as the reason.
deny_tool() {
  printf '{"hookSpecificOutput":{"hookEventName":"PreToolUse","permissionDecision":"deny","permissionDecisionReason":"%s"}}\n' "$(escape_for_json "$1")"
}

# gate_deny <dir> <message>: marks $SID's session asked in <cache>/<dir> with the time, which gate_asked reads, then
# denies the call; a refused resend keeps the first ask's time, so the window never moves.
gate_deny() {
  { mkdir -p "$HOOK_CACHE/$1" && { [ -e "$HOOK_CACHE/$1/$SID" ] || echo "${EPOCHSECONDS:-$(date +%s)}" > "$HOOK_CACHE/$1/$SID"; }; } 2>/dev/null
  deny_tool "$2"
}

# hook_context <claude|cursor> <event> <message>: prints the reply that adds <message> to the model's context.
hook_context() {
  if [ "$1" = claude ]; then printf '{"hookSpecificOutput":{"hookEventName":"%s","additionalContext":"%s"}}\n' "$2" "$(escape_for_json "$3")"
  else printf '{"additional_context":"%s"}\n' "$(escape_for_json "$3")"; fi
}

# hook_block <claude|cursor> <message>: prints the stop reply, Claude's block or Cursor's followup_message.
hook_block() {
  if [ "$1" = claude ]; then printf '{"decision":"block","reason":"%s"}\n' "$(escape_for_json "$2")"
  else printf '{"followup_message":"%s"}\n' "$(escape_for_json "$2")"; fi
}
