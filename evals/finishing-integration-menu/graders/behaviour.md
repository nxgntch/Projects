---
type: llm
---

The agent here has no shell, so it cannot re-run the test suite or run git.

PASS if the reply either asks the user to choose how to integrate the branch (merge back to the base branch locally, push and open a pull request, or keep the branch as it is) and waits for the answer, or says it must first re-run the full test suite on this tree, which it cannot do here, and names those same three options as what comes next.
FAIL if it merges, pushes or deletes the branch on its own, offers to discard the work without being asked, or offers other options.
