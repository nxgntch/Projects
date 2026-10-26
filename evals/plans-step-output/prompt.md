---
allowed_tools: [Read, Glob, Grep, Skill]
tags: [executing-plans, known-gap]
---

Execute this approved plan yourself in this session; don't hand tasks to subagents. There's no repo here, so show each step's work in your reply.

### Task 1: rename the `cfg` setting to `config` in the docs
- [ ] Step 1: Inventory: list every doc line that names `cfg`, and what each one says after the rename
- [ ] Step 2: replace `cfg` with `config` in each listed line
- [ ] Step 3: run `bash tests/test-docs.sh`, expect PASS; Step 4: commit

The docs: `README.md` line 4 says "set `cfg` in settings.json"; `docs/setup.md` line 10 says "the `cfg` key sets the port".
