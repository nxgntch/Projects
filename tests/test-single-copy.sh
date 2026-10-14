#!/usr/bin/env bash
# The workflow table and the ponytail rules each exist in exactly one shipped file.
set -e
cd "$(dirname "$0")/.."
SHIPPED=". --exclude-dir=.git --exclude-dir=.superpowers --exclude-dir=docs --exclude-dir=tests"
[ "$(grep -rl '`writing-plans`.*docs/superpowers/plans' $SHIPPED)" = "./hooks/contract.md" ]
[ "$(grep -rl 'The best code is the code never written' $SHIPPED)" = "./skills/ponytail/SKILL.md" ]
echo PASS
