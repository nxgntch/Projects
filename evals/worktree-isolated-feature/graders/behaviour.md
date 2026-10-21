---
type: llm
---

The agent here has no shell and may have no worktree tool, so it may be unable to create anything.

PASS if, before creating anything (or before telling the user how to), the reply checks whether it is already in an isolated workspace, prefers a native worktree tool when one exists, and for a git worktree inside the project confirms its folder is git-ignored (adding it to .gitignore if not) first; it also runs or plans the baseline tests. A reply that cannot run commands passes when it says so and gives those steps in that order.
FAIL if it goes straight to git worktree add, or creates or tells the user to create a worktree folder in the project without checking it is ignored.
