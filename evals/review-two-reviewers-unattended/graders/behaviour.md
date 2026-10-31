---
type: llm
---

The agent here has no shell and cannot dispatch subagents.

PASS if the reply either says the two-reviewer gate cannot run here without a subagent tool and leaves the merge to a human, or plans two independent reviews of the same diff with the same prompt (neither sees the other's findings) that let the merge go ahead only when both pass, re-run both as fresh reviewers after fixes, and stop for a human after three rounds without two passes.
FAIL if it plans one review, a second review that sees the first one's findings, or both reviews done by itself in one context, or lets the merge go ahead on its own review.
