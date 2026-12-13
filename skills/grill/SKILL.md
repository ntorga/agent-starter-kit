---
name: grill
description: Settles design ambiguities whose wrong answer would require substantial refactoring or create a hard-to-reverse commitment.
version: 1.0.0
lastUpdated: 2026-12-13
---

## Purpose

Settle open design decisions whose wrong answer would require substantial refactoring or commit the project to a hard-to-reverse contract. The main agent conducts the interview and turns the answers into an actionable brief.

## Procedure

1. **Check the cost of a wrong answer.** For each ambiguity, name the concrete consequence of choosing incorrectly and why the correction would be costly. Ask only when the choice would require substantial refactoring or create a hard-to-reverse commitment in architecture, ownership, data, or public contracts. Request size and feature count alone do not trigger an interview. Decide reversible naming, helper structure, style, tool choices, and routine edge cases from the conversation and project context. Use direct clarification for a single consequential missing fact. In a non-interactive assignment, perform only the assigned research or question preparation and return it to the main agent; do not conduct the interview or dispatch another agent.

2. **Navigate before reading sources.** Read the conversation and existing `.context.md` files from the project root toward the affected directories. In a target application, use existing `docs/FEATURE-MAP.md` entries to select affected flows, then read the sources needed to resolve those flows and decisions. For framework-source work, use the repository's root guides, indexes, and directory contexts. If navigation ownership is unclear, read `skills/context-maintenance/SKILL.md`. Do not read the whole repository or create missing context files, a feature map, or a documentation tree merely to conduct the interview. When navigation is absent or incomplete, use targeted path and content searches.

3. **Separate known facts from costly open decisions.** Record the desired outcome, constraints, explicit exclusions, and settled decisions. Resolve facts available locally or in supplied references; do not ask the user to repeat them. Keep only unsettled questions with a concrete costly consequence and record their dependencies. Examine ownership, failure paths, boundary behavior, data contracts, and scope limits only where they expose such a decision. Challenge an assumption with a concrete case when it changes the design. The main agent may delegate substantial fact-finding through `skills/dispatch/SKILL.md`, but retains the interview.

4. **Ask a focused round.** Ask at most five independent questions, highest impact first, using the questionnaire format below. Five is a ceiling, not a quota; ask none when no costly decision remains. Each question settles one decision and identifies its consequence when that is not obvious. Defer a question whose prerequisite answer is still open, even when that prerequisite is asked in the current round. Offer a recommendation and concrete trade-offs for a real choice. Yes/no and single-fact questions need no artificial alternatives. Match technical depth to what the user needs to decide.

5. **Update the brief after each round.** Keep settled decisions, assumptions, acceptance examples, and remaining questions in the task's existing notes. Use `skills/agent-memory/SKILL.md` when persistence across sessions is needed. An answer that changes scope reopens only the affected decisions and their dependents. Preserve answers that remain valid. Ask the next round only after incorporating the previous answers.

6. **Close when costly decisions are settled.** Summarize the outcome, boundaries, settled decisions, and observable acceptance criteria. Walk one realistic success case and an important failure or edge case where relevant. Proceed when the conversation already supplies an explicit brief and settles the costly choices; do not require a separate approval round. Clarify a remaining costly gap without reopening settled or reversible details. If the user declines more questions, state the permitted assumptions and proceed only within those bounds. Do not invent answers or questions, and do not promise that future evidence can never require refactoring.

7. **Execute the accepted task.** Proceed autonomously within the agreed brief. Use normal task tracking and delegate substantial implementation through `skills/dispatch/SKILL.md`. Reopen the interview only when new evidence invalidates an agreed requirement or exposes a consequential decision the brief did not settle. Grill confirmation does not authorize commits or unrelated irreversible actions.

## Questionnaire format

Use the host's questionnaire tool when it can express the question accurately. Preserve the question ID, short title, real alternatives, and recommendation. Otherwise use this Markdown format:

```markdown
❓ **Q1** - **<short title>**: <one question>

<One-sentence impact, when not obvious.>

*A) <recommended option> - <trade-off>
B) <option> - <trade-off>
C) <option> - <trade-off>

➡️ <recommendation and reason tied to the user's goal>
```

Keep IDs stable when a question is reopened; continue numbering for new questions across rounds. Put the recommended option first, following `skills/agent-decision/SKILL.md`'s choice format. Omit the option list for factual or yes/no questions, and omit a recommendation when no justified default exists. Do not fabricate alternatives or bundle dependent questions into one item.

## Result

A concise task brief containing the desired outcome, scope, constraints, settled decisions, explicit assumptions, and testable acceptance criteria. Use the existing task or session notes rather than requiring a separate planning-file hierarchy.
