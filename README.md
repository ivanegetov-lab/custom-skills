# Custom Claude Code Skills

Two custom skills for Claude Code:

- **visual-explainer** — Generates detailed image generation prompts (whiteboard, infographic, presentation, diagram, mindmap) that you copy-paste into Gemini, ChatGPT, etc.
- **visualize-infographic** — Generates branded LinkedIn infographics as self-contained HTML files (1080x1350+ portrait, warm cream/coral brand).

## Install

```bash
git clone https://github.com/ivanegetov-lab/custom-skills.git
cd custom-skills
chmod +x install.sh
./install.sh
```

This copies the skills to `~/.claude/skills/` and installs the `lucide-static` icon library.

## Uninstall

```bash
chmod +x uninstall.sh
./uninstall.sh
```

## Usage

In Claude Code:

```
/visual-explainer How DNS resolution works
/visual-explainer --style mindmap The principles of OOP
/visualize-infographic The 5 pillars of operational excellence
/visualize-infographic --layout staircase How to build a maintenance program
```

## Setup for visualize-infographic

The infographic skill generates HTML files in this repo directory. For full functionality:

1. Add your `profile.png` to this directory (used in the footer)
2. Optionally add `export-png.mjs` for auto-export to PNG (requires puppeteer)

## Utilities

```bash
# Search for Lucide icons by keyword
node utils/get-icons.mjs --search shield

# Get SVG markup for specific icons
node utils/get-icons.mjs wrench target eye

# List all available icons
node utils/get-icons.mjs --list
```

## Requirements

- [Claude Code](https://claude.ai/code)
- Node.js (for icon utilities and lucide-static)
