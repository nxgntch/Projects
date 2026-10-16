---
name: requesting-code-review
description: Use when completing tasks, implementing major features, or before merging to verify work meets requirements
---

# Requesting Code Review

Dispatch a code reviewer subagent to catch issues before they cascade. **Core principle:** review early, review often.

**Mandatory:** after each task in subagent-driven development, after completing a major feature, before merge to main. Never skip it because "it's simple". **Optional but valuable:** when stuck (fresh perspective), before refactoring (baseline), after fixing a complex bug.

## How to Request

**1. Get git SHAs:**
```bash
BASE_SHA=$(git merge-base origin/main HEAD)  # your default branch (origin/HEAD is often unset in a fresh clone), or the commit you recorded before the work; never HEAD~1, which drops all but the last commit
HEAD_SHA=$(git rev-parse HEAD)
```

**2. Dispatch** a `general-purpose` subagent:
- **Prompt:** the short prompt at the top of [code-reviewer.md](code-reviewer.md), with its placeholders (listed under the template) filled. The reviewer reads the rest of that file from its path, so never paste it.
- **Not inline:** don't review the diff yourself. As coordinator you need your context window to keep driving the work; the diff and evaluation belong in the reviewer's context, and only findings come back.
- **Context:** precisely crafted, never your session's history, so it judges the work product, not your thought process.

**3. Act on feedback:**
- Fix Critical issues immediately; never ignore them.
- Fix Important issues before proceeding.
- Note Minor issues for later.
- Reviewer wrong? Push back with technical reasoning, show code/tests that prove it works, or request clarification. Never argue with valid technical feedback.
