# Reviews scaled by change size — Design

## Intent

Reviews cost too much and take too long. The same change is reviewed up to three times (the pre-push review on every push, then two reviewers before a merge no person reviews), every review runs on the default, usually most expensive, model, and a re-push after a blocked review re-reads the whole branch. The owner wants cost and time cut, scaled by size: small changes get fewer, cheaper reviews; big or risky changes keep the full set.

## Goals

1. The pre-push review (`.githooks/pre-push`) runs on a model chosen by the change's size.
2. A push after a blocked review reviews only the commits since the blocked one, plus the earlier findings to confirm each is fixed.
3. The unattended-merge gate (`skills/requesting-code-review/SKILL.md` rule 6) scales: a small change needs a passing pre-push review of the same head plus one reviewer on the small model; a big change keeps two reviewers on the large model, as today. Without a matching pre-push pass, a small change gets two reviewers on the small model.
4. Every number and model name lives in `config/config.json`.

## Non-goals

- The plan-workflow reviewers (subagent-driven-development's per-task reviewers and re-reviews, the final whole-branch review in it and in executing-plans): they already choose a model per role in `references/dispatch.md`.
- What a reviewer checks: `.githooks/review.md`'s blocking list and `code-reviewer.md` stay as they are.
- Measuring or logging cost.

## Anti-goals

- A big change, or any change under `largePaths` (the code that runs on commit, push or deploy), reviewed on the small model. Tests and config are left out on purpose: nearly every branch changes them (each shipped change raises the version in `config/config.json`), so they count by size (owner's choice, 2026-12-18, after both merge reviewers raised it).
- A blocked review's findings lost or unchecked on the next push.
- A merge gate counting a pre-push pass that reviewed a different head.

## Constraints

- No hardcoded values (organization rule): cutoff, models and paths come from config.
- `requesting-code-review` ships to other projects, which have no `config/config.json`: `scripts/sync-config.py` writes the values into its `SKILL.md`, as it already does for other generated text (AGENTS.md: "if a tool reads it from a file, render that file in `scripts/sync-config.py`").
- `checks.budgets` (the skill's size, total descriptions) still hold.
- The skill change runs requesting-code-review's `gate` eval cases, 5 runs each, before merge.
- The hook change gets tests in `tests/test-pre-push.sh` or `tests/test-review-gate.sh`, whichever already covers that path.

## Approaches

1. **Size by lines changed, set in config (picked).** Count lines; above a cutoff, or touching code that runs, is big. Predictable and tunable; a line count is a rough risk measure, so the code-that-runs override covers the main gap.
2. **Cheap first, escalate.** Start on the small model, which hands off when unsure. Adaptive, but big changes run twice and a cheap model may not know when to escalate.
3. **Size by path only.** Docs and evals small; skills, hooks and scripts big. Tracks risk, but a large doc rewrite gets the cheap review and a one-word skill fix the full one.

The owner picked 1.

## Decided

- **Config:** a new top-level `review` section:
  - `smallMaxLines`: 200
  - `models`: `{"small": "sonnet", "large": "opus"}` (aliases `claude --model` accepts, per `claude --help`)
  - `largePaths`: git pathspecs for code that runs: `hooks/`, `scripts/`, `.githooks/`, `skills/*/scripts/`, `orchestrator/src/`
  - `excludePaths`: left out of the count: `graphify-out/` (the generated graph)
- **Size is the whole branch, never one push:** added plus deleted lines from `git diff --numstat --no-renames $(git merge-base HEAD origin/<plugin.branch>) HEAD`, leaving out `excludePaths` (a rename counts as a delete plus an add, so moving a file out of `largePaths` still counts as touching it). Small means at most `smallMaxLines` and no changed path matching `largePaths`; anything else is big. The review's own range is unchanged (`BASE`, the last push or the merge base): a 10-line push on a 2000-line branch reviews 10 lines on the large model.
- **Pre-push:** runs `claude -p --model <models.small or models.large>`. The saved review (`pre-push-review.md` in the git dir, overwritten by every push) starts with a header: Branch, Base (the review range's start), Head, Mode (full or re-review), branch size, tier and model; the review text and its VERDICT line follow.
- **Re-push after a block:** the hook keeps the blocked head beside the saved review. On the next push, when the saved verdict is BLOCK, the blocked head is an ancestor of HEAD and Base is unchanged, it sends a re-review prompt (a new `.githooks/re-review.md`), the earlier review, and the log and diff from the blocked head to HEAD. Otherwise it runs the full review: a missing or unreadable header, another branch, a rebase or force-push, or a run with no VERDICT (a failed run, which is not a BLOCK) all fall back to it. The tier is the whole-branch tier above. Since each push reviews what the previous one did not, a PASS saved for a head means every commit up to it passed a pre-push review.
- **Merge gate (rule 6):**
  - Size: the skill measures it as the hook does, from the merge base with the default branch it already computes in Method step 1 (`BASE_SHA`), leaving out generated files (lock files, build output, a generated graph). The tier is the skill's own measure, never the saved review's.
  - Small: if the git dir's `pre-push-review.md` exists, its Branch is the branch being merged, its Head is the head being merged and its verdict is PASS, it counts as one reviewer; dispatch one more on the small model. Otherwise dispatch two on the small model.
  - Big: two on the large model, as today.
  - Every dispatch names its model explicitly.
  - In other projects the skill measures size the same way; "code that runs" there means hooks, CI configuration and build or deploy scripts.
- **Single reviews** (not unattended): Method step 2 names the model by the same size rule.

## Left to the builder

- Where the blocked head is stored, and the header's exact format (one `Key: value` line each is enough).
- The wording of `.githooks/re-review.md`, keeping `review.md`'s data fence and verdict format.
- How `sync-config.py` renders the values into the skill (follow its existing generated-line pattern), and any `docs/settings.md` or README line the change makes stale.
- Binary files in the line count.
- Test cases, including each anti-goal: a big change on the large model, a `largePaths` file in a 5-line change, a rebased branch after a block (full review), and a pre-push pass for an older head not counted.
