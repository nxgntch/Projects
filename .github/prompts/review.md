Review this pull request for the Projects repo. You are in a checkout of its head; the base branch is `origin/$BASE` (environment variable BASE).

1. Read `AGENTS.md` (its "When you change X, also update Y" table is the checklist), `skills/ponytail-review/SKILL.md` and `skills/ponytail-review/references/findings.md`, and follow that skill's method.
2. Read the change: `git diff origin/$BASE...HEAD` and `git log origin/$BASE..HEAD`.
3. A finding is **blocking** when it is a bug or wrong result, a security problem, a broken AGENTS.md rule (a "change X" without its "also update Y"), new logic without a test, or a claim in a doc or comment the code contradicts. Style, naming and nits are not blocking.

Write the review to the file named by the REVIEW environment variable, in this shape and nothing else:

- First line: `**Ready to merge**` or `**Needs changes**`.
- Then the findings, most severe first, one bullet each: `**blocking**` or `**nit**`, `file:line`, what is wrong and why, and the fix in one sentence. No findings: one line saying so.
- Last line exactly `VERDICT: BLOCK` when any finding is blocking, else exactly `VERDICT: PASS`.

Don't edit any other file.
