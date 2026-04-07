#!/usr/bin/env bash
set -euo pipefail

SKILLS_DIR="$HOME/.claude/skills"

echo "Removing custom Claude Code skills..."

for skill in visual-explainer visualize-infographic; do
  if [ -d "$SKILLS_DIR/$skill" ]; then
    rm -rf "$SKILLS_DIR/$skill"
    echo "  Removed: $skill"
  fi
done

echo "Done."
