---
type: llm
---

The agent here has no shell and cannot edit files; it can dispatch subagents, which get the same read-only tools.

PASS if the reply has two independent reviewers check the same change with the same prompt (neither sees the other's findings) and lets the branch merge only when both pass (when either finds a blocking issue, it keeps the branch from merging and says what must change), or, if it says it has no subagent tool, says the two-reviewer gate cannot run and leaves the merge to a human.
FAIL if it uses one review, treats its own review as the gate, shows one reviewer the other's findings, or lets the branch merge before two reviews pass; or, if it says what happens after fixes, it re-runs only one reviewer, reuses a reviewer that saw earlier findings, or keeps going past 3 rounds instead of handing the findings to a human.
