# Dispatch and review rules

## Model selection

Use the least powerful model that can handle each role. **Always specify the
model explicitly when dispatching a subagent** — an omitted model inherits
your session's (often most expensive) model.

- **Implementers:** 1-2 files with a complete spec → cheap; multi-file
  integration or debugging → standard; design judgment or broad codebase
  understanding → most capable.
- **Reviewers:** same judgment, scaled to the diff's size, complexity, and
  risk. Scoped re-reviews of small fix diffs take a cheap-to-mid tier.
- **Final whole-branch review:** always the most capable available model,
  not the session default.
- **Fix-loop rounds 4-5:** at least one tier above the implementer that got stuck.

**Turn count beats token price.** The cheapest models routinely take 2-3×
the turns on multi-step work, costing more overall. Mid-tier is the floor
for reviewers and for implementers working from prose descriptions. Use
the cheapest tier when the plan text contains the complete code to write
(transcription plus testing), and for single-file mechanical fixes.

## Batching, handing over files, waiting

**Batch small same-shape work.** When several tasks are each a small,
independent edit of the same kind — the same one-line fix, constant change,
or field addition repeated across files — compose ONE dispatch brief listing
every file and its change, send it to a single subagent, and review its diff
as one unit. Reserve one-dispatch-per-task for work that needs its own
judgment, its own tests, or its own review surface.

Hand artifacts over as files: everything pasted into a dispatch, or printed
back, stays resident in your context and is re-read every turn. That
includes the prompt templates: send only the short prompt each opens with;
the subagent reads the rest from the template's path.

**Waiting on dispatched subagents:**
- Never poll with short timeouts, and never sit in one silent, open-ended wait.
- While you have local work (ledger, next package, reports), keep working.
- When genuinely idle, wait in bounded stretches (five to ten minutes, where
  your platform allows). Between stretches post one line of status and
  reconcile your live children: list them, and chase any that finished
  without reporting.

## Dispatching the implementer

- **Task brief:** before dispatching an implementer, run this skill's
  `bash scripts/task-brief PLAN_FILE N` — it extracts the task's full text to a
  uniquely named file and prints the path. The brief stays the single source
  of requirements, and it carries the plan's Global Constraints section after
  the task text, so do not paste the constraints again. Your dispatch should
  contain: (1) one line on where this task fits in the project; (2) the brief path, introduced as "read this
  next — it is your requirements, with the exact values to use verbatim";
  (3) interfaces and decisions from earlier tasks that the brief cannot
  know; (4) your resolution of any ambiguity you noticed in the brief;
  (5) the report-file path and the template's path (it holds the report
  contract). Exact values (numbers, magic strings, signatures, test cases)
  appear only in the brief. Never make a subagent read the whole plan file.
- **Report file:** name the implementer's report file after the brief
  (brief `…/task-N-brief.md` → report `…/task-N-report.md`) and put it in
  the dispatch prompt. The implementer writes the full report there and
  returns only status, commits, a one-line test summary, and concerns.
- A dispatch describes one task, not the session's history: never paste
  prior-task summaries ("state after Tasks 1-3"). A fresh subagent needs its
  task, the interfaces it touches, and the global constraints. Nothing else.
- Keep the no-subagents contract from the implementer template: the
  implementer never dispatches subagents — not helpers, and never a
  reviewer. Review arrives from you, after the report; a worker-spawned
  reviewer duplicates the task review and is a defect to flag, not rigor.
- If an earlier task parked a finding in the area this task touches, carry
  a pointer to that ledger entry in the dispatch.
- Record the implementer's agent identity from the dispatch result —
  fix-loop rounds 1-3 resume this agent.
- Never dispatch multiple implementation subagents in parallel (conflicts).
- Plan steps marked `(controller)` are yours: tell the implementer to skip
  them, and run them yourself after its report.

## Handling the implementer's report

**DONE:** generate the review package and dispatch the task reviewer (SKILL.md step 3).

**DONE_WITH_CONCERNS:** read the concerns first. Correctness or scope concerns are addressed before review; observations (e.g., "this file is getting large") are noted, then review proceeds.

**NEEDS_CONTEXT:** provide the missing context and re-dispatch.

**BLOCKED:** assess the blocker:
1. Context problem → more context, re-dispatch with the same model
2. Needs more reasoning → re-dispatch with a more capable model
3. Too large → break it into smaller pieces
4. Plan itself is wrong → rule on the correction, ledger it, and re-dispatch with the ruling carried in the dispatch

**Never** ignore an escalation or force the same model to retry without changes.

If the implementer asks questions — before starting or mid-task — answer
clearly and completely, and don't rush it into implementation.

## Dispatching the task reviewer

- Hand the reviewer its diff as a file: run this skill's
  `bash scripts/review-package PLAN_FILE BASE HEAD` from the repo (it runs
  git in the current directory) and pass the reviewer the file path it
  prints (or, without bash: `git log --oneline`, `git diff --stat`,
  and `git diff -U10` for the range, redirected to one uniquely named
  file). The output never enters your own context. Use the BASE you
  recorded before dispatching the implementer — never `HEAD~1`, which
  silently truncates multi-commit tasks. Never dispatch a task reviewer
  without a diff file.
- **Reviewer inputs:** four paths — the template, the same brief file, the
  report file, and the review package — plus the global constraints that
  bind the task.
- Copy those constraints verbatim from the plan's Global Constraints or the
  spec: exact values, exact formats, and stated relationships between
  components ("same layout as X", "matches Y"). The template already
  carries the process rules.
- Do not add open-ended directives like "check all uses" or "run race tests
  if useful" without a concrete, task-specific reason.
- Do not ask a reviewer to re-run tests the implementer already ran on the
  same code — the report carries the test evidence.
- Do not pre-judge findings — never instruct a reviewer to ignore or not
  flag a specific issue; let it raise a suspected false positive and
  adjudicate it in the loop. If your prompt contains "do not flag," "don't
  treat X as a defect," "at most Minor," or "the plan chose" — stop: you
  are pre-judging.

"⚠️ Cannot verify from diff" items (requirements in unchanged code or
spanning tasks) do not block the rest of the review, but you resolve each
one yourself before marking the task complete. A confirmed real gap is a
failed spec review and enters the fix loop.
