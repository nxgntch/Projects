#!/usr/bin/env bash
# The code under test: slugify, untested (run with --scaffold).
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
