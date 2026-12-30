#!/usr/bin/env sh
# Install or update the idea-to-app skill and its reviewer roles for the current user.
set -eu
root="$(cd "$(dirname "$0")" && pwd)"
claude="${HOME}/.claude"
backup="${claude}/idea-to-app-backup-$(date +%Y%m%d%H%M%S)"

# Move an installed copy aside if it differs from the version being installed.
keep_changes() {
  if [ -e "$2" ] && ! diff -r "$1" "$2" >/dev/null 2>&1; then
    mkdir -p "$backup"
    mv "$2" "$backup/"
    echo "Existing $(basename "$2") differed; saved to $backup"
  fi
}

skill="${claude}/skills/idea-to-app"
keep_changes "$root/skills/idea-to-app" "$skill"
mkdir -p "$skill" "${claude}/agents"
cp -R "$root/skills/idea-to-app/." "$skill/"

for role in "$root"/agents/*.md; do
  dest="${claude}/agents/$(basename "$role")"
  keep_changes "$role" "$dest"
  cp "$role" "$dest"
done

echo "Installed the skill to $skill"
echo "Installed the reviewer roles to ${claude}/agents"
echo "Start a new Claude Code session and run: /idea-to-app status"
