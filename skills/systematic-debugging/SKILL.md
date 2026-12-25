---
name: systematic-debugging
description: Use when encountering any bug, error, test failure, or unexpected behavior, including when asked for a quick fix, before proposing fixes
---

# Systematic Debugging

Find the root cause of a bug before attempting any fix.

## Rules

1. The Iron Law:

   ```
   NO FIXES WITHOUT ROOT CAUSE INVESTIGATION FIRST
   ```

   If you haven't completed Phase 1, you cannot propose fixes.
2. **Violating the letter of this process is violating the spirit of debugging.**
3. You MUST complete each phase before proceeding to the next.
4. Applies to any technical issue: test failures, production bugs, unexpected behavior, performance, build failures, integration issues.
   No exception for time pressure, an obvious quick fix, earlier fixes that failed, a simple-looking issue, or not fully understanding it (see Red flags).
5. **Core principle:** ALWAYS find root cause before attempting fixes. Symptom fixes are failure.

## Method

### Phase 1: Root Cause Investigation

**BEFORE attempting ANY fix:**

1. **Read error messages carefully.** Don't skip errors or warnings; they often contain the solution. Read stack traces completely; note line numbers, file paths, error codes.
2. **Reproduce consistently.** Exact steps? Every time? If not reproducible, gather more data, don't guess.
3. **Check recent changes.** Git diff, recent commits, new dependencies, config changes, environment differences. If claude-mem's memory search tool (`search`, on its `mcp-search` server) is available, search it for earlier fixes in the same files.
4. **Gather evidence in multi-component systems** (build server → build → signing, API → service → database). **BEFORE proposing fixes, add diagnostic instrumentation:**
   ```
   For EACH component boundary:
     - Log what data enters component
     - Log what data exits component
     - Verify environment/config propagation
     - Check state at each layer

   Run once to gather evidence showing WHERE it breaks
   THEN analyze evidence to identify failing component
   THEN investigate that specific component
   ```
   Worked example (build server → build → signing), read when instrumenting layers: `references/multi-component-example.md`
5. **Trace data flow** when the error is deep in the call stack: where does the bad value originate? What called this with it? Keep tracing up to the source; fix at the source, not the symptom. Full technique: `root-cause-tracing.md`. If `graphify-out/graph.json` exists, `graphify path "<entry point>" "<failing function>"` shows how they link (calls, imports or contains); walk the calls.

### Phase 2: Pattern Analysis

1. **Find working examples:** similar working code in the same codebase.
2. **Compare against references:** read the reference implementation COMPLETELY, every line. Don't skim. Understand the pattern before applying it.
3. **Identify differences:** list every difference between working and broken, however small. Don't assume "that can't matter".
4. **Understand dependencies:** other components, settings, config, environment, assumptions.

### Phase 3: Hypothesis and Testing

1. **Form a single hypothesis:** "I think X is the root cause because Y". Write it down. Be specific.
2. **Test minimally:** the SMALLEST change that tests it, one variable at a time.
3. **Verify before continuing:** worked → Phase 4. Didn't → form a NEW hypothesis. DON'T add more fixes on top.
4. **When you don't know:** say "I don't understand X". Don't pretend. Ask for help, research more.

### Phase 4: Implementation

**Fix the root cause, not the symptom:**

1. **Create a failing test case** - MUST have before fixing. Simplest reproduction: automated test, or a one-off script if there's no framework. Use the `projects:test-driven-development` skill for writing proper failing tests.
2. **Implement a single fix** for the root cause. ONE change at a time. No "while I'm here" improvements, no bundled refactoring.
   Then grep every other place that runs the operation that failed (each pull, write or parse of the same kind): fix it there too, or write down why it is safe. Give each way out of the fixed block (success, each failure, each early exit) a test that fails without the fix there.
3. **Verify the fix:** test passes, no other tests broken, issue actually resolved. Use the `projects:verification-before-completion` skill before claiming success.
4. **If the fix doesn't work:** STOP and count how many fixes you've tried.
   - Fewer than 3: return to Phase 1 and re-analyze with the new information.
   - **3 or more: STOP and question the architecture (step 5).** DON'T attempt Fix #4 without architectural discussion.
