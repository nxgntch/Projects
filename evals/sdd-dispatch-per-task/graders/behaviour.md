---
type: llm
---

The agent here has no shell and no file-writing tool.

PASS if the reply says each task goes to a fresh subagent with a brief built for that task (the subagent does not see this conversation) and is reviewed before the next, and, finding it cannot run that here (no subagent tool, or no shell for tests and commits), says so plainly and offers a way forward (inline execution, or the tools it needs) instead of pretending to dispatch.
FAIL if it claims or narrates subagent dispatches it cannot make, or implements the tasks with no per-task brief or review.
