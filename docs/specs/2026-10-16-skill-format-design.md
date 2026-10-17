# Skill format standard: design

## Intent

The skills in `skills/` come from several upstream repos (Superpowers, ponytail, planning-with-files, task-observer, terse, ui-ux-pro-max), and each kept its source's layout. An agent opening a skill has to learn a new shape each time before it can act. This standard gives every `SKILL.md`, current and future, one shape, so an agent finds what it must never break, how to carry the skill out and how to check its work in the same place every time, without losing any of a skill's content.

## Goals

- One fixed layout with the same section names in every `SKILL.md`, wording that fits every kind of skill (a procedure, a conversation, a writing voice, a search tool).
- All 21 current skills rewritten into it.
- `tests/test-drift.sh` enforces it, so a skill added later fails the suite until it follows the standard.
- The standard is written down once, where someone adding a skill will look.

## Non-goals

- Changing what any skill tells an agent to do.
- Changing the reference files, scripts or templates beside a `SKILL.md`, except to move text out of a `SKILL.md` into one, or to fix a link.
- Changing skill names, or which skills exist.

## Anti-goals (failure even if every test passes)

- **Watering down.** A rule, number, threshold, warning, example or exception that is weaker, vaguer, or gone after the rewrite. "Never" stays "never"; "three failed fixes" stays three; an Iron Law keeps its exact words.
- A skill whose triggers no longer match what it matched before (the description decides when a skill loads).
- A `SKILL.md` that got longer without gaining anything; the format exists to make skills faster to read.

## The standard

### Header block (YAML front matter)

- Required: `name` (the folder name) and `description`.
- `description` says when to use the skill and may end with one clause naming what it produces. One line in the file; no folded `>` blocks. Its opening words are not fixed: `task-observer` ("Use at the start of…") and `terse` ("Terse voice: …") keep their trigger wording rather than risk changing when they load.
- Optional keys, only from this list: `license`, `allowed-tools`, `argument-hint`, `user-invocable`. A host-specific key a future skill needs is added to this list on purpose, never silently.

### Body, in this order

| Section | Required | Holds |
| --- | --- | --- |
| `# <Title>` then one line | yes | What the skill produces or does, in one sentence |
| `## Rules` | yes | The skill's binding rules, numbered, one per item, each at exactly its original strength: a "never" stays a never, a soft preference stays soft. Iron Laws and other quoted rules keep their exact text. A skill with few rules keeps a short section; nothing is promoted or padded. |
| `## Method` | yes | How to carry the skill out. Numbered when the order matters, bullets when it does not. Sub-sections (`###`) allowed for phases or parts. |
| `## Check` | yes | How the agent confirms it applied the skill correctly: a gate, a pre-send check, an output format to match. |
| `## Red flags` | optional | One two-column table, `Thought` and `Reality`, merging today's Red Flags, Common Rationalizations and similar lists. |
| `## Files` | optional | Every file beside the skill (references, scripts, templates, prompt files such as `code-reviewer.md`), with when to load or run it. Required whenever such files exist. Only `SKILL.md` itself follows this standard; the other files keep their shape. |

No other `##` headings. Material that fits none of these goes under `## Method` as a `###` part or moves to a reference file named in `## Files`.

### Writing rules for the body

- Imperative, second person, present tense.
- A fact appears once in the skill; the description holds the triggers, so the body has no "When to use" or "Overview" section.
- Long examples, tables of data and platform details live in reference files, loaded only when `## Method` says so.

## Keeping "never water down" true

For each skill, before its rewrite is committed:

1. **Inventory.** List every rule, number, threshold, command, file name, warning, exception and example in the current `SKILL.md`, one per line.
2. **Map.** Rewrite the skill, then mark each inventory line with where it now lives (section of `SKILL.md`, or a reference file).
3. **Compare.** A fresh reviewer reads old and new side by side and reports anything missing, softened or changed in meaning. Nothing merges until it reports nothing.
4. **Triggers.** The description keeps every trigger phrase the old one had.

The inventories are working files (`.planning/`), not committed. The reviewer is a fresh subagent per skill, given only the old and new text; its one-line result ("nothing missing" or the list) is recorded in the commit message, so a clean compare leaves a record.

Length: no hard per-skill cap beyond the existing budgets. Each task reports old and new character counts; a skill that grows must say what it gained.

## Enforcement

`tests/test-drift.sh` gains a format check over `skills/*/SKILL.md`:

- front matter keys: `name` and `description` present, others only from the allowed list; `description` on one line;
- exactly one `# ` title, followed by a non-empty line;
- `##` headings are exactly `Rules`, `Method`, `Check`, then optionally `Red flags`, then optionally `Files`, in that order;
- `## Files` present when the skill folder holds anything besides `SKILL.md`.

The existing budgets (`checks.budgets` in `config/config.json`) stay as they are and keep applying.

## Text other parts of the repo depend on

- Tests that grep a `SKILL.md` for a string (`test-single-copy.sh`, `test-ui-ux.sh`, `test-observer.sh`) guard content, not location: the string may move to a reference file only if the test is updated in the same task, and the single-copy rule (ponytail's rules exist in one file) still holds.
- The orchestrator sends whole `SKILL.md` files as model prompts (`config/config.json` `orchestrator.prompts`). Reshaping them is in scope; each task that touches one runs `tests/test-orchestrator.sh`, and the trigger and inventory checks above stand in for a manual orchestrator run.

## Where the standard is written

A new section, "Skill format", in `AGENTS.md` (read by every agent working on this repo), plus one row in its "When you change X, also update Y" table: "A skill's `SKILL.md`" → "follow the Skill format section" → `test-drift.sh`. The "Integrating an upstream repo" steps gain one step: rewrite each imported `SKILL.md` into the standard with the inventory method above.

## Decided

- Section names `Rules`, `Method`, `Check`, `Red flags`, `Files` (chosen by the owner to fit every kind of skill).
- Reshaping upstream text is allowed; weakening it never is (owner).
- One version bump of `plugin.version` for the whole change (repo rule: shipped files changed).

## Calls made while writing this (check these)

- Description openings are not fixed to `Use when`/`Use for`; only one-line and trigger-preserving are required.
- `## Rules` keeps each rule at its original strength, soft ones included, rather than holding only hard rules.
- `## Files` lists every file beside `SKILL.md`; only `SKILL.md` is reformatted.
- Checked strings may move out of `SKILL.md` with their test updated in the same task.
- Compare reviewer: one fresh subagent per skill, result recorded in the commit message.
- No hard length cap; growth must be justified per skill.

## Left to the builder

- The order the 21 skills are migrated in, and how tasks are grouped.
- Exact wording of the `AGENTS.md` section.
- How the drift check is written, within the rules above.
- Whether a skill's long content moves to an existing reference file or a new one.
