#!/usr/bin/env bash
# skill-trigger.sh: a prompt carrying an opted-in skill's trigger (config skillTriggers) names that skill once; any other prompt, bad input or a missing triggers file prints nothing.
. "$(dirname "$0")/lib.bash"
H="$ROOT/hooks/skill-trigger.sh"; P=$(get plugin.name)
send() { printf '{"session_id":"s","hook_event_name":"UserPromptSubmit","prompt":"%s"}' "$1" | bash "$H"; }
out=$(send 'Keep it short for the rest of this chat. Why does items[len(items)] fail?'); has "$out" "$P:terse"; lacks "$out" "$P:executing-plans"
has "$out" 'or its description rules this prompt out'
has "$out" 'with no Skill tool, read its SKILL.md'   # Codex runs this hook but has no Skill tool
out=$(send 'BE BRIEF: what is a mutex?'); has "$out" "$P:terse"
out=$(send 'Execute this approved implementation plan yourself, task by task.'); has "$out" "$P:executing-plans"
out=$(send 'Say \"hi\" and keep it short'); has "$out" "$P:terse"       # the extractor reads past an escaped quote
out=$(send 'Why?\nBe brief.'); has "$out" "$P:terse"                      # decoded: raw text puts an n before the trigger
out=$(send 'Be brief and keep it short'); [ "$(grep -o "$P:terse" <<< "$out" | wc -l)" -eq 1 ] || fail "named more than once: $out"
for p in 'Why does my script raise IndexError?' 'Speed up this loop' "/$P:terse" 'Explain the query planner' 'Could you maybe briefly explain X?'; do
  out=$(send "$p"); [ -z "$out" ] || fail "no trigger in '$p', yet: $out"
done
# Every branch of every pattern fires...
expect() { local skill=$1 miss=; shift; for p in "$@"; do out=$(send "$p"); [[ $out == *"$P:$skill"* ]] || miss+=" [$p]"; done; [ -z "$miss" ] || fail "$skill trigger missed:$miss"; }
expect terse 'Keep answers short' 'keep replies brief' 'Keep responses short.' 'Be terse.' 'terse mode, please'
expect executing-plans 'Carry out the plan.' 'execute my plan' 'Execute our whole attached plan now' 'execute the above plan' 'execute the following implementation plan' 'execute the approved plan'
# ...each word guard alone keeps a word that contains the phrase quiet...
quiet() { local loud=; for p in "$@"; do out=$(send "$p"); [ -z "$out" ] || loud+=" [$p]"; done; [ -z "$loud" ] || fail "fired on a near-miss:$loud"; }
quiet 'upkeep it short' 'maybe brief' 'be briefer' 'be terser' 'miscarry out the plan' 'execute the approved implementation attached plan' \
  'execute the unapproved plan' 'execute the aboveground plan' 'execute the wholesale plan' 'execute the implementations plan' 'execute the reattached plan' 'execute the followings plan' 'nonterse mode' 'reexecute this plan' 'execute this planner'
# ...a technical question that only mentions a plan or answer length stays quiet...
quiet 'How does Postgres execute the query plan so slowly?' 'Why does terraform apply not execute the terraform plan I saved?' \
  'Can you execute the test plan in docs/test-plan.md?' 'Why does the new model use fewer tokens than the old one?' 'Why do newer models give shorter answers?'
# ...and a negated request still fires (ERE can't tell a negation), with the line saying a negation rules the skill out.
for p in "Don't keep it short" 'no need to be brief' "Don't be terse" 'no terse mode' "Don't execute this plan" "don't carry out the plan"; do
  out=$(send "$p"); has "$out" 'unless the prompt negates the trigger'
done
exits 0 bash "$H" <<< 'not json'; [ -z "$out" ] || fail "bad JSON printed: $out"
mkdir "$TMP/h"; cp "$H" "$ROOT/hooks/json.sh" "$TMP/h/"
exits 0 bash "$TMP/h/skill-trigger.sh" <<< '{"prompt":"keep it short"}'; [ -z "$out" ] || fail "no triggers file, yet: $out"
big=$(head -c 200000 /dev/zero | tr '\0' a); SECONDS=0
out=$(send "$big keep it short"); has "$out" "$P:terse"; [ "$SECONDS" -lt 3 ] || fail "200 KB prompt took ${SECONDS}s"
echo "test-skill-trigger: ok"
