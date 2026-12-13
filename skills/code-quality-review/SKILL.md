---
name: code-quality-review
description: Reviews artifacts against applicable project rules and nearby conventions.
version: 1.0.0
lastUpdated: 2026-12-13
---

## Purpose

Check rule compliance and readability using evidence from the changed artifacts. Use the scope, progress record, verification, and handoff from `skills/reviewing/SKILL.md`.

## Procedure

1. **Load applicable rules.** For code, read `rules/code/general.md` and the language and boundary rules that match the change. Do not apply Go, HTTP, or database conventions to unrelated artifacts. For framework instruction sources, also apply the repository's contribution guide. Apply the user's current design decisions when they override a draft convention.

2. **Check each changed artifact.** Follow the loaded rules for names, declaration clarity, ownership, code shape, flow, comments, error handling, tooling, and test style. Use the complete rule rather than inventing a restriction from its summary. For each finding, cite the violated statement and the exact source evidence.

3. **Classify rule findings.** MUST / MUST NOT / SHALL / SHALL NOT violations are Blockers. A SHOULD deviation without visible justification is a Blocker; a documented justification makes it a Warning. Suggestions that do not trace to a loaded rule are Notes at most. Keep behavior and test-proof questions with the coherence lens rather than duplicating them as style defects.

4. **Compare nearby conventions.** Read the closest relevant sibling files. Check structural and naming consistency, but do not preserve a local pattern that conflicts with the request or an applicable rule. Template and markup line length is exempt under the general rule; surrounding logic is not.

5. **Check tooling evidence.** Run applicable non-agent linters and static checkers within the assigned job budget, or use current results supplied for this exact change. Report missing checks. Never launch another reviewer or agent-based tool to complete a quality check.

6. **Record findings and coverage.** Deduplicate overlapping style and rule findings, retaining the specific rule-based evidence. Record each numbered step in the progress record's Coverage section with status, artifacts and rules checked, and what remains unverified, then continue with the shared verification step.
