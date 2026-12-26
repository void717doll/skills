#!/usr/bin/env bash
set -euo pipefail
shopt -s nullglob

usage() {
  printf 'Usage: bash install.sh [codex|claude|both]\n'
}

case "${1:-both}" in
  codex) destinations=("$HOME/.agents/skills") ;;
  claude) destinations=("${CLAUDE_CONFIG_DIR:-$HOME/.claude}/skills") ;;
  both) destinations=("$HOME/.agents/skills" "${CLAUDE_CONFIG_DIR:-$HOME/.claude}/skills") ;;
  -h|--help) usage; exit 0 ;;
  *) usage >&2; exit 2 ;;
esac

repo="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)"
upstream="$repo/upstream"
skills=()
for source in \
  "$repo/skills"/*/SKILL.md \
  "$upstream/mattpocock-skills/skills"/*/*/SKILL.md \
  "$upstream/Leonxlnx-taste-skill/skills"/*/SKILL.md \
  "$upstream/heydamir-unslop/skills"/*/SKILL.md \
  "$upstream/DietrichGebert-ponytail/skills"/*/SKILL.md \
  "$upstream/JuliusBrussee-caveman/skills/caveman/SKILL.md" \
  "$upstream/JuliusBrussee-caveman/skills/ultracave/SKILL.md" \
  "$upstream/JuliusBrussee-caveman/skills/megacave/SKILL.md" \
  "$upstream/Graphify-Labs-graphify/skills/graphify/SKILL.md" \
  "$upstream/ayghri-i-have-adhd/skills/i-have-adhd/SKILL.md" \
  "$upstream/xikhar-papercraft/skills/papercraft/SKILL.md" \
  "$upstream/xikhar-pixelcore/skills/pixelcore/SKILL.md" \
  "$upstream/alexgaoth-awesome-reverse-engineered/plugin/skills/find-reverse-engineered/SKILL.md" \
  "$upstream/morluto-rea/.agents/skills/reverse-engineer-anything/SKILL.md"; do
  skills+=("${source%/SKILL.md}")
done

for source in mattpocock-skills Leonxlnx-taste-skill heydamir-unslop DietrichGebert-ponytail JuliusBrussee-caveman Graphify-Labs-graphify ayghri-i-have-adhd xikhar-papercraft xikhar-pixelcore morluto-rea alexgaoth-awesome-reverse-engineered; do
  found=false
  for skill in "${skills[@]}"; do
    if [[ "$skill" == "$upstream/$source/"* && -f "$skill/SKILL.md" ]]; then
      found=true
      break
    fi
  done
  if ! "$found"; then
    printf 'No skills found for %s. Run git submodule update --init --checkout.\n' "$source" >&2
    exit 1
  fi
done

result=0
for destination in "${destinations[@]}"; do
  mkdir -p -- "$destination"
  if [[ ${SKILLS_WINDOWS:-} == 1 || "$OSTYPE" == msys* || "$OSTYPE" == cygwin* ]]; then
    # Git Bash can report different file identities through a Windows junction.
    SKILLS_DESTINATION=$(cygpath -aw "$destination")
    SKILLS_SOURCES=$(cygpath -aw "${skills[@]}")
    export SKILLS_DESTINATION SKILLS_SOURCES
    powershell.exe -NoProfile -NonInteractive -Command '
      $ErrorActionPreference = "Stop"
      $count = 0
      $result = 0
      foreach ($source in $env:SKILLS_SOURCES.Split([char]10)) {
        $target = Join-Path $env:SKILLS_DESTINATION (Split-Path $source -Leaf)
        $entry = Get-Item -LiteralPath $target -Force -ErrorAction SilentlyContinue
        if ($null -eq $entry) {
          New-Item -ItemType Junction -Path $target -Target $source | Out-Null
        } elseif ($entry.LinkType -notin "Junction", "SymbolicLink" -or $entry.Target -notcontains $source) {
          [Console]::Error.WriteLine("Existing entry kept: $target")
          $result = 1
          continue
        }
        $count++
      }
      Write-Output "$count Windows skill links ready in $env:SKILLS_DESTINATION"
      exit $result
    ' || result=1
    continue
  fi
  count=0
  for skill in "${skills[@]}"; do
    target="$destination/${skill##*/}"
    if [[ "$target/SKILL.md" -ef "$skill/SKILL.md" ]]; then
      :
    elif [[ -e "$target" || -L "$target" ]]; then
      printf 'Existing entry kept: %s\n' "$target" >&2
      result=1
      continue
    else
      ln -s -- "$skill" "$target"
    fi
    count=$((count + 1))
  done
  printf '%s skill links ready in %s\n' "$count" "$destination"
done
exit "$result"
