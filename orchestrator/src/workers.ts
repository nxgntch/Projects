import { createAgent } from "langchain";
import * as z from "zod";
import { skillPrompt, type Step } from "./config.ts";
import { Plan, Review, type Deps } from "./graph.ts";
import { changes, makeTools, shell } from "./tools.ts";

const Brainstorm = z.object({
  question: z.string().nullable().describe("Your one next question for the user; null once the spec is ready"),
  topic: z.string().nullable().describe("A few words naming the spec, once it is ready"),
  spec: z.string().nullable().describe("The full design spec in markdown, once the answers settle the design"),
});

const system = (step: Step) =>
  "You are one step of an orchestrated workflow. The orchestrator asks the user, gets approvals, saves specs " +
  "and plans, and runs each task's verify command; skip instructions below about host tools, slash commands, " +
  `subagents, or files you are not asked to produce.\n\n${skillPrompt(step)}`;

const user = (content: string) => ({ messages: [{ role: "user", content }] });
const lastText = (r: { messages: { content: unknown }[] }) => String(r.messages.at(-1)?.content ?? "");

/** Model-backed steps: each is a LangChain agent whose system prompt is its skills from skills/. */
export function modelDeps(opts: { root: string; model: string; approve: (command: string) => Promise<boolean> }): Deps {
  const { model, root } = opts;
  const { readOnly, all } = makeTools(root, opts.approve);
  const brainstorm = createAgent({ model, tools: readOnly, systemPrompt: system("brainstorm"), responseFormat: Brainstorm });
  const plan = createAgent({ model, tools: readOnly, systemPrompt: system("plan"), responseFormat: Plan });
  const implement = createAgent({ model, tools: all, systemPrompt: system("implement") });
  const debug = createAgent({ model, tools: all, systemPrompt: system("debug") });
  const review = createAgent({ model, tools: readOnly, systemPrompt: system("review"), responseFormat: Review });

  return {
    root,
    shell: (command) => shell(root, command),
    brainstorm: async ({ request, answers, feedback }) =>
      (
        await brainstorm.invoke(
          user(
            `Request: ${request}\n\n` +
              answers.map((a) => `Q: ${a.question}\nA: ${a.answer}`).join("\n\n") +
              (feedback ? `\n\nThe user wants this changed in your last spec: ${feedback}` : ""),
          ),
        )
      ).structuredResponse,
    plan: async ({ spec, feedback }) =>
      (await plan.invoke(user(`Spec:\n${spec}` + (feedback ? `\n\nThe user wants this changed in your last plan: ${feedback}` : ""))))
        .structuredResponse,
    implement: async ({ plan, task }) =>
      lastText(
        await implement.invoke(
          user(`Plan:\n${plan.markdown}\n\nDo only this task: ${task.title}\n${task.brief}\n\nIt is done when this passes: ${task.verify}`),
        ),
      ),
    debug: async ({ task, failure }) =>
      lastText(await debug.invoke(user(`Task: ${task.title}\n${task.brief}\n\n\`${task.verify}\` fails:\n${failure}`))),
    review: async ({ plan }) => {
      const diff = await changes(root);
      const prompt = `Plan:\n${plan.markdown}\n\nChanges (diff, then git status; if the diff is cut, read the files git status lists):\n${diff.output}`;
      return (await review.invoke(user(prompt))).structuredResponse;
    },
  };
}
