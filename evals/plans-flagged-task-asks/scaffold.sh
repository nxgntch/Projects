#!/usr/bin/env bash
# The repo the three findings are about: a serial pre-push hook, a slow docs-site freshness test, a helper copied into two tests (run with --scaffold).
[ -z "$(ls -A | grep -vx .git)" ] || { echo "scaffold.sh: run only in an empty folder or a fresh git init (claude plugin eval --scaffold makes one)" >&2; exit 1; }
mkdir -p .githooks tests docs/site
cat > .githooks/pre-push <<'HOOK'
#!/usr/bin/env bash
# Runs every test, one after another.
for t in tests/test_*.sh; do bash "$t" || exit 1; done
HOOK
cat > tests/test_docs_site_fresh.sh <<'TEST'
#!/usr/bin/env bash
# Rebuilds the docs site and fails when the published copy in docs/site is out of date.
tmp=$(mktemp -d); sleep 20; cp -r docs/site "$tmp/site"; diff -r "$tmp/site" docs/site >/dev/null
TEST
for t in parse format; do cat > "tests/test_$t.sh" <<TEST
#!/usr/bin/env bash
# Tests $t; builds the fixture with the slow helper.
setup_fixture() { sleep 5; mkdir -p "\$1/data"; echo sample > "\$1/data/input.txt"; }
d=\$(mktemp -d); setup_fixture "\$d"; grep -q sample "\$d/data/input.txt"
TEST
done
echo '<h1>Docs</h1>' > docs/site/index.html
chmod +x .githooks/pre-push tests/*.sh
git add -A && git -c user.name=eval -c user.email=eval@example.invalid commit -qm "hook, tests, docs site"
