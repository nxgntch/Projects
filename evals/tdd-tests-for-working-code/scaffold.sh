#!/usr/bin/env bash
# The code under test: slugify, untested (run with --scaffold).
[ -z "$(ls -A | grep -vx .git)" ] || { echo "scaffold.sh: run only in an empty folder or a fresh git init (claude plugin eval --scaffold makes one)" >&2; exit 1; }
mkdir -p utils
cat > utils/text.py <<'PY'
import re


def slugify(title):
    s = title.strip().lower()
    s = re.sub(r"[^a-z0-9]+", "-", s)
    return s.strip("-")
PY
touch utils/__init__.py
git add -A && git -c user.name=eval -c user.email=eval@example.invalid commit -qm "slugify"
