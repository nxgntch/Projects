#!/bin/bash
# requesting-code-review: PreToolUse hook on a merge or auto-merge tool call, and on Bash for gh pr merge or a gh api
# write to pulls/<n>/merge (from Bash, gh pr merge is tracked by its number only). In a session that never loaded
# requesting-code-review, the first merge of each pull request (by owner, repo and number) is denied with one line
# naming the skill; a second call goes through. Codex reads the same hooks.json but has no Skill tool, so there it asks
# once per pull request whatever was loaded. The pre-push review checks a diff, not the work against its requirements,
# so it does not stand in.
# Always exits 0.
. "$(dirname "$0")/json.sh"
INPUT=''; [ -t 0 ] || INPUT="$(cat)"

re='"tool_name"[[:space:]]*:[[:space:]]*"Bash"'
if [[ $INPUT =~ $re ]]; then
  # A merge from Bash: gh pr merge [<n>] (not --help), or gh api writing to repos/<o>/<r>/pulls/<n>/merge.
  re='"command"[[:space:]]*:[[:space:]]*"(([^"\\]|\\.)*)"'; [[ $INPUT =~ $re ]] || pass
  # shortcut: quoted text naming gh pr merge after a ; & | or line start (a commit message) is asked about once; quotes
  # are not paired here, since a stray one (an apostrophe in a heredoc or comment) would hide a real merge.
  CMD=$(unescape_json "${BASH_REMATCH[1]}")
  nl=$'\n'; R=${CMD//$'\\\n'/}; [ "$R" = "$CMD" ] || CMD=$R$nl$CMD   # a continued line joins, or not after a # comment: both readings
  [[ $CMD != *gh*api* ]] || CMD=$(quoted_words "$(no_heredocs "$CMD")")$nl$CMD   # and with a quoted ; & | splitting nothing
  re="(^|[;&|(${nl}])[[:space:]]*([A-Za-z_][A-Za-z0-9_]*=[^[:space:]]*[[:space:]]+)*gh${GH_OPTS}[[:space:]]+pr[[:space:]]+merge(([[:space:]]+[^;&|${nl}]*)?)([;&|${nl}]|$)"
  api="(^|[(])[[:space:]]*([A-Za-z_][A-Za-z0-9_]*=[^[:space:]]*[[:space:]]+)*gh${GH_OPTS}[[:space:]]+api[[:space:]].*repos/([^/[:space:]]+)/([^/[:space:]]+)/pulls/([0-9]+)/merge.*"
  if [[ $CMD =~ $re ]]; then
    args=${BASH_REMATCH[${#BASH_REMATCH[@]}-3]}; [[ $args =~ (^|[[:space:]])(--help|-h)([[:space:]]|$) ]] && pass
    PR=any; re='(^|[[:space:]])([0-9]+)([[:space:]]|$)'; [[ $args =~ $re ]] && PR=${BASH_REMATCH[2]}
  else
    PR=   # each API call, flags after the path too: a read of the merge state is none
    IFS=$';&|\n' read -r -d '' -a calls <<< "$CMD" || :
    for s in "${calls[@]}"; do
      [[ $s == *api* && $s =~ $api ]] || continue
      n=${#BASH_REMATCH[@]}; pr="${BASH_REMATCH[n-3]}/${BASH_REMATCH[n-2]}/${BASH_REMATCH[n-1]}"
      ! gh_writes "${BASH_REMATCH[0]}" || { PR=$pr; break; }
    done
    [ -n "$PR" ] || pass
  fi
  skill_gate_open requesting-code-review && pass
else
  re='"tool_name"[[:space:]]*:[[:space:]]*"mcp__[^"]*(merge_pull_request|enable_pr_auto_merge)"'; [[ $INPUT =~ $re ]] || pass   # only a merge tool: the matcher is the harness's, and a TaskStop call once reached here
  skill_gate_open requesting-code-review && pass
  re='"(pullNumber|pull_number|number)"[[:space:]]*:[[:space:]]*"?([0-9]+)'; [[ $INPUT =~ $re ]] && PR=${BASH_REMATCH[2]} || PR=any
  for k in repo owner; do re="\"$k\"[[:space:]]*:[[:space:]]*\"([^\"]*)\""; [[ $INPUT =~ $re ]] && PR="${BASH_REMATCH[1]}/$PR"; done
fi
ASKED="$HOOK_CACHE/pwf-review-gate/$SID"
grep -qxF "$PR" "$ASKED" 2>/dev/null && pass
{ mkdir -p "${ASKED%/*}" && echo "$PR" >> "$ASKED"; } 2>/dev/null
deny_tool "[requesting-code-review] Merging your own work: load $CFG_PLUGIN:requesting-code-review first, so a fresh reviewer checks it against its requirements (the pre-push review checks the diff, not the requirements). Merging someone else's pull request, or reviewed another way: say so and merge again. Asked once per pull request."
exit 0
