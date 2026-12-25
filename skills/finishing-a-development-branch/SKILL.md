---
name: finishing-a-development-branch
description: Use when implementation is complete, all tests pass, and you need to decide how to integrate the work
---

# Finishing a Development Branch

**Core principle:** Verify tests → Detect environment → Present options → Execute choice → Clean up.

## Rules

1. **If tests fail**, report the failures and stop — the menu comes after a green suite.
2. Confirm the base branch before merging: merging into the wrong base is expensive to undo.
3. Present exactly the menu in Step 4; never add options or offer discard. Wait for the answer; the integration decision is your human partner's.
4. A rejected push means the remote moved: investigate; force-push only on your human partner's explicit request. Before new work on a branch whose pull request merged, run `git ls-remote origin refs/heads/<branch>`. If it prints nothing (the host deleted it), restart from the base branch, run `git fetch --prune` and push normally. If it is still there, ask before any force-push, and never merge the old head in to avoid one.
5. Discard only on an explicit request to throw the work away, and only after the typed confirmation `discard`.
6. Clean up only a worktree projects:using-git-worktrees created (Step 6). Never clean up any other worktree, however stale it looks.
7. If worktree removal is refused, never `--force` on your own initiative.

## Method

### Step 1: Verify tests

Run the project's full test suite (`npm test` / `cargo test` / `pytest` / `go test ./...`) on the tree you are about to integrate — an earlier green run only proves the tree it ran on.

**If tests fail**, report:

```
Tests failing (<N> failures). Must fix before completing:

[Show failures]
```

**If tests pass:** continue to Step 2.

### Step 2: Detect environment

```bash
GIT_DIR=$(cd "$(git rev-parse --git-dir)" 2>/dev/null && pwd -P)
GIT_COMMON=$(cd "$(git rev-parse --git-common-dir)" 2>/dev/null && pwd -P)
WORKTREE_PATH=$(git rev-parse --show-toplevel)
# Capture now and keep the printed lines: Step 5 leaves the workspace before Step 6 needs them, and each Bash call is a new shell
printf 'GIT_DIR=%s\nGIT_COMMON=%s\nWORKTREE_PATH=%s\nBRANCH=%s\n' "$GIT_DIR" "$GIT_COMMON" "$WORKTREE_PATH" "$(git branch --show-current)"
```

This determines which menu to show and how cleanup works:

| State | Menu | Cleanup |
|-------|------|---------|
| `GIT_DIR == GIT_COMMON` (normal repo) | Standard 3 options | No worktree to clean up |
| `GIT_DIR != GIT_COMMON`, named branch | Standard 3 options | Provenance-based (see Step 6) |
| `GIT_DIR != GIT_COMMON`, detached HEAD | Reduced 2 options (no merge) | Externally managed — leave in place |

### Step 3: Determine base branch

The base branch is whatever this work forked from — usually named in the
plan, the conversation, or the branch's upstream. If it is not already
known, ask: "This branch split from <your best guess> - is that correct?"
Confirm before merging (Rule 2).

### Step 4: Present options

**Normal repo and named-branch worktree — present exactly these 3 options:**

```
Implementation complete. What would you like to do?

1. Merge back to <base-branch> locally
2. Push and create a Pull Request
3. Keep the branch as-is (I'll handle it later)

Which option?
```

**Detached HEAD — present exactly these 2 options:**

```
Implementation complete. You're on a detached HEAD (externally managed workspace).

1. Push as new branch and create a Pull Request
2. Keep as-is (I'll handle it later)

Which option?
```

Present exactly this menu and wait (Rule 3).

### Step 5: Execute choice

**Option 1: Merge locally**

```bash
MAIN_ROOT=$(git -C "$(git rev-parse --git-common-dir)/.." rev-parse --show-toplevel)
cd "$MAIN_ROOT"

git checkout <base-branch>
git pull   # only when the base has an upstream
git merge <feature-branch>

<test command>
```

With a bare repo or a separate git dir, `MAIN_ROOT` is not a checkout: merge from a worktree that has the base checked out.

If tests fail on the merged result: stop, leave the worktree and branch in
place, and investigate — nothing has been pushed, so the merge is local
and recoverable.

