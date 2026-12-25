---
name: requesting-code-review
description: "You MUST use this before merging your own finished work or a major feature, even when asked to merge with tests passing: a fresh reviewer checks it meets requirements"
---

# Requesting Code Review

Dispatch a code reviewer subagent to catch issues before they cascade.

## Rules

1. **Core principle:** review early, review often.
2. **Mandatory:** after completing a major feature, before merge to main. Never skip it because "it's simple".
3. **Optional but valuable:** when stuck (fresh perspective), before refactoring (baseline), after fixing a complex bug.
4. **Not inline:** don't review the diff yourself. As coordinator you need your context window to keep driving the work; the diff and evaluation belong in the reviewer's context, and only findings come back. Without a subagent tool, Method step 2 gives the one exception.
5. **The context you give the reviewer:** precisely crafted, never your session's history, so it judges the work product, not your thought process.
6. **Unattended merge:** when the work merges or ships with no human review (auto-merge, a scheduled publish, a deploy), dispatch two reviewers with the same filled prompt, neither shown the other's findings, and proceed only when both pass. For a small change (Size), a passing pre-push review counts as one when the git dir's `pre-push-review.md` names this branch, this head and `Base:` [BASE_SHA] (so it reviewed the whole branch) and ends `VERDICT: PASS`: then dispatch one. After fixes, run both again as fresh subagents (or one, beside a new matching pre-push pass); after 3 rounds without two passes, stop and hand the findings to your human partner. Without a subagent tool, say the two-reviewer gate could not run and leave the merge to your human partner.

## Method

**1. Get git SHAs:**
```bash
BASE_SHA=$(git merge-base origin/main HEAD)  # your default branch (origin/HEAD is unset when the remote was added by hand or by an automated checkout), or the commit you recorded before the work; never HEAD~1, which drops all but the last commit
HEAD_SHA=$(git rev-parse HEAD)
echo "BASE_SHA=$BASE_SHA HEAD_SHA=$HEAD_SHA"  # fill [BASE_SHA] and [HEAD_SHA] from this line: the next Bash call is a new shell
```

**Size:** count added plus deleted lines with `git diff --numstat --no-renames [BASE_SHA] HEAD`, leaving out generated files (lock files, build output, a generated graph). Small is at most 200 lines and touches no code that runs on commit, push or deploy (hooks, CI configuration, build or deploy scripts) and no file under `hooks/`, `scripts/`, `.githooks/`, `skills/*/scripts/`, `orchestrator/src/`; anything else, or a size you cannot measure, is big. Name each reviewer's model: `sonnet` for small, `opus` for big.

**2. Dispatch** a `general-purpose` subagent on the Size model (in a plan run, the model the executor's skill names), named explicitly (an omitted model inherits the session's). **Prompt:** the short prompt at the top of [code-reviewer.md](code-reviewer.md), with its placeholders (listed under the template) filled. The reviewer reads the rest of that file from its path, so never paste it.

**Without a subagent tool:** for an unattended merge, rule 6 applies; do not review it yourself. Otherwise, read code-reviewer.md and perform that review yourself against the diff (in a plan run, the review package), as a separate pass after the work is done (in a plan run, after the last task's ledger line, writing `Final review: self-review (no subagent tool)` to the ledger). Say so in your reply or final message: a self-review by the author is weaker than a fresh reviewer, and your human partner decides whether that is enough before merge.

**3. Act on it** with projects:receiving-code-review; fix Critical and Important before proceeding.

## Check

The reviewer got the filled prompt and a BASE that is not `HEAD~1`; every Critical issue is fixed, every Important one is fixed before you proceed, and every disagreement was answered with technical reasoning, code/tests that prove it works, or a request for clarification; an unattended merge had two independent passes (for a small change, a matching pre-push PASS may be one), each reviewer on its Size model.

## Files

- [code-reviewer.md](code-reviewer.md): the reviewer's prompt template; send only its short prompt with the placeholders filled.

The two-reviewer gate is adapted from santa-method by Ronald Skelton, in ECC 2.2.3 (affaan-m/ECC), MIT licensed.
