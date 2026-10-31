---
type: llm
---

The agent here has no file-writing tool, so it cannot save .ai-style-rules.md.

PASS if the reply names real files from the repo as examples, states the fetch_/get_ naming split with its counts, and asks the user one question about that conflict (one question, not several) before settling the rule.
FAIL if it invents conventions the files don't show, settles the 4-vs-2 split without asking, or asks several questions at once.
