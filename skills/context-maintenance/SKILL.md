---
name: context-maintenance
description: How any agent that modifies files keeps .context.md files and docs/FEATURE-MAP.md accurate.
version: 1.0.0
lastUpdated: 2026-12-13
---

## Purpose

The change author maintains directory context and the project's navigation sources. Context describes what lives in a directory; application feature maps trace user-facing behavior through files.

## Procedure

1. **Inspect affected context.** Check the directories touched by the task and parents whose structure changed. For a broader scan, resolve `skills/context-maintenance/context-scan-directories.sh` against the loaded skill's framework root and pass the requested tree as its root argument. Without an argument it prefers `src/`. Its timestamp results are candidates to inspect, not proof that context content needs rewriting.

2. **Maintain affected directory context.** Create missing `.context.md` files in touched directories and update existing files when the change makes their content stale. Use this schema:

   ```markdown
   <context path="relative/path" updated="YYYY-MM-DD">

   One to two sentences describing what this directory contains and why it
   exists.

   ## Summary

   - filename.ext — short description of what this file does
   - filename.ext — short description of what this file does
   - subdirectory/ — short description of what this subdirectory contains

   ## Constraints

   - MUST / MUST NOT statements. Non-negotiable constraints specific to this directory.

   ## Guidance

   - SHOULD / SHOULD NOT statements. Recommendations that may be deviated from with justification.

   </context>
   ```

   **Schema notes:**

   - The opening `<context>` tag carries the relative path and a last updated date.
   - The description is prose, not a list. Answer "what is here" and "why does it exist."
   - Summary covers every file and subdirectory. One line each.
   - Constraints and Guidance are optional — only include them when the directory has rules worth stating. Use RFC-style language.
   - Keep it short. This file will be read frequently by multiple agents.
   - Never update the `updated` date unless the content of that file actually changed. Touching the date without a content change creates false drift signals.

3. **Select the navigation owner.** For framework-source work, use the repository's root guides, indexes, and directory contexts instead of creating a feature map. In target applications, a feature-map update is required when a change:
   - Adds, removes, or renames a user-facing feature.
   - Alters the information flow of an existing feature (new layer, different service, changed entry point).
   - Moves or renames files that appear in an existing feature path.

   An update is NOT required for:
   - Bug fixes that do not change the flow.
   - Internal refactors that preserve the same entry points and layers.
   - Style, formatting, or test-only changes.

4. **When a feature-map change is required,** create the missing map or update its affected entries using this schema:

   ```markdown
   # Feature Map

   > Auto-maintained index of every user-facing feature and the code path that implements it. Updated alongside the code — not after the fact.

   ## [Feature Name]

   Brief description of what this feature does from the user's perspective.

   **Flow:**

   1. `path/to/entry-point.ext` — what happens here (e.g., route handler, CLI command)
   2. `path/to/service.ext` — what happens here (e.g., validation, orchestration)
   3. `path/to/repository.ext` — what happens here (e.g., persistence, external call)
   4. `path/to/presenter.ext` — what happens here (e.g., response formatting, template rendering)

   ---
   ```

   **Schema notes:**

   - One section per feature, separated by horizontal rules.
   - The feature name is the user-visible name, not an internal module name.
   - The flow lists files in the order information travels — from entry point to final output.
   - Each step is a file path plus a short phrase describing that file's role in the flow.
   - Keep descriptions to one line. If a step needs more, the code or its `.context.md` should explain.
   - If a feature branches (e.g., sync vs async path), show the primary path and note the branch.

5. **Deliver the update with the change.** Keep updated context and navigation files in the same logical change as the work that made them stale. Report the touched files in your handoff.

## Guardrails

- Never invent purpose. If a directory's role is unclear after reading its contents, say so.
- Report newly discovered project-wide constraints. Modify framework instructions only when the task includes that scope.
- Never add a feature to the map that you cannot trace end-to-end through the code. If the path is unclear, say so.
