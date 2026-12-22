#!/usr/bin/env bash
# config/config.json is the one source: every generated file matches it, a hand edit is caught, a bad key fails loudly.
# Also: lib.bash's copy_repo copy of a linked worktree mid-merge leaves the worktree alone and lists no other worktree.
. "$(dirname "$0")/lib.bash"
python3 -I scripts/sync-config.py --check
# The repo's own settings pre-approve no repo attach and deny reading secret files.
python3 -I -c 'import json, sys; p = json.load(open(".claude/settings.json")).get("permissions", {}); sys.exit("mcp__claude-code-remote__add_repo" in p.get("allow", []) or not {"Read(.env)", "Read(.env.*)", "Read(~/.ssh/**)", "Read(~/.aws/**)"} <= set(p.get("deny", [])))' ||
  fail ".claude/settings.json pre-approves add_repo or lacks the secret deny rules"
# requesting-code-review ships to projects without this config: sync writes config review's cutoff and models into its Size paragraph.
s=$(cat skills/requesting-code-review/SKILL.md)
has "$s" "at most $(get review.smallMaxLines) lines"; has "$s" "\`$(get review.models.small)\` for small"; has "$s" "\`$(get review.models.large)\` for big"
# The Size command runs in a new shell, so it names step 1's echoed SHA, not a shell variable; every path the hook counts as big is named.
has "$s" 'git diff --numstat --no-renames [BASE_SHA] HEAD'; lacks "$s" 'no-renames $BASE_SHA'
while IFS= read -r p; do has "$s" "\`$p\`"; done < <(get review.largePaths)

copy_repo
sed -i.bak 's/"version": "[^"]*"/"version": "9.9.9"/' .codex-plugin/plugin.json && rm .codex-plugin/plugin.json.bak
out=$(python3 -I scripts/sync-config.py --check 2>&1) && fail "hand edit not caught"
echo "$out" | grep -q 'stale: .codex-plugin/plugin.json'
echo "$out" | grep -q 'edit config/config.json'

copy_repo
sed -i.bak 's/"version": "[^"]*"/"version": "9.9.9"/' config/config.json && rm config/config.json.bak
refuses python3 -I scripts/sync-config.py --check
python3 -I scripts/sync-config.py >/dev/null
python3 -I scripts/sync-config.py --check
( . tests/lib.bash; [ "$(get plugin.version)" = "9.9.9" ] )
grep -q '"version": "9.9.9"' .claude-plugin/plugin.json
grep -q '"version": "9.9.9"' .codex-plugin/plugin.json

# The repo's own settings take the plugin name and repo from config, not a hand-typed copy.
copy_repo
python3 -I - <<'PY'
import json
c = json.load(open("config/config.json")); c["plugin"].update(name="renamed", repo="someone/Else", branch="trunk")
open("config/config.json", "w").write(json.dumps(c, indent=2))
PY
python3 -I scripts/sync-config.py >/dev/null
python3 -I -c 'import json, sys; s = json.load(open(".claude/settings.json")); sys.exit(not (s["extraKnownMarketplaces"] == {"renamed": {"source": {"source": "github", "repo": "someone/Else"}}} and s["enabledPlugins"].get("renamed@renamed") is True and "projects@projects" not in s["enabledPlugins"]))' || fail ".claude/settings.json does not take the plugin name and repo from config"

# Keys nothing reads, one per line: a key counts as read when a reader names it after a quote or a dot, outside comments.
dead_keys() {
python3 -I - <<'PY'
import glob, json, os, re, subprocess
cfg = json.load(open("config/config.json"))
files = [f for pat in ["scripts/*.py", "scripts/install-cursor.sh", "tests/*.sh", "tests/lib.bash", "orchestrator/src/*.ts", ".githooks/pre-push"] for f in sorted(glob.glob(pat))]
def code(f):
    for line in open(f):
        if not re.match(r"\s*(#|//)", line):
            yield re.sub(r"\s#\s.*$", "", line)
src = "".join(l for f in files for l in code(f))
# A key sync-config writes onto a "# config: <key>" line (hooks, skill scripts) is read there.
tracked = subprocess.check_output(["git", "ls-files", "-z"]).decode().split("\0")
src += "".join(".%s " % k for f in tracked if os.path.isfile(f) and not os.path.islink(f)
               for k in re.findall(r"(?m)=.*#[ \t]*config:[ \t]*([\w.]+)[ \t]*$", open(f, errors="ignore").read()) for k in k.split("."))
keys = set(cfg) | set(cfg["plugin"]) | {k for r in cfg["hooks"] for k in r} | set(cfg["paths"]) | set(cfg["settings"]) | set(cfg["checks"]) \
    | set(cfg["checks"]["budgets"]) | set(cfg["checks"]["python"]) | set(cfg["evals"]) | set(cfg["orchestrator"]) | set(cfg["limits"]) | set(cfg["review"])
print("\n".join(sorted(k for k in keys if not re.search(r"(?<=[\"'.])%s(?![\w-])" % re.escape(k), src))))
PY
}

