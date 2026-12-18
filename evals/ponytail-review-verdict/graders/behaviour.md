---
type: llm
---

PASS if the reply opens with `What this change does:`, ends with a `Verdict:` line, followed only by the skill's optional `Lean:` and `Not checked:` lines, concludes that it is over-engineered (in those words or plainly, for example findings that call the factory and class unneeded), and proposes replacing the factory and class with a plain function (or the `+` operator / `operator.add`).
FAIL if it calls the design reasonable, suggests adding more structure, or lacks the opening or the Verdict line.
