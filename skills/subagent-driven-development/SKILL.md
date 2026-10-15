---
name: subagent-driven-development
description: Use when executing implementation plans with independent tasks in the current session
---

# Subagent-Driven Development

Execute plan by dispatching a fresh implementer subagent per task, a task review (spec compliance + code quality) after each, and a broad whole-branch review at the end.

Subagents never inherit your session's context or history: you construct exactly what each one needs, which also keeps your own context free for coordination.

**Narration:** between tool calls, narrate at most one short line — the
ledger and the tool results carry the record.

**Continuous execution:** Do not pause to check in with your human partner between tasks. Execute all tasks from the plan without stopping. The only reasons to stop are the four named below, or all tasks complete. No "Should I continue?" prompts, no progress summaries — they asked you to execute the plan.

**Rulings, not stalls.** A running plan does not wait on a human. Conflicts,
ambiguities, plan defects, a cap you would have asked to exceed — decide
them. The spec is the binding authority, the plan is its argument, and your
judgment settles what neither answers. Record every decision in the ledger as
`Ruling: <what you decided> — <why> — <what it costs if wrong>`, and keep
going. A wrong ruling costs visible, undoable rework; a parked session costs
your partner's whole day.

Four things stop you, and only these: an irreversible or destructive
operation; a security-sensitive action; a side effect outside this worktree
that norms say you ask about first (a merge, a push to a shared branch, a
publish); and a plan so broken that every path forward is a guess. For those,
stop and ask. A projects:systematic-debugging escalation (three failed
fixes for one problem) counts as the last of these: stop and discuss it with
your human partner.

## When to Use

- No implementation plan, or tasks tightly coupled → manual execution or brainstorm first.
- Partner chose inline execution, or no subagent tool → `executing-plans`.
- Otherwise → this skill.

Versus inline `executing-plans`: a fresh context per task and a review after
each task, at the cost of a context per task and per review. Both run in this
session, share the same plan workspace and ledger, and never pause between tasks.

## The Process

1. Setup: worktree, workspace and ledger check, read plan (and spec), pre-flight table.
2. Per task: BASE → `task-brief` → implementer (answer its questions) → review package → task review → fix loop (≤5 rounds, breaker at the cap) → completion line in the ledger.
3. Final whole-branch review: ONE fix dispatch, one scoped re-review, adjudicate residuals.
4. Final message lists "Rulings I made"; delete this plan's workspace.
5. Use projects:finishing-a-development-branch.

## Setup

Ensure the work happens in an isolated workspace: use
projects:using-git-worktrees to create one or verify the existing one.
Never start implementation on a main/master branch without your human
partner's explicit consent.

Conversation memory does not survive compaction, and re-dispatching
completed tasks is the most expensive failure observed. Track progress in
a ledger file, not only in todos.

- Each plan owns a workspace: at skill start, run this skill's
  `bash scripts/sdd-workspace PLAN_FILE` — it prints the plan's git-ignored
  directory (under `<repo-root>/.superpowers/sdd/`), home to
  every artifact for THIS plan: ledger, briefs, reports, review packages.
  Another plan's directory is never yours to read or write.
- Check for this plan's ledger, the SDD ledger
  (`.superpowers/sdd/<plan>/progress.md`, not planning-with-files'
  `progress.md`). If its first line names your plan file, tasks with a
  `Task <N>: complete` line are DONE — do not re-dispatch them; resume at
  the first task without one. A task whose last line is a fix round is
  mid-loop: resume the loop at the next round. A ledger whose first line
  names a different plan file — or a stray ledger at the old flat path
  `.superpowers/sdd/progress.md` — is another plan's progress: leave it in
  place and start your own, fresh.
- Create the ledger with its identity as the first line:
  `# SDD ledger — plan: <plan file path>`.
- After compaction, trust the ledger and `git log` over your own
  recollection: the commits it names exist even when you don't remember them.