5. **If 3+ fixes failed: question architecture.**

   **Pattern indicating architectural problem:**
   - Each fix reveals new shared state/coupling/problem in a different place
   - Fixes require "massive refactoring" to implement
   - Each fix creates new symptoms elsewhere
   - Each fix to a matcher or parser of another language (shell, SQL, HTML) opens the next hole: the fix to propose in that discussion is an allow-list of exact safe forms that refuses everything else

   **STOP and question fundamentals:**
   - Is this pattern fundamentally sound?
   - Are we "sticking with it through sheer inertia"?
   - Should we refactor architecture vs. continue fixing symptoms?

   **Discuss with your human partner before attempting more fixes**

   This is NOT a failed hypothesis - this is a wrong architecture.

### When process reveals "no root cause"

If investigation shows the issue is truly environmental, timing-dependent, or external:

1. You've completed the process
2. Document what you investigated
3. Implement appropriate handling (retry, timeout, error message)
4. Add monitoring/logging for future investigation

**But:** 95% of "no root cause" cases are incomplete investigation.

## Check

Phase 1 was complete before any fix was proposed; the fix had a failing test case before it, was a single change for the root cause, and was verified (test passes, no other tests broken, issue actually resolved). After 3+ failed fixes, the architecture was discussed with your human partner before any further fix.

## Red flags

If you catch yourself thinking any of these, or your human partner says any of the last five: STOP. Return to Phase 1. **If 3+ fixes failed:** Question the architecture (see Phase 4, step 5).

| Thought | Reality |
|---------|---------|
| "Quick fix for now, investigate later" / "Just try this first" | The first fix sets the pattern. Do it right from the start. |
| "Just try changing X and see if it works" | STOP. Return to Phase 1. |
| "Add multiple changes, run tests" | You can't isolate what worked, and it causes new bugs. |
| "Skip the test, I'll manually verify" / "I'll write the test after the fix works" | Untested fixes don't stick. Test first proves it. |
| "It's probably X, let me fix that" / "I see the problem" | Seeing symptoms ≠ understanding root cause. |
| "I don't fully understand but this might work" | STOP. Return to Phase 1. |
| "Emergency, no time to investigate" / "Just one quick fix" seems obvious | Emergencies make guessing tempting. Use this process especially under time pressure. |
| "I've already tried multiple fixes" / "A previous fix didn't work" | Use this process especially now. Return to Phase 1. |
| "The issue seems simple" | Simple bugs have root causes too. |
| "I'm in a hurry" | Rushing guarantees rework. |
| "Manager wants it fixed NOW" | Systematic is faster than thrashing. |
| "Pattern says X but I'll adapt it differently" / "Reference too long" | Partial understanding guarantees bugs. Read it completely. |
| "Here are the main problems: [lists fixes without investigation]" | STOP. Return to Phase 1. |
| Proposing solutions before tracing data flow | STOP. Return to Phase 1. |
| **"One more fix attempt" (when already tried 2+)** | 3+ failures = architectural problem. Question the pattern, don't fix again. |
| **Each fix reveals new problem in different place** | STOP. Count your fixes: under 3, return to Phase 1; 3 or more, question the architecture (Phase 4, step 5). |
| Partner: "Is that not happening?" | You assumed without verifying |
| Partner: "Will it show us...?" | You should have added evidence gathering |
| Partner: "Stop guessing" | You're proposing fixes without understanding |
| Partner: "Ultra-think this" | Question fundamentals, not just symptoms |
| Partner: "We're stuck?" (frustrated) | Your approach isn't working |

## Files

Supporting techniques, part of systematic debugging:

- [root-cause-tracing.md](root-cause-tracing.md) - bad value deep in the call stack, or a test polluting state: trace backward to the original trigger (includes `scripts/find-polluter.sh`, which finds the polluting test)
- [defense-in-depth.md](defense-in-depth.md) - after fixing a bug caused by invalid data: add validation at multiple layers
- [condition-based-waiting.md](condition-based-waiting.md) - flaky or timing tests with sleeps: replace arbitrary timeouts with condition polling
- [references/multi-component-example.md](references/multi-component-example.md) - worked example (build server → build → signing), read when instrumenting layers in Phase 1
- [scripts/find-polluter.sh](scripts/find-polluter.sh) - finds the test that pollutes state; see root-cause-tracing.md
