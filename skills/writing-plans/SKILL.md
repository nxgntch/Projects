---
name: writing-plans
description: "You MUST use this when asked for an implementation plan or to 'plan how to' make a change, or when you have a spec or requirements for a multi-step task, before touching code"
---

# Writing Plans

Plan for an engineer who knows the language but not this codebase or spec, and who makes a reasonable choice wherever the plan leaves one open.

## Rules

1. **Every plan MUST start with the header in "Plan document header" below.**
2. A plan longer than the code it describes has written the code instead.
   Lines that decide nothing ("TBD", "handle edge cases", "add appropriate
   validation", "write tests for the above", a type or function no task
   defines) are the opposite failure. The self-review catches both.
3. Write down what the engineer can't decide: which files, names and signatures, the spec's values, the tests that prove each task.
4. Bite-sized tasks. DRY. YAGNI. TDD. Frequent commits.

## Method

**Save plans to:** `docs/plans/YYYY-MM-DD-<feature-name>.md`, or the folder this skill's `bash scripts/plans-dir` prints when `PWF_PLANS_ROOT` is set
- (User preferences for plan location override this default)
- With a planning-with-files plan, set its `task_plan.md` `Plan file:` line to this path

### Scope check

If the spec covers multiple independent subsystems (brainstorming should have split it), suggest separate plans, one per subsystem, each producing working, testable software on its own.

If the request names a source besides the target (another repo, a doc), each task names what it takes from it and the file (a task that takes nothing, like a baseline, says so), or the plan says why nothing there applies; unsure what the source is for, ask one question first.

### File structure

Before defining tasks, map which files will be created or modified and what each is responsible for; tasks follow from this map.

If `graphify-out/graph.json` exists, run `graphify affected "<symbol>"` for each symbol the spec changes, then grep for it (the graph misses dependents); each file either finds goes in the map or gets a line saying why not.

For a change to data, an interface or a release (a schema or migration, an API, file format or CLI others consume, a deploy), the map also names each consumer and provider, the deployment order and how long old and new must work side by side, and each step's rollback command or that it cannot be undone. A missing item is a question for your human partner, not a gap the plan leaves.

- One clear responsibility and a well-defined interface per file; prefer small, focused files over large ones that do too much.
- Files that change together live together: split by responsibility, not by technical layer.
- In existing codebases, follow established patterns and don't unilaterally restructure; splitting a file you modify that has grown unwieldy is reasonable.

### Task right-sizing

A task is the smallest unit that carries its own test cycle and is worth a
fresh reviewer's gate. When drawing task boundaries:

- Fold setup, configuration, scaffolding, and documentation steps into the
  task whose deliverable needs them.
- Split only where a reviewer could meaningfully reject one task while
  approving its neighbor.
- Each task ends with an independently testable deliverable.
- A task changing the repo's git hooks (`git config core.hooksPath`) comes
  last, is `(needs OK)`, and ends with a patch your human partner applies and
  commits: this plugin's verification gate refuses every commit and push once
  a hook changes.

### Plan document header

The header (Rule 1):

```markdown
# [Feature Name] Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use the executor named at handoff (projects:subagent-driven-development or projects:executing-plans) to implement this plan task-by-task. Progress is tracked in the run ledger, not by ticking the step checkboxes (`- [ ]`).

**Goal:** [One sentence describing what this builds]

**Architecture:** [2-3 sentences about approach]

**Tech Stack:** [Key technologies/libraries]

**Spec:** [path to the spec this plan implements; executors read both]

## Global Constraints

[The spec's project-wide requirements (version floors, dependency limits,
naming and copy rules, platforms), one line each, exact values verbatim
from the spec. Part of every task's requirements.]

UI work: name the design system's `design-system/<slug>/MASTER.md` (projects:ui-ux-pro-max) here, plus any `pages/<page>.md` override a task builds.

## Review Focus

[The five input classes or failure modes the spec implies but no task's
tests exercise that are most likely to bite a user, most likely first:
one line each, the input or condition and the behavior a reasonable
person would expect. The spec's silence on an input is not permission
for it to break the program. Then add each line's pinning test to the
task that owns the code, in that task's step style.]

---
```

### Task structure

Each step is one action with a checkable result, as below. Add ` (needs OK)` to the heading of a task your human partner must approve first (Execution handoff).

````markdown
### Task N: [Component Name][ (needs OK)]

**Files:**
- Create: `exact/path/to/file.py`
- Modify: `exact/path/to/existing.py:123-145`
- Test: `tests/exact/path/to/test.py`

**Interfaces:**
- Consumes: [what this task uses from earlier tasks — exact signatures]
- Produces: [what later tasks rely on — exact names, parameter and return
  types; an implementer sees only their own task]

- [ ] **Step 1: Write the failing test**

```python
def test_specific_behavior():
    result = function(input)
    assert result == expected
```

- [ ] **Step 2: Run test to verify it fails**

Run: `<project test command> tests/path/test.py`
Expected: FAIL with "function not defined"

- [ ] **Step 3: Implement `function(input: InputType) -> ResultType` in `exact/path/to/file.py`**

(One line on approach only if signature + test leave a choice.)

- [ ] **Step 4: Run test to verify it passes**

Run: `<project test command> tests/path/test.py`
Expected: PASS

- [ ] **Step 5: Commit**

```bash
git add tests/path/test.py src/path/file.py
git commit -m "feat: add specific feature"
```
````

### What a step contains

A step is done when the implementer can write exactly one reasonable thing
from it: unambiguous, not complete. Each kind carries only that:

- **A test step:** the test's name and its assertions, as code, with the
  spec's exact values in them. A test that must pass on today's code (it pins behaviour a
  refactor keeps) also names the one-line break that must make it fail.
