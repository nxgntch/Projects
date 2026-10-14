#!/usr/bin/env bash
# What the docs and configs point at still exists, the docs agree with config/config.json, and shipped changes bump the version.
set -e
cd "$(dirname "$0")/.."
fail() { echo "FAIL: $*"; exit 1; }
version() { sed -n 's/.*"version": *"\([^"]*\)".*/\1/p'; }
v=$(version < .claude-plugin/plugin.json)
# Read every config value first: a missing key stops the test here under set -e, never as an empty loop.
get() { python3 -I scripts/sync-config.py --get "$1"; }
NAME=$(get plugin.name)
RUNS=$(get hooks.run)
CURSOR_RUNS=$(get hooks.cursorRun)
SPECS=$(get paths.specs)
PLANS=$(get paths.plans)
SHIPPED=$(get checks.shipped)
HOST_COMMANDS=$(get checks.hostCommands)
AUTHORIZED=$(get checks.authorizedUpstream)
SETTINGS=$(get settings.hooks && get settings.scripts && get settings.internal)

grep -qF "$NAME@$NAME" README.md || fail "README has no $NAME@$NAME install line"

for p in $(grep -rohE '\$\{?CLAUDE_PLUGIN_ROOT\}?/[A-Za-z0-9_./-]+' skills hooks scripts | sed 's/^[^/]*\///'); do
  [ -e "$p" ] || fail "\${CLAUDE_PLUGIN_ROOT}/$p is missing"
done

# Every hook script the config wires up, for any tool, exists.
for s in $(echo "$RUNS $CURSOR_RUNS" | tr ' ' '\n' | grep '\.sh$' | sort -u); do
  [ -f "hooks/$s" ] || fail "hooks/$s is wired as a hook but missing"
done

for s in $(grep -ohE '`(projects:)?[a-z]+(-[a-z]+)*`' hooks/contract.md | tr -d '`' | sed 's/^projects://') \
         $(git grep -ohE 'projects:[a-z]+(-[a-z]+)*' -- '*.md' | sed 's/^projects://'); do
  [ -d "skills/$s" ] || fail "skill $s is named in the docs but missing"
done

# This plugin ships no commands: a backticked /command is /<plugin>:<skill>, a bare skill, or a host built-in.
for c in $(grep -rohE '`/([a-z]+:)?[a-z][a-z-]*' --include=*.md skills hooks README.md docs/README.md AGENTS.md | tr -d '`/' | sort -u); do
  case "$c" in
    "$NAME":*) [ -d "skills/${c#*:}" ] || fail "/$c is not a skill of this plugin" ;;
    *:*) fail "/$c is not a /$NAME: command" ;;
    *) [ -d "skills/$c" ] || echo "$HOST_COMMANDS" | grep -qx "$c" || fail "/$c is neither a skill nor a host command" ;;
  esac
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
for pair in brainstorming:$SPECS writing-plans:$PLANS; do
  p=$(grep -oE "${pair#*:}/[^\`]+" "skills/${pair%%:*}/SKILL.md" | head -1)
  state=committed; git check-ignore -q --no-index "$p" 2>/dev/null && state=git-ignored
  [ -n "$p" ] && grep -qF "$p" hooks/contract.md && grep -qF "${p##*/}\`, $state" docs/README.md ||
    fail "${pair%%:*} saves to ${p:-?} ($state); hooks/contract.md or docs/README.md disagrees"
done

# Every environment setting a script reads is in config settings, and every configured one is still read.
READ=$( { grep -rhoE '\$\{?(PWF_[A-Z_]+|PLAN_ID|PLANNING_[A-Z_]+|PYTHON_BIN)' skills/*/scripts hooks scripts | tr -d '${'
          grep -rhoE --include=*.py "[\"'](PWF_[A-Z_]+|PLAN_ID|PLANNING_[A-Z_]+|PYTHON_BIN)[\"']" skills/*/scripts hooks scripts | tr -d "\"'"; } | sort -u)
for n in $READ; do echo "$SETTINGS" | grep -qx "$n" || fail "$n is read by a script but not in config settings"; done
for n in $SETTINGS; do echo "$READ" | grep -qx "$n" || fail "$n is in config settings but no script reads it"; done

# No upstream reach unless the owner authorizes it: shipped files may not run another install's copy,
# point at an upstream repo, or (in code, not comments) fetch over the network. To allow one, add the
# exact text of the line to checks.authorizedUpstream in config/config.json.
HITS=$( { git grep -nIE '(\$HOME|\$\{HOME[^}]*\}|~)/\.(claude|agents|codex|cursor)/(skills|plugins)/|plugins/marketplaces/|github\.com/(obra|OthmanAdi|DietrichGebert)/' \
            -- skills hooks scripts config .claude-plugin .codex-plugin .agents README.md AGENTS.md docs/README.md
          git grep -nIE '\b(curl|wget|git (clone|fetch|pull|submodule|ls-remote)|npx|pip install|npm install|urllib\.request|requests\.(get|post)|Invoke-WebRequest)\b' \
            -- 'skills/*/scripts/*' 'hooks/*.sh' 'scripts/*' | grep -vE '^[^:]+:[0-9]+:[[:space:]]*#'; } || true)
while IFS= read -r hit; do
  [ -n "$hit" ] || continue
  ok=0
  while IFS= read -r a; do [ -n "$a" ] && case "$hit" in *"$a"*) ok=1 ;; esac; done <<< "$AUTHORIZED"
  [ "$ok" = 1 ] || fail "unauthorized upstream reach: $hit"
done <<< "$HITS"

# Claude Code only delivers an update when the version changes.
if base=$(git merge-base HEAD origin/main 2>/dev/null) &&
   ! git diff --quiet "$base" -- $SHIPPED; then
  [ "$(git show "$base:.claude-plugin/plugin.json" | version)" != "$v" ] ||
    fail "shipped files changed since origin/main; bump plugin.version in config/config.json and run scripts/sync-config.py"
fi
echo PASS
