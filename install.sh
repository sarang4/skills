#!/bin/bash
# install.sh — Copy skills into the active Cowork skills directory

SKILLS_REPO="$(cd "$(dirname "$0")" && pwd)"
SKILLS_ACTIVE="/Users/sarang.shravagi/codes/claude/.claude/skills"

echo "📁 Skills repo:   $SKILLS_REPO"
echo "📁 Skills active: $SKILLS_ACTIVE"
echo ""

# Ensure target directory exists
mkdir -p "$SKILLS_ACTIVE"

SKILLS=("backend-boilerplate" "code-to-readme" "ai-llm-scaffolder")

for skill in "${SKILLS[@]}"; do
  src="$SKILLS_REPO/$skill"
  dst="$SKILLS_ACTIVE/$skill"

  if [ ! -d "$src" ]; then
    echo "⚠️  Skipping $skill — folder not found in repo"
    continue
  fi

  cp -r "$src" "$dst"
  echo "✅ Installed: $skill"
done

echo ""
echo "Done! Restart Cowork (or start a new session) to pick up any new skills."
