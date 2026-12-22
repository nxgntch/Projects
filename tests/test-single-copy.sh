#!/usr/bin/env bash
# The workflow table, the ponytail rules, the plan-run ledger rules and the shared review findings text each exist in
# exactly one file: shipped or not (CLAUDE.md, docs, evals, the orchestrator), only dated specs and plans, tests and
# generated copies may repeat them.
. "$(dirname "$0")/lib.bash"
PLANS=$(get paths.plans)
SCOPE=(. ":!$(get paths.specs)/[0-9]*" ":!$PLANS" ':!tests' ':!graphify-out')
[ "$(git grep -l "\`writing-plans\`.*$PLANS" -- "${SCOPE[@]}")" = "hooks/contract.md" ]
[ "$(git grep -l 'The best code is the code never written' -- "${SCOPE[@]}")" = "skills/ponytail/SKILL.md" ]
# No long line of either source is pasted elsewhere.
for src in skills/ponytail/SKILL.md hooks/contract.md skills/subagent-driven-development/references/run-ledger.md skills/ponytail-review/references/findings.md; do
  hit=$(grep -E '.{60,}' "$src" | git grep -lF -f - -- "${SCOPE[@]}" | grep -vx "$src" || true)
  [ -z "$hit" ] || fail "$src copied into: $hit"
done
# Nor does a sentence of 70+ characters appear in both review skills, however each file wraps or introduces it:
# blank lines, headings and list items start a new piece; pieces split at ". " and ": " (also ":** ").
sentences() {
  awk '/^[[:space:]]*$/ || /^#/ { print ""; next }
    { l = $0; if (sub(/^[[:space:]]*([-*]|[0-9]+\.) /, "", l)) print ""; printf "%s ", l }
    END { print "" }' "$1" | tr -s ' \t' ' ' |
    awk '{ n = split($0, s, /\. |:(\*\*)? /); for (i = 1; i <= n; i++) { t = s[i]; sub(/^ /, "", t); sub(/ $/, "", t); if (length(t) >= 70) print t } }' | sort -u
}
hit=$(comm -12 <(sentences skills/ponytail-review/SKILL.md) <(sentences skills/ponytail-audit/SKILL.md))
[ -z "$hit" ] || fail "ponytail-review and ponytail-audit share: $hit"
echo PASS