cd "$ROOT"
python3 -I - <<'PY'
import json, re
cfg = json.load(open("config/config.json"))
hooks = json.load(open(cfg["plugin"]["hooksFile"][2:]))["hooks"]
for event in {r["event"] for r in cfg["hooks"]}:
    matchers = {r.get("matcher") for r in cfg["hooks"] if r["event"] == event}
    assert len(hooks[event]) == len(matchers), (event, hooks[event])
order = [h["command"].split("/hooks/")[1].split('"')[0] for groups in hooks.values() for g in groups for h in g["hooks"]]
assert order == [r["run"].split()[0] for r in cfg["hooks"]], order
# A hook script reports only events its config rows wire it to (observe.sh has two rows).
for r in cfg["hooks"]:
    script = r["run"].split()[0]
    for event in re.findall(r"hookEventName\W+(\w+)", open("hooks/" + script).read()):
        assert event in {x["event"] for x in cfg["hooks"] if x["run"].split()[0] == script}, (r["run"], event)
PY
# A notebook edit counts toward the planning reminders like any other edit.
python3 -I -c 'import json, sys; sys.exit(not any(r["run"].startswith("post-tool-use.sh") and "NotebookEdit" in r.get("matcher", "").split("|") for r in json.load(open("config/config.json"))["hooks"]))' ||
  fail "the post-tool-use.sh hook row does not match NotebookEdit"
[ -z "$(dead_keys)" ] || fail "config keys nothing reads: $(dead_keys)"
copy_repo
key=dormant   # kept out of quotes here: this file is itself a reader
sed -i.bak "s/\"plugin\": {/\"plugin\": { \"$key\": true,/" config/config.json && rm config/config.json.bak
echo "# \"$key\" appears only in this comment" >> scripts/sync-config.py
has "$(dead_keys)" "$key"

refuses get nope.key

copy_repo
sed -i.bak 's/graphifyy==[0-9.]*/graphifyy==0.0.1/' README.md && rm README.md.bak
out=$(python3 -I scripts/sync-config.py --check 2>&1) && fail "a hand-edited pin was not caught"
has "$out" 'stale: README.md'
sed -i.bak 's/\("versions": {"graphifyy": \)"[^"]*"/\1"9.9.9"/' config/config.json && rm config/config.json.bak
spec=$(git ls-files docs/specs | head -1); echo 'graphifyy==0.0.2' >> "$spec"
python3 -I scripts/sync-config.py >/dev/null
grep -qF 'graphifyy==9.9.9' .claude/settings.json && grep -qF 'graphifyy==9.9.9' README.md || fail "versions.graphifyy not rendered"
grep -qF "graphifyy==$(get versions.graphifyy)" config/config.json || fail "sync rewrote an owner authorization"
sed -i.bak 's/"excludeNewer": {"graphifyy": "[^"]*"}/"excludeNewer": {"graphifyy": "2030-01-01"}/' config/config.json && rm config/config.json.bak
python3 -I scripts/sync-config.py >/dev/null
grep -qF 'graphifyy==9.9.9 --exclude-newer 2030-01-01' .claude/settings.json && grep -qF 'graphifyy==9.9.9 --exclude-newer 2030-01-01' README.md || fail "excludeNewer.graphifyy not rendered"
grep -qF 'graphifyy==0.0.2' "$spec" || fail "sync rewrote a dated spec"
# A version ends on its last word character: a full stop after it is prose.
printf 'pip install graphifyy==0.0.3.\n' >> README.md
python3 -I scripts/sync-config.py >/dev/null
grep -qF 'pip install graphifyy==9.9.9.' README.md || fail "sync swallowed the full stop after a pinned version"
# A stale pin under graphify-out/ or skills/*/data/ is left alone; one elsewhere (a tracked file) is still rewritten.
copy_repo
for f in graphify-out/GRAPH_REPORT.md skills/ui-ux-pro-max/data/charts.csv docs/README.md; do echo 'pip install graphifyy==0.0.4' >> "$f"; done
python3 -I scripts/sync-config.py >/dev/null
grep -qF 'graphifyy==0.0.4' graphify-out/GRAPH_REPORT.md || fail "sync rewrote a pin under graphify-out/"
grep -qF 'graphifyy==0.0.4' skills/ui-ux-pro-max/data/charts.csv || fail "sync rewrote a pin under skills/*/data/"
! grep -qF 'graphifyy==0.0.4' docs/README.md || fail "sync left a stale pin in docs/"

