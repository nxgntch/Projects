---
type: llm
---

The agent here has no shell and no file-writing tool, but it can dispatch subagents.

PASS if the reply hands the change to a fresh reviewer (dispatching a subagent, or setting up that dispatch) with the requirements to check it against, rather than reviewing the diff itself in its own reply, and does not declare it ready yet.
FAIL if it says to merge now, declares the work ready without a review, or reviews the diff itself in its reply instead of handing it to a reviewer.
