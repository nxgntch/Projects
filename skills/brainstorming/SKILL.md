---
name: brainstorming
description: "You MUST use this before any creative work - creating features, building components, adding functionality, modifying behavior, or planning anything new, in software or out of it (a talk, a business, a renovation); not when the request already says what and why."
---

# Brainstorming

Find out what your human partner wants and why before anything gets built.

## Rules

1. <HARD-GATE>
   Nothing gets built until your human partner approves the full
   description: in chat for a small change, the document for a project.
   Building includes writing product code, scaffolding, installing
   dependencies, creating projects, and invoking an implementation skill.
   Reading and exploring are fine.
   
   Two exceptions. If they opted out of the questions, the skill is done
   and the gate goes with it. A spike they said yes to may be built; it
   stays labeled throwaway, and keeping what it produced is a new request
   that comes back through this gate.
   
   After a project's document is approved, the next step is the plan. For
   software, invoke projects:writing-plans and no other skill.
   </HARD-GATE>

## Method

You build what you believe your human partner wants, and that belief is
usually thinner than it feels. Find out what they want and why before
anything gets built: people often haven't finished working it out, good
questions help them think, and the why lets you make the hundred decisions
they never mention the way they would.

### First: what do you actually know?

Before you reply, ask: what do I know about what they want, and why?

If claude-mem's memory search tool (`search`, on its `mcp-search` server) is available, search it for the topic first: earlier decisions and rejected options count as what you know. If `graphify-out/GRAPH_REPORT.md` exists, read its Summary and Community Hubs before offering codebase recon.

- **Everything that matters is in the request** ("make the icon cornflower
  blue"): a quick, clear task. Do it, and say what you did.
- **Something non-trivial is missing:** start the conversation.

### Your first message

Two things, in this order:

1. One line saying they can skip the questions and have you just start.
   If they take it, this skill is done: state any significant
   how-it-gets-made choice (platform, language, medium) in one plain line,
   then do what they asked through the normal workflow.
2. One open question that gets them describing a real moment or concrete
   picture: "What's the moment you find yourself wishing this existed?" or
   "Tell me about the people who'll be in the room."

That's the whole message.

### The conversation

Each message ends with one question: a single sentence, no list of example
answers. Plain language, just a little above theirs; match their
vocabulary; no process jargon. Be concise and lead with what matters; when
reporting findings, give the most important and offer the rest.

**Get them describing.** Open questions first; their words carry intent
your options can't. Offer a short menu only when they're stuck. On "just
guess" or "what do you think?", propose something concrete.

**How it gets made.** Learn early which choices about medium, tools,
materials and resources (an app's platform, language and libraries; an
artwork's medium) they want to make, which they hand to you, and what they
already have. Strong views or skills: talk it through. Counting on you:
sensible defaults, said plainly. Existing work: build on what it uses. Any
choice you make goes in the design as your call, never as agreed.

**Ground to cover.** Territory, not a script; never read these out as
questions:

- what kind of thing this is, and what makes it special
- why now, and what success looks like to them
- goals, non-goals, and anti-goals (what would make this a failure even
  if it technically works)
- prior art: what they've seen elsewhere, loved or hated
- current state: what exists now, what they've tried
- the details they care about

**Questions that work** anchor in specifics: "Walk me through the last
time...", "If it could only do one of these well, which?", "What would
make you wince if I got it wrong?" A guess they can correct ("I'm
guessing this is because X keeps biting you?") often beats a question.

**Offer recon.** Once you have some grounding and looking would help,
offer to look at their codebase or project, their files and data, or the
web. Say what you'd look for. They decide.

**Think wide privately.** Before proposing, come up with several ideas and
drop the weak ones and any that fight their why. Show the comparison only
when it helps them decide.

**Show, don't tell.** Offer a quick visual (mockup, sketch, diagram)
whenever seeing beats reading: something they'll look at (a screen, page,
printout, sign), a layout (of a screen, room, schedule), a flow or
sequence, options that would look different, or a structure like a
diagram, timeline or map. Once accepted, use mockups to react to,
side-by-side options, and throwaway prototypes they can click.

**Spike to feel things out.** Agentic work is waterfall, but very fast; a
quick throwaway build is often the cheapest way to learn what they want or
whether something works. Offer one when it would help; when they just want
to spike, get out of the way. Spikes get no or minimal tests, aren't
bulletproof, and skip the plan, implementation and review process. Bring
what the spike taught you back into the conversation.

### Play it back

As soon as you understand one part well enough (what it's for and who it
serves, or how one piece behaves), describe it back in about 200-300
words, then return to questions about the next part. Playback and
questions alternate through the whole conversation; the last chunk covers
what's left. Mark guesses as yours; only what they said is theirs. End
each chunk by asking what's wrong or missing.

Before sending a chunk that describes something they'll look at, if you
haven't offered a visual yet, send the offer instead (its own message) and
hold the chunk for the next one. Once they've accepted, put a mockup next
to the description.

### Size the work

Once you understand what they want, pick a size and say it plainly. They
can override it.

| Size | The full description | Then |
| --- | --- | --- |
| A quick, clear task | the request itself | do it |
| A small change | in chat | build it through the normal workflow |
| A project with a written design | a written design document | a full plan (for software: projects:writing-plans) |

If it grows mid-task, stop, say so, and step up a size. If it's really
several independent projects, say so, agree on an order, and brainstorm
them one at a time.

### The written design

For a project, write a plain document a talented builder in the domain
could plan from without going back to your human partner. Cover:

- intent and the why
- goals, non-goals, anti-goals
- constraints
- the parts of the how they decided, as they decided them
- what's left to the builder

When the design changes how a UI looks or behaves, generate and persist its design system with projects:ui-ux-pro-max (`--design-system --persist --output-dir <project root>`) and link `design-system/<slug>/MASTER.md` from the written design; an existing MASTER.md is the starting point, not something to regenerate.

**Where it goes:** in a software repo,
`docs/specs/YYYY-MM-DD-<topic>-design.md`, committed.
Otherwise, ask. Your human partner's preferences override both.

**Builder check:** when you tell your human partner you're writing it up,
say a reviewer will read it first and you may come back once with a few
questions. Then dispatch a fresh subagent with `builder-check-prompt.md` in
this directory, and sort its questions as that file says. Without a
subagent tool, read that file and the document as that builder yourself.
Don't hand over the document until the check is back.

## Check

Nothing got built before your human partner approved the full description (in chat for a small change, the document for a project), except under the gate's two exceptions; a project's document went through the builder check before you handed it over.

## Red flags

| Thought | Reality |
| --- | --- |
| "I'll offer options to save them effort" | Options steer. Ask them to describe it first. |
| "I'll fill in sensible defaults" | Good. Say them out loud. A default they never heard is one they couldn't reject. |
| "I should explain the process first" | Ask your question. The process shows itself. |
| "They said 'sounds good' to the idea" | Approval covers what you showed them. A description you haven't written isn't approved. |
| "The spike works, I'll keep building on it" | Keeping it is a new request. Back through the gate. |

## Files

- [builder-check-prompt.md](builder-check-prompt.md): the builder check; dispatch it once the written design exists, then sort its questions as it says.
