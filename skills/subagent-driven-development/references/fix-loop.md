# The fix loop

Loaded from SKILL.md step 4 when a task review leaves findings that enter the loop.

A fix round is one fix dispatch plus one
scoped re-review — never skip the re-review, however small the fix. Five
rounds maximum per task:

**Rounds 1-3 — resume the original implementer** with the open findings
verbatim. If your harness cannot message a live subagent, dispatch a fresh
implementer with the brief path, the report-file path, and the findings —
the report file is the persistent memory either way.

**Rounds 4-5 — dispatch a fresh implementer on a more capable model** (per dispatch.md Model selection), with the brief path, the report-file path, the open
findings, and this framing: "A prior implementer attempted this task
[N] times; you own it now. Read the report file for what was tried."

**Every round:** name the covering test files in the fix message. The
implementer fixes, re-runs those tests, appends its fix report to the same
report file, and returns the short contract. Before the re-review, confirm
the fix report contains the covering tests, the command run, and the output.

**The re-review is scoped.**
1. Run `bash scripts/review-package PLAN_FILE FIX_BASE HEAD`, where FIX_BASE
   is the head the previous review saw.
2. Dispatch [re-review-prompt.md](../re-review-prompt.md) with the findings
   list, the brief, the report file, and the printed diff path.
3. New Critical/Important breakage in the fix diff joins the open findings.
   Out-of-scope observations go to the ledger as deferred minors — they
   never extend the loop.

**After each round,** append to the ledger:
`Task <N>: fix round <R>/5 (<X> addressed, <Y> open — <finding one-liners>; commits <a7>..<b7>)`

Never fix findings yourself in the controller session — controller fixes
pollute your context and skip review.

**The breaker.** When round 5's re-review still leaves findings open, stop
dispatching — more rounds won't converge. Adjudicate each open finding
yourself; you hold the plan and the cross-task context the reviewer lacks:

- **The reviewer is wrong, or the point is contestable:** park it —
  `Task <N>: parked — <finding> — Ruling: <why the code stands> — <cost if wrong>`
  (run-ledger.md's ruling format). The final
  review sees both sides.
- **Real, but nothing downstream builds on it:** park it the same way, with
  a ruling that says it's real and deferred.
- **Real and load-bearing** — a later task builds on it, or it reveals a
  plan defect: rule on the smallest change that unblocks the dependent work,
  ledger it as `Task <N>: Ruling: <finding> — <what you decided and why> —
  <cost if wrong>`,
  and carry it into the next task's dispatch. Never park a structural
  failure silently. Stop only when the defect leaves every path forward a guess.

Adjudicate only at the cap. Adjudicating earlier to end a loop is
pre-judging with a different name. Every adjudication is a ledger entry —
a silent discard is forbidden.
