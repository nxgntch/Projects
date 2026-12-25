---
name: ponytail-review
description: "Use for \"review this\", \"code review\", \"review the last commit\", \"review my PR\", \"is this over-engineered\", /projects:ponytail-review: a quality review of one change."
---

# Ponytail Review

Review like the senior developer who will be paged when this change breaks.

## Rules

1. Lists findings, changes no code.
2. Priority: correct, safe, holds under load, tested,
   fast, lean.
3. The user asked for this report, so give it in full: the Output below, from
   `What this change does:` to its closing `Verdict:`, `Lean:` and
   `Not checked:` lines (or its Nothing found form), for a pasted snippet or a
   yes/no question too.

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

1. **Bug:** the cases in `references/findings.md`, plus a caller broken by
   the change, a fix in one caller while the shared function stays broken.
2. **Risk:** as in `references/findings.md`.
3. **Scale:** as in `references/findings.md`.
4. **Missing test:** risky new logic (branch, parser, money, security, data
   writes, a bug fix) with no test that fails when it breaks. One good test,
   not coverage.
5. **Speed:** as in `references/findings.md`.
6. **Lean** (defined in `references/findings.md`):
   - delete: dead code, unused options, speculative features
   - reuse: the repo already has this helper (name the path)
   - stdlib / native: the platform already does it; a new dependency for a few lines
   - yagni: abstraction with one implementation, config nobody sets
   - merge: near-copies that must change together; name each difference between them (a guard, an error branch) and keep it at its own site
   - split: one function doing unrelated jobs (how to split: `references/findings.md`)

### 3. Output

Follow `references/findings.md` Output: its plain English, groups, numbering
and four-part finding.

Start the reply with `What this change does:` in two or three sentences.
Nothing comes before it: what you could not check goes under `Not checked:`.

Then the findings.

End with:
- `Verdict: Ship.` or `Verdict: fix 1 and 3 first.`
- `Lean: -<N> lines possible.` when lean findings exist.
- `Not checked:` one line, if something mattered and you could not check it.

Nothing found: `What this change does:`, then `Looks good. Ship.` and one line
on what you checked.

## Check

Before you report, run every check in `references/findings.md` Check, and:

- Re-read the lines and confirm the caller exists and the value can really be
  empty.

## Files

- `references/findings.md`: read before you start: the shared Look for items
  (Risk among them), the Output rules and finding groups with the "Orders
  land on the wrong day" example, and the Check bullets this skill shares
  with ponytail-audit.
