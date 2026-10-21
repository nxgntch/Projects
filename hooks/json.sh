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

# json_true <key> <json>: succeeds when "<key>": true appears in the text (any spacing).
json_true() {
  local re="\"$1\"[[:space:]]*:[[:space:]]*true"
  [[ $2 =~ $re ]]
}

# hook_block <claude|cursor> <message>: prints the stop reply, Claude's block or Cursor's followup_message.
hook_block() {
  if [ "$1" = claude ]; then printf '{"decision":"block","reason":"%s"}\n' "$(escape_for_json "$2")"
  else printf '{"followup_message":"%s"}\n' "$(escape_for_json "$2")"; fi
}