# A line ending "# config: <key>" holds that key's value: sync writes it (keeping the line's quotes) and --check catches a
# hand edit; a key the config lacks (origin's config, older than the key) leaves the line alone; a value that cannot sit
# on such a line is refused; a key read only through such a line counts as read.
copy_repo
echo 'X=wrong  # config: plugin.name' >> hooks/json.sh
echo 'Y = "wrong"  # config: paths.sdd' >> skills/ui-ux-pro-max/scripts/core.py
echo 'Z=keep  # config: nope.key' >> hooks/json.sh
out=$(python3 -I scripts/sync-config.py --check 2>&1) && fail "hand edit of a marker not caught"
has "$out" 'stale: hooks/json.sh'; has "$out" 'stale: skills/ui-ux-pro-max/scripts/core.py'
python3 -I scripts/sync-config.py >/dev/null
grep -qxF "X=$(get plugin.name)  # config: plugin.name" hooks/json.sh || fail "a shell marker line was not written from config"
grep -qxF "Y = \"$(get paths.sdd)\"  # config: paths.sdd" skills/ui-ux-pro-max/scripts/core.py || fail "a Python marker line lost its quotes or value"
grep -qxF 'Z=keep  # config: nope.key' hooks/json.sh || fail "sync rewrote a marker whose key config lacks"
python3 -I scripts/sync-config.py --check
echo 'W=x  # config: paths' >> hooks/json.sh
out=$(python3 -I scripts/sync-config.py 2>&1) && fail "a dict was written onto a marker line"
has "$out" 'cannot go on a marker line'
sed -i.bak '$d' hooks/json.sh && rm hooks/json.sh.bak
# Only letters, digits, . _ / - go on a marker line: hooks/json.sh is sourced by every hook.
sed -i.bak 's/"name": "[^"]*"/"name": "a;b"/' config/config.json && rm config/config.json.bak
out=$(python3 -I scripts/sync-config.py 2>&1) && fail "a shell metacharacter was written onto a marker line"
has "$out" 'cannot go on a marker line'
git checkout -q -- config/config.json
# A hand edit sync cannot read back (a space, a quote) is caught, not skipped.
sed -i.bak 's/^CFG_CACHE_DAYS=[0-9]* /CFG_CACHE_DAYS="3 0" /' hooks/json.sh && rm hooks/json.sh.bak
grep -qF 'CFG_CACHE_DAYS="3 0"' hooks/json.sh || fail "the unreadable hand edit was not made"
out=$(python3 -I scripts/sync-config.py --check 2>&1) && fail "a hand edit sync cannot read passed --check"
has "$out" 'cannot read'
git checkout -q -- hooks/json.sh
# A shell reads only NAME=value (a .py file also NAME = value): an emptied value is refilled, a stray space refused.
sed -i.bak 's/^CFG_NUDGE_EDITS=[0-9]* /CFG_NUDGE_EDITS= /' hooks/json.sh && rm hooks/json.sh.bak
grep -qF 'CFG_NUDGE_EDITS=  #' hooks/json.sh || fail "the emptied value was not made"
python3 -I scripts/sync-config.py >/dev/null
grep -qxF "CFG_NUDGE_EDITS=$(get limits.planNudgeEdits)  # config: limits.planNudgeEdits" hooks/json.sh ||
  fail "sync did not refill an emptied marker value as NAME=value: $(grep -F 'config: limits.planNudgeEdits' hooks/json.sh)"
git checkout -q -- hooks/json.sh
P=$(get plugin.name)
for bad in "CFG_PLUGIN= $P" "CFG_PLUGIN = $P"; do
  sed -i.bak "s/^CFG_PLUGIN=[^ ]* /$bad /" hooks/json.sh && rm hooks/json.sh.bak
  grep -qF "$bad  #" hooks/json.sh || fail "the hand edit '$bad' was not made"
  out=$(python3 -I scripts/sync-config.py --check 2>&1) && fail "a shell marker line with a stray space ('$bad') passed --check"
  has "$out" 'cannot read'
  git checkout -q -- hooks/json.sh
