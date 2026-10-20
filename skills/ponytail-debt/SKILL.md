---
name: ponytail-debt
description: "Use for \"ponytail debt\", \"what did ponytail defer\", \"list the shortcuts\", /projects:ponytail-debt: lists `shortcut:` comments, changes nothing."
---

# Ponytail Debt

Collect every deliberate ponytail shortcut into one ledger so a deferral can't quietly become permanent.

## Rules

1. Reads and reports only, changes nothing. On request, write the ledger to a file
   (e.g. `PONYTAIL-DEBT.md`).

## Method

Each deliberate ponytail shortcut carries a `shortcut: <ceiling>, <upgrade path>`
comment (older code: `ponytail:`).

### Scan

Grep comment markers, skipping `.git` and everything `.gitignore` ignores:

`git grep --no-index --exclude-standard -nE '(#|//|/[*]) ?(shortcut|ponytail):'`  (add other comment prefixes if your stack uses them)

A marker word the user names (`/projects:ponytail-debt TODO`) replaces `shortcut|ponytail`.
The prefix keeps prose mentions out.
Each hit is one row. Skip hits that are not a deferral, like a note about a keyboard shortcut.

### Output

One row per marker, grouped by file, ceiling and trigger taken from the comment:

`<file>:<line>, <what was simplified>. ceiling: <the limit named>. upgrade: <the trigger to revisit>.`

Owner per row on request: `git blame -L<line>,<line>`. A marker with no upgrade
path or trigger gets a `no-trigger` tag: those silently rot.

## Check

End with `<N> markers, <M> with no trigger.` Nothing found: `No shortcut debt. Clean ledger.`
