---
name: verification-before-completion
description: Use when about to claim work is complete, fixed, merged or passing, or code or data dead or unreachable, or to say whether a check will pass, or to remove a guard so a check runs, or when asked to tell anyone it is done, merged or in main, tests pass or a branch is green, before a commit, push or PR
---

# Verification Before Completion

Evidence before claims, always.

## Rules

1. The Iron Law:

   ```
   NO COMPLETION CLAIMS WITHOUT FRESH VERIFICATION EVIDENCE
   ```

   If you haven't run the verification command in this message, you cannot claim it passes.
2. Violating the letter of this rule is violating the spirit of this rule.
3. Run the Gate Function **ALWAYS before** any success, completion or satisfaction wording or positive statement about work state (exact, paraphrased, synonym or implied), any commit or PR, marking a task done, moving to the next task, or delegating to agents.
4. Run it **also before** reporting a fact about how code, a tool or a repo behaves as a finding ("X never does Y", "this command fails", "the docs are wrong"): run the command or read every caller first, or label the claim untested and say what you did test (for example, which version). A finding is a claim too.
5. Native or mobile app UI changes: also run the "Before Delivering App UI" checks in projects:ui-ux-pro-max.

## Method

The Gate Function:

```
BEFORE claiming any status or expressing satisfaction:

1. IDENTIFY: What command proves this claim?
2. RUN: Execute the FULL command (fresh, complete)
   - As the gate runs it: meet its preconditions (stage, commit, build); never strip a guard or step to run it early
3. READ: Full output, check exit code, count failures
4. VERIFY: Does output confirm the claim?
   - If NO: State actual status with evidence
   - If YES: State claim WITH evidence
5. ONLY THEN: Make the claim

Skip any step = lying, not verifying
```

## Check

Each claim needs the evidence in its row:

| Claim | Requires | Not Sufficient |
|-------|----------|----------------|
| Tests pass | Test command output: 0 failures | Previous run, "should pass", only the tests the change seems to touch |
| Linter clean | Linter output: 0 errors | Partial check, extrapolation |
| Build succeeds | Build command: exit 0 | Linter passing (it doesn't check compilation), logs look good |
| Bug fixed | Test original symptom: passes | Code changed, assumed fixed |
| A test catches the bug | Seen failing for that reason: RED before the fix, or the mutation in projects:test-driven-development for code that already worked or a fix already in place | Test passes once; more tests than before |
| A gate passes (pre-push, a build server check, a hook) | The gate itself, unmodified, its preconditions met | A copy with a guard or step removed; a re-run after a BLOCK whose findings you did not read and answer (a model review can pass the same commit next time) |
| A hook or script works | One run with its real commands (stub only paid or external calls), from each place the workflow runs it (a plain clone, a linked worktree), the outer repo unchanged after | Stubs for the command under test; only the easy environment |
| Usage or headroom against a limit (a budget, a quota, a size cap) | The number the enforcing check computes, printed by it or read from its code | A count you made another way |
| A pattern covers another tool's forms (flags, subcommands, syntax) | That tool's help, manual or source at the version in use, read this session; test cases taken from it | Tests written from the same memory as the pattern |
| A pull request merged what you pushed | After `git fetch`, `git merge-base --is-ancestor <pushed head> origin/<base>` exits 0; for a squash or rebase merge, `git diff --quiet <pushed head> origin/<base> -- <the pull request's files>`; if that fails because the base later changed those files, `git patch-id --stable` gives the same id for `git diff $(git merge-base <pushed head> origin/<base>) <pushed head>` and `git show <squash commit>` | The merge tool's success response, even with the head SHA passed to it |
| Code or data is dead, unused or unreachable | Every exception the finding itself names, re-run, and each input class the selecting code branches on tried (an exact-match path, a long query) | Phrasings or inputs you chose yourself |
| Agent completed | Check VCS diff, verify the changes, report the actual state | Agent reports "success" |
| Requirements met | Re-read plan, line-by-line checklist, verify each, report gaps | Tests passing |

## Red flags

Any of these means STOP: run the verification first.

| Thought | Reality |
|---------|---------|
| Using "should", "probably", "seems to" | STOP: run the verification |
| Expressing satisfaction before verification ("Great!", "Perfect!", "Done!", etc.) | STOP: run the verification |
| About to commit/push/PR without verification | STOP: run the verification |
| Trusting agent success reports | Verify independently |
| Relying on partial verification | Partial proves nothing |
| Thinking "just this once" | No exceptions |
| Tired and wanting work over | Exhaustion ≠ excuse |
| **ANY wording implying success without having run verification** | STOP: run the verification |
| "Should work now" | RUN the verification |
| "I'm confident" | Confidence ≠ evidence |
| "Linter passed" | Linter ≠ compiler |
| "Different words so rule doesn't apply" | Spirit over letter |
