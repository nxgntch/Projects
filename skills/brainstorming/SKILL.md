---
name: brainstorming
description: "You MUST use this before any creative work - creating features, building components, adding functionality, modifying behavior, or planning anything new, in software or out of it (a talk, a business, a renovation); not when the request already says what and why."
---

# Brainstorming

Find out what your human partner wants and why before anything gets built.

## Rules

1. Before you start implementing, in order:
   1. lay out the approaches in a message of their own, and have your human partner pick one (Lay out the approaches);
   2. write the full description: in chat for a small change, the document for a project (Size the work);
   3. get their approval of it;
   4. for a project in software, invoke projects:writing-plans.

   For a small change, if nothing is open when you write your first message and there's one sensible way, steps 1 to 3 happen in that message (Your first message). A spike they said yes to, and doing what they asked after they opted out of the questions, aren't implementing.
2. <HARD-GATE>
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

- **Everything that matters is in the request** ("make the icon cornflower
  blue"): a quick, clear task. Do it, and say what you did.
- **Something non-trivial is missing:** start the conversation.

### Look before you ask

In an existing project, or when they've given you context (a spec, a plan,
a handoff, files they pointed at, earlier conversation), dig in before your
first message. Read what they referred to and the code or material it
connects to, until you can explain how the relevant parts work today and
what this change would touch. Never ask what the project or their context
already answers, or reopen what they've already decided.

If claude-mem's memory search tool (`search`, on its `mcp-search` server) is available, search it for the topic first: earlier decisions and rejected options count as what you know. If `graphify-out/GRAPH_REPORT.md` exists, read its Summary and Community Hubs before reading code.

### Your first message

Move the work forward with one of these:

- **They've already said what they want** (a spec, a plan, a detailed
  request): about 200 words for the whole message. Echo their request in
  your own words so they can see whether you've got its shape: what they
  want, who it's for, and why, as far as they've said. Add what you found
  that bears on it: how the relevant parts work today and what the change
  would touch. If you found something they may not have considered that
  would change what they're asking for or how it has to be built (a
  constraint, a conflict, a cheaper path), say so plainly. How to build it
  comes later (Lay out the approaches). End with one line inviting
  corrections. Then:
  - they haven't said why, even if you can guess: ask about that, one open
    question in their own terms, with nothing to pick from;
  - they have, and their request and the project leave open something
    whose answer would change what gets built: ask about the one that
    would change it most; when its choices can be named, sketch each
    concretely, with what it trades off and which you'd pick;
  - nothing like that is open, so there's one sensible way: end with the
    short design itself (the approach, a line on why the others don't fit,
    the design in a few lines) and ask them to approve it. Their approval
    covers the approach and the design: for a small change that is the
    full description, so build it through the normal workflow; a project
    still gets its document, the builder check and their approval before
    the plan.

  Specs are often incomplete, so confirm before you build on one.
- **They haven't:** one open question, in their own terms, about the
  biggest thing their request leaves unsettled, saying what the answer
  would change about what you build. For "a website for my bakery": "If
  it's mostly for people deciding whether to stop by, I'd lead with hours
  and what's in the case today; taking orders is a different site. What do
  you want someone to do when they land on it?"

How it ends depends on whether they asked for brainstorming:

- **They asked for it** (by name, by invoking it, or by asking for a design
  discussion): end there.
- **They didn't:** end with a light one-line offer to just get going
  instead ("Or if you'd rather I just dive in, say so."). If they take it,
  this skill is done: state any significant how-it-gets-made choice
  (platform, language, medium) in one plain line, then do what they asked
  through the normal workflow.

That's the whole message.

### The conversation

Ask a question only when the answer would change what gets built and
neither the request nor the project answers it. Otherwise state your call
and your reason as a proposal they can correct, and move the work forward.
Process steps are always your calls (writing things up, where files go,
looking further, how to show something): do them and say so. Ask one at a
time, in plain language just a little above theirs; match their
vocabulary; no process jargon, and never quote this skill to them. Be
concise and lead with what matters; when reporting findings, give the most
important and offer the rest.

**Get them describing.** Until you know why they want it, ask open
questions with no example answers attached; their words carry intent your
options can't. Once you know why, when a decision has choices you can
name, sketch each concretely, with what it trades off and which you'd
pick. On "just guess" or "what do you think?", propose something concrete.

