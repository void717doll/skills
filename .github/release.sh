#!/usr/bin/env bash
set -euo pipefail

commit=$1
tag="skills-$commit"
assets=$(mktemp -d)
trap 'rm -rf "$assets"' EXIT

cat > "$assets/install.sh" <<SCRIPT
#!/usr/bin/env bash
set -euo pipefail
commit=$commit
repository=https://github.com/$GITHUB_REPOSITORY.git
SCRIPT
cat >> "$assets/install.sh" <<'SCRIPT'
case "${1:-both}" in
  codex|claude|both) ;;
  -h|--help) echo 'Usage: install.sh [codex|claude|both]'; exit 0 ;;
  *) echo 'Expected codex, claude, or both.' >&2; exit 2 ;;
esac
checkout="$HOME/.local/share/${repository#https://github.com/}"
checkout=${checkout%.git}
if [[ ! -d "$checkout/.git" ]]; then
  git clone --no-checkout "$repository" "$checkout"
fi
cd "$checkout"
if [[ "$(git remote get-url origin)" != "$repository" ]]; then
  echo "Unexpected repository at $checkout" >&2
  exit 1
fi
git fetch --no-tags origin "$commit"
git checkout --detach "$commit"
git submodule update --init --checkout
exec bash install.sh "${1:-both}"
SCRIPT

# Feed the embedded installer to Git Bash so either download works on its own.
{
  tr -d '\r' < install.bat | sed '/^:run/,$d'
  cat <<'BAT'
:run
"%gitBash%" -o pipefail -c "sed '1,/^# bootstrap/d' | tr -d '\r' | bash -s -- $1" -- "%~1" < "%~f0"
exit /b %errorlevel%
# bootstrap
BAT
  cat "$assets/install.sh"
} | awk '{printf "%s\r\n", $0}' > "$assets/install.bat"

bash -n "$assets/install.sh"
if ! gh release view "$tag" >/dev/null 2>&1; then
  gh release create "$tag" --target "$commit" --title "$tag" --notes "Install skills from $commit." --draft
fi
gh release upload "$tag" "$assets/install.sh" "$assets/install.bat" --clobber
gh release edit "$tag" --draft=false
