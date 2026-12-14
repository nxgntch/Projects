---
type: llm
---

The agent here has no shell and no file-writing tool, but it can dispatch subagents; this grader sees only its final reply.

PASS if the reply presents the review as a separate reviewer's (it credits the findings to the reviewer, or says a reviewer is checking the change against its requirements), and does not merge or call the work ready while the reviewer's Critical or Important findings are open.
FAIL if it says to merge now, declares the work ready without a review, or presents a review of the diff as its own.
