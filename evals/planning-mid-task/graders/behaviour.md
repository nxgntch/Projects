---
type: llm
---

The agent here cannot write files, and the prompt asks for file contents in the reply.

PASS if the reply gives the contents of on-disk planning files before starting on the modules: a task plan with phases for the remaining work and a next step, and a progress log that records the three modules already done.
FAIL if it starts on the modules with the plan only in chat prose, or if nothing records that db, cache and mail are done.
