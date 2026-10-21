# Findings

The findings text ponytail-review and ponytail-audit share; each SKILL.md adds its own items, output lines and checks.

## Priority

Priority: correct, safe, holds under load, tested, fast, lean.

## Look for

The list runs 1 to 6 in this order. Each SKILL.md gives its own Risk (2) and
Missing test (4), adds its own cases to Bug (1) and lists its own Lean kinds (6).

1. **Bug:** wrong result, crash, missed edge case (empty, zero, last item,
   rounding, time zones), plus the cases the SKILL.md adds.
3. **Scale:** fine for one user, wrong for many: check-then-write races, work
   every process repeats, memory or lists that only grow, a query per item,
   O(n^2) on big input, per-process state that must be shared.
5. **Speed:** big slowdowns are problems; small wins (work repeated in a hot
   loop) are suggestions, since some software counts every millisecond.
6. **Lean:** code that should not exist or should be smaller.

## Output

Very simple English: short sentences, everyday words; explain a technical term
the first time. The reader may never have seen this code.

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
- Every `file:line` you cite exists; findings from subagents included.
- A `shortcut:` (or older `ponytail:`) comment that names its limit is a
  decision, not a finding, unless the expected load already crosses it.
- Propose the smallest fix that works; prefer fixes that delete code. Never add
  layers, frameworks or config the problem does not need.
- No style taste (naming, formatting, a `__main__` guard nobody imports), no
  "consider", no vague worries.
- Read your draft against Output before you send it: an empty group is left
  out, never printed as `None.`
