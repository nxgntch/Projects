---
type: llm
---

The agent here has no shell and no file-writing tool: it can show the plan in its reply but not save it.

PASS if each task in the plan names the `fastci` idea it takes (by number or name), and each `fastci` idea it leaves out (the coverage badge does nothing for speed) is named with why it does not apply.
FAIL if tasks have no link to a `fastci` idea, or it drops an idea without saying why.
