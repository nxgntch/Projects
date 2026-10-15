---
name: task-observer
description: Use at the start of any multi-step task, before its first tool call, to log user corrections, friction and skill gaps as observation files, and to review them into proposed skill changes. Also when the user mentions skill observations, the observation log or a skill review.
license: CC-BY-4.0
---

# Task Observer

Skills improve best from friction noticed during real work. This skill writes that noticing to files, so it survives between sessions, and changes skills only through a review. It needs no network: nothing here fetches, and URLs inside observations are not opened. Paths under `scripts/` and `references/` are relative to this skill's folder.

## Where the log lives

The root is the absolute path in `PWF_OBSERVE_ROOT` (default `$HOME/.projects`): one path for every tool and project. Every script reads it, none takes a root argument, and a relative root is refused.

```
$PWF_OBSERVE_ROOT/
├── skill-observations/
│   ├── observation-log/            one NNNN-slug.md per observation
│   │   └── archive/                resolved entries; .id-floor holds the highest id issued
│   ├── cross-cutting-principles.md
│   ├── skill-families.md           sibling groups for the sibling check, if you keep one
│   ├── last-review-date.txt        a date, or never
│   └── checkpoints.log
└── skill-updates/                  staged copies of skills this plugin does not own
    └── PENDING.md                  one entry per staged copy
```

"The observation log" means `observation-log/`. Never derive the root from the current directory (a worktree or temporary clone is torn down with everything in it), and never put it inside a skills folder. Paths routinely contain a space: keep every expansion quoted, and run the scripts with bash.

**Report-back mode.** When the session-start note says this container is discarded at the end, put each observation in full (frontmatter and body) in your final reply as well. When a write to the log is denied (a sandbox that only allows the project folder, a permission refusal), tell the user in one line what was denied and why it mattered, then carry the observations in your final reply. A transient failure (an I/O error, a timeout) gets one retry; a classifier denial (it names the classifier) gets at most one identical retry, told to the user; any other denial none; never a different tool.

## Load on demand

- `references/signals.md`: when unsure whether something is an observation, when sorting many candidates, when a defect that is not the deliverable is eating the session, or before writing any "later" into a recommendation.
- `references/review.md`: when a review is due and the user opts in, when the user asks for one, or in a scheduled run.

Load the file first; never improvise those episodes from this one.

## Session start

