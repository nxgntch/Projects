#!/usr/bin/env bash
# UserPromptSubmit (hook JSON on stdin): when the prompt carries an opted-in skill's trigger phrase (config
# skillTriggers, rendered to skill-triggers.tsv), one line telling the model to load that skill; else nothing.
# Always exits 0: a hook must never stop a prompt.

case "$0" in
  */*|*\\*) SCRIPT_DIR="$(cd "${0%[/\\]*}" && pwd)" ;;
  *) SCRIPT_DIR="$(pwd)" ;;
esac

. "$SCRIPT_DIR/json.sh"
[ -f "$SCRIPT_DIR/skill-triggers.tsv" ] || exit 0
input=$(cat)
re='"prompt"[[:space:]]*:[[:space:]]*"(([^"\]|\\.)*)"'
[[ $input =~ $re ]] || exit 0
prompt=$(unescape_json "${BASH_REMATCH[1]}")
shopt -s nocasematch
seen=' '
while IFS=$'\t' read -r skill pattern; do
  case $skill in '#'*|'') continue ;; esac
  case $seen in *" $skill "*) continue ;; esac
  if [[ $prompt =~ $pattern ]]; then
    seen+="$skill "
    printf 'This prompt carries the trigger of %s: load it with the Skill tool (with no Skill tool, read its SKILL.md) before replying, unless the prompt negates the trigger (as with "do not" or "no need to") or its description rules this prompt out.\n' "$skill"
  fi
done < "$SCRIPT_DIR/skill-triggers.tsv"
exit 0
