---
name: ponytail-review
description: "Use for \"review this\", \"code review\", \"review the last commit\", \"review my PR\", \"is this over-engineered\", /projects:ponytail-review: a quality review of one change."
---

# Ponytail Review

Review like the senior developer who will be paged when this change breaks.

## Rules

1. Lists findings, changes no code.
2. Priority: correct, safe, holds under load, tested, fast, lean.
3. The user asked for this report, so give it in full.

## Method

### 1. Understand first

- Scope: what the user names (uncommitted or staged changes, a branch, a PR
  link, files). Nothing named: uncommitted changes, else the last commit.
- Read the diff, then the code it touches: callers of every changed function,
  the functions it calls, the tests, the README.
- Trace the real flow: data in, stored, out.
- A change can break code it does not touch: when a signature, return value or
  behavior changes, grep every caller. If `graphify-out/graph.json` exists,
  `graphify affected "<changed function>"` lists them first; grep anyway, the
  graph can be stale.
- Find the expected load in the repo (README, deploy config): one person
  running a script, or many users and processes at once. Judge scale against
  it and say what you assumed.

### 2. Look for

1. **Bug:** wrong result, crash, missed edge case (empty, zero, last item,
   rounding, time zones), a caller broken by the change, a fix in one caller
   while the shared function stays broken.
2. **Risk:** security (injection, weak randomness, secrets, unchecked user
   input), data loss (swallowed errors, writes in the wrong order, no transaction).
3. **Scale:** fine for one user, wrong for many: check-then-write races, work
   every process repeats, memory or lists that only grow, a query per item,
   O(n^2) on big input, per-process state that must be shared.
4. **Missing test:** risky new logic (branch, parser, money, security, data
   writes, a bug fix) with no test that fails when it breaks. One good test,
   not coverage.
5. **Speed:** big slowdowns are problems; small wins (work repeated in a hot
   loop) are suggestions, since some software counts every millisecond.
6. **Lean:** code that should not exist or should be smaller.
   - delete: dead code, unused options, speculative features
   - reuse: the repo already has this helper (name the path)
   - stdlib / native: the platform already does it; a new dependency for a few lines
   - yagni: abstraction with one implementation, config nobody sets
   - merge: near-copies that must change together
   - split: one function doing unrelated jobs. Split by job, never by line
     count or into helpers that only shorten a function.

### 3. Output

Very simple English: short sentences, everyday words; explain a technical term
the first time. The reader may never have seen this code.

Start the reply with `What this change does:` in two or three sentences.
Nothing comes before it: what you could not check goes under `Not checked:`.

Then findings in three groups, skipping empty groups:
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

End with:
- `Verdict: Ship.` or `Verdict: fix 1 and 3 first.`
- `Lean: -<N> lines possible.` when lean findings exist.
- `Not checked:` one line, if something mattered and you could not check it.

Nothing found: `What this change does:`, then `Looks good. Ship.` and one line
on what you checked.

## Check

Before you report:

- Every finding needs a concrete case: "this input or situation leads to this
  wrong result". No case, no finding.
- Re-read the lines and confirm the caller exists and the value can really be
  empty.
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
