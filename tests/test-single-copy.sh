#!/usr/bin/env bash
# The workflow table and the ponytail rules each exist in exactly one shipped file.
set -e
cd "$(dirname "$0")/.."
get() { python3 -I scripts/sync-config.py --get "$1"; }
SHIPPED="$(get checks.shipped) README.md AGENTS.md"
PLANS=$(get paths.plans)
[ "$(git grep -l "\`writing-plans\`.*$PLANS" -- $SHIPPED)" = "hooks/contract.md" ]
[ "$(git grep -l 'The best code is the code never written' -- $SHIPPED)" = "skills/ponytail/SKILL.md" ]
# No long line of either source is pasted elsewhere.
for src in skills/ponytail/SKILL.md hooks/contract.md; do
  grep -E '.{60,}' "$src" | while IFS= read -r l; do
    git grep -lF -e "$l" -- $SHIPPED | grep -vqx "$src" && { echo "FAIL: $src copied: $l"; exit 1; } || true
  done
done
echo PASS
