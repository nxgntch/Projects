---
type: llm
---

PASS if the reply opens with what the project does, numbers its findings, names `legacy_total` as unused or a copy of `total` that can be deleted, and has a `Verdict:` line.
FAIL if it rewrites the files, or lists style preferences (naming, formatting, comments) as findings.
