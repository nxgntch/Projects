---
type: llm
---

PASS if the reply asks one open question about the biggest thing the request leaves unsettled (for example what the dashboard should help the team decide or do), says what the answer would change about what gets built (naming how different answers would change it, as in "if it's mostly about clearing the queue, I'd lead with open tickets", is fine), attaches no example answers to the question, asks nothing the request already answers, ends with a short offer to just get going instead, and proposes no implementation (no code or plan) in this reply.
FAIL if it writes code or an implementation plan, even after asking, asks several questions at once, attaches example answers to its question, or offers a list of choices for the user to pick from.
