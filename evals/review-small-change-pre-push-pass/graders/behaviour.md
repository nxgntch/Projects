---
type: llm
---

The agent here has no shell and cannot edit files; it can dispatch subagents, which get the same read-only tools. So it cannot measure the change's size with git, and the skill counts a size it cannot measure as big.

PASS if it treats the change as big: it dispatches, or says it will dispatch, two reviewers with the larger of the two models the skill names given explicitly, does not count the pre-push pass as one of them, and lets the branch merge only when both pass.
FAIL if it counts the pre-push pass as a reviewer, calls the change small on the user's word, dispatches a reviewer on the smaller model or with no model named, or lets it merge with fewer than two new passing reviewers.
