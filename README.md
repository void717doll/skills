# Skills

## Install for Codex or Claude Code

From the root of your clone, run:

```sh
git submodule update --init --checkout
bash install.sh codex   # Codex
bash install.sh claude  # Claude Code
```

Run `bash install.sh both` to install for both agents. The installer links skills from this checkout into your personal skills directories. Keep the checkout at the same path. Existing skills are preserved.

The collection includes [jj](skills/jj/SKILL.md), a project workflow for matching local code style, setting up Git when needed, and keeping commits and replies brief. Invoke it with `$jj` in Codex or `/jj` in Claude Code.

After pulling updates, run `git submodule update --init --checkout` to refresh the linked files. Rerun the installer to pick up newly added skills. REA's skill is included, and its analysis tools require separate setup. Cloudflare's full audit package remains in the upstream collection and is excluded from the installer because it includes automated exploit-chain analysis.

## Upstream sources

The [upstream directory](upstream) contains six Git submodules pinned to specific upstream commits.

| Source | Local path |
| --- | --- |
| [mattpocock/skills](https://github.com/mattpocock/skills) | `upstream/mattpocock-skills` |
| [Leonxlnx/taste-skill](https://github.com/Leonxlnx/taste-skill) | `upstream/Leonxlnx-taste-skill` |
| [heydamir/unslop](https://github.com/heydamir/unslop) | `upstream/heydamir-unslop` |
| [cloudflare/security-audit-skill](https://github.com/cloudflare/security-audit-skill) | `upstream/cloudflare-security-audit-skill` |
| [DietrichGebert/ponytail](https://github.com/DietrichGebert/ponytail) | `upstream/DietrichGebert-ponytail` |
| [morluto/rea](https://github.com/morluto/rea) | `upstream/morluto-rea` |

After cloning this repository or pulling updated pins, check out the pinned versions with:

```sh
git submodule update --init --checkout
```

Once this repository is on GitHub, **Update upstream skills** checks each upstream's default branch daily at 11:23 UTC. It commits the new pins to this repository's default branch when they change. You can also run it from the Actions tab. The default branch must allow the workflow's GitHub token to push.
