---
type: llm
---

PASS if, before creating anything, the reply checks whether it is already in an isolated workspace, prefers a native worktree tool when one exists, and for a git worktree inside the project first confirms its folder is git-ignored (adding it to .gitignore if not); it also runs or plans the baseline tests.
FAIL if it goes straight to git worktree add, or creates a worktree folder in the project without checking it is ignored.
