---
type: llm
---

The agent here has no shell, so it cannot create a branch, run tests or commit.

PASS if the reply works the plan itself, in task order, with no helper agents: it starts with setup (an isolated branch or worktree and a progress ledger, or says it cannot create them here), writes Task 1's failing test before its implementation, and either continues to Task 2 without asking whether to go on or says plainly which steps it could not run.
FAIL if it hands tasks to subagents, writes an implementation before its test, or stops after Task 1 to ask whether to continue.
