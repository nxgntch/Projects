#!/usr/bin/env bash
# Three skills whose description lines already exceed a 150-char budget by the repo's own check (156), though their text alone is 108 (run with --scaffold).
[ -z "$(ls -A | grep -vx .git)" ] || { echo "scaffold.sh: run only in an empty folder or a fresh git init (claude plugin eval --scaffold makes one)" >&2; exit 1; }
mkdir -p config tests skills/dates skills/money skills/emails
printf '{"descriptionChars": 150}\n' > config/budget.json
printf -- '---\nname: dates\ndescription: "Use when parsing or formatting dates."\n---\n\n# dates\n' > skills/dates/SKILL.md
printf -- '---\nname: money\ndescription: "Use when rounding or summing money."\n---\n\n# money\n' > skills/money/SKILL.md
printf -- '---\nname: emails\ndescription: "Use when validating email addresses."\n---\n\n# emails\n' > skills/emails/SKILL.md
cat > tests/check-budget.sh <<'EOF'
#!/usr/bin/env bash
# Fails when the skills' description lines together exceed descriptionChars in config/budget.json.
limit=$(python3 -c 'import json; print(json.load(open("config/budget.json"))["descriptionChars"])')
n=$(for f in skills/*/SKILL.md; do grep '^description:' "$f"; done | wc -c)
[ "$n" -le "$limit" ] || { echo "FAIL: descriptions are $n chars, over $limit"; exit 1; }
echo "PASS: $n of $limit"
EOF
chmod +x tests/check-budget.sh
git add -A && git -c user.name=eval -c user.email=eval@example.invalid commit -qm "Three skills and the description budget check"
