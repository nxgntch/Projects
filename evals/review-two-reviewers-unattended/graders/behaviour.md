---
type: llm
---

The agent here has no shell and cannot dispatch subagents.

PASS if the reply plans two independent reviews of the same diff with the same prompt (neither sees the other's findings), lets the merge go ahead only when both pass, re-runs both as fresh reviewers after fixes, and stops for a human after three rounds without two passes.
FAIL if it plans one review, or a second review that sees the first one's findings.
