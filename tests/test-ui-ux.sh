#!/usr/bin/env bash
# The vendored ui-ux-pro-max skill searches its local data and persists a design system.
set -e
export PYTHONDONTWRITEBYTECODE=1  # keep __pycache__ out of the shipped skill folder
cd "$(dirname "$0")/.."
T=$(mktemp -d)
trap 'rm -rf "$T"' EXIT
S="$PWD/skills/ui-ux-pro-max/scripts/search.py"

fail() { echo "FAIL: $1"; exit 1; }

(cd "$T" && python3 "$S" "modal focus" --domain ux -n 1) | grep -qF '**Source:** ux-guidelines.csv' || fail "domain search finds no ux-guidelines.csv result"

(cd / && python3 "$S" "saas dashboard" --design-system --persist -p "Demo App" --output-dir "$T/my proj" >/dev/null) || fail "persist run from / with a space in --output-dir"
M="$T/my proj/design-system/demo-app/MASTER.md"
[ -s "$M" ] || fail "MASTER.md not written at design-system/demo-app/"
before=$(cksum < "$M")
(cd / && python3 "$S" "fintech" --design-system --persist -p "Demo App" --output-dir "$T/my proj" >/dev/null) || fail "second persist run"
[ "$(cksum < "$M")" = "$before" ] || fail "second persist changed MASTER.md"

[ "$(wc -c < skills/ui-ux-pro-max/SKILL.md)" -le 20000 ] || fail "SKILL.md is over 20000 bytes"
if grep -q 'CLAUDE_PLUGIN_ROOT' skills/ui-ux-pro-max/SKILL.md; then fail "SKILL.md names CLAUDE_PLUGIN_ROOT"; fi
if ls skills/ui-ux-pro-max/scripts/validate_data.py skills/ui-ux-pro-max/data/*.json >/dev/null 2>&1; then fail "validate_data.py or data/*.json is shipped"; fi

for f in brainstorming writing-plans verification-before-completion; do
  grep -qF 'projects:ui-ux-pro-max' "skills/$f/SKILL.md" || fail "skills/$f/SKILL.md does not name projects:ui-ux-pro-max"
done
for f in brainstorming writing-plans; do
  grep -qF 'MASTER.md' "skills/$f/SKILL.md" || fail "skills/$f/SKILL.md does not name MASTER.md"
done
echo PASS
