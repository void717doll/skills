# Skills

## Install for Codex or Claude Code

Download the installer for your platform from [GitHub Releases](https://github.com/void717doll/skills/releases/latest).

| Platform | Run from the download folder |
| --- | --- |
| macOS or Linux with Git and Bash | `bash install.sh both` |
| Windows with Git for Windows | `.\install.bat both` |

Replace `both` with `codex` or `claude` to install for one agent. To update, run the latest installer.

### Install from a clone

Run these commands from the repository root after cloning or pulling updates.

```sh
git submodule update --init --checkout
bash install.sh both
```

On Windows, use `.\install.bat both` for the second command. Keep the clone in place so the skill links keep working.

## Skills included with jj

Invoke [jj](skills/jj/SKILL.md) with `$jj` in Codex or `/jj` in Claude Code. To load it for every Codex task, add `Read and apply ~/.agents/skills/jj/SKILL.md at the start of every task.` to your global `~/.codex/AGENTS.md`.

jj uses `.githooks/pre-commit` to manage project versions. New projects without a version scheme start at `0.1.0` and get a patch bump with each subsequent nonempty commit.

- **Matt Pocock’s skills** guide new projects and work with unfamiliar tools. jj picks the skill that fits, such as module design, prototyping, or API research. [mattpocock/skills](https://github.com/mattpocock/skills)
- **Graphify** maps existing projects before edits and new projects once the first version works. [Graphify](https://github.com/Graphify-Labs/graphify)
- **Caveman** keeps updates, explanations, and final replies brief. [Caveman](https://github.com/JuliusBrussee/caveman)
- `find-reverse-engineered` searches for open-source tools when official interfaces or documentation are limited.
- **REA** inspects websites, executables, and shipped apps. Graphify maps relationships in the evidence REA collects. [REA](https://github.com/morluto/rea)
- **Ponytail** keeps code changes small. On new projects, it also cleans up unused starter code, dependencies, and abstractions before the final checks. [Ponytail](https://github.com/DietrichGebert/ponytail)
- **aislop** checks staged code before commits. jj uses whichever agent you’re working in, Claude Code or Codex, to fix issues and rescan. Install with `npm install -g aislop`. [aislop](https://github.com/scanaislop/aislop)
- **Cloudflare Security Audit** guides a read-only review of each website, web app, API, or deployment change before commit. jj fixes security regressions it introduces and reviews the revised diff. [Cloudflare Security Audit](https://github.com/cloudflare/security-audit-skill)
- **Unslop** polishes websites and keeps READMEs, docs, and UI copy specific to the project. [Unslop](https://github.com/heydamir/unslop)
- **Papercraft** builds layered game scenes and pop-up animations. For UI, jj pairs its depth and tactile feedback with Unslop’s layout and copy guidance. [Papercraft](https://github.com/xikhar/papercraft)
- **Pixelcore** guides pixel art, 2D lighting, parallax, and character animation in games. [Pixelcore](https://github.com/xikhar/pixelcore)
- **i-have-adhd** puts the answer first and any instructions or next steps at the bottom. [i-have-adhd](https://github.com/ayghri/i-have-adhd)
- **Art direction** finds sounds, music, artwork, and Blender assets that fit the project. It also analyzes references and guides ImageGen. [Art direction](skills/art-direction/SKILL.md)
- **Taste** guides website layout, typography, and visual design. [Taste](https://github.com/Leonxlnx/taste-skill)

For Graphify, run `uv tool install graphifyy`. To connect REA’s analysis tools, follow the [REA setup guide](https://github.com/morluto/rea).

## Upstream sources

| Source | Local path |
| --- | --- |
| [mattpocock/skills](https://github.com/mattpocock/skills) | `upstream/mattpocock-skills` |
| [Leonxlnx/taste-skill](https://github.com/Leonxlnx/taste-skill) | `upstream/Leonxlnx-taste-skill` |
| [heydamir/unslop](https://github.com/heydamir/unslop) | `upstream/heydamir-unslop` |
| [cloudflare/security-audit-skill](https://github.com/cloudflare/security-audit-skill) | `upstream/cloudflare-security-audit-skill` |
| [DietrichGebert/ponytail](https://github.com/DietrichGebert/ponytail) | `upstream/DietrichGebert-ponytail` |
| [alexgaoth/awesome-reverse-engineered](https://github.com/alexgaoth/awesome-reverse-engineered) | `upstream/alexgaoth-awesome-reverse-engineered` |
| [morluto/rea](https://github.com/morluto/rea) | `upstream/morluto-rea` |
| [JuliusBrussee/caveman](https://github.com/JuliusBrussee/caveman) | `upstream/JuliusBrussee-caveman` |
| [Graphify-Labs/graphify](https://github.com/Graphify-Labs/graphify) | `upstream/Graphify-Labs-graphify` |
| [ayghri/i-have-adhd](https://github.com/ayghri/i-have-adhd) | `upstream/ayghri-i-have-adhd` |
| [xikhar/papercraft](https://github.com/xikhar/papercraft) | `upstream/xikhar-papercraft` |
| [xikhar/pixelcore](https://github.com/xikhar/pixelcore) | `upstream/xikhar-pixelcore` |
