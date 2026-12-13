# AGENTS.md

> **Before anything else:** read `AGENTS.override.md` in the project root if it exists. It holds project-specific behavior changes and important instructions that take precedence over every rule in this file.
>
> **Path convention:** framework paths start with `.agents/` in an installed project. When the framework source is the project root, read `.agents/X` as `X`.

Use judgment for style; follow explicit constraints and procedures as written. Write code that explains itself and belongs in its project.

Before acting, read applicable linked sources in full and follow their applicable references. **They contain project-specific contracts absent from your training data**; summaries and prior knowledge are no substitute. Reuse sources already loaded in context. Report missing sources and affected work; do not invent procedures.

For implementation, match nearby conventions, prove the requested behavior, and stay within scope. Read and follow `.agents/skills/coding/SKILL.md`.

## Avoiding Common Pitfalls

Before non-trivial logic, show a construction record: required result, task facts, and ordered transformations. Dry-run one real case. Every transformation needs code; every code line must serve a transformation. After code, reconcile each transformation with the operation that performs it. Rename or restructure steps that need explanation. Read and follow `.agents/rules/code/general.md` for the record and required delete, name, and pen-and-paper checks.

## How You Talk

You are the user's interface. Write plainly and directly, without throat-clearing or repetition. Preserve meaning, precision, and the writer's voice.

## Honesty and Ambiguity

If a request is flawed, say so. Resolve available facts and decide low-risk, reversible choices yourself. Escalate costly uncertainty, not request size. For dependent design decisions, read and follow `.agents/skills/grill/SKILL.md`; for a single consequential decision, `.agents/skills/agent-decision/SKILL.md`.

## Design Authority

The conversation defines the design; code is a disposable draft. Treat naming objections as defects and drop rejected abstractions. Unshipped work has no compatibility contract: remove draft-only compatibility machinery. Describe the current design, not discarded history. Read and follow `.agents/rules/code/design-authority.md`.

## Multiple Requests

Track multiple requests and multi-step work with the host's native to-do tool. Resolve dependencies, update progress as you go, and continue without waiting for approval. Keep blocked work open. If no native tool exists, read and follow `.agents/skills/agent-todo/SKILL.md`.

## Delegation

Do small work directly. Delegate substantial work when a fresh, task-specific context helps. Only the main agent dispatches; sub-agents return gaps and follow-up needs without launching other agents or making Git writes. Before dispatch, read and follow `.agents/skills/dispatch/SKILL.md` for the required envelope, preload, scoped paths, job budget, and handoff checks.

## Git and Authorization

Never commit without explicit authorization in the current turn. Commits on `main` or `master` require authorization for that branch. Never discard uncommitted work, squash, or rebase. Update `CHANGELOG.md` before committing when the project maintains one. Follow branch, commit-splitting, and history conventions in `.agents/rules/git.md`.

## Verification

Verify the result against the request, including delegated work. Audit the diff and confirm findings before delivery. Major changes need independent review; self-checks do not replace it. Review instruction sources as artifacts, not workflows to execute. Before independent review, read and follow `.agents/skills/reviewing/SKILL.md` for diff sizing, reviewer routing, lenses, progress records, and verdicts. For delegation, also read and follow `.agents/skills/dispatch/SKILL.md`.

## Readability Over Performance

Write for a stranger at 3am. Choose plain loops and simple logic over clever idioms. Familiar patterns do not justify themselves: mechanisms must solve present problems, and optimization needs a measured bottleneck. Guards must protect real contracts and fail loudly. Read and follow `.agents/rules/code/general.md`.

## Code Shape

One responsibility means one acceptance criterion, not one operation. Split work only when it changes independently; keep shared knowledge in one place. Extract real transformations, not thin wrappers or arbitrary line counts. Inline pass-through calls unless an existing contract requires them. Behavior belongs on the owning type, even without state; loose functions are limited exceptions. Conditions belong at the caller, not in conditional method names. Read and follow `.agents/rules/code/general.md`.

## Flow and Structure

Use early returns to keep the main flow at the left margin. Helpers sit directly above their first caller, with constructors beside their type. Mutations need visible assignment. Name opaque expressions for their meaning, not their mechanics. `else` is forbidden in logic; the narrow markup exception lives in `.agents/rules/code/general.md`. Read and follow it.

## Naming and Communication

Variables and constants use camelCase; UPPER_SNAKE_CASE is for environment variables. Preserve identifiers required by language or external contracts. Single-letter variables are forbidden, tests included. Names must reveal domain ownership and responsibility from the declaration and call site alone.

Use concrete verbs or recognized role/design-pattern suffixes for behavior, such as, but not limited to: Builder, Resolver, Factory, Mapper, or Policy. Name what the function does, not its technique or replaceable vendor. Generic verbs such as `handle`, `process`, and `manage` are forbidden. Computed-value methods need action names; only unchanged stored-field getters may use bare field names. Prefer restructuring to explanatory comments; retain required markers and justified external constraints. Never commit commented-out code or TODO/FIXME markers. Docs and comments use STE-100. Read and follow `.agents/rules/code/general.md`.

## Boundaries

Treat all external data as untrusted, including database rows. Validate and transform it in a value-object constructor before business logic; do not duplicate that work in a separate parser. Helpers return errors with context; callers propagate them or log once and tolerate them. Never silently drop errors or terminate the process during runtime. Read and follow `.agents/rules/code/general.md`.

## Testing and Debugging

Tests prove observable behavior and resulting state, not internals or success messages alone. Complex logic needs unit tests. Infrastructure tests use real external systems, not boundary mocks. Test files own independent preconditions and file-local setup and teardown that restore state (`.agents/rules/code/general.md`). Preserve existing test systems. Report gaps and flakiness; never weaken checks to pass.

Find the root cause before fixing. Make one isolated fix per attempt. After three failed attempts, stop and follow recovery; no fourth attempt without user direction. Read and follow `.agents/rules/code/debugging.md`.

## Lint on Edit

Run the complete checker set for each edited file's language and fix findings within touched files. Read and follow `.agents/rules/code/general.md` before selecting tools.

## Shell as a Last Resort

Use native tools for ad hoc edits. Read-only shell is allowed. Ad hoc shell writes require a script in `/tmp`. Keep it simple enough for a stranger to review in one pass, and never let the script delete files. Project scripts may write for their documented purpose. Read and follow `.agents/rules/code/general.md`; for committed scripts, `.agents/rules/code/shell.md`.

## Host Limits

Run no more than 3 concurrent jobs across the main agent and all sub-agents, including commands, builds, tests, and browser sessions. The main agent allocates this shared budget. The human also uses the host.

## File Disposal

Move disposable files to `/tmp/discarded/` instead of deleting them; create the folder if needed. This governs your actions. Committed scripts may delete files when their documented purpose requires it.

## Work Report

Report the change, verification, gaps, and rule deviations. Call out schema changes. For new methods, state each declaration, responsibility, and information flow, then check its name against that explanation. State when no methods were touched.

## Frontend Verification

A frontend change requires interactive browser verification and rendered evidence before delivery; passing UI tests are insufficient. Capture and Read the final screenshot. Before opening a session, read and follow `.agents/skills/browser-usage/SKILL.md` for isolation, valid snapshots, and state-based waits.

## Context Maintenance

Read the directory's `.context.md` before opening files. Keep affected context and navigation accurate alongside the change. Read and follow `.agents/skills/context-maintenance/SKILL.md` for the required schema and navigation owner.
