# verify-gate.bash: what test-verify-gate.sh and test-verify-gate-limits.sh share, sourced after lib.bash: transcripts with
# and without the skill loaded ($T), a repo with hooks ($H/p), and ways to run the gate.
T=$(mktemp -d "$TMP/XXXXXX")
printf '%s\n' '{"type":"user","message":{"content":"push it; the contract names verification-before-completion"}}' > "$T/plain.jsonl"
cp "$T/plain.jsonl" "$T/verified.jsonl"
skill_line verification-before-completion >> "$T/verified.jsonl"
cp "$T/plain.jsonl" "$T/slash.jsonl"; slash_line verification-before-completion >> "$T/slash.jsonl"
gate() { bash "$ROOT/hooks/verify-gate.sh"; }
run() { printf '{"session_id":"%s","transcript_path":"%s","tool_name":"Bash","tool_input":{"command":"%s","description":"x"}}' "$1" "$T/$2.jsonl" "$3" | gate; }
H=$(mktemp -d "$TMP/XXXXXX"); git init -q "$H/p"
hooks_on() { mkdir -p "$H/p/.githooks"; printf '#!/bin/sh\n' > "$H/p/.githooks/pre-commit"; printf '#!/bin/sh\n' > "$H/p/.githooks/pre-push"; chmod +x "$H/p/.githooks/"*; git -C "$H/p" config core.hooksPath .githooks; }
start() { (cd "$1" && printf '{"session_id":"%s","source":"%s"}' "$2" "${3:-startup}" | bash "$ROOT/hooks/superpowers-session-start.sh" claude >/dev/null); }
# hcmd <session> <command>: the gate on a command run in $H/p, whose hooks that session recorded.
hcmd() { printf '{"session_id":"%s","transcript_path":"%s","tool_name":"Bash","tool_input":{"command":"%s"}}' "$1" "$T/verified.jsonl" "$2" | CLAUDE_PROJECT_DIR="$H/p" gate; }