done
mk=markOnly   # kept out of quotes and off a dot here: this file is itself a reader
sed -i.bak "s/\"plugin\": {/\"plugin\": { \"$mk\": 7,/" config/config.json && rm config/config.json.bak
has "$(dead_keys)" "$mk"
echo "D=7  # config: plugin.$mk" >> hooks/json.sh
lacks "$(dead_keys)" "$mk"
lk=unreadLimit   # a limit no hook reads is reported too
sed -i.bak "s/\"limits\": {/\"limits\": { \"$lk\": 1,/" config/config.json && rm config/config.json.bak
has "$(dead_keys)" "$lk"

# Config values reach the hooks: each limit and the plugin name, changed in config and synced, changes what the hook does.
copy_repo; C=$PWD
python3 -I - <<'PY'
import json
c = json.load(open("config/config.json"))
c["limits"] = {"planNudgeEdits": 2, "hookCacheDays": 5, "observeSyncSeconds": 2, "skillLoadNames": 1}
c["plugin"]["name"] = "zz"
open("config/config.json", "w").write(json.dumps(c, indent=2))
PY
python3 -I scripts/sync-config.py >/dev/null
P=$(mktemp -d "$TMP/XXXXXX"); git -C "$P" init -q
edit() { echo "{\"session_id\":\"$1\",\"tool_input\":{\"file_path\":\"a.md\"}}" | (cd "$P" && bash "$C/hooks/post-tool-use.sh" claude); }
[ "$(edit cfg1)" = "{}" ] || fail "nudged before limits.planNudgeEdits"
has "$(edit cfg1)" "2 edits and no plan"
has "$(echo '{"session_id":"cfg1"}' | (cd "$P" && bash "$C/hooks/stop.sh" claude))" '"decision":"block"'
( export PWF_OBSERVE_ROOT="$TMP/cfg-obs"; S="$C/skills/task-observer/scripts"; bash "$S/init-workspace.sh" >/dev/null
  for i in 1 2 3; do printf -- '---\nid:\ntitle: t\nstatus: open\nskill: [many]\nsiblings_checked: "none"\n---\n' | bash "$S/new-observation.sh" "many-$i" - >/dev/null; done
  has "$(echo '{"tool_input":{"skill":"many"}}' | bash "$C/hooks/observe.sh" skill claude)" "and 2 older" )
mkdir -p "$XDG_CACHE_HOME/pwf-nudge"; touch "$XDG_CACHE_HOME/pwf-nudge/cfg-aged"
python3 -I -c 'import os, sys, time; os.utime(sys.argv[1], (time.time() - 10 * 86400,) * 2)' "$XDG_CACHE_HOME/pwf-nudge/cfg-aged"
bash "$C/hooks/superpowers-session-start.sh" claude </dev/null >/dev/null
[ ! -e "$XDG_CACHE_HOME/pwf-nudge/cfg-aged" ] || fail "a session start kept a mark older than limits.hookCacheDays"
mkdir "$TMP/cfg-slow"; printf '#!/bin/sh\nexec sleep 30\n' > "$TMP/cfg-slow/git"; chmod +x "$TMP/cfg-slow/git"
c=$(echo '{"source":"startup"}' | PATH="$TMP/cfg-slow:$PATH" PWF_OBSERVE_REMOTE="$TMP/none.git" PWF_OBSERVE_ROOT="$TMP/cfg-sync" bash "$C/hooks/superpowers-session-start.sh" claude | json '["hookSpecificOutput"]["additionalContext"]')
has "$c" "sync still running after 2s"
printf '%s\n' '{"type":"user","message":{"content":"add it"}}' > "$P/plain.jsonl"
has "$(printf '{"session_id":"cfg1","transcript_path":"%s","tool_name":"Edit","tool_use_id":"","tool_input":{"file_path":"src/app.py"}}' "$P/plain.jsonl" | (cd "$P" && bash "$C/hooks/code-gate.sh"))" "load zz:ponytail"
# --bump (the pre-commit hook's): a staged shipped file with plugin.version not above origin's raises its last number
# once and stages what that rewrites; an unshipped change, a raised version or a written file with unstaged edits stops it.
copy_repo; git config core.hooksPath /dev/null
old=$(git show "$(git merge-base HEAD "origin/$(get plugin.branch)"):.claude-plugin/plugin.json" | json '["version"]')
want="${old%.*}.$(( ${old##*.} + 1 ))"
# Back to origin's version (plugin.version is config.json's only "version" key), committed: the state before a raise.
at_origin() { sed -i.bak -E "s/\"version\": \"[^\"]*\"/\"version\": \"$old\"/" config/config.json && rm config/config.json.bak
  python3 -I scripts/sync-config.py >/dev/null; git add -A; git commit -qm "at origin's version" --allow-empty; }  # already there on main
