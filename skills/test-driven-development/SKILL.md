---
name: test-driven-development
description: Use when writing or changing code (any feature, function or bugfix, including code the user will paste in) or adding tests to existing code, alongside ponytail, before writing implementation code
---

# Test-Driven Development (TDD)

Write a failing test before any production code you add or change.

## Rules

1. The Iron Law:

   ```
   NO PRODUCTION CODE WITHOUT A FAILING TEST FIRST
   ```

   Write code before the test? Delete it. Start over.

   **No exceptions:**
   - Don't keep it as "reference"
   - Don't "adapt" it while writing tests
   - Don't look at it
   - Delete means delete

   Implement fresh from tests. Period.
2. **Core principle:** If you didn't watch the test fail, you don't know if it tests the right thing.
3. **Violating the letter of the rules is violating the spirit of the rules.**
4. **Always:** new features, bug fixes, refactoring, behavior changes. **Exceptions (ask your human partner):** throwaway prototypes, generated code, configuration files. Thinking "skip TDD just this once"? Stop. That's rationalization.
5. Bug found? Never fix bugs without a test.

## Method

### Red-Green-Refactor

1. RED: write one failing test.
2. Verify RED: it fails correctly? Go to 3. Wrong failure? Back to 1.
3. GREEN: write minimal code.
4. Verify GREEN: all green? Go to 5. Not green? Back to 3.
5. REFACTOR, staying green (re-run step 4), then next: back to 1.

### RED - Write failing test

Write one minimal test showing what should happen.

**Requirements:**
- One behavior. "and" in the name? Split it.
- Clear name that describes the behavior
- Shows the wished-for API
- Real code (no mocks unless unavoidable)

Bad: `test('retry works')` asserting a mock's call count. Vague name, tests the mock, not the code.

### Verify RED - Watch it fail

**MANDATORY. Never skip.** Run it (e.g. `npm test path/to/test.test.ts`).

Confirm:
- Test fails (not errors)
- Failure message is expected
- Fails because feature missing (not typos)

**Test passes?** You're testing existing behavior. Fix test.

**Testing behavior that already works, on purpose** (closing a coverage gap, pinning code before a refactor)? RED is a mutation: break that behavior in the code under test (one line), run the test, see it fail for that reason, then restore the code. A test you never saw fail may be unable to fail. The break must change what the code does where the test can see it: never one that leans on the environment refusing it (root can write anywhere), and never one that writes outside the test's temp dir. Several tests need a break each: one break proves only the tests it trips. Cannot run tests here? Still write each test to disk before its code, name the line you would break for each, and say the tests were never seen failing; never call the code covered until that run.

**Test errors?** Fix error, re-run until it fails correctly.

### GREEN - Minimal code

Write simplest code to pass the test. No options, backoff or hooks the test doesn't demand (YAGNI).

Don't add features, refactor other code, or "improve" beyond the test.

### Verify GREEN - Watch it pass

**MANDATORY.** Run it.

Confirm:
- Test passes
- Other tests still pass
- Output pristine (no errors, warnings)

**Test fails?** Fix code, not test.

**Other tests fail?** Fix now.

**"Other tests" means the project's suite, not just your file.**
- Before calling the change done, run the repo's test command (bare `pytest`, `npm test`, `cargo test`) even if your task named one test file: scope bounds the deliverable, not the verification.
- Name every failure that run shows in your report, including ones you didn't cause. A red test you saw and didn't mention falsifies the report by omission.

### REFACTOR - Clean up

After green only:
- Remove duplication
- Improve names

Keep tests green. Don't add behavior.

### Repeat

Next failing test for next feature.

### Good tests

When writing or changing any test, read [writing-good-tests.md](writing-good-tests.md) for the rules that keep tests honest:
- Name the production change that would make the test fail — before writing it
- Assert on real behavior, never on mock behavior
- Keep test-only code in test utilities, out of production classes
- Understand a dependency's side effects before mocking it
- Threshold (timing) tests, tests for a pattern and tests for a review finding: their own sections there

### When stuck

| Problem | Solution |
|---------|----------|
| Don't know how to test | Write wished-for API or the assertion first. Ask your human partner. |
| Test too complicated | Design too complicated. Simplify interface. |
| Must mock everything | Code too coupled. Use dependency injection. |
| Test setup huge | Extract helpers. Still complex? Simplify design. |

## Check

Before marking work complete:

- [ ] Every new behavior has a test that failed first (trivial getters and forwarding are covered through their first consumer-visible result, per writing-good-tests.md)
- [ ] Watched each test fail before implementing
- [ ] Each test failed for expected reason (feature missing, not typo)
- [ ] Each test pinning code that already worked failed under its own break
- [ ] Wrote minimal code to pass each test
- [ ] All tests pass
- [ ] Output pristine (no errors, warnings)
- [ ] Tests use real code (mocks only if unavoidable)
- [ ] Edge cases and errors covered

Can't check all boxes? You skipped TDD. Start over.

## Red flags

**STOP.** Each row says what to do.

| Thought | Reality |
|---------|---------|
| "Too simple to test" | Simple code breaks. Test takes 30 seconds. |
| "I'll test after" / "Tests added later" | Tests written after pass immediately, proving nothing: never watched fail, they may test the wrong thing (or the implementation) or miss the case you forgot. |
| "Tests after achieve same goals" / "It's about spirit not ritual" | Tests-after ask "what does this do?", biased by your code. Tests-first ask "what should it do?" Coverage without proof the tests work. |
| "Already manually tested" | Manual testing is ad hoc: no record, not re-runnable, misses cases under pressure. "Worked when I tried it" ≠ comprehensive. |
| "Already spent X hours, deleting is wasteful" | Sunk cost. The choice is rewrite with TDD (trust) or bolt tests on (no trust). Keeping code you can't trust is the waste. |
| "Keep as reference" / "adapt existing code" | You'll adapt it. That's testing after. Delete means delete. |
| "Need to explore first" | Fine. Throw away exploration, start with TDD. |
| "Test hard = design unclear" | Listen to test. Hard to test = hard to use. |
| "TDD will slow me down" / "TDD is dogmatic, I'm being pragmatic" | TDD IS the pragmatic path: catches bugs before commit, prevents regressions, lets you refactor without fear. "Pragmatic" shortcuts mean debugging in production — slower, not faster. |
| "Manual test faster" | Manual doesn't prove edge cases. You'll re-test every change. |
| "Existing code has no tests" | You're improving it. Add tests for existing code. |
| Code before test | Delete code. Start over with TDD. |
| Test passes immediately | (New code) Delete code. Start over with TDD. On code that already worked, do the mutation (Verify RED). |
| Can't explain why test failed | Delete code. Start over with TDD. |
| Rationalizing "just this once" | Delete code. Start over with TDD. |
| "This is different because..." | Delete code. Start over with TDD. |
| Any other excuse to skip test-first on new code | Delete code. Start over with TDD. |

## Files

- [writing-good-tests.md](writing-good-tests.md): read when writing or changing any test.
