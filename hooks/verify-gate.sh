#!/bin/bash
# verification-before-completion: PreToolUse hook on Bash and on a pull request tool call. In a session that never loaded
# verification-before-completion, the first git commit, git push or pull request is denied with one line naming the skill;
# a second one goes through. Codex reads the same hooks.json but has no Skill tool, so there it asks once per session
# whatever was loaded. Always exits 0.
. "$(dirname "$0")/json.sh"
INPUT=''; [ -t 0 ] || INPUT="$(cat)"
pass() { echo '{}'; exit 0; }

re='"tool_name"[[:space:]]*:[[:space:]]*"Bash"'
if [[ $INPUT =~ $re ]]; then
  re='"command"[[:space:]]*:[[:space:]]*"(([^"\\]|\\.)*)"'; [[ $INPUT =~ $re ]] || pass
  # The command as the shell reads it: decoded, so a commit on a later line counts, and with heredoc bodies (data) dropped.
  CMD=$(printf '%s\n' "$(unescape_json "${BASH_REMATCH[1]}")" | awk '
    w != "" { t = $0; if (tabs) sub(/^\t+/, "", t); if (t == w) w = ""; next }
    { print }
    match($0, /(^|[^<])<<-?[ \t]*["\047\\]?[A-Za-z_][A-Za-z0-9_]*/) {
      w = substr($0, RSTART, RLENGTH); tabs = w ~ /<<-/; sub(/^.*<<-?[ \t]*["\047\\]?/, "", w) }')
  re='(^|[^[:alnum:]_.-])(git([[:space:]]+[^[:space:];&|]+)*[[:space:]]+(commit|push)|gh[[:space:]]+pr[[:space:]]+create)([^[:alnum:]_-]|$)'
  [[ $CMD =~ $re ]] || pass
fi
skill_gate_open verification-before-completion && pass
ASKED="${XDG_CACHE_HOME:-${HOME:-/tmp}/.cache}/pwf-verify-gate/$SID"
[ -e "$ASKED" ] && pass
{ mkdir -p "${ASKED%/*}" && : > "$ASKED"; } 2>/dev/null
deny_tool "[verification-before-completion] A commit, push or pull request says the work is in a state: load projects:verification-before-completion first and run its gate (the full check, fresh, its output read). Committing work in progress on request, or already verified another way: say so and run it again. Nothing in this command ran: re-send all of it, not only the part that commits. Asked once per session."
exit 0
