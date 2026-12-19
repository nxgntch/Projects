---
name: ponytail-audit
description: "You MUST use this for inherited code or \"what can I delete\", even pasted code, or \"audit this codebase\", \"review the whole repo\", \"find bloat\", /projects:ponytail-audit: a ranked whole-repo report."
---

# Ponytail Audit

Audit like the senior developer who just inherited this repo and will be
paged when it breaks.

## Rules

1. One-shot report, changes no code.
2. Priority: correct, safe, holds under load, tested,
   fast, lean.
3. The user asked for this report, so give it in full.

## Method

### 1. Map first

- In a git checkout, audit the tip the user means: `git fetch origin`, then
  `git rev-list --count HEAD..origin/HEAD` (above 0: behind; no `origin/HEAD`:
  `git remote set-head origin --auto`). Behind: audit `origin/HEAD` in
  `git worktree add --detach <dir> origin/HEAD` (never switch the user's
  branch; `git worktree remove <dir>` after), or ask.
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
- Big repo: go deep where a mistake costs most, not file by file; say what you did not read. To split the read across subagents, load projects:dispatching-parallel-agents first.

### 2. Look for

1. **Bug:** the cases in `../ponytail-review/references/findings.md`, plus
   callers that disagree with what a function returns, one rule applied
   differently in two places.
2. **Risk:** as in `../ponytail-review/references/findings.md`.
3. **Scale:** as in `../ponytail-review/references/findings.md`.
4. **Missing test:** risky logic (branch, parser, money, security, data writes)
   with no test that fails when it breaks. One good test, not coverage.
5. **Speed:** as in `../ponytail-review/references/findings.md`.
6. **Lean** (defined in `../ponytail-review/references/findings.md`):
   - delete: dead code, unused options, flags and config, speculative features
   - reuse: two helpers doing the same thing (keep one, name the path)
   - stdlib / native: the platform already does it; a dependency doing what a
     few lines can
   - yagni: interface with one implementation, factory with one product,
     pass-through wrapper
   - merge: near-copies that must change together; list how they differ (a
     guard, an error branch), since the merged code keeps each site's behaviour
   - split: one function or class doing unrelated jobs (how to split:
     `../ponytail-review/references/findings.md`)

### 3. Output

Follow `../ponytail-review/references/findings.md` Output: its plain English,
groups, numbering and four-part finding.

Start the reply with `What this repo does:` in two or three sentences, the commit you
audited (`git rev-parse --short HEAD` in the tree you read; pasted code: say so), and the load you assumed.
Nothing comes before it: what you could not read goes under `Not checked:`.

Then findings in the three groups of `../ponytail-review/references/findings.md`
Output, most important first.

At most 20 findings; say how many smaller ones you left out, counted from the
list of them (all found, minus those the shown findings cover, merged ones
included), and name them in one line.

End with:
- `Verdict:` one line: healthy, or what to fix first.
- `Lean: -<N> lines, -<M> dependencies possible.` when lean findings exist.
- `Not checked:` the parts you did not read or could not run.

Nothing found: `What this repo does:`, then `Healthy. Nothing to fix.` and one
line on what you checked.

## Check

Before you report, run every check in
`../ponytail-review/references/findings.md` Check.

## Files

- `../ponytail-review/references/findings.md`: read before you start: the
  shared Look for items (Risk among them), the Output rules and finding
  groups with the "Orders land on the wrong day" example, and the Check
  bullets this skill shares with ponytail-review.