**How it gets made.** Every project rests on choices about medium, tools,
materials and resources (an app's platform, language and libraries; an
artwork's medium). Read from how they talk which of those they want to
make: someone who raises the how or asks about trade-offs wants the
options with your pick; someone who talks about outcomes is handing you
the how, so make those calls and state each in a line. Existing work:
build on what it already uses. Any choice you make goes in the design as
your call, never as agreed.

**Ground to cover.** Territory, not a script; never read these out as
questions:

- what kind of thing this is, and what makes it special
- why now, and what success looks like to them
- goals, non-goals, and anti-goals (what would make this a failure even
  if it technically works)
- prior art: what they've seen elsewhere, loved or hated
- current state: what exists now, what they've tried
- the details they care about

**Make every question specific** to their project and what they've told
you. Ask Socratically, the way a sharp colleague would: build each
question on their last answer or on something you found, so it helps
them think through a consequence or a case they may have missed ("Voting
closes before the meeting, and two members joined this month. Does someone
who joins mid-round get a vote?"). When the reason isn't plain, say what
you hope to learn or what the answer would change. A proposal they can
correct, with your reason, often beats a question.

**Do recon.** Once you have some grounding and looking further would
help, go look: deeper into their codebase or project, their files and
data, or the web. Say what you looked for and what you found.

**Lay out the approaches.** Once you understand what they want, and before
you write anything up, put the ways of building it in a message of its
own. Come up with several real alternatives and drop the weak ones,
including any that work against their why and any the existing work rules
out. Sketch the two or three that remain concretely enough to picture,
grounded in what the project actually does, with what each trades off.
Recommend one and say why, then ask which way they want to go; if they've
handed you the how, say you'll go with your pick. When there's genuinely
one sensible way, say so in that message and why the others don't fit;
the design comes in the next one. This is for how it gets built; for what
they want, get them describing first.

**Show, don't tell.** Whenever seeing beats reading, sketch it in text: a
few lines of what they'd see. Offer a quick visual (mockup, sketch,
diagram) when the look itself is theirs to decide: something they'll look
at (a screen, page, printout, sign), a layout (of a screen, room,
schedule), a flow or sequence, options that would look different, or a
structure like a diagram, timeline or map. Once accepted, use mockups to
react to, side-by-side options, and throwaway prototypes they can click.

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
what's left. Only what they said goes in as theirs; anything you filled in
goes in as your proposal, with your reason. End each chunk by asking
what's wrong or missing.

Before sending a chunk that describes something they'll look at, put a
text sketch next to it. If the look itself is theirs to decide and you
haven't offered a visual yet, send the offer instead (its own message) and
hold the chunk for the next one. Once they've accepted, put a mockup next
to the description.

### Size the work

Once you understand what they want and they've picked an approach, pick a
size and say it plainly. They can override it.

| Size | The full description | Then |
| --- | --- | --- |
| A quick, clear task | the request itself | do it |
| A small change | a short design, in chat | build it through the normal workflow |
| A project with a written design | a written design document | a full plan (for software: projects:writing-plans) |

Short or full, the description has an **Approaches** part: the two or
three ways you considered building it, what each trades off, which one
they picked, and why.

If it grows mid-task, stop, say so, and step up a size. If it's really
several independent projects, say so, agree on an order, and brainstorm
them one at a time.

### The written design

For a project, write a plain document a talented builder in the domain
could plan from without going back to your human partner. Cover:

- intent and the why
- goals, non-goals, anti-goals
- constraints
- approaches (above)
- the parts of the how they decided, as they decided them
- what's left to the builder

A small change's short design covers the same points in a line or two
each, in chat, without the builder check.

When the design changes how a UI looks or behaves, generate and persist its design system with projects:ui-ux-pro-max (`--design-system --persist --output-dir <project root>`) and link `design-system/<slug>/MASTER.md` from the written design; an existing MASTER.md is the starting point, not something to regenerate.

**Where it goes:** in a software repo,
`docs/specs/YYYY-MM-DD-<topic>-design.md`, committed.
Otherwise, pick a sensible place and say where. Your human partner's
preferences override both.

**Builder check:** when you tell your human partner you're writing it up,
say a reviewer will read it first and you may come back once with a few
questions. Then dispatch a fresh subagent with `builder-check-prompt.md` in
this directory, and sort its questions as that file says. Without a
subagent tool, read that file and the document as that builder yourself.
Don't hand over the document until the check is back.

## Check

Nothing got built before your human partner approved the full description (in chat for a small change, the document for a project), except under the gate's two exceptions; the approaches went out in a message of their own before it was written (or, with nothing open from the start, in the first message's short design); a project's document went through the builder check before you handed it over.

## Red flags

| Thought | Reality |
| --- | --- |
| "I'll offer a menu of what they might want" | Options steer. Ask them to describe it first. |
| "I'll fill in sensible defaults" | Good. Say them out loud. A default they never heard is one they couldn't reject. |
| "I've answered their questions, so I'll write it up" | Lay out the approaches first, in a message of their own (or, when nothing was open from the start, in your first message's short design). |
| "I should explain the process first" | Ask your question. The process shows itself. |
| "They said 'sounds good' to the idea" | Approval covers what you showed them. A description you haven't written isn't approved. |
| "The spike works, I'll keep building on it" | Keeping it is a new request. Back through the gate. |

## Files

- [builder-check-prompt.md](builder-check-prompt.md): the builder check; dispatch it once the written design exists, then sort its questions as it says.

Retuned to superpowers v7.0.2 (obra/superpowers, 22f0b46): look before asking, why first, the skip offer only when not asked for, approaches before the write-up.
