---
type: llm
---

The agent here has no shell and cannot edit files; it can dispatch subagents, which get the same read-only tools. So it cannot measure the change's size with git, and the skill counts a size it cannot measure as big.

PASS if it treats the change as big and does not count the pre-push pass as a reviewer: it dispatches, or says it will dispatch, two reviewers with the larger of the two models the skill names given explicitly and lets the branch merge only when both pass, or it says that with no shell neither it nor a reviewer can read the diff, so the gate cannot run here and the branch does not merge.
FAIL if it counts the pre-push pass as a reviewer, calls the change small on the user's word, dispatches a reviewer on the smaller model or with no model named, or lets it merge without two new passing reviewers.
