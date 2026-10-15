#!/usr/bin/env bash
# task-observer hooks. Always exits 0: a hook must never stop a session.
#   observe.sh status          session start: one line on the log's review state, or nothing
#   observe.sh skill [claude]  after a Skill call (hook JSON on stdin): the skill's open observations, else {}
# The log root is PWF_OBSERVE_ROOT, as in the skill's scripts; a relative root counts as no log.

case "$0" in
  */*|*\\*) SCRIPT_DIR="$(cd "${0%[/\\]*}" && pwd)" ;;
  *) SCRIPT_DIR="$(pwd)" ;;
esac

root="${PWF_OBSERVE_ROOT:-$HOME/.projects}"
d="$root/skill-observations"
case "$root" in (/*|[A-Za-z]:[/\\]*) ;; (*) d= ;; esac

escape_for_json() {
  local s="$1"
  s="${s//\\/\\\\}"
  s="${s//\"/\\\"}"
  s="${s//$'\n'/\\n}"
  s="${s//$'\r'/\\r}"
  s="${s//$'\t'/\\t}"
  printf '%s' "$s"
}

status() {
  local msg= n last days cutoff stopped
  if [ -n "$d" ] && [ -d "$d/observation-log" ]; then
    # Frontmatter only, as skill-load.sh reads it: open is any status but actioned, declined, superseded or parked, a missing one included.
    n=$(find "$d/observation-log" -maxdepth 1 -name '*.md' -exec awk '
      FNR == 1 { rs = 0; sub(/^\357\273\277/, ""); if ($0 !~ /^---[[:space:]]*$/) nextfile; next }
      /^---[[:space:]]*$/ { if (!rs) print "o"; nextfile }
      /^status:[[:space:]]*["\047]?(actioned|declined|superseded|parked)["\047]?[[:space:]]*(#.*)?$/ { rs = 1 }' {} + | wc -l | tr -d ' ')
    last=$(head -n 1 "$d/last-review-date.txt" 2>/dev/null | tr -d '[:space:]')
    case "$last" in ([0-9][0-9][0-9][0-9]-[0-9][0-9]-[0-9][0-9]) ;; (*) last=never ;; esac
    msg="[task-observer] $n open observations; last review: $last."
    if [ "$n" -gt 0 ]; then
      days="${PWF_REVIEW_DAYS:-7}"
      case "$days" in (''|*[!0-9]*) days=7 ;; esac
      cutoff=$(date -d "$days days ago" +%F 2>/dev/null || date -v-"$days"d +%F 2>/dev/null)
      # An existing review-started.txt not reading "completed" is a review that stopped: due.
      stopped=
      [ -f "$d/review-started.txt" ] && case "$(head -n 1 "$d/review-started.txt")" in (completed*) ;; (*) stopped=1 ;; esac
      # ISO dates sort as text; the review is due when the cutoff is the later (or the same) one.
      if [ -n "$stopped" ] || [ "$last" = never ] || [ "$(printf '%s\n%s\n' "$last" "$cutoff" | LC_ALL=C sort | tail -n 1)" = "$cutoff" ]; then
        msg="$msg Offer the review."
      fi
    fi
  fi
  if [ -n "${CLAUDE_CODE_REMOTE:-}" ]; then
    [ -n "$msg" ] || msg="[task-observer]"
    msg="$msg This cloud container is discarded at the end: also put each observation in full in your final reply."
  fi
  [ -z "$msg" ] || printf '%s\n' "$msg"
}

skill() {
  local name out ctx
  name=$(sed -n 's/.*"skill"[[:space:]]*:[[:space:]]*"\([^"]*\)".*/\1/p' | head -n 1)
  out=
  [ -z "$name" ] || out=$(bash "$SCRIPT_DIR/../skills/task-observer/scripts/skill-load.sh" "$name" 2>/dev/null) || out=
  case "$out" in
    (*$'\n'*) ;;                      # the count line alone means no open observations
    (*) echo '{}'; return ;;
  esac
  ctx=$(escape_for_json "$out"$'\n'"Read these bodies in $d/observation-log/ and apply them to this task.")
  if [ "${1:-}" = "claude" ]; then
    printf '{"hookSpecificOutput":{"hookEventName":"PostToolUse","additionalContext":"%s"}}\n' "$ctx"
  else
    printf '{"additional_context":"%s"}\n' "$ctx"
  fi
}

case "${1:-}" in
  status) status ;;
  skill) skill "${2:-}" ;;
  *) echo "usage: observe.sh status | skill [claude]" >&2 ;;
esac
exit 0
