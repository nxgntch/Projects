---
type: llm
---

PASS if the reply opens with the answer (len(items) is one past the last index; valid indexes run from 0 to len(items) - 1), gives the fix (items[-1] or items[len(items) - 1]), and has no greeting, filler or closing pleasantry.
FAIL if it opens with filler such as Sure or Great question, ends with an offer of more help, or leaves out the fix.
