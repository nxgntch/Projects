# Sourced by hooks that print JSON: escape_for_json <text> prints it safe for a JSON string.
# HOOK_CACHE: the folder every hook keeps its per-session marks in.
HOOK_CACHE=${XDG_CACHE_HOME:-${HOME:-/tmp}/.cache}
# Values from config/config.json: sync-config.py writes each "# config:" line; change the config, never these lines.
CFG_PLUGIN=projects  # config: plugin.name
CFG_NUDGE_EDITS=5  # config: limits.planNudgeEdits
CFG_CACHE_DAYS=30  # config: limits.hookCacheDays
CFG_SYNC_SECONDS=40  # config: limits.observeSyncSeconds
CFG_SKILL_LOAD_NAMES=5  # config: limits.skillLoadNames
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

# no_heredocs <command>: the command without its heredoc bodies, which are data.
# A body no line closes is no body (a shift, a <<WORD in quotes): its lines are read as commands.
# shortcut: lines are read one at a time, so a <<WORD in a # comment or in quoted text starts a body here when a later
# line is that word, and a start line continued with a backslash has its next line read as body; read heredocs in
# quoted_words if one is ever used.
no_heredocs() {
  printf '%s\n' "$1" | awk '
    w != "" { t = $0; if (tabs) sub(/^\t+/, "", t); if (t == w) { w = ""; n = 0 } else b[n++] = $0; next }
    { print }
    match($0, /(^|[^<])<<-?[ \t]*("[^"]+"|\047[^\047]+\047|\\?[^ \t"\047\\;&|<>()]+)/) {
      w = substr($0, RSTART, RLENGTH); tabs = w ~ /^[^<]?<<-/; sub(/^[^<]?<<-?[ \t]*/, "", w); gsub(/^["\047\\]|["\047]$/, "", w) }
    END { for (i = 0; i < n; i++) print b[i] }'
}

