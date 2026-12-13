---
name: agent-loop-recovery
description: Structured recovery and escalation when an agent hits a retry loop.
version: 1.0.0
lastUpdated: 2026-12-13
---

## Purpose

Use this procedure after three failed attempts on one issue or repeated oscillation between changes. The retry limit belongs to `rules/code/debugging.md`.

## Procedure

1. Stop retrying. Record each attempt, its result, and any changes that undo an earlier attempt.
2. Trace the failure to its cause. Make further diagnostic reads only when they can distinguish the remaining explanations.
3. Identify unrelated edits you introduced. Restore only those edits whose prior content you know; preserve user changes. Report any uncertain overlap.
4. Return the evidence, the remaining gap, and a proposed alternative. Do not make another fix attempt without explicit user direction. A non-interactive sub-agent returns this handoff to the main agent.
