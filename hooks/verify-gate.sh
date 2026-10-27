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
  re='"command"[[:space:]]*:[[:space:]]*"(([^"\\]|\\.)*)"'; [[ $INPUT =~ $re ]] || pass; CMD=${BASH_REMATCH[1]}
  re='(^|[^[:alnum:]_.-])(git([[:space:]]+[^[:space:];&|]+)*[[:space:]]+(commit|push)|gh[[:space:]]+pr[[:space:]]+create)([^[:alnum:]_-]|$)'
  [[ $CMD =~ $re ]] || pass
fi
re='"session_id"[[:space:]]*:[[:space:]]*"([^"/\\]+)"'; [[ $INPUT =~ $re ]] || pass; SID=${BASH_REMATCH[1]}
re='"transcript_path"[[:space:]]*:[[:space:]]*"(([^"\\]|\\.)*)"'; [[ $INPUT =~ $re ]] || pass; T=${BASH_REMATCH[1]//\\\\/\\}
# A Skill call or slash command that loaded it; the contract's text naming it is not a load.
grep -qE '"name":"Skill","input":\{"skill":"([a-z0-9-]+:)?verification-before-completion"|<command-name>/?([a-z0-9-]+:)?verification-before-completion<' "$T" 2>/dev/null && pass
ASKED="${XDG_CACHE_HOME:-${HOME:-/tmp}/.cache}/pwf-verify-gate/$SID"
[ -e "$ASKED" ] && pass
{ mkdir -p "${ASKED%/*}" && : > "$ASKED"; } 2>/dev/null
MSG="$(escape_for_json "[verification-before-completion] A commit, push or pull request says the work is in a state: load projects:verification-before-completion first and run its gate (the full check, fresh, its output read). Committing work in progress on request, or already verified another way: say so and run it again. Nothing in this command ran: re-send all of it, not only the part that commits. Asked once per session.")"
echo "{\"hookSpecificOutput\":{\"hookEventName\":\"PreToolUse\",\"permissionDecision\":\"deny\",\"permissionDecisionReason\":\"$MSG\"}}"
exit 0