# quoted_words <command>: the command with each quoted span one part of its word: quotes dropped, and a blank, newline or
# ; & | < > inside one, or after a backslash, as _ (a quote or backslash as ^, which no repo name holds); an empty
# quoted word as _ too. The command in a double-quoted $(…) is read as one. A continued line joins. shortcut: a stray quote (an apostrophe in a
# comment) opens a span too, so a caller reads the command as written as well.
quoted_words() {
  printf '%s' "$1" | awk 'BEGIN { RS = "\001" } { n = split($0, a, ""); q = ""; span = len = up = 0
    for (i = 1; i <= n; i++) { c = a[i]
      if (c == "\\" && q != "\047") { c = a[++i]; if (c == "\n") continue }
      else if (q != "" && c == q) { q = ""; continue }
      else if (q == "\"" && c == "$" && a[i + 1] == "(") { q = ""; open[++up] = 0; printf "$("; i++; len = 1; continue }
      else if (q == "") {
        if (c == "\047" || c == "\"") { q = c; span = 1; continue }
        if (up && c == "(") open[up]++
        if (up && c == ")" && !open[up]--) { up--; q = "\""; printf ")"; len = 1; continue }
        if (c == "$" && (a[i + 1] == "\047" || a[i + 1] == "\"")) continue
        if (c ~ /[ \t\r\n]/) { if (span && !len) printf "_"; span = 0; len = -1 }
        printf "%s", c; len++
        continue }
      len++; printf "%s", c ~ /[\047"\\]/ ? "^" : c ~ /[ \t\r\n;&|<>]/ ? "_" : c } }'
}

# gh_writes <gh api call>: succeeds unless the call is a read: every method it names is GET or HEAD, and with a field or
# a body it names one. Read word by word, as gh does, so the value of another flag is no method.
gh_writes() {
  quoted_words "$1" | awk '
    function method(v) { sub(/^=/, "", v); sub(/[)`]+$/, "", v); if (toupper(v) ~ /^(GET|HEAD)$/) get = 1; else other = 1 }
    { for (i = 1; i <= NF; i++) { w = $i
        if (w ~ /^(-i*X|--method)$/) method($(++i))
        else if (w ~ /^(-i*X|--method=)/) { sub(/^(-i*X|--method)/, "", w); method(w) }
        else if (w ~ /^(-i*[fF]|--(field|raw-field|input))$/) { body = 1; i++ }
        else if (w ~ /^(-i*[fF]|--(field|raw-field|input)=)/) body = 1
        else if (w ~ /^(-i*[Hpqt]|--(cache|header|hostname|jq|preview|template))$/) i++ } }
    END { exit !(other || body && !get) }'
}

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
  local t n c
  input_sid || return 0
  input_transcript || return 0; t=$TRANSCRIPT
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

# hook_on_main <top> <hooks folder> <name> <hook_files lines>: succeeds when origin's main branch, as last fetched, holds
# the hook <name> with the content those lines give it: a checkout brought up to date changed it, not an edit.
# The branch: origin/HEAD, or without one (a cloud clone sets none) origin/main or origin/master.
hook_on_main() {
  local r b
  case $2 in "$1"/*) ;; *) return 1 ;; esac
  for r in HEAD main master; do
    git -C "$1" rev-parse -q --verify "refs/remotes/origin/$r" >/dev/null 2>&1 || continue
    b=$(git -C "$1" rev-parse -q --verify "refs/remotes/origin/$r:${2#"$1"/}/$3" 2>/dev/null) || return 1
    [[ $'\n'$4$'\n' == *$'\n'"$3 $b"$'\n'* ]]; return
  done
  return 1
}

# project_dir: prints the project folder: CLAUDE_PROJECT_DIR, else CURSOR_PROJECT_DIR, else the "cwd" $INPUT carries
# (Codex sends one with every hook call), else nothing.
project_dir() {
  local re='"cwd"[[:space:]]*:[[:space:]]*"(([^"\\]|\\.)*)"'
  if [ -n "${CLAUDE_PROJECT_DIR:-${CURSOR_PROJECT_DIR:-}}" ]; then printf '%s\n' "${CLAUDE_PROJECT_DIR:-$CURSOR_PROJECT_DIR}"
  elif [[ $INPUT =~ $re ]]; then printf '%s\n' "${BASH_REMATCH[1]//\\\\/\\}"; fi
}

# input_transcript: sets TRANSCRIPT to the transcript_path $INPUT carries; fails when it names none.
input_transcript() {
  local re='"transcript_path"[[:space:]]*:[[:space:]]*"(([^"\\]|\\.)*)"'
  [[ $INPUT =~ $re ]] && TRANSCRIPT=${BASH_REMATCH[1]//\\\\/\\}
}

# gate_asked <dir>: succeeds when the gate keeping its once-a-session marks in <cache>/<dir> already asked $INPUT's session
# and that refusal reached the model: the mark is empty (then it reads no transcript; a long session's runs to tens of MB),
# or the session's transcripts hold the refused call's result or the transcript cannot be read, and the mark is emptied.
# The other calls of the refused one's parallel batch come before its result is written (Claude Code 2.1.341), so they
# are refused too. A subagent's hook gets the session's transcript_path but its results land in <session>/subagents/.
gate_asked() {
  local m id
  input_sid && m=$HOOK_CACHE/$1/$SID && [ -e "$m" ] || return 1
  id=$(cat "$m" 2>/dev/null); [ -n "$id" ] || return 0
  { input_transcript && [ -r "$TRANSCRIPT" ]; } && ! grep -qF "\"tool_use_id\":\"$id\"" "$TRANSCRIPT" "${TRANSCRIPT%.jsonl}"/subagents/*.jsonl 2>/dev/null && return 1
  : > "$m" 2>/dev/null || :
}

# pass: prints the PreToolUse reply that lets the call through, and ends the hook.
pass() { echo '{}'; exit 0; }

# deny_tool <message>: prints the PreToolUse reply that denies the call, with <message> as the reason.
deny_tool() {
  printf '{"hookSpecificOutput":{"hookEventName":"PreToolUse","permissionDecision":"deny","permissionDecisionReason":"%s"}}\n' "$(escape_for_json "$1")"
}

# gate_deny <dir> <message>: marks $SID's session asked in <cache>/<dir>, which gate_asked reads, then denies the call. The
# mark holds the call's Claude Code id (toolu_...), so gate_asked can tell when the refusal reached the transcript; other
# ids (Codex) leave it empty: asked once. A mark already there is kept, so a batch's first refusal decides.
gate_deny() {
  local re='"tool_use_id"[[:space:]]*:[[:space:]]*"(toolu_[A-Za-z0-9]+)"' id=
  [[ $INPUT =~ $re ]] && id=${BASH_REMATCH[1]}
  { mkdir -p "$HOOK_CACHE/$1" && { [ -e "$HOOK_CACHE/$1/$SID" ] || printf '%s' "$id" > "$HOOK_CACHE/$1/$SID"; }; } 2>/dev/null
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