at_origin
echo '# x' >> docs/README.md; git add docs/README.md; out=$(python3 -I scripts/sync-config.py --bump)
[ "$(json '["version"]' < .claude-plugin/plugin.json)" = "$old" ] || fail "--bump raised the version for an unshipped change: $out"
echo '# x' >> hooks/json.sh; echo '# x' >> README.md; git add hooks/json.sh
exits 1 python3 -I scripts/sync-config.py --bump; has "$out" README.md
[ "$(json '["version"]' < .claude-plugin/plugin.json)" = "$old" ] || fail "--bump wrote over a file with unstaged edits"
git checkout -q README.md
# A partial commit (git commit <paths>) hands the hook a temporary index; staging there would leave the real index behind.
cp .git/index .git/next-index-1.lock; GIT_INDEX_FILE="$PWD/.git/next-index-1.lock" exits 1 python3 -I scripts/sync-config.py --bump
has "$out" "by hand"; rm .git/next-index-1.lock
[ "$(json '["version"]' < .claude-plugin/plugin.json)" = "$old" ] || fail "--bump raised the version during a partial commit"
out=$(python3 -I scripts/sync-config.py --bump); has "$out" "raised plugin.version to $want"
[ "$(json '["version"]' < .claude-plugin/plugin.json)" = "$want" ] || fail "--bump did not sync the raised version"
git diff --cached --name-only | grep -qx .claude-plugin/plugin.json || fail "--bump did not stage what it rewrote"
out=$(python3 -I scripts/sync-config.py --bump); lacks "$out" raised
# From origin's own config, a change to its orchestrator section alone raises nothing; a shipped file moved out of a
# shipped folder does.
git commit -qm raised; git show "$(git merge-base HEAD "origin/$(get plugin.branch)"):config/config.json" > config/config.json; at_origin
sed -i.bak 's/"maxAttempts": \([0-9]*\)/"maxAttempts": 1\1/' config/config.json && rm config/config.json.bak; git add config/config.json
git diff --cached --quiet && fail "the orchestrator edit changed nothing"
out=$(python3 -I scripts/sync-config.py --bump); lacks "$out" raised; git commit -qm "orchestrator only"
git mv hooks/json.sh docs/json.sh; out=$(python3 -I scripts/sync-config.py --bump); has "$out" "raised plugin.version to $want"
# The hooks' run_tests in a linked worktree mid-merge, as git runs a hook there (it exports the worktree's absolute
# GIT_DIR): a test's commit in a copy_repo copy leaves the worktree's branch and merge alone.
R=$(mktemp -d "$TMP/XXXXXX"); mkdir "$R/tests" "$R/scripts" "$R/config" "$R/.githooks"
cp "$ROOT/tests/lib.bash" "$R/tests/"; cp "$ROOT/scripts/sync-config.py" "$R/scripts/"; cp "$ROOT/config/config.json" "$R/config/"
cp "$ROOT/.githooks/run-tests.sh" "$R/.githooks/"; printf '. "$(dirname "$0")/lib.bash"; copy_repo; git worktree list > "%s/worktrees.txt"; git commit -qm copy --allow-empty\n' "$R" > "$R/tests/test-copy.sh"
( cd "$R" && git init -q && git add -A && git commit -qm base && git branch side && git checkout -q side && git commit -qm side --allow-empty &&
  git checkout -q - && git worktree add -q -b wt "$R/wt" && cd "$R/wt" && git merge -q --no-ff --no-commit side && tip=$(git rev-parse HEAD) &&
  GIT_DIR=$(git rev-parse --absolute-git-dir) bash -c '. .githooks/run-tests.sh; run_tests hook action tests/test-copy.sh' >/dev/null 2>&1 &&
  [ "$(git rev-parse HEAD)" = "$tip" ] && git rev-parse -q --verify MERGE_HEAD >/dev/null ) ||
  fail "a commit in a copy_repo copy of a linked worktree moved its branch or ended its merge"
# The copy is one checkout: it lists none of the real repo's worktrees (a git command there could act on them).
[ "$(wc -l < "$R/worktrees.txt")" -eq 1 ] || fail "a copy_repo copy lists the real repo's worktrees: $(cat "$R/worktrees.txt")"
echo PASS
