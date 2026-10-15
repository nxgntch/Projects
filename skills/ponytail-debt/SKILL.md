---
name: ponytail-debt
description: >
  List every `shortcut:` comment (and older `ponytail:` ones) as a debt ledger. One-shot report,
  changes nothing. Use for "ponytail debt", "what did ponytail defer", "list the
  shortcuts", /projects:ponytail-debt.
---

Each deliberate ponytail shortcut carries a `shortcut: <ceiling>, <upgrade path>`
comment (older code: `ponytail:`). Collect them into one ledger so a deferral
can't quietly become permanent.

## Scan

Grep comment markers, skipping `.git` and everything `.gitignore` ignores:

`git grep --no-index --exclude-standard -nE '(#|//|/[*]) ?(shortcut|ponytail):'`  (add other comment prefixes if your stack uses them)

A marker word the user names (`/projects:ponytail-debt TODO`) replaces `shortcut|ponytail`.
The prefix keeps prose mentions out.
Each hit is one row. Skip hits that are not a deferral, like a note about a keyboard shortcut.

## Output

One row per marker, grouped by file, ceiling and trigger taken from the comment:

`<file>:<line>, <what was simplified>. ceiling: <the limit named>. upgrade: <the trigger to revisit>.`

Owner per row on request: `git blame -L<line>,<line>`. A marker with no upgrade
path or trigger gets a `no-trigger` tag: those silently rot.

End with `<N> markers, <M> with no trigger.` Nothing found: `No shortcut debt. Clean ledger.`

Reads and reports only, changes nothing. On request, write the ledger to a file
(e.g. `PONYTAIL-DEBT.md`).
