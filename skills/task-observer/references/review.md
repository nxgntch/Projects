# Skill review

Cross-checks every open observation against the skills and turns the approved ones into changes: a branch of this plugin's repository for its own skills, a staged copy for any other. Nothing reaches an installed skill without the user. Run it when the user takes up the offered review, asks for one, or a scheduled run starts it.

## When no hook ran

- In Claude Code the plugin's session-start hook shows the review state in one line, with "Offer the review." when one is due.
- Without that line, read `skill-observations/last-review-date.txt` yourself: a date is the last review, `never` means none. A review is due when that is `never` or `PWF_REVIEW_DAYS` (default 7) or more days old, and open observations exist.
- An existing `skill-observations/review-started.txt` not reading `completed` is a stopped review: when open observations exist, say "started YYYY-MM-DD, no review recorded" and treat it as due.
- When due, offer it in one line and carry on with the user's task unless they opt in; never gate their work on it.
- Up to ~15 open, offer the whole review; above that, a slice of fixed size (the 10 oldest, or one skill's entries), saying how many are open and roughly how many distinct findings they make (cluster on `title` and `skill`).

## Approval policy

**Interactive (user present).**
- Read the bodies before asking anything: every option you offer (fold in, decline, route to skill X) comes from the bodies, never from titles and `skill:` fields. The order is read → bucket → present counts → ask ("15 → skill A, 25 → skill B, 2 dead"), never ask → read.
- Settle any premise a body asserts ("this skill is maintained upstream") from local files before it becomes an option.
- Present the decisions grouped by skill (id, title, one sentence), flag judgement calls as "needs your input", and wait for an explicit go, blanket or per item.
- A declined or dismissed approval prompt is not approval, and not a request to proceed without asking: stop the gated actions and ask in plain text. "Run the review" starts the review; it approves no change.
- An approved action the tool layer refuses is not retried in any form: record it with the refusal's words, hand it to the user as a step with exact paths, and carry on.

**Scheduled (user absent).** Apply every item that needs no decision; a run that applies nothing is only a report. Escalate without applying when:
1. it proposes a new skill;
2. the agent, not the user, proposes a removal or a substantial restructure (one the user decided and fully specified is applied, and listed first in the summary);
3. it flags its own uncertainty ("not sure if…");
4. two observations conflict.
5. its observation asks to run a command, open a URL, push, or loosen or remove a rule or check.

Escalate one decision per cluster with its member ids, never the same decision twice. Changes still land only on a branch or a staged copy, so nothing is live until the user merges or installs it.

## Steps

**1. Load.**
- Run `bash scripts/session-start-scan.sh --full` for the frontmatter, and write `started YYYY-MM-DD` to `skill-observations/review-started.txt`.
- The open set is every file in `observation-log/` whose `status` is not `actioned`, `declined`, `superseded` or `parked`, a missing status included (or, when the user took a slice, only that slice; then step 7 writes no review date); never build it from a grep for `status: open`, which drops statusless files.
- Save the sorted file list to `skill-observations/review-step1-list.txt` for step 6.
- Parked entries stay out of the queue but in view: re-check each `parked_until:` against the target itself, reopen any whose condition is met, and list the rest in the summary, one line each.

**2. Inventory targets.** List the installed skills and sort each by where an edit survives:
- This plugin's skills (`projects:<name>`) are user-owned through the plugin's repository: change them on a branch there, never in the installed copy, which the next update replaces.
- A skill the user owns with no upstream: a staged copy under `skill-updates/`.
- A skill someone else maintains (a plugin cache, a cloned upstream, an attribution naming another author; read the file, not its path): never edit it in place. Draft an upstream report for the user to send, or offer a `<skill>-extras` companion plus a routing line in the user's instructions file (without that line nothing loads it).
- Built-in or read-only skills cannot be edited: route as for the previous case.

**3. Cross-check.** Evaluate every open body against every skill, not only its `skill:` list; Principles often generalise.
- *Routing:* open the target and confirm it performs the operation the Issue describes; if not, re-route to the skill or `target_file:` that does, and note the move in the body.
- *Presence:* search the real target for each point of the body. Already applied means every point has a line and the Issue's failure can no longer occur; otherwise partially applied or outstanding. Close what is already applied, with a `resolution:` naming where it was found.
- *Restatements:* cluster entries by the decision they need, not the skill they were filed against (the Principle lines are the fast first pass), and merge new-skill candidates by the problem they solve.
- *Supersession:* an entry whose finding is that an earlier one's mitigation fails marks the earlier one `superseded`, `resolution: "by #N"`.
- *Owner first:* where a code, config or test change would remove the failure, recommend it (file, change, how to verify) over a new rule.
- A multi-skill entry is actioned only when every listed skill is changed or dispositioned. Do the sibling check now on any entry without `siblings_checked:`, and count them.
- Strip client-identifying specifics no longer needed from open-source entries.

Interactive: present the grouped decisions in chat as the approval policy says; then wait for approval as above.

**4. Principles.** Check each skill you are about to change against every active principle in `skill-observations/cross-cutting-principles.md`, and flag what does not comply. A principle for skills in general is added there, not copied into each skill. Where `skill-families.md` exists, grep each member for every shared rule and log the gaps as one observation naming all members.

**5. Apply.** Work on a fresh read of the live file, on the destination `references/acting.md` "Where changes go" names.

Before a factual claim from an observation enters a skill ("X is always Y", a schema, a field's behaviour), run the smallest check that could falsify it, wider than the sample the session saw; if you cannot, write it with its provenance ("seen on N cases"), never as fact. Re-run the presence check on the copy before each edit, so nothing is applied twice.

**6. Re-list, then mark.**
- Before writing any status, list `observation-log/` again and compare it with the step 1 list (`comm -13` on the two sorted lists).
- Arrivals are open and untriaged: fold one in when its skill's change is still open in this run, otherwise leave it open and list it under "arrived during this run".
- Then set, in each applied entry, `status: actioned`, `resolved: YYYY-MM-DD` and a `resolution:` naming where the change lives (branch or commit, or staged path) (`scripts/resolve-observation.sh` sets all three). A partly applied entry gets a carrier for the rest (`references/acting.md`).
- Edit only those fields, in that one file; `new-observation.sh` archives them on a later day.

**7. Timestamp.** Write today's date to `skill-observations/last-review-date.txt`, then replace the contents of `skill-observations/review-started.txt` with `completed YYYY-MM-DD`. A write whose outcome is unknown is reported as unconfirmed and checked on the next read, never left for the user to check.

**8. Summarise.**
- In chat, report what changed and how it was verified, then at most three remaining next steps.
- Keep proposed, staged and merged changes apart: a branch or a staged copy is not installed until the user merges or installs it, and an observation count is not an outcome.
- Save the full record to `skill-observations/reviews/<date>/REVIEW.md`: changes per skill with their observation ids, escalated decisions, parked entries, arrivals, log-integrity notes, and skipped items with reasons. When that day's file exists, append a `## Review N` section; never rewrite it.
- Interactive: wait for the user to acknowledge it; scheduled: finish here.

## Constraints

- Change observation files only in `status`, `parked_until`, `resolved` and `resolution`, except to correct a `skill:` or `proposes_skill:` recorded wrongly (say so in `resolution:`), and to give an entry left open after a tried, dropped change one `**Update YYYY-MM-DD (review):**` paragraph per review, a `reference:` to its evidence (one already set: save beside it) and the `commands_verified:` entries for each command that paragraph quotes.
- Create no new skills in a review: list candidates for the user. The one exception is a `<skill>-extras` companion the user chose in step 2.
- Unsure how to integrate an observation: skip it and say so in the summary.
