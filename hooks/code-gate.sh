#!/bin/bash
# ponytail + test-driven-development: PreToolUse hook on Write, Edit and NotebookEdit. In a session that never loaded both skills, the
# first edit of a project file (a notebook cell included) that is not Markdown is denied with one line naming them; a second one goes through. Codex reads
# the same hooks.json but has no Skill tool, so there it asks once per session whatever was loaded. Always exits 0.
. "$(dirname "$0")/json.sh"
INPUT=''; [ -t 0 ] || INPUT="$(cat)"

re='"(file_path|notebook_path)"[[:space:]]*:[[:space:]]*"(([^"\\]|\\.)*)"'; [[ $INPUT =~ $re ]] || pass   # NotebookEdit names its file notebook_path
case ${BASH_REMATCH[2]} in *.md|*.MD|*.mdx|*.markdown) pass ;; esac
# A file outside the project (a scratch or temp file) is no change to the code this workflow governs.
# shortcut: a Windows path (C:\...) is always treated as inside the project, as before; compare drive paths if one is ever asked about.
f=${BASH_REMATCH[2]}; dir=${CLAUDE_PROJECT_DIR:-${CURSOR_PROJECT_DIR:-}}
[ -n "$dir" ] && case $f in /*) case $f in "${dir%/}"|"${dir%/}"/*) ;; *) pass ;; esac ;; esac
gate_asked pwf-code-gate || { skill_gate_open ponytail && skill_gate_open test-driven-development; } && pass
gate_deny pwf-code-gate "[ponytail] Changing code: load projects:ponytail and projects:test-driven-development first and follow them (the contract's Implementation rule); Markdown files are never asked. The edit was not made: send it again. If the user turned ponytail off, or this is no code change, say so and send it again. Asked once per session."
exit 0
