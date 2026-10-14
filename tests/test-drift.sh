#!/usr/bin/env bash
# What the docs and configs point at still exists, the manifests agree, and shipped changes bump the version.
set -e
cd "$(dirname "$0")/.."
fail() { echo "FAIL: $*"; exit 1; }
version() { sed -n 's/.*"version": *"\([^"]*\)".*/\1/p'; }
v=$(version < .claude-plugin/plugin.json)

# Both plugin manifests agree on every shared field; both marketplaces list this plugin; the README installs it by those names.
python3 -I - <<'PY' || fail "manifests disagree (see above)"
import json, sys
a, b = (json.load(open(f)) for f in (".claude-plugin/plugin.json", ".codex-plugin/plugin.json"))
bad = [f"plugin.json {k} differs" for k in a.keys() & b.keys() if a[k] != b[k]]
readme = open("README.md").read()
for f in (".claude-plugin/marketplace.json", ".agents/plugins/marketplace.json"):
    m = json.load(open(f))
    if [p["name"] for p in m["plugins"]] != [a["name"]]: bad.append(f"{f} does not list {a['name']}")
    if f"{a['name']}@{m['name']}" not in readme: bad.append(f"README has no {a['name']}@{m['name']} install")
bad and print("\n".join(bad)); sys.exit(bool(bad))
PY

for p in $(grep -rohE '\$\{?CLAUDE_PLUGIN_ROOT\}?/[A-Za-z0-9_./-]+' skills hooks scripts | sed 's/^[^/]*\///'); do
  [ -e "$p" ] || fail "\${CLAUDE_PLUGIN_ROOT}/$p is missing"
done

# Every hook the Cursor installer writes exists, and its cleanup pattern removes it on re-install.
ours=$(grep -oE 'hooks/\([a-z|-]+\)' scripts/install-cursor.sh)
for s in $(grep -ohE 'cmd\("[a-z-]+\.sh"\)' scripts/install-cursor.sh | sed -E 's/cmd\("(.*)\.sh"\)/\1/'); do
  [ -f "hooks/$s.sh" ] || fail "hooks/$s.sh is wired as a hook but missing"
  case "$ours" in *"($s|"*|*"|$s|"*|*"|$s)"*|*"($s)"*) ;; *) fail "install-cursor.sh cleanup misses $s.sh";; esac
done

for s in $(grep -ohE '`(projects:)?[a-z]+(-[a-z]+)*`' hooks/contract.md | tr -d '`' | sed 's/^projects://') \
         $(grep -rohE 'projects:[a-z]+(-[a-z]+)*' --include=*.md skills hooks README.md docs | sed 's/^projects://'); do
  [ -d "skills/$s" ] || fail "skill $s is named in the docs but missing"
done

# This plugin ships no commands: a backticked /command must be a skill or a host built-in.
for c in $(grep -rohE '`/[a-z][a-z-]*' --include=*.md skills hooks README.md docs/README.md AGENTS.md | tr -d '`/' | sort -u); do
  [ -d "skills/$c" ] || case " plugin plugins hooks loop worktree clear compact " in
    *" $c "*) ;; *) fail "/$c is neither a skill nor a host command";; esac
done

for d in skills/*/; do
  n=$(basename "$d")
  sed -n '2,6p' "$d/SKILL.md" | grep -qx "name: $n" || fail "skills/$n/SKILL.md name is not $n"
  for m in $(find "$d" -name '*.md'); do
    for p in $(grep -oE '(\.\./[a-z-]+/)?(references|scripts|templates)/[A-Za-z0-9_.-]+' "$m" | sort -u); do
      [ -e "$d$p" ] || [ -e "$(dirname "$m")/$p" ] || fail "$m points at missing $p"
    done
  done
  for f in "$d"references/*; do
    [ -e "$f" ] || continue
    grep -q "references/$(basename "$f")" "$d/SKILL.md" || fail "$f is not linked from its SKILL.md"
  done
  for f in "$d"scripts/*; do
    [ -e "$f" ] || continue
    grep -rlF "$(basename "$f")" skills hooks scripts | grep -qvx "$f" || fail "$f is not mentioned by any doc or script"
  done
done

for p in $(grep -E '^\| `' README.md | cut -d'|' -f2 | grep -oE '`[^`]+`' | tr -d '`'); do
  [ -e "$p" ] || fail "README layout lists missing $p"
done

for t in $(grep -oE 'test-[a-z-]+\.sh' AGENTS.md | sort -u); do
  [ -f "tests/$t" ] || fail "AGENTS.md names missing tests/$t"
done

# Specs and plans go where the skills say; the contract, docs/README.md and .gitignore agree.
for pair in brainstorming:docs/specs writing-plans:docs/plans; do
  p=$(grep -oE "${pair#*:}/[^\`]+" "skills/${pair%%:*}/SKILL.md" | head -1)
  state=committed; git check-ignore -q --no-index "$p" 2>/dev/null && state=git-ignored
  [ -n "$p" ] && grep -qF "$p" hooks/contract.md && grep -qF "${p##*/}\`, $state" docs/README.md ||
    fail "${pair%%:*} saves to ${p:-?} ($state); hooks/contract.md or docs/README.md disagrees"
done

# Claude Code only delivers an update when the version changes.
if base=$(git merge-base HEAD origin/main 2>/dev/null) &&
   ! git diff --quiet "$base" -- skills hooks scripts .claude-plugin .codex-plugin .agents; then
  [ "$(git show "$base:.claude-plugin/plugin.json" | version)" != "$v" ] ||
    fail "shipped files changed since origin/main; bump version in both plugin.json files"
fi
echo PASS
