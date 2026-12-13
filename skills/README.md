# Skills

Skills codify procedures — how to operate a specific tool or how to do a task. They answer "how" so the agent can focus on "what": a CLI, an API, a coding task, or a review.

## Available Skills

- `agent-decision/SKILL.md` — focused clarification and routing of complex ambiguity to the grill
- `agent-loop-recovery/SKILL.md` — recovery and escalation for retry loops
- `agent-memory/SKILL.md` — cross-session memory retrieval and storage
- `agent-todo/SKILL.md` — to-do tracking for multi-step work; native host tool first, file fallback
- `browser-usage/SKILL.md` — browser inspection for UI verification
- `code-coherence-review/SKILL.md` — logic, correctness, duplication, and behavioral proof
- `code-quality-review/SKILL.md` — applicable rules, naming, readability, and local conventions
- `code-sec-review/SKILL.md` — reachable security defects and untrusted data flows
- `coding/SKILL.md` — how to implement a coding task
- `context-maintenance/SKILL.md` — how to keep `.context.md` and `FEATURE-MAP.md` accurate
- `dispatch/SKILL.md` — delegates one scoped task to the native general sub-agent or a configured provider CLI
- `grill/SKILL.md` — context-guided clarification of costly design decisions
- `reviewing/SKILL.md` — review coordination and the reviewer lifecycle
- `web-search/SKILL.md` — web search and page fetch

## When to Extract a Skill

Extract a skill when:

- A tool proves difficult enough that a human must step in and write an explicit how-to for the agent to follow.
- A procedure must be standardized across multiple tasks, such as a shared protocol or output format.

Do not extract when the procedure is short and intuitive. If a competent agent can work it out without written guidance, a skill file adds overhead without value.

## File Naming

One directory per skill. The directory holds `SKILL.md` and its supporting scripts, tests, and data. The directory name is lowercase, hyphenated, and must match the `name` frontmatter field: `agent-memory/SKILL.md`, `dispatch/SKILL.md`.

This layout matches the host runtime's skill discovery contract: the runtime loads each skill from its own directory — one SKILL.md per skill — and indexes it by its `name`.

Keep helpers and reference documents beside their owning skill.

## Schema (v0.3.0 // 2026-12-13)

### Frontmatter

- **`name`** (Required) — Skill identifier; lowercase alphanumeric with single hyphens; must match the directory name. Example: `agent-memory`
- **`description`** (Required) — What the skill does in one sentence; the host runtime lists this in the skill picker. Example: `Cross-session memory retrieval and storage`
- **`relatedTo`** (Optional) — External tools, CLIs, or APIs this skill wraps or abstracts. Example: `[docker, awk]` or `[anthropic-api]`
- **`version`** (Required) — Semantic version. Example: `1.0.0`
- **`lastUpdated`** (Required) — Last modification date. Example: `2026-12-13`

### Body

- **Purpose** (Required) — What this skill does and why it exists. One paragraph, no bullet points. Answer "what problem does this solve?" not "what steps does it take."
- **Procedure** (Required) — Numbered steps for executing the skill. Each step that produces an artifact must describe its output inline — format, structure, and destination. Reference other skills or rules with a path as needed.
- **Guardrails** (Optional) — Skill-specific pitfalls to avoid. Not rules, not procedure repetition. Ask: "what mistake would an agent make when using this skill carelessly?"

Nothing sits between `Purpose` and `Procedure`. Definitions the steps depend on (modes, scopes, path rules) fold into `Procedure` as a preamble. All other sections are reference material and sit after `Procedure`.
