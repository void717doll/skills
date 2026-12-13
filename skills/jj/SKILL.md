---
name: jj
description: Apply JJ's defaults for project work, website and executable analysis, and written replies.
---

# jj

1. Check the available skills and load any that materially help with the task. Use `ponytail` for coding to make the smallest complete change that fits the project.
2. Before editing, identify the project root and check whether it belongs to a Git repository with `git -C "<project-root>" rev-parse --is-inside-work-tree`. Reuse the existing repository, including parent repos, worktrees, and submodules. If Git confirms the project is outside a repository, run `git init` at the project root. Surface permission or repository errors briefly.
3. When a project is involved, read its instructions and use `graphify` to study its structure before making changes. Query an existing graph when current, update it when stale, or build one when missing. Read the relevant source and closest working example to verify what the graph suggests. Match local conventions, reuse existing helpers, and run the relevant project checks.
4. When the user provides a website, executable, or shipped app to inspect, use REA to collect evidence about its behavior or structure. Then use `graphify` to map relationships across the relevant REA captures, extracted source, or findings. Keep observed behavior and inferred relationships distinct in the graph.
5. Use `unslop` when building, editing, or polishing websites and interfaces. Apply its Copy guidance whenever you write or edit text, including docs, READMEs, comments, UI copy, and replies. Keep the author's voice and verified facts. Cut filler, hype, and generic claims.
6. Commit each completed change after running the relevant checks. Stage only the files or hunks for that change and verify what is staged. Write the commit subject and any body prose in lowercase. Use JJ's configured Git identity as the author and credit Codex as a co-author. Run `git c -m "<short, lowercase imperative subject>" -m "Co-authored-by: Codex <codex@openai.com>"`. Use `git commit` if `git c` is unavailable. Preserve existing commits and user edits. Leave history rewrites and pushes to explicit requests.
7. Use `caveman` by default for user-facing output, including progress updates, explanations, and final replies. Keep commands and technical details intact. Use `i-have-adhd` to make replies easy to scan. Lead with the answer or outcome, then put any instructions, commands the user needs to run, or next steps at the bottom. Number multi-step instructions. Keep project prose in its established voice.
8. Use `design-taste-frontend` whenever the user points to existing art, an illustration, or a design as a visual reference. Identify the composition, palette, lighting, linework, texture, and other traits that define its style. Use those traits to guide the new visual or give concrete drawing directions. Pair it with `imagegen` when producing or editing a raster image.
