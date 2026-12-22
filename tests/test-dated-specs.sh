#!/usr/bin/env bash
# tests/test-drift.sh and tests/test-single-copy.sh check the living benchmark record (docs/specs/benchmarks.md) like any
# other doc, and still skip the dated specs, which record their day: a break planted in a new dated spec passes, the same
# break in the record fails. Each case runs in its own copy, all at once (test-drift takes seconds a run).
. "$(dirname "$0")/lib.bash"
SPECS=$(get paths.specs)
REC="$SPECS/benchmarks.md"
copied=$(grep -E '.{60,}' skills/ponytail/SKILL.md | head -1)
broken="$REC links no-such-file.md, which is not in the repo"

dated() {   # a new dated spec, linked from nowhere, may carry every break
  printf '%s\n' 'See `projects:no-such-skill`.' 'Run /no-such-command first.' 'See `orchestrator.noSuchSetting`.' \
    'See [gone](no-such-file.md).' '[gone]: no-such-file.md' 'X=1 # config: no.such.key' "$copied" > "$SPECS/2099-01-01-pin.md"
  git add "$SPECS/2099-01-01-pin.md"
  exits 0 bash tests/test-drift.sh; exits 0 bash tests/test-single-copy.sh
}
plant() { printf '%s\n' "$1" >> "$REC"; exits 1 bash "${3:-tests/test-drift.sh}"; has "$out" "FAIL: $2"; }
unlinked() { grep -vF 'specs/benchmarks.md' docs/README.md > readme.tmp; mv readme.tmp docs/README.md; exits 1 bash tests/test-drift.sh; has "$out" "FAIL: $REC is linked from none of"; }

pids=(); names=()
run() { local name=$1; shift; ( copy_repo; "$@" ) > "$TMP/$name.log" 2>&1 & pids+=($!); names+=("$name"); }
run dated dated
run skill plant 'See `projects:no-such-skill`.' 'skill no-such-skill is named in the docs but missing'
run command plant 'Run /no-such-command first.' '/no-such-command is neither a skill nor a host command'
run setting plant 'See `orchestrator.noSuchSetting`.' 'a doc names orchestrator.noSuchSetting, which config/config.json lacks'
run marker plant 'X=1 # config: no.such.key' 'a # config: line names no.such.key, which config/config.json lacks'
# Link syntax in code is no link: were it read as one, its own failure would come first and change the message.
run link plant $'Write `[text](not-a-file.md)` for a link.\n- item\n\n  ```\n  [x](not-a-file.md)\n  ```\n\nSee [gone](no-such-file.md "t").' "$broken"
# A fence is ``` or ~~~ and closes on the same character, at least as long; ```x``` in a line opens none.
run tilde plant $'~~~md\n[x](not-a-file.md)\n~~~\n\nSee [gone](no-such-file.md).' "$broken"
run nested plant $'````md\n```sh\n[x](not-a-file.md)\n```\n````\n\nSee [gone](no-such-file.md).' "$broken"
run inline plant $'```x``` is code.\nSee [gone](no-such-file.md).\n\n```\n[x](not-a-file.md)\n```' "$broken"
run reference plant '[gone]: no-such-file.md' "$broken"
run unlinked unlinked
run copied plant "$copied" "skills/ponytail/SKILL.md copied into: $REC" tests/test-single-copy.sh
for i in "${!pids[@]}"; do
  wait "${pids[i]}" || { cat "$TMP/${names[i]}.log"; fail "case ${names[i]} failed"; }
done
echo PASS
