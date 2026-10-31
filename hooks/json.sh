# Sourced by hooks that print JSON: escape_for_json <text> prints it safe for a JSON string.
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
# One pass, no placeholder byte: bash marks quoting internally with \001, so a \001 placeholder is risky on old bash.
unescape_json() {
  local s=$1 out= b='\' c
  while [[ $s == *"$b"* ]]; do
    out+=${s%%"$b"*}; s=${s#*"$b"}; c=${s:0:1}; s=${s:1}
    case $c in n) out+=$'\n' ;; r) out+=$'\r' ;; t) out+=$'\t' ;; '"'|/|"$b") out+=$c ;; *) out+=$b$c ;; esac
  done
  printf '%s' "$out$s"
}

# json_true <key> <json>: succeeds when "<key>": true appears in the text (any spacing).
json_true() {
  local re="\"$1\"[[:space:]]*:[[:space:]]*true"
  [[ $2 =~ $re ]]
}

# skill_gate_open <skill>: succeeds when a PreToolUse gate has nothing to ask: $INPUT names no session or transcript,
# or the transcript shows <skill> loaded by a Skill call or its slash command (the contract's text naming it is not a
# load). Otherwise sets SID and fails.
skill_gate_open() {
  local re='"session_id"[[:space:]]*:[[:space:]]*"([^"/\\]+)"' t
  [[ $INPUT =~ $re ]] || return 0; SID=${BASH_REMATCH[1]}
  re='"transcript_path"[[:space:]]*:[[:space:]]*"(([^"\\]|\\.)*)"'; [[ $INPUT =~ $re ]] || return 0; t=${BASH_REMATCH[1]//\\\\/\\}
  grep -qE "\"name\":\"Skill\",\"input\":\\{\"skill\":\"([a-z0-9-]+:)?$1\"|<command-name>/?([a-z0-9-]+:)?$1<" "$t" 2>/dev/null
}

# deny_tool <message>: prints the PreToolUse reply that denies the call, with <message> as the reason.
deny_tool() {
  printf '{"hookSpecificOutput":{"hookEventName":"PreToolUse","permissionDecision":"deny","permissionDecisionReason":"%s"}}\n' "$(escape_for_json "$1")"
}

# hook_block <claude|cursor> <message>: prints the stop reply, Claude's block or Cursor's followup_message.
hook_block() {
  if [ "$1" = claude ]; then printf '{"decision":"block","reason":"%s"}\n' "$(escape_for_json "$2")"
  else printf '{"followup_message":"%s"}\n' "$(escape_for_json "$2")"; fi
}
