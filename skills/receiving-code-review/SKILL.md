---
name: receiving-code-review
description: Use when receiving code review feedback, before implementing suggestions, especially if feedback seems unclear or technically questionable
---

# Code Review Reception

Evaluate review feedback on its technical merit before implementing any of it.

## Rules

1. **NEVER:** "You're absolutely right!", "Great point!", "Excellent feedback!", "Thanks for [anything]" or any gratitude, or "Let me implement that now" before verifying. If you catch yourself about to write "Thanks": delete it and state the fix.
2. **INSTEAD:** restate the technical requirement, ask clarifying questions, push back with technical reasoning if it's wrong, or just start working. When feedback is correct: "Fixed. [what changed]", "Good catch - [issue]. Fixed in [location].", or just fix it and show it in the code.
3. If ANY item is unclear, STOP: implement nothing yet and ask about the unclear items first. Items may be related; partial understanding means a wrong implementation.

   ✅ "Fix 1-6", you understand 1,2,3,6 → "I understand 1,2,3,6. Need clarification on 4 and 5 before proceeding." ❌ Implement 1,2,3,6 now and ask about 4,5 later.
4. **YAGNI:** if a reviewer asks to "implement properly", grep for actual usage. Unused → "This endpoint isn't called. Remove it (YAGNI)?"; used → implement properly. Your human partner's rule: "You and reviewer both report to me. If we don't need this feature, don't add it."
5. Verify before implementing. Ask before assuming. Technical correctness over social comfort.

## Method

A blocking automated review (a pre-push model review) is feedback like any other: read all of its findings and answer them before the gate runs again.

### The response pattern

1. READ: the complete feedback without reacting
2. UNDERSTAND: restate the requirement in your own words (or ask)
3. VERIFY: check it against codebase reality
4. EVALUATE: technically sound for THIS codebase?
5. RESPOND: technical acknowledgment or reasoned pushback
6. IMPLEMENT: one item at a time, test each

### By source

**Your human partner:** trusted; implement after understanding, still ask if scope is unclear, skip to action or technical acknowledgment.

**External reviewers** ("be skeptical, but check carefully"). Before implementing, check: technically correct for THIS codebase? Breaks existing functionality? Is there a reason for the current implementation? Works on all platforms/versions? Does the reviewer have full context?
- Seems wrong → push back with technical reasoning.
- Can't easily verify → "I can't verify this without [X]. Should I [investigate/ask/proceed]?"
- Calls a claim unsourced → check the evidence you already have first: answer with its source, and cut only what you cannot source.
- Conflicts with your human partner's prior decisions → stop and discuss with them first.

### Implementation order

Clarify anything unclear FIRST. Then: blocking issues (breaks, security) → simple fixes (typos, imports) → complex fixes (refactoring, logic). Critical: fix immediately, never ignore; Minor / nice-to-have: note it for later unless your partner asks. Test each fix individually; verify no regressions. In a review loop (a gate re-reviews every change), a Minor finding about a limit the code already names (a `shortcut:` comment, a known-limits line) stays a note, even when the reviewer offers a short fix, unless your partner asks. Treat a reviewer's example as one member of a class: test its variants too, as projects:test-driven-development's guide to tests for a review finding says.

### Pushing back

Push back when the suggestion:
- breaks existing functionality;
- comes from a reviewer who lacks full context;
- violates YAGNI;
- is technically incorrect for this stack;
- ignores legacy/compatibility reasons;
- conflicts with your human partner's architectural decisions.

Never argue with valid technical feedback. Use technical reasoning, not defensiveness: ask specific questions, reference working tests/code, involve your human partner if it's architectural. Uncomfortable pushing back out loud? Name that tension, then tell your partner the issue you've seen.

Example: Reviewer: "Remove legacy code" → ✅ "Checking... build target is 10.15+, this API needs 13+. Need legacy for backward compat. Current impl has wrong bundle ID - fix it or drop pre-13 support?" ❌ "You're absolutely right! Let me remove that..."

**If your pushback was wrong:** "You were right - I checked [X] and it does [Y]. Implementing now." or "Verified; my initial understanding was wrong because [reason]. Fixing." No long apology, no defending the pushback, no over-explaining.

### GitHub thread replies

When replying to inline review comments on GitHub, reply in the comment thread (`gh api repos/{owner}/{repo}/pulls/{pr}/comments/{id}/replies -f body='…'`), not as a top-level PR comment.

## Check

Nothing was implemented while any item was still unclear; each item was handled by the response pattern for its source, with no performative agreement; each fix was tested individually, with no regressions.
