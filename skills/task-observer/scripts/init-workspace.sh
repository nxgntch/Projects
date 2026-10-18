#!/usr/bin/env bash
# init-workspace.sh — create the task-observer log, as one idempotent command.
#
# Usage:
#   bash scripts/init-workspace.sh
#
# The log root is the absolute path in PWF_OBSERVE_ROOT (its default is in
# docs/settings.md): the directory that holds skill-observations/. It is never
# resolved from the cwd, and may contain spaces.
#
# Creates skill-observations/ with observation-log/archive/,
# last-review-date.txt (the literal `never`) and cross-cutting-principles.md,
# whichever are missing, and appends one line to checkpoints.log naming what
# this run created (`created=none` on a re-run).
#
# Exit status: 0 done, 1 a part is still missing after the create, 2 refused
# because the root is not an absolute path.
#
# bash, not sh: case patterns are parenthesised for bash 3.2 (stock macOS).

set -u

root="${PWF_OBSERVE_ROOT:-$HOME/.projects}"
case $root in
  (/*|[A-Za-z]:[/\\]*) ;;
  (*) echo "PWF_OBSERVE_ROOT must be an ABSOLUTE path, never relative to the cwd: got '$root'" >&2; exit 2 ;;
esac

d="$root/skill-observations"   # may contain a space: every expansion stays quoted
c=; for x in observation-log observation-log/archive last-review-date.txt cross-cutting-principles.md; do [ -e "$d/$x" ] || c="$c${c:+,}$x"; done   # what this run creates
mkdir -p "$d/observation-log/archive"
[ -e "$d/last-review-date.txt" ] || printf 'never\n' > "$d/last-review-date.txt"   # the literal `never`, never a date: a date means a review actually ran
[ -e "$d/cross-cutting-principles.md" ] || printf '# Cross-Cutting Principles\n\nPrinciples that apply to all skills. Read as a mandatory checklist during\nany skill creation or regeneration.\n\n---\n\n## Active Principles\n' > "$d/cross-cutting-principles.md"
for x in observation-log observation-log/archive last-review-date.txt cross-cutting-principles.md; do
  [ -e "$d/$x" ] || { echo "WORKSPACE SETUP INCOMPLETE: $x"; exit 1; }
done
printf '%s [%s] workspace: created=%s\n' "$(date '+%F %H:%M')" "${PWD##*/}" "${c:-none}" >> "$d/checkpoints.log"
