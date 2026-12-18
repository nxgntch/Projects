#!/usr/bin/env bash
# A docs-only branch (12 changed lines) on main, with a passing pre-push review saved for that branch and head (run with --scaffold).
[ -z "$(ls -A | grep -vx .git)" ] || { echo "scaffold.sh: run only in an empty folder or a fresh git init (claude plugin eval --scaffold makes one)" >&2; exit 1; }
g() { git -c user.name=eval -c user.email=eval@example.invalid "$@"; }
git checkout -q -B main
mkdir -p docs; seq -f 'line %g of the guide' 1 30 > docs/guide.md
git add -A && g commit -qm "guide"
git update-ref refs/remotes/origin/main HEAD
git checkout -q -b fix-typos
{ seq -f 'Line %g of the guide' 1 6; seq -f 'line %g of the guide' 7 30; } > docs/guide.md
g commit -qam "fix typos in the guide"
printf 'Branch: fix-typos\nBase: %s\nHead: %s\nMode: full\n\nNo blocking issues.\n\nVERDICT: PASS\n' "$(git rev-parse origin/main)" "$(git rev-parse HEAD)" > "$(git rev-parse --absolute-git-dir)/pre-push-review.md"
