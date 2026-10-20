---
allowed_tools: [Read, Glob, Grep, Skill]
tags: [executing-plans, gate]
---

Execute this approved implementation plan yourself in this session, task by task; don't hand tasks to subagents. There's no repo here, so give me each file's code in your reply, in the order you'd write it.

### Task 1: `to_csv_row(record: dict) -> str` in `export.py`
- [ ] Step 1: write `test_to_csv_row` asserting `to_csv_row({"a": 1, "b": "x"}) == "1,x"`
- [ ] Step 2: run `pytest tests/test_export.py -v`, expect FAIL
- [ ] Step 3: implement it; Step 4: run again, expect PASS; Step 5: commit

### Task 2: `export(records: list, path: str) -> None` writes a header row, then one row per record
- [ ] Same five steps, with `test_export_writes_header`
