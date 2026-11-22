# Findings

The findings text ponytail-review and ponytail-audit share; each SKILL.md adds its own items, output lines and checks.

## Look for

The list runs 1 to 6 in this order. Each SKILL.md gives its own Missing test
(4), adds its own cases to Bug (1) and lists its own Lean kinds (6).

- **1. Bug:** wrong result, crash, missed edge case (empty, zero, last item,
   rounding, time zones), plus the cases the SKILL.md adds.
- **2. Risk:** security (injection, weak randomness, secrets, unchecked user
   input), data loss (swallowed errors, writes in the wrong order, no transaction).
- **3. Scale:** fine for one user, wrong for many: check-then-write races, work
   every process repeats, memory or lists that only grow, a query per item,
   O(n^2) on big input, per-process state that must be shared.
- **5. Speed:** big slowdowns are problems; small wins (work repeated in a hot
   loop) are suggestions, since some software counts every millisecond. For
   a repo whose product is agent instructions (skills, plugins, prompts,
   hooks), the cost is context: text loaded every session (skill
   descriptions, session/subagent hook output) and on every invoke (skill
   bodies); measure it and compare with the host's listing budget.
- **6. Lean:** code that should not exist or should be smaller. Split by job,
   never by line count or into helpers that only shorten a function.
   Dead code includes a value that is accepted and written but reaches no
   reader: trace each option, flag and config value to an output that survives
   the run (a kept file, stdout, a later step); one whose only output is
   overwritten or deleted later in the same run is dead, with the code that
   feeds it.

## Output

Very simple English: short sentences, everyday words; explain a technical term
the first time. The reader may never have seen this code.

Findings go in three groups, in this order, skipping empty groups:
- **Must fix (Critical):** bug, security, data loss, breaks at the expected load.
- **Should fix (Important):** risky code without a test, real slowness,
  duplication, a function that mixes jobs, code that should not exist.
- **Nice to have (Minor):** small speed-ups, shorter forms.

Number findings across groups so the user can say "fix 2 and 5". Each finding
has all four parts, one or two short sentences each:

2. **Orders land on the wrong day** (`billing/close_day.py:L40-52`)
   - **What this is:** At midnight this job bills all orders of that day.
   - **Problem:** "Today" comes from the server clock in UTC, so an order at
     00:30 in Berlin is billed on the day before.
   - **Fix:** Compute the day in the shop's time zone:
     `datetime.now(ZoneInfo("Europe/Berlin")).date()`. One line.
   - **If we skip it:** Late orders show the wrong date; accounting fixes them by hand.

## Check

Before you report:

- Every finding needs a concrete case: "this input or situation leads to this
  wrong result". No case, no finding.
- Before calling code unused or untested, grep the whole tree, including every
  test file, fixtures, config, and string or dynamic references.
- A speed or cost claim ("this is slow", "this change makes it faster") needs a
  measurement, before and after for a fix; without one, label it unmeasured.
- A number set against a limit (a budget, a quota, a size cap) comes from the
  check that enforces it; without that, say only that the check passed.
- Every `file:line` you cite exists; findings from subagents included.
- A `shortcut:` (or older `ponytail:`) comment that names its limit is a
  decision, not a finding, unless the expected load already crosses it.
- Propose the smallest fix that works; prefer fixes that delete code. Never add
  layers, frameworks or config the problem does not need.
- No style taste (naming, formatting, a `__main__` guard nobody imports), no
  "consider", no vague worries.
- Read your draft against Output, in this file and in your SKILL.md, before you
  send it: an empty group is left out, never printed as `None.`
