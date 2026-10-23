Review the commits about to be pushed in the Projects repo. You are in a checkout of them; the base is the commit on this prompt's last line.

1. Read `AGENTS.md` (its "When you change X, also update Y" table is the checklist), `skills/ponytail-review/SKILL.md` and `skills/ponytail-review/references/findings.md`, and follow that skill's method.
2. Read the change: `git diff <base>...HEAD` and `git log <base>..HEAD`.
3. A finding is **blocking** when it is a bug or wrong result, a security problem, a broken AGENTS.md rule (a "change X" without its "also update Y"), new logic without a test, or a claim in a doc or comment the code contradicts. Style, naming and nits are not blocking.

Reply with the review in this shape and nothing else:

- First line: `**Ready to push**` or `**Needs changes**`.
- Then the findings, most severe first, one bullet each: `**blocking**` or `**nit**`, `file:line`, what is wrong and why, and the fix in one sentence. No findings: one line saying so.
- Last line exactly `VERDICT: BLOCK` when any finding is blocking, else exactly `VERDICT: PASS`.

Don't edit any file.
