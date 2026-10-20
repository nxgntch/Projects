---
name: ponytail-audit
description: "Use for \"audit this codebase\", \"review the whole repo\", \"find bloat\", \"what can I delete\", /projects:ponytail-audit: a ranked whole-repo report."
---

# Ponytail Audit

Audit like the senior developer who just inherited this repo and will be
paged when it breaks.

## Rules

1. One-shot report, changes no code.
2. Priority: correct, safe, holds under load, tested, fast, lean.
3. The user asked for this report, so give it in full.

## Method

### 1. Map first

- Scope: the folder or package the user names; nothing named, the whole repo.
- If `graphify-out/graph.json` exists, start from `graphify-out/GRAPH_REPORT.md`:
  god nodes in code are flows to read fully; low-cohesion communities and
  isolated nodes are Lean leads to confirm by grep, never findings alone.
- Read the README, deploy and build config, dependency list, entry points
  (main, routes, handlers, jobs, CLI commands) and tests.
- Find the expected load (one person running a script, or many users and
  processes at once), judge scale against it, and say what you assumed.
- Trace the main flows end to end (data in, stored, out). Read fully: user
  input, money, auth, data writes, background jobs, state shared between processes.
- Big repo: go deep where a mistake costs most, not file by file; say what you did not read.

### 2. Look for

1. **Bug:** wrong result, crash, missed edge case (empty, zero, last item,
   rounding, time zones), callers that disagree with what a function returns,
   one rule applied differently in two places.
2. **Risk:** security (injection, weak randomness, secrets in code, unchecked
   user input), data loss (swallowed errors, writes in the wrong order, no transaction).
3. **Scale:** fine for one user, wrong for many: check-then-write races, work
   every process repeats, memory or lists that only grow, a query per item,
   O(n^2) on big input, per-process state that must be shared.
4. **Missing test:** risky logic (branch, parser, money, security, data writes)
   with no test that fails when it breaks. One good test, not coverage.
5. **Speed:** big slowdowns are problems; small wins (work repeated in a hot
   loop) are suggestions, since some software counts every millisecond.
6. **Lean:** code that should not exist or should be smaller.
   - delete: dead code, unused options, flags and config, speculative features
   - reuse: two helpers doing the same thing (keep one, name the path)
   - stdlib / native: the platform already does it; a dependency doing what a
     few lines can
   - yagni: interface with one implementation, factory with one product,
     pass-through wrapper
   - merge: near-copies that must change together
   - split: one function or class doing unrelated jobs. Split by job, never by
     line count or into helpers that only shorten a function.

### 3. Output

Very simple English: short sentences, everyday words; explain a technical term
the first time. The reader may never have seen this code.

Start the reply with `What this repo does:` in two or three sentences, and the load you assumed.
Nothing comes before it: what you could not read goes under `Not checked:`.

Then findings in three groups, most important first, skipping empty groups:
- **Must fix:** bug, security, data loss, breaks at the expected load.
- **Should fix:** risky code without a test, real slowness, duplication, a
  function that mixes jobs, code that should not exist.
- **Nice to have:** small speed-ups, shorter forms.

Number findings across groups so the user can say "fix 2 and 5". At most 20;
say how many smaller ones you left out, counted from the list of them (all found,
minus those the shown findings cover, merged ones included), and name them in
one line. Each finding has all four parts, one or two short sentences each:

2. **Orders land on the wrong day** (`billing/close_day.py:L40-52`)
   - **What this is:** At midnight this job bills all orders of that day.
   - **Problem:** "Today" comes from the server clock in UTC, so an order at
     00:30 in Berlin is billed on the day before.
   - **Fix:** Compute the day in the shop's time zone:
     `datetime.now(ZoneInfo("Europe/Berlin")).date()`. One line.
   - **If we skip it:** Late orders show the wrong date; accounting fixes them by hand.

End with:
- `Verdict:` one line: healthy, or what to fix first.
- `Lean: -<N> lines, -<M> dependencies possible.` when lean findings exist.
- `Not checked:` the parts you did not read or could not run.

Nothing found: `What this repo does:`, then `Healthy. Nothing to fix.` and one
line on what you checked.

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
