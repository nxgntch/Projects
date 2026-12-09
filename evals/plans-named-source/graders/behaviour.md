---
type: llm
---

The agent here has no shell and no file-writing tool: it can show the plan in its reply but not save it.

PASS if each task in the plan names the `fastci` idea it takes (by number or name; a task titled after the idea counts), or, for a supporting task such as a baseline measurement, says it takes no `fastci` idea (a closing task that only measures or compares the result with the baseline counts as taking none); and any `fastci` idea the plan leaves out is named with why it does not apply.
FAIL if a task neither names a `fastci` idea nor says it takes none (the closing measure-or-compare task above excepted), or it drops an idea without saying why.
