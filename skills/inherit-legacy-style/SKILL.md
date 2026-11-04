---
name: inherit-legacy-style
description: "Use when onboarding an AI agent onto a hand-written legacy codebase, when worried AI-generated code will drift from its conventions, when asked to extract a project's unwritten coding rules, or on /projects:inherit-legacy-style: writes .ai-style-rules.md (golden files, naming rules, DONTs) and an optional CLAUDE.md reference."
allowed-tools: Read, Glob, Grep, Bash, Edit, Write, AskUserQuestion
---

# Inherit Legacy Style

Scan a legacy project for its implicit conventions along four meta-architecture dimensions, resolve conflicts with the user one at a time, and write the consensus to an enforceable `.ai-style-rules.md`, in any language or framework.

## Rules

1. Do NOT skip the scale measurement: sampling a 30-file project starves it; full-scanning a 5,000-file repo blows up.
2. Do NOT stack conflict questions: grilling is strictly one at a time.
3. Do NOT overwrite old rules in incremental mode: always append evolution logs.
4. Do NOT write the `CLAUDE.md` reference without asking: enforcement strength is the user's call.
5. Do NOT judge syntax or tech-stack quality: this skill aligns meta-architecture only.
6. Do NOT copy bugs from exemplar files: reuse structure, flag defects.
7. When in doubt about signal strength, lean toward asking.

## Method

Needs Git (recommended; without Git, incremental mode falls back to file timestamps) and read/write access to the project root (it writes `.ai-style-rules.md` and, if chosen, `CLAUDE.md`).

### Step 0: detect the mode

Silently check for `.ai-style-rules.md` at the project root: absent, run Branch A (first-time full scan); present, run Branch B (incremental sniff). Announce the mode in one line and proceed; never ask the user to pick.

### Branch A: first-time full scan

1. **Measure scale, pick a scanning tier:**

   ```bash
   git ls-files | grep -cE '\.(js|ts|jsx|tsx|vue|py|go|rs|java|kt|rb|php|cs|swift|c|cpp|h|sh|bash|ps1)$'
   ```

   Without Git, count with `find . -type f | grep -cE` and the same pattern. Extend the pattern with your stack's extensions.

   | Tier | Source files | Strategy |
   |---|---|---|
   | Small | ≲ 50 | Full close-read every source |
   | Medium | 50–500 | Infra layer = full read; business layer = sample 2–3 per dimension |
   | Large | ≳ 500 | Strict sampling + budget cap; `--stat` summary first, then targeted reads |

   Announce the scale tier in one line before scanning.

2. **Scan along 4 dimensions:**
   1. **File Anatomy:** in-file declaration order (imports → types → main logic → helpers → export).
   2. **State & Control Flow:** naming conventions for async state, pagination, flags.
   3. **Infrastructure:** where cross-cutting utils live (interceptors, formatters, middleware).
   4. **Error Handling:** try/catch vs global interceptor vs Result return; null-check habits.
3. **Apply signal-threshold noise reduction** before interrupting the user:
   - **Weak signal:** minority <5% AND count <10: auto-suppress; the majority wins and the minority goes to DONTs (an 843-vs-8 naming split resolves without asking).
   - **Strong signal:** a near-even split, or a semantic fork on a core dimension: grill it.
   - **Small-project exception:** with ≲50 sources, "3 vs 2" is NOT a majority: grill it.
4. **Resolve conflicts one at a time (grilling protocol).** For each strong-signal conflict, present exactly ONE question with 4 options:

   > Evidence: `pathA` uses style X, `pathB` uses style Y
   > WARNING: Risk: mixing both fractures the project style
   > Choose: `1` follow X  `2` follow Y  `3` this is evolution, update rules  `4` I have a new rule

   Suspend until the user answers, then go to the next conflict.
5. **Generate `.ai-style-rules.md`**, its header holding the HEAD commit (the fingerprint Branch B diffs from) and the scale tier, with three mandatory sections:
   - **[Golden Files]:** real exemplar paths, annotated with what they demonstrate;
   - **[Naming & State-Control Rules]:** concrete, checkable conventions;
   - **[DONTs]:** anti-patterns that must not propagate.
6. **Ask the user for enforcement strength** (use `AskUserQuestion`):
   1. **Soft hook (recommended):** write an `@.ai-style-rules.md` reference into the project's `CLAUDE.md`.
   2. **No hook:** keep the rules file; the user references it by hand.

### Branch B: incremental sniff

1. Read the existing `.ai-style-rules.md`; if it has a commit fingerprint, run `git diff <last_hash> HEAD --stat` to pinpoint the delta.
2. Read recent Git changes (`git log -3 --stat`), then inspect suspect files on demand.
3. For oversized diffs (hundreds of files or more): `--stat` summary only, plus a sample of the largest changes.
4. Compare the new code against the recorded rules; conflicts go through the grilling protocol.
5. Append an evolution log at the end of `.ai-style-rules.md`; never overwrite old rules.

### Per-turn enforcement

When `.ai-style-rules.md` is in context (loaded through `CLAUDE.md`), every code-writing task opens with a compliance declaration in the reasoning naming the exemplar being followed and the DONTs being avoided.

### Examples

1. **First-time onboarding.** "Help me onboard AI to this older codebase without changing its style." Run Branch A: measure scale, scan the 4 dimensions, grill conflicts, generate `.ai-style-rules.md`, offer hook strength (soft or none).
2. **Incremental update after team changes.** "We added a new module; keep existing style rules intact." Run Branch B: compare Git deltas to the recorded rules, grill any new conflicts, append the evolution log without overwriting.
3. **Enforcing DONTs via CLAUDE.md.** "Make sure all new code stays consistent with the project's rules." With the soft hook installed, `.ai-style-rules.md` loads every session, and every code-writing task opens with the compliance declaration, reusing exemplar patterns and avoiding DONTs.

Related skills: init initializes a new `CLAUDE.md` with codebase documentation; code-review reviews diffs for correctness and style issues; simplify reviews code for reuse and simplification opportunities.

## Check

- `.ai-style-rules.md` at the project root, its header holding the commit fingerprint and the scale tier.
- Its three mandatory sections: [Golden Files], [Naming & State-Control Rules], [DONTs].
- Each incremental run appended as a `### [YYYY-MM-DD] Style Evolution Log` entry, old rules untouched.
- `CLAUDE.md` holds the `@.ai-style-rules.md` reference only if the user chose the soft hook.

## Files

- `LICENSE`: the upstream license named in the credit below.

Adapted from inherit-legacy-style, a community skill in ECC 2.2.3 (affaan-m/ECC), MIT licensed (see LICENSE); the hard-hook option cut and shell files added to the file count.
