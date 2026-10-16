# Integrating caveman (JuliusBrussee/caveman)

## Intent

The owner wants caveman integrated "like the other repos": in a way that makes
the agent's replies cheaper and faster to read, and that works with the
existing skills and the orchestrator instead of competing with them. They asked
for REA to be used for the analysis.

## What caveman is (analysis, 2026-10-16, caveman 4.0.1)

- **The core is one skill:** `skills/caveman/SKILL.md` (4,678 chars), a reply
  voice: answer first, no ceremony, short words, payload verbatim. Its rule 5
  keeps anything persisted (code, comments, commits, docs, memory files) in
  plain prose, so specs, plans, planning files and observations stay readable.
- **Everything else sits on runtimes this plugin can't ship:**
  - Four Node hooks (`src/hooks/`) inject the skill at session start and add a
    reminder every prompt, plus a statusline and a stats recorder.
  - `caveman-compress` is Python 3.10+ and calls the Anthropic API or the
    `claude` CLI.
  - Seven Engine skills (`caveman-setup`, `-discover`, `-learn`, `-manage`,
    `-optimize`, `-explore`, `-evidence-review`) drive a Go runtime.
  - `cavecrew` needs three Claude Code subagents in `agents/`.
- **Six work-pattern skills duplicate ours:** `investigate-first`
  (systematic-debugging), `lean-build`, `surgical-patch`, `safe-refactor`
  (ponytail), `verify-and-stop` (verification-before-completion); `migration`
  has no twin but is out of scope.
- **License:** Apache-2.0 since 3.0.0; files that were MIT before then stay
  available under MIT (`LICENSE-MIT`, `NOTICE`). Apache-2.0 §4 requires the
  license text, the relevant NOTICE lines and a statement of changes.
- **REA's part:** REA's own skill and this repo's AGENTS.md both say to skip
  REA for a complete source repository, and caveman is one. REA was used where
  it applies, on the JavaScript hook payload the plugin ships:
  `npx rea-agents@6.5.0 analyze-javascript-application caveman/src/hooks`
  (static, no execution) parsed 7 files with no failures. The hooks import only
  Node built-ins (`fs`, `os`, `path`; `child_process` in the mode tracker),
  load siblings through dynamic `require('./' + name)`, and import no network
  module. So the hooks need Node plus their sibling files and cannot be copied
  as bash or Python. Everything else was read as source.

## Constraints (this repo)

- Copy in only Markdown, bash or Python that passes the upstream-reach check;
  anything with its own runtime or network calls stays a separate plugin.
- Budgets now: session start 3,243 / 3,300 chars, descriptions 3,529 / 4,100.
  The contract can't grow; one more description (225 chars) fits.
- A bare `/command` in a doc must be a skill of this plugin or a host built-in.
- A `<plugin>:<skill>` mention whose skill name exists here must use this
  plugin's name, so docs can't write caveman's own `caveman:caveman`.

## Goals

1. Ship caveman's voice as `projects:caveman`, on demand in Claude Code, Codex
   and Cursor, with no hook and no change to the session-start injection.
2. Let it work with the other skills: it shortens only chat prose; any format
   another loaded skill requires (verification output, review findings,
   brainstorming questions, observation bodies) wins.
3. Measure, don't assume, whether it lowers orchestrator cost, with the
   existing baseline, and keep it there only if the numbers say so.

## Non-goals

- ultracave, megacave, caveman-commit, caveman-review, caveman-compress,
  caveman-help, caveman-stats, cavecrew and its agents, the Engine skills, the
  six work-pattern skills, the Node hooks and the statusline.
- Any savings percentage in our docs; caveman's own rule is to publish none
  without a committed reviewed benchmark.

## Anti-goals

- Caveman text in specs, plans, planning files, observations, commits or code
  comments.
- A second copy of a rule another skill owns, or a skill that competes with
  ponytail, systematic-debugging or verification-before-completion.
- Orchestrator changes that pass on cost but fail a hidden check.

## Design

1. **`skills/caveman/`**: caveman 4.0.1's `SKILL.md`, changed only where it
   names things this plugin doesn't ship:
   - the description says `/projects:caveman`;
   - the `/caveman ultra`, `/caveman wenyan` and hook-based status lines become
     one line: asked for status, say whether caveman is on and change nothing;
   - rule 5 drops its `/caveman-compress` exemption;
   - one added line: another loaded skill's required output format wins, and
     caveman shortens only the prose around it;
   - a credit line, like the other adapted skills, naming `LICENSE` (the
     Apache-2.0 text) and `NOTICE` (caveman's copyright line and the MIT
     notice), both copied into the skill folder.
2. **Config:** add `JuliusBrussee` to `checks.upstreamOwners`, the credit line
   to `checks.authorizedUpstream`, caveman to the plugin descriptions, bump
   `plugin.version` to 1.10.0, then run `scripts/sync-config.py`.
3. **README:** a Source row, a Skills row, and a short "Using it with caveman"
   section: for the voice in every session, add one line to the project's
   `CLAUDE.md` / `AGENTS.md` asking for `projects:caveman` (works in all three
   tools, no code); for compress, stats, cavecrew or the Engine, install the
   caveman plugin instead and turn `projects:caveman` off in `skillOverrides`,
   since that plugin's hooks already inject the voice.
4. **Repo map:** run `scripts/repo-map.py`, republish, commit
   `docs/repo-map.json`.
5. **Orchestrator experiment:** add `caveman/SKILL.md` to the `implement`,
   `debug` and `review` prompts in `orchestrator.prompts`; leave brainstorm
   (questions to the owner), plan (a persisted file) and observe (persisted
   files) alone. Run `orchestrator/baseline/run.sh` at least twice, compare
   with the "every hook off" table, and keep the change only if every hidden
   check passes and total cost at API prices drops. Record the result in the
   baseline README either way.

## Decided on the owner's behalf

- Voice only (goal 1), because it is the one part that fits the shipping
  rules and doesn't duplicate a skill.
- "Always on" is a documented `CLAUDE.md` / `AGENTS.md` line, not a hook or a
  new setting: session start has 57 chars of budget left, and the line works
  in Claude Code, Codex and Cursor alike.
- Steps 1–4 ship as one change; step 5 is a separate change because it spends
  the owner's Claude plan and may be reverted.

## Left to the builder

- The exact wording of the edited skill lines and the README section.
- Whether a check is worth adding to `tests/test-drift.sh` (AGENTS.md asks for
  one only for drift no existing check catches).
