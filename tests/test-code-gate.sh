#!/usr/bin/env bash
# code-gate.sh: the first Write, Edit, NotebookEdit (not a Markdown cell) or Codex apply_patch of a project file that is not Markdown, in a session that never loaded both ponytail and
# test-driven-development, is denied once, naming both; a Markdown file, a file outside the project, a second try, or a session that
# loaded both goes through.
. "$(dirname "$0")/lib.bash"
T=$(mktemp -d "$TMP/XXXXXX")
printf '%s\n' '{"type":"user","message":{"content":"add it"}}' > "$T/plain.jsonl"
{ cat "$T/plain.jsonl"; skill_line ponytail; } > "$T/ponytail.jsonl"
{ cat "$T/ponytail.jsonl"; skill_line test-driven-development; } > "$T/both.jsonl"
edit() { printf '{"session_id":"%s","transcript_path":"%s","tool_name":"%s","tool_input":{"file_path":"%s"}}' "$1" "$T/$2.jsonl" "${4:-Edit}" "$3" | bash "$ROOT/hooks/code-gate.sh"; }
out=$(edit s1 plain src/app.py); has "$out" "$deny"; has "$out" projects:ponytail; has "$out" projects:test-driven-development
# The ask covers the batch it arrives in: a call within PWF_ASK_WINDOW seconds is refused too and keeps the ask's time;
# after it, or with a mark from before (empty), dated after now (a clock moved back) or a window of 0, the next call passes.
m=$XDG_CACHE_HOME/pwf-code-gate; t0=$(( $(date +%s) - 2 )); echo "$t0" > "$m/s1"   # 2s ago: still in the window
has "$(PWF_ASK_WINDOW=60 edit s1 plain src/app.py)" "$deny"; [ "$(cat "$m/s1")" = "$t0" ] || fail "a refused resend moved the gate's window"
echo $(( $(date +%s) - 10 )) > "$m/s1"; [ "$(edit s1 plain src/app.py)" = "{}" ] || fail "the gate still refused after its window"
: > "$m/s40"; [ "$(edit s40 plain src/app.py)" = "{}" ] || fail "an empty mark (written before the window) refused"
echo $(( $(date +%s) + 3600 )) > "$m/s41"; [ "$(edit s41 plain src/app.py)" = "{}" ] || fail "a mark dated after now refused"
has "$(PWF_ASK_WINDOW=0 edit s42 plain src/app.py)" "$deny"; [ "$(PWF_ASK_WINDOW=0 edit s42 plain src/app.py)" = "{}" ] || fail "PWF_ASK_WINDOW=0 refused the next call"
# Once asked, the gate reads no transcript: a read of this FIFO would block 5 s.
mkfifo "$T/fifo.jsonl"; s=$SECONDS; ( sleep 5; : > "$T/fifo.jsonl" ) & w=$!
out=$(edit s1 fifo src/app.py); kill "$w" 2>/dev/null || :
[ "$out" = "{}" ] && [ $((SECONDS - s)) -lt 4 ] || fail "code-gate read the transcript after it had asked: $out"
[ "$(edit s2 plain docs/specs/x.md Write)" = "{}" ] || fail "the gate denied a Markdown file"
for f in README.MD docs/page.mdx notes.markdown; do [ "$(edit s2 plain "$f")" = "{}" ] || fail "the gate denied a Markdown file: $f"; done
has "$(edit s2 plain src/app.py Write)" "$deny"
# A file outside the project (scratch, temp) is no project code change; a relative path, a lookalike prefix or no known project still asks.
[ "$(CLAUDE_PROJECT_DIR=/proj edit s5 plain /tmp/scratch/bench.sh Write)" = "{}" ] || fail "the gate asked about a file outside the project"
has "$(CLAUDE_PROJECT_DIR=/proj edit s6 plain /proj/src/app.py)" "$deny"
has "$(CLAUDE_PROJECT_DIR=/proj edit s7 plain src/app.py)" "$deny"
[ "$(CLAUDE_PROJECT_DIR=/proj edit s8 plain /proj-other/x.py)" = "{}" ] || fail "a lookalike prefix counted as inside the project"
[ "$(CURSOR_PROJECT_DIR=/proj edit s9 plain /tmp/x.py)" = "{}" ] || fail "the gate ignored Cursor's project dir"
has "$(edit s10 plain /tmp/x.py)" "$deny"   # no project dir known: unchanged
has "$(edit s3 ponytail src/app.py)" "$deny"
[ "$(edit s4 both src/app.py)" = "{}" ] || fail "the gate denied an edit after both skills loaded"
# A notebook cell is code too: NotebookEdit names its file as notebook_path.
nb() { printf '{"session_id":"%s","transcript_path":"%s","tool_name":"NotebookEdit","tool_input":{"notebook_path":"%s","new_source":"x"}}' "$1" "$T/$2.jsonl" "$3" | bash "$ROOT/hooks/code-gate.sh"; }
has "$(nb s11 plain analysis.ipynb)" "$deny"
[ "$(nb s12 both analysis.ipynb)" = "{}" ] || fail "the gate denied a notebook edit after both skills loaded"
[ "$(CLAUDE_PROJECT_DIR=/proj nb s13 plain /tmp/scratch.ipynb)" = "{}" ] || fail "the gate asked about a notebook outside the project"
get hooks.matcher | grep -qxF 'Write|Edit|NotebookEdit' || fail "no hook row sends NotebookEdit to code-gate.sh"
# A Markdown notebook cell is prose, as a Markdown file is.
[ "$(printf '{"session_id":"s14","transcript_path":"%s","tool_name":"NotebookEdit","tool_input":{"notebook_path":"a.ipynb","cell_type":"markdown","new_source":"x"}}' "$T/plain.jsonl" | bash "$ROOT/hooks/code-gate.sh")" = "{}" ] || fail "the gate asked about a Markdown notebook cell"
# Codex sends file edits as apply_patch (Edit and Write are its matcher aliases), the patch text in tool_input.command.
patch() { printf '{"session_id":"%s","transcript_path":"%s","tool_name":"apply_patch","tool_input":{"command":"*** Begin Patch\\n%s*** End Patch"}}' "$1" "$T/plain.jsonl" "$2" | bash "$ROOT/hooks/code-gate.sh"; }
has "$(patch s15 '*** Update File: src/app.py\n@@\n-a\n+b\n')" "$deny"
[ "$(patch s16 '*** Update File: docs/x.md\n@@\n-a\n+b\n')" = "{}" ] || fail "the gate asked about a patch that changes only Markdown"
has "$(patch s17 '*** Add File: notes.md\n+x\n*** Delete File: src/old.py\n')" "$deny"
has "$(patch s18 '*** Update File: notes.md\n*** Move to: src/notes.py\n@@\n-a\n+b\n')" "$deny"
[ "$(CLAUDE_PROJECT_DIR=/proj patch s19 '*** Add File: /tmp/scratch.py\n+x\n')" = "{}" ] || fail "the gate asked about a patch outside the project"
# Codex sends the session folder as cwd; with no project folder set, it is the project.
cw() { printf '{"session_id":"%s","transcript_path":"%s","tool_name":"apply_patch",%s"tool_input":{"command":"*** Begin Patch\\n*** Add File: /tmp/scratch.py\\n+x\\n*** End Patch"}}' "$1" "$T/plain.jsonl" "$2" | bash "$ROOT/hooks/code-gate.sh"; }
[ "$(cw s20 '"cwd":"/proj",')" = "{}" ] || fail "the gate asked about a file outside the cwd it was given"
has "$(cw s21 '')" "$deny"
# An existing cell edited without cell_type: the notebook (Jupyter's layout) says what the cell is.
printf '{\n "cells": [\n  {\n   "cell_type": "markdown",\n   "id": "x1",\n   "metadata": {},\n   "source": []\n  },\n  {\n   "cell_type": "code",\n   "execution_count": null,\n   "id": "c1",\n   "source": []\n  }\n ]\n}\n' > "$T/n.ipynb"
cell() { printf '{"session_id":"%s","transcript_path":"%s","tool_name":"NotebookEdit","tool_input":{"notebook_path":"%s","cell_id":"%s","new_source":"x"}}' "$1" "$T/plain.jsonl" "$2" "$3" | bash "$ROOT/hooks/code-gate.sh"; }
[ "$(cell s30 "$T/n.ipynb" x1)" = "{}" ] || fail "the gate asked about an existing Markdown cell"
has "$(cell s31 "$T/n.ipynb" c1)" "$deny"
has "$(cell s32 "$T/none.ipynb" x1)" "$deny"
# An insert or a replace that sends cell_type code is code, whatever cell_id it names.
has "$(printf '{"session_id":"s33","transcript_path":"%s","tool_name":"NotebookEdit","tool_input":{"notebook_path":"%s","cell_id":"x1","cell_type":"code","edit_mode":"insert","new_source":"x"}}' "$T/plain.jsonl" "$T/n.ipynb" | bash "$ROOT/hooks/code-gate.sh")" "$deny"
# A layout with "id" before "cell_type": a code cell after a Markdown cell is asked, not given the Markdown cell's type.
printf '{\n "cells": [\n  {\n   "id": "m1",\n   "cell_type": "markdown"\n  },\n  {\n   "id": "k1",\n   "cell_type": "code"\n  }\n ]\n}\n' > "$T/o.ipynb"
has "$(cell s34 "$T/o.ipynb" k1)" "$deny"
[ "$(echo '{}' | bash "$ROOT/hooks/code-gate.sh")" = "{}" ] || fail "the gate denied a call with no session or transcript"
echo PASS
