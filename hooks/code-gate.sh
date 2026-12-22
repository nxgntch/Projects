#!/bin/bash
# ponytail + test-driven-development: PreToolUse hook on Write, Edit and NotebookEdit. In a session that never loaded both skills, the
# first edit of a project file (a code notebook cell included) that is not Markdown is denied with one line naming them, and so is the rest of
# its parallel batch; the next one after the refusal reached the transcript goes through. Codex reads the same hooks.json, sends its edits as apply_patch, and has no Skill tool, so there it asks once per
# session whatever was loaded. Always exits 0.
. "$(dirname "$0")/json.sh"
INPUT=''; [ -t 0 ] || INPUT="$(cat)"

# The files this edit touches: file_path, notebook_path, or each file a Codex apply_patch names (its patch text is
# tool_input.command; Edit and Write are its matcher aliases there).
re='"(file_path|notebook_path)"[[:space:]]*:[[:space:]]*"(([^"\\]|\\.)*)"'
if [[ $INPUT =~ $re ]]; then files=${BASH_REMATCH[2]}
else
  re='"command"[[:space:]]*:[[:space:]]*"(([^"\\]|\\.)*)"'; [[ $INPUT =~ $re ]] || pass
  files=$(unescape_json "${BASH_REMATCH[1]}" | sed -nE 's/^\*\*\* (Add File|Update File|Delete File|Move to): //p')
fi
# A Markdown notebook cell is prose: by its cell_type, or for an existing cell (cell_id only) by the notebook's own entry.
# shortcut: the notebook is read in Jupyter's layout ("cell_type" on its own line before the cell's "id"); another layout is asked.
re='"cell_type"[[:space:]]*:[[:space:]]*"markdown"'; [[ $INPUT =~ $re ]] && pass
re='"cell_id"[[:space:]]*:[[:space:]]*"([^"\\]*)"'
ct='"cell_type"[[:space:]]*:'
if [[ ! $INPUT =~ $ct ]] && [[ $files == *.ipynb ]] && [[ $INPUT =~ $re ]]; then   # only with no cell_type: an insert names its neighbour
  t=$(awk -v id="${BASH_REMATCH[1]}" '
    /^[[:space:]]*}/ { c = "" }   # a cell ended: its type does not carry to the next
    /"cell_type"[[:space:]]*:/ { c = $0; sub(/.*"cell_type"[[:space:]]*:[[:space:]]*"/, "", c); sub(/".*/, "", c) }
    /"id"[[:space:]]*:/ { i = $0; sub(/.*"id"[[:space:]]*:[[:space:]]*"/, "", i); sub(/".*/, "", i); if (i == id) { print c; exit } }' "$files" 2>/dev/null)
  [ "$t" != markdown ] || pass
fi
# Markdown is never asked, nor a file outside the project (a scratch or temp file): no change to the code this workflow governs.
# shortcut: a Windows path (C:\...) is always treated as inside the project, as before; compare drive paths if one is ever asked about.
dir=$(project_dir); code=
while IFS= read -r f; do
  case $f in ''|*.md|*.MD|*.mdx|*.markdown) continue ;; esac
  [ -n "$dir" ] && case $f in /*) case $f in "${dir%/}"|"${dir%/}"/*) ;; *) continue ;; esac ;; esac
  code=1
done <<< "$files"
[ -n "$code" ] || pass
gate_asked pwf-code-gate || { skill_gate_open ponytail && skill_gate_open test-driven-development; } && pass
gate_deny pwf-code-gate "[ponytail] Changing code: load $CFG_PLUGIN:ponytail and $CFG_PLUGIN:test-driven-development first and follow them (the contract's Implementation rule); Markdown files are never asked. The edit was not made: send it again. If the user turned ponytail off, or this is no code change, say so and send it again. Asked once per session."
exit 0