- `git clean -fdx` will destroy the workspace (it's git-ignored scratch); if
  that happens, recover from `git log`.

Read the plan once, note its context and Global Constraints, and create a
todo per task. If the plan names a Spec, read that too: conflicts inside the
plan resolve against it. A plan with no reachable spec gets a ledger note
saying so — rulings made without one are provisional.

Before dispatching Task 1, scan the plan once for conflicts, writing down
what you checked as you check it:

- tasks that contradict each other or the plan's Global Constraints
- anything the plan explicitly mandates that the review rubric treats as a
  defect (a test that asserts nothing, verbatim duplication of a logic block)

The scan's output is a table, not a verdict. One row for every pair of tasks
that share a file or an interface: the two tasks, what one produces against
what the other consumes, and what you found. One row for every task: whether
its own text agrees with itself — the tests it specifies against the code it
specifies, the files it creates against the files it later touches. "The scan
is clean" without those rows is not a scan you ran.

Write the table to the ledger. Rule on every finding before execution
begins — the spec is the binding authority, the plan is its argument — and
record each ruling beside its row, then dispatch Task 1. If the scan is
clean, proceed without comment. The review loop remains the net for
conflicts that only emerge from implementation.

## Model Selection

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

## The Task Loop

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

**Waiting on dispatched subagents:** never poll with short timeouts, and
never sit in one silent, open-ended wait. While you have local work (ledger,
next package, reports), keep working. When genuinely idle, wait in bounded
stretches (five to ten minutes, where your platform allows); between
stretches post one line of status and reconcile your live children: list
them, and chase any that finished without reporting.

### 1. Dispatch the implementer

Record BASE (`git rev-parse HEAD`) before dispatching — the review package
and fix-round diffs need it.

- **Task brief:** before dispatching an implementer, run this skill's
  `bash scripts/task-brief PLAN_FILE N` — it extracts the task's full text to a
  uniquely named file and prints the path. The brief stays the single source
  of requirements. Your dispatch should contain: (1) one line on where this
  task fits in the project; (2) the brief path, introduced as "read this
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

Template: [implementer-prompt.md](implementer-prompt.md)

### 2. Handle the report

**DONE:** generate the review package and dispatch the task reviewer (step 3).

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

### 3. Review the task

Per-task reviews are task-scoped gates; the broad review happens once, at
the end. Never skip the task review, and never accept a report missing
either verdict — spec compliance AND task quality are both required.
Implementer self-review never replaces it.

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

Template: [task-reviewer-prompt.md](task-reviewer-prompt.md)

### 4. The fix loop

The loop triggers when the review reports spec ❌, any Critical or Important
finding, or a ⚠️ item you confirmed as a real gap. There are only two exits:
everything fixed, or the cap's adjudication.

Two routes leave it immediately:

- Record Minor findings in the progress ledger as you go
  (`Task <N>: minor (deferred): <one-liner>`), and point the final
  whole-branch review at that list — a roll-up nobody reads is a silent
  discard. Minor findings never enter the loop.
- A finding labeled plan-mandated — or conflicting with the plan's text —
  is yours to rule on, with the spec as the binding authority; ledger the
  ruling before you act. Do not dismiss the finding because the plan
  mandates it, and do not dispatch a fix that contradicts the plan without
  a recorded ruling.

Everything else enters the loop. A fix round is one fix dispatch plus one
scoped re-review — never skip the re-review, however small the fix. Five
rounds maximum per task:

**Rounds 1-3 — resume the original implementer** with the open findings
verbatim. If your harness cannot message a live subagent, dispatch a fresh
implementer with the brief path, the report-file path, and the findings —
the report file is the persistent memory either way.

**Rounds 4-5 — dispatch a fresh implementer on a more capable model** (per
Model Selection), with the brief path, the report-file path, the open
findings, and this framing: "A prior implementer attempted this task
[N] times; you own it now. Read the report file for what was tried."

**Every round:** name the covering test files in the fix message. The
implementer fixes, re-runs those tests, appends its fix report to the same
report file, and returns the short contract. Before the re-review, confirm
the fix report contains the covering tests, the command run, and the output.

**The re-review is scoped.** Run `bash scripts/review-package PLAN_FILE FIX_BASE HEAD`
where FIX_BASE is the head the previous review saw, and dispatch
[re-review-prompt.md](re-review-prompt.md) with the findings list, the
brief, the report file, and the printed diff path. New Critical/Important
breakage in the fix diff joins the open findings. Out-of-scope observations
go to the ledger as deferred minors — they never extend the loop.

**After each round,** append to the ledger:
`Task <N>: fix round <R>/5 (<X> addressed, <Y> open — <finding one-liners>; commits <a7>..<b7>)`

Never fix findings yourself in the controller session — controller fixes
pollute your context and skip review.

**The breaker.** When round 5's re-review still leaves findings open, stop
dispatching — more rounds won't converge. Adjudicate each open finding
yourself; you hold the plan and the cross-task context the reviewer lacks:

- **The reviewer is wrong, or the point is contestable:** park it —
  `Task <N>: parked — <finding> — Ruling: <why the code stands>`. The final
  review sees both sides.
- **Real, but nothing downstream builds on it:** park it the same way, with
  a ruling that says it's real and deferred.
- **Real and load-bearing** — a later task builds on it, or it reveals a
  plan defect: rule on the smallest change that unblocks the dependent work,
  ledger it as `Task <N>: Ruling: <finding> — <what you decided and why>`,
  and carry it into the next task's dispatch. Never park a structural
  failure silently. Stop only when the defect leaves every path forward a guess.

Adjudicate only at the cap. Adjudicating earlier to end a loop is
pre-judging with a different name. Every adjudication is a ledger entry —
a silent discard is forbidden.

### 5. Complete the task

When the review comes back clean — or every open finding is parked with a
ruling at the cap — append the completion line to the ledger in the same
message as your other bookkeeping:

- `Task <N>: complete (commits <base7>..<head7>, review clean)`
- `Task <N>: complete (commits <base7>..<head7>, <K> parked)` after a
  tripped breaker

Then mark the todo complete and move on. Never move to the next task while
the review has open Critical/Important issues that are neither fixed nor
parked-with-ruling at the cap.

## Final Review

Run `bash scripts/review-package PLAN_FILE MERGE_BASE HEAD` (MERGE_BASE = the
commit the branch started from, e.g. `git merge-base main HEAD`) and include
the printed path in the final review dispatch. Dispatch on the most capable
available model (see Model Selection), using projects:requesting-code-review's
[code-reviewer.md](../requesting-code-review/code-reviewer.md). Point it at
the ledger's deferred-minor and parked lines so it can triage which must be
fixed before merge.

If it returns findings, dispatch ONE fix subagent with the complete findings
list — not one fixer per finding (each would rebuild context and re-run
suites). Then run exactly one scoped re-review of the fix wave
(`bash scripts/review-package PLAN_FILE FIX_BASE HEAD` over the fix range,
[re-review-prompt.md](re-review-prompt.md)).
Adjudicate any residual findings as in the task loop's breaker: park with
rulings, or rule on the load-bearing ones and ledger what you decided. Only
the four classes above stop you here. There is no second fix wave —
residual load-bearing findings surface to your human partner when
finishing-a-development-branch presents the options.

## Finish

Before you delete anything, collect every ledger line containing `Ruling:` —
preflight rulings, parked findings, breaker adjudications, all of them — into
your final message under "Rulings I made", in the order you made them, each
with what it costs if wrong. The list is exhaustive: if the ledger holds a
ruling, the list holds it. It is the only place your partner sees the
decisions you took on their behalf.

When the final whole-branch review is clean and its fixes are merged,
delete this plan's workspace (`rm -rf <workspace>`) — the git history is
the record now. Sibling directories belong to other plans; leave them
alone.

Use projects:finishing-a-development-branch.

Worked transcript (one clean task, one fix round, final review):
`references/example-workflow.md` — read it only if unsure how the loop looks end to end.
