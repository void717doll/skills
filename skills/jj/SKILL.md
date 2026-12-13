---
name: jj
description: Apply JJ's defaults for project work, website and executable analysis, and written replies.
---

# jj

1. When starting a project or using an unfamiliar tool or framework, choose and apply the relevant skill from `mattpocock/skills`. Use `codebase-design` for module boundaries, `prototype` to test an uncertain design, or `research` to verify unfamiliar APIs. Use `ponytail` for coding to make the smallest complete change that fits the project.
2. Before editing, identify the project root and check whether it belongs to a Git repository with `git -C "<project-root>" rev-parse --is-inside-work-tree`. Reuse the existing repository, including parent repos, worktrees, and submodules. If Git confirms the project is outside a repository, run `git init` at the project root. Surface permission or repository errors briefly.
3. Read the project instructions and choose the workflow based on the code already present.
   - **Existing project:** Use `graphify` before editing. Query a current graph, update a stale one, or build one if missing. Verify findings against the source, follow local conventions, and reuse existing helpers.
   - **New project:** Once the first working version exists, use `graphify` to inspect its structure. Run a final `ponytail` pass to remove unused scaffolding, unnecessary dependencies, and redundant abstractions while preserving requested behavior.
   - Run the relevant project checks after the final edits.
4. When the user provides a website, executable, or shipped app to inspect, use REA to collect evidence about its behavior or structure. Then use `graphify` to map relationships across the relevant REA captures, extracted source, or findings. Keep observed behavior and inferred relationships distinct in the graph.
5. Use `unslop` when building, editing, or polishing websites and interfaces. Apply its Copy guidance whenever you write or edit text, including docs, READMEs, comments, UI copy, and replies. Keep the author's voice and verified facts. Cut filler, hype, and generic claims.
6. Commit each completed change after running the relevant checks. Stage only the files or hunks for that change and verify what is staged. Write the commit subject and any body prose in lowercase. Use JJ's configured Git identity as the author and credit Codex as a co-author. Run `git c -m "<short, lowercase imperative subject>" -m "Co-authored-by: Codex <codex@openai.com>"`. Use `git commit` if `git c` is unavailable. Preserve existing commits and user edits. Leave history rewrites and pushes to explicit requests.
7. Use `caveman` by default for user-facing output, including progress updates, explanations, and final replies. Keep commands and technical details intact. Use `i-have-adhd` to make replies easy to scan. Lead with the answer or outcome, then put any instructions, commands the user needs to run, or next steps at the bottom. Number multi-step instructions. Keep project prose in its established voice.
8. Use `art-direction` for artwork references, drawing guidance, and visual consistency across a series. Pair it with `imagegen` for raster artwork. Use `design-taste-frontend` for websites, including page layouts that feature the artwork.
