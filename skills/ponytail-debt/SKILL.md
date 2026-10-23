---
name: ponytail-debt
description: "Use for \"ponytail debt\", \"what did ponytail defer\", or any ask for the deliberate shortcuts or deferrals left in code, /projects:ponytail-debt: lists `shortcut:` comments, changes nothing."
---

# Ponytail Debt

Collect every deliberate ponytail shortcut into one ledger so a deferral can't quietly become permanent.

## Rules

1. Reads and reports only, changes nothing. On request, write the ledger to a file
   (e.g. `PONYTAIL-DEBT.md`).

## Method

Each deliberate ponytail shortcut carries a `shortcut: <the limit>, <when to upgrade>`
comment (ponytail Rule 9; older code: `ponytail:`).

### Scan

In a git checkout, scan the tip the user means: `git fetch origin`, then
`git rev-list --count HEAD..origin/HEAD` (above 0: behind; no `origin/HEAD`:
`git remote set-head origin --auto`). Behind: scan `origin/HEAD` in
`git worktree add --detach <dir> origin/HEAD` (never switch the user's branch;
`git worktree remove <dir>` after), or ask. Name the scanned commit
(`git rev-parse --short HEAD` there) above the ledger.

Grep comment markers, skipping `.git` and everything `.gitignore` ignores:

`git grep --no-index --exclude-standard -nE '(#|//|/[*]|^[[:space:]]*[*]|-- )[[:space:]]*(shortcut|ponytail):'`  (add other comment prefixes if your stack uses them)

`-- ` also covers `<!-- `; its space keeps flags like `--shortcut:` out.

A marker word the user names (`/projects:ponytail-debt TODO`) replaces `(shortcut|ponytail):` with `<WORD>\b`.
The prefix keeps prose mentions out.
Each hit is one row. Skip hits that are not a deferral, like a note about a keyboard shortcut or an example in a test fixture or eval prompt.

### Output

One row per marker, grouped by file, limit and upgrade taken from the comment:

`<file>:<line>, <what was simplified>. limit: <the limit named>. upgrade when: <when to upgrade>.`

Owner per row on request: `git blame -L<line>,<line> -- <file>` (tracked files only). A marker that never
says when to upgrade gets a `no-trigger` tag: those silently rot.

## Check

End the reply with `<N> markers, <M> with no trigger.` as its last line. Nothing found: `No shortcut debt. Clean ledger.`
