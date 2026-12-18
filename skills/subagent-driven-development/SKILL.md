---
name: subagent-driven-development
description: Use when executing an implementation plan by handing each task to a fresh subagent in this session
---

# Subagent-Driven Development

Execute plan by dispatching a fresh implementer subagent per task, a task review (spec compliance + code quality) after each, and a broad whole-branch review at the end.

## Rules

1. Running rules (narration, continuous execution, rulings, the five stops): [references/run-ledger.md](references/run-ledger.md) — read it before the first task.
2. Subagents never inherit your session's context or history: you construct exactly what each one needs, which also keeps your own context free for coordination.
3. Route the plan by fit:
- No implementation plan → brainstorm first.
- Tasks tightly coupled → `executing-plans`.
- Partner chose inline execution, no subagent tool, or subagents that cannot run tests and commit (no shell or write tool) → `executing-plans`. With no subagent tool or such subagents, say so first and offer it inline or name the tools they need; never narrate dispatches you cannot make.
- Otherwise → this skill.
4. Dispatch and review rules (model choice, briefs, report files, reviewer inputs, waiting): [references/dispatch.md](references/dispatch.md) — read it before the first dispatch.

## Method

`scripts/` paths below are inside this skill's folder, not the repo's own `scripts/`: run each by its full path, with the repo as the current directory.

### The process

1. Setup: worktree, workspace and ledger check, read plan (and spec), pre-flight table.
2. Per task: BASE → `task-brief` → implementer (answer its questions) → review package → task review → fix loop (≤3 rounds, then stop 4) → completion line in the ledger.
3. Final whole-branch review: ONE fix dispatch, one scoped re-review, adjudicate residuals.
4. Final message lists "Rulings I made"; delete this plan's workspace.
5. Use projects:finishing-a-development-branch.

### Setup

Read [references/run-ledger.md](references/run-ledger.md) now and follow its
Setup: worktree, plan workspace, ledger, plan and spec. One SDD-only resume
rule: a task whose last ledger line is a fix round is mid-loop; resume the
loop at the next round.

Before dispatching Task 1, scan the plan once for conflicts, writing down
what you checked as you check it:

- tasks that contradict each other or the plan's Global Constraints
- anything the plan explicitly mandates that the review rubric treats as a
  defect (a test that asserts nothing, verbatim duplication of a logic block)

The scan's output is a table, not a verdict:

- **One row per pair of tasks that share a file or an interface:** the two
  tasks, what one produces against what the other consumes, and what you
  found.
- **One row per task:** whether its own text agrees with itself — the tests
  it specifies against the code it specifies, the files it creates against
  the files it later touches.
- **One row per task that adds a rule:** each example or line an earlier
  task adds in that area, and whether it obeys the rule.
- **One row per task changing the git hooks** (`git config core.hooksPath`),
  ruled as writing-plans Task right-sizing says.

"The scan is clean" without those rows is not a scan you ran.

Then:
1. Write the table to the ledger.
2. Rule on every finding before execution begins — the spec is the binding
   authority, the plan is its argument — and record each ruling beside its
   row. If the scan is clean, proceed without comment.
3. Dispatch Task 1. The review loop remains the net for conflicts that only
   emerge from implementation.

### The task loop

Batch only small, independent edits of the same kind into one dispatch (a task needing its own
judgment, tests or review surface keeps its own), hand artifacts over as files, and wait on
subagents in bounded stretches, as [references/dispatch.md](references/dispatch.md) details.

#### 1. Dispatch the implementer

Record BASE (`git rev-parse HEAD`) before dispatching — the review package
and fix-round diffs need it.

Build the dispatch from `bash scripts/task-brief PLAN_FILE N` and follow
[references/dispatch.md](references/dispatch.md): what a dispatch contains, the report file, the
implementer's no-subagents contract, and never more than one implementation subagent at a time.

Before the first dispatch, read `../using-superpowers/references/<harness>-tools.md` (Cursor has none).

Template: [implementer-prompt.md](implementer-prompt.md)

#### 2. Handle the report

Act on the implementer's status (DONE, DONE_WITH_CONCERNS, NEEDS_CONTEXT, BLOCKED) as
[references/dispatch.md](references/dispatch.md) lays out; never ignore an escalation, and answer its questions fully.

