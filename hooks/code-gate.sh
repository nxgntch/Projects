#!/bin/bash
# ponytail + test-driven-development: PreToolUse hook on Write and Edit. In a session that never loaded both skills, the
# first edit of a file that is not Markdown is denied with one line naming them; a second one goes through. Codex reads
# the same hooks.json but has no Skill tool, so there it asks once per session whatever was loaded. Always exits 0.
. "$(dirname "$0")/json.sh"
INPUT=''; [ -t 0 ] || INPUT="$(cat)"
pass() { echo '{}'; exit 0; }

re='"file_path"[[:space:]]*:[[:space:]]*"(([^"\\]|\\.)*)"'; [[ $INPUT =~ $re ]] || pass
case ${BASH_REMATCH[1]} in *.md|*.MD|*.mdx|*.markdown) pass ;; esac
gate_asked pwf-code-gate || { skill_gate_open ponytail && skill_gate_open test-driven-development; } && pass
ASKED="${XDG_CACHE_HOME:-${HOME:-/tmp}/.cache}/pwf-code-gate/$SID"
{ mkdir -p "${ASKED%/*}" && : > "$ASKED"; } 2>/dev/null
deny_tool "[ponytail] Changing code: load projects:ponytail and projects:test-driven-development first and follow them (the contract's Implementation rule); Markdown files are never asked. The edit was not made: send it again. If the user turned ponytail off, or this is no code change, say so and send it again. Asked once per session."
exit 0
