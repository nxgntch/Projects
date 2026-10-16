#!/usr/bin/env bash
# The vendored ui-ux-pro-max skill searches its local data and persists a design system.
set -e
export PYTHONDONTWRITEBYTECODE=1  # keep __pycache__ out of the shipped skill folder
cd "$(dirname "$0")/.."
T=$(mktemp -d)
trap 'rm -rf "$T"' EXIT
S="$PWD/skills/ui-ux-pro-max/scripts/search.py"

(cd "$T" && python3 "$S" "modal focus" --domain ux -n 1) | grep -qF '**Source:** ux-guidelines.csv'

(cd / && python3 "$S" "saas dashboard" --design-system --persist -p "Demo App" --output-dir "$T/my proj" >/dev/null)
M="$T/my proj/design-system/demo-app/MASTER.md"
[ -s "$M" ]
before=$(cksum < "$M")
(cd / && python3 "$S" "fintech" --design-system --persist -p "Demo App" --output-dir "$T/my proj" >/dev/null)
[ "$(cksum < "$M")" = "$before" ]

[ "$(wc -c < skills/ui-ux-pro-max/SKILL.md)" -le 20000 ]
! grep -q 'CLAUDE_PLUGIN_ROOT' skills/ui-ux-pro-max/SKILL.md
! ls skills/ui-ux-pro-max/scripts/validate_data.py skills/ui-ux-pro-max/data/*.json 2>/dev/null

for f in brainstorming writing-plans verification-before-completion; do
  grep -qF 'projects:ui-ux-pro-max' "skills/$f/SKILL.md"
done
for f in brainstorming writing-plans; do
  grep -qF 'MASTER.md' "skills/$f/SKILL.md"
done
echo PASS
