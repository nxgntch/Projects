#!/bin/bash
# requesting-code-review: PreToolUse hook on a merge or auto-merge tool call. In a session that never loaded
# requesting-code-review, the first merge of each pull request (by owner, repo and number) is denied with one line
# naming the skill; a second call goes through. Codex reads the same hooks.json but has no Skill tool, so there it asks
# once per pull request whatever was loaded. The pre-push review checks a diff, not the work against its requirements,
# so it does not stand in.
# Always exits 0.
. "$(dirname "$0")/json.sh"
INPUT=''; [ -t 0 ] || INPUT="$(cat)"
pass() { echo '{}'; exit 0; }

skill_gate_open requesting-code-review && pass
re='"(pullNumber|pull_number|number)"[[:space:]]*:[[:space:]]*"?([0-9]+)'; [[ $INPUT =~ $re ]] && PR=${BASH_REMATCH[2]} || PR=any
for k in repo owner; do re="\"$k\"[[:space:]]*:[[:space:]]*\"([^\"]*)\""; [[ $INPUT =~ $re ]] && PR="${BASH_REMATCH[1]}/$PR"; done
ASKED="${XDG_CACHE_HOME:-${HOME:-/tmp}/.cache}/pwf-review-gate/$SID"
grep -qxF "$PR" "$ASKED" 2>/dev/null && pass
{ mkdir -p "${ASKED%/*}" && echo "$PR" >> "$ASKED"; } 2>/dev/null
deny_tool "[requesting-code-review] Merging your own work: load projects:requesting-code-review first, so a fresh reviewer checks it against its requirements (the pre-push review checks the diff, not the requirements). Merging someone else's pull request, or reviewed another way: say so and merge again. Asked once per pull request."
exit 0
