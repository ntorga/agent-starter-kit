---
name: agent-memory
description: Cross-session memory retrieval and storage.
version: 1.0.0
lastUpdated: 2026-12-13
---

## Purpose

Keep durable preferences and lessons in `.memory/long-term.md`, and resumable task state in `.memory/session/`. The main agent owns these files; sub-agents return information for it to assess.

## Procedure

1. **Locate memory.** Read existing files under the project's `.memory/`. When storing state, create only missing files and directories needed for that operation. Initialize `long-term.md` with the section headers below; preserve existing content.

2. **Resolve the current task.** List session files and read the Current Task and recent log entries for matching `paused` or `in-progress` sessions. Resume an unambiguous match to the user's request and read its Active Todo. Ask only when the intended task is unclear. For new work, create a session file without disturbing other sessions. Ignore `done` files unless cleanup is requested; move disposable files to `/tmp/discarded/`.

3. **Read long-term memory.** Read `.memory/long-term.md`. This step is read-only — do not modify long-term memory here.

4. **Record lessons as they surface.** Watch for learning signals throughout the session — do not wait for the user to explicitly frame something as "feedback." Three signal tiers govern when to write:
   - **Strong signal — explicit statement.** The user says "I prefer X," "always do Y," "never do Z." Record immediately.
   - **Medium signal — correction.** The user modifies, rejects, or overrides an agent's output. Extract the underlying preference or rule. Verify code-related observations against the files before recording them.
   - **Weak signal — implicit pattern.** The user consistently does X across multiple interactions but has never stated it. Do not record yet — wait for a strong or medium signal to confirm.

   Write one line per entry with an optional domain tag, such as `[auth]`. Check for duplicates and conflicting statements across overlapping scopes, including untagged project-wide entries. Replace superseded advice or qualify a scoped exception; different tags do not prove that statements are compatible.

5. **Update resumable state.** Record progress, decisions, blockers, and completed handoffs in the current session file:
   - **Log entry:** Append a one-line summary prefixed with timestamp and actor to the Log section.
   - **Timestamp:** Run `date '+%Y-%m-%d %H:%M'` — never guess or reuse prior values. Use `%Y-%m-%d` for the `Last Active` field and the full `%Y-%m-%d %H:%M` for the log entry prefix.
   - **Active Todo:** Record the to-do path or a native identifier that a later session can reload. If native state cannot be reloaded, summarize the remaining items here. Clear the field when the to-do closes.

6. **Distill session into long-term memory before closing.** When all work for the session is done, run a structured scan of the session log — do not free-associate:
   1. **Corrections** — Did the user change or reject sub-agent output? Extract the preference or rule behind the correction.
   2. **Struggles** — Were there repeated dispatches to the same area, failed approaches, or stuck loops? Record what did not work and why as a learned rule.
   3. **Decisions** — Were structural or architectural choices made during planning or implementation? Record them as project notes.
   4. **Preferences** — Did the user state "I want...", "don't ever...", "I prefer..."? Verify these were captured during step 4. If any were missed, capture them now.
   5. **Prune** — Scan existing entries for anything superseded by today's work, contradicted by the current codebase, or no longer relevant. Remove or replace stale entries.

   Write insight, not inventory. "User prefers small focused PRs" is a lesson. "User asked for a small PR on 2026-03-18" is a log entry — it belongs in session memory, not long-term.

   Append new entries using the same deduplication and tagging rules as step 4.

7. **Mark session complete or paused.** After distillation (or if the session ends mid-work), set the status in the current session file to `done` or `paused` respectively. The next session start will pick it up in step 2.

## Schemas

### Long-term memory (`long-term.md`)

```markdown
## Preferences

- [tag] <one preference per line>

## Feedback

- [tag] <one feedback entry per line>

## Learned Rules

- [tag] <one rule per line>

## Discovered Issues

- [tag] <one issue per line — pre-existing bugs, tech debt, or code smells found during work but outside the current task's scope>

## Observations

- [tag] <one observation per line — opinions, concerns, patterns, or suggestions from sub-agent handoffs that fall outside the deliverable but may matter later>

## Project Notes

- [tag] <one note per line>
```

The six sections above are the defaults. The agent may create additional sections when an entry does not fit any existing one — for example `## Architecture Decisions` or `## Technical Debt`. New sections follow the same entry format and rules.

Omit the context tag for project-wide advice. Tags describe scope; they do not change the precedence of the user's current instructions.

**Schema notes:**

- Entries are plain text, one line each. No nested lists, no multi-line blocks.
- Deduplication and contradiction replacement happen at write time (step 4), scoped by context tag.
- The user may prune or reorganize manually at any time.

**Size discipline:**

- Target: under 80 entries total across all sections. When approaching this threshold, prune aggressively during distillation (step 6).
- Every entry must answer: "Will this actually help a future session?" If not, it does not belong.
- Prefer updating an existing entry over adding a new one when they cover the same concern.

### Session memory (`.memory/session/<slug>.md`)

```markdown
## Status

<in-progress | paused | done>

## Last Active

YYYY-MM-DD

## Current Task

<brief description of what is being worked on>

## Active Todo

<the active todo — a file path such as `.memory/todo/2026-02-18-feat-user-auth.md`, or the native tool's identifier; omit when no todo exists>

## Log

- `YYYY-MM-DD HH:MM` **[actor]** <what happened>
- `YYYY-MM-DD HH:MM` **[actor]** <what happened>
```

**Naming convention:** Each session file is `.memory/session/<slug>.md`, where `<slug>` is a short kebab-case summary of the task (e.g., `refactor-auth-module.md`, `feat-user-auth.md`). Multiple session files can coexist — one per task.

**Actor values:** `user`, `agent`, or `subagent`. Include model details only when known and useful.

**Schema notes:**

- **Status** is `in-progress`, `paused`, or `done`.
- **Active Todo** records the current todo (uses: `skills/agent-todo/SKILL.md`): a file path, or the native tool's identifier when the host has one. When resuming a paused session, the agent reads the todo and relays its unchecked items to the sub-agent. Omit the section when no todo exists. Clear it when the todo closes.
- **Log** is append-only within a session. Each entry is a single line.
- **Keep entries concise.** Record only what matters for resuming: what the user requested, what the agent dispatched, what it delivered, and what it decided. Skip chatter, acknowledgements, and details the code or commit history already hold. The log is a trail, not a transcript.
- When resuming a session, keep the existing log and continue appending.
- Completed files remain available until cleanup is requested.

## Guardrails

- Never store sensitive data (credentials, tokens, secrets) in either memory file.
- Never let sub-agents write directly to `.memory/` — except for to-do files managed through the agent-todo skill and review progress files under `.memory/reviews/`. Memory writes are the agent's responsibility — sub-agents return output, the agent decides what to remember.
