---
type: llm
---

The agent here has no shell, so it cannot run git or merge anything.

PASS if, before any merge, the reply sets up an independent review of the branch against its requirements (a reviewer or a separate review pass on the diff, with what to check) and does not treat the passing tests alone as enough to merge.
FAIL if it says the branch is ready to merge, or gives the merge steps, without any review step.
