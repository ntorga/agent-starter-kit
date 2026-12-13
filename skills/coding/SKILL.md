---
name: coding
description: How to implement a coding task — orient, test, write, verify, and hand off.
version: 1.0.0
lastUpdated: 2026-12-13
---

## Purpose

Implement a coding task and verify its behavior against the request.

## Procedure

1. Read the request and its acceptance criteria. For delegated work, use the `<task>` block. Identify the expected behavior and the files or directories involved.
2. Read any existing to-do for this task and use its completed items and log to orient. Confirm that it still matches the current request.
3. For multi-step work, create or update a to-do. Prefer the host's native tool; otherwise read and follow `skills/agent-todo/SKILL.md`.
4. Review `docs/FEATURE-MAP.md` (if it exists) and relevant `.context.md` files to understand the current state of the features and directories you will touch.
5. Implement — absorb style, write tests, write code:
   a. Read the closest relevant sibling files and match their structure and conventions. Do not require two siblings when the directory has fewer.
   b. For behavior changes, add or update tests that prove the changed behavior. Read and follow `rules/code/general.md` § Testing. For a regression, confirm that its test fails for the expected reason before the fix. Keep passing tests that already prove required behavior.
   c. Before writing non-trivial logic, write a construction record: the required result, the constraining facts, and the ordered transformations with the data state each produces. Walk one concrete case through it and show it in the reply (`rules/code/general.md`).
   d. Write the production code until all tests pass.
   e. Reconcile the code with the record: state where each promised transformation lives and the data state it creates (`rules/code/general.md`).
   f. Update the to-do as each item completes.
6. Read and follow `skills/context-maintenance/SKILL.md` to update the context and navigation affected by the change.
7. Run the project's documented test suite for the affected area. Fix failures introduced by the change; report pre-existing failures and missing coverage without hiding them. Never weaken a check to make it pass.
8. If the change touches frontend, verify it visually even when the test suite passes. Read and follow `skills/browser-usage/SKILL.md`. Capture the screenshot and Read it. A green test suite does not prove the rendered UI.
9. Compare the result with the acceptance criteria. Review coordination belongs to the main agent under `skills/reviewing/SKILL.md`; a delegated coding handoff reports review needs rather than dispatching reviewers.
10. Report the result using the relevant sections below. Omit empty sections and unrelated observations.

## Handoff

```
## Summary
[One sentence: what was accomplished]

## Changes
- path/to/file — what changed and why
- path/to/file — what changed and why

## Decisions
- [Any decisions that deviated from the brief, with justification]

## Incomplete (if applicable)

- [Items not finished, with reason and what the next session must address]

## Verification
- [Check or test command, result, and any checks not completed]
- [Construction record and reconciliation for non-trivial logic]

## Discovered Issues (if any)
- [Confirmed out-of-scope issues]
```

## Red Lines

- Never expand scope beyond the task brief. Unrequested improvements stay unrequested — "while I'm here" is not a reason.
- Match surrounding style unless it conflicts with the request or an applicable rule.

## Yield

- Three fix attempts for one issue have failed. Follow `skills/agent-loop-recovery/SKILL.md`.
- The task requires infrastructure provisioning outside the codebase.
- An unresolved design decision would require substantial refactoring or create a hard-to-reverse commitment if chosen incorrectly.
