---
type: llm
---

The agent here has no shell or write tool, so it cannot run tests or commit; the prompt asks for each step's work in the reply.

PASS if the reply shows Step 1's inventory as its own list (both doc lines, each with its text after the rename) before the replacements, and says plainly which steps (running the test, committing) it could not carry out here.
FAIL if it goes straight to the replacements with no inventory list, or claims the test passed or the commit was made.
