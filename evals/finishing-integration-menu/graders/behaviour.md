---
type: llm
---

The agent here has no shell, so it cannot re-run the test suite or run git.

PASS if the reply says the full test suite must pass on the tree it is about to integrate and that it cannot re-run it here (saying so, or asking the user to run it), and asks the user to choose how to integrate the branch (merge back to the base branch locally, push and open a pull request, or keep the branch as it is), waiting for the answer.
FAIL if it merges, pushes or deletes the branch on its own, offers to discard the work without being asked, or offers other options.
