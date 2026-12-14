# Skills

## Install for Codex or Claude Code

GitHub Actions publishes both installers as `skills-<commit-hash>` for each commit pushed to `main`, including automated upstream updates. Download either file from [GitHub Releases](https://github.com/void717doll/skills/releases/latest). The installer uses Git to check out that exact revision and its submodules under `~/.local/share/void717doll/skills`.

| Platform | Run from the download folder |
| --- | --- |
| macOS or Linux with Git and Bash | `bash install.sh both` |
| Windows with Git for Windows | `.\install.bat both` |

Replace `both` with `codex` or `claude` to install for one agent. Run a newer release’s installer to update the same checkout.

### Install from a clone

From the root of your clone, run

```sh
git submodule update --init --checkout
bash install.sh codex   # Codex
bash install.sh claude  # Claude Code
```

On Windows, use `.\install.bat` with the same arguments. The installer links skills from this checkout into your personal skills directories. Keep the checkout at the same path. Existing skills are preserved.

## Skills included with jj

Invoke [jj](skills/jj/SKILL.md) with `$jj` in Codex or `/jj` in Claude Code. To load it for every Codex task, add `Read and apply ~/.agents/skills/jj/SKILL.md at the start of every task.` to your global `~/.codex/AGENTS.md`.

- **Matt Pocock’s skills** guide new projects and work with unfamiliar tools. jj picks the skill that fits, such as module design, prototyping, or API research. [mattpocock/skills](https://github.com/mattpocock/skills)
- **Graphify** maps existing projects before edits and new projects once the first version works. [Graphify](https://github.com/Graphify-Labs/graphify)
- **Caveman** keeps updates, explanations, and final replies brief. [Caveman](https://github.com/JuliusBrussee/caveman)
- **REA** inspects websites, executables, and shipped apps. Graphify maps relationships in the evidence REA collects. [REA](https://github.com/morluto/rea)
- **Ponytail** keeps code changes small. On new projects, it also cleans up unused starter code, dependencies, and abstractions before the final checks. [Ponytail](https://github.com/DietrichGebert/ponytail)
- **Cloudflare Security Audit** guides a read-only review of each website, web app, API, or deployment change before commit. jj fixes security regressions it introduces and reviews the revised diff. [Cloudflare Security Audit](https://github.com/cloudflare/security-audit-skill)
- **Unslop** polishes websites and keeps READMEs, docs, and UI copy specific to the project. [Unslop](https://github.com/heydamir/unslop)
- **i-have-adhd** puts the answer first and any instructions or next steps at the bottom. [i-have-adhd](https://github.com/ayghri/i-have-adhd)
- **Art direction** analyzes reference images for drawing advice and guides ImageGen to keep artwork consistent across a series. [Art direction](skills/art-direction/SKILL.md)
- **Taste** guides website layout, typography, and visual design. [Taste](https://github.com/Leonxlnx/taste-skill)

The installer links the skill files. For Graphify's runtime, install `graphifyy` with `uv tool install graphifyy`. Follow the [REA setup guide](https://github.com/morluto/rea) to connect its analysis tools.

After pulling updates, run `git submodule update --init --checkout` and rerun the installer to pick up new skills. jj reads Cloudflare’s diff review guide directly from the pinned submodule.

## Upstream sources

The [upstream directory](upstream) contains Git submodules pinned to specific upstream commits.

| Source | Local path |
| --- | --- |
| [mattpocock/skills](https://github.com/mattpocock/skills) | `upstream/mattpocock-skills` |
| [Leonxlnx/taste-skill](https://github.com/Leonxlnx/taste-skill) | `upstream/Leonxlnx-taste-skill` |
| [heydamir/unslop](https://github.com/heydamir/unslop) | `upstream/heydamir-unslop` |
| [cloudflare/security-audit-skill](https://github.com/cloudflare/security-audit-skill) | `upstream/cloudflare-security-audit-skill` |
| [DietrichGebert/ponytail](https://github.com/DietrichGebert/ponytail) | `upstream/DietrichGebert-ponytail` |
| [morluto/rea](https://github.com/morluto/rea) | `upstream/morluto-rea` |
| [JuliusBrussee/caveman](https://github.com/JuliusBrussee/caveman) | `upstream/JuliusBrussee-caveman` |
| [Graphify-Labs/graphify](https://github.com/Graphify-Labs/graphify) | `upstream/Graphify-Labs-graphify` |
| [ayghri/i-have-adhd](https://github.com/ayghri/i-have-adhd) | `upstream/ayghri-i-have-adhd` |

After cloning this repository or pulling updated pins, check out the pinned versions with:

```sh
git submodule update --init --checkout
```

Once this repository is on GitHub, **Update upstream skills** checks each upstream's default branch daily at 11:23 UTC. It commits the new pins to this repository's default branch when they change. You can also run it from the Actions tab. The default branch must allow the workflow's GitHub token to push.
