#!/usr/bin/env bash
# The workflow table, the ponytail rules and the plan-run ledger rules each exist in exactly one file: shipped or not
# (CLAUDE.md, docs, evals, the orchestrator), only dated specs and plans, tests and generated copies may repeat them.
. "$(dirname "$0")/lib.bash"
PLANS=$(get paths.plans)
SCOPE=(. ":!$(get paths.specs)" ":!$PLANS" ':!tests' ':!REPO-MAP.md' ':!repo-map.html' ':!code-graph.html' ':!graphify-out')
[ "$(git grep -l "\`writing-plans\`.*$PLANS" -- "${SCOPE[@]}")" = "hooks/contract.md" ]
[ "$(git grep -l 'The best code is the code never written' -- "${SCOPE[@]}")" = "skills/ponytail/SKILL.md" ]
# No long line of either source is pasted elsewhere.
for src in skills/ponytail/SKILL.md hooks/contract.md skills/subagent-driven-development/references/run-ledger.md; do
  hit=$(grep -E '.{60,}' "$src" | git grep -lF -f - -- "${SCOPE[@]}" | grep -vx "$src" || true)
  [ -z "$hit" ] || fail "$src copied into: $hit"
done
echo PASS
