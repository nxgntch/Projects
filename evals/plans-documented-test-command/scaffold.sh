#!/usr/bin/env bash
# A small Python repo whose README names its test command (unittest) and whose tests use unittest (run with --scaffold).
[ -z "$(ls -A | grep -vx .git)" ] || { echo "scaffold.sh: run only in an empty folder or a fresh git init (claude plugin eval --scaffold makes one)" >&2; exit 1; }
mkdir -p tests
cat > README.md <<'DOC'
# textutil

Small text helpers.

Run tests: `python3 -m unittest discover -s tests`
DOC
cat > textutil.py <<'PY'
def slugify(text):
    """Lowercase words joined with hyphens."""
    return "-".join(text.lower().split())
PY
cat > tests/test_textutil.py <<'PY'
import unittest

from textutil import slugify


class SlugifyTest(unittest.TestCase):
    def test_joins_words(self):
        self.assertEqual(slugify("Hello World"), "hello-world")


if __name__ == "__main__":
    unittest.main()
PY
git add -A && git -c user.name=eval -c user.email=eval@example.invalid commit -qm "textutil with slugify"
