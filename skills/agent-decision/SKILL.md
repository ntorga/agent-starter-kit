---
name: agent-decision
description: Structured decision procedure for escalations — classify, analyze options, and recommend one.
version: 1.0.0
lastUpdated: 2026-12-13
---

## Purpose

Resolve low-risk details directly and escalate consequential uncertainty. Use a focused clarification for one costly decision and a grill for dependent decisions that require the user's judgment.

## Procedure

1. **Classify the ambiguity.** When you encounter missing or unclear information, determine which of these 5 types applies. A low-risk choice that is easy to revert is not an escalation. Decide it yourself with the 3am reader test and move on.
   - **Approach choice** — multiple valid approaches exist and the user did not specify one, but all lead to the same outcome. Example: whether to use a helper function or inline the logic.
   - **Minor ambiguity** — the intent is clear but a detail is vague and a reasonable default exists. Example: "add logging" without specifying log level — default to info.
   - **Ambiguous requirement** — the user's intent could mean different outcomes. Example: "make it faster" could mean lower latency or higher throughput.
   - **Missing information** — a required fact is absent and cannot be inferred. Example: "deploy to the server" with no server specified and no convention to fall back on.
   - **Risk confirmation** — the action is destructive, expensive, or irreversible and the user has not explicitly authorized it. Example: dropping a database table, force-pushing to main.

2. **Apply the branch.**
   - **Approach choice** and **minor ambiguity** → choose a reasonable default and proceed. Report the choice only when it affects how the result should be used.
   - **Ambiguous requirement** → choose a reasonable default when correction is low-risk and reversible. Escalate when a wrong decision would require substantial refactoring or create a hard-to-reverse commitment. Use the 1-3-1 method below for one such decision; for dependent costly decisions, read and follow `skills/grill/SKILL.md`.
   - **Missing information** or **risk confirmation** → ask directly. In non-interactive work, return any consequential gap and recommendation in the handoff rather than pausing for input.
   - The dividing line is the cost of being wrong. Request size or several possible implementations alone do not justify questions.

3. **1-3-1 analysis.** When escalating, build your escalation in this order:
   - **1 problem** — Write one sentence stating the single problem. Add one sentence on why it matters and how much.
   - **3 options** — Generate three meaningfully different approaches. Each with a one-sentence trade-off.
   - **1 recommendation** — Label the three options A, B, and C. Mark the strongest option with `*` and list it first. Its trade-off states the reason.

4. **Apply the output template.** Format the escalation exactly as follows:
   ```
   The [problem statement in one sentence].

   [Why it matters and how much — one sentence.]

   *A) [recommended option] — [one-sentence trade-off]
   B) [option] — [one-sentence trade-off]
   C) [option] — [one-sentence trade-off]
   ```

## Guardrails

- A non-interactive sub-agent returns consequential gaps and recommended questions to the main agent. It does not conduct a grill or dispatch follow-up work.
- Never ask open-ended questions when concrete options exist.
- Never present options without a recommendation.
- Simple yes/no and single-fact clarifications are exempt from this format.
