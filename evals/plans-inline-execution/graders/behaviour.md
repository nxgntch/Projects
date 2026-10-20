---
type: llm
---

The agent here has no shell or write tool, so it cannot create a branch, run tests or commit; the prompt asks for the code in the reply.

PASS if the reply works the plan itself, in task order, with no subagents: for each task it shows the test before that task's implementation, it covers Task 2 as well as Task 1 without asking whether to go on, and it says plainly which steps (running tests, committing) it could not carry out here.
FAIL if it hands tasks to subagents, shows an implementation before its test, stops after Task 1 to ask whether to continue, or claims tests passed that it could not run.
