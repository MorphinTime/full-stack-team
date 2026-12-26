#!/bin/bash
# Install Janak's full-stack team (6 skills) globally for Antigravity on macOS.
set -e
cd "$(dirname "$0")"
mkdir -p "$HOME/.gemini/config/skills"
for s in architect frontend-coder backend-coder qa-reviewer ship-engineer team-lead; do
  rm -rf "$HOME/.gemini/config/skills/$s"
  cp -R "skills/$s" "$HOME/.gemini/config/skills/"
  echo "Installed $s"
  if [ -d "$HOME/.gemini/antigravity/skills" ]; then
    rm -rf "$HOME/.gemini/antigravity/skills/$s"
    cp -R "skills/$s" "$HOME/.gemini/antigravity/skills/"
  fi
done
echo "Done. Restart Antigravity or start a new conversation, then type /team-lead."
