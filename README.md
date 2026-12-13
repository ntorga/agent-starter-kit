# Agent Starter Kit

> A lightweight, non-opinionated foundation for your own AI coding framework.

Agent Starter Kit is a Natural Language AI Harness (NLAH): plain text, zero dependencies. It gives one main agent a style book, constraints, and procedures. The main agent handles small work directly and delegates substantial work to the host's native general-purpose sub-agent. The main agent and the sub-agent can use different models, so a premium model can route and review while a cheaper model implements.

The kit is a **foundation**, not a finished product. It ships the essentials: a style book, universal coding rules, and the core workflow skills. Domain-specific or highly opinionated additions belong in your own fork. Clone it, extend it, make it yours — or build one for your entire company.

## How It Works

The main agent receives your request and reads `AGENTS.md` automatically. It resolves low-risk choices itself, tracks multi-step work, and implements small tasks directly. For substantial work, it delegates to a fresh `general` sub-agent with a scoped task, the applicable rules, and the relevant skills.

Only the main agent dispatches. Sub-agents return gaps and handoffs; they do not launch other agents or write Git history. Major changes get an independent review. Large changes get separate coherence, quality, and security passes.

The framework keeps two kinds of instruction:

- **Rules** are constraints. They state what must or must not happen.
- **Skills** are procedures. They state how to perform a task.

Project-specific rules go in `AGENTS.override.md` at the project root. That file has priority over every other instruction.

The main agent keeps durable preferences and resumable task state in `.memory/`. Directory `.context.md` files and `docs/FEATURE-MAP.md` keep navigation current. These are optional; the skills define their formats.

## Cross-Model Dispatch

The main agent and the sub-agent can use different models. For the same CLI, configure the sub-agent model in your host. In OpenCode, add this to `opencode.json`:

```json
{"agent":{"general":{"mode":"subagent","model":"provider/model-id"}}}
```

For a different CLI, edit the routing and provider tables in `skills/dispatch/SKILL.md`; the routing table maps task types such as coding, review, context, and research to providers. The main agent then pipes the task envelope to that provider's CLI. The tables are examples, not a compatibility registry.

## Setup

1. Clone the framework once:

   ```bash
   git clone git@github.com:ntorga/agent-starter-kit.git "$HOME/.agents"
   ```

2. From each project root, link the framework and style book:

   ```bash
   ln -s "$HOME/.agents" .agents
   ln -s .agents/AGENTS.md AGENTS.md
   ```

   The symlink matters: AI CLIs auto-load an `AGENTS.md` at the project root, but not one inside `.agents/`.

3. Add `.agents`, `AGENTS.md`, `.memory/`, and `opencode.json` to the project's `.gitignore`.

4. Start your AI agent interface (for example `claude`, `codex`, or `opencode`).

5. Describe what you want to build, fix, or change. The CLI loads `AGENTS.md`. The main agent works directly or delegates as the task requires.

6. Optional: create `AGENTS.override.md` for project-specific rules.

To customize the framework for one project, clone it into that project's `.agents/` directory instead of linking the shared clone.

## Structure

```
AGENTS.md    Style book and entry point
rules/       Constraints
skills/      Procedures
```

The `rules/` and `skills/` directories each have a README with their schema.

## Skills

- **agent-decision** — focused clarification for one costly decision
- **agent-loop-recovery** — recovery and escalation after a retry loop
- **agent-memory** — cross-session memory retrieval and storage
- **agent-todo** — multi-step work tracking; native tool first, file fallback
- **browser-usage** — browser inspection for UI verification
- **code-coherence-review** — logic, correctness, duplication, and behavioral proof
- **code-quality-review** — applicable rules, naming, readability, and local conventions
- **code-sec-review** — reachable security defects and untrusted data flows
- **coding** — how to implement a coding task
- **context-maintenance** — how to keep `.context.md` and `FEATURE-MAP.md` accurate
- **dispatch** — how to delegate one scoped task to the native general sub-agent or a configured provider CLI
- **grill** — context-guided clarification of costly design decisions
- **reviewing** — review coordination and the reviewer lifecycle
- **web-search** — web search and page fetch

## Customization

- Add rules to `rules/` following `rules/README.md`.
- Add skills to `skills/` following `skills/README.md`.
- Edit `AGENTS.md` to add your project's coding conventions, language rules, or personal preferences.
- Use `AGENTS.override.md` for rules that should stay out of your fork.
- Edit the routing and provider tables in `skills/dispatch/SKILL.md` to add or change cross-model routes.
- Add domain skills only when the project needs them. Keep the kit small.

## FAQ

### Why this over other harnesses?

Most harnesses are software. They add dependencies, runtimes, and rigid workflows. Agent Starter Kit is plain text: Markdown instructions and one small shell helper. Every rule and skill is a file you can edit with no build step. You pay only for the context you need, and you extend it in plain text when your project grows.

### Do I need multiple models?

No. Every route in the routing table defaults to `host`, so the main agent uses the native sub-agent. To use a different model, edit the routing table. See Cross-Model Dispatch.

### Why multi-model?

A single provider can degrade, rate-limit, or lose quality after launch. Spreading work across providers adds resilience. A cheaper model can handle implementation while a stronger model routes and reviews. A different model on review catches issues the implementation model normalized.

### How should I assign models?

Keep a strong model for the main agent: it routes work, resolves ambiguity, and verifies handoffs. Use a cheaper or faster model for implementation sub-agents. Use a different model or provider for reviews when you want fresh eyes. The provider list is a starting point; choose models by your own evaluation.

### How does delegation work?

The main agent reads `skills/dispatch/SKILL.md` and invokes the route selected by the routing table in that skill: the host's native `general` sub-agent by default, or a configured provider CLI. The envelope lists the applicable rules and skills, the task context, and the acceptance criteria. The sub-agent reads those files and returns a handoff.

### Does the framework auto-update?

No. Pull the clone when you want updates: run `git pull --ff-only` inside `$HOME/.agents` or the project's `.agents/` directory. Read `CHANGELOG.md` and review the changes before you adopt them.

### What do I need to run this?

Any AI CLI that loads `AGENTS.md` from the project root. OpenCode is the first-class target. OpenCode users can configure the `general` sub-agent in their own `opencode.json`; the kit ships no agent configuration file. Delegation uses the host's native task tool or a configured provider CLI. A CLI without either can still use the rules and skills directly. No runtimes, dependencies, or build steps are required. Optional tool skills and provider CLIs are only needed when you use them.

### Can I use this with just one model?

Yes. Keep every route set to `host` and do not configure a provider CLI. The kit works fully with one model.

### Which models are supported?

Any model your host can run as the main agent, plus any provider CLI that accepts a prompt through stdin for cross-CLI dispatch. The provider list is examples, not a compatibility guarantee.

### Where do I put project-specific rules?

Put them in `AGENTS.override.md` at the project root. The agent reads that file before every other instruction. Do not edit `.agents/` for project-specific behavior unless you want the change to travel with the framework.

## License

MIT. See `LICENSE`.
