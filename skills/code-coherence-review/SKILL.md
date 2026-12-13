---
name: code-coherence-review
description: Reviews logic, correctness, architectural fit, concept duplication, dead code, and behavioral test proof.
version: 1.0.0
lastUpdated: 2026-12-13
---

## Purpose

Check whether the change solves the requested problem and remains correct across its boundaries. The change must not add a second name, type, validation path, or owner for a concept that already exists. Use the scope, progress record, verification, and handoff from `skills/reviewing/SKILL.md`.

## Procedure

1. **Trace the intended result.** Follow the flow from entry to exit against the acceptance criteria. Check assumptions, circular dependencies, non-terminating paths, and data structures that do not fit the problem. For plans and instruction sources, identify missing preconditions, conflicting directions, redundant steps, and outcomes that have no operation producing them.

2. **Find obsolete work.** Search for unused functions, variables, constants, imports, unreachable branches, superseded paths, and commented-out code. Verify references across the project before claiming a symbol is unused; exported APIs, reflection, dynamic invocation, and tests may supply callers. Verify comments against the implementation. Flag misleading claims and explanations hiding an unclear transformation; preserve tool-mandated structure and comments earned under `rules/code/general.md`.

3. **Check correctness and recovery.** Inspect the relevant cases:
   - Error propagation, malformed input, nil and empty values, boundary conditions, and zero values.
   - Shared state, races, stale reads, cancellation, resource ownership, and cleanup on failure.
   - Retries, idempotency, backoff, partial completion, and recovery after interruption.
   - Query shape, N+1 access, indexes justified by production query patterns, timeouts, and time-zone assumptions.
   - Compatibility of shipped contracts. Do not demand compatibility artifacts for unshipped drafts.
   - Unfinished markers, stubs, and skipped tests that hide missing behavior.

4. **Check behavioral proof.** Confirm that tests verify the changed contract and resulting state, not only status codes or internal structure. When the project uses a registry, confirm new coverage is registered. Report missing coverage precisely; do not require an unrelated test-system migration. Separate pre-existing failures from regressions. Test naming and setup style belong to the quality lens.

5. **Check structure.** Read affected directory context and applicable architecture guidance. Verify ownership, layer boundaries, and dependency direction, including planned changes. Load language-specific architecture only when it applies to the project.

6. **Reconcile concepts and duplication.** Build a concept ledger for the change. List each concept it introduces or touches, the type or value object that owns it, its canonical representation, and the single place that validates it or enforces its invariant. Then search the project for the same concept under another name or shape: synonyms, parallel DTOs, entities, value objects, enums, constants, maps, tuples, primitive strings, duplicate helpers, endpoints, policies, and config keys. Compare behavior and invariants, not names alone.
   - **Validation point.** When a value object exists, its constructor or factory is the only validation and parse point for external data under `rules/code/general.md`. Flag repeated validation of the same data in handlers, services, queries, or UI; a standalone parse or validate function beside the constructor; and raw external data entering business logic. When validation is scattered and no owner exists, name the concept that should own it.
   - **Integrity checks.** The same ownership, tenant, state, uniqueness, or business-rule invariant must live on the owning type or one policy, not be reimplemented in sibling paths. Compare the exact rule and failure behavior. This lens checks single ownership; the security lens checks exploit reach.
   - **Reinvented wheels.** Before accepting a new helper, mechanism, or utility, search existing project utilities, standard library, and framework features. A parallel implementation of existing behavior is duplication unless it names a distinct transformation.
   - **Representation drift.** Multiple representations of one value crossing a boundary (raw or parsed, string or typed, cents or decimal, identifier or object, enum or string) need one conversion owner. Duplicate converters and ad hoc casts that cross a concept boundary are findings.
   - **Superseded work.** When a new mechanism changes an existing config, registry, or shared structure, verify the change removes the entries and logic it supersedes, under `rules/code/general.md`.
   - **Over-consolidation guard.** Distinguish repeated knowledge from superficial resemblance. Do not force consolidation across incompatible boundaries or flag file-local test setup required for independence. A measured performance exception needs evidence.
   - **Classification.** A duplicate that can diverge on a real path, or that bypasses the value object for untrusted data, is a Blocker. A second owner, name, or representation for the same concept that currently agrees, and a helper that reinvents an existing utility, are Warnings. Superficial resemblance is a Note.

7. **Record findings and coverage.** Use Blocker for broken logic, correctness defects, architectural violations, concept duplication that can diverge, misleading dead public behavior, or missing proof of new behavior. Use Warning for minor edge cases, private dead code, unearned comments, duplicate concepts or validation paths that currently agree, reinvented utilities, or moderate duplication; Note for observations. Record each numbered step in the progress record's Coverage section with status, paths and cases examined, and the conclusion or gap, then continue with the shared verification step. Do not delegate any part of this lens.
