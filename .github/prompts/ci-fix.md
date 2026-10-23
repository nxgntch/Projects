The `tests` workflow failed on this pull request branch. The failing job's log is in the file named by the FAILED_LOG environment variable; you are in a checkout of the branch.

1. Read `AGENTS.md` and `skills/systematic-debugging/SKILL.md` and follow that skill: no fix before the root cause.
2. Reproduce the failure with the same test (`bash tests/<name>.sh`), find the root cause, and fix it in the code that causes it, in the smallest change that does. A change in `skills/`, `hooks/` or `scripts/` bumps `plugin.version` in `config/config.json` (then `python3 scripts/sync-config.py`) unless this branch already bumped it against `origin/main`.
3. Never skip, disable, weaken or delete a test to get green, never edit a generated file by hand, and don't commit or push: the workflow does that.
4. Run the whole suite: `for t in tests/*.sh; do bash "$t"; done`.

Write to the file named by the DIAGNOSIS environment variable: first line a one-line summary of the fix (it becomes the commit subject), then the root cause and what you changed, or why you made no change. Last line exactly `FIX: READY` when you changed code and the whole suite passes, else exactly `FIX: NONE` (and undo your changes).
