# Observation file format

Frontmatter (what every scan reads), then Issue → Suggested improvement → Principle. Always write `status: open` and a non-empty `siblings_checked:` at creation; a file with no `status` counts as open.

```markdown
---
id: 0
title: "Short descriptive title"
status: open            # open | actioned | declined | superseded | parked
type: open-source       # open-source | internal
skill: [skill-a, skill-b]        # existing skills this improves —
                                 # always a list, first entry primary, may be
                                 # empty: []; quote an entry holding a colon
proposes_skill: []               # new skills this argues for, by working
                                 # name; an observation can fill either
                                 # list or both
target_file: []                  # when the right home is not a skill at all:
                                 # the path the fix will be written to
siblings_checked: "family-name: a, b — a added; b excluded (b/SKILL.md §2)"
                                 # MANDATORY, never blank: the family name,
                                 # each member's verdict — every exclusion
                                 # names the section read in it, or the
                                 # literal assumed; none only where the
                                 # target belongs to no family
area: "which part of the skill or workflow"
date: YYYY-MM-DD
session_context: "what task was being worked on"
parked_until:           # MANDATORY when status is parked, empty otherwise:
                        #   one line naming the condition that unparks it
resolved:               # date resolved; leave empty while OPEN
resolution:             # what was done — set only when actioned/declined/superseded
reference:              # optional — path to saved session-local evidence
commands_verified:      # MANDATORY when the body quotes a command — each
                        #   `run` with its result, or `NOT RUN` with why; else none
---

**Issue:** [What happened — specific enough to understand weeks later
without the original conversation.]

**Suggested improvement:** [Concrete change. For existing skills, name the
section or rule; for new skills, scope and key components.]

**Principle:** [The generalisable takeaway — the most important field.]
```

- Every prose value is double-quoted (`title`, `siblings_checked`, `area`, `session_context`, `resolution`, `parked_until`, `reference`), and so is a list entry holding a colon (`"plugin:name"`); bare names, dates and status words stay bare.
- `parked` means decided, not pending: sound but blocked on an outside precondition, out of the queue, never archived; `parked_until:` names a result that can actually occur.
- `reference:` is a durable path a fresh session can open: save session-local evidence into the workspace first.
- `open-source` is client-agnostic method; `internal` holds user, client or project specifics. Default to open-source with specifics stripped; when unsure that stripping is enough, internal. An open-source Principle is fully generalised, with no client names, domains or traceable details.
- To change an entry, re-read that one file and edit only the fields you mean to change (`status`, `parked_until`, `resolved`, `resolution`; the exceptions are the Restatement check below and, in a review, `references/review.md`, Constraints). Resolving always sets `resolved:`: archival takes only entries resolved before today. Cite entries by id, never by line number.
- A scan's `NOTE: duplicate id NNNN` means two clones issued that id (it shows once their branches merge). Keep the entry the default branch already held. Pipe the other through `new-observation.sh <its slug> -` with `id:` blank, remove its old file (`git rm` in a clone), and add one line to the new entry's body: `Renumbered from NNNN, which <the kept file> holds.`

## Where the files live

```
$PWF_OBSERVE_ROOT/
  skill-observations/
    observation-log/      one NNNN-slug.md per observation
      archive/            resolved entries; .id-floor holds the highest id issued
        .id-claims/       one claim file per issued id
    cross-cutting-principles.md
    skill-families.md     sibling groups for the sibling check, if you keep one
    last-review-date.txt  a date, or never
    review-started.txt    one line, overwritten: started YYYY-MM-DD, then completed YYYY-MM-DD
    review-step1-list.txt the open set a review saved in step 1
    reviews/<date>/REVIEW.md  a review's full record
    checkpoints.log
  skill-updates/          staged copies of skills this plugin does not own
    PENDING.md            one entry per staged copy
```

## Before writing

- *Restatement check.* List the open entries for the same target (the scan holds their titles) and read them. The same finding with a new example extends that entry (append the instance, add the session to `session_context`, widen `title:`), not a new file. Reuse a fitting `proposes_skill` name before minting one.
- *Validate the target.* `skill:` names a skill that exists now and performs the operation the Issue describes, by its bare name (`plugin:name` only when two share it). A home that is not a skill (an instructions file, a memory note) goes in `target_file:`; a skill not yet built in `proposes_skill:`.
- *Sibling check.*
  1. Find the siblings in `skill-observations/skill-families.md`, or without one among installed skills sharing a prefix, suffix or subject.
  2. Add each sibling to `skill:` or say in the body why it does not apply. Test: would the sentence survive removing the tool's or subject's name? Then it belongs to every sibling.
  3. Always record the verdict in `siblings_checked:`, "checked, instance-specific, no propagation" included; every exclusion names the section read in that sibling, or says `assumed`.