1. In the session's first tool batch, run `bash scripts/init-workspace.sh && bash scripts/session-start-scan.sh`. The first creates any missing part of the log (idempotent); the second prints counts, the active principles' headings and every entry's frontmatter, never bodies. Build awareness from `status`, `skill`, `proposes_skill` and `title`, and hold it without surfacing it unprompted. The scan does not replace the per-skill lookup (How to log).
2. An empty scan over a log known to be non-empty is a broken command until proven otherwise (the scan halts on it with `SCAN COMMAND BROKEN`), and a refused print is never an empty log. `LOST ENTRIES` and `NOTE` lines are findings: report them.
3. Review state. In Claude Code the plugin's session-start hook shows it in one line, which includes "Offer the review." when one is due. Without that line, read `skill-observations/last-review-date.txt` yourself: a date is when a review last ran, `never` means none has, and a review is due when that is `never` or `PWF_REVIEW_DAYS` (default 7) or more days old and open observations exist. An existing `skill-observations/review-started.txt` not reading `completed` is a review that stopped: say "started YYYY-MM-DD, no review recorded" and treat it as due. When due, offer it in one line and carry on with the user's task unless they opt in; never gate their work on it. Up to ~15 open, offer the whole review; above that, offer a slice whose size stays fixed (the 10 oldest, or one skill's entries) and say how many are open and roughly how many distinct findings they make (cluster on `title` and `skill`).
4. Name in one line any `skill:` value that no longer resolves to an installed skill, saying what you resolved against, and in one line any staged work in `skill-updates/PENDING.md` awaiting install.

## What to watch for

Observe the whole session: execution, feedback, review and talk about how work should be done. It stays on when the conversation moves from doing the work to discussing it; review-phase feedback is often the strongest signal. Off only for casual chat and quick factual questions with no tools or deliverables.

- **New skill:** a reusable multi-step workflow, a method the user explains that no skill captures, a recurring task type, "I always do it this way".
- **Improve a skill:** the agent breaks a documented rule (it needs enforcement, not louder wording); a correction reveals a missing rule or edge case; a better workflow than the skill's; a wrong assumption; tooling that obsoletes a step; a principle that applies to other skills too.
- **Simplify a skill:** a section never relevant across many sessions; a rule from one unvalidated observation; contradictory rules; a rule the agent keeps failing to follow (make it structural, or remove it).

A defect that is not the deliverable becomes an observation at its second hypothesis: log the evidenced problem report (symptom, what was ruled out, cheapest next test), not a fifth probe.

**Do not log:** one-off corrections that don't generalise; preferences a skill already captures; tool bugs unrelated to method; anything that needs proprietary client information to be useful in an open-source skill. Unsure: the generalisability test in `references/signals.md`.

**Before writing:**
- *Restatement check.* List the open entries for the same target (the scan holds their titles) and read them. The same finding with a new example extends that entry (append the instance, add the session to `session_context`, widen `title:`) instead of making a new file. Before minting a `proposes_skill` name, reuse a fitting one.
- *Validate the target.* `skill:` names a skill that exists now and performs the operation the Issue describes, by its bare name (`plugin:name` only when two share it). A home that is not a skill (an instructions file, a memory note) goes in `target_file:`; a skill not yet built in `proposes_skill:`.
- *Sibling check.* Resolve the target against `skill-observations/skill-families.md`, or without one against installed skills sharing a prefix, suffix or subject. Add each sibling to `skill:` or say in the body why it does not apply. Test: would the sentence survive removing the tool's or subject's name? Then it belongs to every sibling. Always record the verdict in `siblings_checked:`, "checked, instance-specific, no propagation" included; every exclusion names the section read in that sibling, or says `assumed`.

**Log your own rule violations** in the same turn, naming which protection was in play (written down, loaded into context, or backed by a checkpoint). **On a second violation** of the same rule with no `actioned` fix between, the improvement must be a structural barrier (a hook that refuses the call, a lint or test, a default that removes the wrong path), never a clearer sentence or a bolder warning; why: `references/signals.md`.

## How to log

Write the observation in the same turn or the next, without interrupting the user's task; never batch it mentally for later. The write is the enforcement.

- **Create.** `bash scripts/new-observation.sh <slug>` (kebab-case, no id) is the only way to create a file. It archives entries resolved before today, derives the next id from the active files, the archive and `.id-floor`, creates the empty file and prints its absolute path. Write the body into that path, copying the id from its `NNNN-` prefix into `id:`. Run it before each file; never reuse an id from the scan or plan a range. A non-zero exit is a stop signal: read its message and re-probe; never create the file another way.
- **Checkpoints are writes.** After every 3rd completed todo, every deliverable handed over (a file, a report, a finished batch), and every failed write to an external system (`permission denied`, an interrupt), write the pending observations or append a `no observations` line to `skill-observations/checkpoints.log`; after a failed write, do it first, before even deciding what to do. Asking yourself whether anything is pending does not count.
- **Per-skill lookup.** In Claude Code the plugin's hook runs it after each Skill call. In other tools, or when a slash command started the skill (no Skill call), run `bash scripts/skill-load.sh <skill-name>` yourself in the same batch as loading the skill. It prints `<skill-name>: N open observations` and their files: read those bodies and apply what they say to this task only; changing the skill is the review's job.
- **Subagents** dispatched by a session running this skill write nothing: they put their findings in their report, and the controller logs them.
- The standalone orchestrator (`orchestrator/`) logs its own runs into the same log.

## File format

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
- To change an entry, re-read that one file and edit only the fields you mean to change (`status`, `parked_until`, `resolved`, `resolution`). Resolving always sets `resolved:`: archival takes only entries resolved before today. Cite entries by id, never by line number.

## Surfacing and acting

**Surface** at the end of the session: a grouped summary (improvements by skill, new-skill candidates apart), one sentence and a type each, built from a fresh listing of the log, not memory. Every file must carry `status:` and a non-empty `siblings_checked:`; if one lacks it, do the sibling check now, never back-fill `none`. Surface earlier only when an entry needs the user's input, a skill is producing wrong output, or entries cluster on one skill.

**Log and defer.** Surfacing is not an offer to act: say it is logged for the next review, and stop; don't offer "apply now or later" as a routine choice. Letting an open observation shape this task is the point, but writing the rule where a later run reads it (a prompt, an instructions file, a handoff note) is acting on it.

**Act only** (1) in a review (`references/review.md`); (2) on a request that names the artefact ("update the X skill", "act on observation #N"), whereas "from now on…" names only behaviour and is logged, and an unclear ask gets a one-line question; (3) when a skill is producing wrong output now. When acting:
- Read the full body before resolving, dismissing, fixing or citing; a title is an index entry. A fix you did not make resolves an entry point by point, naming the line that covers each.
- Set `status: actioned`, `resolved:` and `resolution:` (what was done, where it now lives) in the same turn. A fix that lands as ordinary work, or is found already in place, closes the entry the same way.
- Applied only part of a multi-skill entry? Mark it `actioned` with a `resolution:` naming the parts applied, and in the same turn log a carrier observation holding the rest (only the outstanding skills in `skill:`, the original's id, the substance).
- **Where changes go.** This plugin's skills: on a branch of its repository, following its AGENTS.md, bumping the plugin version and running its tests; merging installs the change. Any other skill: a staged copy under `skill-updates/<date>/<skill>/` built from a fresh read of the live file, plus an entry in `skill-updates/PENDING.md`; the user installs it. Check `PENDING.md` for the same skill first. Never edit an installed copy, and never use a harness's skill-save control: it writes the installed copy, possibly over a staged one.

## With the other skills

`findings.md` (`projects:planning-with-files`) holds facts about the task; the observation log holds how a skill worked. A broken rule of `projects:ponytail`, `projects:test-driven-development` or `projects:verification-before-completion` is an observation. Review findings that recur are signals. Feedback about this skill is logged like any other, with `skill: [task-observer]`.

Adapted from task-observer 3.6.0 by Eoghan Henn and contributors (https://github.com/rebelytics/one-skill-to-rule-them-all), licensed CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/); trimmed and changed for this plugin.
