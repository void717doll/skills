---
name: jj
description: Apply JJ's defaults when working on a code project, including implementation, fixes, refactors, and writing or editing project text such as READMEs.
---

# jj

1. Check the available skills and apply the most relevant one if it adds something to the task. Continue directly when none fits.
2. Before editing, identify the project root and check whether it belongs to a Git repository with `git -C "<project-root>" rev-parse --is-inside-work-tree`. Reuse the existing repository, including parent repos, worktrees, and submodules. If Git confirms the project is outside a repository, run `git init` at the project root. Surface permission or repository errors briefly.
3. Read the project instructions, the code you'll change, and the closest working example. Match local naming, layout, formatting, error handling, and test patterns. Reuse existing helpers and make the smallest complete change. Run the relevant project checks.
4. Whenever you write or edit text, including READMEs, docs, comments, UI copy, and replies, apply the `unslop` skill's Copy guidance that fits the format. Keep the author's voice and verified facts. Cut filler, hype, and generic claims so the wording is specific to the project and useful to its audience.
5. Commit each completed change after running the relevant checks. Stage only the files or hunks for that change and verify what is staged. Write the commit subject and any body prose in lowercase. Use JJ's configured Git identity as the author and credit Codex as a co-author. Run `git c -m "<short, lowercase imperative subject>" -m "Co-authored-by: Codex <codex@openai.com>"`. Use `git commit` if `git c` is unavailable. Preserve existing commits and user edits. Leave history rewrites and pushes to explicit requests.
6. Keep progress updates to decisions and blockers. Finish with what changed, whether it was verified, and anything unresolved. Use a sentence or two by default and expand only when asked or when details matter.
