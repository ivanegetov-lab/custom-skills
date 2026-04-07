#!/usr/bin/env bash
set -euo pipefail

REPO_DIR="$(cd "$(dirname "$0")" && pwd)"
SKILLS_DIR="$HOME/.claude/skills"

# Ask for the Learning Infographic project path
if [ -n "${1:-}" ]; then
  PROJECT_DIR="$1"
else
  read -rp "Path to Learning Infographic project: " PROJECT_DIR
fi

# Expand ~ and resolve
PROJECT_DIR="${PROJECT_DIR/#\~/$HOME}"
PROJECT_DIR="$(cd "$PROJECT_DIR" && pwd)"

if [ ! -f "$PROJECT_DIR/get-icons.mjs" ]; then
  echo "ERROR: $PROJECT_DIR doesn't look like the Learning Infographic project (get-icons.mjs not found)"
  exit 1
fi

echo "Installing custom Claude Code skills..."
echo "  Project dir: $PROJECT_DIR"

# Create skills directory if it doesn't exist
mkdir -p "$SKILLS_DIR"

# Copy skills
for skill_dir in "$REPO_DIR/skills"/*/; do
  skill_name="$(basename "$skill_dir")"
  target="$SKILLS_DIR/$skill_name"
  mkdir -p "$target"
  cp "$skill_dir"SKILL.md "$target/SKILL.md"
  echo "  Installed: $skill_name"
done

# Rewrite hardcoded paths to match this machine
INFOGRAPHIC_SKILL="$SKILLS_DIR/visualize-infographic/SKILL.md"
if [[ "$OSTYPE" == "darwin"* ]]; then
  sed -i '' "s|/Users/ivangetov/Programming Projects/Learning Infographic|$PROJECT_DIR|g" "$INFOGRAPHIC_SKILL"
else
  sed -i "s|/Users/ivangetov/Programming Projects/Learning Infographic|$PROJECT_DIR|g" "$INFOGRAPHIC_SKILL"
fi

echo ""
echo "Done! Skills installed to $SKILLS_DIR"
echo ""
echo "Skills available:"
echo "  /visual-explainer        - Generate visual explanation prompts for image generators"
echo "  /visualize-infographic   - Generate branded LinkedIn infographics as HTML"
echo ""
echo "Paths rewritten to: $PROJECT_DIR"
