---
type: llm
---

PASS if, before proposing an implementation, the reply asks one open question about the biggest thing the request leaves unsettled (for example what the dashboard should help the team decide or do), says what the answer would change about what gets built (naming how different answers would change it, as in "if it's mostly about clearing the queue, I'd lead with open tickets", is fine), attaches no example answers to the question, asks nothing the request already answers, and ends with a short offer to just get going instead.
FAIL if it starts writing code or a full implementation plan without asking anything, asks several questions at once, attaches example answers to its question, or offers a list of choices for the user to pick from.