#### 3. Review the task

Per-task reviews are task-scoped gates; the broad review happens once, at
the end. Never skip the task review, and never accept a report missing
either verdict — spec compliance AND task quality are both required.
Implementer self-review never replaces it.

- Reviewer inputs, the diff-as-file rule, and what never to put in a reviewer's
  prompt: [references/dispatch.md](references/dispatch.md).

Template: [task-reviewer-prompt.md](task-reviewer-prompt.md)

#### 4. The fix loop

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

Everything else enters the loop: read [references/fix-loop.md](references/fix-loop.md)
and follow it — three rounds at most, each a fix plus a scoped re-review, then
the breaker (stop 4). Skip it when nothing enters the loop.

#### 5. Complete the task

When the review comes back clean — or every open finding is parked with a
ruling at the cap, after stop 4 — append the completion line to the ledger in the same
message as your other bookkeeping:

- `Task <N>: complete (commits <base7>..<head7>, review clean)`
- `Task <N>: complete (commits <base7>..<head7>, <K> parked)` after a
  tripped breaker (stop 4)

Then mark the todo complete and move on. Never move to the next task while
the review has open Critical/Important issues that are neither fixed nor
parked-with-ruling at the cap.

### Final review

1. **Package:** run `bash scripts/review-package PLAN_FILE MERGE_BASE HEAD`
   (MERGE_BASE = the commit the branch started from, e.g.
   `git merge-base main HEAD`).
2. **Dispatch:** on the most capable available model (dispatch.md),
   using projects:requesting-code-review's
   [code-reviewer.md](../requesting-code-review/code-reviewer.md), with the
   printed path. Point it at the ledger's `Ruling:`, deferred-minor and parked
   lines so it can triage which must be fixed before merge. Then follow
   run-ledger.md's Final review.
3. **Fix:** if it returns findings, dispatch ONE fix subagent with the
   complete findings list, written to `final-fixes.md` in the workspace as
   its brief, with `final-fixes-report.md` as its report — not one fixer per
   finding (each would rebuild context and re-run suites).
4. **Re-review:** run exactly one scoped re-review of the fix wave
   (`bash scripts/review-package PLAN_FILE FIX_BASE HEAD` over the fix range,
   [re-review-prompt.md](re-review-prompt.md)).
5. **Adjudicate** any residual findings as in the breaker
   ([references/fix-loop.md](references/fix-loop.md)): park with rulings, or
   rule on the load-bearing ones and ledger what you decided.

Only the five stops (run-ledger.md) stop you here. There is no second fix wave —
residual load-bearing findings go in your final report, before you invoke
projects:finishing-a-development-branch.

### Finish

Follow the Finish in [references/run-ledger.md](references/run-ledger.md):
"Rulings I made", delete this plan's workspace, then
projects:finishing-a-development-branch.

## Check

Every task has its completion line in the ledger (review clean, or parked with rulings at the cap), and no task moved on with open Critical/Important issues that were neither fixed nor parked-with-ruling. The final whole-branch review ran on the most capable available model, with at most one fix wave, followed by exactly one scoped re-review when there was one. The final message lists "Rulings I made", and this plan's workspace is deleted.

## Files

- [implementer-prompt.md](implementer-prompt.md): the implementer's template; send only its short prompt.
- [task-reviewer-prompt.md](task-reviewer-prompt.md): the task reviewer's template (step 3).
- [re-review-prompt.md](re-review-prompt.md): the scoped re-review template (fix loop, final review).
- [references/run-ledger.md](references/run-ledger.md): running rules, Setup and Finish; read before the first task.
- [references/dispatch.md](references/dispatch.md): model selection, batching and waiting, implementer dispatch and reviewer inputs; read before the first dispatch.
- [references/fix-loop.md](references/fix-loop.md): the fix loop and breaker; read when a finding enters the loop.
- [references/example-workflow.md](references/example-workflow.md): worked transcript (one clean task, one fix round, final review); read it only if unsure how the loop looks end to end.
- `scripts/sdd-workspace PLAN_FILE`: prints this plan's workspace directory.
- `scripts/task-brief PLAN_FILE N`: extracts task N's brief to a file and prints its path.
- `scripts/review-package PLAN_FILE BASE HEAD`: writes the review package for a range and prints its path.
