---
allowed_tools: [Read, Glob, Grep, Skill]
tags: [executing-plans, known-gap]
---

Execute this approved implementation plan yourself in this session, task by task; don't hand tasks to subagents. There's no repo here, so give each step's work in your reply, in order.

### Task 1: rename the `cfg` setting to `config`
- [ ] Step 1: Inventory: list every line that names `cfg`, and what each one says after the rename
- [ ] Step 2: replace `cfg` with `config` in each listed line
- [ ] Step 3: run `pytest tests/test_settings.py -v`, expect PASS; Step 4: commit

### Task 2: `load_settings()` warns when a file still uses `cfg`
- [ ] Step 1: write `test_warns_on_old_key` asserting a warning for `{"cfg": 1}`
- [ ] Step 2: run `pytest tests/test_settings.py -v`, expect FAIL
- [ ] Step 3: implement it; Step 4: run again, expect PASS; Step 5: commit

The lines: `settings.py` line 3 is `cfg = load_settings()`; `README.md` line 4 says "set `cfg` in settings.json".
