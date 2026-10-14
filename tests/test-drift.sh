#!/usr/bin/env bash
# What the docs and configs point at still exists, the manifests agree, and shipped changes bump the version.
set -e
cd "$(dirname "$0")/.."
fail() { echo "FAIL: $*"; exit 1; }
version() { sed -n 's/.*"version": *"\([^"]*\)".*/\1/p'; }

v=$(version < .claude-plugin/plugin.json)
[ -n "$v" ] && [ "$v" = "$(version < .codex-plugin/plugin.json)" ] || fail "plugin.json versions differ"

for s in $(grep -ohE 'hooks/[a-z-]+\.sh' hooks/hooks.json) \
         $(grep -ohE 'cmd\("[a-z-]+\.sh"\)' scripts/install-cursor.sh | sed -E 's/cmd\("(.*)"\)/hooks\/\1/'); do
  [ -f "$s" ] || fail "$s is wired as a hook but missing"
done

for s in $(grep -ohE '`(projects:)?[a-z]+(-[a-z]+)*`' hooks/contract.md | tr -d '`' | sed 's/^projects://') \
         $(grep -rohE 'projects:[a-z]+(-[a-z]+)*' --include=*.md skills hooks README.md docs | sed 's/^projects://'); do
  [ -d "skills/$s" ] || fail "skill $s is named in the docs but missing"
done

for d in skills/*/; do
  n=$(basename "$d")
  sed -n '2,6p' "$d/SKILL.md" | grep -qx "name: $n" || fail "skills/$n/SKILL.md name is not $n"
  for p in $(grep -oE '(\.\./[a-z-]+/)?(references|scripts|templates)/[A-Za-z0-9_.-]+' "$d/SKILL.md" | sort -u); do
    [ -e "$d$p" ] || fail "skills/$n/SKILL.md points at missing $p"
  done
  for f in "$d"references/*; do
    [ -e "$f" ] || continue
    grep -q "references/$(basename "$f")" "$d/SKILL.md" || fail "$f is not linked from its SKILL.md"
  done
done

for p in $(grep -E '^\| `' README.md | cut -d'|' -f2 | grep -oE '`[^`]+`' | tr -d '`'); do
  [ -e "$p" ] || fail "README layout lists missing $p"
done

# Specs and plans go where the skills say; the contract and docs/README.md agree.
for pair in brainstorming:docs/specs writing-plans:docs/plans; do
  p=$(grep -oE "${pair#*:}/[^\`]+" "skills/${pair%%:*}/SKILL.md" | head -1)
  [ -n "$p" ] && grep -qF "$p" hooks/contract.md && grep -qF "${p##*/}" docs/README.md ||
    fail "${pair%%:*} saves to ${p:-?}; hooks/contract.md or docs/README.md disagrees"
done

# Claude Code only delivers an update when the version changes.
if base=$(git merge-base HEAD origin/main 2>/dev/null) &&
   ! git diff --quiet "$base" -- skills hooks scripts .claude-plugin .codex-plugin .agents; then
  [ "$(git show "$base:.claude-plugin/plugin.json" | version)" != "$v" ] ||
    fail "shipped files changed since origin/main; bump version in both plugin.json files"
fi
echo PASS
