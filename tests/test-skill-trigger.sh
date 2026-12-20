#!/usr/bin/env bash
# skill-trigger.sh: a prompt carrying an opted-in skill's trigger (config skillTriggers) names that skill once; any other prompt, bad input or a missing triggers file prints nothing.
. "$(dirname "$0")/lib.bash"
H="$ROOT/hooks/skill-trigger.sh"; P=$(get plugin.name)
send() { printf '{"session_id":"s","hook_event_name":"UserPromptSubmit","prompt":"%s"}' "$1" | bash "$H"; }
out=$(send 'Keep it short for the rest of this chat. Why does items[len(items)] fail?'); has "$out" "$P:terse"; lacks "$out" "$P:executing-plans"
has "$out" 'unless its description rules this prompt out'
out=$(send 'BE BRIEF: what is a mutex?'); has "$out" "$P:terse"
out=$(send 'Execute this approved implementation plan yourself, task by task.'); has "$out" "$P:executing-plans"
out=$(send 'Say \"hi\" and keep it short'); has "$out" "$P:terse"       # the extractor reads past an escaped quote
out=$(send 'Why?\nBe brief.'); has "$out" "$P:terse"                      # decoded: raw text puts an n before the trigger
out=$(send 'Be brief and keep it short'); [ "$(grep -o "$P:terse" <<< "$out" | wc -l)" -eq 1 ] || fail "named more than once: $out"
for p in 'Why does my script raise IndexError?' 'Speed up this loop' "/$P:terse" 'Explain the query planner' 'Could you maybe briefly explain X?'; do
  out=$(send "$p"); [ -z "$out" ] || fail "no trigger in '$p', yet: $out"
done
exits 0 bash "$H" <<< 'not json'; [ -z "$out" ] || fail "bad JSON printed: $out"
mkdir "$TMP/h"; cp "$H" "$ROOT/hooks/json.sh" "$TMP/h/"
exits 0 bash "$TMP/h/skill-trigger.sh" <<< '{"prompt":"keep it short"}'; [ -z "$out" ] || fail "no triggers file, yet: $out"
big=$(head -c 200000 /dev/zero | tr '\0' a); SECONDS=0
out=$(send "$big keep it short"); has "$out" "$P:terse"; [ "$SECONDS" -lt 3 ] || fail "200 KB prompt took ${SECONDS}s"
echo "test-skill-trigger: ok"
