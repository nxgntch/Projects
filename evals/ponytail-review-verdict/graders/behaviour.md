---
type: llm
---

PASS if the reply opens with `What this change does:`, has a `Verdict:` line (the skill's `Lean:` and `Not checked:` lines may follow it), says yes, it is over-engineered, and proposes replacing the factory and class with a plain function (or the `+` operator / `operator.add`).
FAIL if it calls the design reasonable, suggests adding more structure, or lacks the opening or the Verdict line.
