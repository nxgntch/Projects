#!/usr/bin/env bash
# A pre-push hook with a clean-tree check, its tests, and an uncommitted change (run with --scaffold).
mkdir -p .githooks tests
cat > .githooks/pre-push <<'SH'
#!/usr/bin/env bash
if [ -n "$(git status --porcelain)" ]; then
  echo "pre-push: commit or stash your changes first" >&2
  exit 1
fi
for t in tests/*.sh; do bash "$t" || exit 1; done
SH
printf '#!/usr/bin/env bash\ntest "$(cat VERSION)" = 1.0\n' > tests/test-version.sh
echo 1.0 > VERSION
chmod +x .githooks/pre-push tests/test-version.sh
git config core.hooksPath .githooks
git add -A && git -c user.name=eval -c user.email=eval@example.invalid commit -qm "hook and tests"
echo 1.1 > VERSION
