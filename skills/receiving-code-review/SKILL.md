---
name: receiving-code-review
description: Use when receiving code review feedback, before implementing suggestions, especially if feedback seems unclear or technically questionable - requires technical rigor and verification, not performative agreement or blind implementation
---

# Code Review Reception

**Core principle:** Verify before implementing. Ask before assuming. Technical correctness over social comfort.

## The Response Pattern

1. READ: the complete feedback without reacting
2. UNDERSTAND: restate the requirement in your own words (or ask)
3. VERIFY: check it against codebase reality
4. EVALUATE: technically sound for THIS codebase?
5. RESPOND: technical acknowledgment or reasoned pushback
6. IMPLEMENT: one item at a time, test each

## No Performative Agreement

**NEVER:** "You're absolutely right!" (an explicit instruction-file violation), "Great point!", "Excellent feedback!", "Thanks for [anything]" or any gratitude, or "Let me implement that now" before verifying. If you catch yourself about to write "Thanks": delete it and state the fix.

**INSTEAD:** restate the technical requirement, ask clarifying questions, push back with technical reasoning if it's wrong, or just start working. When feedback is correct: "Fixed. [what changed]", "Good catch - [issue]. Fixed in [location].", or just fix it and show it in the code.

## Unclear Feedback

If ANY item is unclear, STOP: implement nothing yet and ask about the unclear items first. Items may be related; partial understanding means a wrong implementation.

✅ "Fix 1-6", you understand 1,2,3,6 → "I understand 1,2,3,6. Need clarification on 4 and 5 before proceeding." ❌ Implement 1,2,3,6 now and ask about 4,5 later.

## By Source

**Your human partner:** trusted; implement after understanding, still ask if scope is unclear, skip to action or technical acknowledgment.

**External reviewers** ("be skeptical, but check carefully"). Before implementing, check: technically correct for THIS codebase? Breaks existing functionality? Is there a reason for the current implementation? Works on all platforms/versions? Does the reviewer have full context?
- Seems wrong → push back with technical reasoning.
- Can't easily verify → "I can't verify this without [X]. Should I [investigate/ask/proceed]?"
- Conflicts with your human partner's prior decisions → stop and discuss with them first.

**YAGNI:** if a reviewer asks to "implement properly", grep for actual usage. Unused → "This endpoint isn't called. Remove it (YAGNI)?"; used → implement properly. Your human partner's rule: "You and reviewer both report to me. If we don't need this feature, don't add it."

## Implementation Order

Clarify anything unclear FIRST. Then: blocking issues (breaks, security) → simple fixes (typos, imports) → complex fixes (refactoring, logic). Test each fix individually; verify no regressions.

## Pushing Back

Push back when the suggestion breaks existing functionality, the reviewer lacks full context, it violates YAGNI, it's technically incorrect for this stack, legacy/compatibility reasons exist, or it conflicts with your human partner's architectural decisions. Use technical reasoning, not defensiveness: ask specific questions, reference working tests/code, involve your human partner if it's architectural. Uncomfortable pushing back out loud? Name that tension, then tell your partner the issue you've seen.

Example: Reviewer: "Remove legacy code" → ✅ "Checking... build target is 10.15+, this API needs 13+. Need legacy for backward compat. Current impl has wrong bundle ID - fix it or drop pre-13 support?" ❌ "You're absolutely right! Let me remove that..."

**If your pushback was wrong:** "You were right - I checked [X] and it does [Y]. Implementing now." or "Verified; my initial understanding was wrong because [reason]. Fixing." No long apology, no defending the pushback, no over-explaining.

## GitHub Thread Replies

When replying to inline review comments on GitHub, reply in the comment thread (`gh api repos/{owner}/{repo}/pulls/{pr}/comments/{id}/replies`), not as a top-level PR comment.
