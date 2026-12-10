---
name: jj
description: Apply JJ's defaults when working on a code project. Use for implementation, fixes, and refactors that should follow the project's style and keep Git history and replies concise.
---

# jj

1. Check the available skills and apply the most relevant one if it adds something to the task. Continue directly when none fits.
2. Before editing, identify the project root and check whether it belongs to a Git repository with `git -C "<project-root>" rev-parse --is-inside-work-tree`. Reuse the existing repository, including parent repos, worktrees, and submodules. If Git confirms the project is outside a repository, run `git init` at the project root. Surface permission or repository errors briefly.
3. Read the project instructions, the code you'll change, and the closest working example. Match local naming, layout, formatting, error handling, and test patterns. Reuse existing helpers and make the smallest complete change. Run the relevant project checks.
4. Preserve existing commits and user edits. When asked to commit, stage only the task's changes and use a short, imperative subject. Add a body only when needed to explain a decision. Leave history rewrites and pushes to explicit requests.
5. Keep progress updates to decisions and blockers. Finish with what changed, whether it was verified, and anything unresolved. Use a sentence or two by default and expand only when asked or when details matter.
