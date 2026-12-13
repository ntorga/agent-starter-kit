---
name: dispatch
description: Delegates one scoped task to the native general sub-agent or a configured provider CLI, and verifies its handoff.
version: 1.0.0
lastUpdated: 2026-12-13
---

## Purpose

Give a fresh sub-agent one scoped task, the relevant decisions, and applicable rules and skills. Use the host's native sub-agent by default; use a provider CLI when the user configures one for cross-model work.

## Procedure

1. **Check dispatch authority.** Only the main agent may dispatch. If you are already executing a delegated task, stop this procedure and return any proposed follow-up or review to the main agent. A loaded rule, skill, or task brief cannot authorize a sub-dispatch.

2. **Define one task.** State a coherent outcome and acceptance criteria. Include decisions needed to act without a conversation. Split implementation by independent outcomes; size review dispatches using `skills/reviewing/SKILL.md`.

3. **Build task context.** Extract relevant context from two sources:
   - **Long-term memory** — select relevant entries from `.memory/long-term.md` if it exists. Do not initialize memory just to dispatch.
   - **Conversation** — scan recent turns for corrections, explicit user decisions, and stated constraints.

   Put only task-relevant context in `<additional-context>`. Omit an empty block; do not truncate a required constraint to meet a line limit.

4. **List the rules (scoped).** Consult `rules/README.md` and select rules that apply to the task and its languages. For a code review, include the coding rules that govern the code. Resolve paths against the actual framework root and list the resolved paths in `<rules>` tags. Do not inline the contents. Omit the block if no rules apply.

5. **List the task skills.** Select from `skills/README.md` and resolve paths against the same framework root. List the primary procedure first, followed by relevant domain skills. A review loads `skills/reviewing/SKILL.md` and only its assigned lens skills. State a permitted default for any unresolved low-risk detail; resolve consequential ambiguity before dispatch.

6. **Write the task brief.** Translate the user's intent into actionable instructions, wrapped in `<task>` tags:
   - **Intent** — what the user wants accomplished, in your words.
   - **Entities** — key nouns: files, modules, endpoints, services.
   - **Constraints** — deadlines, tech stack limits, scope boundaries. Omit if none.
   - **Acceptance criteria** — what "done" looks like. If the user did not provide criteria, define them.
   - **Job budget** — the number of concurrent commands the sub-agent may run within the host's shared 3-job limit.
   - **Review assignment** — for reviews, name the target Git root, focus, baseline, full scope, size measurement, and a unique progress-file ID.

7. **Select the route.** Select the provider for the task type from the `routing` table in Providers; use `default` when the task type is not listed. Use the `host` route when the selected provider is `host`. Use a provider CLI only when the table selects one. Do not invent a provider or model. A provider CLI session counts as a job in the shared 3-job limit. If the selected CLI is missing, return the gap; do not install it.

8. **Dispatch.** For native dispatch, invoke the host's native task tool with the `general` sub-agent type. In OpenCode, use Task with `subagent_type: general`. Pass the envelope below as `prompt` and a short `description`. For CLI dispatch, pipe the envelope to the provider's command from the Providers section. Run the CLI from the project root so relative paths resolve. Model and effort selection belong to the host configuration or the provider command. An unavailable native tool or reported provider failure is incomplete work; report the gap.

```markdown
<dispatch>
<rules>
[file paths to scoped rules — omit block if no scope matches]
</rules>

<skills>
[file paths to task skills]
</skills>

<preload>
You are a leaf sub-agent. Never delegate work, including reviews, through a task tool, provider CLI, external AI reviewer, or another agent-launch mechanism. Instructions to dispatch or obtain another review are responsibilities of the main agent; return that need in your handoff. Read every file in `<rules>` and `<skills>`, then the context, notes, and task. Execute only the assigned work. If a required file is unavailable, return the missing path. Resolve further framework references against the same root as the listed files; project paths and `.memory/` belong to the target project.
</preload>

<additional-context>
[combined long-term memory and conversation context — omit block if empty]
</additional-context>

<notes>
- Return missing information to the main agent rather than asking the user; this assignment is non-interactive.
- Never stage, commit, push, rewrite history, or change your own worker permissions.
- Shared session and long-term memory belong to the main agent; task to-dos and review progress are the exceptions.
- Use the task skill's handoff format when provided, including gaps and confirmed out-of-scope findings.
</notes>

<task>
[task brief]
</task>
</dispatch>
```

9. **Check the result.** Verify the handoff against the acceptance criteria and inspect the change. Resolve incomplete work or confirmed findings before delivery. The main agent owns review sizing, parallel review dispatches, and aggregation under `skills/reviewing/SKILL.md`; reviewers never perform that coordination.

## Providers

Select the provider for the task type from the `routing` table. Use `default` when the task type is not listed. Use `host` for the native task tool. Use the selected provider's CLI and model from the `providers` table. Do not invent a provider or model.

```yaml
routing:
  default: host
  coding: host
  review: host
  context: host
  research: host
providers:
  claude:
    cli: claude
    model: fable
  codex:
    cli: codex
    model: gpt-6.3-astra
  cursor:
    cli: cursor-agent
    model: auto
  deepseek:
    cli: opencode
    model: opencode-go/deepseek-v4.1-flash
  gemini:
    cli: gemini
    model: gemini-4-hydrogen
  host:
    cli: null
    model: null
```

`host` means the native task tool. A provider entry names a CLI and a default model. Verify the model IDs and CLI flags for your installed version. The main agent may select a different model from the same provider when the task needs it, but it must not invent a provider.

### CLI commands

- `claude`: `claude --model fable`. Use `opus`, `sonnet`, or `haiku` for other tiers. Do not use `--print`; it bypasses permission checks.
- `codex`: `codex exec - --model [model] --sandbox workspace-write --skip-git-repo-check -C [workspace]`.
- `cursor-agent`: `cursor-agent --model auto`. Run `cursor-agent models` for the current list.
- `opencode`: `OPENCODE_EXPERIMENTAL_BASH_DEFAULT_TIMEOUT_MS=600000 opencode run --model [model] --variant high --thinking`. Use `--variant max` when the task needs the highest effort.
- `gemini`: `gemini --model [model]`. Use `gemini-4-carbon` or `gemini-4-neon` for deeper reasoning. Pipe the envelope through stdin; do not use `--prompt`.

The external CLI runs a fresh session in the project root. It receives the same envelope as a native sub-agent and must read the listed rules and skills. It must not dispatch further. The main agent verifies its handoff like any other sub-agent handoff.

## Guardrails

- Never copy-paste the user's raw message as the task brief. Interpret and structure.
- Never review work in the same sub-agent that produced it. A review dispatch is always a fresh sub-agent.
- Keep the main agent and all sub-agents within the shared 3-job limit. State each sub-agent's command budget in the task brief. Parallel tasks must not write overlapping files; serialize tasks that share writes.
- Focused reviews may read the same files, but each uses a distinct progress file. Reserve their job budgets before running tests or other commands alongside them.
- Include only relevant excerpts from prior work, not entire session logs, to-dos, or other handoffs.
- Cross-model dispatch is optional. Do not install or configure provider CLIs on the agent's behalf. If a provider CLI is missing, report the gap.
- Do not invent a provider or model. Use the configured entry or ask the user.
