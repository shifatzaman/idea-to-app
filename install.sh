#!/usr/bin/env sh
# Install or update the idea-to-app skill for the current user.
set -eu
src="$(cd "$(dirname "$0")" && pwd)/skills/idea-to-app"
dest="${HOME}/.claude/skills/idea-to-app"

if [ -d "$dest" ] && ! diff -r "$src" "$dest" >/dev/null 2>&1; then
  backup="${HOME}/.claude/idea-to-app-backup-$(date +%Y%m%d%H%M%S)"
  mv "$dest" "$backup"
  echo "Existing version differed; saved to $backup"
fi
mkdir -p "$dest"
cp -R "$src/." "$dest/"
echo "Installed to $dest"
echo "Start a new Claude Code session and run: /idea-to-app status"
