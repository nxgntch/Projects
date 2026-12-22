#!/usr/bin/env bash
# tests/test-drift.sh checks the living benchmark record (docs/specs/benchmarks.md) like any other doc, and still skips
# the dated specs, which record their day: a break planted in a new dated spec passes, the same break in the record fails.
. "$(dirname "$0")/lib.bash"
SPECS=$(get paths.specs)
copy_repo
plants=('See `projects:no-such-skill`.' 'Run /no-such-command first.' 'See `orchestrator.noSuchSetting`.' 'See [gone](no-such-file.md).' 'X=1 # config: no.such.key')
messages=('skill no-such-skill is named in the docs but missing' '/no-such-command is neither a skill nor a host command'
  'a doc names orchestrator.noSuchSetting, which config/config.json lacks' "$SPECS/benchmarks.md links no-such-file.md, which is not in the repo"
  'a # config: line names no.such.key, which config/config.json lacks')
# A new dated spec, linked from nowhere, may carry every break.
printf '%s\n' "${plants[@]}" > "$SPECS/2099-01-01-pin.md"; git add "$SPECS/2099-01-01-pin.md"
exits 0 bash tests/test-drift.sh
git rm -q --cached "$SPECS/2099-01-01-pin.md"; rm "$SPECS/2099-01-01-pin.md"
# The record fails on each break alone.
cp "$SPECS/benchmarks.md" "$TMP/record"
for i in "${!plants[@]}"; do
  echo "${plants[$i]}" >> "$SPECS/benchmarks.md"
  exits 1 bash tests/test-drift.sh; has "$out" "FAIL: ${messages[$i]}"
  cp "$TMP/record" "$SPECS/benchmarks.md"
done
# And it must stay linked.
grep -vF "specs/benchmarks.md" docs/README.md > "$TMP/readme"; cp "$TMP/readme" docs/README.md
exits 1 bash tests/test-drift.sh; has "$out" "FAIL: $SPECS/benchmarks.md is linked from none of"
echo PASS
