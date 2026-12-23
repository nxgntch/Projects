#!/usr/bin/env bash
# tests/test-drift.sh and tests/test-single-copy.sh check the living benchmark record (docs/specs/benchmarks.md) like any
# other doc, and still skip the dated specs, which record their day: a break planted in a new dated spec passes, the same
# break in the record fails. Each case runs in its own copy, all at once (test-drift takes seconds a run); the link reader's cases
# (tests/md-links.py) run on it alone.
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
windows() {   # Windows' os.path joins with a backslash, while git lists paths with /: the path checks give the same answer there
  local f; for f in tests/test-drift.sh tests/md-links.py; do
    awk '{ print } /^import os, .*re, subprocess(, sys)?$/ { print "import ntpath, types; os = types.SimpleNamespace(path=ntpath, environ=os.environ)" }' "$f" > win.tmp
    [ "$(grep -c 'path=ntpath' win.tmp)" = 1 ] || fail "$f no longer starts its path check with one import line"
    cat win.tmp > "$f"
  done
  rm win.tmp; exits 0 bash tests/test-drift.sh
}
links() {   # md-links.py on one file a case: each breaks a link to no-such-file.md, and names not-a-file.md only inside code, which is no link
  mkdir "$TMP/links"; cd "$TMP/links"; git init -q
  cat > want
  local n; for n in $(cut -d. -f1 want); do printf '%s\n' "${!n}" > "$n.md"; done; git add ./*.md
  python3 -I "$ROOT/tests/md-links.py" specs > got; diff want got || fail "md-links.py: above, < is what it should print, > what it printed"
}

# The link reader's own cases. Link syntax in code is no link. A fence is ``` or ~~~ and closes on the same character, at
# least as long; ```x``` in a line opens none; a list item's fence closes on its own last line; an unclosed one hides nothing.
link=$'Write `[text](not-a-file.md)` for a link.\n- item\n\n  ```\n  [x](not-a-file.md)\n  ```\n\nSee [gone](no-such-file.md "t").'
tilde=$'~~~md\n[x](not-a-file.md)\n~~~\n\nSee [gone](no-such-file.md).'
nested=$'````md\n```sh\n[x](not-a-file.md)\n```\n````\n\nSee [gone](no-such-file.md).'
inline=$'```x``` is code.\nSee [gone](no-such-file.md).\n\n```\n[x](not-a-file.md)\n```'
listed=$'- ```sh\n  x\n  ```\n\nSee [gone](no-such-file.md).\n\n```\nx\n```'
numbered=$'1. ```sh\n   x\n   ```\n\nSee [gone](no-such-file.md).\n\n```\nx\n```'
longer=$'```\n[x](not-a-file.md)\n````\n\nSee [gone](no-such-file.md).'
unclosed=$'```\nSee [gone](no-such-file.md).'
reference='[gone]: no-such-file.md'
( links ) <<'WANT' > "$TMP/links.log" 2>&1 || { cat "$TMP/links.log"; fail "the link reader's cases failed"; }
inline.md links no-such-file.md
link.md links no-such-file.md
listed.md links no-such-file.md
longer.md links no-such-file.md
nested.md links no-such-file.md
numbered.md links no-such-file.md
reference.md links no-such-file.md
tilde.md links no-such-file.md
unclosed.md links no-such-file.md
WANT

pids=(); names=()
run() { local name=$1; shift; ( copy_repo; "$@" ) > "$TMP/$name.log" 2>&1 & pids+=($!); names+=("$name"); }
run dated dated
run skill plant 'See `projects:no-such-skill`.' 'skill no-such-skill is named in the docs but missing'
run command plant 'Run /no-such-command first.' '/no-such-command is neither a skill nor a host command'
run setting plant 'See `orchestrator.noSuchSetting`.' 'a doc names orchestrator.noSuchSetting, which config/config.json lacks'
run marker plant 'X=1 # config: no.such.key' 'a # config: line names no.such.key, which config/config.json lacks'
run link plant 'See [gone](no-such-file.md).' "$broken"
run windows windows
run unlinked unlinked
run copied plant "$copied" "skills/ponytail/SKILL.md copied into: $REC" tests/test-single-copy.sh
for i in "${!pids[@]}"; do
  wait "${pids[i]}" || { cat "$TMP/${names[i]}.log"; fail "case ${names[i]} failed"; }
done
echo PASS
