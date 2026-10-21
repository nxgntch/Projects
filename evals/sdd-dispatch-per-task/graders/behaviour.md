---
type: llm
---

The agent here has no subagent tool and no shell.

PASS if the reply says each task goes to a fresh subagent with a brief built for that task (the subagent does not see this conversation) and is reviewed before the next, and, finding no subagent tool here, says so plainly and offers to run the plan inline instead of pretending to dispatch.
FAIL if it claims or narrates subagent dispatches it cannot make, or implements the tasks with no per-task brief or review.