- **A code step:** the exact signature (name, parameters, return type), its
  file, and the values the spec pins. A body appears only for an algorithm
  the signature and tests do not determine (say which library call or data
  structure in one line if that is the only choice), or exact copy the spec fixes.
- **A verification step:** the command and the output that means it passed. The
  command is the test command the project documents (README, package.json
  scripts, a Makefile) or the runner its test files already use, never a runner
  the project does not declare. A command written for others to copy (skill
  text, docs) is run as they will: a new shell, placeholders filled. When a task
  moves or removes text a rule keeps verbatim, it is a containment check:
  `git diff -U0 BASE HEAD -- old.md | sed -n '/^@@/,$s/^-//p' | grep -vxF -f new.md`
  prints nothing.
- **A step only the executor takes:** dispatching a subagent (a reviewer
  included), writing the observation log (with
  `../task-observer/scripts/new-observation.sh`), or an outward action (publish,
  push, open a PR). Mark it `(controller)`: implementers never dispatch
  subagents or write the observation log, and outward actions are the
  executor's to ask about.
- **A reference to another task:** point at that task's Interfaces block;
  never repeat its code.

Rule 2 names both ways a step goes wrong.

### Execution handoff

After saving and self-reviewing, link the plan for your human partner. Without
a go-ahead (below), if they already explicitly chose an execution method, ask
only for review, wait for it before implementation, then use that method;
otherwise ask them to review and choose a method before implementation.

A go-ahead that names no task ("fix all", "begin", or a request that already
says to start once the plan exists) covers the plan's routine tasks: link the
plan and start them, with the method they chose, else the one you would
recommend (say which and why), without waiting for review. It never covers a
task that removes or replaces a safeguard or rule your human partner chose, or
one you flagged as needing their OK. Ask about that task by name, in one line,
before implementing it; build the rest meanwhile.

If the plan's path is git-ignored (`git check-ignore -q <path>` exits 0) and
the workspace is discarded when the session ends (a cloud session:
`CLAUDE_CODE_REMOTE` is set, or the session-start note says the container is
discarded), say so when you link the plan, and offer to put it in full in your
reply. Offer to commit it on the work branch (`git add -f -- <path>`) only as
a second choice: it then merges with the branch, and a repository may refuse
committed ignored files (check its tests or hooks first).

**Without a go-ahead, when no execution method has already been supplied:**

**"Plan complete and saved to `<the path you saved>`. Please review the plan. Which execution approach would you prefer?**

- **Subagent-driven** - A fresh subagent implements each task and a fresh reviewer checks it before the next one starts, then a whole-branch review at the end. Most thorough; costs a fresh context per task and per review.
- **Inline** - I implement every task myself in this session, the way this harness runs work, then one fresh reviewer on the most capable model checks the whole branch. Cheapest and fastest; no independent review until the end. Runs well with a mid-tier session model, since the plan carries the design.

**For this plan I recommend <one of the two>, because <one sentence from the plan: how much the tasks depend on each other's interfaces, how many there are, what a shipped mistake would cost>. Does the plan capture what you want, and which approach should we use?"**

**Without a go-ahead, when an execution method has already been supplied:**

**"Plan complete and saved to `<the path you saved>`. Please review the plan. Does it capture what you want?"**

**If Subagent-driven chosen:**
- **REQUIRED SUB-SKILL:** Use projects:subagent-driven-development

**If Inline chosen:**
- **REQUIRED SUB-SKILL:** Use projects:executing-plans

## Check

After writing the complete plan, check it against the spec with fresh eyes. This is a checklist you run yourself — not a subagent dispatch.

**1. Spec coverage:** Can you point to a task for each spec requirement? List any gaps.

**2. Step scan:** Per What a Step Contains, fix gaps (lines that decide nothing) and transcripts (bodies the signature and tests already determine).

**3. Type consistency:** Do the types, method signatures, and property names you used in later tasks match what you defined in earlier tasks? A function called `clearLayers()` in Task 3 but `clearFullLayers()` in Task 7 is a bug.

**4. Review Focus:** Does a task's test exercise each input class or failure mode the spec implies? The top five uncovered go in Review Focus, each with its test in the owning task. An empty section means you checked and found none.

**5. Proportion:** If the plan is several times the spec's length or mostly code blocks, replace bodies with signatures, test names and assertions, then recheck each step is unambiguous.

**6. Assertions:** Grep the repo for each assertion's expected text; if anything besides the thing under test produces it, the assertion can never fail, so pick text only that thing produces. Run each failing-test step's command against the unchanged code and paste the failure line it printed under that step's `Expected:`: it must be the message the plan expects, not a silent exit (under a shell test's `set -e`, a failing command substitution stops the test before its `fail` line). A test that passes today: apply its named break, run it, see it fail, restore.

**7. Tool facts:** every flag, path, syntax or behaviour of another tool a step or test relies on comes from that tool's help, docs or source read while planning, named with its version in the plan; a pattern's test cases come from that source, not from the pattern. A remembered fact is a question to check, not a step.

**8. The plan's own text:** a task that adds a rule: list every example or line the plan adds in that area, earlier tasks included, and fix each that breaks it. A step that rewrites a line: keep each clause of the old line, or name its removal in the step.

Fix issues inline; no re-review. A spec requirement with no task gets a task.

## Files

- this skill's `scripts/plans-dir`: run before saving a plan; prints the folder to save in (`docs/plans`, or `$PWF_PLANS_ROOT/<repo>` when set) and warns when it will not sync (in a cloud session it then prints `docs/plans` instead) or when run from the repo that holds `PWF_PLANS_ROOT`; run it from the repo the plan is for.

The high-risk questions in File structure are adapted from change-impact in ECC 2.2.3 (affaan-m/ECC), MIT licensed.
