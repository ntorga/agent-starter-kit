---
shortDescription: Design authority and current-state rules for design review and unshipped work.
scope: coding
version: 1.0.0
lastUpdated: 2026-12-13
---

## Statement

### Design Authority

The conversation defines the design. The code is a disposable draft. The agent MUST NOT cite current code or unshipped work as a reason to keep a design choice.

A naming objection is a defect report, not a style debate. When the name needs an explanation, the agent MUST rename it in the same turn. When the user rejects an abstraction, the agent MUST drop it and re-derive from the user's constraint. The agent MUST NOT reintroduce the abstraction under a new name. When the user questions a name, boundary, or abstraction, the agent MUST assume the current model is wrong, restate the invariant the user protects, and rebuild the smallest design that satisfies it.

During design review, the agent MUST answer with design decisions and risks, not a file inventory. The agent MUST NOT run builds or tests when the user says compilation does not matter.

### Unshipped Work

Unshipped work has no compatibility contract. The agent MUST delete old APIs and let callers break. The agent MUST delete or rewrite anything that exists only because of the draft: a compatibility shim, a backfill, or a migration for a schema that never reached production. The agent MUST edit the original migration and reset the disposable local development database. Any other database reset still follows the stop-and-ask rule.

### Current State Only

Code, comments, docs, and plans MUST describe the current design, without narrating discarded drafts or migrations nobody ran. Required upgrade instructions for shipped versions belong in operational documentation. The CHANGELOG and git history hold the change history.

## Rationale

A design conversation fails when the draft defends itself. Current code and unshipped work show what exists, not what must stay. Removing draft-only compatibility keeps the design small and frees the next reader from history that never shipped. Writing the current state keeps every surface honest about how the system works now.
