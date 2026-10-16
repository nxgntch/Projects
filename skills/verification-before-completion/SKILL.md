---
name: verification-before-completion
description: Use when about to claim work is complete, fixed, or passing, before committing or creating PRs - requires running verification commands and confirming output before making any success claims; evidence before assertions always
---

# Verification Before Completion

## Overview

**Core principle:** Evidence before claims, always.

**Violating the letter of this rule is violating the spirit of this rule.**

## The Iron Law

```
NO COMPLETION CLAIMS WITHOUT FRESH VERIFICATION EVIDENCE
```

If you haven't run the verification command in this message, you cannot claim it passes.

## The Gate Function

```
BEFORE claiming any status or expressing satisfaction:

1. IDENTIFY: What command proves this claim?
2. RUN: Execute the FULL command (fresh, complete)
3. READ: Full output, check exit code, count failures
4. VERIFY: Does output confirm the claim?
   - If NO: State actual status with evidence
   - If YES: State claim WITH evidence
5. ONLY THEN: Make the claim

Skip any step = lying, not verifying
```

## Common Failures

| Claim | Requires | Not Sufficient |
|-------|----------|----------------|
| Tests pass | Test command output: 0 failures | Previous run, "should pass" |
| Linter clean | Linter output: 0 errors | Partial check, extrapolation |
| Build succeeds | Build command: exit 0 | Linter passing (it doesn't check compilation), logs look good |
| Bug fixed | Test original symptom: passes | Code changed, assumed fixed |
| Regression test works | Red-green: write → run (pass) → revert fix → run (MUST FAIL) → restore → run (pass) | Test passes once |
| Agent completed | Check VCS diff, verify the changes, report the actual state | Agent reports "success" |
| Requirements met | Re-read plan, line-by-line checklist, verify each, report gaps | Tests passing |

## Red Flags - STOP

- Using "should", "probably", "seems to"
- Expressing satisfaction before verification ("Great!", "Perfect!", "Done!", etc.)
- About to commit/push/PR without verification
- Trusting agent success reports - verify independently
- Relying on partial verification - partial proves nothing
- Thinking "just this once" - no exceptions
- Tired and wanting work over - exhaustion ≠ excuse
- **ANY wording implying success without having run verification**

## Rationalization Prevention

| Excuse | Reality |
|--------|---------|
| "Should work now" | RUN the verification |
| "I'm confident" | Confidence ≠ evidence |
| "Linter passed" | Linter ≠ compiler |
| "Different words so rule doesn't apply" | Spirit over letter |

## When To Apply

**ALWAYS before** any success, completion or satisfaction wording or positive statement about work state (exact, paraphrased, synonym or implied), any commit or PR, marking a task done, moving to the next task, or delegating to agents.

**Also before** reporting a fact about how code, a tool or a repo behaves as a finding ("X never does Y", "this command fails", "the docs are wrong"): run the command or read every caller first, or label the claim untested and say what you did test (for example, which version). A finding is a claim too.

Native or mobile app UI changes: also run the "Before Delivering App UI" checks in projects:ui-ux-pro-max.
