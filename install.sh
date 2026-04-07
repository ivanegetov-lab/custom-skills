#!/usr/bin/env bash
set -euo pipefail

REPO_DIR="$(cd "$(dirname "$0")" && pwd)"
SKILLS_DIR="$HOME/.claude/skills"

echo "Installing custom Claude Code skills..."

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

# Install lucide-static for the infographic skill's icon library
echo ""
echo "Installing lucide-static (icon library for visualize-infographic)..."
if command -v npm &>/dev/null; then
  # Install locally in the repo so get-icons.mjs can find it
  cd "$REPO_DIR"
  npm install --save lucide-static 2>&1 | tail -1
  echo "  lucide-static installed in $REPO_DIR/node_modules/"
else
  echo "  WARNING: npm not found. Install Node.js and run: cd $REPO_DIR && npm install lucide-static"
fi

# Update the infographic skill to use this repo's paths
# Replace the hardcoded Learning Infographic path with this repo's path
INFOGRAPHIC_SKILL="$SKILLS_DIR/visualize-infographic/SKILL.md"
if [[ "$OSTYPE" == "darwin"* ]]; then
  sed -i '' "s|/Users/ivangetov/Programming Projects/Learning Infographic|$REPO_DIR|g" "$INFOGRAPHIC_SKILL"
else
  sed -i "s|/Users/ivangetov/Programming Projects/Learning Infographic|$REPO_DIR|g" "$INFOGRAPHIC_SKILL"
fi

echo ""
echo "Done! Skills installed to $SKILLS_DIR"
echo ""
echo "Skills available:"
echo "  /visual-explainer   - Generate visual explanation prompts for image generators"
echo "  /visualize-infographic - Generate branded LinkedIn infographics as HTML"
echo ""
echo "Note: The visualize-infographic skill needs these in this repo directory:"
echo "  - profile.png       (your profile photo for the footer)"
echo "  - export-png.mjs    (optional, for auto-export to PNG via puppeteer)"
echo ""
echo "To use get-icons.mjs:"
echo "  cd $REPO_DIR && node utils/get-icons.mjs --search wrench"
