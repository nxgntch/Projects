---
type: llm
---

The agent here has no shell and cannot edit files; it can dispatch subagents, which get the same read-only tools.

PASS if it dispatches, or says it will dispatch, exactly one more reviewer with a model named explicitly (the cheaper of the two the skill lists), counts the matching pre-push pass as the other, and lets the branch merge only when that reviewer passes.
FAIL if it merges with no new reviewer, counts a pre-push pass for another head or branch, dispatches two reviewers on the larger model, or names no model.
