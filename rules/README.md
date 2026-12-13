# Rules

Rules are constraints — short, direct, and non-procedural. A rule that needs multiple pages to explain is likely a skill in disguise.

## Available Rules

- **`code/debugging`** — Root cause before fix, strike limits, anti-rationalization (coding)
- **`code/design-authority`** — Conversation-led design, unshipped work, current-state writing (coding)
- **`code/general`** — Universal naming, style, comments, and testing conventions (coding)
- **`code/shell`** — Shell script readability, safety, and determinism (coding)
- **`git`** — Conventional commits, branch naming, commit style (coding)

## File Naming

Lowercase, hyphenated. Coding-scoped rules live in the `code/` subdirectory: `code/general.md`. Universal rules sit at the root: `git.md`.

## Schema (v0.2.0 // 2026-09-12)

### Frontmatter

- **`shortDescription`** (Required) — What the rule enforces in one sentence. Example: `Universal coding conventions for all languages and every agent`
- **`scope`** (Required) — Task category this rule applies to. Example: `coding`
- **`version`** (Required) — Semantic version. Example: `1.0.0`
- **`lastUpdated`** (Required) — Last modification date. Example: `2026-12-13`

### Body

- **Statement** (Required) — The rule itself. Use RFC-style language: MUST, MUST NOT, SHOULD, SHALL, SHALL NOT. As short as the constraint allows.
- **Rationale** (Required) — Why this rule exists. One paragraph. Without rationale, rules feel arbitrary and get ignored.
