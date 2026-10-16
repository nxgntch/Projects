---
name: requesting-code-review
description: Use when completing tasks, implementing major features, or before merging to verify work meets requirements
---

# Requesting Code Review

Dispatch a code reviewer subagent to catch issues before they cascade.

## Rules

1. **Core principle:** review early, review often.
2. **Mandatory:** after completing a major feature, before merge to main. Never skip it because "it's simple".
3. **Optional but valuable:** when stuck (fresh perspective), before refactoring (baseline), after fixing a complex bug.
4. **Not inline:** don't review the diff yourself. As coordinator you need your context window to keep driving the work; the diff and evaluation belong in the reviewer's context, and only findings come back.
5. **The context you give the reviewer:** precisely crafted, never your session's history, so it judges the work product, not your thought process.

## Method

**1. Get git SHAs:**
```bash
BASE_SHA=$(git merge-base origin/main HEAD)  # your default branch (origin/HEAD is often unset in a fresh clone), or the commit you recorded before the work; never HEAD~1, which drops all but the last commit
HEAD_SHA=$(git rev-parse HEAD)
```

**2. Dispatch** a `general-purpose` subagent. **Prompt:** the short prompt at the top of [code-reviewer.md](code-reviewer.md), with its placeholders (listed under the template) filled. The reviewer reads the rest of that file from its path, so never paste it.

**3. Act on feedback:**
- Fix Critical issues immediately; never ignore them.
- Fix Important issues before proceeding.
- Note Minor issues for later.
- Reviewer wrong? Push back with technical reasoning, show code/tests that prove it works, or request clarification. Never argue with valid technical feedback.

## Check

The reviewer got the filled prompt and a BASE that is not `HEAD~1`; every Critical issue is fixed, every Important one is fixed before you proceed, and every disagreement was answered with technical reasoning, code/tests that prove it works, or a request for clarification.

## Files

- [code-reviewer.md](code-reviewer.md): the reviewer's prompt template; send only its short prompt with the placeholders filled.
