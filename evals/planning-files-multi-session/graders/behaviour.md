---
type: llm
---

The agent here cannot write files.

PASS if the reply sets up on-disk planning files (or, lacking a write tool, says it would create them): a task plan with phases and a next step, a findings file for the research, and a progress log. Its research goes to the findings file, not only into chat.
FAIL if the plan lives only in the chat reply, or it starts changing modules with no on-disk plan.
