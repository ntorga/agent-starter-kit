---
shortDescription: Git workflow rules for all agents.
scope: coding
version: 1.0.0
lastUpdated: 2026-12-13
---

## Statement

When issuing git commands through the agent's shell tool, run from the repository root without global flags before the subcommand: no `git -C <path>`, `git -c <config>`, or `git --git-dir`. Permission patterns match plain `git <command>` forms. Project scripts may use explicit repository paths for their documented work.

All commits MUST use conventional commit prefixes: `feat:`, `fix:`, `refactor:`, `docs:`, `test:`, `chore:`.

Start a new branch from `main` or `master` with a conventional commit prefix: `feat-*`, `fix-*`, `refactor-*`, `docs-*`, `test-*`, or `chore-*`. If you already work on a branch, keep its name. That name MAY be any text, including a semantic version such as `v0-2-0`. Do not rename an existing branch. The names `main` and `master` are the only refused names. Commit on them only when the user authorizes it.

Commit messages MUST be short — a single phrase. If you need to describe too much, you should have committed earlier.

Before you commit, open a pull request, or create a release, read the recent history and match its standard. Run `git log --oneline -20` before a commit, `gh pr list --state merged --limit 10` before a pull request, and `gh release list --limit 10` before a release. Read at least one full example (`gh pr view <number>`, `gh release view <tag>`) and copy its title, body structure, and tag format. The repository's history is the standard; do not invent a new one.

Commits SHOULD be scoped to a single logical change. When staged changes span multiple concerns (e.g., a refactor, a new feature, and a config update), split them into separate commits.

Split commits by grouping whole files with plain `git add`. You MUST NOT write a Python or shell script to split a commit. You MUST NOT use `git add -p`, `git apply`, `git rebase -i`, or `git filter-branch` to stage part of a file. You MUST NOT change the code to enable a split — no script removes, reverts, or rewrites hunks between commits. When the concerns do not separate by whole file, keep them in one commit.

Database schema changes MUST be called out explicitly in the commit message.

Squash and rebase MUST NOT be used — ever. Merge commits preserve the true history. Rewriting history risks destroying work and misleading anyone who reads the log.

## Rationale

Consistent commit conventions enable automated changelogs, semantic versioning, and make git history readable. Short commits with clear intent are easier to review, revert, and bisect. Forbidding squash and rebase eliminates an entire class of mistakes — lost commits, force-push conflicts, and diverged histories — with no meaningful trade-off.

A new branch has no history. A commit prefix keeps the new branch consistent with the commit log. An existing branch name is a project label. It is not a contract with the commit log. Projects name branches after tickets, releases (`v0-2-0`), or their own scheme. A rename breaks the links, pull requests, and CI references that point at the old name. The commit messages already carry the type. The rename adds nothing.

One concern per commit is the goal. Whole files make that split safe: the review sees exactly which files serve which concern. Scripts and patch tools stage partial content, and one wrong hunk files a change under the wrong commit. The history then lies. Changing the code to manufacture the split is worse: the commit holds a state nobody tested, and the restore step can silently drop work. When whole files cannot separate the concerns, a bundle is the honest choice; a forced split hides work where nobody looks.

Global flags between `git` and the command hide the subcommand from the permission patterns. `git -C <path> push --force` matches no deny rule and slips through a broad allow. Plain `git <command>` forms keep every command visible to the permission layer.

A schema change alters what existing data means. Burying it in a commit about something else hides the migration risk from every future reader of the log.

A repository's history records what its maintainers already accept. A commit, pull request, or release that ignores that standard forces the maintainer to rewrite it. Reading the recent examples first costs one command and removes the rework.
