---
name: using-git-worktrees
description: Use when starting feature work that needs isolation from the current workspace, or before executing implementation plans
---

# Using Git Worktrees

Ensure work happens in an isolated workspace: detect existing isolation first, then use your platform's native worktree tool, then fall back to git worktrees.

## Rules

1. **Before creating anything, check if you are already in an isolated workspace** — always, even when you are "obviously" not; harness-created isolation and submodules both fool eyeballing.
2. If you have a native worktree tool, use it: `git worktree add` when a native tool exists is the #1 mistake — it creates phantom state your harness can't see or manage.
3. **In the git worktree fallback (1b), MUST verify a project-local worktree directory is ignored before creating the worktree.** If NOT ignored: add it to .gitignore and commit that first, or the worktree contents get committed into the repo.
4. Honor a worktree preference already declared in your instructions without asking. Otherwise ask for consent before creating a worktree.
5. **If baseline tests fail:** report failures and ask whether to proceed or investigate — a dirty baseline makes every later failure ambiguous, and proceeding past it is your human partner's call.
6. Never fight the harness.

## Method

**Announce at start:** "I'm using the using-git-worktrees skill to set up an isolated workspace."

### Step 0: Detect existing isolation

```bash
GIT_DIR=$(cd "$(git rev-parse --git-dir)" 2>/dev/null && pwd -P)
GIT_COMMON=$(cd "$(git rev-parse --git-common-dir)" 2>/dev/null && pwd -P)
BRANCH=$(git branch --show-current)
```

**Submodule guard:** `GIT_DIR != GIT_COMMON` is also true inside git submodules. Before concluding "already in a worktree," verify you are not in a submodule:

```bash
# If this returns a path, you're in a submodule, not a worktree — treat as normal repo
git rev-parse --show-superproject-working-tree 2>/dev/null
```

**If `GIT_DIR != GIT_COMMON` (and not a submodule):** You are already in a linked worktree. Skip to Step 2 (Project Setup). Do NOT create another worktree.

Report with branch state:
- On a branch: "Already in isolated workspace at `<path>` on branch `<name>`."
- Detached HEAD: "Already in isolated workspace at `<path>` (detached HEAD, externally managed). Branch creation needed at finish time."

**If `GIT_DIR == GIT_COMMON` (or in a submodule):** You are in a normal repo checkout. Without a declared preference, ask:

> "Would you like me to set up an isolated worktree? It protects your current branch from changes."

If the user declines, work in place and skip to Step 2.

### Step 1: Create isolated workspace

**1a. Native worktree tools (preferred).** If you have a way to create a worktree — a tool with a name like `EnterWorktree`, `WorktreeCreate`, a `/worktree` command, or a `--worktree` flag — use it and skip to Step 2. It owns placement, branching, and cleanup.

**1b. Git worktree fallback.** Only when no native worktree tool is available. Pick the directory in this order:

1. A worktree directory declared in your instructions — use it without asking.
2. An existing project-local directory (`ls -d .worktrees worktrees 2>/dev/null`); if both exist, `.worktrees` wins.
3. Otherwise `.worktrees/` at the project root.

Safety verification (project-local directories only):

```bash
git check-ignore -q .worktrees 2>/dev/null || git check-ignore -q worktrees 2>/dev/null
```

Create the worktree:

```bash
# Determine path based on chosen location
path="$LOCATION/$BRANCH_NAME"

git worktree add "$path" -b "$BRANCH_NAME"
cd "$path"
```

**Sandbox fallback:** If `git worktree add` fails with a permission error (sandbox denial), tell the user the sandbox blocked worktree creation and you're working in the current directory instead. Then run setup and baseline tests in place.

### Step 2: Project setup

Install dependencies for each manifest present: `package.json` → `npm install`; `Cargo.toml` → `cargo build`; `requirements.txt` → `pip install -r requirements.txt`; `pyproject.toml` → `poetry install` with a `poetry.lock`, `uv sync` with a `uv.lock`, else `pip install -e .`; `go.mod` → `go mod download`. No manifest → skip. Install into each worktree; never link a dependency folder from another checkout: a clean install (`npm ci`) deletes through the link, and an ignore pattern like `node_modules/` does not match a link.

### Step 3: Verify clean baseline

Run tests to ensure workspace starts clean:

```bash
# Use project-appropriate command
npm test / cargo test / pytest / go test ./...
```

## Check

Baseline tests pass and you report the block below; or they failed, you reported the failures, and your human partner chose whether to proceed or investigate. When ready:

```
Worktree ready at <full-path>
Tests passing (<N> tests, 0 failures)
Ready to implement <feature-name>
```

## Red flags

| Thought | Reality |
|---------|---------|
| "I'm obviously not in a worktree — no need to check" | Run Step 0. The detection commands settle it. |
| "`git worktree add` is quicker than hunting for a native tool" | Bypassing a native tool creates phantom state your harness can't see or manage. |
| "The worktree directory is surely ignored already" | Run `git check-ignore`. An unignored worktree directory commits the whole tree into the repo. |