Once the merged result is green: clean up the worktree (Step 6), then
delete the branch (skip this only when Step 6 left a worktree in place: git refuses to delete a branch a worktree has checked out):

```bash
git branch -d <feature-branch>
```

**Option 2: Push and create PR**

```bash
git push -u origin <feature-branch>
# From a detached HEAD, name the new branch on the remote:
# git push origin HEAD:refs/heads/<new-branch>
```

Then create the pull/merge request against <base-branch> with the forge's
tooling — its CLI if one is available, or the creation URL most forges
print when you push — following the repo's PR template and conventions if
present, and report the URL to your human partner.

A rejected push: see Rule 4.

Keep the worktree — your human partner iterates on PR feedback there.

**Option 3: Keep as-is**

Report: "Keeping branch <name>. Worktree preserved at <path>."

**If your human partner asks to discard the work**

Confirm first:

```
This will permanently delete:
- Branch <name>
- All commits: <commit-list>
- Worktree at <path>

Type 'discard' to confirm.
```

Wait for that exact confirmation. When it arrives:

```bash
MAIN_ROOT=$(git -C "$(git rev-parse --git-common-dir)/.." rev-parse --show-toplevel)
cd "$MAIN_ROOT"
```

Then clean up the worktree (Step 6), switch off the branch (`git branch -D` refuses a checked-out branch), and force-delete it (skip this only when Step 6 left a worktree in place: that one keeps its branch until the host's exit tool removes it):

```bash
git checkout <base-branch>   # only when the main checkout is on <feature-branch>; else leave its branch alone
git branch -D <feature-branch>
```

### Step 6: Clean up the workspace

**Runs only after a local merge (Option 1 of the 3-option menu) and confirmed discards** (Options 2 and 3 always
preserve the worktree), from the main repo root, using the
`GIT_DIR`/`GIT_COMMON`/`WORKTREE_PATH` values Step 2 printed: write them out literally (replace `<WORKTREE_PATH>` below with the printed path), since a new shell has none of them.

**If `GIT_DIR == GIT_COMMON`:** Normal repo, no worktree to clean up. Done.

**If `WORKTREE_PATH` is under the repo root's `.worktrees/` or `worktrees/` (not a host's, such as `.claude/worktrees/`), or the worktree
directory your instructions declare:** projects:using-git-worktrees
created this worktree — we own cleanup (Rule 6):

Before removing, list what exists nowhere else — `git worktree remove` deletes ignored files (such as `.planning/`) without refusing:

```bash
git -C "<WORKTREE_PATH>" status --porcelain --ignored
```

**If anything is listed, or removal is refused** (`contains modified or untracked files`): the
worktree holds files that exist nowhere else — uncommitted plans, notes,
or scratch work. Show your human partner what is at stake and ask (Rule 7):

```
Worktree removal paused — these files were never committed:

<file list>

1. Commit them to <branch> before cleanup
2. Move them into <main repo root>
3. Delete them (unrecoverable)

Which?
```

Carry out the choice, then remove the worktree:

```bash
git worktree remove "<WORKTREE_PATH>"
git worktree prune  # Self-healing: clean up any stale registrations
```

**Otherwise:** The host environment owns this workspace — leave it in
place. If your platform provides a workspace-exit tool, use it.

## Check

The suite ran green on the tree you integrated; your human partner chose from the exact menu; the chosen option ran to its end (a merged result green before branch deletion, a PR URL reported, or the keep report), and cleanup ran only where Step 6 says it runs.

## Red flags

| Thought | Reality |
|---------|---------|
| "They obviously want it merged" / "The base is obviously main" | Integration and base are your human partner's call. Confirm the base, present the menu, wait. |
| "They seem done — I'll offer to discard it" | Discard happens only when your human partner asks for it in so many words. |
| "'Yeah, get rid of it' counts as confirmation" | Only the typed word `discard` authorizes deletion. |
| "Removal didn't refuse, so nothing is lost" | `git worktree remove` deletes ignored files (plans, ledgers) silently; list them first (Step 6). |
| "Removal refused — `--force` is just finishing the cleanup" | The refused files exist only in that worktree. Show your human partner and ask. |
| "The merged-result failure is probably flaky" | A failing merged result stops everything. Branch and worktree stay put while you investigate. |
