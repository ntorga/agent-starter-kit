---
name: agent-todo
description: To-do tracking for multi-step work. Prefers the host's native to-do tool; file-based tracking is the fallback.
version: 1.0.0
lastUpdated: 2026-12-13
---

## Purpose

Track multi-step work with the host's native to-do tool. This skill provides the file-based fallback when no native tool is available.

## Procedure

Check the available tools first. When the host has a native to-do tool, use it for every tracking action — create, mark done, and note a blocker — and do not create files. When the host has no native tool, use the file-based format in the steps below.

1. **Find the task's to-do.** List `.memory/todo/` if it exists. Read the matching file and confirm that its items still match the current request before resuming.

2. **Create a to-do from the task brief.** If no existing to-do matches, create the file with the Write tool at `.memory/todo/YYYY-MM-DD-<prefix>-<slug>.md` — replace the placeholders with real values. Use this template:

   ```markdown
   # <Task Title>

   **Slug:** <prefix>-<slug>
   **Source:** task-brief | user-request
   **Created:** YYYY-MM-DD
   **Updated:** YYYY-MM-DD

   ## Items

   - [ ] First item
   - [ ] Second item

   ## Log

   - YYYY-MM-DD: Created from the task brief.
   ```

   Populate the items from the task brief's acceptance criteria and file list. Each item must be a concrete, verifiable action — not a vague category.

   **Naming convention:** The filename uses the pattern `YYYY-MM-DD-<prefix>-<slug>.md`. The `<prefix>` is the conventional-commit type of the work. The `<slug>` is a short kebab-case summary. Examples: `.memory/todo/2026-02-18-feat-user-auth.md`, `.memory/todo/2026-02-18-fix-login-redirect.md`. Choose the prefix from the work itself. An existing branch name is not a reliable source.

3. **Update as you go.** After completing each item, mark it `[x]` and add a log entry if the outcome was notable (unexpected decision, deviation, or blocker). Do not batch updates — mark items done as they finish.

4. **Keep reusable evidence.** Put intermediate results needed later in a `## Notes` section of the same to-do file.

5. **Handle blockers.** Leave blocked items unchecked and record the reason. Continue with independent items. Use `[-]` only for work explicitly cancelled or no longer required.

6. **Close the to-do.** Close it only when every item is complete or explicitly cancelled. Include the result in the handoff before moving the finished file to `/tmp/discarded/`.

## Schema notes

- **Slug** matches the `<prefix>-<slug>` part of the filename. The prefix is the conventional-commit type of the work.
- **Source** identifies whether items came from the task brief or the user's request.
- **Updated** changes every time an item is checked off or a log entry is added.
- Items use standard checkbox syntax: `[x]` done, `[ ]` pending, `[-]` skipped.
- Log entries are chronological. Keep them terse — one line per event.
